package com.netreveal.pages.menuItems.groupWork;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.Queries;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.sql.SQLException;
import java.util.List;
import java.util.stream.Collectors;

public class TransactionWorklistPage extends CommonNetRevealPage<TransactionWorklistPage> {

    public static TransactionWorklistPage initTransactionWorklistPage() {
        return new TransactionWorklistPage().get();
    }

    @FindBy(xpath = "//a[@class=\"minMaxButton\"]")
    private WebElement maximiseAndMinimiseButton;

    @FindBy(xpath = "//div[contains(@id, \"outerSectionWLM_AlertDetailsMessageDetails_EimInt\")]")
    private WebElement messageDetailsSection;

    @FindBy(xpath = "//div[contains(@id, \"outerSectionWLM_AlertDetailsAllMatches_EimInt\")]")
    private WebElement getAllMatchesSection;

    @FindBy(id = "acq_send_realtime_message_section__acq_message_text")
    private WebElement messageTextField;

    @FindBy(xpath = "//input[contains(@id, \"WLM_TransactionWorklist_Parameters__WLM_Work_TransRef_EimInt\")]")
    private WebElement transactionReferenceField;

    @FindBy(id = "Search_spanicon")
    private WebElement searchButton;

    @FindBy(xpath = "//table[contains(@id, \"WLM_AlertDetailsAllMatches_EimInt\")][contains"
            + "(@id, \"interactiveListTable\")]//span[@class=\"platformHighlighted\"]")
    private WebElement highlightedText;

    @FindBy(xpath = "//table[contains(@id, \"WLM_AlertDetailsAllMatches_EimInt\")][contains"
            + "(@id, \"interactiveListTable\")]//td[contains(@class, \"CHECK_NAME\")]")
    private WebElement alertDetailsCheckName;

    @FindBy(id = "WLM_TransactionWorklist_SelectedTransactions_interactiveListTable")
    private WebElement alertsSearchResultsTable;

    @FindBy(id = "WLM_TransactionWorklist_SelectedTransactions_interactiveListTable_processing")
    private WebElement alertSearchResultsTableProcessing;

    @FindBy(id = "WLM_TransactionWorklist_SelectedTransactions_interactiveListTable_next")
    private WebElement nextPage;

    @FindBy(xpath = "//table[contains(@id, \"WLM_AlertDetailsAllMatches_EimInt\")][contains"
            + "(@id, \"interactiveListTable\")]")
    private WebElement allMatchesSection;

    @FindBy(id = "Send_spanicon")
    private WebElement sendButton;

    @FindBy(xpath = "//span[contains(@id, \"41928_spanicon\")]")
    private WebElement transactionWorklistPreferencesButton;

    @FindBy(xpath = "//div[@id=\"WLM_Work_OrgUnit_EimInt_v46_tokenised_dropdown_WLM_TransactionWorklist_Parameters\"]")
    private WebElement orgUnitDropdown;

    @FindBy(xpath = "//input[contains(@id, \"WLM_TransactionWorklist_Parameters__WLM_Work_AlertDateBetween_EimInt"
            + "_v46__FROM\")]")
    private WebElement alertDateFromField;

    @FindBy(xpath = "//a[contains(@class, \"fg-button ui-button ui-state-default next ui-state-disabled\")]")
    private WebElement nextPageDisabled;

    @FindBy(xpath = "//input[contains(@class, \"ui-widget\") and contains(@title, \"Organization Unit\")]")
    private WebElement orgUnitTextField;

    @FindBy(xpath = "//a[contains(@id, \"interactiveListTable\")]/span[text()=\"+/- Columns\"]")
    private WebElement showHideColumnsButton;

    @FindBy(xpath = "//a[contains(@id, \"interactiveListTable\")]/span[text()=\"Organization Unit\"]")
    private WebElement orgUnitButtonOnShowHideColumnsList;

    private void maximiseTransactionWorklistParametersSection() {
        waits.waitForElementToBeClickableAndClick(maximiseAndMinimiseButton);
    }

    public void filterAlertsByTransactionReference(String transactionReference) {
        maximiseTransactionWorklistParametersSection();
        waits.waitForElementVisibility(transactionReferenceField);
        transactionReferenceField.sendKeys(transactionReference);
        searchButton.click();
    }

    public void clickSearchedRealTimeAlertHyperlink(String transactionReference) throws SQLException {
        Queries queries = new Queries();
        waits.waitForElementInvisibility(alertSearchResultsTableProcessing);
        final String alertIdFromDb = queries.getSwiftRealTimeAlertIdFromDb(transactionReference);
        WebElement alertHyperlink = driver.findElement(By.linkText(alertIdFromDb));
        alertHyperlink.click();
    }

