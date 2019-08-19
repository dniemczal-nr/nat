package com.netreveal.support;

import org.openqa.selenium.WebElement;

public class AllAlerts {
    private String typeSubType;
    private String alertSource;
    private String createdBetweenFrom;
    private String activeInactive;
    private String status;

    void setValues(String field, String value) {
        switch (field) {
            case "Type/Sub-Type":
                typeSubType = value;
                break;
            case "Alert Source":
                alertSource = value;
                break;
            case "Created Between (From)":
                createdBetweenFrom = value;
                break;
            case "Active/Inactive":
                activeInactive = value;
                break;
            case "Status":
                status = value;
                break;
            default:
                break;
        }
    }

    public String getTypeSubType() {
        return typeSubType;
    }

    public String getAlertSource() {
        return alertSource;
    }

    public String getCreatedBetweenFrom() {
        return createdBetweenFrom;
    }

    public String getActiveInactive() {
        return activeInactive;
    }

    public String getStatus() {
        return status;
    }

    public void fillTextField(WebElement field, String text) {
        if (!text.isEmpty()) {
            field.clear();
            field.click();
            field.sendKeys(text);
        }
    }
}