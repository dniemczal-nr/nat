package com.netreveal.pages.other;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class TransactionDetailsPage extends CommonNetRevealPage<TransactionDetailsPage> {
    public static TransactionDetailsPage initTransactionDetailsPage() {
        return new TransactionDetailsPage().get();
    }

    @FindBy(xpath = "//span[contains(@class, 'pairRight') and contains(@class ,'fieldspan_EIM_TxnOriginationDate')]")
    private WebElement accountingDate;

    @FindBy(xpath = "//span[contains(@class, 'pairRight') and contains(@class ,'fieldspan_EIM_ValueDate')]")
    private WebElement valueDate;

    public String getAccountingDate() {
        return accountingDate.getText();
    }

    public String getValueDate() {
        return valueDate.getText();
    }
}
