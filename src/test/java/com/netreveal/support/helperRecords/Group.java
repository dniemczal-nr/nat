package com.netreveal.support.helperRecords;

import java.util.List;
import java.util.Objects;

public final class Group {
    private final String group;
    private final String domain;
    private final String orgunit;
    private final String role;

    public Group(String group, String domain, String orgunit, String role) {
        this.group = group;
        this.domain = domain;
        this.orgunit = orgunit;
        this.role = role;
    }

    public String group() {
        return group;
    }

    public String domain() {
        return domain;
    }

    public String orgunit() {
        return orgunit;
    }

    public String role() {
        return role;
    }

    @Override
    public boolean equals(Object obj) {
        if (obj == this) {
            return true;
        }
        if (obj == null || obj.getClass() != this.getClass()) {
            return false;
        }
        var that = (Group) obj;
        return Objects.equals(this.group, that.group)
                && Objects.equals(this.domain, that.domain)
                && Objects.equals(this.orgunit, that.orgunit)
                && Objects.equals(this.role, that.role);
    }

    @Override
    public int hashCode() {
        return Objects.hash(group, domain, orgunit, role);
    }

    @Override
    public String toString() {
        return "Group["
                + "group=" + group + ", "
                + "domain=" + domain + ", "
                + "orgunit=" + orgunit + ", "
                + "role=" + role + ']';
    }

    public Group(List<String> groupDefinition) {
        this(groupDefinition.get(0), groupDefinition.get(1), groupDefinition.get(2), groupDefinition.get(3));
    }
}
