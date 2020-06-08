package com.netreveal.support.pages;

public class EimSearchDisclosures {
    private String disclosureStatus = "";
    private String createdBy = "";

    public void setValues(String field, String value) {
        switch (field) {
            case "Disclosure Status":
                disclosureStatus = value;
                break;
            case "Created By":
                createdBy = value;
                break;
            default:
                break;
        }
    }

    public String getDisclosureStatus() {
        return disclosureStatus;
    }

    public String getCreatedBy() {
        return createdBy;
    }
}
