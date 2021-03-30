package com.netreveal.support.pages;

import com.netreveal.support.ScenarioDataContainer;

import java.util.Optional;

public class AllCases {
    private String typeSubType;
    private String createdBetweenFrom;
    private String status;
    private String caseIdentifier;
    private String caseName;
    private String orgUnit;

    public void setValues(String field, String value) throws Exception {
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
                if (value.equalsIgnoreCase("saved case ID")) {
                    caseIdentifier = ScenarioDataContainer.getInstance()
                            .getValue(ScenarioDataContainer.Property.caseId);
                } else {
                    caseIdentifier = value;
                }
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

    public String getCreatedBetweenFrom() {
        return Optional.ofNullable(createdBetweenFrom).orElse("");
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