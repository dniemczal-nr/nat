package com.netreveal.support.pages;

import org.apache.commons.lang3.RandomStringUtils;

public class MatchExclusionRuleSet {

    private String name;
    private String description = "";
    private String orgUnit = "";
    private String enabled = "";
    private String domain = "";

    public void setValues(String field, String value) {
        switch (field) {
            case "Name":
                name = value.equals("any") ? RandomStringUtils.randomAlphanumeric(12) : value;
                break;
            case "Description":
                description = value;
                break;
            case "Org Unit":
                orgUnit = value;
                break;
            case "Domain":
                domain = value;
                break;
            case "Enabled":
                enabled = value;
                break;
            default:
                break;
        }
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getDescription() {
        return description;
    }

    public String getOrgUnit() {
        return orgUnit;
    }

    public String getEnabled() {
        return enabled;
    }

    public String getDomain() {
        return domain;
    }
}