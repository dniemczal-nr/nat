package com.netreveal.support;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;

import static com.util.Constants.DEFAULT_WAIT_INTERVAL_IN_SECONDS;

public class WlmBackendSupport {
    private final String listName;
    private final DatabaseDataHandler databaseDataHandler;
    private final Waits waits;
    private final Logger logger;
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
        for (int i = 0; i < Integer.parseInt(howLong) && !isImportedLately && !isWithErrors; i += DEFAULT_WAIT_INTERVAL_IN_SECONDS) {
            waits.waitForSeconds(DEFAULT_WAIT_INTERVAL_IN_SECONDS);
            isWithErrors = databaseDataHandler.isListImportedWithErrors(listName);
            isImportedLately = databaseDataHandler.isListImportedLately(listName);
        }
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
        return Integer.parseInt(databaseDataHandler.executeSelectStatementAndGetSpecificColumn(query, "reasons"));
    }
}
