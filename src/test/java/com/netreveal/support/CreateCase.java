package com.netreveal.support;

public class CreateCase {
    private String name;
    private String description;
    private String domainType;
    private String orgUnit;
    private String category;

    public String getName() {
        return name;
    }

    public String getDescription() {
        return description;
    }

    public String getDomainType() {
        return domainType;
    }

    public String getCategory() {
        return category;
    }

    public String getOrgUnit() {
        return orgUnit;
    }

    void setValues(String field, String value) {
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
            case "Category":
                category = value;
                break;
            default:
                break;
        }
    }

}
