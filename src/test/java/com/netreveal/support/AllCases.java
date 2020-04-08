package com.netreveal.support;

import java.util.Optional;

public class AllCases {
    private String typeSubType;
    private String createdBetweenFrom;
    private String status;
    private String caseIdentifier;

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
            case "Case Identifier":
                caseIdentifier = value;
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

    public String getCaseIdentifier() {
        return Optional.ofNullable(caseIdentifier).orElse("");
    }
}