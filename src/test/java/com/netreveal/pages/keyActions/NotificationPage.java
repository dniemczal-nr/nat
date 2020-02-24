package com.netreveal.pages.keyActions;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class NotificationPage extends CommonNetRevealPage<NotificationPage> {
    public static NotificationPage initNotificationPage() {
        return new NotificationPage().get();
    }

    @FindBy(xpath = "//textarea")
    private WebElement textArea;

    public void fillTextArea() {
        waits.waitForElementVisibility(textArea);
        String text = "Just a short notification";
        textArea.sendKeys(text);
    }

    public void saveNotification() {
        returnButtonByName("Send").click();
        dateFromServer.saveDateToCommonContainer();
    }
}
