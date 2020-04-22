package com.netreveal.support;

import java.util.Optional;

public class CreateCase {

    private String name = "";
    private String description = "";
    private String orgUnit = "";
    private String typeSubType = "";
    private String dueDate = "";
    private String risk = "";

    public void setValues(String field, String value) {
        switch (field) {
            case "Name":
                name = value;
                break;
            case "Description":
                description = value;
                break;
            case "Type/Sub-Type":
                typeSubType = value;
                break;
            case "Organization Unit":
                orgUnit = value;
                break;
            case "Due Date":
                dueDate = value;
                break;
            case "Risk":
                risk = value;
                break;
            default:
                break;
        }
    }

    public String getDescription() {
        return Optional.ofNullable(description).orElse("");
    }

    public String getOrgUnit() {
        return Optional.ofNullable(orgUnit).orElse("");
    }

    public String getTypeSubType() {
        return Optional.ofNullable(typeSubType).orElse("");
    }

    public String getDueDate() {
        return Optional.ofNullable(dueDate).orElse("");
    }

    public String getRisk() {
        return Optional.ofNullable(risk).orElse("");
    }

    public String getName() {
        return Optional.ofNullable(name).orElse("");
    }
}