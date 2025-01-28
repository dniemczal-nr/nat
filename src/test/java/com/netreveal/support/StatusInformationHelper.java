package com.netreveal.support;

public class StatusInformationHelper {
    public static String getStatusActiveFlag(String statusCode) {
        return DatabaseDataHandler
                .initDatabaseDataHandler()
                .executeSelectStatementAndGetSpecificColumn(
                        SqlInstructions
                                .initSqlInstructions()
                                .getSqlIspGetStatusActive(statusCode),
                        "ACTIVE_FLAG"
                );
    }
}
