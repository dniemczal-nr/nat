package com.netreveal.pages.menuItems.BackOffice;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.Transactions;
import cucumber.api.DataTable;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.interactions.Actions;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.Select;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import java.util.Map;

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

    @FindBy(id = "EIM_TransactionSearch_DebitCredit_tokenised_dropdown_EIM_TransactionsSearch")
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

    @FindBy(xpath = "(//td[@class=\" ORIGINATION_DATE\"])[1]")
    private WebElement firstAccountingDate;

    @FindBy(xpath = "//td[@class=\" VALUE_DATE\"]")
    private WebElement valueDate;

    @FindBy(id = "EIM_TransactionsSearch__COUNTER_PARTY_BNK_CNTRY_CD1")
    private WebElement countryOfOriginatorsBank;

    @FindBy(id = "EIM_TransactionsSearch__COUNTER_PARTY_BNK_CNTRY_CD")
    private WebElement countryOfBeneficiaryBank;

    @FindBy(id = "EIM_SearchTxnAttributesPartition")
    private WebElement otherAttributes;

    @FindBy(xpath = "//a[@class=\"fg-button ui-button ui-state-default next\"]")
    private WebElement nextResultsPage;

    @FindBy(id = "EIM_TransactionsSearchResults_interactiveListTable_processing")
    private WebElement processing;

    @FindBy(xpath = "//div[@id=\"EIM_TransactionsSearchResults_interactiveListTable_paginate\"]/span/a[1]")
    private WebElement firstPageSelector;

    @FindBy(xpath = ".//span[text()='+/- colonnes']")
    private WebElement plusMinusLabel;

    @FindBy(xpath = "(//a[@class=\"DTTT_button ui-button colSelectionButton ab-columnSelector\"]/span)[1]")
    private WebElement firstPlusMinusDropdownValue;

    private static final String sFirstPlusMinusDropdownCheckbox =
            "(//table[@id=\"EIM_TransactionsSearchResults_interactiveListTable\"]//a/input)[1]";
    @FindBy(xpath = sFirstPlusMinusDropdownCheckbox)
    private WebElement firstPlusMinusDropdownCheckbox;

    @FindBy(xpath = "//a[@id=\"EIM_SearchTxnAttributesPartition\"]//img[@src=\"/netreveal/imgs/plus.gif\"]")
    private WebElement otherTransactionAttributesLabelCollapsed;

    @FindBy(xpath = "//div[@id=\"EIM_TransactionSearch_DebitCredit_tokenised_dropdown_"
            + "EIM_TransactionsSearch_select_tokenised_chosen\"]//li[contains(text(), \"Crédit\")]")
    private WebElement creditElementFromDebitCreditDropdown;

    @FindBy(xpath = "//div[@id=\"EIM_TransactionSearch_DebitCredit_tokenised_dropdown_"
            + "EIM_TransactionsSearch_select_tokenised_chosen\"]//li[contains(text(), \"Débit\")]")
    private WebElement debitElementFromDebitCreditDropdown;

    public void clickSearch() {
        if (utils.isElementPresent(searchButton)) {
            searchButton.click();
        } else {
            rechercherButton.click();
        }
    }

    /**
     * @param transactions - separate object of Transactions
     * @param mapList - mapping list
     */
    public void fillTransactionFields(Transactions transactions, List<Map<String, String>> mapList) {
        expandOtherTransactionsAttributesLabel();
        for (Map<String, String> aList : mapList) {
            String field = aList.get("field");
            String value = aList.get("value");
            if (value != null) {
                switch (field) {
                    case "ID Transaction":
                        waits.waitForElementVisibility(transactionId);
                        transactionId.clear();
                        transactionId.sendKeys(value);
                        break;
                    case "Débit/Crédit":
                        waits.waitForElementVisibility(debitCreditDropdown);
                        debitCreditDropdown.click();
                        clickOnDivDropdownOption(value);
                        break;
                    default:
                        break;
                }
            }
        }
    }

    private void expandOtherTransactionsAttributesLabel() {
        if (utils.isElementPresent(otherTransactionAttributesLabelCollapsed)) {
            otherTransactionAttributesLabelCollapsed.click();
        }
    }

    public void checkAlertFromListWithRow(String row) {
        String path = "(//td[@class=\" check\"]/input)[" + row + "]";
        waits.waitForElementVisibility(By.xpath(path));
        driver.findElement(By.xpath(path)).click();
    }

    public void clickLinkTransactionToCase() {
        matchTxnLinkToCase.click();
    }

    public boolean isOrgUnitOptionPresent(String option) {
        try {
            new Select(organizationUnitDropdown).selectByVisibleText(option);
            return true;
        } catch (Exception e) {
            return false;
        }
    }

    public String getFirstAccountingDate() {
        return firstAccountingDate.getText();
    }

    public String getValueDate() {
        return valueDate.getText();
    }

    public void openTransactionFromListWithRow(String row) {
        String path = "(//td[contains(concat(' ',normalize-space(@class),' '),'SOURCE_TXN_NUM')]/a)[" + row + "]";
        waits.waitForElementVisibility(By.xpath(path));
        driver.findElement(By.xpath(path)).click();
    }

    private List<String> getCountryList(WebElement field) {
        List list = new Select(field).getOptions();
        List<String> countries = new ArrayList<>();
        for (int i = 0; i <= list.size() - 1; i++) {
            WebElement element = (WebElement) list.get(i);
            countries.add(element.getText());
        }
        return countries;
    }

    private Boolean isCountryInDropdownCorrect(List<String> countries, String value) {
        return countries.contains(value);
    }

    public Boolean checkIfDropdownsHaveCorrectCountryValues(DataTable dataTable) {
        if (!countryOfOriginatorsBank.isDisplayed()) {
            waits.waitForElementToBeClickableAndClick(otherAttributes);
            waits.waitForElementToBeClickable(countryOfOriginatorsBank);
        }
        List<String> originatorsBankList = getCountryList(countryOfOriginatorsBank);
        List<String> beneficiaryBankList = getCountryList(countryOfBeneficiaryBank);
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        for (Map<String, String> aList : list) {
            String field = aList.get("field");
            String value = aList.get("value");
            if ((field.equals("Pays de la banque du donneur d'ordre:") && originatorsBankList != null)) {
                return isCountryInDropdownCorrect(originatorsBankList, value);
            } else if ((field.equals("Pays de la banque du bénéficiaire:") && beneficiaryBankList != null)) {
                return isCountryInDropdownCorrect(beneficiaryBankList, value);
            }
        }
        return true;
    }

    /**
     * @param allowedList - number of Allowed List
     * @param columnName - name of the Column
     * @param numberOfPages - number of pages
     * @return TrueFalse value of allowed countries
     */
    public boolean areOnlyAllowedCountriesInTheColumn(String numberOfPages, String columnName, String allowedList) {
        waits.waitForElementVisibility(processing);
        waits.waitForElementInvisibility(processing);
        List<String> allowed = new ArrayList<>(Arrays.asList(allowedList.split(",")));
        int currentPage = 1;
        String path = "";
        while (currentPage < Integer.parseInt(numberOfPages)) {
            switch (columnName) {
                case ("Pays de la banque du donneur d'ordre"):
                    path = "(//td[@class=\" COUNTER_PARTY_BNK_CNTRY_CD1\"])[";
                    break;
                case ("Pays de la banque du bénéficiaire"):
                    path = "(//td[@class=\" COUNTER_PARTY_BNK_CNTRY_CD\"])[";
                    break;
                default:
                    System.out.println("Wrong column name.");
            }
            waits.waitForElementVisibility(driver.findElement(By.xpath(path + "1]")));
            for (int rowNum = 1; rowNum <= 20; rowNum++) {
                if (!allowed.contains(driver.findElement(By.xpath(path + rowNum + "]")).getText())) {
                    return false;
                }
            }
            nextResultsPage.click();
            waits.waitForElementVisibility(processing);
            waits.waitForElementInvisibility(processing);
            currentPage++;
        }
        return true;
    }

    public void clickFirstPageSelector() {
        firstPageSelector.click();
    }

    public boolean isOptionOnPlusMinusDropdownPresent(String fieldToDisplay) {
        return utils.isElementPresent(By.xpath("//a/span[text()=\"" + fieldToDisplay + "\"]"));
    }

    public int getPlusMinusDropdownOptionsCount() {
        return driver.findElements(
                By.xpath("//a[@class=\"DTTT_button ui-button colSelectionButton ab-columnSelector\"]/span")).size();
    }

    public void clickButtonWithPlusMinusLabel() {
        waits.waitForElementVisibility(plusMinusLabel);
        plusMinusLabel.click();
        waits.waitForElementToBeClickable(firstPlusMinusDropdownValue);
    }

    public void openAccountFromListWithRow(String row) {
        String path =
                "(//td[contains(concat(' ',normalize-space(@class),' '),'ACCOUNT_SOURCE_REF_ID')]/a)[" + row + "]";
        waits.waitForElementVisibility(By.xpath(path));
        driver.findElement(By.xpath(path)).click();
    }

    private void clickOnDivDropdownOption(String option) {
        switch (option) {
            case "Crédit":
                creditElementFromDebitCreditDropdown.click();
                break;
            case "Débit":
                debitElementFromDebitCreditDropdown.click();
                break;
            default:
                break;
        }
    }

    public boolean isFieldVisible(String field) {
        if (field.contains("'")) {
            field = field.replace("'","',\"'\",'");
            return driver.findElement(By.xpath("//div[@id=\"EIM_ViewTransactionSummary_Loan\"]"
                    + "//label[contains(text(),concat(\'" + field + "\'))]")).isDisplayed();
        } else {
            return driver.findElement(By.xpath("//div[@id=\"EIM_ViewTransactionSummary_Loan\"]"
                    + "//label[contains(text(),\'" + field + "\')]")).isDisplayed();
        }
    }

    public void closePlusMinusSection() {
        waits.waitForElementToBeClickable(firstPlusMinusDropdownCheckbox);
        new Actions(driver).moveToElement(driver.findElement(By.xpath(sFirstPlusMinusDropdownCheckbox)))
                .moveByOffset(-300, 0)
                .pause(1000)
                .click()
                .pause(2000)
                .build()
                .perform();
    }
}
