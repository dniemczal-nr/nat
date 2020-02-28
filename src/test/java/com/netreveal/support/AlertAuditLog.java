package com.netreveal.support;

public class AlertAuditLog {
    private String performedBy;
    private String performedFrom;
    private String performedTo;
    private String action;

    void setValues(String field, String value) {
        switch (field) {
            case "Performed By":
                performedBy = value;
                break;
            case "Performed Between From":
                performedFrom = value;
                break;
            case "Performed Between To":
                performedTo = value;
                break;
            case "Action":
                action = value;
                break;
            default:
                break;
        }
    }

    public String getAction() {
        return action;
    }

    public String getPerformedTo() {
        return performedTo;
    }

    public String getPerformedFrom() {
        return performedFrom;
    }

    public String getPerformedBy() {
        return performedBy;
    }
}
