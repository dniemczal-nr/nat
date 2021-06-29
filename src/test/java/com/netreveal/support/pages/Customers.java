package com.netreveal.support.pages;

public class Customers {
    private String customerId;
    private String customerName;
    private String taxNumber;
    private String customerType;
    private String organizationUnit;
    private String cddRisk;

    public void setValues(String field, String value) {
        switch (field) {
            case "Customer ID":
                customerId = value;
                break;
            case "Customer Name":
                customerName = value;
                break;
            case "Tax Number":
                taxNumber = value;
                break;
            case "Customer Type":
                customerType = value;
                break;
            case "Organization Unit":
                organizationUnit = value;
                break;
            case "CDD Risk":
                cddRisk = value;
                break;
            default:
                break;
        }
    }

    public String getCustomerId() {
        return customerId;
    }

    public String getCustomerName() {
        return customerName;
    }

    public String getTaxNumber() {
        return taxNumber;
    }

    public String getCustomerType() {
        return customerType;
    }

    public String getOrganizationUnit() {
        return organizationUnit;
    }

    public String getCddRisk() {
        return cddRisk;
    }
}