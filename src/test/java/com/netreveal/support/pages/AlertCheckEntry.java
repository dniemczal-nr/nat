package com.netreveal.support.pages;

import java.util.HashMap;
import java.util.List;

/**
 * @author class initiator: Bartosz Galazka (Poznan Office)
 */
public class AlertCheckEntry {

    private String alertId;
    private String autoTestId;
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
    private String sourceSystem;
    private String watchlistIndex;
    private String matchReason;
    private String testStatus;

    public AlertCheckEntry() {
    }

    public AlertCheckEntry(String alertId, String status, String numberOfMatches) {
        this.alertId = alertId;
        this.status = status;
        this.numberOfMatches = numberOfMatches;
    }

    public AlertCheckEntry(String alertId, String status, String numberOfMatches, String actionInAuditLog,
                           String actionNotInAuditLog) {
        this.alertId = alertId;
        this.status = status;
        this.numberOfMatches = numberOfMatches;
        this.actionInAuditLog = actionInAuditLog;
        this.actionNotInAuditLog = actionNotInAuditLog;
    }

    public AlertCheckEntry(String alertId, String matchScore, String subjectName, String subjectId, String listName,
                           String checkName, String allMatchData, String sourceSystem, String watchlistIndex) {
        this.alertId = alertId;
        this.matchScore = matchScore;
        this.subjectName = subjectName;
        this.subjectId = subjectId;
        this.listName = listName;
        this.checkName = checkName;
        this.allMatchData = allMatchData;
        this.sourceSystem = sourceSystem;
        this.watchlistIndex = watchlistIndex;
    }

    public String getAllMatchData() {
        return allMatchData;
    }

    public String getMatchReason() {
        return matchReason;
    }

    public String getAutoTestId() {
        return autoTestId;
    }

    public String getTestStatus() {
        return testStatus;
    }

    public AlertCheckEntry(String alertId, String autoTestId, String matchScore, String subjectName, String subjectId,
                           String listName, String checkName, String allMatchData, String sourceSystem,
                           String watchlistIndex, String matchReason) {
        this.alertId = alertId;
        this.autoTestId = autoTestId;
        this.matchScore = matchScore;
        this.subjectName = subjectName;
        this.subjectId = subjectId;
        this.listName = listName;
        this.checkName = checkName;
        this.allMatchData = allMatchData;
        this.sourceSystem = sourceSystem;
        this.watchlistIndex = watchlistIndex;
        this.matchReason = matchReason;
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

    public String getSourceSystem() {
        return sourceSystem;
    }

    public String getWatchlistIndex() {
        return watchlistIndex;
    }

    public void setAlertId(String alertId) {
        this.alertId = alertId;
    }

    public void setTestStatus(String testStatus) {
        this.testStatus = testStatus;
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

    public void setFieldValue(String field, String value) {
        switch (field) {
            case "Alert Id":
                alertId = value;
                break;
            case "AutoTest Id":
                autoTestId = value;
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
            case "Match Score":
                matchScore = value;
                break;
            case "Subject Name":
                subjectName = value;
                break;
            case "Subject Id":
                subjectId = value;
                break;
            case "List Name":
                listName = value;
                break;
            case "Check Name":
                checkName = value;
                break;
            case "All Match Data":
                allMatchData = value;
                break;
            case "Source System":
                sourceSystem = value;
                break;
            default:
                System.out.println("AlertCheckEntry.setValues() - NO SUCH FIELD");
                break;
        }
    }

    public String getFieldValue(String field) {
        switch (field) {
            case "Alert Id":
                return getAlertId();
            case "AutoTest Id":
                return getAutoTestId();
            case "Status":
                return getStatus();
            case "Number Of Matches":
                return getNumberOfMatches();
            case "Type/SubType":
                return getTypeSubType();
            case "Action In AuditLog":
                return getActionInAuditLog();
            case "Action Not In AuditLog":
                return getActionNotInAuditLog();
            case "Match Score":
                return getMatchScore();
            case "Subject Name":
                return getSubjectName();
            case "Subject Id":
                return getSubjectId();
            case "List Name":
                return getListName();
            case "Check Name":
                return getCheckName();
            case "All Match Data":
                return getAllMatchData();
            case "Source System":
                return getSourceSystem();
            case "Match Reason":
                return getMatchReason();
            default:
                System.out.println("AlertCheckEntry.getFieldValue() - NO SUCH FIELD");
                return null;
        }
    }

    public HashMap<String, String> getAlertCheckEntryDataAsMap() {
        HashMap<String, String> alertCheckEntryData = new HashMap<>();
        alertCheckEntryData.put("alertId", this.alertId);
        alertCheckEntryData.put("autoTestId", this.autoTestId);
        alertCheckEntryData.put("matchScore", this.matchScore);
        alertCheckEntryData.put("subjectName", this.subjectName);
        alertCheckEntryData.put("subjectId", this.subjectId);
        alertCheckEntryData.put("listName", this.listName);
        alertCheckEntryData.put("checkName", this.checkName);
        alertCheckEntryData.put("allMatchData", this.allMatchData);
        alertCheckEntryData.put("sourceSystem", this.sourceSystem);
        alertCheckEntryData.put("watchlistIndex", this.watchlistIndex);
        alertCheckEntryData.put("matchReason", this.matchReason);
        alertCheckEntryData.put("testStatus", this.testStatus);
        return alertCheckEntryData;
    }

    public static boolean doesAnyAlertCheckEntryOnListContainValueInField(List<AlertCheckEntry> list, String field,
                                                                          String value) {
        for (AlertCheckEntry alertCheckEntry : list) {
            if (alertCheckEntry.getFieldValue(field).contains(value)) {
                return true;
            }
        }
        return false;
    }
}
