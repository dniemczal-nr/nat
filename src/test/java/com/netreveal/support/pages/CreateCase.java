package com.netreveal.support.pages;

public class CreateCase {
    private String name;
    private String description;
    private String domainType;
    private String orgUnit;
    private String risk;
    private String caseReason;
    private String dueDate;

    public void setValues(String field, String value) {
        switch (field) {
            case "Name":
                name = value;
                break;
            case "Description":
                description = value;
                break;
            case "Type/Sub-Type":
                domainType = value;
                break;
            case "Organization Unit":
                orgUnit = value;
                break;
            case "Risk":
                risk = value;
                break;
            case "Case Reason":
                caseReason = value;
                break;
            case "Due Date":
                dueDate = value;
                break;
            default:
                break;
        }
    }

    public String getRisk() {
        return risk;
    }

    public String getCaseReason() {
        return caseReason;
    }

    public String getDueDate() {
        return dueDate;
    }

    public String getName() {
        return name;
    }

    public String getDescription() {
        return description;
    }

    public String getDomainType() {
        return domainType;
    }

    public String getOrgUnit() {
        return orgUnit;
    }
}
