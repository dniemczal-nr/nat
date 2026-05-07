package com.netreveal.support.helperRecords;

import java.util.*;

public final class Domain {
    private final String parentDomain;
    private final String domainName;
    private final String domainCode;

    public Domain(String parentDomain, String domainName, String domainCode) {
        this.parentDomain = parentDomain;
        this.domainName = domainName;
        this.domainCode = domainCode;
    }

    public String parentDomain() {
        return parentDomain;
    }

    public String domainCode() {
        return domainCode;
    }

    public String domainName() {
        return domainName;
    }

    @Override
    public boolean equals(Object obj) {
        if (obj == this) {
            return true;
        }
        if (obj == null || obj.getClass() != this.getClass()) {
            return false;
        }
        var that = (Domain) obj;
        return Objects.equals(this.parentDomain, that.parentDomain)
                && Objects.equals(this.domainName, that.domainName)
                && Objects.equals(this.domainCode, that.domainCode);
    }

    @Override
    public int hashCode() {
        return Objects.hash(parentDomain, domainName, domainCode);
    }

    @Override
    public String toString() {
        return "Domain["
                + "parentDomain=" + parentDomain + ", "
                + "domainCode=" + domainCode + ", "
                + "domainName=" + domainName + ']';
    }

    public Domain(List<String> strings) {
        this(strings.get(0), strings.get(1), strings.get(2));
    }
}