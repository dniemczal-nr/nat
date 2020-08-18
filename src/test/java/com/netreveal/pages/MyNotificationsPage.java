package com.netreveal.pages;

import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.List;

import static com.google.common.truth.Truth.assertThat;

public class MyNotificationsPage extends CommonNetRevealPage<MyNotificationsPage> {

    @FindBy(xpath = "//table[contains(@id, 'List')]//tr[not(contains(@class, 'Header'))][1]")
    private WebElement firstRowOfMyNotificationsTable;

    @FindBy(xpath = "//span[text() = 'Delete']")
    private WebElement deleteButton;

    @FindBy(name = "allbox")
    private WebElement allbox;

    public static MyNotificationsPage initMyNotificationsPage() {
        return new MyNotificationsPage().get();
    }

    public void clickButton(String buttonName) {
        By xpath = By.xpath("//span[contains(text(), '" + buttonName + "')]");
        waits.waitForElementToBeClickableAndClick(xpath);
    }

    public void deleteNotifications(String text) {
        waits.waitForElementVisibility(deleteButton);
        By xpath = By.xpath("//td[contains(@class, 'FirstLineOfNotification')]/a[text() = '" + text + "']"
                + "/preceding::td/input[@type = 'checkbox']");
        List<WebElement> checkboxes = driver.findElements(xpath);
        if (!checkboxes.isEmpty()) {
            checkboxes.forEach(WebElement::click);
            clickButton("Delete");
            assertThat(getStatusOfWorkflowAction()).contains("success");
        }
    }

    public boolean isNotificationPresent(String text) {
        By xpath = By.xpath("//td[contains(@class, 'FirstLineOfNotification')]/a[text() = '" + text + "']");
        waits.waitForElementVisibility(deleteButton);
        return utils.isElementPresent(xpath);
    }

    public void openFirstNotificationThatContainsText(String text) {
        By xpath = By.xpath("(//td[contains(@class, 'Notification')]/a[contains(text(), '" + text + "')])[1]");
        waits.waitForElementToBeClickableAndClick(xpath);
    }

    public void deleteAllNotifications() {
        waits.waitForElementToBeClickableAndClick(allbox);
        waits.waitForElementToBeClickableAndClick(deleteButton);
    }
}
