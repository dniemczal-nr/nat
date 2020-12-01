package com.netreveal.support.pages;

public class Accounts {

    private String accountName;
    private String customerName;
    private String branchName;
    private String relationshipManager;
    private String accountNumber;
    private String customerId;
    private String sortCode;
    private String accountType;
    private String openFor;
    private String organizationUnit;

    public void setValues(String field, String value) {
        switch (field) {
            case "Account Name":
                accountName = value;
                break;
            case "Customer Name":
                customerName = value;
                break;
            case "Branch Name":
                branchName = value;
                break;
            case "Relationship Manager":
                relationshipManager = value;
                break;
            case "Account Number":
                accountNumber = value;
                break;
            case "Customer ID":
                customerId = value;
                break;
            case "Sort Code":
                sortCode = value;
                break;
            case "Account Type":
                accountType = value;
                break;
            case "Open for":
                openFor = value;
                break;
            case "Organization Unit":
                organizationUnit = value;
                break;
            default:
                break;
        }
    }

    public String getAccountName() {
        return accountName;
    }

    public String getCustomerName() {
        return customerName;
    }

    public String getBranchName() {
        return branchName;
    }

    public String getRelationshipManager() {
        return relationshipManager;
    }

    public String getAccountNumber() {
        return accountNumber;
    }

    public String getCustomerId() {
        return customerId;
    }

    public String getSortCode() {
        return sortCode;
    }

    public String getAccountType() {
        return accountType;
    }

    public String getOpenFor() {
        return openFor;
    }

    public String getOrganizationUnit() {
        return organizationUnit;
    }
}
