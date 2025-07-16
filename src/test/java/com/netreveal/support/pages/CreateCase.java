package com.netreveal.support.pages;

public class CreateCase {
    private String name;
    private String description;
    private String domainType;
    private String orgUnit;
    private String dueDate;
    private String riskDropdown;
    private String risk;
    private String caseReason;
    private String orderType;
    private String legislationDropdown;
    private String orderLinkedToDisclosureDropdown;
    private String typeSubTypeDropdown;
    private String orgUnitDropdown;
    private String reportingSegmentDropdown;

    public String getName() {
        return name;
    }

    public String getDescription() {
        return description;
    }

    public String getDomainType() {
        return domainType;
    }

    public String getOrgUnit() {
        return orgUnit;
    }

    public String getDueDate() {
        return dueDate;
    }

    public String getRiskDropdown() {
        return riskDropdown;
    }

    public String getRisk() {
        return risk;
    }

    public String getCaseReason() {
        return caseReason;
    }

    public String getOrderType() {
        return orderType;
    }

    public String getLegislationDropdown() {
        return legislationDropdown;
    }

    public String getOrderLinkedToDisclosureDropdown() {
        return orderLinkedToDisclosureDropdown;
    }

    public String getTypeSubTypeDropdown() {
        return typeSubTypeDropdown;
    }

    public String getOrgUnitDropdown() {
        return orgUnitDropdown;
    }

    public String getReportingSegmentDropdown() {
        return reportingSegmentDropdown;
    }

    public void setName(String name) {
        this.name = name;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    public void setDomainType(String domainType) {
        this.domainType = domainType;
    }

    public void setOrgUnit(String orgUnit) {
        this.orgUnit = orgUnit;
    }

    public void setDueDate(String dueDate) {
        this.dueDate = dueDate;
    }

    public void setRiskDropdown(String riskDropdown) {
        this.riskDropdown = riskDropdown;
    }

    public void setRisk(String risk) {
        this.risk = risk;
    }

    public void setCaseReason(String caseReason) {
        this.caseReason = caseReason;
    }

    public void setOrderType(String orderType) {
        this.orderType = orderType;
    }

    public void setLegislationDropdown(String legislationDropdown) {
        this.legislationDropdown = legislationDropdown;
    }

    public void setOrderLinkedToDisclosureDropdown(String orderLinkedToDisclosureDropdown) {
        this.orderLinkedToDisclosureDropdown = orderLinkedToDisclosureDropdown;
    }

    public void setTypeSubTypeDropdown(String typeSubTypeDropdown) {
        this.typeSubTypeDropdown = typeSubTypeDropdown;
    }

    public void setOrgUnitDropdown(String orgUnitDropdown) {
        this.orgUnitDropdown = orgUnitDropdown;
    }

    public void setReportingSegmentDropdown(String reportingSegmentDropdown) {
        this.reportingSegmentDropdown = reportingSegmentDropdown;
    }

    // Set values based on field label
    public void setValues(String field, String value) {
        switch (field) {
            case "Name":
                name = value;
                break;
            case "Description":
                description = value;
                break;
            case "Type/Sub-Type":
                domainType = value;
                break;
            case "Organization Unit":
                orgUnit = value;
                break;
            case "Due Date":
                dueDate = value;
                break;
            case "Risk Dropdown":
                riskDropdown = value;
                break;
            case "Risk":
                risk = value;
                break;
            case "Case Reason":
                caseReason = value;
                break;
            case "Order Type":
                orderType = value;
                break;
            case "Legislation":
                legislationDropdown = value;
                break;
            case "Order Linked To Disclosure":
                orderLinkedToDisclosureDropdown = value;
                break;
            case "Type/SubType":
                typeSubTypeDropdown = value;
                break;
            case "Org Unit":
                orgUnitDropdown = value;
                break;
            case "Reporting Segment":
                reportingSegmentDropdown = value;
                break;
            default:
                break;
        }
    }
}
