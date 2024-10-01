package com.netreveal.support.pages;

public class TransactionSummaryDetails {
    private String amount;
    private String currency;
    private String amountInOperationCurrency;

    public TransactionSummaryDetails(String amount, String currency, String amountInOperationCurrency) {
        this.amount = amount;
        this.currency = currency;
        this.amountInOperationCurrency = amountInOperationCurrency;
    }

    public String getAmount() {
        return amount;
    }

    public void setAmount(String amount) {
        this.amount = amount;
    }

    public String getCurrency() {
        return currency;
    }

    public void setCurrency(String currency) {
        this.currency = currency;
    }

    public String getAmountInOperationCurrency() {
        return amountInOperationCurrency;
    }

    public void setAmountInOperationCurrency(String amountInOperationCurrency) {
        this.amountInOperationCurrency = amountInOperationCurrency;
    }
}
