package com.netreveal.enums;


public enum RiskScore {
    LOW(1065),
    HIGH(335),
    MODERATE(700);

    private final long noOfDays;

    RiskScore(long noOfDays) {
        this.noOfDays = noOfDays;
    }

    public long getTotalNoOfDays() {
        return noOfDays;
    }

}