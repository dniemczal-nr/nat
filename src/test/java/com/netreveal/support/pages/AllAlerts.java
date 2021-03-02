package com.netreveal.support.pages;

public class AllAlerts {
    private String assignedTo;
    private String typeSubType;
    private String alertSource;
    private String searchAlertId;
    private String dateFrom;
    private String partyType;
    private String activeInactive;
    private String status;
    private String caseName;
    private String organizationUnit;
    private String customerRiskRate;
    private String branch;
    private String relationshipManager;
    private String caseStatus;
    private String caseReason;
    private String pep;
    private String rca;

    public void setValues(String field, String value) {
        switch (field) {
            case "Assigned to":
                assignedTo = value;
                break;
            case "Type/Sub-Type":
                typeSubType = value;
                break;
            case "Alert Source":
                alertSource = value;
                break;
            case "Alert ID":
                searchAlertId = value;
                break;
            case "Date From":
                dateFrom = value;
                break;
            case "Customer Risk Rate":
                customerRiskRate = value;
                break;
            case "Branch":
                branch = value;
                break;
            case "Relationship Manager":
                relationshipManager = value;
                break;
            case "Case Status":
                caseStatus = value;
                break;
            case "Case Reason":
                caseReason = value;
                break;
            case "PEP":
                pep = value;
                break;
            case "RCA":
                rca = value;
            case "Party Type":
                partyType = value;
                break;
            case "Active/Inactive":
                activeInactive = value;
                break;
            case "Status":
                status = value;
                break;
            case "Case Name":
                caseName = value;
                break;
            case "Organization Unit":
                organizationUnit = value;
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

    public String getSearchAlertId() {
        return searchAlertId;
    }

    public String getDateFrom() {
        return dateFrom;
    }

    public String getPartyType() {
        return partyType;
    }

    public String getActiveInactive() {
        return activeInactive;
    }

    public String getStatus() {
        return status;
    }

    public String getCaseName() {
        return caseName;
    }

    public String getOrganizationUnit() {
        return organizationUnit;
    public String getAssignedTo() {
        return assignedTo;
    }

    public String getCustomerRiskRate() {
        return customerRiskRate;
    }

    public String getBranch() {
        return branch;
    }

    public String getRelationshipManager() {
        return relationshipManager;
    }

    public String getCaseStatus() {
        return caseStatus;
    }

    public String getCaseReason() {
        return caseReason;
    }

    public String getPep() {
        return pep;
    }

    public String getRca() {
        return rca;
    }
}
