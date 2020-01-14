package com.netreveal.support;

public class CreateAlert {

    private String alertCategory = "";
    private String alertReason = "";
    private String description = "";
    private String domainType = "";
    private String dueDate = "";
    private String fiscalFlag = "";
    private String orgUnit = "";
    private String priorityFlag = "";
    private String rapatFlag = "";
    private String reportedBy = "";
    private String score = "";
    private String subAlertCategory = "";
    private String tfFlag = "";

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

    public String getPriorityFlag() {
        return priorityFlag;
    }

    public String getRapatFlag() {
        return rapatFlag;
    }

    public String getTfFlag() {
        return tfFlag;
    }

    public String getFiscalFlag() {
        return fiscalFlag;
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
            case "Priority Flag":
                priorityFlag = value;
                break;
            case "Rapat Flag":
                rapatFlag = value;
                break;
            case "TF Flag":
                tfFlag = value;
                break;
            case "Fiscal Flag":
                fiscalFlag = value;
                break;
            default:
                break;
        }
    }
}
