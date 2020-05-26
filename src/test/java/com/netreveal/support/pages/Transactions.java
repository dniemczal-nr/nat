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
        switch (field.toLowerCase()) {
            case "id transaction":
            case "transaction id":
                transactionId = value;
                break;
            case "accounting date from":
                accountingDateFrom = value;
                break;
            case "accounting date to":
                accountingDateTo = value;
                break;
            case "amount in operation currency from":
                amountInOperationCurrencyFrom = value;
                break;
            case "amount in operation currency to":
                amountInOperationCurrencyTo = value;
                break;
            case "orginator":
                orginator = value;
                break;
            case "main account id":
                mainAccountId = value;
                break;
            case "value date from":
                valueDateFrom = value;
                break;
            case "value date to":
                valueDateTo = value;
                break;
            case "beneficiary":
                beneficiary = value;
                break;
            case "counterparts fsg id":
                counterpartsFsgId = value;
                break;
            case "originator bank":
                originatorBank = value;
                break;
            case "transaction type":
                transactionTypeDropdown = value;
                break;
            case "debit credit":
                debitCreditDropdown = value;
                break;
            case "beneficiary bank":
                beneficiaryBank = value;
                break;
            case "instrument":
                instrumentDropdown = value;
                break;
            case "transaction channel":
                transactionChannelDropdown = value;
                break;
            case "organization unit":
                organizationUnitDropdown = value;
                break;
            case "internalgsfflag":
                internalGsfFlagDropdown = value;
                break;
            case "des card required":
                desCardRequiredDropdown = value;
                break;
            case "security country of issuance":
                securityCountryOfIssuanceDropdown = value;
                break;
            case "domestic flag":
                domesticFlagDropdown = value;
                break;
            default:
                break;
        }
    }
}
