package com.netreveal.support;

import com.util.Config;

import java.io.File;

/**
 * @author class initiator: Bartosz Galazka (Poznan Office)
 */
public enum EntityType {
    TRANSACTION(Config.getTransactionTestFilesPath(), "TRANSACTIONS_YYYYMMDD.txt",
            Config.getTransactionTestFilesPath() + "/filespec_TRANSACTIONS.xml", "SourceTxnUniqueId"),
    ACCOUNT(Config.getAccountTestFilesPath(), "ACCOUNTS_YYYYMMDD.txt",
            Config.getAccountTestFilesPath() + "/filespec_ACCOUNTS.xml", "AccountSourceUniqueId"),
    CARD("", "", "", ""),
    DOCUMENT("", "", "", ""),
    CUSTOMER(Config.getCustomerTestFilesPath(), "CUSTOMERS_YYYYMMDD.txt",
            Config.getCustomerTestFilesPath() + "/filespec_CUSTOMERS.xml", "CustomerSourceUniqueId"),
    CUSTOMER_ACCOUNT_LINK(Config.getCustomerAccountLinkTestFilesPath(), "CUSTOMER_ACCOUNT_LINK_YYYYMMDD",
            Config.getCustomerAccountLinkTestFilesPath() + "/filespec_CUSTOMER_ACCOUNT_LINK.xml", "AccountSourceUniqueId");

    private String defaultTestFilesPath;
    private String defaultTestFileName;
    private String defaultTestFileIdName;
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

    public String getRandomEntityTypeId() {
        switch (this) {
            case CUSTOMER:
                return generateRandomCustomerId();
            case TRANSACTION:
                return generateRandomTransactionId();
            case ACCOUNT:
                return generateRandomAccountId();
            default:
                return null;
        }
    }

    public String getGenericFileDescription() {
        return this.name().toLowerCase() + "FileName";
    }

    public String getFileLocalPath(String fileName) {
        return this.defaultTestFilesPath + File.separator + fileName;
    }

    private String generateRandomCustomerId() {
        int random = (int) (Math.random() * 1000000 + 1);
        return "CUSTEST-" + random;
    }

    private String generateRandomAccountId() {
        int random = (int) (Math.random() * 1000000 + 1);
        return "ACCTEST-" + random;
    }

    private String generateRandomTransactionId() {
        int random = (int) (Math.random() * 1000000 + 1);
        return "TRATEST-" + random;
    }

    public String getDefaultIdNameOfTestFile() {
        return null; //todo
    }
}
