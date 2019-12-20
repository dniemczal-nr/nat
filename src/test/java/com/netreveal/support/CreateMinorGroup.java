package com.netreveal.support;

import org.openqa.selenium.WebElement;

import java.util.Optional;

public class CreateMinorGroup {

    private String name;
    private String typeSubType;
    private String organizationUnit;

    void setValues(String field, String value) {
        switch (field) {
            case "Type/Sub-Type":
                typeSubType = value;
                break;
            case "Name":
                name = value;
                break;
            case "Organization Unit":
                organizationUnit = value;
                break;
            default:
                break;
        }
    }

    public String getTypeSubType() {
        return Optional.ofNullable(typeSubType).orElse("");
    }

    public String getName() {
        return Optional.ofNullable(name).orElse("");
    }

    public String getOrganizationUnit() {
        return Optional.ofNullable(organizationUnit).orElse("");
    }

    public void fillTextField(WebElement field, String text) {
        if (!text.isEmpty()) {
            field.clear();
            field.click();
            field.sendKeys(text);
        }
    }
}
