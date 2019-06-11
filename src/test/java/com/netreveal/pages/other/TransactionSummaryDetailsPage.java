package com.netreveal.pages.other;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.TransactionSummaryDetails;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class TransactionSummaryDetailsPage extends CommonNetRevealPage<TransactionSummaryDetailsPage> {
    public static TransactionSummaryDetailsPage initTransactionSummaryDetailsPage() {
        return new TransactionSummaryDetailsPage().get();
    }

    @FindBy(xpath = "//span[@class=\"pairRight fieldspan_EIM_Amount \"]")
    private WebElement amountValue;

    @FindBy(xpath = "//span[@class=\"pairRight fieldspan_EIM_CurrencyCodeBase_1  captionAbove \"]")
    private WebElement currencyValue;

    @FindBy(xpath = "//span[@class=\"pairRight fieldspan_EIM_AmountinOperCurr_6 \"]")
    private WebElement amountInOperationCurrencyValue;

    @FindBy(xpath = "//span[@class=\"pairRight fieldspan_EIM_CounterpartFSGID \"]/a")
    private WebElement counterpartFsgIdButton;

    public TransactionSummaryDetails setTransactionValues(TransactionSummaryDetails transactionValues) {
        transactionValues.setAmount(amountValue.getText());
        transactionValues.setCurrency(currencyValue.getText());
        transactionValues.setAmountInOperationCurrency(amountInOperationCurrencyValue.getText());
        return transactionValues;

    }

    public void clickCounterpartFsgId() {
        counterpartFsgIdButton.click();
    }
}
