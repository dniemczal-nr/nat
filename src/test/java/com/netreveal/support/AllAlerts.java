package com.netreveal.support;

public class AllAlerts {
    private String typeSubType;
    private String alertSource;
    private String searchAlertId;
    private String dateFrom;
    private String partyType;

    void setValues(String field, String value) {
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
}
