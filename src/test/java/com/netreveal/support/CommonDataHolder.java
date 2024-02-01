package com.netreveal.support;

import com.util.Config;

public class CommonDataHolder {
    private static CommonDataHolder dataHolderInstance;

    private String customerId;
    private String orgUnit;
    private String customers;

    private CommonDataHolder() {
        customerId = "";
        orgUnit = "";
        customers = "";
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
}
