package com.netreveal.support;

import com.fasterxml.jackson.annotation.JsonProperty;

import java.util.Objects;

public class GroupToRoleMapping {

    @JsonProperty("Role")
    private String role;

    @JsonProperty("Domain")
    private String domain;

    @JsonProperty("Organization Unit")
    private String organizationUnit;

    public GroupToRoleMapping() {
        // Default constructor for JSON deserialization
    }

    public GroupToRoleMapping(String role, String domain, String organizationUnit) {
        this.role = normalize(role);
        this.domain = normalize(domain);
        this.organizationUnit = normalize(organizationUnit);
    }

    public String getRole() {
        return role;
    }

    public void setRole(String role) {
        this.role = normalize(role);
    }

    public String getDomain() {
        return domain;
    }

    public void setDomain(String domain) {
        this.domain = normalize(domain);
    }

    public String getOrganizationUnit() {
        return organizationUnit;
    }

    public void setOrganizationUnit(String organizationUnit) {
        this.organizationUnit = normalize(organizationUnit);
    }

    private String normalize(String value) {
        if (value == null) {
            return null;
        }
        return value.trim().toLowerCase();
    }

    @Override
    public boolean equals(Object o) {

        if (this == o) {
            return true;
        }
        if (!(o instanceof GroupToRoleMapping)) {
            return false;
        }

        GroupToRoleMapping that = (GroupToRoleMapping) o;

        return role.equals(that.role)
                && domain.equals(that.domain)
                && organizationUnit.equals(that.organizationUnit);
    }

    @Override
    public int hashCode() {
        return Objects.hash(role, domain, organizationUnit);
    }

    @Override
    public String toString() {
        return role + " | " + domain + " | " + organizationUnit;
    }
}
