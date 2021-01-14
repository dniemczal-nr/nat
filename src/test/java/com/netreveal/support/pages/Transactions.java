package com.netreveal.support.pages;

public class Transactions {

    private String transactionId;
    private String transactionDateFrom;
    private String transactionDateTo = "";
    private String valueFrom = "";
    private String valueTo = "";
    private String originatingCustomer = "";
    private String accountId = "";
    private String originationDateFrom = "";
    private String originationDateTo = "";
    private String beneficiaryCustomer = "";
    private String tellerId = "";
    private String originatingBank = "";
    private String transactionType = "";
    private String originalCurrency = "";
    private String debitCredit = "";
    private String branchId = "";
    private String beneficiaryBank = "";
    private String scope = "";
    private String instrument = "";
    private String transactionChannel = "";

    public String getTransactionId() {
        return transactionId;
    }

    public String getTransactionDateFrom() {
        return transactionDateFrom;
    }

    public String getTransactionDateTo() {
        return transactionDateTo;
    }

    public String getValueFrom() {
        return valueFrom;
    }

    public String getValueTo() {
        return valueTo;
    }

    public String getOriginatingCustomer() {
        return originatingCustomer;
    }

    public String getAccountId() {
        return accountId;
    }

    public String getOriginationDateFrom() {
        return originationDateFrom;
    }

    public String getOriginationDateTo() {
        return originationDateTo;
    }

    public String getBeneficiaryCustomer() {
        return beneficiaryCustomer;
    }

    public String getTellerId() {
        return tellerId;
    }

    public String getOriginatorBank() {
        return originatingBank;
    }

    public String getTransactionType() {
        return transactionType;
    }

    public String getOriginalCurrency() {
        return originalCurrency;
    }

    public String getDebitCredit() {
        return debitCredit;
    }

    public String getBranchId() {
        return branchId;
    }

    public String getBeneficiaryBank() {
        return beneficiaryBank;
    }

    public String getScope() {
        return scope;
    }

    public String getInstrument() {
        return instrument;
    }

    public String getTransactionChannel() {
        return transactionChannel;
    }

    public void setValues(String field, String value) {
        switch (field) {
            case "Transaction Id":
                transactionId = value;
                break;
            case "Transaction Date From":
                transactionDateFrom = value;
                break;
            case "Transaction Date To":
                transactionDateTo = value;
                break;
            case "Value From":
                valueFrom = value;
                break;
            case "Value To":
                valueTo = value;
                break;
            case "Originating Customer":
                originatingCustomer = value;
                break;
            case "Account ID":
                accountId = value;
                break;
            case "Origination Date From":
                originationDateFrom = value;
                break;
            case "Origination Date To":
                originationDateTo = value;
                break;
            case "Beneficiary Customer":
                beneficiaryCustomer = value;
                break;
            case "Teller ID":
                tellerId = value;
                break;
            case "Originating Bank":
                originatingBank = value;
                break;
            case "Transaction Type":
                transactionType = value;
                break;
            case "Original Currency":
                originalCurrency = value;
                break;
            case "Debit Credit":
                debitCredit = value;
                break;
            case "Branch ID":
                branchId = value;
                break;
            case "Beneficiary Bank":
                beneficiaryBank = value;
                break;
            case "Scope":
                scope = value;
                break;
            case "Instrument":
                instrument = value;
                break;
            case "Transaction Channel":
                transactionChannel = value;
                break;
            default:
                break;
        }
    }
}
