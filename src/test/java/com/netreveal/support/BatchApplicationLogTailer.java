package com.netreveal.support;

import com.util.Config;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;

import java.util.ArrayList;
import java.util.List;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/**
 * Small helper that transparently follows (tails) the NetReveal BATCH {@code application.log}
 * over SSH while a message is being sent, and afterwards verifies that no given error (e.g.
 * {@code ORA-12899}) was written to the log during that window.
 *
 * <p>When an error is found the raw (and huge) SQL statement is NOT dumped verbatim; instead the
 * relevant details are parsed out and shown in a compact, debug-friendly report: the failing
 * message type / XML file, the message id, the failing DB function and table, and the exact Oracle
 * error (code, column, actual vs. maximum length).
 *
 * <p>Usage pattern (typically done silently inside a "send message" step):
 * <pre>
 *   batchLogTailer.startTailing(sentXmlFiles);         // right before sending
 *   ... send the message ...
 *   batchLogTailer.assertNoErrorAppeared("ORA-12899"); // right after sending
 * </pre>
 *
 * <p>Infrastructure problems (e.g. the batch server being unreachable) are logged as warnings and
 * do NOT fail the test - only an actual match of the error text raises an {@link AssertionError}.
 */
public class BatchApplicationLogTailer {

    private static final Logger logger = LogManager.getLogger();
    private static final String BATCH_APPLICATION_LOG_PATH = "/opt/NetReveal_BATCH_1/logs/application.log";
    private static final int MAX_CAPTURE_BYTES = 500_000;

    // --- log parsing patterns ---------------------------------------------------------------------
    private static final Pattern KAFKA_KEY_TYPE = Pattern.compile("key\\s*=\\s*[^#\\s]+#([^#\\s]+)#");
    private static final Pattern MESSAGE_ID = Pattern.compile("<Id>([^<]+)</Id>");
    private static final Pattern FAILED_FUNCTION = Pattern.compile("Unable to execute function \\[([^\\]]+)\\]");
    private static final Pattern INSERT_TABLE =
            Pattern.compile("INSERT\\s+INTO\\s+([A-Z0-9_.\"]+)", Pattern.CASE_INSENSITIVE);
    private static final Pattern ORA_VALUE_TOO_LARGE = Pattern.compile(
            "ORA-(\\d+):\\s*value too large for column\\s*\"([^\"]+)\"\\.\"([^\"]+)\"\\.\"([^\"]+)\""
                    + "\\s*\\(actual:\\s*(\\d+),\\s*maximum:\\s*(\\d+)\\)");
    private static final Pattern ORA_GENERIC = Pattern.compile("ORA-\\d+:[^\\n;\\]]*");
    private static final Pattern SQL_STATE = Pattern.compile("SQL state \\[([^\\]]+)\\]");
    private static final Pattern SQL_ERROR_CODE = Pattern.compile("error code \\[([^\\]]+)\\]");
    private static final Pattern SQL_EXCEPTION = Pattern.compile(
            "((?:java\\.sql\\.|org\\.springframework\\.[\\w.]*)?[\\w.]*(?:SQLException|SQLSyntaxError"
                    + "Exception|SQLIntegrityConstraintViolationException|SQLDataException|SQLTimeoutException|"
                    + "BadSqlGrammarException|DataIntegrityViolationException|DataAccessException))"
                    + "(?::\\s*([^\\n]*))?");

    /**
     * Signatures used to detect ANY SQL/database problem in the tailed log window, not just a single
     * known error. Covers Oracle {@code ORA-} codes as well as common JDBC / Spring JDBC exceptions
     * (bad grammar, constraint violations, uncategorized SQLExceptions, ...).
     */
    private static final Pattern SQL_ERROR_SIGNATURE = Pattern.compile(
            "ORA-\\d{3,}"
                    + "|uncategorized SQLException"
                    + "|SQLSyntaxErrorException"
                    + "|SQLIntegrityConstraintViolationException"
                    + "|SQLDataException"
                    + "|SQLTimeoutException"
                    + "|BadSqlGrammarException"
                    + "|DataIntegrityViolationException"
                    + "|java\\.sql\\.SQLException"
                    + "|SQL state \\[");

