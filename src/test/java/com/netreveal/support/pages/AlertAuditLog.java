package com.netreveal.support.pages;

public class AlertAuditLog {
    private String performedBy;
    private String performedFrom;
    private String performedTo;
    private String action;
    private String comment;
    private String fromStatus;
    private String toStatus;
    private String reason;

    public void setValues(String field, String value) {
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
            case "Comment":
                comment = value;
                break;
            case "From Status":
                fromStatus = value;
                break;
            case "To Status":
                toStatus = value;
                break;
            case "Reason":
                reason = value;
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

    public String getComment() {
        return comment;
    }

    public String getFromStatus() {
        return fromStatus;
    }

    public String getToStatus() {
        return toStatus;
    }

    public String getReason() {
        return reason;
    }

}
