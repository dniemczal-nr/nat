package com.netreveal.support;

import com.fasterxml.jackson.core.type.TypeReference;
import com.fasterxml.jackson.databind.ObjectMapper;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;

import java.io.IOException;
import java.nio.file.Files;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.util.ArrayList;
import java.util.Comparator;
import java.util.List;
import java.util.Map;

import static com.google.common.truth.Truth.assertThat;

/**
 * Support class for ISPREYLGEP-69 – Customer fingerprint field coverage.
 *
 * <p>Encapsulates all DB-interaction logic for GEP-69 positive and negative fingerprint scenarios:
 * <ul>
 *   <li>Storing pre-load state for {@code CUSTOMERS.FP_CDD},
 *       {@code CUSTOMER_DYNAMIC.NEED_RESCORE_FLAG} and
 *       {@code CUSTOMER_DYNAMIC.NEED_RESCORE_TIMESTAMP}</li>
 *   <li>Asserting that fingerprint fields cause these values to change (positive cases)</li>
 *   <li>Asserting that non-fingerprint fields leave these values unchanged (negative cases)</li>
 * </ul>
 *
 * <p>Customer IDs are derived deterministically from the test-case key using the same
 * SHA-1 algorithm as the Python generator ({@code GEP-69-customers.py}):
 * <pre>SHA1("GEP69_" + caseKey).hexUpperCase()[0..25]</pre>
 *
 * <p>Negative case keys are derived at runtime from {@code filespec_CUSTOMERS.json} by
 * subtracting all known fingerprint feed fields and the mandatory identity fields.
 */
public class Gep69FingerprintSupport {

    private static final Logger logger = LogManager.getLogger(Gep69FingerprintSupport.class);

    // -----------------------------------------------------------------------
    // Public API – called from DatabaseStepDefs step-def methods
    // -----------------------------------------------------------------------

    /**
     * Stores current {@code FP_CDD}, {@code NEED_RESCORE_FLAG} and {@code NEED_RESCORE_TIMESTAMP}
     * for each of the supplied case keys so they can be compared after the POST file is loaded.
     */
    public void rememberStateForCases(List<String> caseKeys) {
        ScenarioDataContainer container = ScenarioDataContainer.getInstance();
        for (String caseKey : caseKeys) {
            rememberState(caseKey, container);
        }
    }

    /**
     * Stores state for every negative (non-fingerprint) case derived from the filespec.
     */
    public void rememberAllNegativeStates() {
        ScenarioDataContainer container = ScenarioDataContainer.getInstance();
        for (String caseKey : buildNegativeCaseKeys()) {
            rememberState(caseKey, container);
        }
    }

    /**
     * Stores state for every positive (fingerprint) case.
     */
    public void rememberAllPositiveStates() {
        ScenarioDataContainer container = ScenarioDataContainer.getInstance();
        for (String caseKey : Gep69FingerprintCatalog.POSITIVE_CASE_KEYS) {
            rememberState(caseKey, container);
        }
    }

    /**
     * Asserts positive fingerprint cases: {@code FP_CDD} changed,
     * {@code NEED_RESCORE_FLAG = 'Y'} and {@code NEED_RESCORE_TIMESTAMP} advanced past the
     * saved database timestamp.
     */
    public void assertPositiveCases(List<String> caseKeys, String savedTimestamp) {
        ScenarioDataContainer container = ScenarioDataContainer.getInstance();
        for (String caseKey : caseKeys) {
            assertPositiveCase(caseKey, container, savedTimestamp);
        }
    }

    /**
     * Asserts negative fingerprint cases: {@code FP_CDD}, {@code NEED_RESCORE_FLAG} and
     * {@code NEED_RESCORE_TIMESTAMP} are all unchanged, and the timestamp was NOT updated
     * after the saved database timestamp.
     */
    public void assertAllNegativeCases(String savedTimestamp) {
        ScenarioDataContainer container = ScenarioDataContainer.getInstance();
        for (String caseKey : buildNegativeCaseKeys()) {
            assertNegativeCase(caseKey, container, savedTimestamp);
        }
    }

    /**
     * Asserts all positive (fingerprint) cases.
     */
    public void assertAllPositiveCases(String savedTimestamp) {
        ScenarioDataContainer container = ScenarioDataContainer.getInstance();
        for (String caseKey : Gep69FingerprintCatalog.POSITIVE_CASE_KEYS) {
            assertPositiveCase(caseKey, container, savedTimestamp);
        }
    }

    // -----------------------------------------------------------------------
    // Private implementation
    // -----------------------------------------------------------------------

