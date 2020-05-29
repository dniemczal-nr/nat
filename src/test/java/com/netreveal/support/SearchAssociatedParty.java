package com.netreveal.support;

public class SearchAssociatedParty {

    private String associatedPartyName;
    private String associatedPartyType;

    public String getAssociatedPartyName() {
        return associatedPartyName;
    }

    public String getAssociatedPartyType() {
        return associatedPartyType;
    }

    void setValues(String field, String value) {
        switch (field) {
            case "Associated Party Name":
                associatedPartyName = value;
                break;
            case "Associated Party Type":
                associatedPartyType = value;
                break;
            default:
                break;
        }
    }
}
