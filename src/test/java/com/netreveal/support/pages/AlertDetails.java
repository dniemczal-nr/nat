package com.netreveal.support.pages;

public class AlertDetails {

    private String actionAuditLogsTabEntry;
    private String performedByAuditLogTabsEntry;
    private String statusAuditLogsTabEntry;
    private String reasonAuditLogsTabEntry;
    private String commentAuditLogsTabEntry;

    public String getActionAuditLogsTabEntry() {
        return actionAuditLogsTabEntry;
    }

    public String getPerformedByAuditLogTabsEntry() {
        return performedByAuditLogTabsEntry;
    }

    public String getStatusAuditLogsTabEntry() {
        return statusAuditLogsTabEntry;
    }

    public String getReasonAuditLogsTabEntry() {
        return reasonAuditLogsTabEntry;
    }

    public String getCommentAuditLogsTabEntry() {
        return commentAuditLogsTabEntry;
    }

    public void setValues(String field, String value) {
        switch (field) {
            case "Action in Audit Logs":
                actionAuditLogsTabEntry = value;
                break;
            case "Performed By in Audit Logs":
                performedByAuditLogTabsEntry = value;
                break;
            case "Status in Audit Logs":
                statusAuditLogsTabEntry = value;
                break;
            case "Reason in Audit Logs":
                reasonAuditLogsTabEntry = value;
                break;
            case "Comment in Audit Logs":
                commentAuditLogsTabEntry = value;
                break;
            default:
                break;
        }
    }
}
