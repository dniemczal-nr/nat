package com.netreveal.support.pages;

public class CreateOrEditDisclosure {
    private String script = "";
    private String description = "";

    public void setValues(String field, String value) {
        switch (field) {
            case "Script":
                script = value;
                break;
            case "Explanation / Description":
                description = value;
                break;
            default:
                break;
        }
    }

    public String getScript() {
        return script;
    }

    public String getDescription() {
        return description;
    }
}
