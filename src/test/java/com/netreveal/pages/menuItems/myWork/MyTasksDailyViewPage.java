package com.netreveal.pages.menuItems.myWork;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.List;

public class MyTasksDailyViewPage extends CommonNetRevealPage<MyTasksDailyViewPage> {

    @FindBy(xpath = "//input[@name = 'allbox']")
    private WebElement allbox;

    @FindBy(xpath = "//a[not(contains(@class,'disabled'))][contains(@id,'Done')]//img")
    private WebElement markAsDoneButton;

    @FindBy(xpath = "//a[not(contains(@class,'disabled'))][contains(@id,'ToDo')]//img")
    private WebElement markAsToDoButton;

    @FindBy(xpath = "//a[not(contains(@class,'disabled'))][contains(@id,'Delete')]//img")
    private WebElement deleteButton;

    @FindBy(xpath = "//a[not(contains(@class,'disabled'))][contains(@id,'New')]//img")
    private WebElement createNewTaskButton;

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

    public void clickOnActionButton(String actionName) {
        switch (actionName) {
            case "Create New Task":
                waits.waitForElementToBeClickableAndClick(createNewTaskButton);
                break;
            case "Mark as Done":
                waits.waitForElementToBeClickableAndClick(markAsDoneButton);
                break;
            case "Mark as To Do":
                waits.waitForElementToBeClickableAndClick(markAsToDoButton);
                break;
            case "Delete":
                waits.waitForElementToBeClickableAndClick(deleteButton);
                break;
            default:
                System.out.println("Invalid action name");
                throw new IllegalArgumentException();
        }
    }

    public boolean isActionButtonPresent(String actionName) {
        boolean isPresent;
        switch (actionName) {
            case "Create New Task":
                isPresent = utils.isElementPresent(createNewTaskButton);
                break;
            case "Mark as Done":
                isPresent = utils.isElementPresent(markAsDoneButton);
                break;
            case "Mark as To Do":
                isPresent = utils.isElementPresent(markAsToDoButton);
                break;
            case "Delete":
                isPresent = utils.isElementPresent(deleteButton);
                break;
            default:
                System.out.println("Invalid action name");
                throw new IllegalArgumentException();
        }
        return isPresent;
    }
}