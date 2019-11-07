package com.netreveal.support;

public class AllAlerts {
    private String alertSource;
    private String branch;
    private String businessLine;
    private String dateFrom;
    private String searchAlertId;
    private String fiscalFlag;
    private String kycSegment;
    private String market;
    private String orgUnit;
    private String typeSubType;

    public void setValues(String field, String value) {
        switch (field.toLowerCase()) {
            case "alert id":
                searchAlertId = value;
                break;
            case "alert source":
                alertSource = value;
                break;
            case "business line":
                businessLine = value;
                break;
            case "branch":
                branch = value;
                break;
            case "date from":
                dateFrom = value;
                break;
            case "fiscal flag":
                fiscalFlag = value;
                break;
            case "kyc segment":
                kycSegment = value;
                break;
            case "market":
                market = value;
                break;
            case "org unit":
                orgUnit = value;
                break;
            case "type/sub-type":
                typeSubType = value;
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

    public String getBranch() {
        return branch;
    }

    public String getKycSegment() {
        return kycSegment;
    }

    public String getFiscalFlag() {
        return fiscalFlag;
    }

    public String getMarket() {
        return market;
    }

    public String getOrgUnit() {
        return orgUnit;
    }

    public String getBusinessLine() {
        return businessLine;
    }

    public String getSearchAlertId() {
        return searchAlertId;
    }

    public String getDateFrom() {
        return dateFrom;
    }
}
