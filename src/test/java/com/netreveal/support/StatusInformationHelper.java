package com.netreveal.support;

public class StatusInformationHelper {
    public static String getStatusActiveFlag(String statusCode) {
        return DatabaseDataHandler
                .getInstance()
                .executeSelectStatementAndGetSpecificColumnFirstValue(
                        SqlInstructions
                                .initSqlInstructions()
                                .getSqlIspGetStatusActive(statusCode),
                        "ACTIVE_FLAG"
                );
    }
}