package com.netreveal.support.pages;

public class Customers {
    private String customerId;
    private String customerName;
    private String customerType;

    public void setValues(String field, String value) {
        switch (field) {
            case "ID Client":
            case "Customer ID":
                customerId = value;
                break;
            case "Customer Name":
            case "Nom du client":
                customerName = value;
                break;
            case "Customer Type":
            case "Type personne":
                customerType = value;
                break;
            default:
                break;
        }
    }

    public String getCustomerName() {
        return customerName;
    }

    public String getCustomerType() {
        return customerType;
    }

    public String getCustomerId() {
        return customerId;
    }
}
