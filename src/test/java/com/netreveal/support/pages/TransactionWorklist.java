package com.netreveal.support.pages;

public class TransactionWorklist {
    private String alertDateBetweenFrom = "";
    private String transactionReference = "";

    public void setValues(String field, String value) {
        switch (field.toLowerCase()) {
            case "Transaction Reference":
                transactionReference = value;
                break;
            case "Alert Date Between":
                alertDateBetweenFrom = value;
                break;
            default:
                break;
        }
    }

    public String getAlertDateBetweenFrom() {
        return alertDateBetweenFrom;
    }

    public String getTransactionReference() {
        return transactionReference;
    }
}
