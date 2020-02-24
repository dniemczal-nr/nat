package com.netreveal.support;

import java.util.Optional;

public class CreateCase {
    private String name;
    private String description;
    private String domainType;
    private String orgUnit;
    private String alternateIdentifier;

    public String getName() {
        return Optional.ofNullable(name).orElse("");
    }

    public String getDescription() {
        return Optional.ofNullable(description).orElse("");
    }

    public String getDomainType() {
        return Optional.ofNullable(domainType).orElse("");
    }

    public String getOrgUnit() {
        return Optional.ofNullable(orgUnit).orElse("");
    }

    public String getAlternateIdentifier() {
        return Optional.ofNullable(alternateIdentifier).orElse("");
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
            case "Alternate Identifier":
                alternateIdentifier = value;
                break;
            default:
                break;
        }
    }

}
