package com.netreveal.pages;

import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class DeletedNotificationsPage extends CommonNetRevealPage<DeletedNotificationsPage> {

    @FindBy(name = "allbox")
    private WebElement allbox;

    public static DeletedNotificationsPage initDeletedNotificationsPage() {
        return new DeletedNotificationsPage().get();
    }

    public void selectAllDeletedNotificationsAndClickOnButtonWithLabel(String label) {
        waits.waitForElementToBeClickableAndClick(allbox);
        By xpath = By.xpath("//span[text() = '" + label + "']/parent::a");
        waits.waitForElementToBeClickableAndClick(xpath);
    }
}
