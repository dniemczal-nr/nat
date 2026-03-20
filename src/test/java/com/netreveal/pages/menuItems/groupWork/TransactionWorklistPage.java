package com.netreveal.pages.menuItems.groupWork;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.Queries;
import com.netreveal.support.pages.TransactionWorklist;
import org.openqa.selenium.By;
import org.openqa.selenium.NoSuchElementException;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.FindBys;

import java.sql.SQLException;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;

public class TransactionWorklistPage extends CommonNetRevealPage<TransactionWorklistPage> {

    @FindBy(xpath = "//input[contains(@id, \"AlertDateBetween_EimInt_v46__FROM\")]")
    private WebElement alertDateFromField;

    @FindBy(xpath = "//table[contains(@id, \"WLM_AlertDetailsAllMatches_EimInt\")][contains"
            + "(@id, \"interactiveListTable\")]//td[contains(@class, \"CHECK_NAME\")]")
    private WebElement alertDetailsCheckName;

    @FindBy(xpath = "//table[contains(@id, \"WLM_AlertDetailsAllMatches_EimInt\")][contains"
            + "(@id, \"interactiveListTable\")]")
    private WebElement allMatchesSection;

    @FindBy(xpath = "//tr[1]/td[contains(@class,'NO_OF_ALERTS')]/a")
    private WebElement firstAlertsNumberInTransactionsTable;

    @FindBy(xpath = "//div[contains(@id, \"outerSectionWLM_AlertDetailsAllMatches_EimInt\")]")
    private WebElement getAllMatchesSection;

    @FindBy(xpath = "//table[contains(@id, \"WLM_AlertDetailsAllMatches_EimInt\")][contains"
            + "(@id, \"interactiveListTable\")]//span[@class=\"platformHighlighted\"]")
    private WebElement highlightedText;

    @FindBy(xpath = "//a[@class=\"minMaxButton\"]")
    private WebElement maximiseAndMinimiseButton;

    @FindBy(xpath = "//div[contains(@id, \"outerSectionWLM_AlertDetailsMessageDetails_EimInt\")]")
    private WebElement messageDetailsSection;

    @FindBy(id = "acq_send_realtime_message_section__acq_message_text")
    private WebElement messageTextField;

    @FindBy(xpath = "//input[contains(@id, 'Reference') and not(contains(@id, 'filter'))]")
    private WebElement transactionReferenceField;

    @FindBy(id = "Search_spanicon")
    private WebElement searchButton;

    @FindBy(xpath = "//table[contains(@id, 'TransactionWorklist')]")
    private WebElement transactionsTable;

    @FindBy(id = "WLM_TransactionWorklist_SelectedTransactions_interactiveListTable_processing")
    private WebElement transactionsTableProcessing;

    @FindBy(id = "WLM_TransactionWorklist_SelectedTransactions_interactiveListTable_next")
    private WebElement nextPage;

    @FindBy(id = "Send_spanicon")
    private WebElement sendButton;

    @FindBy(xpath = "//span[text()='Transaction Worklist Preferences']")
    private WebElement transactionWorklistPreferencesButton;

    @FindBy(xpath = "//a[contains(@class, \"next ui-state-disabled\")]")
    private WebElement nextPageDisabled;

    @FindBy(xpath = "//a[contains(@id, \"interactiveListTable\")]/span[text()=\"OrganizOrganization Unit\"]")
    private WebElement orgUnitButtonOnShowHideColumnsList;

    @FindBy(xpath = "//div[contains(@id, \"OrgUnit\") and contains(@class, \"controllerElement\")]")
    private WebElement orgUnitDropdown;

    @FindBys(@FindBy(xpath = "//div[contains(@id,'OrgUnit')]/div/div/ul/li"))
    private List<WebElement> orgUnitDropdownValues;

    @FindBy(xpath = "//input[contains(@class, \"ui-widget\") and contains(@title, \"Organization Unit\")]")
    private WebElement orgUnitTextField;

    @FindBys(@FindBy(xpath = "//td[contains(@class,'ORG_UNIT_ID')]"))
    private List<WebElement> orgUnitValuesInTransactionsTable;

    @FindBy(xpath = "//a[contains(@id, \"interactiveListTable\")]/span[text()=\"+/- Columns\"]")
    private WebElement showHideColumnsButton;

    @FindBy(xpath = "//div[contains(@id, 'TransactionWorklist_Parameters')]"
            + "//span[contains(concat(' ',normalize-space(@class),' '),'pairLeft')]")
    private List<WebElement> fieldsList;

    @FindBy(xpath = "//div[@class = 'DataTables_sort_wrapper']")
    private List<WebElement> columnsList;

    @FindBy(xpath = "//tr[contains(@id, 'SelectedTransactions')]/following-sibling::tr")
    private WebElement columnsRow;

    public static TransactionWorklistPage initTransactionWorklistPage() {
        return new TransactionWorklistPage().get();
    }

    private void maximiseTransactionWorklistParametersSection() {
        //workaround:
        if (maximiseAndMinimiseButton.getAttribute("title").equals("Minimise")) {
            maximiseAndMinimiseButton.click();
        }
        //original version:
        //waits.waitForElementToBeClickableAndClick(maximiseAndMinimiseButton);
    }

