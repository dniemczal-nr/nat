package com.netreveal.support.helperRecords;

import java.util.Objects;

public final class Orgunit {
    private final String orgunitCode;
    private final String orgunitName;
    private final String orgunitDescription;

    public Orgunit(String orgunitCode, String orgunitName, String orgunitDescription) {
        this.orgunitCode = orgunitCode;
        this.orgunitName = orgunitName;
        this.orgunitDescription = orgunitDescription;
    }

    public String orgunitCode() {
        return orgunitCode;
    }

    public String orgunitName() {
        return orgunitName;
    }

    public String orgunitDescription() {
        return orgunitDescription;
    }

    @Override
    public boolean equals(Object obj) {
        if (obj == this) {
            return true;
        }
        if (obj == null || obj.getClass() != this.getClass()) {
            return false;
        }
        var that = (Orgunit) obj;
        return Objects.equals(this.orgunitCode, that.orgunitCode)
                && Objects.equals(this.orgunitName, that.orgunitName)
                && Objects.equals(this.orgunitDescription, that.orgunitDescription);
    }

    @Override
    public int hashCode() {
        return Objects.hash(orgunitCode, orgunitName, orgunitDescription);
    }

    @Override
    public String toString() {
        return "Orgunit["
                + "orgunitCode=" + orgunitCode + ", "
                + "orgunitName=" + orgunitName + ", "
                + "orgunitDescription=" + orgunitDescription + ']';
    }
}
