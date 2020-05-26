package com.netreveal.support;

public class EimSearchDisclosures {
    private String disclosureStatus = "";

    public void setValues(String field, String value) {
        switch (field) {
            case "Disclosure Status":
                disclosureStatus = value;
                break;
            default:
                break;
        }
    }

    public String getDisclosureStatus() {
        return disclosureStatus;
    }
}