    private static BatchApplicationLogTailer instance;

    private final RemoteServerOperations remoteServerOperations = RemoteServerOperations.getInstance();
    private final Utils utils = new Utils();

    private String captureFile;
    private String tailPid;
    private List<String> sentFilesContext = new ArrayList<>();
    // The actual message <Id> values expected to be produced by the CURRENT step (as opposed to
    // sentFilesContext, which may hold human-readable XML file names for display in the report only). Used by
    // isForeignError() to correctly tell apart "this error belongs to a message WE just sent" from "this error
    // is a stale/delayed write for an earlier, unrelated message" - regardless of whether sentFilesContext
    // happens to contain file names (SOAP/SSH/SVN flows) or message IDs (MQ flow).
    private List<String> expectedMessageIds = new ArrayList<>();
    // Byte offset of the BATCH application.log at the moment startTailing() was last called for the CURRENT
    // message/step window. Used to scope findRecentSqlError()/assertNoSqlErrorInLog() to content written
    // AFTER this point only, so a stale error from an earlier, unrelated message can never be re-detected and
    // misattributed to a later send. -1 means "unknown" (baseline could not be established).
    private long errorLogBaselineOffset = -1;

    public static BatchApplicationLogTailer getInstance() {
        if (instance == null) {
            instance = new BatchApplicationLogTailer();
        }
        return instance;
    }

    private String username() {
        return Config.getBatchServerUserName(1);
    }

    private String host() {
        return Config.getBatchServerHost(1);
    }

    private int port() {
        return Integer.parseInt(Config.getBatchServerPort(1));
    }

    private String privateKeyPath() {
        return Config.getBatchServerPrivateKeyLocalPath(1);
    }

    /**
     * Starts a live {@code tail -F} of the BATCH application.log in the background on the server.
     */
    public void startTailing() {
        startTailing(null);
    }

    /**
     * Starts a live {@code tail -F} of the BATCH application.log in the background on the server,
     * streaming any line written from now on into a temporary capture file that survives the SSH
     * channel close (thanks to {@code nohup}). Call this right before sending the message.
     *
     * @param sentFiles the XML file(s) being sent in this window; shown in the error report to point at
     *                  which file failed (may be {@code null})
     */
    public void startTailing(List<String> sentFiles) {
        captureFile = null;
        tailPid = null;
        sentFilesContext = (sentFiles == null) ? new ArrayList<>() : new ArrayList<>(sentFiles);
        expectedMessageIds = new ArrayList<>();
        String targetFile = "/tmp/beast_applog_capture_" + System.currentTimeMillis() + ".log";
        // tail -F -n 0 -> follow the file (even across rotation) starting from its current end,
        // so only lines written from now on are captured. nohup + & keeps it alive after we disconnect.
        String command = "nohup tail -F -n 0 " + BATCH_APPLICATION_LOG_PATH + " > " + targetFile
                + " 2>/dev/null & echo $!";
        try {
            String pidResponse = remoteServerOperations.sendSshCommand(username(), host(), port(),
                    privateKeyPath(), command);
            String pid = (pidResponse == null) ? "" : pidResponse.replaceAll("[^0-9]", "");
            this.captureFile = targetFile;
            this.tailPid = pid;
            // Give the background tail a moment to open the file handle before the message is sent.
            utils.waitFor("1");
            logger.info("Batch application.log tail started (pid={}, capture={})", pid, targetFile);
        } catch (Exception e) {
            logger.warn("Could not start tailing the batch application.log - skipping the log check for this "
                    + "message. Reason: {}", e.getMessage());
        }
        // Record the log's current byte size as the baseline for findRecentSqlError()/assertNoSqlErrorInLog():
        // only content written AFTER this point can ever be attributed to THIS message/step.
        Long size = fetchLogSizeBytes();
        this.errorLogBaselineOffset = (size == null) ? -1 : size;
    }

