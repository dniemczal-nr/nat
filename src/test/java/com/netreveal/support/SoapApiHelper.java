package com.netreveal.support;

import com.util.Config;
import org.apache.commons.lang3.StringEscapeUtils;

import javax.xml.soap.MessageFactory;
import javax.xml.soap.MimeHeaders;
import javax.xml.soap.SOAPConnection;
import javax.xml.soap.SOAPConnectionFactory;
import javax.xml.soap.SOAPMessage;
import java.io.ByteArrayInputStream;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Paths;
import java.util.ArrayList;
import java.util.Base64;
import java.util.LinkedHashMap;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Map;
import java.util.Objects;
import java.util.UUID;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/**
 * Helper class containing reusable SOAP utilities used by step definitions.
 * All logic lives here — SoapApiStepDefs contains only @When annotations.
 */
public class SoapApiHelper {

    // -------------------------------------------------------------------------
    // Request building
    // -------------------------------------------------------------------------

    public static SOAPMessage createSOAPRequest(String soapMessageContent) throws Exception {
        ByteArrayInputStream inputStream = new ByteArrayInputStream(soapMessageContent.getBytes());
        MessageFactory messageFactory = MessageFactory.newInstance();
        SOAPMessage soapMessage = messageFactory.createMessage(new MimeHeaders(), inputStream);
        soapMessage.saveChanges();
        return soapMessage;
    }

    public static void addBasicAuthHeader(SOAPMessage soapMessage, String username, String password) {
        String authEncoded = Base64.getEncoder()
                .encodeToString((username + ":" + password).getBytes());
        soapMessage.getMimeHeaders().addHeader("Authorization", "Basic " + authEncoded);
    }

    // -------------------------------------------------------------------------
    // Sending
    // -------------------------------------------------------------------------

    /**
     * Sends a pre-built SOAPMessage to the given URL and returns the decoded response body.
     * The connection is always closed after the call.
     */
    public static String sendSoapMessage(SOAPMessage soapMessage, String url) throws Exception {
        SOAPConnection conn = SOAPConnectionFactory.newInstance().createConnection();
        try {
            SOAPMessage response = conn.call(soapMessage, url);
            ByteArrayOutputStream baos = new ByteArrayOutputStream();
            response.writeTo(baos);
            return StringEscapeUtils.unescapeHtml4(baos.toString("UTF-8"));
        } finally {
            try {
                conn.close();
            } catch (Exception ignored) {
            }
        }
    }

    // -------------------------------------------------------------------------
    // Response inspection
    // -------------------------------------------------------------------------

