package com.netreveal.support.helperRecords;

import java.util.List;
import java.util.Objects;

public final class Domain {
    private final String parentDomain;
    private final String domainName;

    public Domain(String parentDomain, String domainName) {
        this.parentDomain = parentDomain;
        this.domainName = domainName;
    }

    public String parentDomain() {
        return parentDomain;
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
                && Objects.equals(this.domainName, that.domainName);
    }

    @Override
    public int hashCode() {
        return Objects.hash(parentDomain, domainName);
    }

    @Override
    public String toString() {
        return "Domain["
                + "parentDomain=" + parentDomain + ", "
                + "domainName=" + domainName + ']';
    }

    public Domain(List<String> strings) {
        this(strings.get(0), strings.get(1));
    }
}