    private void rememberState(String caseKey, ScenarioDataContainer container) {
        String customerId = customerId(caseKey);
        verifyCustomerExists(customerId, caseKey);
        container.putValue(stateKey(caseKey, "FP_CDD"), queryFpCdd(customerId));
        container.putValue(stateKey(caseKey, "NEED_RESCORE_FLAG"), queryNeedRescoreFlag(customerId));
        container.putValue(stateKey(caseKey, "NEED_RESCORE_TIMESTAMP"), queryNeedRescoreTimestamp(customerId));
        logger.info("Stored GEP-69 state for case {} / customer {}", caseKey, customerId);
    }

    private void assertPositiveCase(String caseKey, ScenarioDataContainer container, String savedTimestamp) {
        String customerId = customerId(caseKey);

        String previousFpCdd      = container.getValue(stateKey(caseKey, "FP_CDD"));
        String previousRescoreFlag = container.getValue(stateKey(caseKey, "NEED_RESCORE_FLAG"));
        String previousTimestamp   = container.getValue(stateKey(caseKey, "NEED_RESCORE_TIMESTAMP"));

        String currentFpCdd      = queryFpCdd(customerId);
        String currentRescoreFlag = queryNeedRescoreFlag(customerId);
        String currentTimestamp   = queryNeedRescoreTimestamp(customerId);

        assertThat(currentFpCdd).isNotEmpty();
        assertThat(currentFpCdd).isNotEqualTo("0");
        assertThat(currentFpCdd).isNotEqualTo(previousFpCdd);
        assertThat(currentRescoreFlag).isEqualTo("Y");
        assertThat(currentTimestamp).isNotEqualTo("0");
        assertThat(currentTimestamp).isNotEqualTo(previousTimestamp);

        requireSavedTimestamp(savedTimestamp);
        String countAfterQuery = """
                SELECT COUNT(1) AS UPDATED_COUNT
                FROM CUSTOMER_DYNAMIC
                WHERE CUSTOMER_ID = '%s'
                AND NEED_RESCORE_TIMESTAMP > TIMESTAMP '%s'
                """.formatted(customerId, savedTimestamp);
        String count = DatabaseDataHandler.initDatabaseDataHandler()
                .executeSelectStatementAndGetSpecificColumn(countAfterQuery, "UPDATED_COUNT");
        assertThat(Integer.parseInt(count)).isEqualTo(1);

        logger.info(
                "GEP-69 positive [{}]: FP_CDD changed, NEED_RESCORE_FLAG={} (was {}), "
                + "NEED_RESCORE_TIMESTAMP {} → {}",
                caseKey, currentRescoreFlag, previousRescoreFlag, previousTimestamp, currentTimestamp);
    }

    private void assertNegativeCase(String caseKey, ScenarioDataContainer container, String savedTimestamp) {
        String customerId = customerId(caseKey);

        String previousFpCdd      = container.getValue(stateKey(caseKey, "FP_CDD"));
        String previousRescoreFlag = container.getValue(stateKey(caseKey, "NEED_RESCORE_FLAG"));
        String previousTimestamp   = container.getValue(stateKey(caseKey, "NEED_RESCORE_TIMESTAMP"));

        assertThat(queryFpCdd(customerId)).isEqualTo(previousFpCdd);
        assertThat(queryNeedRescoreFlag(customerId)).isEqualTo(previousRescoreFlag);
        assertThat(queryNeedRescoreTimestamp(customerId)).isEqualTo(previousTimestamp);

        requireSavedTimestamp(savedTimestamp);
        String countAfterQuery = """
                SELECT COUNT(1) AS UPDATED_COUNT
                FROM CUSTOMER_DYNAMIC
                WHERE CUSTOMER_ID = '%s'
                AND NEED_RESCORE_TIMESTAMP > TIMESTAMP '%s'
                """.formatted(customerId, savedTimestamp);
        String count = DatabaseDataHandler.initDatabaseDataHandler()
                .executeSelectStatementAndGetSpecificColumn(countAfterQuery, "UPDATED_COUNT");
        assertThat(Integer.parseInt(count)).isEqualTo(0);

        logger.info("GEP-69 negative [{}]: FP_CDD, NEED_RESCORE_FLAG and NEED_RESCORE_TIMESTAMP unchanged", caseKey);
    }

    // -----------------------------------------------------------------------
    // DB helpers
    // -----------------------------------------------------------------------

