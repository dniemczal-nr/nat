package com.netreveal.support;

import java.util.Optional;

public class AllAlerts {
    private String typeSubType;
    private String alertSource;
    private String searchAlertId;
    private String dateFrom;
    private String activeInactive;
    private String status;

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
            case "Active/Inactive":
                activeInactive = value;
                break;
            case "Status":
                status = value;
                break;
            default:
                break;
        }
    }

    public String getTypeSubType() {
        return Optional.ofNullable(typeSubType).orElse("");
    }

    public String getAlertSource() {
        return Optional.ofNullable(alertSource).orElse("");
    }

    public String getSearchAlertId() {
        return Optional.ofNullable(searchAlertId).orElse("");
    }

    public String getActiveInactive() {
        return Optional.ofNullable(activeInactive).orElse("");
    }

    public String getStatus() {
        return Optional.ofNullable(status).orElse("");
    }

    public String getDateFrom() {
        return Optional.ofNullable(dateFrom).orElse("");
    }
}
