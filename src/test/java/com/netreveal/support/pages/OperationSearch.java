package com.netreveal.support.pages;

public class OperationSearch {
    private String operationId;
    private String customerId;
    private String operationType;
    private String customerName;
    private String operationChannel;
    private String originalCurrency;
    private String includePolicy;
    private String operationDateBetweenFrom;
    private String operationDateBetweenTo;
    private String debitCredit;
    private String valueFrom;
    private String valueTo;

    public void setValues(String field, String value) {
        switch (field) {
            case "Operation ID":
                operationId = value;
                break;
            case "Customer ID":
                customerId = value;
                break;
            case "Operation Type":
                operationType = value;
                break;
            case "Customer Name":
                customerName = value;
                break;
            case "Operation Channel":
                operationChannel = value;
                break;
            case "Original Currency":
                originalCurrency = value;
                break;
            case "Include Policy":
                includePolicy = value;
                break;
            case "Operation Date Between From":
                operationDateBetweenFrom = value;
                break;
            case "Operation Date Between To":
                operationDateBetweenTo = value;
                break;
            case "Debit/Credit":
                debitCredit = value;
                break;
            case "Value From":
                valueFrom = value;
                break;
            case "Value To":
                valueTo = value;
                break;
            default:
                break;
        }
    }

    public String getOperationId() {
        return operationId;
    }

    public String getCustomerId() {
        return customerId;
    }

    public String getOperationType() {
        return operationType;
    }

    public String getCustomerName() {
        return customerName;
    }

    public String getOperationChannel() {
        return operationChannel;
    }

    public String getOriginalCurrency() {
        return originalCurrency;
    }

    public String getIncludePolicy() {
        return includePolicy;
    }

    public String getOperationDateBetweenFrom() {
        return operationDateBetweenFrom;
    }

    public String getOperationDateBetweenTo() {
        return operationDateBetweenTo;
    }

    public String getDebitCredit() {
        return debitCredit;
    }

    public String getValueFrom() {
        return valueFrom;
    }

    public String getValueTo() {
        return valueTo;
    }
}
