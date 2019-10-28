package com.netreveal.pages.menuItems.GroupWork;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.DatabaseConnection;
import com.netreveal.support.Utils;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.sql.SQLException;
import java.util.List;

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

    private void maximiseTransactionWorklistParametersSection() {
        waits.waitForElementToBeClickableAndClick(maximiseAndMinimiseButton);
    }

    public void filterAlertsByTransactionReference(String transactionReference) {
        maximiseTransactionWorklistParametersSection();
        waits.waitForElementVisibility(transactionReferenceField);
        transactionReferenceField.sendKeys(transactionReference);
        searchButton.click();
    }

    public List<WebElement> getListOfDisplayedAlerts() {
        waits.waitForElementVisibility(alertsSearchResultsTable);
        waits.waitForElementInvisibility(alertSearchResultsTableProcessing);
        return alertsSearchResultsTable.findElements(By
                .xpath("//table[@id=\"WLM_TransactionWorklist_SelectedTransactions_interactiveListTable\"]"
                        + "//td[@class=\" REFERENCE\"]"));
    }

    public void clickSearchedRealTimeAlertHyperlink(String transactionReference) throws SQLException {
        DatabaseConnection databaseConnection = new DatabaseConnection();
        waits.waitForElementInvisibility(alertSearchResultsTableProcessing);
        final String alertIdFromDb = databaseConnection.getSwiftRealTimeAlertIdFromDb(transactionReference);
        WebElement alertHyperlink = driver.findElement(By.linkText(alertIdFromDb));
        alertHyperlink.click();
    }

    public void clickSearchedBatchAlertHyperlink(String transactionReference) throws SQLException {
        DatabaseConnection databaseConnection = new DatabaseConnection();
        waits.waitForElementInvisibility(alertSearchResultsTableProcessing);
        final String alertIdFromDb = databaseConnection.getSwiftBatchAlertIdFromDb(transactionReference);
        WebElement alertHyperlink = driver.findElement(By.linkText(alertIdFromDb));
        alertHyperlink.click();
    }

    public List<WebElement> getListOfCheckNameFieldValues() {
        Utils utils = new Utils();
        utils.maximiseSection(getAllMatchesSection);
        waits.waitForElementVisibility(highlightedText);
        return allMatchesSection.findElements(By
                .xpath("//table[contains(@id, \"WLM_AlertDetailsAllMatches_EimInt\")][contains"
                        + "(@id, \"interactiveListTable\")]//td[contains(@class, \"CHECK_NAME\")]"));
    }

    public List<WebElement> getListOfMatchDataFieldValues() {
        waits.waitForElementVisibility(highlightedText);
        return allMatchesSection.findElements(By
                .xpath("//table[contains(@id, \"WLM_AlertDetailsAllMatches_EimInt\")][contains"
                        + "(@id, \"interactiveListTable\")]//span[@class='platformHighlighted']"));
    }
}