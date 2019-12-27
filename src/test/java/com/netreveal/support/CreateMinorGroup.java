package com.netreveal.support;

import org.openqa.selenium.WebElement;

public class CreateMinorGroup {

    private String name;
    private String typeSubType;
    private String organizationUnit;

    void setValues(String field, String value) {
        switch (field) {
            case "Name":
                name = value;
                break;
            case "Type/Sub-Type":
                typeSubType = value;
                break;
            case "Organization Unit":
                organizationUnit = value;
                break;
            default:
                break;
        }
    }

    public String getTypeSubType() {
        return typeSubType;
    }

    public String getName() {
        return name;
    }

    public String getOrganizationUnit() {
        return organizationUnit;
    }

    public void fillTextField(WebElement field, String text) {
        if (!text.isEmpty()) {
            field.clear();
            field.click();
            field.sendKeys(text);
        }
    }
}