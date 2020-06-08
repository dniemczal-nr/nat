package com.netreveal.support.pages;

public class UserGroup {
    private String name;
    private String description;

    public void setValues(String field, String value) {
        switch (field) {
            case "Name":
                name = value;
                break;
            case "Description":
                description = value;
                break;
            default:
                break;
        }
    }

    public String getName() {
        return name;
    }

    public String getDescription() {
        return description;
    }
}
