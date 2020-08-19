package com.netreveal.pages;

import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.List;
import java.util.stream.Collectors;

public class NotificationDetailsPage extends CommonNetRevealPage<NotificationDetailsPage> {

    @FindBy(xpath = "(//td[contains(@class, 'Status')])[1]")
    private WebElement status;

    @FindBy(xpath = "(//td[contains(@class, 'ALERT_IDENTIFIER')]/a)[1] | //div[@text() = 'no rows found']")
    private WebElement firstAlertFromTableOrNoRowsFoundMessage;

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

    public List<String> getLinkedAlerts() {
        waits.waitForElementVisibility(firstAlertFromTableOrNoRowsFoundMessage);
        By xpath = By.xpath("//td[contains(@class, 'ALERT_IDENTIFIER')]/a");
        return driver.findElements(xpath).stream().map(WebElement::getText).collect(Collectors.toList());
    }
}
