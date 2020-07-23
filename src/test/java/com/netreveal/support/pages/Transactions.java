package com.netreveal.support.pages;

public class Transactions {

    private String transactionId = "";
    private String accountingDateFrom = "";
    private String accountingDateTo = "";
    private String amountInOperationCurrencyFrom = "";
    private String amountInOperationCurrencyTo = "";
    private String orginator = "";
    private String mainAccountId = "";
    private String valueDateFrom = "";
    private String valueDateTo = "";
    private String beneficiary = "";
    private String counterpartsFsgId = "";
    private String originatorBank = "";
    private String transactionTypeDropdown = "";
    private String debitCreditDropdown = "";
    private String beneficiaryBank = "";
    private String instrumentDropdown = "";
    private String transactionChannelDropdown = "";
    private String organizationUnitDropdown = "";
    private String internalGsfFlagDropdown = "";
    private String desCardRequiredDropdown = "";
    private String securityCountryOfIssuanceDropdown = "";
    private String domesticFlagDropdown = "";

    public String getTransactionId() {
        return transactionId;
    }

    public String getAccountingDateFrom() {
        return accountingDateFrom;
    }

    public String getAccountingDateTo() {
        return accountingDateTo;
    }

    public String getAmountInOperationCurrencyFrom() {
        return amountInOperationCurrencyFrom;
    }

    public String getAmountInOperationCurrencyTo() {
        return amountInOperationCurrencyTo;
    }

    public String getOrginator() {
        return orginator;
    }

    public String getMainAccountId() {
        return mainAccountId;
    }

    public String getValueDateFrom() {
        return valueDateFrom;
    }

    public String getValueDateTo() {
        return valueDateTo;
    }

    public String getBeneficiary() {
        return beneficiary;
    }

    public String getCounterpartsFsgId() {
        return counterpartsFsgId;
    }

    public String getOriginatorBank() {
        return originatorBank;
    }

    public String getTransactionTypeDropdown() {
        return transactionTypeDropdown;
    }

    public String getDebitCreditDropdown() {
        return debitCreditDropdown;
    }

    public String getBeneficiaryBank() {
        return beneficiaryBank;
    }

    public String getInstrumentDropdown() {
        return instrumentDropdown;
    }

    public String getTransactionChannelDropdown() {
        return transactionChannelDropdown;
    }

    public String getOrganizationUnitDropdown() {
        return organizationUnitDropdown;
    }

    public String getInternalGsfFlagDropdown() {
        return internalGsfFlagDropdown;
    }

    public String getDesCardRequiredDropdown() {
        return desCardRequiredDropdown;
    }

    public String getSecurityCountryOfIssuanceDropdown() {
        return securityCountryOfIssuanceDropdown;
    }

    public String getDomesticFlagDropdown() {
        return domesticFlagDropdown;
    }

    public void setValues(String field, String value) {
        switch (field) {
            case "Transaction ID":
                transactionId = value;
                break;
            case "Accounting Date From":
                accountingDateFrom = value;
                break;
            case "Accounting Date To":
                accountingDateTo = value;
                break;
            case "Amount In Operation Currency From":
                amountInOperationCurrencyFrom = value;
                break;
            case "Amount In Operation Currency To":
                amountInOperationCurrencyTo = value;
                break;
            case "Orginator":
                orginator = value;
                break;
            case "Main Account Id":
                mainAccountId = value;
                break;
            case "Value Date From":
                valueDateFrom = value;
                break;
            case "Value Date To":
                valueDateTo = value;
                break;
            case "Beneficiary":
                beneficiary = value;
                break;
            case "Counterparts FSG Id":
                counterpartsFsgId = value;
                break;
            case "Originator Bank":
                originatorBank = value;
                break;
            case "Transaction Type":
                transactionTypeDropdown = value;
                break;
            case "Debit Credit":
                debitCreditDropdown = value;
                break;
            case "Beneficiary Bank":
                beneficiaryBank = value;
                break;
            case "Instrument":
                instrumentDropdown = value;
                break;
            case "Transaction Channel":
                transactionChannelDropdown = value;
                break;
            case "Organization Unit":
                organizationUnitDropdown = value;
                break;
            case "InternalGsfFlag":
                internalGsfFlagDropdown = value;
                break;
            case "DES Card Required":
                desCardRequiredDropdown = value;
                break;
            case "Security Country Of Issuance":
                securityCountryOfIssuanceDropdown = value;
                break;
            case "Domestic Flag":
                domesticFlagDropdown = value;
                break;
            default:
                break;
        }
    }
}
