package com.netreveal.pages.menuItems.GroupWork;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.SimpleSupport;
import org.openqa.selenium.By;
import org.openqa.selenium.Keys;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.Select;
import java.awt.*;
import java.awt.datatransfer.Clipboard;
import java.awt.datatransfer.StringSelection;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Paths;
import java.util.List;

public class TransactionWorklistPage extends CommonNetRevealPage<TransactionWorklistPage> {
    public static TransactionWorklistPage initTransactionWorklistPage() {
        return new TransactionWorklistPage().get();
    }

    @FindBy(xpath = "//a[@class=\"minMaxButton\"]")
    private WebElement maximiseButton;

    @FindBy(id = "acq_send_realtime_message_section__acq_message_text")
    private WebElement messageTextField;

    @FindBy(id = "Send_spanicon")
    private WebElement sendButton;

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

    @FindBy(xpath = "//div[@class='success' and contains(text(), 'Action completed successfully.')]")
    private WebElement messageSentSuccesfullyNotification;

    @FindBy(xpath = "//table[@id='WLM_TransactionWorklist_SelectedTransactions_interactiveListTable']")
    private WebElement alertsSearchResultsTable;

    @FindBy(id = "WLM_TransactionWorklist_SelectedTransactions_interactiveListTable_processing")
    private WebElement alertSearchResultsTableProcessing;

    @FindBy(id = "WLM_TransactionWorklist_SelectedTransactions_interactiveListTable_next")
    private WebElement nextPage;


    public String getAlertDetailsCheckName() {
        return alertDetailsCheckName.getText();
    }

    public String getYellowText() {
        return yellowText.getText();
    }

    public void checkIfMessageWasSuccesfullySent() {
        waits.waitForElementVisibility(messageSentSuccesfullyNotification);

        searchButton.isDisplayed();
        searchButton.sendKeys("Adrian");

    }

    public void clickMaximiseButton() {
        waits.waitForElementVisibility(maximiseButton);
        waits.waitForElementToBeClickable(maximiseButton);
        maximiseButton.click();
    }

    public void findMessageByTransactionReference(String transactionReference) {
        clickMaximiseButton();
        waits.waitForElementVisibility(transactionReferenceField);
        transactionReferenceField.sendKeys(transactionReference);
        searchButton.click();
    }

    public void sendTestMessageFromFile(String message) throws IOException {
        String testMessageText = new String(Files.readAllBytes(Paths.get(message)));
        Toolkit toolkit = Toolkit.getDefaultToolkit();
        Clipboard clipboard = toolkit.getSystemClipboard();
        StringSelection copiedString = new StringSelection(testMessageText);
        clipboard.setContents(copiedString, null);
        messageTextField.sendKeys(Keys.LEFT_CONTROL + "v");
        messageTextField.sendKeys(Keys.CLEAR);
        sendButton.click();
    }

    public List<WebElement> getListOfAlertsSearchResults() {
        String listXpath = SimpleSupport
                .getXpathForListOfElementInElement(alertsSearchResultsTable.getAttribute("id"));
        waits.waitForElementInvisibility(alertSearchResultsTableProcessing);
        waits.waitForElementVisibility(By.xpath(listXpath));
        return driver.findElements(By.xpath(listXpath));
    }

    public void selectElementByVisibleText(WebElement alertsSearchResultsTable, String transactionReference) {
        Select table = new Select(alertsSearchResultsTable);
        table.selectByVisibleText(transactionReference);
    }



    public void findUnlockedAlert(String transactionReference) {
        waits.waitForElementVisibility(alertsSearchResultsTable);
        List<WebElement> tableRowsList = alertsSearchResultsTable.findElements(By
                .xpath("//table[@id='WLM_TransactionWorklist_SelectedTransactions_interactiveListTable']"+"//tr"));



        int rowNum = 0;
        boolean rowWithLockedAlertFound = true;

            for (WebElement tableRow : tableRowsList) {
                System.out.println(tableRow.getText().contains(transactionReference));

            }


    }

}