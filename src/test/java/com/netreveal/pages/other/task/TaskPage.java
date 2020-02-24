package com.netreveal.pages.other.task;

import com.netreveal.pages.CommonNetRevealPage;
import com.util.valuesMaps.MapsOfNames;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.List;
import java.util.Map;

public class TaskPage extends CommonNetRevealPage<TaskPage> {
    public static TaskPage initTaskPage() {
        return new TaskPage().get();
    }

    @FindBy(xpath = "//a[*[text()[normalize-space()=\'Save\']]]")
    private WebElement saveNewTaskButton;

    @FindBy(xpath = "(//td[contains(@class,\'cell_EIM_AlertTasks_Description\')]/a)[1]")
    private WebElement firstListedTask;

    @FindBy(xpath = "//*[contains(@name,\'DESCRIPTION\')]")
    private WebElement descriptionField;

    @FindBy(xpath = "//*[contains(@name,\'DUEDATE\')]")
    private WebElement dueDateField;

    @FindBy(xpath = "//a[contains(@title,\'Return to Previous screen\')]")
    private WebElement returnToPreviousPageButton;

    @FindBy(xpath = "//td[contains(@class,\'cell_EIM_AlertTasksUnlink\')]/a")
    private WebElement unlinkFirstListedTaskButton;

    @FindBy(xpath = "//td[contains(@class,\'cell_EIM_WorkCaseTask_UnlinkTaskDetails\')]/a")
    private WebElement unlinkFirstListedTaskButtonOther;

    public void fillAllNewTaskFields(List<Map<String, String>> mapList) {
        for (Map<String, String> aList : mapList) {
            String field = aList.get("field");
            String value = aList.get("value");
            if (value != null) {
                WebElement element = mapFunction.returnWebElementByNameValueAndMap(field,
                        MapsOfNames.MAP_OF_NEW_ALERT_TASK_FIELDS);
                if (doesElementHaveDropdown(element)) {
                    selectElementByVisibleText(element, value);
                } else {
                    enterValueToFieldOnPage(value, element);
                }
            }
        }
    }

    public void clickOnSaveNewTaskButton() {
        waits.waitForElementToBeClickableAndClick(saveNewTaskButton);
    }

    public void clickOnFirstListedTask() {
        waits.waitForElementToBeClickableAndClick(firstListedTask);
    }

    public void clearDescriptionOnTask() {
        descriptionField.clear();
    }

    public void clickOnReturnToPreviousPageButton() {
        waits.waitForElementToBeClickableAndClick(returnToPreviousPageButton);
    }

    public void unlinkFirstListedTask() {
        WebElement element = returnVisibleButtonUnlink();
        waits.waitForElementToBeClickableAndClick(element);
    }

    private WebElement returnVisibleButtonUnlink() {
        if (utils.isElementPresent(unlinkFirstListedTaskButton)) {
            return unlinkFirstListedTaskButton;
        } else {
            return unlinkFirstListedTaskButtonOther;
        }
    }

    public void delegateTask() {
        WebElement element = returnButtonByLinkName("Delegate To");
        waits.waitForElementToBeClickableAndClick(element);
    }
}
