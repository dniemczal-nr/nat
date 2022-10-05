package com.netreveal.support.pages;

public class AllCases {

    private String typeSubType;
    private String assignedTo;
    private String caseStatus;
    private String caseOrgUnit;
    private String dateFrom;
    private String risk;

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
            case "Date From":
                dateFrom = value;
                break;
            case "Risk":
                risk = value;
                break;
            default:
                break;
        }
    }

    public String getTypeSubType() {
        return typeSubType;
    }

    public String getAssignedTo() {
        return assignedTo;
    }

    public String getCaseStatus() {
        return caseStatus;
    }

    public String getCaseOrgUnit() {
        return caseOrgUnit;
    }

    public String getDateFrom() {
        return dateFrom;
    }

    public String getRisk() {
        return risk;
    }
}
