package com.netreveal.pages;

import org.openqa.selenium.By;

public class MyNotificationsPage extends CommonNetRevealPage<MyNotificationsPage> {

    public static MyNotificationsPage initMyNotificationsPage() {
        return new MyNotificationsPage().get();
    }

    public void clickButton(String buttonName) {
        By xpath = By.xpath("//span[contains(text(), '" + buttonName + "')]");
        waits.waitForElementToBeClickableAndClick(xpath);
    }
}
