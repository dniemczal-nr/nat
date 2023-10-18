package com.netreveal.support.pages;

import static com.util.Config.getCurrentIterationNumber;

public class EimSearchSubjects {
    private String associatedPartyName = "";
    private String associatedPartyType = "";
    private String associatedPartyCategory = "";
    private String counterpartName = "";
    private String customerName = "";
    private String customerId = "";
    private String customerType = "";
    private SubjectType subjectType;

    public void setValues(String field, String value) {
        switch (field) {
            case "Customer Type":
                customerType = value;
                break;
            case "Associated Party Name":
                associatedPartyName = value;
                break;
            case "Associated Party Type":
                associatedPartyType = value;
                break;
            case "Associated Party Category":
                associatedPartyCategory = value;
                break;
            case "Customer Name":
                customerName = value;
                break;
            case "Customer Id":
                customerId = value;
                break;
            case "Counterparty Name":
                counterpartName = value;
                break;
            case "Subject Type":
                setSubjectType(value);
                break;
            default:
                break;
        }
    }

    public void setDeltaValues(String field, String value) {
        switch (field) {
            case "Customer Type":
                customerType = value;
                break;
            case "Associated Party Name":
                associatedPartyName = value;
                break;
            case "Associated Party Type":
                associatedPartyType = value;
                break;
            case "Associated Party Category":
                associatedPartyCategory = value;
                break;
            case "Customer Name":
                customerName = value;
                break;
            case "Customer Id":
                customerId = getCurrentIterationNumber() + "_" + value;
                break;
            case "Counterparty Name":
                counterpartName = value;
                break;
            case "Subject Type":
                setSubjectType(value);
                break;
            default:
                break;
        }
    }

    public String getCustomerType() {
        return customerType;
    }

    public String getAssociatedPartyName() {
        return associatedPartyName;
    }

    public String getAssociatedPartyType() {
        return associatedPartyType;
    }

    public String getAssociatedPartyCategory() {
        return associatedPartyCategory;
    }

    public String getCustomerName() {
        return customerName;
    }

    public String getCustomerId() {
        return customerId;
    }

    public String getCounterpartName() {
        return counterpartName;
    }

    public SubjectType getSubjectType() {
        return subjectType;
    }

    private void setSubjectType(String type) {
        switch (type) {
            case "Customer":
                subjectType = SubjectType.customer;
                break;
            case "Associated Party":
                subjectType = SubjectType.associatedParty;
                break;
            case "Counter Party":
                subjectType = SubjectType.counterparty;
                break;
            default:
                break;
        }
    }

    public enum SubjectType {
        customer,
        associatedParty,
        counterparty
    }
}
