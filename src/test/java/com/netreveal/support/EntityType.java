package com.netreveal.support;

import com.util.Config;

public enum EntityType {
    TRANSACTION(Config.getBeastTransactionTestFilesPath(), "DEFAULT_TRANSACTIONS_00000000.txt",
            Config.getBeastTransactionTestFilesPath() + "/filespec_TRANSACTIONS.xml"),
    ACCOUNT,
    CARD,
    DOCUMENT,
    CUSTOMER(Config.getBeastCustomerTestFilesPath(), "CUSTOMERS_20160105.txt",
            Config.getBeastCustomerTestFilesPath() + "/filespec_CUSTOMERS.xml");

    private String defaultTestFilesPath;
    private String defaultTestFileName;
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

    EntityType() {
    }

    EntityType(String defaultTestFilesPath, String defaultTestFileName, String specFilePath) {
        this.defaultTestFilesPath = defaultTestFilesPath;
        this.defaultTestFileName = defaultTestFileName;
        this.specFilePath = specFilePath;
    }


}
