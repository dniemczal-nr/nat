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
        this.databaseDataHandler = DatabaseDataHandler.getInstance();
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
            logger.info(String.format("The list %s has been imported. Continuing test...", listName));
        } else if (isWithErrors) {
            logger.error("Import resulted in errors, please see the logs.");
            throw new Exception(String.format(
                    "The list %s has been imported with errors. Exits on import_state <> '-5'\n"
                            + "Please verify application.log on batch service.\n"
                            + "The list should have been loaded through [batch]/conf/wlm/listImport subdirectories\n",
                    listName));
        } else {
            logger.error(String.format("The list %s has not been imported. Failing the test...", listName));
            throw new Exception(String.format(
                    "The list %s has not been imported lately. Please check the content of LIST_DEFINITION table\n"
                            + "Any errors raised should be visible there.\n"
                            + "Also refer to batch application.log\n"
                            + "The list should have been loaded through [batch]/conf/wlm/listImport subdirectories\n",
                    listName));
        }
    }

    public int getNumberOfReasonsForDetection(String customer, String reasonGroup) {
        String query = String.format(
                "select count(1) as reasons from alert_reasons "
                        + "where reason_entity_id = '%s' "
                        + "and UPPER(reason_group) = '%s'", customer, reasonGroup.toUpperCase());
        return Integer.parseInt(DatabaseDataHandler.getInstance().executeSelectStatementAndGetSpecificColumn(query,
                "reasons"));
    }

    public void verifyNumberOfReasonsForDetectionForCustomerGroup(List<List<String>> inputData,
                                                                  boolean detectionsExpected) {
        SoftAssert softAssert = new SoftAssert();
        Predicate<Integer> numberOfDetections = detectionsExpected ? n -> n > 0 : n -> n == 0;
        for (List<String> row : inputData) {
            this.listName = row.get(1);
            int numberOfReasons = this.getNumberOfReasonsForDetection(row.get(0), row.get(1));
            System.out.printf("Number of reasons for check %s\nFor customer %s\nIs equal to %s%n", row.get(1),
                    row.get(0), numberOfReasons);
            softAssert.assertTrue(numberOfDetections.test(numberOfReasons), String.format(
                    "Number of reasons for check %s\nFor customer %s\nIs equal to %s\nWhile expected is %s",
                    row.get(1), row.get(0), numberOfReasons, detectionsExpected ? "at least one" : "zero"));
        }
        softAssert.assertAll();
    }

    public void verifyNumberOfReasonsForDetectionForCustomerGroup(List<List<String>> inputData) {
        verifyNumberOfReasonsForDetectionForCustomerGroup(inputData, true);
    }
}
    
