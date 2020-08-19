package com.netreveal.pages.workflowsRelatedPages;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class EimNotificationsNew extends CommonNetRevealPage<EimNotificationsNew> {

    @FindBy(xpath = "//textarea[@name = 'NOTIFICATION']")
    private WebElement notificationTextArea;

    @FindBy(xpath = "//span[@id = 'Send_spanicon']")
    private WebElement sendButton;

    public static EimNotificationsNew initEimNotificationsNew() {
        return new EimNotificationsNew().get();
    }

    public void enterNotificationMessage(String text) {
        waits.waitForElementToBeClickable(notificationTextArea);
        notificationTextArea.sendKeys(text);
    }

    public void clickSendButton() {
        waits.waitForElementToBeClickableAndClick(sendButton);
    }
}
