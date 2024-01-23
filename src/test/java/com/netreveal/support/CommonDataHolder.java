package com.netreveal.support;

public class CommonDataHolder {
    private static CommonDataHolder dataHolderInstance;

    private String customerId;

    private CommonDataHolder() {
        customerId = "";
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
}
