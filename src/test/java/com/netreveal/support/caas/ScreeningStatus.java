package com.netreveal.support.caas;

public enum ScreeningStatus {
    APPROVED("APPROVED"),
    ERROR("ERROR"),
    REJECTED("REJECTED");


    private final String value;

    ScreeningStatus(String value) {
        this.value = value;
    }

    public String getValue() {
        return value;
    }
}
