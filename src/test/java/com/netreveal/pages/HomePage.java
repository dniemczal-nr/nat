package com.netreveal.pages;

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

    public static HomePage initHomePage() {
        return new HomePage().get();
    }

    public int getAmountOfListedTasks() {
        waits.waitForElementVisibility(earliestTaskTable);git 
        return listedTasks.size();
    }

    public int getAmountOfListedNotifications() {
        waits.waitForElementVisibility(latestNotificationsTable);
        return listedNotifications.size();
    }
}