    /**
     * Verifies that the given error text did not appear in the BATCH application.log while it was being
     * tailed (i.e. between {@code startTailing} and this call). The background tail is stopped and the
     * temporary capture file removed afterwards.
     *
     * @param errorText fragment to look for, e.g. "ORA-12899"
     * @throws AssertionError if the error text was found in the captured log window
     */
    public void assertNoErrorAppeared(String errorText) {
        String logWindow = readAndConsumeWindow();
        if (logWindow != null && logWindow.contains(errorText)) {
            String report = buildErrorReport(logWindow, errorText);
            logger.error("Batch application.log error while sending message:\n{}", report);
            throw new AssertionError(report);
        }
    }

    /**
     * Verifies that NO SQL/database error of any kind was written to the BATCH application.log while it
     * was being tailed. This is broader than {@link #assertNoErrorAppeared(String)} and catches any
     * Oracle {@code ORA-} error or common JDBC/Spring SQL exception raised when an 'invalid' message is
     * sent (e.g. value too large, constraint violation, bad SQL grammar, uncategorized SQLException).
     *
     * @throws AssertionError if any SQL error signature is found in the captured log window
     */
    public void assertNoSqlErrorAppeared() {
        String logWindow = readAndConsumeWindow();
        if (logWindow == null) {
            return;
        }
        Matcher signature = SQL_ERROR_SIGNATURE.matcher(logWindow);
        if (signature.find()) {
            String report = buildErrorReport(logWindow, signature.group());
            if (isForeignError(logWindow)) {
                logger.warn("Batch application.log SQL error detected while sending message but it does NOT "
                        + "belong to the current step's messages - likely delayed/backlogged from an earlier "
                        + "step. NOT failing for it:\n{}", report);
                return;
            }
            logger.error("Batch application.log SQL error while sending message:\n{}", report);
            throw new AssertionError(report);
        }
    }

    /**
     * Non-destructive fast check: reads the currently captured log window WITHOUT stopping the tail or
     * removing the capture file. If a SQL error is already visible, the tail is cleaned up and a parsed
     * report is thrown. Use this BEFORE a costly DB poll to fail fast when the message clearly failed to
     * persist; when nothing is found the tail keeps running so a later
     * {@link #assertNoSqlErrorAppeared()} can still catch errors that appear asynchronously.
     *
     * @throws AssertionError if a SQL error signature is already present in the captured window
     */
    public void peekForSqlError() {
        if (captureFile == null || captureFile.trim().isEmpty()) {
            return;
        }
        String command = "tail -c " + MAX_CAPTURE_BYTES + " " + captureFile + " 2>/dev/null";
        String logWindow;
        try {
            logWindow = remoteServerOperations.sendSshCommand(username(), host(), port(), privateKeyPath(), command);
        } catch (Exception e) {
            logger.warn("Could not peek the batch application.log capture - skipping the fast SQL error check. "
                    + "Reason: {}", e.getMessage());
            return;
        }
        if (logWindow == null) {
            return;
        }
        Matcher signature = SQL_ERROR_SIGNATURE.matcher(logWindow);
        if (signature.find()) {
            String report = buildErrorReport(logWindow, signature.group());
            if (isForeignError(logWindow)) {
                // The batch server is asynchronous/backlogged: this error's Message Id belongs to an earlier,
                // already-finished message/scenario, not to the messages sent by the CURRENT step. Do NOT fail
                // fast (and do NOT stop the tail) for it - just warn, and keep waiting for the current step's
                // own outcome.
                logger.warn("Batch application.log SQL error detected (fast check) but it does NOT belong to "
                        + "the current step's messages - likely delayed/backlogged from an earlier step. NOT "
                        + "failing fast for it:\n{}", report);
                return;
            }
            logger.error("Batch application.log SQL error detected (fast check) - skipping DB poll:\n{}", report);
            cleanup();
            throw new AssertionError(report);
        }
    }

