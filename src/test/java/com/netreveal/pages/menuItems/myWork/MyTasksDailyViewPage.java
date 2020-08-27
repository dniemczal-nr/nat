package com.netreveal.pages.menuItems.myWork;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.List;

public class MyTasksDailyViewPage extends CommonNetRevealPage<MyTasksDailyViewPage> {

    @FindBy(xpath = "//input[@name = 'allbox']")
    private WebElement allbox;

    @FindBy(xpath = "//span[text() = 'Mark as Done']")
    private WebElement markAsDoneButton;

    @FindBy(xpath = "//input[contains(@id, 'dueDate')]")
    private WebElement tasksForInputField;

    @FindBy(xpath = "//span[text() = 'Show Selected Day']")
    private WebElement showSelectedDayButton;

    public static MyTasksDailyViewPage initMyTasksDailyViewPage() {
        return new MyTasksDailyViewPage().get();
    }

    public void openFirstTaskWithDescription(String description) {
        By xpath = By.xpath("(//td[contains(@class, 'urlLink')]//a[text() = '" + description + "'])[1]");
        waits.waitForElementToBeClickableAndClick(xpath);
    }

    public void markAllTasksAsDone() {
        waits.waitForElementToBeClickableAndClick(allbox);
        waits.waitForElementToBeClickableAndClick(markAsDoneButton);
    }

    public int getAmountOfTasksWithStatus(String status) {
        By xpath = By.xpath("//td[contains(@class, 'Status') and text() = '" + status + "']");
        List<WebElement> tasks = driver.findElements(xpath);
        return tasks.size();
    }

    public boolean isTaskWithDescriptionPresent(String description) {
        By xpath = By.xpath("(//td[contains(@class, 'TaskDaily')]/a[text() = '" + description + "'])[1]");
        return utils.isElementPresent(xpath);
    }
}
