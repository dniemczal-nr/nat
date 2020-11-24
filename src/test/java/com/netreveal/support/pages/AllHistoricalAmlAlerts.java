package com.netreveal.support.pages;

import java.util.Optional;

public class AllHistoricalAmlAlerts {

    private String alertId;
    private String caseId;

    public void setValues(String field, String value) {
        switch (field) {
            case "Alert ID":
                alertId = value;
                break;
            case "Case Identifier":
                caseId = value;
                break;
            default:
                break;
        }
    }

    public String getAlertId() {
        return Optional.ofNullable(alertId).orElse("");
    }

    public String getCaseId() {
        return Optional.ofNullable(caseId).orElse("");
    }
}
