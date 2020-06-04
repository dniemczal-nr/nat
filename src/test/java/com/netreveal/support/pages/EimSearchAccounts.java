package com.netreveal.support.pages;

public class EimSearchAccounts {
    private String accountType = "";

    public void setValues(String field, String value) {
        switch (field) {
            case "Account Type":
                accountType = value;
                break;
            default:
                break;
        }
    }

    public String getAccountType() {
        return accountType;
    }
}