    public void clickSearchedBatchAlertHyperlink(String transactionReference) throws SQLException {
        Queries queries = new Queries();
        waits.waitForElementInvisibility(alertSearchResultsTableProcessing);
        final String alertIdFromDb = queries.getSwiftBatchAlertIdFromDb(transactionReference);
        WebElement alertHyperlink = driver.findElement(By.linkText(alertIdFromDb));
        alertHyperlink.click();
    }

    public List<String> getListOfDisplayedAlerts() {
        waits.waitForElementVisibility(alertsSearchResultsTable);
        waits.waitForElementInvisibility(alertSearchResultsTableProcessing);
        return alertsSearchResultsTable.findElements(By.xpath("//table[@id=\"WLM_TransactionWorklist_"
                + "SelectedTransactions_interactiveListTable\"]//td[@class=\" REFERENCE\"]")).stream()
                .map(element -> element.getText()).collect(Collectors.toList());
    }

    public List<String> getListOfCheckNameFieldValues() {
        utils.maximiseSection(getAllMatchesSection);
        waits.waitForElementVisibility(highlightedText);
        return allMatchesSection.findElements(By
                .xpath("//table[contains(@id, \"WLM_AlertDetailsAllMatches_EimInt\")][contains(@id, "
                        + "\"interactiveListTable\")]//td[contains(@class, \"CHECK_NAME\")]")).stream()
                .map(element -> element.getText()).collect(Collectors.toList());
    }

    public List<String> getListOfMatchDataFieldValues() {
        waits.waitForElementVisibility(highlightedText);
        return allMatchesSection.findElements(By
                .xpath("//table[contains(@id, \"WLM_AlertDetailsAllMatches_EimInt\")][contains(@id, "
                        + "\"interactiveListTable\")]//span[@class='platformHighlighted']")).stream()
                .map(element -> element.getText()).collect(Collectors.toList());
    }

    public  void goToTransactionWorklistPreferencesScreen() {
        waits.waitForElementToBeClickableAndClick(transactionWorklistPreferencesButton);
    }

    public List<String> getListOfElementsFromOrgUnitDropdown() {
        maximiseTransactionWorklistParametersSection();
        waits.waitForElementToBeClickableAndClick(orgUnitDropdown);
        return driver.findElements(By.xpath("//div[contains(@id, \"WLM_Work_OrgUnit_EimInt_v46_tokenised_dropdown"
                + "_WLM_TransactionWorklist_Parameters\")]/div/div/ul/li")).stream().map(element -> element.getText())
                .collect(Collectors.toList());
    }

    public void searchTransactionsByAlertDateFrom(String date) {
        maximiseTransactionWorklistParametersSection();
        waits.waitForElementToBeClickable(alertDateFromField);
        utils.fillTextField(alertDateFromField, date);
        searchButton.click();
        utils.waitForTableProcessingToFinish();
    }

    public void showOrgUnitColumn() {
        if (!utils.isElementPresent(orgUnitTextField)) {
            waits.waitForElementToBeClickableAndClick(showHideColumnsButton);
            waits.waitForElementToBeClickableAndClick(orgUnitButtonOnShowHideColumnsList);
            utils.waitForTableProcessingToFinish();
        }
    }

    public void filterTransactionsByOrgUnit(String orgUnit) {
        utils.filterSearchResults(orgUnitTextField, orgUnit);
    }

    /**
     * Checks if all transactions in the search results table contain an org unit that matches given value
     */
    public boolean doAllTransactionsContainGivenOrgUnit(String orgUnit) {
        waits.waitForElementVisibility(alertsSearchResultsTable);
        boolean orgUnitsMatch = false;
        outerLoop:
        while (utils.isElementPresent(alertsSearchResultsTable.findElement(By.xpath("//tr[1]/td[contains(@class,"
                + " \"NO_OF_ALERTS\")]/a")))) {
            List<String> orgUnitslist = alertsSearchResultsTable.findElements(By.xpath("//td[contains(@class,"
                    + " \"ORG_UNIT_ID\")]")).stream().map(element -> element.getText()).collect(Collectors.toList());
            for (String element : orgUnitslist) {
                if (!element.contains(orgUnit)) {
                    break outerLoop;
                }
            }
            if (!utils.isElementPresent(nextPageDisabled)) {
                nextPage.click();
                utils.waitForTableProcessingToFinish();
            } else {
                orgUnitsMatch = true;
                break;
            }
        }
        return orgUnitsMatch;
    }
}