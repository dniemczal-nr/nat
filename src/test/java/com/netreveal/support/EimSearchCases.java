package com.netreveal.support;

import java.util.Optional;

public class EimSearchCases {
    private String typeSubType;
    private String status;
    private String caseIdentifier;
    private String caseName;
    private String orgUnit;

    void setValues(String field, String value) {
        switch (field) {
            case "Type/Sub-Type":
                typeSubType = value;
                break;
            case "Status":
                status = value;
                break;
            case "Case Identifier":
                caseIdentifier = value;
                break;
            case "Case Name":
                caseName = value;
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

    public String getStatus() {
        return Optional.ofNullable(status).orElse("");
    }

    public String getCaseIdentifier() {
        return Optional.ofNullable(caseIdentifier).orElse("");
    }

    public String getCaseName() {
        return Optional.ofNullable(caseName).orElse("");
    }

    public String getOrgUnit() {
        return Optional.ofNullable(orgUnit).orElse("");
    }
}