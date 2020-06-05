package com.netreveal.support.pages;

public class EimSearchAlerts {
    private String typeSubType;

    public void setValues(String field, String value) {
        switch (field) {
            case "Type/Sub-Type":
                typeSubType = value;
                break;
            default:
                break;
        }
    }

    public String getTypeSubType() {
        return typeSubType;
    }
}
