package com.netreveal.support.pages;

public class MyAlerts {
    private String createBetweenFrom;

    public void setValues(String field, String value) {
        switch (field) {
            case "Create Between From":
                createBetweenFrom = value;
                break;
            default:
                break;
        }
    }

    public String getCreateBetweenFrom() {
        return createBetweenFrom;
    }
}
