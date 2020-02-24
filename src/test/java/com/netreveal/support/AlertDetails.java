package com.netreveal.support;

public class AlertDetails {

    private String assignedTo;
    private String updatedBy;
    private String assignedBy;

    void setValues(String field, String value) {
        switch (field) {
            case "Assigned to":
                assignedTo = value;
                break;
            case "Updated by":
                updatedBy = value;
                break;
            case "Assigned by":
                assignedBy = value;
                break;
            default:
                break;
        }
    }

    public String getAssignedTo() {
        return assignedTo;
    }

    public String getUpdatedBy() {
        return updatedBy;
    }

    public String getAssignedBy() {
        return assignedBy;
    }
}
