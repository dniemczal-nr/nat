package com.netreveal.support.pages;

public class EimSearchTransactions {
    private String valueFrom = "";
    private String valueTo = "";

    public void setValues(String field, String value) {
        switch (field) {
            case "Value From":
                valueFrom = value;
                break;
            case "Value To":
                valueTo = value;
                break;
            default:
                break;
        }
    }

    public String getValueFrom() {
        return valueFrom;
    }

    public String getValueTo() {
        return valueTo;
    }
}
