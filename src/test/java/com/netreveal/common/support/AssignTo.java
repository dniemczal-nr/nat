package com.netreveal.common.support;

public class AssignTo {

    private String assignTo;

    public String getAssignTo() {
        return assignTo;
    }

    public void setValues(String field, String value) {
        switch (field) {
            case "Assigned to:":
                assignTo = value;
                break;
            default:
                break;
        }

    }
}