    /**
     * Flushes and reads the captured tail window (capped in size), then stops the background tail and
     * removes the temporary capture file. Returns {@code null} if no tail was running or reading failed
     * (infrastructure problems must not fail the test).
     */
    private String readAndConsumeWindow() {
        if (captureFile == null || captureFile.trim().isEmpty()) {
            logger.warn("No live tail of the batch application.log was started - skipping the SQL error check.");
            return null;
        }
        String stopTail = (tailPid == null || tailPid.trim().isEmpty())
                ? "" : "kill " + tailPid.trim() + " >/dev/null 2>&1 || true; ";
        // Let tail flush the last lines, grab the captured window (capped), then stop tail and clean up.
        String command = "sleep 1; "
                + "OUT=$(tail -c " + MAX_CAPTURE_BYTES + " " + captureFile + " 2>/dev/null); "
                + stopTail
                + "rm -f " + captureFile + " >/dev/null 2>&1 || true; "
                + "printf '%s' \"$OUT\"";
        try {
            return remoteServerOperations.sendSshCommand(username(), host(), port(), privateKeyPath(), command);
        } catch (Exception e) {
            logger.warn("Could not read the batch application.log capture - skipping the SQL error check. "
                    + "Reason: {}", e.getMessage());
            return null;
        } finally {
            captureFile = null;
            tailPid = null;
        }
    }

    /**
     * Best-effort lookup of the most recent SQL/database error in the BATCH application.log, SCOPED to only
     * the content written since {@link #startTailing} was last called for the CURRENT message/step (tracked
     * via a byte offset, not the live tail process, so it also works after the tail was consumed/cleaned up
     * by an earlier step). This prevents a stale error from an earlier, unrelated message from ever being
     * re-detected and misattributed to a later send - only genuinely NEW log content is considered.
     *
     * <p>If the baseline offset is unknown (e.g. {@code startTailing} was never called, or the file size
     * could not be read), this returns {@code null} rather than risk a false/misattributed match.
     *
     * <p>Infrastructure problems never fail the test - they simply yield a {@code null} result.
     *
     * @return a parsed SQL error report, or {@code null} if no NEW SQL error is present since the baseline
     */
    public String findRecentSqlError() {
        String newContent = fetchNewLogContentSinceBaseline();
        if (newContent == null || newContent.trim().isEmpty()) {
            return null;
        }
        Matcher signature = SQL_ERROR_SIGNATURE.matcher(newContent);
        if (signature.find()) {
            return buildErrorReport(newContent, signature.group());
        }
        return null;
    }

    /**
     * Reads the NEW content of the BATCH application.log written since {@link #startTailing} was last called
     * (byte-offset scoped, see {@link #errorLogBaselineOffset}). Returns {@code null} if the baseline is
     * unknown, nothing new was written, or the read failed.
     */
    private String fetchNewLogContentSinceBaseline() {
        if (errorLogBaselineOffset < 0) {
            logger.warn("No application.log baseline offset available (startTailing() was not called for this "
                    + "window) - skipping the scoped SQL error lookup to avoid misattributing a stale error.");
            return null;
        }
        // Single round-trip: report current size, then (only if it grew) stream just the NEW bytes written
        // since the baseline, capped in size.
        String command = "CURR=$(wc -c < " + BATCH_APPLICATION_LOG_PATH + " 2>/dev/null || echo -1); "
                + "echo \"__SIZE__:$CURR\"; "
                + "if [ \"$CURR\" -ge 0 ] && [ \"$CURR\" -gt " + errorLogBaselineOffset + " ]; then "
                + "tail -c +" + (errorLogBaselineOffset + 1) + " " + BATCH_APPLICATION_LOG_PATH
                + " 2>/dev/null | head -c " + MAX_CAPTURE_BYTES + "; fi";
        String response;
        try {
            response = remoteServerOperations.sendSshCommand(username(), host(), port(), privateKeyPath(), command);
        } catch (Exception e) {
            logger.warn("Could not read the batch application.log to look for a SQL error. Reason: {}", e.getMessage());
            return null;
        }
        if (response == null) {
            return null;
        }
        int newlineIdx = response.indexOf('\n');
        String sizeLine = (newlineIdx < 0) ? response : response.substring(0, newlineIdx);
        String newContent = (newlineIdx < 0) ? "" : response.substring(newlineIdx + 1);
        // Handle log rotation/truncation defensively: if the file shrank below our baseline, the file was
        // rotated - move the baseline back so future checks aren't permanently stuck comparing against a
        // now-impossible size, but don't scan the (unrelated, post-rotation) content of THIS call.
        try {
            long currSize = Long.parseLong(sizeLine.replace("__SIZE__:", "").trim());
            if (currSize >= 0 && currSize < errorLogBaselineOffset) {
                errorLogBaselineOffset = currSize;
                return null;
            }
        } catch (NumberFormatException ignored) {
            // Could not parse size - fall through and just inspect whatever content we got, if any.
        }
        return newContent;
    }

