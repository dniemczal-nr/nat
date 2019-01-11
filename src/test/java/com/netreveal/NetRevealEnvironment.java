package com.netreveal;

public enum NetRevealEnvironment {
    VERSION_7_6("7.6");

    private String versionNumber;

    NetRevealEnvironment(String versionNumber) {
        this.versionNumber = versionNumber;
    }

    public static NetRevealEnvironment fromString(String version) {
        for (NetRevealEnvironment netRevealEnvironment : NetRevealEnvironment.values()) {
            if (netRevealEnvironment.versionNumber.equalsIgnoreCase(version)) {
                return netRevealEnvironment;
            }
        }
        return null;
    }
}
