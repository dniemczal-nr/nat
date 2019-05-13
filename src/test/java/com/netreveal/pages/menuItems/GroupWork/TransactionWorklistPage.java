package com.netreveal.pages.menuItems.GroupWork;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.DatabaseConnection;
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
    private WebElement maximiseButton;

    @FindBy(id = "acq_send_realtime_message_section__acq_message_text")
    private WebElement messageTextField;

    @FindBy(id = "WLM_TransactionWorklist_Parameters__WLM_Work_TransRef_EimInt_v46")
    private WebElement transactionReferenceField;

    @FindBy(id = "Search_spanicon")
    private WebElement searchButton;

    @FindBy(xpath = "//table[@id='WLM_AlertDetailsAllMatches_EimInt_v46_interactiveListTable']"
            + "//span[@class='platformHighlighted']")
    private WebElement yellowText;

    @FindBy(xpath = "//table[@id='WLM_AlertDetailsAllMatches_EimInt_v46_interactiveListTable']"
            + "//span[@class=' CHECK_NAME']")
    private WebElement alertDetailsCheckName;

    @FindBy(xpath = "//table[@id='WLM_TransactionWorklist_SelectedTransactions_interactiveListTable']")
    private WebElement alertsSearchResultsTable;

    @FindBy(id = "WLM_TransactionWorklist_SelectedTransactions_interactiveListTable_processing")
    private WebElement alertSearchResultsTableProcessing;

    @FindBy(id = "WLM_TransactionWorklist_SelectedTransactions_interactiveListTable_next")
    private WebElement nextPage;

    @FindBy(id = "WLM_AlertDetailsAllMatches_EimInt_v46_interactiveListTable")
    private WebElement allMatchesSection;

    @FindBy(id = "Send_spanicon")
    private WebElement sendButton;

    private void clickMaximiseButton() {
        waits.waitForElementVisibility(maximiseButton);
        waits.waitForElementToBeClickable(maximiseButton);
        maximiseButton.click();
    }

    public void filterAlertsByTransactionReference(String transactionReference) {
        clickMaximiseButton();
        waits.waitForElementVisibility(transactionReferenceField);
        transactionReferenceField.sendKeys(transactionReference);
        searchButton.click();
    }

    public List<WebElement> getListOfDisplayedAlerts() {
        waits.waitForElementVisibility(alertsSearchResultsTable);
        waits.waitForElementInvisibility(alertSearchResultsTableProcessing);
        List<WebElement> filterResultsTableRowsList = alertsSearchResultsTable.findElements(By
                .xpath("//table[@id='WLM_TransactionWorklist_SelectedTransactions_interactiveListTable']"
                        + "//td[@class=' REFERENCE']"));
        return filterResultsTableRowsList;
    }

    public void clickSearchedAlertHyperlink(String transactionReference) throws SQLException {
        DatabaseConnection databaseConnection = new DatabaseConnection();
        waits.waitForElementInvisibility(alertSearchResultsTableProcessing);
        final String alertIdFromDb = databaseConnection.getAlertIdFromDb(transactionReference);
        WebElement alertHyperlink = driver.findElement(By.linkText(alertIdFromDb));
        alertHyperlink.click();
    }

    public List<WebElement> getListOfCheckNameFieldValues() {
        waits.waitForElementVisibility(yellowText);
        List<WebElement> matchesTableRowsList = allMatchesSection.findElements(By
                .xpath("//table[@id='WLM_AlertDetailsAllMatches_EimInt_v46_interactiveListTable']"
                        + "//td[@class=' CHECK_NAME']"));
        return matchesTableRowsList;
    }

    public List<WebElement> getListOfMatchDataFieldValues() {
        waits.waitForElementVisibility(yellowText);
        List<WebElement> yellowTextList = allMatchesSection.findElements(By
                .xpath("//table[@id='WLM_AlertDetailsAllMatches_EimInt_v46_interactiveListTable']"
                        + "//span[@class='platformHighlighted']"));
        return yellowTextList;
    }
}