    /** Returns the current size (in bytes) of the BATCH application.log, or {@code null} if it could not be read. */
    private Long fetchLogSizeBytes() {
        String command = "wc -c < " + BATCH_APPLICATION_LOG_PATH + " 2>/dev/null";
        try {
            String out = remoteServerOperations.sendSshCommand(username(), host(), port(), privateKeyPath(), command);
            if (out == null || out.trim().isEmpty()) {
                return null;
            }
            return Long.parseLong(out.trim());
        } catch (Exception e) {
            logger.warn("Could not determine the batch application.log size. Reason: {}", e.getMessage());
            return null;
        }
    }

    /**
     * Hard showstopper: if ANY SQL/database error is currently present in the BATCH application.log, the test
     * is failed immediately with a parsed report - regardless of any HIT/NOHIT expectation. A processing/DB
     * error in the log is always the root cause and must never be masked by a generic "HIT not confirmed"
     * message. Reads the actual log file (independent of the live tail), so it works even after the tail was
     * already consumed by an earlier step or when the error appeared asynchronously.
     *
     * @throws AssertionError if any SQL error signature is found in the batch application.log
     */
    public void assertNoSqlErrorInLog() {
        String newContent = fetchNewLogContentSinceBaseline();
        if (newContent == null || newContent.trim().isEmpty()) {
            return;
        }
        Matcher signature = SQL_ERROR_SIGNATURE.matcher(newContent);
        if (!signature.find()) {
            return;
        }
        String report = buildErrorReport(newContent, signature.group());
        if (isForeignError(newContent)) {
            logger.warn("Batch application.log error detected but it does NOT belong to the current step's "
                    + "messages - likely delayed/backlogged from an earlier step. NOT failing for it:\n{}", report);
            return;
        }
        logger.error("Batch application.log error detected - failing the test (showstopper):\n{}", report);
        throw new AssertionError(report);
    }

    /**
     * Scans the whole BATCH application.log for the given error text (independent of any tailing window).
     *
     * @param errorText fragment to look for, e.g. "ORA-12899"
     * @throws AssertionError if the error text is present anywhere in the file
     */
    public void assertNoErrorPresent(String errorText) {
        String command = "grep -F -- '" + errorText + "' " + BATCH_APPLICATION_LOG_PATH + " || true";
        String matches = remoteServerOperations.sendSshCommand(username(), host(), port(), privateKeyPath(), command);
        if (matches != null && !matches.trim().isEmpty()) {
            String report = buildErrorReport(matches, errorText);
            logger.error("Batch application.log contains error:\n{}", report);
            throw new AssertionError(report);
        }
    }

