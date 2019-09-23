package com.netreveal.support;

public class AllAlerts {
    private String typeSubType;
    private String alertSource;
    private String searchAlertId;
    private String dateFrom;
    private String dateTo;
    private String lastUpdateFrom;
    private String lastUpdateTo;
    private String caseId;
    private String caseName;
    private String counterpartFsgId;
    private String counterpartFsgName;
    private String mainAccountId;
    private String mainAccountName;
    private String actualActivity;
    private String rmInitials;
    private String rmName;
    private String transactionId;
    private String counterpartFsgRating;
    private String organizationUnitDropdown;
    private String scenarioTextbox;
    private String frequency;
    private String scoreFrom;
    private String scoreTo;
    private String closingDateFrom;
    private String closingDateTo;
    private String priority;
    private String activeFlag;

    void setValues(String field, String value) {
        switch (field) {
            case "Type/Sub-Type":
                typeSubType = value;
                break;
            case "Alert Source":
                alertSource = value;
                break;
            case "Alert ID":
                searchAlertId = value;
                break;
            case "Date From":
                dateFrom = value;
                break;
            case "Date To":
                dateTo = value;
                break;
            case "Last Update From":
                lastUpdateFrom = value;
                break;
            case "Last Update To":
                lastUpdateTo = value;
                break;
            case "Case ID":
                caseId = value;
                break;
            case "Case Name":
                caseName = value;
                break;
            case "Counterpart / FSG ID":
                counterpartFsgId = value;
                break;
            case "Counterpart / FSG Name":
                counterpartFsgName = value;
                break;
            case "Main Account ID":
                mainAccountId = value;
                break;
            case "Main Account Name":
                mainAccountName = value;
                break;
            case "Actual Activity":
                actualActivity = value;
                break;
            case "RM Initials":
                rmInitials = value;
                break;
            case "RM Name":
                rmName = value;
                break;
            case "Transaction ID":
                transactionId = value;
                break;
            case "Counterpart / FSG Rating":
                counterpartFsgRating = value;
                break;
            case "Organization Unit":
                organizationUnitDropdown = value;
                break;
            case "Scenario Name":
                scenarioTextbox = value;
                break;
            case "Frequency":
                frequency = value;
                break;
            case "Score From":
                scoreFrom = value;
                break;
            case "Score To":
                scoreTo = value;
                break;
            case "Closing Date From":
                closingDateFrom = value;
                break;
            case "Closing Date To":
                closingDateTo = value;
                break;
            case "Priority":
                priority = value;
                break;
            case "Active/Inactive":
                activeFlag = value;
                break;
            default:
                break;
        }
    }

    public String getTypeSubType() {
        return typeSubType;
    }

    public String getAlertSource() {
        return alertSource;
    }

    public String getSearchAlertId() {
        return searchAlertId;
    }

    public String getDateFrom() {
        return dateFrom;
    }

    public String getDateTo() {
        return dateTo;
    }

    public String getLastUpdateFrom() {
        return lastUpdateFrom;
    }

    public String getLastUpdateTo() {
        return lastUpdateTo;
    }

    public String getCaseId() {
        return caseId;
    }

    public String getCaseName() {
        return caseName;
    }

    public String getCounterpartFsgId() {
        return counterpartFsgId;
    }

    public String getCounterpartFsgName() {
        return counterpartFsgName;
    }

    public String getMainAccountId() {
        return mainAccountId;
    }

    public String getMainAccountName() {
        return mainAccountName;
    }

    public String getActualActivity() {
        return actualActivity;
    }

    public String getRmInitials() {
        return rmInitials;
    }

    public String getRmName() {
        return rmName;
    }

    public String getTransactionId() {
        return transactionId;
    }

    public String getCounterpartFsgRating() {
        return counterpartFsgRating;
    }

    public String getOrganizationUnitDropdown() {
        return organizationUnitDropdown;
    }

    public String getScenarioTextbox() {
        return scenarioTextbox;
    }

    public String getFrequency() {
        return frequency;
    }

    public String getScoreFrom() {
        return scoreFrom;
    }

    public String getScoreTo() {
        return scoreTo;
    }

    public String getClosingDateFrom() {
        return closingDateFrom;
    }

    public String getClosingDateTo() {
        return closingDateTo;
    }

    public String getPriority() {
        return priority;
    }

    public String getActiveFlag() {
        return activeFlag;
    }
}