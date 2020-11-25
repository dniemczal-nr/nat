package com.netreveal.support.pages;

public class AlertDetails {

    private String assignedTo;
    private String updatedBy;
    private String assignedBy;

    public void setValues(String field, String value) {
        switch (field) {
            case "Assigné à":
                assignedTo = value;
                break;
            case "Mis à jour par":
                updatedBy = value;
                break;
            case "Assigné par":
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
