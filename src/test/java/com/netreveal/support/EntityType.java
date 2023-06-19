package com.netreveal.support;

import com.util.Config;

public enum EntityType {
    TRANSACTION(Config.getBeastTransactionTestFilesPath(), "TRANSACTIONS_00000000.txt",
            Config.getBeastTransactionTestFilesPath() + "/filespec_TRANSACTIONS.xml", ""),
    ACCOUNT("", "", "", ""),
    CARD("", "", "", ""),
    DOCUMENT("", "", "", ""),
    CUSTOMER(Config.getBeastCustomerTestFilesPath(), "CUSTOMERS_00000000.txt",
            Config.getBeastCustomerTestFilesPath() + "/filespec_CUSTOMERS.xml", "CustomerSourceUniqueId");

    private String defaultTestFilesPath;
    private String defaultTestFileName;
    private String defaultIdNameOfTestFile;
    private String specFilePath;

    public String getDefaultTestFilesPath() {
        return defaultTestFilesPath;
    }

    public String getSpecFilePath() {
        return specFilePath;
    }

    public String getDefaultTestFileName() {
        return this.defaultTestFileName;
    }

    public String getDefaultIdNameOfTestFile() {
        return defaultIdNameOfTestFile;
    }

    EntityType(String defaultTestFilesPath, String defaultTestFileName, String specFilePath,
               String defaultIdNameOfTestFile) {
        this.defaultTestFilesPath = defaultTestFilesPath;
        this.defaultTestFileName = defaultTestFileName;
        this.specFilePath = specFilePath;
        this.defaultIdNameOfTestFile = defaultIdNameOfTestFile;
    }
}
