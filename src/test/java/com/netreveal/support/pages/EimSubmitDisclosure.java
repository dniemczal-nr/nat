package com.netreveal.support.pages;

public class EimSubmitDisclosure {
    private String reason = "";
    private String comment = "";
    private String approver = "";

    public void setValues(String field, String value) {
        switch (field) {
            case "Reason":
                reason = value;
                break;
            case "Comment":
                comment = value;
                break;
            case "Approver":
                approver = value;
                break;
            default:
                break;
        }
    }

    public String getReason() {
        return reason;
    }

    public String getComment() {
        return comment;
    }

    public String getApprover() {
        return approver;
    }
}
