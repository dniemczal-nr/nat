package com.netreveal.support.pages;

//FORBEASTCORE
public class Alert {

    private String alertId;
    private String status;
    private String numberOfMatches;
    private String typeSubType;
    private String actionInAuditLog;
    private String actionNotInAuditLog;

    private String matchScore;
    private String subjectName;
    private String subjectId;
    private String listName;
    private String checkName;
    private String allMatchData;

    public Alert() {
    }

    public Alert(String alertId, String status, String numberOfMatches) {
        this.alertId = alertId;
        this.status = status;
        this.numberOfMatches = numberOfMatches;
    }

    public Alert(String alertId, String status, String numberOfMatches, String actionInAuditLog,
                 String actionNotInAuditLog) {
        this.alertId = alertId;
        this.status = status;
        this.numberOfMatches = numberOfMatches;
        this.actionInAuditLog = actionInAuditLog;
        this.actionNotInAuditLog = actionNotInAuditLog;
    }

    public String getAllMatchData() {
        return allMatchData;
    }

    public Alert(String alertId, String matchScore, String subjectName, String subjectId, String listName,
                 String checkName, String allMatchData) {
        this.alertId = alertId;
        this.matchScore = matchScore;
        this.subjectName = subjectName;
        this.subjectId = subjectId;
        this.listName = listName;
        this.checkName = checkName;
        this.allMatchData = allMatchData;
    }

    public String getAlertId() {
        return alertId;
    }

    public String getStatus() {
        return status;
    }

    public String getNumberOfMatches() {
        return numberOfMatches;
    }

    public String getTypeSubType() {
        return typeSubType;
    }

    public String getActionInAuditLog() {
        return actionInAuditLog;
    }

    public String getActionNotInAuditLog() {
        return actionNotInAuditLog;
    }

    public String getMatchScore() {
        return matchScore;
    }

    public String getSubjectName() {
        return subjectName;
    }

    public String getSubjectId() {
        return subjectId;
    }

    public String getListName() {
        return listName;
    }

    public String getCheckName() {
        return checkName;
    }

    public void setAlertId(String alertId) {
        this.alertId = alertId;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    public void setNumberOfMatches(String numberOfMatches) {
        this.numberOfMatches = numberOfMatches;
    }

    public void setTypeSubType(String typeSubType) {
        this.typeSubType = typeSubType;
    }

    public void setActionInAuditLog(String actionInAuditLog) {
        this.actionInAuditLog = actionInAuditLog;
    }

    public void setActionNotInAuditLog(String actionNotInAuditLog) {
        this.actionNotInAuditLog = actionNotInAuditLog;
    }

    public void setValues(String field, String value) {
        switch (field) {
            case "Id":
                alertId = value;
                break;
            case "Status":
                status = value;
                break;
            case "Number Of Matches":
                numberOfMatches = value;
                break;
            case "Type/SubType":
                typeSubType = value;
                break;
            case "Action In AuditLog":
                actionInAuditLog = value;
                break;
            case "Action Not In AuditLog":
                actionNotInAuditLog = value;
                break;
            default:
                System.out.println("Alert.setValues() - NO SUCH FIELD");
                break;
        }
    }
}
