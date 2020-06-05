package com.netreveal.support.pages;

public class CreateMinorGroup {

    private String name;
    private String typeSubType;
    private String organizationUnit;

    public void setValues(String field, String value) {
        switch (field) {
            case "Name":
                name = value;
                break;
            case "Type/Sub-Type":
                typeSubType = value;
                break;
            case "Organization Unit":
                organizationUnit = value;
                break;
            default:
                break;
        }
    }

    public String getTypeSubType() {
        return typeSubType;
    }

    public String getName() {
        return name;
    }

    public String getOrganizationUnit() {
        return organizationUnit;
    }
}