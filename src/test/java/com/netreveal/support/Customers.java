package com.netreveal.support;

public class Customers {

    private String customerName;
    private String customerType;

    void setValues(String field, String value) {
        switch (field) {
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
}
