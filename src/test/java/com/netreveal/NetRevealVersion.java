package com.netreveal;

public enum NetRevealVersion {
    VERSION_7_6("7.6"),
    VERSION_6_1("6.1");

    private String versionNumber;

    NetRevealVersion(String versionNumber) {
        this.versionNumber = versionNumber;
    }

    public static NetRevealVersion fromString(String version) {
        for (NetRevealVersion netRevealVersion : NetRevealVersion.values()) {
            if (netRevealVersion.versionNumber.equalsIgnoreCase(version)) {
                return netRevealVersion;
            }
        }
        return null;
    }
}
