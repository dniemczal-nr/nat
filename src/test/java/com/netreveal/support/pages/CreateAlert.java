package com.netreveal.support.pages;

public class CreateAlert {

    private String assignmentName = "";
    private String description = "";
    private String domainType = "";
    private String orgUnit = "";
    private String alertCategory = "";
    private String score = "";
    private String alertReason = "";
    private String reportedBy = "";
    private String subAlertCategory = "";
    private String dueDate = "";

    public String getDescription() {
        return description;
    }

    public String getDomainType() {
        return domainType;
    }

    public String getOrgUnit() {
        return orgUnit;
    }

    public String getAlertCategory() {
        return alertCategory;
    }

    public String getScore() {
        return score;
    }

    public String getAlertReason() {
        return alertReason;
    }

    public String getReportedBy() {
        return reportedBy;
    }

    public String getSubAlertCategory() {
        return subAlertCategory;
    }

    public String getDueDate() {
        return dueDate;
    }

    public String getAssignmentName() {
        return assignmentName;
    }

    public void setValues(String field, String value) {
        switch (field) {
            case "Description":
                description = value;
                break;
            case "Type/Sub-Type":
                domainType = value;
                break;
            case "Organization Unit":
                orgUnit = value;
                break;
            case "Alert Category":
                alertCategory = value;
                break;
            case "Score":
                score = value;
                break;
            case "Alert Reason":
                alertReason = value;
                break;
            case "Reported By":
                reportedBy = value;
                break;
            case "Sub-Category":
                subAlertCategory = value;
                break;
            case "Due Date":
                dueDate = value;
                break;
            case "Assignment":
                assignmentName = value;
                break;
            default:
                break;
        }
    }
}
