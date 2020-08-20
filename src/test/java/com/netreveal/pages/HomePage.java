package com.netreveal.pages;

import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.List;

public class HomePage extends CommonNetRevealPage<HomePage> {

    @FindBy(xpath = "//table[contains(@id, 'Tasks')]//tr[not(contains(@id, 'Header'))]")
    private List<WebElement> listedTasks;

    @FindBy(xpath = "//table[contains(@id, 'Notification')]//tr[not(contains(@id, 'Header'))]")
    private List<WebElement> listedNotifications;

    @FindBy(xpath = "//table[contains(@id, 'Tasks')]")
    private WebElement earliestTaskTable;

    @FindBy(xpath = "//table[contains(@id, 'Notifications')]")
    private WebElement latestNotificationsTable;

    @FindBy(xpath = "//table[contains(@id, 'CombinedTasksSection')]//tr[contains(@class, 'Header')]")
    private WebElement listedTasksTableHeader;

    @FindBy(xpath = "//span[text() = 'Mark as Done']")
    private WebElement markAsDoneButton;

    @FindBy(xpath = "//span[text() = 'View All']")
    private WebElement viewAllButton;

    @FindBy(xpath = "//div[text() = 'no rows found']")
    private WebElement noRowsFoundMessage;

    @FindBy(xpath = "(//td[contains(@class, 'FirstLineOfNotification')]/a)[1] | //div[text() = 'no rows found']")
    private WebElement firstLinkFromNotificationsTableOrNoRowsFoundMessage;

    @FindBy(xpath = "//div[@class='dialog-title']")
    private WebElement aboutNetRevealWindowTitle;

    @FindBy(xpath = "//div[contains(@class,'dialog-box')][contains(@class,'container')]")
    private WebElement aboutNetRevealWindow;

    @FindBy(xpath = "//span[text()='OK']")
    private WebElement okButton;

    public static HomePage initHomePage() {
        return new HomePage().get();
    }

    public int getAmountOfListedTasks() {
        waits.waitForElementVisibility(markAsDoneButton);
        return listedTasks.size();
    }

    public int getAmountOfListedNotifications() {
        utils.waitForTableProcessingToFinish();
        waits.waitForElementVisibility(firstLinkFromNotificationsTableOrNoRowsFoundMessage);
        return listedNotifications.size();
    }

    public void goToTab(String label) {
        By xpath = By.xpath("//a[text() = '" + label + "']");
        waits.waitForElementToBeClickableAndClick(xpath);
    }

    public int getAmountOfListedTasksWithDescription(String description) {
        waits.waitForElementVisibility(markAsDoneButton);
        By xpath = By.xpath("//table[contains(@id, 'CombinedTasksSection')]//tr[not(contains(@class, 'Header'))]"
                + "//a[contains(text(), '" + description + "')]");
        List<WebElement> listedTasks = driver.findElements(xpath);
        return listedTasks.size();
    }

    public int getAmountOfListedNotificationsWithDescription(String text) {
        utils.waitForTableProcessingToFinish();
        waits.waitForElementVisibility(firstLinkFromNotificationsTableOrNoRowsFoundMessage);
        By xpath = By.xpath("//table[contains(@id, 'CombinedNotificationSection')]//tr[not(contains(@class, 'Header'))]"
                + "//a[contains(text(), '" + text + "')]");
        List<WebElement> listedNotifications = driver.findElements(xpath);
        return listedNotifications.size();
    }

    public void openNotificationContainsText(String text) {
        waits.waitForElementVisibility(viewAllButton);
        By xpath = By.xpath("//table[contains(@id, 'CombinedNotificationSection')]//tr[not(contains(@class, 'Header'))]"
                + "//a[contains(text(), '" + text + "')]");
        waits.waitForElementToBeClickableAndClick(xpath);
    }

    public boolean isNoRowsFoundMessagePresent() {
        return utils.isElementPresent(noRowsFoundMessage);
    }

    public void openFirstTaskWithDescription(String description) {
        By xpath = By.xpath("(//table[contains(@id, 'CombinedTasksSection')]//tr[not(contains(@class, 'Header'))]"
                + "//a[contains(text(), '" + description + "')])[1]");
        waits.waitForElementToBeClickableAndClick(xpath);
    }

    public String getPopupWindowTitle() {
        waits.waitForElementInvisibility(aboutNetRevealWindow);
        return aboutNetRevealWindowTitle.getText();
    }

    public boolean isPopupWindowVisible() {
        return utils.isElementPresent(aboutNetRevealWindow);
    }

    public void clickOkButton() {
        waits.waitForElementToBeClickableAndClick(okButton);
    }
}