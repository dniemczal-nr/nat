package com.netreveal.support;

public class Accounts {

    private String accountNumber;

    void setValues(String field, String value) {
        switch (field) {
            case "Account Number":
            case "Numéro de Compte":
                accountNumber = value;
                break;
            default:
                break;
        }
    }

    public String getAccountNumber() {
        return accountNumber;
    }
}
