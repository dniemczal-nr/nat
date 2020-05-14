package com.netreveal.support;

public class EimSearchTransactions {
    String valueFrom = "";
    String valueTo = "";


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
