package com.netreveal.support.pages;

import java.util.Optional;

public class AllMinorGroups {
    private String ageInDaysTo;
    private String typeSubType;
    private String name;

    public void setValues(String field, String value) {
        switch (field) {
            case "Name":
                name = value;
                break;
            case "Type/Sub-Type":
                typeSubType = value;
                break;
            case "Age in Days (To)":
                ageInDaysTo = value;
                break;
            default:
                break;
        }
    }

    public String getTypeSubType() {
        return Optional.ofNullable(typeSubType).orElse("");
    }

    public String getAgeInDaysTo() {
        return Optional.ofNullable(ageInDaysTo).orElse("");
    }

    public String getName() {
        return Optional.ofNullable(name).orElse("");
    }
}