package com.netreveal.support.pages;

import java.util.Optional;

public class AllAlerts {
    private String typeSubType;
    private String alertSource;
    private String createdBetweenFrom;
    private String activeInactive;
    private String status;
    private String dataSource;
    private String messageId;
    private String orgUnit;

    public void setValues(String field, String value) {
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
            case "Data Source":
                dataSource = value;
                break;
            case "Message ID":
                messageId = value;
                break;
            case "Organization Unit":
                orgUnit = value;
                break;
            default:
                break;
        }
    }

    public String getTypeSubType() {
        return Optional.ofNullable(typeSubType).orElse("");
    }

    public String getAlertSource() {
        return Optional.ofNullable(alertSource).orElse("");
    }

    public String getCreatedBetweenFrom() {
        return Optional.ofNullable(createdBetweenFrom).orElse("");
    }

    public String getActiveInactive() {
        return Optional.ofNullable(activeInactive).orElse("");
    }

    public String getStatus() {
        return Optional.ofNullable(status).orElse("");
    }

    public String getDataSource() {
        return Optional.ofNullable(dataSource).orElse("");
    }

    public String getMessageId() {
        return Optional.ofNullable(messageId).orElse("");
    }

    public String getOrgUnit() {
        return Optional.ofNullable(orgUnit).orElse("");
    }
}