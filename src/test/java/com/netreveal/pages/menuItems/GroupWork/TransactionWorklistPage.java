package com.netreveal.pages.menuItems.GroupWork;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class TransactionWorklistPage extends CommonNetRevealPage<TransactionWorklistPage> {
    public static TransactionWorklistPage initTransactionWorklistPage() {
        return new TransactionWorklistPage().get();
    }

    @FindBy (className ="minMaxButton")
    private WebElement maximiseButton;

    @FindBy (id = "acq_send_realtime_message_section__acq_message_text")
    private WebElement messageText;

    @FindBy (id = "Send_spanicon")
    private WebElement sendButton;

    @FindBy (id = "WLM_TransactionWorklist_Parameters__WLM_Work_TransRef_EimInt_v46")
    private WebElement transactionReference;

    @FindBy (id="Search_spanicon")
    private WebElement searchButton;

    private String sepaTestMessageText = "message number 1";

    private String txID = "jakies tx ID";

    public void clickMaximiseButton(){
        waits.waitForElementInvisibility(maximiseButton);
        waits.waitForElementToBeClickable(maximiseButton);
        maximiseButton.click();
    }

    public void sendTestMessage(){
        messageText.sendKeys(sepaTestMessageText);
        sendButton.click();
    }

    public void selectLatestAlertFilterByTxID(){
        clickMaximiseButton();
        transactionReference.sendKeys(txID);
        searchButton.click();

    }







}