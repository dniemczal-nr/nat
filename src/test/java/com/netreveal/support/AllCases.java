package com.netreveal.support;

import org.openqa.selenium.WebElement;

import java.util.Optional;

public class AllCases {
    private String typeSubType;
    private String createdBetweenFrom;
    private String status;

    void setValues(String field, String value) {
        switch (field) {
            case "Type/Sub-Type":
                typeSubType = value;
                break;
            case "Created Between (From)":
                createdBetweenFrom = value;
                break;
            case "Status":
                status = value;
                break;
            default:
                break;
        }
    }

    public String getTypeSubType() {
        return Optional.ofNullable(typeSubType).orElse("");
    }

    public String getCreatedBetweenFrom() {
        return Optional.ofNullable(createdBetweenFrom).orElse("");
    }

    public String getStatus() {
        return Optional.ofNullable(status).orElse("");
    }

    public void fillTextField(WebElement field, String text) {
        if (!text.isEmpty()) {
            field.clear();
            field.click();
            field.sendKeys(text);
        }
    }
}