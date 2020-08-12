package com.netreveal.support.pages;

public class LockManager {
    private String workflowAction = "";
    private String workflowComment = "";

    public void setValues(String field, String value) {
        switch (field) {
            case "Workflow Action":
                workflowAction = value;
                break;
            case "Workflow Comment":
                workflowComment = value;
                break;
            default:
                break;
        }
    }

    public String getWorkflowAction() {
        return workflowAction;
    }

    public String getWorkflowComment() {
        return workflowComment;
    }
}
