package com.netreveal.support.caas;

import com.fasterxml.jackson.annotation.JsonProperty;

public class ScreeningResultItem {
    private String id;

    // JSON field is "Type", Java convention is "type"
    @JsonProperty("Type")
    private String type;

    private String status;

    public String getId() {
        return id;
    }

    public void setId(String id) {
        this.id = id;
    }

    public String getType() {
        return type;
    }

    public void setType(String type) {
        this.type = type;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }
}
