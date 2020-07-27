package com.netreveal.pages;

import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.List;

import static com.google.common.truth.Truth.assertThat;

public class MyNotificationsPage extends CommonNetRevealPage<MyNotificationsPage> {

    @FindBy(xpath = "//table[contains(@id, 'List')]//tr[not(contains(@class, 'Header'))][1]")
    private WebElement firstRowOfMyNotificationsTable;

    public static MyNotificationsPage initMyNotificationsPage() {
        return new MyNotificationsPage().get();
    }

    public void clickButton(String buttonName) {
        By xpath = By.xpath("//span[contains(text(), '" + buttonName + "')]");
        waits.waitForElementToBeClickableAndClick(xpath);
    }

    public void deleteNotifications(String text) {
        waits.waitForElementVisibility(firstRowOfMyNotificationsTable);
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
        waits.waitForElementVisibility(firstRowOfMyNotificationsTable);
        return utils.isElementPresent(xpath);
    }
}
