package com.netreveal.support.pages;

public class EimAuditLogSearch {
    private String action = "";
    private String performedBetweenFrom = "";
    private String performedBetweenTo = "";
    private String performedBy = "";

    public void setValues(String field, String value) {
        switch (field) {
            case "Performed By":
                performedBy = value;
                break;
            case "Action":
                action = value;
                break;
            case "Performed Between From":
                performedBetweenFrom = value;
                break;
            case "Performed Between To":
                performedBetweenTo = value;
                break;
            default:
                break;
        }
    }

    public String getPerformedBy() {
        return performedBy;
    }

    public String getAction() {
        return action;
    }

    public String getPerformedBetweenFrom() {
        return performedBetweenFrom;
    }

    public String getPerformedBetweenTo() {
        return performedBetweenTo;
    }
}
