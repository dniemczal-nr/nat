package com.netreveal.support;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;

public class OddProcessingSupport {
    private final Logger logger = LogManager.getLogger(this);

    public void updateCustomerProcessingIsRunningParam(String paramValue) {
        String updateQuery = """
                UPDATE ACQ_BATCH_GROUP_RUN_PARAM
                SET PARAM_VALUE = '%s'
                WHERE BATCH_GROUP_NAME = 'CDD_InitializeIndividualScoring'
                  AND PARAM_NAME = 'CustomerProcessingIsRunning'
                """.formatted(paramValue);
        DatabaseDataHandler.initDatabaseDataHandler().executeUpdateStatementAndCommit(updateQuery);

        String verificationQuery = """
                SELECT count(1) as updatedCount
                FROM ACQ_BATCH_GROUP_RUN_PARAM
                WHERE BATCH_GROUP_NAME = 'CDD_InitializeIndividualScoring'
                  AND PARAM_NAME = 'CustomerProcessingIsRunning'
                  AND PARAM_VALUE = '%s'
                """.formatted(paramValue);

        int updatedRows = Integer.parseInt(DatabaseDataHandler.initDatabaseDataHandler()
                .executeSelectStatementAndGetSpecificColumn(verificationQuery, "updatedCount"));

        if (updatedRows == 0) {
            throw new AssertionError("Failed to update CustomerProcessingIsRunning to %s for any orgunit"
                    .formatted(paramValue));
        }

        logger.info("Updated CustomerProcessingIsRunning to {} for all orgunits (matched rows={})",
                paramValue, updatedRows);
    }
}

