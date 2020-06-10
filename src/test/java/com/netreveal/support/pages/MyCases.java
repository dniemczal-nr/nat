package com.netreveal.support.pages;

import java.util.Optional;

public class MyCases {
    private String typeSubType;
    private String createdBetweenFrom;
    private String status;
    private String caseName;
    private String caseId;

    public void setValues(String field, String value) {
        switch (field) {
            case "Type/Sub-Type":
                typeSubType = value;
                break;
            case "Case Name":
                caseName = value;
                break;
            case "Created Between (From)":
                createdBetweenFrom = value;
                break;
            case "Status":
                status = value;
                break;
            case "Case ID":
                caseId = value;
                break;
            default:
                break;
        }
    }

    public String getTypeSubType() {
        return Optional.ofNullable(typeSubType).orElse("");
    }

    public String getCaseName() {
        return Optional.ofNullable(caseName).orElse("");
    }

    public String getCreatedBetweenFrom() {
        return Optional.ofNullable(createdBetweenFrom).orElse("");
    }

    public String getStatus() {
        return Optional.ofNullable(status).orElse("");
    }

    public String getCaseId() {
        return Optional.ofNullable(caseId).orElse("");
    }
}