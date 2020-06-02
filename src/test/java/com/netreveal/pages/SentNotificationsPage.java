package com.netreveal.pages;

import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;

import java.util.List;
import java.util.stream.Collectors;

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

    public List<String> getValuesFromToUserColumn() {
        By xpath = By.xpath("//td[contains(@class, 'ToUser')]");
        return driver.findElements(xpath).stream().map(WebElement::getText).collect(Collectors.toList());
    }

    public List<String> getValuesFromFirstLineOfNotificationTextColumn() {
        By xpath = By.xpath("//td[contains(@class, 'FirstLineOfNotification')]");
        return driver.findElements(xpath).stream().map(WebElement::getText).collect(Collectors.toList());
    }
}
