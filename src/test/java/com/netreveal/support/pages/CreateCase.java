package com.netreveal.support.pages;

public class CreateCase {
    private String name;
    private String description;
    private String domainType;
    private String orgUnit;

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

    public void setValues(String field, String value) {
        switch (field) {
            case "Name" -> name = value;
            case "Description" -> description = value;
            case "Type/Sub-Type" -> domainType = value;
            case "Organization Unit" -> orgUnit = value;
            default -> {
            }
        }
    }

}
