package com.netreveal.support.pages;

import java.util.Date;

public class StandardListRow {
    private String entityId;
    private String countryName;

    public StandardListRow() {
        entityId = String.valueOf(new Date().getTime());
    }

    public void setValues(String field, String value) {
        switch (field) {
            case "Country Name":
                countryName = value;
                break;
            default:
                break;
        }
    }

    public String getEntityId() {
        return entityId;
    }

    public String getCountryName() {
        return countryName;
    }
}
