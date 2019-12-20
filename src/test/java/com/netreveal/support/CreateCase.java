package com.netreveal.support;

import org.openqa.selenium.WebElement;

import java.util.Optional;

public class CreateCase {

    private String name = "";
    private String description = "";
    private String orgUnit = "";
    private String typeSubType = "";

    public void setValues(String field, String value) {
        switch (field) {
            case "Name":
                name = value;
                break;
            case "Description":
                description = value;
                break;
            case "Type/Sub-Type":
                typeSubType = value;
                break;
            case "Organization Unit":
                orgUnit = value;
                break;
            default:
                break;
        }
    }

    public String getDescription() {
        return Optional.ofNullable(description).orElse("");
    }

    public String getOrgUnit() {
        return Optional.ofNullable(orgUnit).orElse("");
    }

    public String getTypeSubType() {
        return Optional.ofNullable(typeSubType).orElse("");
    }

    public String getName() {
        return name;
    }

    public void fillTextField(WebElement field, String text) {
        if (!text.isEmpty()) {
            field.clear();
            field.click();
            field.sendKeys(text);
        }
    }
}