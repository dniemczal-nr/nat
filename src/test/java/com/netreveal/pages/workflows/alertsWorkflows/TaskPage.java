package com.netreveal.pages.workflows.alertsWorkflows;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.mapOfValues.task.MapOfNewTaskFields;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.List;
import java.util.Map;

public class TaskPage extends CommonNetRevealPage<TaskPage> {
    public static TaskPage initTaskPage() {
        return new TaskPage().get();
    }

    @FindBy(xpath = "//a[contains(@title,\'Create new task\')]")
    private WebElement newTaskButton;

    public void fillAllNewTaskFields(List<Map<String, String>> mapList) {
        for (Map<String, String> aList : mapList) {
            String field = aList.get("field");
            String value = aList.get("value");
            if (value != null) {
                if (utils.isDropdown(mapHelper.getWebElementByNameAndMap(field,
                        MapOfNewTaskFields.getMapOfNewTaskNames()))) {
                    mapHelper.selectOptionFromDropdownByNameAndOption(field,
                            value, MapOfNewTaskFields.getMapOfNewTaskNames());
                } else {
                    mapHelper.sendKeyByNameAndValue(field,
                            value, MapOfNewTaskFields.getMapOfNewTaskNames());
                }
            }
        }
    }

    public void clickOnAddNewTask() {
        waits.waitForElementVisibility(newTaskButton);
        waits.waitForElementToBeClickableAndClick(newTaskButton);
    }
}