    public void filterAlertsByTransactionReference(String transactionReference) {
        maximiseTransactionWorklistParametersSection();
        waits.waitForElementVisibility(transactionReferenceField);
        transactionReferenceField.sendKeys(transactionReference);
        searchButton.click();
    }

    public void clickSearchedRealTimeAlertHyperlink(String transactionReference) throws SQLException {
        Queries queries = new Queries();
        waits.waitForElementInvisibility(transactionsTableProcessing);
        final String alertIdFromDb = queries.getSwiftRealTimeAlertIdFromDb(transactionReference);
        WebElement alertHyperlink = driver.findElement(By.linkText(alertIdFromDb));
        alertHyperlink.click();
    }

    public void clickSearchedBatchAlertHyperlink(String transactionReference) throws SQLException {
        Queries queries = new Queries();
        waits.waitForElementInvisibility(transactionsTableProcessing);
        final String alertIdFromDb = queries.getSwiftBatchAlertIdFromDb(transactionReference);
        WebElement alertHyperlink = driver.findElement(By.linkText(alertIdFromDb));
        alertHyperlink.click();
    }

    public List<String> getListOfDisplayedAlerts() {
        waits.waitForElementVisibility(transactionsTable);
        waits.waitForElementInvisibility(transactionsTableProcessing);
        return transactionsTable.findElements(By.xpath("//table[@id=\"WLM_TransactionWorklist_"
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

    public void goToTransactionWorklistPreferencesScreen() {
        waits.waitForElementToBeClickableAndClick(transactionWorklistPreferencesButton);
    }

    public List<String> getListOfElementsFromOrgUnitDropdown() {
        maximiseTransactionWorklistParametersSection();
        waits.waitForElementToBeClickableAndClick(orgUnitDropdown);
        return orgUnitDropdownValues.stream()
                .map(WebElement::getText)
                .filter(option -> !option.isEmpty())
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

    private boolean doTransactionsOnCurrentPageContainGivenOrgUnit(String orgUnit) {
        return orgUnitValuesInTransactionsTable.stream().map(WebElement::getText)
                .allMatch(currentOrgUnit -> currentOrgUnit.contains(orgUnit));
    }

    public boolean doAllTransactionsContainGivenOrgUnit(String orgUnit) {
        boolean orgUnitsMatch = false;
        waits.waitForElementVisibility(transactionsTable);
        utils.waitForTableProcessingToFinish();
        while (utils.isElementPresent(firstAlertsNumberInTransactionsTable)) {
            if (!doTransactionsOnCurrentPageContainGivenOrgUnit(orgUnit)) {
                break;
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

    public void openUnlockedAlert() {
        waits.waitForElementVisibility(transactionsTable);
        try {
            tryToOpenAlert();
        } catch (NoSuchElementException exc) {
            tryToGoToNextPage();
            openUnlockedAlert();
        } catch (IllegalStateException exc) {
            clickBackButton();
            openUnlockedAlert();
        }
    }

    private void tryToOpenAlert() {
        WebElement unlockedRow = transactionsTable.findElement(
                By.xpath("./tr[td[contains(@class, 'ROW_LOCK') and not(descendant::img)]][1]"));
        unlockedRow.findElement(By.xpath("./td[contains(@class,'ALERTS')]/a")).click();
        if (isWarningOrErrorMsgDisplayed()) {
            throw new IllegalStateException("Entity was locked by other user");
        }
    }

    private void tryToGoToNextPage() {
        if (utils.isElementPresent(nextPage)) {
            nextPage.click();
            utils.waitForTableProcessingToFinish();
        } else {
            throw new IllegalStateException("Cannot go to next page");
        }
    }

    public List<String> getListOfFields() {
        if (!searchButton.isDisplayed()) {
            maximiseTransactionWorklistParametersSection();
        }
        waits.waitForElementVisibility(driver.findElement(By.xpath("(//tbody//label)[1]")));
        return fieldsList.stream().map(WebElement::getText).collect(Collectors.toList());
    }

    public List<String> getListOfColumns() {
        waits.waitForElementVisibility(columnsRow);
        return columnsList.stream().map(WebElement::getText).collect(Collectors.toList());
    }

    public void fillSearchForm(TransactionWorklist transactionWorklist) throws InterruptedException {
        utils.maximiseSection("Transaction Worklist Parameters");
        waits.waitForElementToBeClickable(transactionReferenceField);
        transactionReferenceField.sendKeys(transactionWorklist.getTransactionReference());
        utils.fillTextField(alertDateFromField, transactionWorklist.getAlertDateBetweenFrom());
        searchButton.click();
    }

    public List<Map<String, String>> getCommonRowsInSelectedTransactions(List<Map<String, String>> expected) {
        waits.waitForElementVisibility(transactionsTable);
        List<Map<String, String>> selectedTransactionsTableRows = utils.getMapsFromTable(
                transactionsTable.findElement(By.tagName("tbody")),
                transactionsTable.findElement(By.tagName("thead")));
        return utils.getCommonRowsFromTwoMapLists(selectedTransactionsTableRows, expected);
    }
}