package com.netreveal;

public enum NetRevealVersions {
    VERSION_7_6("7.6"),
    VERSION_6_1("6.1");

    private String versionNumber;

    NetRevealVersions(String versionNumber) {
        this.versionNumber = versionNumber;
    }

    public String versionNumber() {
        return versionNumber;
    }
}
