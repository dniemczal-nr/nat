package com.netreveal.pages.workflows.createCase;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.CreateCase;
import com.netreveal.support.mapOfValues.NewCase.MapOfInputNames;
import org.openqa.selenium.JavascriptExecutor;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.Select;

import java.util.List;
import java.util.Map;

public class CreateCasePage extends CommonNetRevealPage<CreateCasePage> {
    public static CreateCasePage initCreateCasePage() {
        return new CreateCasePage().get();
    }

    @FindBy(xpath = "//input[contains(@name,\'CASE_NAME\')]")
    private WebElement name;

    @FindBy(xpath = "//select[@id = 'EIM_CreateCase_1__ORGANIZATION_UNIT']")
    private WebElement organizationUnit;

    @FindBy(xpath = "//select[@id = 'WLM_CreateCaseStep2__EIM_CreateCaseStep2AML_DueDate']")
    private WebElement organizationUnitDropDown2;

    @FindBy(xpath = "//a[contains(@role,\'button\')][contains(.,\'Save\')]")
    private WebElement saveButton;

    @FindBy(xpath = "//a[contains(@role,\'button\')][contains(.,\'Continue\')]")
    private WebElement continueButton;

    @FindBy(xpath = "//input[contains(@name,\'DUE_DATE\')]")
    private WebElement dueDate;

    public boolean isOrgUnitOptionPresent(String option, String screenNumber) {
        Select orgUnitDropDown = new Select(
                (screenNumber.equals("1")) ? organizationUnit : organizationUnitDropDown2);
        try {
            orgUnitDropDown.selectByVisibleText(option);
            return true;
        } catch (Exception e) {
            return false;
        }
    }

    public void clickSaveButton() {
        if (utils.isElementPresent(saveButton)) {
            waits.waitForElementVisibility(saveButton);
            waits.waitForElementToBeClickableAndClick(saveButton);
        } else {
            waits.waitForElementVisibility(continueButton);
            waits.waitForElementToBeClickableAndClick(continueButton);
        }
    }

    public void fillCreateCaseFields(CreateCase createCase, List<Map<String, String>> mapList) {
        for (Map<String, String> aList : mapList) {
            String field = aList.get("field");
            String value = aList.get("value");
            waits.waitForElementVisibility(name);
            if (value != null) {
                if (utils.isDropdown(mapHelper.getWebElementByNameAndMap(field,
                        MapOfInputNames.getMapOfNames()))) {
                    mapHelper.selectOptionFromDropdownByNameAndOption(field,
                            value, MapOfInputNames.getMapOfNames());
                } else {
                    mapHelper.sendKeyByNameAndValue(field,
                            value, MapOfInputNames.getMapOfNames());
                }
            }
        }
    }

    public void fillCreateCaseFieldsNextPage(CreateCase createCase, List<Map<String, String>> mapList) {
        for (Map<String, String> aList : mapList) {
            String field = aList.get("field");
            String value = aList.get("value");
            waits.waitForElementVisibility(name);
            if (value != null) {
                if (field.equals("Due Date")) {
                    waits.waitForElementVisibility(dueDate);
                    dueDate.sendKeys(value);
                } else if (utils.isDropdown(mapHelper.getWebElementByNameAndMap(field,
                        MapOfInputNames.getMapOfNames()))) {
                    mapHelper.selectOptionFromDropdownByNameAndOption(field,
                            value, MapOfInputNames.getMapOfNames());
                } else {
                    mapHelper.sendKeyByNameAndValue(field,
                            value, MapOfInputNames.getMapOfNames());
                }
            }
        }
    }
}
