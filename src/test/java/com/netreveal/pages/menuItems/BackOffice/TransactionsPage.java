package com.netreveal.pages.menuItems.BackOffice;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.Transactions;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.Select;

public class TransactionsPage extends CommonNetRevealPage<TransactionsPage> {
    public static TransactionsPage initTransactionsPage() {
        return new TransactionsPage().get();
    }

    @FindBy(id = "EIM_TransactionsSearch__EIM_TxnID_search")
    private WebElement transactionId;

    @FindBy(id = "EIM_TransactionsSearch__EIM_SearchOriginationDate__FROM")
    private WebElement accountingDateFrom;

    @FindBy(id = "EIM_TransactionsSearch__EIM_SearchOriginationDate__TO")
    private WebElement accountingDateTo;

    @FindBy(id = "EIM_TransactionsSearch__EIM_AmountinOperCurr4__FROM")
    private WebElement amountInOperationCurrencyFrom;

    @FindBy(id = "EIM_TransactionsSearch__EIM_AmountinOperCurr4__TO")
    private WebElement amountInOperationCurrencyTo;

    @FindBy(id = "EIM_TransactionsSearch__EIM_OriginatorName")
    private WebElement orginator;

    @FindBy(id = "EIM_TransactionsSearch__EIM_SearchIncludeAC1")
    private WebElement mainAccountId;

    @FindBy(id = "EIM_TransactionsSearch__EIM_ValueDate2__FROM")
    private WebElement valueDateFrom;

    @FindBy(id = "EIM_TransactionsSearch__EIM_ValueDate2__TO")
    private WebElement valueDateTo;

    @FindBy(id = "EIM_TransactionsSearch__EIM_SearchBeneficiaryCustomer")
    private WebElement beneficiary;

    @FindBy(id = "EIM_TransactionsSearch__EIM_CounterpartFSGID")
    private WebElement counterpartsFsgId;

    @FindBy(id = "EIM_TransactionsSearch__EIM_SearchOriginatingBank")
    private WebElement originatorBank;

    @FindBy(id = "EIM_TransactionsSearch__TXN_TYPE")
    private WebElement transactionTypeDropdown;

    @FindBy(id = "EIM_TransactionsSearch__CREDIT_DEBIT_CODE")
    private WebElement debitCreditDropdown;

    @FindBy(id = "EIM_TransactionsSearch__EIM_SearchBeneficiaryBank")
    private WebElement beneficiaryBank;

    @FindBy(id = "EIM_TransactionsSearch__INSTRUMENT")
    private WebElement instrumentDropdown;

    @FindBy(id = "EIM_TransactionsSearch__TXN_CHANNEL_CODE")
    private WebElement transactionChannelDropdown;

    @FindBy(id = "EIM_TransactionsSearch__ORG_UNIT_CODE")
    private WebElement organizationUnitDropdown;

    @FindBy(id = "EIM_TransactionsSearch__I_GSFFLAG")
    private WebElement inteernalGsfFlagDropdown;

    @FindBy(id = "EIM_TransactionsSearch__DES_FLAG")
    private WebElement desCardRequiredDropdown;

    @FindBy(id = "EIM_TransactionsSearch__SECURITY_EMISSION_COUNTRY_CODE")
    private WebElement securityCountryOfIssuanceDropdown;

    @FindBy(id = "EIM_TransactionsSearch__DOMESTIC_FLAG")
    private WebElement domesticFlagDropdown;

    @FindBy(id = "Rechercher_spanicon")
    private WebElement rechercherButton;

    @FindBy(id = "Search")
    private WebElement searchButton;

    @FindBy(id = "EIM_TransactionsSearchResultsEIM_MatchTxnLinkToCase3_spanicon")
    private WebElement matchTxnLinkToCase;

    @FindBy(xpath = "//td[@class=\" ORIGINATION_DATE\"]")
    private WebElement accountingDate;

    @FindBy(xpath = "//td[@class=\" VALUE_DATE\"]")
    private WebElement valueDate;

    public void clickSearch() {
        if (utils.isElementPresent(By.id("Search"))) {
            searchButton.click();
        } else {
            rechercherButton.click();
        }
    }

    public void fillTransactionsFields(Transactions transactions) {
        waits.waitForElementVisibility(accountingDateFrom);
        accountingDateFrom.sendKeys(transactions.getAccountingDateFrom());
        waits.waitForElementVisibility(transactionId);
        transactionId.sendKeys(transactions.getTransactionId());
    }

    public void checkAlertFromListWithRow(String row) {
        String path = "(//td[@class=\" check\"]/input)[" + row + "]";
        waits.waitForElementVisibility(By.xpath(path));
        WebElement alert = driver.findElement(By.xpath(path));
        alert.click();
    }

    public void clickLinkTransactionToCase() {
        matchTxnLinkToCase.click();
    }

    public boolean isOrgUnitOptionPresent(String option) {
        Select orgUnitDropDown = new Select(organizationUnitDropdown);
        try {
            orgUnitDropDown.selectByVisibleText(option);
            return true;
        } catch (Exception e) {
            return false;
        }
    }

    public String getAccountingDate() {
        return accountingDate.getText();
    }

    public String getValueDate() {
        return valueDate.getText();
    }

    public void openTransactionFromListWithRow(String row) {
        String path = "(//td[@class=\" SOURCE_TXN_NUM\"]/a)[" + row + "]";
        waits.waitForElementVisibility(By.xpath(path));
        WebElement firstAlert = driver.findElement(By.xpath(path));
        firstAlert.click();
    }
}
