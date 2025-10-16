package com.netreveal.support.pages;

public class TransactionWorklist {

    private String assignedTo;
    private String assigned;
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
    private String searchMessageId;

    public void setValues(String field, String value) {
        switch (field) {
            case "Active":
                activeInactive = value;
                break;
            case "Assigned":
                assigned = value;
                break;
            case "Date From":
                this.dateFrom = value;    // Use 'dateFrom' instead of 'createdBetweenFrom'
                break;
            case "Message ID":
                searchMessageId = value;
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

    public String getAssigned() {
        return assigned;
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
}
