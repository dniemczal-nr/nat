package com.netreveal.support.pages;

public class SearchCase {
    private String caseIdentifier;
    private String caseName;
    private String caseStatus;
    private String typeSubType;
    private String priority;
    private String ageFrom;
    private String ageTo;
    private String alternateIdentifier;
    private String description;
    private String assignedTo;
    private String orgUnit;
    private String risk;
    private String customerName;
    private String accountName;
    private String customerId;
    private String accountId;

    public void setValues(String field, String value) {
        switch (field) {
            case "Type/Sub-Type":
                typeSubType = value;
                break;
            case "Case Identifier":
                caseIdentifier = value;
                break;
            case "Case Name":
                caseName = value;
                break;
            case "Case Status":
                caseStatus = value;
                break;
            case "Priority":
                priority = value;
                break;
            case "Age From":
                ageFrom = value;
                break;
            case "Age To":
                ageTo = value;
                break;
            case "Alternate Identifier":
                alternateIdentifier = value;
                break;
            case "Description":
                description = value;
                break;
            case "Assigned To":
                assignedTo = value;
                break;
            case "Organization Unit":
                orgUnit = value;
                break;
            case "Risk":
                risk = value;
                break;
            case "Customer Name":
                customerName = value;
                break;
            case "Account Name":
                accountName = value;
                break;
            case "Customer ID":
                customerId = value;
                break;
            case "Account ID":
                accountId = value;
                break;
            default:
                break;
        }
    }

    public String getCaseIdentifier() {
        return caseIdentifier;
    }

    public String getCaseName() {
        return caseName;
    }

    public String getCaseStatus() {
        return caseStatus;
    }

    public String getTypeSubType() {
        return typeSubType;
    }

    public String getPriority() {
        return priority;
    }

    public String getAgeFrom() {
        return ageFrom;
    }

    public String getAgeTo() {
        return ageTo;
    }

    public String getAlternateIdentifier() {
        return alternateIdentifier;
    }

    public String getDescription() {
        return description;
    }

    public String getAssignedTo() {
        return assignedTo;
    }

    public String getOrgUnit() {
        return orgUnit;
    }

    public String getRisk() {
        return risk;
    }

    public String getCustomerName() {
        return customerName;
    }

    public String getAccountName() {
        return accountName;
    }

    public String getCustomerId() {
        return customerId;
    }

    public String getAccountId() {
        return accountId;
    }
}
