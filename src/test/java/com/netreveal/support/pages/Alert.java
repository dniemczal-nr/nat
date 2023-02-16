package com.netreveal.support.pages;

//FORBEASTCORE
public class Alert {

    private String id;
    private String status;
    private String numberOfMatches;
    private String typeSubType;
    private String actionInAuditLog;
    private String actionNotInAuditLog;

    public Alert() {
    }

    public Alert(String id, String status, String numberOfMatches) {
        this.id = id;
        this.status = status;
        this.numberOfMatches = numberOfMatches;
    }

    public Alert(String id, String status, String numberOfMatches, String actionInAuditLog,
                 String actionNotInAuditLog) {
        this.id = id;
        this.status = status;
        this.numberOfMatches = numberOfMatches;
        this.actionInAuditLog = actionInAuditLog;
        this.actionNotInAuditLog = actionNotInAuditLog;
    }

    public String getId() {
        return id;
    }

    public String getStatus() {
        return status;
    }

    public String getNumberOfMatches() {
        return numberOfMatches;
    }

    public String getTypeSubType() {
        return typeSubType;
    }

    public String getActionInAuditLog() {
        return actionInAuditLog;
    }

    public String getActionNotInAuditLog() {
        return actionNotInAuditLog;
    }

    public void setId(String id) {
        this.id = id;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    public void setNumberOfMatches(String numberOfMatches) {
        this.numberOfMatches = numberOfMatches;
    }

    public void setTypeSubType(String typeSubType) {
        this.typeSubType = typeSubType;
    }

    public void setActionInAuditLog(String actionInAuditLog) {
        this.actionInAuditLog = actionInAuditLog;
    }

    public void setActionNotInAuditLog(String actionNotInAuditLog) {
        this.actionNotInAuditLog = actionNotInAuditLog;
    }

    public void setValues(String field, String value) {
        switch (field) {
            case "Id":
                id = value;
                break;
            case "Status":
                status = value;
                break;
            case "Number Of Matches":
                numberOfMatches = value;
                break;
            case "Type/SubType":
                typeSubType = value;
                break;
            case "Action In AuditLog":
                actionInAuditLog = value;
                break;
            case "Action Not In AuditLog":
                actionNotInAuditLog = value;
                break;
            default:
                System.out.println("Alert.setValues() - NO SUCH FIELD");
                break;
        }
    }

    public boolean doesItContainSuchFields(String id, String status, String numberOfMatches,
                                                    String typeSubType) {
        String checksum = id + status + numberOfMatches + typeSubType;
        if (!checksum.equals("")) {
            return
                    (id.equals("") || this.id.equals(id))
                            && (status.equals("") || this.status.equals(status))
                            && (numberOfMatches.equals("") || this.numberOfMatches.equals(numberOfMatches))
                            && (typeSubType.equals("") || this.typeSubType.equals(typeSubType));
        } else {
            return false;
        }
    }
}
