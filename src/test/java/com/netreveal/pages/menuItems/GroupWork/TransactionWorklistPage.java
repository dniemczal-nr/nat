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

    public void clickMaximiseButton(){
        waits.waitForElementInvisibility(maximiseButton);
        waits.waitForElementToBeClickable(maximiseButton);
        maximiseButton.click();
    }

    private String sepaTestMessageText = "message number 1";

    public void sendTestMessage(){
        messageText.sendKeys(sepaTestMessageText);
        sendButton.click();
    }







}