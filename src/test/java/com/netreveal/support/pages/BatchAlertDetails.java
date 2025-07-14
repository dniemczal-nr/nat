package com.netreveal.support.pages;

public class BatchAlertDetails {

    private String alertId;
    private String score;
    private String orgUnit;
    private String subjectName;
    private String subjectId;
    private String alertBestMatches;
    private String matches;
    private String status;
    private String assignedTo;
    private String watchlist;
    private String checkName;

    public void setValues(String field, String value) {
        switch (field) {
            case "Alert ID":
                alertId = value;
                break;
            case "Score":
                score = value;
                break;
            case "Subject Name":
                subjectName = value;
                break;
            case "Subject ID":
                subjectId = value;
                break;
            case "Alert Best Matches":
                alertBestMatches = value;
                break;
            case "Matches":
                matches = value;
                break;
            case "Status":
                status = value;
                break;
            case "Assigned To":
                assignedTo = value;
                break;
            case "Organization Unit":
                orgUnit = value;
                break;
            case "Watchlist":
                watchlist = value;
                break;
            case "Check Name":
                checkName = value;
                break;
            default:
                break;
        }
    }

    public String getAlertId() {
        return alertId;
    }

    public String getScore() {
        return score;
    }

    public String getOrgUnit() {
        return orgUnit;
    }

    public String getSubjectName() {
        return subjectName;
    }

    public String getSubjectId() {
        return subjectId;
    }

    public String getAlertBestMatches() {
        return alertBestMatches;
    }

    public String getMatches() {
        return matches;
    }

    public String getStatus() {
        return status;
    }

    public String getAssignedTo() {
        return assignedTo;
    }

    public String getWatchlist() {
        return watchlist;
    }

    public String getCheckName() {
        return checkName;
    }
}
