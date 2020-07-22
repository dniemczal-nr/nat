package com.netreveal.pages;

import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.List;

public class HomePage extends CommonNetRevealPage<HomePage> {

    @FindBy(xpath = "//table[contains(@id, 'Tasks')]//tr[not(contains(@id, 'Header'))]")
    private List<WebElement> listedTasks;

    @FindBy(xpath = "//table[contains(@id, 'Notifications')]//tr[not(contains(@id, 'Header'))]")
    private List<WebElement> listedNotifications;

    @FindBy(xpath = "//table[contains(@id, 'Tasks')]")
    private WebElement earliestTaskTable;

    @FindBy(xpath = "//table[contains(@id, 'Notifications')]")
    private WebElement latestNotificationsTable;

    @FindBy(xpath = "//table[contains(@id, 'CombinedTasksSection')]//tr[contains(@class, 'Header')]")
    private WebElement listedTasksTableHeader;

    public static HomePage initHomePage() {
        return new HomePage().get();
    }

    public int getAmountOfListedTasks() {
        waits.waitForElementVisibility(earliestTaskTable);
        return listedTasks.size();
    }

    public int getAmountOfListedNotifications() {
        waits.waitForElementVisibility(latestNotificationsTable);
        return listedNotifications.size();
    }

    public void goToTab(String label) {
        By xpath = By.xpath("//a[text() = '" + label + "']");
        waits.waitForElementToBeClickableAndClick(xpath);
    }

    public int getAmountOfListedTasksWithDescription(String description) {
        waits.waitForElementVisibility(listedTasksTableHeader);
        By xpath = By.xpath("//table[contains(@id, 'CombinedTasksSection')]//tr[not(contains(@class, 'Header'))]"
                + "//a[contains(text(), 'test')]");
        List<WebElement> listedTasks = driver.findElements(xpath);
        return listedTasks.size();
    }
}
