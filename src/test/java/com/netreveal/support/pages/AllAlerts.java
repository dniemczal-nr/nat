package com.netreveal.support.pages;

public class AllAlerts {
    private String assignedTo;
    private String typeSubType;
    private String alertSource;
    private String searchAlertId;
    private String dateFrom;
    private String customerRiskRate;
    private String branch;
    private String relationshipManager;
    private String caseStatus;
    private String caseReason;
    private String pep;
    private String rca;
    private String activeInactive;
    private String status;
    private String assignmentStatus;
    private String typeSubTypeFilter;
    private String statusFilter;
    private String createdBetweenFrom;
    private String customerRefId;
    private String customerName;
    private String organizationUnit;

    public void setValues(String field, String value) {
        switch (field) {
            case "Customer Name":
                customerName = value;
                break;
            case "Assigned to":
                assignedTo = value;
                break;
            case "Type/Sub-Type":
                typeSubType = value;
                break;
            case "Customer Source Ref Id":
                customerRefId = value;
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
            case "Active/Inactive":
                activeInactive = value;
                break;
            case "Status":
                status = value;
                break;
            case "Case Reason":
                caseReason = value;
                break;
            case "PEP":
                pep = value;
                break;
            case "RCA":
                rca = value;
                break;
            case "Assignment Status":
                assignmentStatus = value;
                break;
            case "TypeSubType Filter":
                typeSubTypeFilter = value;
                break;
            case "Status Filter":
                statusFilter = value;
                break;
            case "Created Between/From":
                createdBetweenFrom = value;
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

    public String getCreatedBetweenFrom() {
        return createdBetweenFrom;
    }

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

    public String getActiveInactive() {
        return activeInactive;
    }

    public String getStatus() {
        return status;
    }

    public String getAssignmentStatus() {
        return assignmentStatus;
    }

    public String getTypeSubTypeFilter() {
        return typeSubTypeFilter;
    }

    public String getStatusFilter() {
        return statusFilter;
    }

    public String getCustomerRefId() {
        return customerRefId;
    }

    public String getCustomerName() {
        return customerName;
    }

    public String getOrganizationUnit() {
        return organizationUnit;
    }
}