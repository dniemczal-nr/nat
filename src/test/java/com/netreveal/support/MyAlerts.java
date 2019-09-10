package com.netreveal.support;

public class MyAlerts {
    private String createBetweenFrom;
    private String typeSubType;
    private String alertReason;
    private String searchAlertId;
    private String dateFrom;

    public String getCreateBetweenFrom() {
        return createBetweenFrom;
    }

    void setValues(String field, String value) {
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
            default:
                break;
        }
    }

    public String getTypeSubType() {
        return typeSubType;
    }

    public String getAlertReason() {
        return alertReason;
    }

    public String getSearchAlertId() {
        return searchAlertId;
    }

    public String getDateFrom() {
        return dateFrom;
    }

}