    public static boolean containsResponse(String soapResponse, String expectedCode) {
        try {
            return soapResponse.contains("<![CDATA[" + expectedCode + "]]>")
                    || soapResponse.matches("(?s).*\\bcode\\|" + Pattern.quote(expectedCode) + "\\b.*");
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    public static boolean containsHit(String soapResponse) {
        return containsResponse(soapResponse, "HIT");
    }

    public static boolean containsNoHit(String soapResponse) {
        return containsResponse(soapResponse, "NOHIT");
    }

    public static boolean containsPropertyKeyValue(String soapResponse, String key, String value) {
        try {
            String pattern = "<key><!\\[CDATA\\[" + Pattern.quote(key) + "\\]\\]></key>"
                    + "[\\s\\S]*?<value><!\\[CDATA\\[" + Pattern.quote(value) + "\\]\\]></value>";
            return Pattern.compile(pattern).matcher(soapResponse).find();
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    // -------------------------------------------------------------------------
    // Transaction ID extraction
    // -------------------------------------------------------------------------

    /**
     * Writes the SOAP response to a temp file and delegates extraction to {@link TestDataHandler}.
     * Falls back to pipe-delimited extraction if needed.
     */
    public static List<String> extractTrxIds(String message, String fileNameHint) {
        List<String> ids = new ArrayList<>();
        java.nio.file.Path responseFile = null;
        try {
            // Use a system temp file (auto-cleaned) instead of writing soap_response_*.xml into the repo root.
            responseFile = Files.createTempFile("soap_response_", ".xml");
            Files.write(responseFile, message.getBytes());
            ids = TestDataHandler.getInstance().extractTrxIdsFromResponseFile(responseFile.toString());
            if (ids.isEmpty()) {
                ids = extractTrxIdsFromPipeDelimited(message);
            }
            if (ids.isEmpty()) {
                ids = extractTrxIdsFromPropertyBlock(message);
            }
        } catch (Exception e) {
            System.err.println("Warning: Could not extract trxIds from response for "
                    + fileNameHint + ": " + e.getMessage());
            e.printStackTrace();
        } finally {
            if (responseFile != null) {
                try {
                    Files.deleteIfExists(responseFile);
                } catch (IOException ignored) {
                    // best-effort cleanup; a leftover temp file in the OS temp dir is harmless
                }
            }
        }
        return ids;
    }

    public static List<String> extractTrxIdsFromPipeDelimited(String message) {
        List<String> ids = new ArrayList<>();
        int start = message.indexOf("<ns5:return>");
        int end = message.indexOf("</ns5:return>");
        if (start == -1 || end == -1 || end <= start) {
            return ids;
        }
        String inner = message.substring(start + "<ns5:return>".length(), end).trim();
        for (String line : inner.split("\\r?\\n")) {
            String[] parts = line.trim().split("\\|");
            if (parts.length >= 8 && "trxId".equalsIgnoreCase(parts[parts.length - 2])) {
                ids.add(parts[parts.length - 1]);
            }
        }
        return ids;
    }

    /**
     * Extracts transaction IDs from the XML property-block format used by RT2 responses.
     * Looks for {@code <key><![CDATA[WlmGroupTransactionId]]></key>} followed by a value element.
     */
    public static List<String> extractTrxIdsFromPropertyBlock(String message) {
        List<String> ids = new ArrayList<>();
        Pattern pattern = Pattern.compile(
                "<key><!\\[CDATA\\[WlmGroupTransactionId]]></key>\\s*<value><!\\[CDATA\\[([^]]+)]]></value>",
                Pattern.CASE_INSENSITIVE);
        Matcher matcher = pattern.matcher(message);
        while (matcher.find()) {
            String id = matcher.group(1).trim();
            if (!id.isEmpty() && !ids.contains(id)) {
                ids.add(id);
                System.out.println("DEBUG: Extracted WlmGroupTransactionId: " + id);
            }
        }
        return ids;
    }

    // -------------------------------------------------------------------------
    // Message-ID extraction from SOAP content
    // -------------------------------------------------------------------------

    private static final Pattern[] MESSAGE_ID_PATTERNS = {
            Pattern.compile("<Id>(.*?)</Id>", Pattern.CASE_INSENSITIVE),
            Pattern.compile("<soap:messageId>(.*?)</soap:messageId>", Pattern.CASE_INSENSITIVE),
            Pattern.compile("<MessageId>(.*?)</MessageId>", Pattern.CASE_INSENSITIVE)
    };

    /**
     * Extracts unique message IDs from raw SOAP XML content.
     */
    public static List<String> extractMessageIds(String soapContent) {
        List<String> ids = new ArrayList<>();
        for (Pattern p : MESSAGE_ID_PATTERNS) {
            Matcher m = p.matcher(soapContent);
            while (m.find()) {
                String id = m.group(1).trim();
                if (!id.isEmpty() && !ids.contains(id)) {
                    ids.add(id);
                }
            }
        }
        return ids;
    }

    /**
     * Registers the message {@code <Id>} value(s) found in the raw SOAP content with the batch log tailer,
     * BEFORE sending, so that any SQL/DB error later found in application.log can be correctly matched against
     * the messages THIS step actually sent (as opposed to being mistaken for a stale/delayed error from an
     * earlier, unrelated step). Without this, {@code startTailing(fileNames)} alone is not enough for SOAP
     * flows: the display context passed there is human-readable XML file names, which never match the actual
     * {@code <Id>} extracted from application.log.
     */
    private static void registerExpectedIds(String soapContent) {
        BatchApplicationLogTailer.getInstance().registerExpectedMessageIds(extractMessageIds(soapContent));
    }

    /** Overload: registers already-known message id(s) directly (e.g. a generated unique id). */
    private static void registerExpectedIds(List<String> ids) {
        BatchApplicationLogTailer.getInstance().registerExpectedMessageIds(ids);
    }

    // -------------------------------------------------------------------------
    // File reading
    // -------------------------------------------------------------------------

    public static String readMessagesFromFile(String filename) {
        try {
            return Files.readString(Paths.get(filename)).trim();
        } catch (IOException e) {
            e.printStackTrace();
            System.err.println("Failed to read the file: " + filename);
            return "";
        }
    }

    // -------------------------------------------------------------------------
    // URL / label / failure helpers
    // -------------------------------------------------------------------------

    /** Returns RT1, RT2 or RT3 endpoint URL based on the target string. */
    public static String resolveUrl(String rtTarget) {
        if ("RT2".equalsIgnoreCase(rtTarget)) {
            return Config.getSoapServerHostRt2();
        }
        if ("RT3".equalsIgnoreCase(rtTarget)) {
            return Config.getSoapServerHostRt3();
        }
        return Config.getSoapServerHost();
    }

    public static String buildRunLabel(String fileName, int run, int total) {
        return total > 1 ? fileName.trim() + " [run " + run + "/" + total + "]" : fileName.trim();
    }

    public static void throwIfFailures(Map<String, String> failures, int totalSent, String context) {
        if (failures.isEmpty()) {
            return;
        }
        // Showstopper: if any error is present in the batch application.log it is the root cause of these
        // failures - fail with it immediately (e.g. ORA-12899) instead of the generic "response did not match",
        // regardless of the expected HIT/NOHIT result.
        BatchApplicationLogTailer.getInstance().assertNoSqlErrorInLog();
        StringBuilder report = new StringBuilder();
        report.append(failures.size()).append(" out of ").append(totalSent)
                .append(" SOAP message(s) failed (").append(context).append("):\n");
        for (Map.Entry<String, String> entry : failures.entrySet()) {
            report.append("  - ").append(entry.getKey()).append(" => ").append(entry.getValue()).append("\n");
        }
        System.err.println(report);
        throw new AssertionError(report.toString());
    }

    /**
     * Splits SOAP file content into individual {@code <Message>} blocks.
     * Returns the whole content as a single element when no blocks are found.
     */
    public static List<String> splitIntoMessageBlocks(String fileContent) {
        Pattern p = Pattern.compile("<Message>.*?</Message>", Pattern.DOTALL | Pattern.CASE_INSENSITIVE);
        Matcher m = p.matcher(fileContent);
        List<String> blocks = new ArrayList<>();
        while (m.find()) {
            blocks.add(m.group());
        }
        if (blocks.isEmpty()) {
            blocks.add(fileContent);
        }
        return blocks;
    }

    /**
     * Returns {@code [modifiedMessage, uniqueId]}.
     * Modifies {@code <soap:messageId>} if present, otherwise falls back to {@code <Id>}.
     */
    public static String[] makeUniqueMessage(String rawMessage, String uniqueSuffix) {
        Matcher msgIdMatcher = Pattern.compile("<soap:messageId>(.*?)</soap:messageId>").matcher(rawMessage);
        if (msgIdMatcher.find()) {
            String newId = msgIdMatcher.group(1) + "_" + uniqueSuffix;
            return new String[]{
                    rawMessage.replaceFirst("(<soap:messageId>)(.*?)(</soap:messageId>)", "$1" + newId + "$3"), newId};
        }
        Matcher idMatcher = Pattern.compile("<Message>\\s*<Id>(.*?)</Id>").matcher(rawMessage);
        String originalId = idMatcher.find() ? idMatcher.group(1) : "AUTOTEST";
        String newId = originalId + "_" + uniqueSuffix;
        return new String[]{
                rawMessage.replaceFirst("(<Message>\\s*<Id>)(.*?)(</Id>)", "$1" + newId + "$3"), newId};
    }

    // -------------------------------------------------------------------------
    // High-level send flows (formerly private helpers in SoapApiStepDefs)
    // -------------------------------------------------------------------------

    /**
     * Handles the comma-separated-file-list variant (single string param step).
     * Appends trxIds to any already stored in ScenarioDataContainer.
     */
    public static void sendMultipleFilesAndRememberTrxIds(String messageFiles, String HitNoHit,
                                                          SvnClient svnClient) throws Exception {
        List<String> files = List.of(messageFiles.split(","));
        ScenarioDataContainer sc = ScenarioDataContainer.getInstance();

        String existingIdsStr = sc.getValue("transactionIds");
        List<String> allTrxIds = new ArrayList<>();
        if (existingIdsStr != null && !existingIdsStr.isEmpty()) {
            for (String id : existingIdsStr.replaceAll("[\\[\\]\\s]", "").split(",")) {
                if (!id.isEmpty()) {
                    allTrxIds.add(id);
                }
            }
        }

        for (String messagesFileName : files) {
            String soapMessageContent = svnClient.getFileContentFromSvnRepository(
                    Config.getSvnRealTimeTestMessagesDirectory(), messagesFileName.trim());
            String message = sendToUrlRaw(soapMessageContent, Config.getSoapServerHost());
            System.out.println(message);
            allTrxIds.addAll(extractTrxIds(message, messagesFileName));
            if (Objects.equals(HitNoHit, "HIT")) {
                if (!containsHit(message)) {
                    throw new AssertionError("Expected HIT but response did not match. Snippet: " + snippet(message));
                }
            } else {
                if (!containsNoHit(message)) {
                    throw new AssertionError("Expected NOHIT but response did not match. Snippet: " + snippet(message));
                }
            }
        }
        sc.putValue("transactionIds", String.join(",", allTrxIds));
        System.out.println("DEBUG: All remembered transaction IDs so far: " + allTrxIds);
    }

    /**
     * Sends each file exclusively to RT2 {@code times} times, collects trxIds and messageIds,
     * stores results in {@link ScenarioDataContainer} / {@link CommonDataHolder}.
     */
    public static void doSendAndRememberRt2OnlyNTimes(String HitNoHit, List<String> files, int times,
                                                      SvnClient svnClient) throws Exception {
        ScenarioDataContainer.clearTransactionIds();
        ScenarioDataContainer.getInstance().putValue("transactionIds", "");

        List<String> allTrxIds = new ArrayList<>();
        List<String> allMessageIds = new ArrayList<>();
        Map<String, String> failures = new LinkedHashMap<>();

        for (String messagesFileName : files) {
            String soapMessageContent = svnClient.getFileContentFromSvnRepository(
                    Config.getSvnRealTimeTestMessagesDirectory(), messagesFileName.trim());

            System.out.println("DEBUG: [RT2] SOAP message content length: " + soapMessageContent.length() + " characters");
            System.out.println("DEBUG: [RT2] First 500 chars: "
                    + soapMessageContent.substring(0, Math.min(500, soapMessageContent.length())));
            registerExpectedIds(soapMessageContent);

            for (String id : extractMessageIds(soapMessageContent)) {
                if (!allMessageIds.contains(id)) {
                    allMessageIds.add(id);
                }
            }
            System.out.println("DEBUG: [RT2] Total unique message IDs found: " + allMessageIds.size());

            for (int i = 1; i <= times; i++) {
                String runLabel = buildRunLabel(messagesFileName, i, times);
                String messageRt2 = sendToUrl(soapMessageContent, Config.getSoapServerHostRt2(),
                        runLabel, "RT2", failures);
                if (messageRt2 != null) {
                    allTrxIds.addAll(extractTrxIds(messageRt2, runLabel));
                    validateHitNoHit(messageRt2, HitNoHit, runLabel + " [RT2]", failures);
                }
            }
        }

        persistResults(allTrxIds, allMessageIds);
        System.out.println("DEBUG: [RT2] All remembered transaction IDs so far: " + allTrxIds);

        if (!failures.isEmpty()) {
            throwIfFailures(failures, files.size() * times, "expected " + HitNoHit);
        }
    }

    /**
     * Sends each file exclusively to RT2, collects trxIds and messageIds,
     * stores results in {@link ScenarioDataContainer} / {@link CommonDataHolder}.
     */
    public static void doSendAndRememberRt2Only(String HitNoHit, List<String> files,
                                                SvnClient svnClient) throws Exception {
        ScenarioDataContainer.clearTransactionIds();
        ScenarioDataContainer.getInstance().putValue("transactionIds", "");

        List<String> allTrxIds = new ArrayList<>();
        List<String> allMessageIds = new ArrayList<>();
        Map<String, String> failures = new LinkedHashMap<>();

        for (String messagesFileName : files) {
            String soapMessageContent = svnClient.getFileContentFromSvnRepository(
                    Config.getSvnRealTimeTestMessagesDirectory(), messagesFileName.trim());

            System.out.println("DEBUG: [RT2] SOAP message content length: " + soapMessageContent.length() + " characters");
            System.out.println("DEBUG: [RT2] First 500 chars: "
                    + soapMessageContent.substring(0, Math.min(500, soapMessageContent.length())));
            registerExpectedIds(soapMessageContent);

            for (String id : extractMessageIds(soapMessageContent)) {
                if (!allMessageIds.contains(id)) {
                    allMessageIds.add(id);
                }
            }
            System.out.println("DEBUG: [RT2] Total unique message IDs found: " + allMessageIds.size());

            String messageRt2 = sendToUrl(soapMessageContent, Config.getSoapServerHostRt2(),
                    messagesFileName, "RT2", failures);
            if (messageRt2 != null) {
                allTrxIds.addAll(extractTrxIds(messageRt2, messagesFileName));
                validateHitNoHit(messageRt2, HitNoHit, messagesFileName + " [RT2]", failures);
            }
        }

        persistResults(allTrxIds, allMessageIds);
        System.out.println("DEBUG: [RT2] All remembered transaction IDs so far: " + allTrxIds);

        if (!failures.isEmpty()) {
            throwIfFailures(failures, files.size(), "expected " + HitNoHit);
        }
    }

    /**
     * Sends each file exclusively to RT3, collects trxIds and messageIds,
     * stores results in {@link ScenarioDataContainer} / {@link CommonDataHolder}.
     */
    public static void doSendAndRememberRt3Only(String HitNoHit, List<String> files,
                                                SvnClient svnClient) throws Exception {
        ScenarioDataContainer.clearTransactionIds();
        ScenarioDataContainer.getInstance().putValue("transactionIds", "");

        List<String> allTrxIds = new ArrayList<>();
        List<String> allMessageIds = new ArrayList<>();
        Map<String, String> failures = new LinkedHashMap<>();

        for (String messagesFileName : files) {
            String soapMessageContent = svnClient.getFileContentFromSvnRepository(
                    Config.getSvnRealTimeTestMessagesDirectory(), messagesFileName.trim());

            System.out.println("DEBUG: [RT3] SOAP message content length: " + soapMessageContent.length() + " characters");
            System.out.println("DEBUG: [RT3] First 500 chars: "
                    + soapMessageContent.substring(0, Math.min(500, soapMessageContent.length())));
            registerExpectedIds(soapMessageContent);

            for (String id : extractMessageIds(soapMessageContent)) {
                if (!allMessageIds.contains(id)) {
                    allMessageIds.add(id);
                }
            }
            System.out.println("DEBUG: [RT3] Total unique message IDs found: " + allMessageIds.size());

            String messageRt3 = sendToUrl(soapMessageContent, Config.getSoapServerHostRt3(),
                    messagesFileName, "RT3", failures);
            if (messageRt3 != null) {
                allTrxIds.addAll(extractTrxIds(messageRt3, messagesFileName));
                validateHitNoHit(messageRt3, HitNoHit, messagesFileName + " [RT3]", failures);
            }
        }

        persistResults(allTrxIds, allMessageIds);
        System.out.println("DEBUG: [RT3] All remembered transaction IDs so far: " + allTrxIds);

        if (!failures.isEmpty()) {
            throwIfFailures(failures, files.size(), "expected " + HitNoHit);
        }
    }

    /**
     * Sends each file to RT1 (and optionally RT2), collects trxIds and messageIds,
     * stores results in {@link ScenarioDataContainer} / {@link CommonDataHolder}.
     */
    public static void doSendAndRemember(String HitNoHit, List<String> files, boolean sendToRt2,
                                         SvnClient svnClient) throws Exception {
        ScenarioDataContainer.clearTransactionIds();
        ScenarioDataContainer.getInstance().putValue("transactionIds", "");

        List<String> allTrxIds = new ArrayList<>();
        List<String> allMessageIds = new ArrayList<>();
        Map<String, String> failures = new LinkedHashMap<>();

        for (String messagesFileName : files) {
            String soapMessageContent = svnClient.getFileContentFromSvnRepository(
                    Config.getSvnRealTimeTestMessagesDirectory(), messagesFileName.trim());

            System.out.println("DEBUG: SOAP message content length: " + soapMessageContent.length() + " characters");
            System.out.println("DEBUG: First 500 chars of SOAP content: "
                    + soapMessageContent.substring(0, Math.min(500, soapMessageContent.length())));
            registerExpectedIds(soapMessageContent);

            for (String id : extractMessageIds(soapMessageContent)) {
                if (!allMessageIds.contains(id)) {
                    allMessageIds.add(id);
                }
            }
            System.out.println("DEBUG: Total unique message IDs found in SOAP content: " + allMessageIds.size());

            String messageRt1 = sendToUrl(soapMessageContent, Config.getSoapServerHost(),
                    messagesFileName, "RT1", failures);
            if (messageRt1 != null) {
                allTrxIds.addAll(extractTrxIds(messageRt1, messagesFileName));
                validateHitNoHit(messageRt1, HitNoHit, messagesFileName + " [RT1]", failures);
            }

            if (sendToRt2) {
                String messageRt2 = sendToUrl(soapMessageContent, Config.getSoapServerHostRt2(),
                        messagesFileName, "RT2", failures);
                if (messageRt2 != null) {
                    allTrxIds.addAll(extractTrxIds(messageRt2, messagesFileName + "_rt2"));
                    validateHitNoHit(messageRt2, HitNoHit, messagesFileName + " [RT2]", failures);
                }
            }
        }

        persistResults(allTrxIds, allMessageIds);
        System.out.println("DEBUG: All remembered transaction IDs so far: " + allTrxIds);

        if (!failures.isEmpty()) {
            int totalExpected = sendToRt2 ? files.size() * 2 : files.size();
            throwIfFailures(failures, totalExpected, "expected " + HitNoHit);
        }
    }

    /**
     * Sends each file to RT1 {@code times} times, validates result code, reports all failures.
     * When {@code HitNoHit} is {@code "HIT"} it additionally confirms in the database that an alert was
     * created in ALERT_HEADER for every collected transaction ID (AT_TRANSACTION_GROUP_ID).
     */
    public static void sendMessagesFromFiles(String HitNoHit, List<String> files, int times,
                                             SvnClient svnClient) throws Exception {
        Map<String, String> failures = new LinkedHashMap<>();
        List<String> allTrxIds = new ArrayList<>();
        for (String messagesFileName : files) {
            String soapMessageContent = svnClient.getFileContentFromSvnRepository(
                    Config.getSvnRealTimeTestMessagesDirectory(), messagesFileName.trim());
            registerExpectedIds(soapMessageContent);
            for (int i = 1; i <= times; i++) {
                String runLabel = buildRunLabel(messagesFileName, i, times);
                try {
                    String message = sendToUrlRaw(soapMessageContent, Config.getSoapServerHost());
                    System.out.println(message);
                    if (!containsResponse(message, HitNoHit)) {
                        failures.put(runLabel, "Expected " + HitNoHit + " but response did not match. Snippet: "
                                + snippet(message));
                    } else {
                        allTrxIds.addAll(extractTrxIds(message, runLabel));
                    }
                } catch (Exception e) {
                    System.err.println("Error while processing " + runLabel + ": " + e.getMessage());
                    failures.put(runLabel, "Exception: " + e.getMessage());
                }
            }
        }
        throwIfFailures(failures, files.size() * times, HitNoHit);

        if ("HIT".equals(HitNoHit)) {
            // Step 3 (SHOWSTOPPER): now that we have the HIT response(s) and know which message(s)/trxId(s)
            // they concern, verify the batch application.log FIRST - before touching the DB at all. Any SQL/DB
            // error here (e.g. ORA-12899) is the root cause and must stop the flow immediately; only if the
            // log is clean do we proceed to the (costly) DB lookup in verifyHitsInDatabase() below.
            System.out.println("\n🔎 APPLICATION.LOG VERIFICATION STARTED (must pass before the DB lookup)...");
            BatchApplicationLogTailer.getInstance().assertNoSqlErrorAppeared();
            BatchApplicationLogTailer.getInstance().assertNoSqlErrorInLog();
            System.out.println("✅ APPLICATION.LOG VERIFICATION PASSED - no SQL/DB error detected.\n");

            // Step 4: DB lookup - the FINAL confirmation that the alert was actually persisted.
            verifyHitsInDatabase(allTrxIds);
        }
    }

    /**
     * Sends each file to the given RT target {@code times} times, validates the expected response code.
     */
    public static void sendMessagesExpectingCode(String rtTarget, String expectedCode,
                                                 List<String> files, int times,
                                                 SvnClient svnClient) throws Exception {
        String url = resolveUrl(rtTarget);
        Map<String, String> failures = new LinkedHashMap<>();
        for (String messagesFileName : files) {
            String soapMessageContent = svnClient.getFileContentFromSvnRepository(
                    Config.getSvnRealTimeTestMessagesDirectory(), messagesFileName.trim());
            for (int i = 1; i <= times; i++) {
                String runLabel = buildRunLabel(messagesFileName, i, times);
                try {
                    String message = sendToUrlRaw(soapMessageContent, url);
                    System.out.println(message);
                    if (!containsResponse(message, expectedCode)) {
                        failures.put(runLabel, "Expected [" + expectedCode + "] but response did not match. Snippet: "
                                + snippet(message));
                    }
                } catch (Exception e) {
                    System.err.println("Error while processing " + runLabel + ": " + e.getMessage());
                    failures.put(runLabel, "Exception: " + e.getMessage());
                }
            }
        }
        throwIfFailures(failures, files.size() * times, "expected [" + expectedCode + "]");
    }

    /**
     * Sends each file to the given RT target {@code times} times,
     * validates that the response contains the expected key=value property.
     */
    public static void sendMessagesExpectingKeyValue(String rtTarget, String expectedKey, String expectedValue,
                                                     List<String> files, int times,
                                                     SvnClient svnClient) throws Exception {
        String url = resolveUrl(rtTarget);
        Map<String, String> failures = new LinkedHashMap<>();
        for (String messagesFileName : files) {
            String soapMessageContent = svnClient.getFileContentFromSvnRepository(
                    Config.getSvnRealTimeTestMessagesDirectory(), messagesFileName.trim());
            for (int i = 1; i <= times; i++) {
                String runLabel = buildRunLabel(messagesFileName, i, times);
                try {
                    String message = sendToUrlRaw(soapMessageContent, url);
                    System.out.println(message);
                    if (containsResponse(message, "NOHIT")) {
                        failures.put(runLabel, "NOHIT received (expected [" + expectedKey + "]=[" + expectedValue
                                + "]). Snippet: " + snippet(message));
                    } else if (!containsPropertyKeyValue(message, expectedKey, expectedValue)) {
                        failures.put(runLabel, "Expected property [" + expectedKey + "]=[" + expectedValue
                                + "] but not found. Snippet: " + snippet(message));
                    }
                } catch (Exception e) {
                    System.err.println("Error while processing " + runLabel + ": " + e.getMessage());
                    failures.put(runLabel, "Exception: " + e.getMessage());
                }
            }
        }
        throwIfFailures(failures, files.size() * times,
                "expected [" + expectedKey + "]=[" + expectedValue + "]");
    }

    /**
     * Sends each message block with a unique ID to RT1, stores results.
     */
    public static void sendUniqueMessages(String HitNoHit, List<String> files, SvnClient svnClient) throws Exception {
        sendUniqueMessagesToUrl(HitNoHit, files, svnClient, Config.getSoapServerHost(), "RT1");
    }

    /**
     * Sends each message block with a unique ID exclusively to RT2, stores results.
     */
    public static void sendUniqueMessagesToRt2(String HitNoHit, List<String> files, SvnClient svnClient) throws Exception {
        sendUniqueMessagesToUrl(HitNoHit, files, svnClient, Config.getSoapServerHostRt2(), "RT2");
    }

    /**
     * Sends each message block with a unique ID exclusively to RT3, stores results.
     */
    public static void sendUniqueMessagesToRt3(String HitNoHit, List<String> files, SvnClient svnClient) throws Exception {
        sendUniqueMessagesToUrl(HitNoHit, files, svnClient, Config.getSoapServerHostRt3(), "RT3");
    }

    private static void sendUniqueMessagesToUrl(String HitNoHit, List<String> files, SvnClient svnClient,
                                                String url, String targetLabel) throws Exception {
        ScenarioDataContainer.clearTransactionIds();
        ScenarioDataContainer.getInstance().putValue("transactionIds", "");

        List<String> allTrxIds = new ArrayList<>();
        List<String> allMessageIds = new ArrayList<>();

        for (String messagesFileName : files) {
            String fileContent = svnClient.getFileContentFromSvnRepository(
                    Config.getSvnRealTimeTestMessagesDirectory(), messagesFileName.trim());

            for (String rawMessage : splitIntoMessageBlocks(fileContent)) {
                String uniqueSuffix = UUID.randomUUID().toString().replaceAll("[^A-Za-z0-9]", "").substring(0, 4);
                String[] modified = makeUniqueMessage(rawMessage, uniqueSuffix);
                String uniqueMessage = modified[0];
                String uniqueId = modified[1];

                CommonDataHolder.getInstance().setWlmTfRawMessage(uniqueMessage);
                CommonDataHolder.getInstance().setWlmTfRawMessageId(uniqueId);
                allMessageIds.add(uniqueId);
                registerExpectedIds(java.util.List.of(uniqueId));

                try {
                    String message = sendToUrlRaw(uniqueMessage, url);
                    System.out.println("[" + targetLabel + "] " + message);
                    allTrxIds.addAll(extractTrxIds(message, messagesFileName));
                    if (Objects.equals(HitNoHit, "HIT")) {
                        if (!containsHit(message)) {
                            throw new AssertionError("Expected HIT but got: " + snippet(message));
                        }
                    } else {
                        if (!containsNoHit(message)) {
                            throw new AssertionError("Expected NOHIT but got: " + snippet(message));
                        }
                    }
                } catch (AssertionError ae) {
                    throw ae;
                } catch (Exception e) {
                    System.err.println("Error occurred: " + e.getMessage());
                    e.printStackTrace();
                }
                System.out.println("Unique MessageId Value: " + uniqueId);
            }
        }

        persistResults(allTrxIds, allMessageIds);
        System.out.println("DEBUG: All remembered transaction IDs so far: " + allTrxIds);
    }

    // -------------------------------------------------------------------------
    // Internal helpers
    // -------------------------------------------------------------------------

    /** Builds, authenticates and sends SOAP content to a URL; returns decoded response. */
    private static String sendToUrlRaw(String soapMessageContent, String url) throws Exception {
        SOAPMessage soapMessage = createSOAPRequest(soapMessageContent);
        addBasicAuthHeader(soapMessage, Config.getSoapUsername(), Config.getSoapPassword());
        return sendSoapMessage(soapMessage, url);
    }

    /** Like {@link #sendToUrlRaw} but records failures instead of throwing. Returns {@code null} on error. */
    public static String sendToUrl(String soapMessageContent, String url, String fileName,
                                   String target, Map<String, String> failures) {
        try {
            String message = sendToUrlRaw(soapMessageContent, url);
            System.out.println(message);
            return message;
        } catch (Exception e) {
            System.err.println("Error during SOAP call [" + target + "] for " + fileName + ": " + e.getMessage());
            e.printStackTrace();
            failures.put(fileName + " [" + target + "]", "SOAP call failed: " + e.getMessage());
            return null;
        }
    }

    /** Checks HIT/NOHIT expectation; on mismatch records the error in {@code failures}. */
    public static void validateHitNoHit(String message, String HitNoHit, String label,
                                        Map<String, String> failures) {
        boolean passed = Objects.equals(HitNoHit, "HIT") ? containsHit(message) : containsNoHit(message);
        if (!passed) {
            failures.put(label, "Expected " + HitNoHit + " but response did not match. Snippet: " + snippet(message));
        }
    }

    /**
     * Confirms a HIT in the database: verifies that an alert exists in ALERT_HEADER for every collected
     * transaction ID (AT_TRANSACTION_GROUP_ID, i.e. the {@code <trxId>} value).
     *
     * <p>Polls the database at most twice, since alerts are persisted asynchronously after the SOAP response
     * is produced. The lookup handles a single transaction as well as very large batches (thousands of Ids).
     *
     * @param trxIds transaction IDs collected from the SOAP responses
     * @throws AssertionError        if no alert is found for at least one trxId
     * @throws IllegalStateException if no trxId was collected at all
     */
    /**
     * DB lookup - the FINAL confirmation that an alert was created in ALERT_HEADER for every collected
     * transaction id (AT_TRANSACTION_GROUP_ID). Callers are expected to have already verified the batch
     * application.log is clean (SHOWSTOPPER) BEFORE calling this, since a processing/DB error found there is
     * always the root cause and must stop the flow before this potentially costly poll even starts.
     */
    public static void verifyHitsInDatabase(List<String> trxIds) {
        if (trxIds == null || trxIds.isEmpty()) {
            throw new IllegalStateException("No trxId (AT_TRANSACTION_GROUP_ID) collected from SOAP responses "
                    + "for DB verification in ALERT_HEADER.");
        }

        List<String> idsToVerify = new ArrayList<>(new LinkedHashSet<>(trxIds));
        System.out.println("\n🗄️  DB VERIFICATION STARTED for " + idsToVerify.size()
                + " trxId(s) in ALERT_HEADER (AT_TRANSACTION_GROUP_ID)...");

        // Alerts are generated asynchronously and keep appearing over time, so poll with quick successive
        // queries for as long as progress is made, and give up only after several no-progress checks.
        // Keep a generous window (~60s) while polling frequently so the alert is picked up as soon as it appears.
        int maxEmptyAttempts = 20;
        int delayBetweenAttemptsSeconds = 3;
        List<String> notFoundInDb = DatabaseDataHandler.getInstance()
                .verifyAlertsExistForAtTransactionGroupIds(idsToVerify, maxEmptyAttempts,
                        delayBetweenAttemptsSeconds);

        if (!notFoundInDb.isEmpty()) {
            throw new AssertionError("HIT not confirmed in DB: no ALERT_HEADER row (alert) found for "
                    + notFoundInDb.size() + " trxId(s) [AT_TRANSACTION_GROUP_ID]: " + notFoundInDb);
        }

        System.out.println("\n✅ DB VERIFICATION PASSED! Alerts confirmed in ALERT_HEADER for all "
                + idsToVerify.size() + " trxId(s).\n");
    }

    /** Persists trxIds and messageIds into {@link ScenarioDataContainer} and {@link CommonDataHolder}. */
    private static void persistResults(List<String> allTrxIds, List<String> allMessageIds) {
        if (!allMessageIds.isEmpty()) {
            CommonDataHolder.getInstance().setWlmTfRawMessageIds(allMessageIds);
            System.out.println("DEBUG: Stored " + allMessageIds.size() + " message IDs in CommonDataHolder: " + allMessageIds);
        }
        ScenarioDataContainer.getInstance().putValue("transactionIds", String.join(",", allTrxIds));
        if (!allTrxIds.isEmpty()) {
            ScenarioDataContainer.getInstance().putValue("currentTransactionId", allTrxIds.get(0));
        }
        if (!allMessageIds.isEmpty()) {
            ScenarioDataContainer.getInstance().putValue("messageId", allMessageIds.get(0));
        }
    }

    private static String snippet(String message) {
        return message.length() > 500 ? message.substring(0, 500) + "..." : message;
    }
}

