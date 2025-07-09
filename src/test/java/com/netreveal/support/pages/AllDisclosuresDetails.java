package com.netreveal.support.pages;

public class AllDisclosuresDetails {

    private String caseName;
    private String caseId;
    private String createdDateFrom;
    private String createdDateTo;
    private String lastUpdatedFrom;
    private String lastUpdatedTo;
    private String disclosureId;
    private String disclosureType;      // NCA_REPORT_TYPE (dropdown: PoCA, TACT, etc.)
    private String disclosureStatus;    // STATUS_ID
    private String typeSubType;         // DOMAIN_ID
    private String orgUnit;             // ORGUNIT_CODE
    private String subjectName;
    private String subjectId;
    private String subjectTaxNumber;
    private String accountId;
    private String sarId;
    private String filedBetweenFrom;
    private String filedBetweenTo;
    private String createdBy;
    private String lastUpdatedBy;
    private String assignedTo;
    private String glossaryCode;
    private String defenceRequested;

    public void setValues(String field, String value) {
        switch (field) {
            case "Case Name":
                caseName = value;
                break;
            case "Case ID":
                caseId = value;
                break;
            case "Created Date From":
                createdDateFrom = value;
                break;
            case "Created Date To":
                createdDateTo = value;
                break;
            case "Last Updated From":
                lastUpdatedFrom = value;
                break;
            case "Last Updated To":
                lastUpdatedTo = value;
                break;
            case "Disclosure ID":
                disclosureId = value;
                break;
            case "Disclosure Type":
                disclosureType = value;
                break;
            case "Disclosure Status":
                disclosureStatus = value;
                break;
            case "Type / Sub Type":
                typeSubType = value;
                break;
            case "Org Unit":
                orgUnit = value;
                break;
            case "Subject Name":
                subjectName = value;
                break;
            case "Subject ID":
                subjectId = value;
                break;
            case "Subject Tax Number":
                subjectTaxNumber = value;
                break;
            case "Account ID":
                accountId = value;
                break;
            case "SAR ID":
                sarId = value;
                break;
            case "Filed Date From":
                filedBetweenFrom = value;
                break;
            case "Filed Date To":
                filedBetweenTo = value;
                break;
            case "Created By":
                createdBy = value;
                break;
            case "Last Updated By":
                lastUpdatedBy = value;
                break;
            case "Assigned To":
                assignedTo = value;
                break;
            case "Glossary Code":
                glossaryCode = value;
                break;
            case "Defence Requested":
                defenceRequested = value;
                break;
            default:
                break;
        }
    }

    public String getCaseName() {
        return caseName;
    }

    public String getCaseId() {
        return caseId;
    }

    public String getCreatedDateFrom() {
        return createdDateFrom;
    }

    public String getCreatedDateTo() {
        return createdDateTo;
    }

    public String getLastUpdatedFrom() {
        return lastUpdatedFrom;
    }

    public String getLastUpdatedTo() {
        return lastUpdatedTo;
    }

    public String getDisclosureId() {
        return disclosureId;
    }

    public String getDisclosureType() {
        return disclosureType;
    }

    public String getDisclosureStatus() {
        return disclosureStatus;
    }

    public String getTypeSubType() {
        return typeSubType;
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

    public String getSubjectTaxNumber() {
        return subjectTaxNumber;
    }

    public String getAccountId() {
        return accountId;
    }

    public String getSarId() {
        return sarId;
    }

    public String getFiledBetweenFrom() {
        return filedBetweenFrom;
    }

    public String getFiledBetweenTo() {
        return filedBetweenTo;
    }

    public String getCreatedBy() {
        return createdBy;
    }

    public String getLastUpdatedBy() {
        return lastUpdatedBy;
    }

    public String getAssignedTo() {
        return assignedTo;
    }

    public String getGlossaryCode() {
        return glossaryCode;
    }

    public String getDefenceRequested() {
        return defenceRequested;
    }
}