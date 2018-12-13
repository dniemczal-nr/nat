package com.netreveal.common.support;

public class RealTimeAlertDetails {

    private String selectWorkflowAction;

    public String getSelectWorkflowAction() {
        return selectWorkflowAction;
    }

    public void setValues(String field, String value) {
        switch (field) {
            case "Select Workflow Action":
                selectWorkflowAction = value;
                break;
            default:
                break;
        }

    }
}
