package com.netreveal.support;

import org.apache.logging.log4j.*;
import org.testng.asserts.*;

import java.util.*;
import java.util.function.*;

import static com.util.Constants.*;

public class WlmBackendSupport {
    private final Waits waits;
    private final Logger logger;
    private final DatabaseDataHandler databaseDataHandler;
    private String listName;
    private boolean isWithErrors;
    private boolean isImportedLately;

    public WlmBackendSupport(String listName) {
        this.waits = new Waits();
        this.listName = listName;
        this.databaseDataHandler = DatabaseDataHandler.initDatabaseDataHandler();
        isWithErrors = false;
        isImportedLately = false;
        logger = LogManager.getLogger();
    }

    public WlmBackendSupport() {
        this("");
    }

    public void iterateCheckingToCheckImportResults(String howLong) throws InterruptedException {
        verifyStandardListImportResults();
        for (int i = 0; i < Integer.parseInt(howLong) && !isImportedLately && !isWithErrors; i += DEFAULT_WAIT_INTERVAL_IN_SECONDS) {
            waits.waitForSeconds(DEFAULT_WAIT_INTERVAL_IN_SECONDS);
            verifyStandardListImportResults();
        }
    }

    private void verifyStandardListImportResults() {
        isWithErrors = databaseDataHandler.isListImportedWithErrors(listName);
        isImportedLately = databaseDataHandler.isListImportedLately(listName);
    }

    public void assertInternalListImportWasFine() throws Exception {
        if (isImportedLately) {
            logger.info("The list %s has been imported. Continuing test...".formatted(listName));
        } else if (isWithErrors) {
            logger.error("Import resulted in errors, please see the logs.");
            throw new Exception("""
                    The list %s has been imported with errors. Exits on import_state <> '-5'
                    Please verify application.log on batch service.
                    The list should have been loaded through [batch]/conf/wlm/listImport subdirectories
                    """.formatted(listName));
        } else {
            logger.error("The list %s has not been imported. Failing the test...");
            throw new Exception("""
                    The list %s has not been imported lately. Please check the content of LIST_DEFINITION table
                    Any errors raised should be visible there.
                    Also refer to batch application.log
                    The list should have been loaded through [batch]/conf/wlm/listImport subdirectories
                    """.formatted(listName));
        }
    }

    public int getNumberOfReasonsForDetection(String customer, String reasonGroup) {
        String query = """
                select count(1) as reasons from alert_reasons
                where reason_entity_id = '%s'
                and UPPER(reason_group) = '%s'""".formatted(customer, reasonGroup.toUpperCase());
        return Integer.parseInt(DatabaseDataHandler.initDatabaseDataHandler().executeSelectStatementAndGetSpecificColumn(query, "reasons"));
    }

    public void verifyNumberOfReasonsForDetectionForCustomerGroup(List<List<String>> inputData, boolean detectionsExpected) {
        SoftAssert softAssert = new SoftAssert();
        Predicate<Integer> numberOfDetections = detectionsExpected ? n -> n > 0 : n -> n == 0;
        for (List<String> row : inputData) {
            this.listName = row.get(1);
            int numberOfReasons = this.getNumberOfReasonsForDetection(row.get(0), row.get(1));
            System.out.printf("""
                    Number of reasons for check %s
                    For customer %s
                    Is equal to %s%n""", row.get(1), row.get(0), numberOfReasons);
            softAssert.assertTrue(numberOfDetections.test(numberOfReasons), """
                    Number of reasons for check %s
                    For customer %s
                    Is equal to %s
                    While expected is %s
                    """.formatted(row.get(1), row.get(0), numberOfReasons, detectionsExpected ? "at least one" : "zero"));
        }
        softAssert.assertAll();
    }

    public void verifyNumberOfReasonsForDetectionForCustomerGroup(List<List<String>> inputData) {
        verifyNumberOfReasonsForDetectionForCustomerGroup(inputData, true);
    }

    public int getNumberOfSuccessfulBatches() {
        String query = """
                select count(1) as BATCHES from batch_info
                where batch_state = '-5'
                """;
        return Integer.parseInt(DatabaseDataHandler.initDatabaseDataHandler().executeSelectStatementAndGetSpecificColumn(query, "BATCHES"));
    }
}
