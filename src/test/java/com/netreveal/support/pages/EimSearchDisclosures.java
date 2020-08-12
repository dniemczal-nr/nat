package com.netreveal.support.pages;

public class EimSearchDisclosures {
    private String disclosureStatus = "";
    private String createdBy = "";
    private String filedBy = "";

    public void setValues(String field, String value) {
        switch (field) {
            case "Disclosure Status":
                disclosureStatus = value;
                break;
            case "Created By":
                createdBy = value;
                break;
            case "Filed By":
                filedBy = value;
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

    public String getFiledBy() {
        return filedBy;
    }
}
