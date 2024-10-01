package com.netreveal.support.pages;

public class MyAlerts {
    private String createBetweenFrom;
    private String typeSubType;
    private String alertReason;
    private String searchAlertId;
    private String dateFrom;
    private String alertSource;
    private String customerRiskRate;
    private String branch;
    private String relationshipManager;
    private String caseStatus;
    private String caseReason;
    private String pep;
    private String rca;

    public String getCreateBetweenFrom() {
        return createBetweenFrom;
    }

    public void setValues(String field, String value) {
        switch (field) {
            case "Create Between From":
                createBetweenFrom = value;
                break;
            case "Type/Sub-Type":
                typeSubType = value;
                break;
            case "Alert Reason":
                alertReason = value;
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
