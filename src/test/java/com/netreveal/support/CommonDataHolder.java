package com.netreveal.support;

import com.util.Config;

import java.util.ArrayList;
import java.util.List;

public class CommonDataHolder {
    private static CommonDataHolder dataHolderInstance;

    private String customerId;
    private String orgUnit;
    private String customers;
    private List<String> processedCustomerIds;
    private String accounts;
    private String accountId;
    private String cusAccLink;
    private int numberOfSignals;

    private CommonDataHolder() {
        customerId = "";
        orgUnit = "";
        customers = "";
        processedCustomerIds = new ArrayList<>();
        accounts = "";
        cusAccLink = "";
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
        return orgUnit;
    }

    public void setOrgUnit(String orgUnit) {
        this.orgUnit = orgUnit;
    }

    public String getFirstLevelResponseOutputQueueOne() {
        switch (orgUnit) {
            case "80007":
                return Config.getCusRomOneQueueName();
            default:
                return Config.getCusSloOneQueueName();
        }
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

    public void addToProcessedCustomers(String id) {
        processedCustomerIds.add(id);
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

    public void setNumberOfSignals(int numberOfSignals) {
        this.numberOfSignals = numberOfSignals;
    }

    public int getNumberOfSignals() {
        return numberOfSignals;
    }
}
