package com.netreveal.support;

import com.util.Config;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;

public class CommonDataHolder {
    private static final Logger logger = LogManager.getLogger();
    private static CommonDataHolder dataHolderInstance;
    private String customerId;
    private String orgUnit;
    private String customers;
    private String accounts;
    private String accountId;
    private String cusAccLink;
    private int numberOfSignals;
    private int numberOfMatchingReasons;

    private CommonDataHolder() {
        customerId = "";
        orgUnit = "";
        customers = "";
        accounts = "";
        cusAccLink = "";
        numberOfMatchingReasons = 0;
    }

    public static CommonDataHolder getInstance() {
        if (dataHolderInstance == null) {
            dataHolderInstance = new CommonDataHolder();
        }
        return dataHolderInstance;
    }

    public String getCustomerId() {
        return this.customerId;
    }

    public void setCustomerId(String customerId) {
        this.customerId = customerId;
    }

    public String getOrgUnit() {
        logger.info("Loading orugnit : " + orgUnit);
        return orgUnit;
    }

    public void setOrgUnit(String orgUnit) {
        logger.info("Setting orugnit : " + orgUnit);
        this.orgUnit = orgUnit;
    }

    public String getFirstLevelResponseOutputQueueOne() {
        logger.info("Fetching queue for orugnit : " + orgUnit);
        return switch (orgUnit) {
            case "80007" -> Config.getCusRomOneQueueName();
            case "80031" -> Config.getCusCibOneQueueName();
            case "00038" -> Config.getCusBibOneQueueName();
            case "00037" -> Config.getCusPbzOneQueueName();
            case "80030" -> Config.getCusBihOneQueueName();
            default -> Config.getCusSloOneQueueName();
        };
    }

    public String getCustomersBatch() {
        return customers;
    }

    public void setCustomers(String customers) {
        this.customers = customers;
    }

    public void appendToCustomers(String customerRow) {
        this.customers += customerRow;
    }

    public String getAccounts() {
        return accounts;
    }

    public void appendToAccounts(String account) {
        accounts += account;
        cusAccLink += String.format("%s|%s|||\n", accountId, customerId);
    }

    public void setAccountId(String accountId) {
        this.accountId = accountId;
    }

    public String getCusAccLink() {
        return this.cusAccLink;
    }

    public int getNumberOfSignals() {
        return numberOfSignals;
    }

    public void setNumberOfSignals(int numberOfSignals) {
        this.numberOfSignals = numberOfSignals;
    }

    public int getNumberOfMatchingReasons() {
        return numberOfMatchingReasons;
    }

    public void setNumberOfMatchingReasons(int numberOfMatchingReasons) {
        logger.info("""
                Number of reasons related to this customer for specified check found: %d
                """.formatted(numberOfMatchingReasons));
        this.numberOfMatchingReasons = numberOfMatchingReasons;
    }
}
