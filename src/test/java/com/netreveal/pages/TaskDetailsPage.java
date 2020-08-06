package com.netreveal.pages;

import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.List;
import java.util.stream.Collectors;

public class TaskDetailsPage extends CommonNetRevealPage<TaskDetailsPage> {

    @FindBy(xpath = "//select[@name = 'STATUS_ID']/option[@selected]")
    private WebElement taskStatus;

    @FindBy(xpath = "//span[contains(@id, 'LinkAnotherAlertToTask')]/img")
    private WebElement linkAnotherAlertToTask;

    @FindBy(xpath = "(//td[contains(@class, 'ALERT_IDENTIFIER')]/a)[1] | //div[@text() = 'no rows found']")
    private WebElement firstAlertFromTableOrNoRowsFoundMessage;

    public static TaskDetailsPage initTaskDetailsPage() {
        return new TaskDetailsPage().get();
    }

    public String getTaskStatus() {
        return taskStatus.getText();
    }

    public List<String> getLinkedAlerts() {
        waits.waitForElementVisibility(firstAlertFromTableOrNoRowsFoundMessage);
        By xpath = By.xpath("//td[contains(@class, 'ALERT_IDENTIFIER')]/a");
        return driver.findElements(xpath).stream().map(WebElement::getText).collect(Collectors.toList());
    }
}
