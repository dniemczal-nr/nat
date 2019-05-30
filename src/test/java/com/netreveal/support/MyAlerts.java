package com.netreveal.support;

public class MyAlerts {
    private String createBetweenFrom;

    public String getCreateBetweenFrom() {
        return createBetweenFrom;
    }

    void setValues(String field, String value) {
        switch (field) {
            case "Create Between From":
                createBetweenFrom = value;
                break;
            default:
                break;
        }
    }

}
