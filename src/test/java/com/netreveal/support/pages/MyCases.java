package com.netreveal.support.pages;

public class MyCases {
    private String createBetweenFrom;
    private String caseName;
    private String caseDescription;

    public String getCreateBetweenFrom() {
        return createBetweenFrom;
    }

    public CharSequence getName() {
        return caseName;
    }

    public void setValues(String field, String value) {
        switch (field) {
            case "Case name":
                caseName = value;
                break;
            case "Create Between From":
                createBetweenFrom = value;
                break;
            case "Description":
                caseDescription = value;
                break;
            default:
                break;
        }
    }

    public String getCaseDescription() {
        return caseDescription;
    }
}