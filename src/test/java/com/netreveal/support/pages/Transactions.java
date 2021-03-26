package com.netreveal.support.pages;

public class Transactions {

    private String transactionId = "";
    private String accountId = "";

    public void setValues(String field, String value) {
        switch (field) {
            case "Transaction ID":
                transactionId = value;
                break;
            case "Account ID":
                accountId = value;
                break;
            default:
                break;
        }
    }

    public String getTransactionId() {
        return transactionId;
    }

    public String getAccountId() {
        return accountId;
    }
}