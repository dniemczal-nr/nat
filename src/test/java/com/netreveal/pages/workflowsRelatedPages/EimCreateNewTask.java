package com.netreveal.pages.workflowsRelatedPages;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.Map;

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

    /**
     * handles keys and values fetched from dataTable in order to create new task
     */
    public void performCreateNewTaskWorkflow(Map<String, String> map) {
        map.forEach((key, value) -> {
            switch (key.toLowerCase()) {
                case "description":
                    waits.waitForElementToBeClickable(description);
                    description.sendKeys(value);
                    break;
                case "due date time":
                    waits.waitForElementToBeClickable(dueDateTime);
                    if (value.toLowerCase().contains("today")) {
                        String pattern = "dd/MM/yyyy";
                        SimpleDateFormat simpleDateFormat = new SimpleDateFormat(pattern);
                        dueDateTime.clear();
                        dueDateTime.sendKeys(value.replace("Today", simpleDateFormat.format(new Date())));
                    } else {
                        dueDateTime.clear();
                        dueDateTime.sendKeys(value);
                    }
                    break;
                case "reminder":
                    utils.selectElementByVisibleText(reminder, value);
                    break;
                default:
                    break;
            }
        });
        saveButton.click();
    }
}
