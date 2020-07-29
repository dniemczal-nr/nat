package com.netreveal.pages;

import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class NotificationDetailsPage extends CommonNetRevealPage<NotificationDetailsPage> {

    @FindBy(xpath = "(//td[contains(@class, 'Status')])[1]")
    private WebElement status;

    public static NotificationDetailsPage initNotificationDetailsPage() {
        return new NotificationDetailsPage().get();
    }

    public String getNotificationStatus() {
        waits.waitForElementVisibility(status);
        return status.getText();
    }

    public String getStatusOfFirstNotificationWithText(String text) {
        By xpath = By.xpath("//a[contains(text(), '" + text + "')]"
                + "/parent::td/following-sibling::td[contains(@class, 'Status')]");
        waits.waitForElementVisibility(xpath);
        return driver.findElement(xpath).getText();
    }
}
