package com.netreveal.support.pages;

public class AllCases {
    private String caseIdentifier;
    private String caseName;
    private String status;
    private String typeSubType;
    private String priority;
    private String createdBetweenFrom;
    private String createdBetweenTo;
    private String closedBetweenFrom;
    private String closedBetweenTo;
    private String employeeName;
    private String employeeId;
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
            case "Status":
                status = value;
                break;
            case "Priority":
                priority = value;
                break;
            case "Created Between From":
                createdBetweenFrom = value;
                break;
            case "Created Between To":
                createdBetweenTo = value;
                break;
            case "Closed Between From":
                closedBetweenFrom = value;
                break;
            case "Closed Between To":
                closedBetweenTo = value;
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
            case "Employee ID":
                employeeId = value;
                break;
            case "Employee Name":
                employeeName = value;

    private String typeSubType;
    private String assignedTo;
    private String caseStatus;
    private String caseOrgUnit;

    public void setValues(String field, String value) {
        switch (field) {
            case "Assigned to":
                assignedTo = value;
                break;
            case "Type/Sub-Type":
                typeSubType = value;
                break;
            case "Status":
                caseStatus = value;
                break;
            case "Organization Unit":
                caseOrgUnit = value;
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

    public String getStatus() {
        return status;
    }

    public String getTypeSubType() {
        return typeSubType;
    }

    public String getPriority() {
        return priority;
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

    public String getClosedBetweenFrom() {
        return closedBetweenFrom;
    }

    public String getClosedBetweenTo() {
        return closedBetweenTo;
    }

    public String getCreatedBetweenFrom() {
        return createdBetweenFrom;
    }

    public String getCreatedBetweenTo() {
        return createdBetweenTo;
    }

    public String getEmployeeName() {
        return employeeName;
    }

    public String getEmployeeId() {
        return employeeId;
    }

    public String getCaseStatus() {
        return caseStatus;
    }

    public String getCaseOrgUnit() {
        return caseOrgUnit;
    }
}
