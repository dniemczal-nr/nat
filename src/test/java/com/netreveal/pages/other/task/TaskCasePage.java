package com.netreveal.pages.other.task;

import com.netreveal.pages.CommonNetRevealPage;
import com.util.valuesMaps.MapsOfNames;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.List;
import java.util.Map;

public class TaskCasePage extends CommonNetRevealPage<TaskCasePage> {
    public static TaskCasePage initTaskCasePage() {
        return new TaskCasePage().get();
    }

    @FindBy(xpath = "//a[*[text()[normalize-space()=\'Save\']]]")
    private WebElement saveNewTaskButton;

    public void fillAllNewTaskFields(List<Map<String, String>> mapList) {
        for (Map<String, String> aList : mapList) {
            String field = aList.get("field");
            String value = aList.get("value");
            if (value != null) {
                WebElement element = mapFunction.returnWebElementByNameValueAndMap(field,
                        MapsOfNames.MAP_OF_NEW_CASE_TASK_FIELDS);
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
}
