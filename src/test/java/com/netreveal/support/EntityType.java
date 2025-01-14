package com.netreveal.support;

import com.util.Config;

public enum EntityType {
    CARD("", "", "", ""),
    DOCUMENT("", "", "", ""),
    CUSTOMER(Config.getCustomerTestFilesPath(), "CUSTOMERS_YYYYMMDD.txt",
            Config.getCustomerTestFilesPath() + "/filespec_CUSTOMERS.xml", "CustomerSourceUniqueId"),
    CUSTOMER_ACCOUNT_LINK(Config.getCustomerAccountLinkTestFilesPath(), "CUSTOMER_ACCOUNT_LINK_YYYYMMDD",
            Config.getCustomerAccountLinkTestFilesPath() + "/filespec_CUSTOMER_ACCOUNT_LINK.xml", "AccountSourceUniqueId");

    private final String defaultTestFilesPath;
    private final String defaultTestFileName;
    private final String defaultTestFileIdName;
    private final String specFilePath;

    public String getDefaultTestFilesPath() {
        return defaultTestFilesPath;
    }

    public String getSpecFilePath() {
        return specFilePath;
    }

    public String getDefaultTestFileName() {
        return this.defaultTestFileName;
    }

    public String getDefaultTestFileIdName() {
        return defaultTestFileIdName;
    }

    EntityType(String defaultTestFilesPath, String defaultTestFileName, String specFilePath,
               String defaultTestFileIdName) {
        this.defaultTestFilesPath = defaultTestFilesPath;
        this.defaultTestFileName = defaultTestFileName;
        this.specFilePath = specFilePath;
        this.defaultTestFileIdName = defaultTestFileIdName;
    }

    public String getGenericFileDescription() {
        return this.name().toLowerCase() + "FileName";
    }

}
