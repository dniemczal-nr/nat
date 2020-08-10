package com.netreveal.support.pages;

public class DataSourceManagerCheck {
    private String checkName = "";
    private String description = "";

    public void setValues(String field, String value) {
        switch (field.toLowerCase()) {
            case "check name":
                checkName = value;
                break;
            case "description":
                description = value;
                break;
            default:
                break;
        }
    }

    public String getCheckName() {
        return checkName;
    }

    public String getDescription() {
        return description;
    }
}