    private void verifyCustomerExists(String customerId, String caseKey) {
        String query = "SELECT COUNT(1) AS VALUECOUNT FROM CUSTOMERS WHERE CUSTOMER_ID = '%s'".formatted(customerId);
        String count = DatabaseDataHandler.initDatabaseDataHandler()
                .executeSelectStatementAndGetSpecificColumn(query, "VALUECOUNT");
        if (!"1".equals(count)) {
            throw new AssertionError(
                    "GEP-69 customer for case '%s' (CUSTOMER_ID='%s') not found — count was %s"
                    .formatted(caseKey, customerId, count));
        }
    }

    private String queryFpCdd(String customerId) {
        return DatabaseDataHandler.initDatabaseDataHandler().executeSelectStatementAndGetSpecificColumn(
                "SELECT FP_CDD FROM CUSTOMERS WHERE CUSTOMER_ID = '%s'".formatted(customerId),
                "FP_CDD");
    }

    private String queryNeedRescoreFlag(String customerId) {
        return DatabaseDataHandler.initDatabaseDataHandler().executeSelectStatementAndGetSpecificColumn(
                "SELECT NEED_RESCORE_FLAG FROM CUSTOMER_DYNAMIC WHERE CUSTOMER_ID = '%s'".formatted(customerId),
                "NEED_RESCORE_FLAG");
    }

    private String queryNeedRescoreTimestamp(String customerId) {
        return DatabaseDataHandler.initDatabaseDataHandler().executeSelectStatementAndGetSpecificColumn(
                """
                SELECT TO_CHAR(NEED_RESCORE_TIMESTAMP, 'YYYY-MM-DD HH24:MI:SS') AS NEED_RESCORE_TIMESTAMP
                FROM CUSTOMER_DYNAMIC WHERE CUSTOMER_ID = '%s'
                """.formatted(customerId),
                "NEED_RESCORE_TIMESTAMP");
    }

    // -----------------------------------------------------------------------
    // Key helpers
    // -----------------------------------------------------------------------

    /**
     * Derives the same deterministic CUSTOMER_ID as GEP-69-customers.py:
     * {@code SHA1("GEP69_" + caseKey).hexUpperCase()[0..25]}
     */
    public String customerId(String caseKey) {
        try {
            MessageDigest md = MessageDigest.getInstance("SHA-1");
            byte[] digest = md.digest(("GEP69_" + caseKey).getBytes());
            StringBuilder sb = new StringBuilder();
            for (byte b : digest) {
                sb.append(String.format("%02X", b));
            }
            return sb.substring(0, 26);
        } catch (NoSuchAlgorithmException e) {
            throw new IllegalStateException("SHA-1 unavailable for GEP-69 deterministic ID derivation", e);
        }
    }

    private String stateKey(String caseKey, String field) {
        return "GEP69." + caseKey + "." + field;
    }

    private static void requireSavedTimestamp(String ts) {
        if (ts == null || ts.isBlank()) {
            throw new AssertionError(
                    "No saved database timestamp. Run 'I save the current timestamp from the database' before loading the POST file.");
        }
    }

    // -----------------------------------------------------------------------
    // Negative case key derivation from filespec
    // -----------------------------------------------------------------------

    /**
     * Returns negative-test case keys by reading {@code filespec_CUSTOMERS.json} and excluding
     * fingerprint feed fields and identity fields. Mirrors {@code build_negative_field_cases()}
     * in the Python generator.
     */
    public List<String> buildNegativeCaseKeys() {
        List<String> keys = new ArrayList<>();
        try {
            String json = Files.readString(Gep69FingerprintCatalog.FILESPEC_PATH);
            Map<String, String> filespec = new ObjectMapper().readValue(json, new TypeReference<>() {});

            List<Map.Entry<String, String>> ordered = new ArrayList<>(filespec.entrySet());
            ordered.sort(Comparator.comparingInt(e -> Integer.parseInt(e.getKey())));

            for (Map.Entry<String, String> entry : ordered) {
                String fieldName = entry.getValue();
                if (!Gep69FingerprintCatalog.FINGERPRINT_FEED_FIELDS.contains(fieldName)
                    && !Gep69FingerprintCatalog.EXCLUDED_FIELDS.contains(fieldName)) {
                    keys.add("NEG_" + fieldName.replaceAll("(?<!^)([A-Z])", "_$1").toUpperCase());
                }
            }
            keys.add("NON_FP_CHANGE_BULK");
            return keys;
        } catch (IOException e) {
            throw new IllegalStateException(
                    "Failed to derive GEP-69 negative case keys from " + Gep69FingerprintCatalog.FILESPEC_PATH, e);
        }
    }
}


