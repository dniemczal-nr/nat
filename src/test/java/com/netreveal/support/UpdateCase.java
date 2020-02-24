package com.netreveal.support;

import java.util.Optional;

public class UpdateCase {

    private String name;
    private String description;
    private String alternateIdentifier;
    private String dueDate;
    private String estimatedValue;

    void setValues(String field, String value) {
        switch (field.toLowerCase()) {
            case "name":
                name = value;
                break;
            case "description":
                description = value;
                break;
            case "alternate identifier":
                alternateIdentifier = value;
                break;
            case "due date":
                dueDate = value;
                break;
            case "estimated value":
                estimatedValue = value;
                break;
            default:
                break;
        }
    }

    public String getName() {
        return Optional.ofNullable(name).orElse("");
    }

    public String getDescription() {
        return Optional.ofNullable(description).orElse("");
    }

    public String getAlternateIdentifier() {
        return Optional.ofNullable(alternateIdentifier).orElse("");
    }

    public String getDueDate() {
        return Optional.ofNullable(dueDate).orElse("");
    }

    public String getEstimatedValue() {
        return Optional.ofNullable(estimatedValue).orElse("");
    }
}

