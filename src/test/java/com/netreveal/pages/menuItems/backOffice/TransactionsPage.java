package com.netreveal.pages.menuItems.backOffice;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.pages.Transactions;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class TransactionsPage extends CommonNetRevealPage<TransactionsPage> {

    @FindBy(xpath = "//input[contains(@id,'TxnID')]")
    private WebElement transactionIdTextField;

    @FindBy(xpath = "//input[contains(@id,'AC1')]")
    private WebElement accountIdTextField;

    @FindBy(xpath = "//span[contains(@id,'Search_spanicon')]")
    private WebElement searchButton;

    @FindBy(xpath = "(//td[contains(@class,'TXN_NUM')]/a)[1]")
    private WebElement firstTransactionIdValue;

    @FindBy(xpath = "(//td[contains(@class,'ACCOUNT')]/a)[1]")
    private WebElement firstAccountIdValue;

    public static TransactionsPage initTransactionsPage() {
        return new TransactionsPage().get();
    }

    public void fillInSearchFields(Transactions transactions) {
        waits.waitForElementVisibility(transactionIdTextField);
        transactionIdTextField.sendKeys(transactions.getTransactionId());
        accountIdTextField.sendKeys(transactions.getAccountId());
    }

    public void clickOnSearch() {
        searchButton.click();
    }

    public void clickOnFirstValueInTransactionsTable(String value) {
        utils.waitForTableProcessingToFinish();
        switch (value) {
            case "Transaction ID":
                waits.waitForElementToBeClickableAndClick(firstTransactionIdValue);
                break;
            case "Account ID":
                waits.waitForElementToBeClickableAndClick(firstAccountIdValue);
                break;
            default:
                break;
        }
    }
}