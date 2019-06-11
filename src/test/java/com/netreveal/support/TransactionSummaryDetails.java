package com.netreveal.support;

public class TransactionSummaryDetails {
    private String amount;
    private String currency;
    private String amountInOperationCurrency;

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
