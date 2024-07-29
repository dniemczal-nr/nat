package com.netreveal.support;

import com.netreveal.pages.CommonNetRevealPage;

public class SqlInstructions extends CommonNetRevealPage<SqlInstructions> {
    public static SqlInstructions initSqlInstructions() {
        return new SqlInstructions().get();
    }

    public String getSqlIspGetStatusActive(String statusCode) {
        String sqlIspGetStatusActive = """
                select  ACTIVE_FLAG
                from workflow_statuses
                where code = '%s'""";
        return sqlIspGetStatusActive.formatted(statusCode);
    }
}
