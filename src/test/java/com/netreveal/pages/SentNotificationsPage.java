package com.netreveal.pages;

import org.openqa.selenium.By;

public class SentNotificationsPage extends CommonNetRevealPage<SentNotificationsPage> {
    public static SentNotificationsPage initSentNotificationsPage() {
        return new SentNotificationsPage().get();
    }

    public String getSentToUserValueFromFirstRow() {
        By xpath = By.xpath("(//td[contains(@class, 'ToUser')])[1]");
        return driver.findElement(xpath).getText();
    }

    public String getFirstLineOfNotificationValueFromFirstRow() {
        By xpath = By.xpath("(//td[contains(@class, 'FirstLineOfNotification')])[1]");
        return driver.findElement(xpath).getText();
    }
}