    /**
     * Safety-net cleanup: if a tail is still running (e.g. a step threw before its verification could run),
     * this stops the background tail on the server and removes the temporary capture file so nothing is left
     * behind. Safe to call from an {@code @After} hook after every scenario - it is a no-op when there is
     * nothing to clean up.
     */
    public void cleanup() {
        if (captureFile == null || captureFile.trim().isEmpty()) {
            return;
        }
        String stopTail = (tailPid == null || tailPid.trim().isEmpty())
                ? "" : "kill " + tailPid.trim() + " >/dev/null 2>&1 || true; ";
        String command = stopTail + "rm -f " + captureFile + " >/dev/null 2>&1 || true";
        try {
            remoteServerOperations.sendSshCommand(username(), host(), port(), privateKeyPath(), command);
            logger.info("Batch application.log tail cleaned up (leftover capture removed: {}).", captureFile);
        } catch (Exception e) {
            logger.warn("Could not clean up the batch application.log tail (capture: {}). Reason: {}",
                    captureFile, e.getMessage());
        } finally {
            captureFile = null;
            tailPid = null;
        }
    }

    /**
     * Registers the actual message {@code <Id>} value(s) expected to be produced by the CURRENT step (e.g.
     * extracted from the raw XML content BEFORE sending). Call this in addition to {@link #startTailing} for
     * flows where the display context passed to {@code startTailing} is NOT itself the message id (e.g. SOAP/
     * SSH/SVN flows pass human-readable XML file names) - otherwise {@link #isForeignError} would never be
     * able to match a real error to the current step and the showstopper would be silently defeated.
     *
     * <p>Safe to call multiple times (e.g. once per file in a loop, before each send) - ids accumulate.
     *
     * @param ids message id(s) to add to the current step's expected set (nulls/blanks ignored)
     */
    public void registerExpectedMessageIds(List<String> ids) {
        if (ids == null) {
            return;
        }
        for (String id : ids) {
            if (id != null && !id.trim().isEmpty() && !expectedMessageIds.contains(id)) {
                expectedMessageIds.add(id);
            }
        }
    }

    /**
     * Determines whether the SQL error found in {@code logContent} belongs to a message OTHER than the ones
     * sent by the CURRENT step. Prefers comparing against {@link #expectedMessageIds} (the actual message
     * {@code <Id>} values registered via {@link #registerExpectedMessageIds}); if that is empty, falls back to
     * {@link #sentFilesContext} (which, for flows that pass real message ids straight to {@code startTailing},
     * e.g. the MQ flow, doubles as the expected id set). The batch server processes messages asynchronously
     * and can be backlogged, so an error for an EARLIER, already-finished message/scenario can legitimately
     * land in application.log while the CURRENT step's tail/window happens to be active.
     *
     * <p>Conservative by design: if no Message Id could be extracted, or there is no context to compare
     * against at all, this returns {@code false} (i.e. treat it as belonging to the current step) rather than
     * risk silently swallowing a real failure.
     *
     * @return {@code true} only if a Message Id was found AND it is known NOT to be one of the current step's
     *         own expected messages
     */
    private boolean isForeignError(String logContent) {
        List<String> knownIds = knownExpectedIds();
        if (knownIds.isEmpty()) {
            return false;
        }
        Matcher messageId = MESSAGE_ID.matcher(logContent);
        if (!messageId.find()) {
            return false;
        }
        return !knownIds.contains(messageId.group(1));
    }

    /**
     * The effective set of expected message ids for the CURRENT step, used to tell apart "belongs to the
     * current step" from "stale/foreign error". Prefers {@link #expectedMessageIds} (real message {@code <Id>}
     * values registered via {@link #registerExpectedMessageIds}); falls back to {@link #sentFilesContext} for
     * flows (like MQ) that pass real message ids straight into {@code startTailing}.
     */
    private List<String> knownExpectedIds() {
        return expectedMessageIds.isEmpty() ? sentFilesContext : expectedMessageIds;
    }

