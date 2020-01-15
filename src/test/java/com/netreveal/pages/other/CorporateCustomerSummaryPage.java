package com.netreveal.pages.other;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.Select;

import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import java.util.Arrays;
import java.util.List;

import static com.netreveal.support.ScenarioDataContainer.Property.*;

public class CorporateCustomerSummaryPage extends CommonNetRevealPage<CorporateCustomerSummaryPage> {
    public static CorporateCustomerSummaryPage initCorporateCustomerSummaryPage() {
        return new CorporateCustomerSummaryPage().get();
    }

    @FindBy(id = "EIM_CustBioSummaryCorporateEIM_SctnBioSummary_1_viewFullCorpDetails0_spanicon")
    private WebElement viewFullDetails;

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

    @FindBy(id = "EIM_CustExemptCustomer__SHARED_LIST_ID")
    private WebElement customerExemptList;

    @FindBy(id = "EIM_CustExemptCustomer__COUNTRY_S18")
    private WebElement customerCountry;

    @FindBy(id = "EIM_CustExemptCustomer__EIM_CustExemptCustomerExpiryDate")
    private WebElement newExpiryDate;

    @FindBy(id = "EIM_CustBioSummaryCorporatetab")
    private WebElement customerBioSummaryCorporateTab;

    @FindBy(id = "EIM_AssocInfo_TreeViewtab")
    private WebElement assocInfoTab;

    @FindBy(id = "EIM_CustAccountSummaryPersonaltab")
    private WebElement customerAccountSummaryPersonalTab;

    @FindBy(xpath = "//span[@class=\"pairRight fieldspan_EIM_FullCustomerRecord_IncDate \"]")
    private WebElement fullCustomerRecordIncDate;

    @FindBy(xpath = "//span[@class=\"pairRight fieldspan_CASAV4_BioSummary_dateOfBirth \"]")
    private WebElement dateOfBirth;

    @FindBy(id = "EIM_CustAccountListPersonaltab")
    private WebElement customerAccountListPersonalTab;

    @FindBy(id = "EIM_BO_Relationships_EimInt_v48tab")
    private WebElement relationshipsEimIntTab;

    @FindBy(xpath = "//a[@id=\"CDD_CustRiskHeadtab\"]")
    private WebElement customerRiskTab;

    @FindBy(xpath = "//a[contains(text(), 'Matching Policies')]")
    private WebElement matchingPoliciesTab;

    public void searchTransaction(String transactionId) {
        waits.waitForElementToBeClickableAndClick(customerTransactionsTab);
        waits.waitForElementToBeClickableAndClick(customerTransactionListPersonalTab);
        waits.waitForElementVisibility(customerTransactionSearchPersonalTransactionId);
        customerTransactionsSearchPersonalSearchFrom.clear();
        customerTransactionSearchPersonalTransactionId.sendKeys(transactionId);
        waits.waitForElementToBeClickableAndClick(searchButton);
    }

    public void openTransactionFromListWithRow(String row) {
        String path = "(//td[@class=\"cell_EIM_CustomerTransListPersonal_sourceTxnNum\"]/a)[" + row + "]";
        waits.waitForElementVisibility(By.xpath(path));
        driver.findElement(By.xpath(path)).click();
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

    public void selectTab(String tab) {
        WebElement element = driver.findElement(
                By.xpath("//ul[@class=\"tabs multipleTabs\"]//a[contains(text(),\"" + tab + "\")]"));
        waits.waitForElementToBeClickableAndClick(element);
    }

    public boolean isOrgUnitOptionPresentAndSelect(String option) {
        try {
            new Select(customerExemptList).selectByVisibleText(option);
            return true;
        } catch (Exception e) {
            return false;
        }
    }

    public boolean isCountryFieldVisible() {
        if (!utils.isElementPresent(customerCountry)) {
            return false;
        }
        return true;
    }

    public boolean isTabPresent(String tab) {
        switch (tab) {
            case "Matching Policies":
                return utils.isElementPresent(matchingPoliciesTab);
            case "Synthèse du client":
                return utils.isElementPresent(customerBioSummaryCorporateTab);
            case "Informations associées":
                return utils.isElementPresent(assocInfoTab);
            case "Synthèse des Comptes":
                return utils.isElementPresent(customerAccountSummaryPersonalTab);
            case "Liste des Comptes":
                return utils.isElementPresent(customerAccountListPersonalTab);
            case "Bénéficiaires effectifs":
                return utils.isElementPresent(relationshipsEimIntTab);
            default:
                return false;
        }
    }

    public void openFullDetailsView() {
        viewFullDetails.click();
    }

    public boolean isFieldVisible(String field) {
        return driver.findElement(By.xpath("//form[@name=\"EIM_FullCustomerRecordCorporateForm\"]"
                + "//label[contains(text(),\"" + field + "\")]")).isDisplayed();
    }

    public boolean isScoreFieldPresent(String fieldName) {
        return utils.isElementPresent(By.xpath("//tr[td[text()=\"" + fieldName + "\"]]"));
    }

    public void saveScoreInDataContainer(String columnValue) {
        waits.waitForElementToBeClickableAndClick(customerRiskTab);
        String path = "//tr[td[text()=\"" + columnValue + "\"]]"
                + "/td[@class=\"cell_CDD_ContributionScore_1\"]";
        waits.waitForElementVisibility(By.xpath(path));
        String rsfTabScore = driver.findElement(By.xpath(path)).getText();
        scenarioDataContainer.putValue(score, rsfTabScore);
    }

    public void saveScoreAndCountryListInDataContainer(String columnValue) throws Exception {
        saveScoreInDataContainer(columnValue);
        String path = "//tr[td[text()=\"" + columnValue + "\"]]"
                + "/td[@class=\"cell_CDD_ContributionInfo_1\"]";
        String[] split = driver.findElement(By.xpath(path)).getText().split(" : ");
        String informationFieldContent = split[split.length - 1];
        List<String> list = Arrays.asList(informationFieldContent.split(" "));
        scenarioDataContainer.putValue(countryList, list);
    }

    public boolean isCustomerAgeCorrect(String columnValue) throws Exception {
        String path = "//tr[td[text()=\"" + columnValue + "\"]]"
                + "/td[@class=\"cell_CDD_ContributionInfo_1\"]";
        String[] split = driver.findElement(By.xpath(path)).getText().split(" : ");
        String customerAgeValue = split[split.length - 1];
        return customerAgeValue.equals(scenarioDataContainer.getValue(customerAge));
    }

    public boolean isDateOfCreationFieldPresent() {
        return fullCustomerRecordIncDate.isDisplayed();
    }

    public boolean isDateOfBirthPresent() {
        return dateOfBirth.isDisplayed();
    }

    public void saveCustomerAge() {
        String customerBirthDateText = fullCustomerRecordIncDate.getText();

        DateTimeFormatter formatter = DateTimeFormatter.ofPattern("dd/MM/yyyy");
        LocalDate customerBirthDate = LocalDate.parse(customerBirthDateText, formatter);
        LocalDate today = LocalDate.now();
        int age = utils.calculateAge(customerBirthDate, today);

        scenarioDataContainer.putValue(customerAge, String.valueOf(age));
    }
}
