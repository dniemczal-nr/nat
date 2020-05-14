package com.netreveal.support;

public class EimSearchSubjects {
    String customerType = "";

    public void setValues(String field, String value) {
        switch (field) {
            case "Customer Type":
                customerType = value;
                break;
            default:
                break;
        }
    }

    public String getCustomerType() {
        return customerType;
    }
}