    /**
     * Turns a raw (possibly huge) chunk of application.log into a compact, debug-friendly report
     * highlighting the failing XML message and the exact Oracle error.
     */
    private String buildErrorReport(String logContent, String errorText) {
        StringBuilder sb = new StringBuilder();
        sb.append("Database error detected in ").append(BATCH_APPLICATION_LOG_PATH)
                .append(" while sending the message (searched for '").append(errorText).append("').\n");

        if (!sentFilesContext.isEmpty()) {
            sb.append("Sent XML file(s): ").append(String.join(", ", sentFilesContext)).append("\n");
        }

        Matcher keyType = KAFKA_KEY_TYPE.matcher(logContent);
        if (keyType.find()) {
            sb.append("Failed message type: ").append(keyType.group(1)).append("\n");
        }
        Matcher messageId = MESSAGE_ID.matcher(logContent);
        String foundMessageId = null;
        if (messageId.find()) {
            foundMessageId = messageId.group(1);
            sb.append("Message Id: ").append(foundMessageId).append("\n");
        }
        // Cross-check: the batch server processes messages asynchronously and can be backlogged, so an error
        // for an EARLIER, already-finished message/scenario can land in application.log while THIS step/
        // scenario's tail happens to be running. Be honest about this instead of silently implying the
        // CURRENT step's data caused it - that is exactly the kind of misattribution that must be avoided.
        List<String> knownIds = knownExpectedIds();
        if (foundMessageId != null && !knownIds.isEmpty() && !knownIds.contains(foundMessageId)) {
            sb.append("\n⚠ WARNING: This Message Id does NOT match any message expected from the CURRENT step ")
                    .append("(expected: ").append(String.join(", ", knownIds)).append(").\n")
                    .append("This is very likely a DELAYED/backlogged database write for an EARLIER, already-")
                    .append("finished message or scenario that only reached application.log just now due to ")
                    .append("batch processing lag - NOT necessarily caused by the current step's data. The ")
                    .append("database/application is still genuinely unhealthy and must be investigated, but do ")
                    .append("not assume the current step's message is the root cause.\n\n");
        }
        Matcher function = FAILED_FUNCTION.matcher(logContent);
        if (function.find()) {
            sb.append("Failed DB function: ").append(function.group(1)).append("\n");
        }
        Matcher table = INSERT_TABLE.matcher(logContent);
        if (table.find()) {
            sb.append("Target table: ").append(stripQuotes(table.group(1))).append("\n");
        }

        Matcher tooLarge = ORA_VALUE_TOO_LARGE.matcher(logContent);
        if (tooLarge.find()) {
            sb.append("Oracle error: ORA-").append(tooLarge.group(1)).append(" - value too large for column\n");
            sb.append("  Column : ").append(tooLarge.group(2)).append(".").append(tooLarge.group(3))
                    .append(".").append(tooLarge.group(4)).append("\n");
            sb.append("  Actual : ").append(tooLarge.group(5)).append("\n");
            sb.append("  Maximum: ").append(tooLarge.group(6)).append("\n");
        } else {
            Matcher generic = ORA_GENERIC.matcher(logContent);
            if (generic.find()) {
                sb.append("Oracle error: ").append(generic.group().trim()).append("\n");
            } else {
                Matcher exception = SQL_EXCEPTION.matcher(logContent);
                if (exception.find()) {
                    sb.append("SQL exception: ").append(exception.group(1));
                    String detail = exception.group(2);
                    if (detail != null && !detail.trim().isEmpty()) {
                        sb.append(" - ").append(detail.trim());
                    }
                    sb.append("\n");
                }
            }
        }

        Matcher sqlState = SQL_STATE.matcher(logContent);
        if (sqlState.find()) {
            sb.append("SQL state: ").append(sqlState.group(1)).append("\n");
        }
        Matcher errorCode = SQL_ERROR_CODE.matcher(logContent);
        if (errorCode.find()) {
            sb.append("SQL error code: ").append(errorCode.group(1)).append("\n");
        }
        return sb.toString();
    }

    private String stripQuotes(String value) {
        return value == null ? null : value.replace("\"", "");
    }
}


























