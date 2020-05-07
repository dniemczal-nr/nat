package com.netreveal.pages.menuItems.myWork;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.CreateCase;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.Select;

import java.util.List;

public class CreateCasePage extends CommonNetRevealPage<CreateCasePage> {
    public static CreateCasePage initCreateCasePage() {
        return new CreateCasePage().get();
    }

    @FindBy(id = "Save_spanicon")
    private WebElement saveButton;

    @FindBy(id = "Continue_spanicon")
    private WebElement continueButton;

    @FindBy(xpath = "//select[contains(@name, \"REASONS_FOR_SUSPICIONS\")]")
    private WebElement caseReason;

    @FindBy(xpath = "//select[contains(@name, \"ORGANIZATION_UNIT\")]")
    private WebElement organizationUnitDropDown;

    @FindBy(xpath = "//input[contains(@name, \"CASE_NAME\")]")
    private WebElement caseName;

    @FindBy(xpath = "//textarea[contains(@name, \"CASE_DESCRIPTION\")]")
    private WebElement caseDescription;

    @FindBy(xpath = "//select[contains(@name, \"DOMAIN_ID\")]")
    private WebElement typeSubTypeDropDown;

    @FindBy(xpath = "//input[contains(@name, \"DUE_DATE\")]")
    private WebElement dueDate;

    public void fillCreateNewCaseFields(CreateCase createCase) {
        waits.waitForElementVisibility(typeSubTypeDropDown);
        utils.selectElementByVisibleText(organizationUnitDropDown, createCase.getOrgUnit());
        utils.selectElementByVisibleText(typeSubTypeDropDown, createCase.getTypeSubType());
        utils.fillTextField(caseName, createCase.getName() + (System.currentTimeMillis()));
        utils.fillTextField(caseDescription, createCase.getDescription());
        continueButton.click();
        waits.waitForElementVisibility(dueDate);
        utils.fillTextField(dueDate, createCase.getDueDate());
        saveButton.click();
    }

    public void fillCreateNewCaseFirstStepFields(CreateCase createCase) {
        waits.waitForElementVisibility(typeSubTypeDropDown);
        utils.selectElementByVisibleText(organizationUnitDropDown, createCase.getOrgUnit());
        utils.selectElementByVisibleText(typeSubTypeDropDown, createCase.getTypeSubType());
        utils.fillTextField(caseName, createCase.getName() + (System.currentTimeMillis()));
        utils.fillTextField(caseDescription, createCase.getDescription());
        continueButton.click();
    }

    private void selectElementByVisibleText(WebElement elementDropdown, String value) {
        Select dropdown = new Select(elementDropdown);
        dropdown.selectByVisibleText(value);
    }

    public void chooseElementFromOrgUnit(String value) {
        selectElementByVisibleText(organizationUnitDropDown, value);
    }

    private Integer getNumberOfDropdownElements(WebElement webElement) {
        Select dropdown = new Select(webElement);
        List<WebElement> elementsList = dropdown.getOptions();
        return elementsList.size();
    }

    public Integer getNumberOfElementsFromOrgUnitDropdown() {
        return getNumberOfDropdownElements(organizationUnitDropDown);
    }
}