package com.netreveal.pages.workflowsRelatedPages;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.pages.CreateTask;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class EimCreateNewTask extends CommonNetRevealPage<EimCreateNewTask> {

    @FindBy(xpath = "//textarea[@name = 'DESCRIPTION']")
    private WebElement description;

    @FindBy(xpath = "//input[@name = 'DUEDATE'] | //input[@name = 'DUE_DATE']")
    private WebElement dueDateTime;

    @FindBy(xpath = "//select[@name = 'REMINDER']")
    private WebElement reminder;

    @FindBy(xpath = "//span[contains(@id, 'Save')]")
    private WebElement saveButton;

    public static EimCreateNewTask initEimCreateNewTask() {
        return new EimCreateNewTask().get();
    }

    public void performCreateNewTaskWorkflow(CreateTask task) {
        if (!task.getDescription().isEmpty()) {
            waits.waitForElementToBeClickable(description);
            description.sendKeys(task.getDescription());
        }
        if (!task.getDueDateTime().isEmpty()) {
            waits.waitForElementToBeClickable(dueDateTime);
            dueDateTime.clear();
            dueDateTime.sendKeys(task.getDueDateTime());
        }
        if (!task.getReminder().isEmpty()) {
            utils.selectElementByVisibleText(reminder, task.getReminder());
        }
        waits.waitForElementToBeClickableAndClick(saveButton);
    }
}
