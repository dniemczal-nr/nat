package com.netreveal.pages.other;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class PersonalCustomerSummaryPage extends CommonNetRevealPage<PersonalCustomerSummaryPage> {
    public static PersonalCustomerSummaryPage initPersonalCustomerSummaryPage() {
        return new PersonalCustomerSummaryPage().get();
    }

    @FindBy(id = "EIM_CustTransHeadtab")
    private WebElement customerTransactionsTab;

    @FindBy(id = "EIM_CustomerTransListPersonaltab")
    private WebElement customerTransactionListPersonalTab;

    @FindBy(id = "EIM_CustTransSearchPersonal__EIM_Transaction_ID")
    private WebElement customerTransactionSearchPersonalTransactionId;

    @FindBy(id = "Rechercher_spanicon")
    private WebElement searchButton;

    @FindBy(xpath = "//tr[@id=\"EIM_CustomerTransListPersonalrow0\"]/"
            + "td[@class=\"cell_EIM_CustomerTransListPersonal_tranAmount\"]")
    private WebElement amountValueFromTable;

    @FindBy(xpath = "//tr[@id=\"EIM_CustomerTransListPersonalrow0\"]/"
            + "td[@class=\"cell_EIM_CurrencyCodeBase_1\"]")
    private WebElement currencyValueFromTable;

    @FindBy(xpath = "//tr[@id=\"EIM_CustomerTransListPersonalrow0\"]/"
            + "td[@class=\"cell_EIM_AmountInOperationCurrency\"]")
    private WebElement amountInOperationCurrencyValueFromTable;

    @FindBy(id = "EIM_CustTransSearchPersonal__EIM_CustomerTransSearchPersonal_searchFrom__FROM")
    private WebElement customerTransactionsSearchPersonalSearchFrom;

    public void searchTransaction(String transactionId) {
        waits.waitForElementVisibility(customerTransactionsTab);
        customerTransactionsTab.click();
        waits.waitForElementVisibility(customerTransactionListPersonalTab);
        customerTransactionListPersonalTab.click();
        waits.waitForElementVisibility(customerTransactionSearchPersonalTransactionId);
        customerTransactionSearchPersonalTransactionId.sendKeys(transactionId);
        customerTransactionsSearchPersonalSearchFrom.clear();
        searchButton.click();
    }

    public void openTransactionFromListWithRow(String row) {
        String path = "(//td[@class=\"cell_EIM_CustomerTransListPersonal_sourceTxnNum\"]/a)[" + row + "]";
        waits.waitForElementVisibility(By.xpath(path));
        WebElement firstAlert = driver.findElement(By.xpath(path));
        firstAlert.click();
    }

    public String getAmountValue() {
        waits.waitForElementVisibility(amountValueFromTable);
        return amountValueFromTable.getText().replace("€", "EUR");
    }

    public String getCurrencyValue() {
        waits.waitForElementVisibility(currencyValueFromTable);
        return currencyValueFromTable.getText();
    }

    public String getAmountInOperationCurrencyValue() {
        waits.waitForElementVisibility(amountInOperationCurrencyValueFromTable);
        return amountInOperationCurrencyValueFromTable.getText().replaceAll("\\s", "");
    }
}
