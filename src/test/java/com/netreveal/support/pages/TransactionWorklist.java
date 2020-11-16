package com.netreveal.support.pages;

public class TransactionWorklist {
    private String alertDateBetweenFrom = "";
    private String transactionReference = "";

    public void setValues(String field, String value) {
        switch (field.toLowerCase()) {
            case "transaction reference":
                transactionReference = value;
                break;
            case "alert date between from":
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
