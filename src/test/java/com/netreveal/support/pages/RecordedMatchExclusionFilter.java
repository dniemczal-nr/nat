package com.netreveal.support.pages;

public class RecordedMatchExclusionFilter {

    private String exclusionText;

    public void setValues(String field, String value) {
        switch (field) {
            case "Exclusion Text":
                exclusionText = value;
                break;
            default:
                break;
        }
    }

    public String getExclusionText() {
        return exclusionText;
    }
}
