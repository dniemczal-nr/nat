package com.netreveal.pages.menuItems.GroupWork;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class TransactionWorklistPage extends CommonNetRevealPage<TransactionWorklistPage> {
    public static TransactionWorklistPage initTransactionWorklistPage() {
        return new TransactionWorklistPage().get();
    }

    @FindBy(xpath = "//a[@class=\"minMaxButton\"]")
    private WebElement maximiseButton;

    @FindBy(id = "acq_send_realtime_message_section__acq_message_text")
    private WebElement messageText;

    @FindBy(id = "Send_spanicon")
    private WebElement sendButton;

    @FindBy(id = "WLM_TransactionWorklist_Parameters__WLM_Work_TransRef_EimInt_v46")
    private WebElement transactionReference;

    @FindBy(id = "Search_spanicon")
    private WebElement searchButton;

    @FindBy(partialLinkText = "WSR")
    private WebElement firstAlert;

    @FindBy(xpath = "//table[@id='WLM_AlertDetailsAllMatches_EimInt_v46_interactiveListTable']"
            + "//span[@class='platformHighlighted']")
    private WebElement yellowText;

    @FindBy(xpath = "//div[@class='success'] and contains[text(), 'Action completed successfully.']")
    private WebElement messageSentSuccesfullyNotification;

    private String sepaTestMessageText = "message number 1";

    private String txID = "T05+2916/2685489";

    public String matchText = "FARC";

    public String getYellowText() {
        return yellowText.getText();
    }

    public void checkIfMessageWasSuccesfullySent() {
        waits.waitForElementVisibility(messageSentSuccesfullyNotification);
    }

    public void clickMaximiseButton() {
        waits.waitForElementVisibility(maximiseButton);
        waits.waitForElementToBeClickable(maximiseButton);
        maximiseButton.click();
    }

    public void sendTestMessage() {
        messageText.sendKeys(sepaTestMessageText);
        sendButton.click();
    }

    public void filterByTxIDAndSelectAlert() {
        clickMaximiseButton();
        waits.waitForElementVisibility(transactionReference);
        transactionReference.sendKeys(txID);
        searchButton.click();
        waits.waitForElementVisibility(firstAlert);
        firstAlert.click();
    }

    public void findMessageByTransactionReference(){
        clickMaximiseButton();
        waits.waitForElementVisibility(transactionReference);
        transactionReference.sendKeys();
        searchButton.click();
    }
}