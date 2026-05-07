package com.netreveal.support.caas;

public enum ScreeningType {
    LIVEMONITORING("LiveMonitoring"),
    PAYMENT("Payment"),
    ENTITY("Entity");

    private final String value;

    ScreeningType(String value) {
        this.value = value;
    }

    public String getValue() {
        return value;
    }
}
