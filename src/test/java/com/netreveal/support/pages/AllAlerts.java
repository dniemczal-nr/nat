package com.netreveal.support.pages;

public class AllAlerts {
    private String typeSubType;
    private String alertSource;
    private String searchAlertId;
    private String dateFrom;
    private String partyType;
    private String activeInactive;
    private String status;
    private String caseName;
    private String organizationUnit;

    public void setValues(String field, String value) {
        switch (field) {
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
    }
}
