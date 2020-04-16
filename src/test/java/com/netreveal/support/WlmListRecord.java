package com.netreveal.support;

public class WlmListRecord {

    private String listName;
    private String entityID;
    private String reasonOfMatch;

    public WlmListRecord(String listName, String entityID, String reasonOfMatch) {
        this.listName = listName;
        this.entityID = entityID;
        this.reasonOfMatch = reasonOfMatch;
    }

    public String getListName() {
        return listName;
    }

    public String getEntityID() {
        return entityID;
    }

    public String getReasonOfMatch() {
        return reasonOfMatch;
    }
}
