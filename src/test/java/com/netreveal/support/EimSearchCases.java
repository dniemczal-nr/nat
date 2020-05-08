package com.netreveal.support;

public class EimSearchCases {
    private String typeSubType;
    private String caseName;

    public void setValues(String field, String value) {
        switch (field) {
            case "Type/Sub-Type":
                typeSubType = value;
                break;
            case "Case Name":
                caseName = value;
                break;
            default:
                break;
        }
    }

    public String getTypeSubType() {
        return typeSubType;
    }

    public String getCaseName() {
        return caseName;
    }
}
