package com.netreveal.pages.menuItems.myWork;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.pages.CreateCase;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.List;

public class CreateCasePage extends CommonNetRevealPage<CreateCasePage> {

    @FindBy(id = "Save_spanicon")
    private WebElement saveButton;

    @FindBy(id = "Continue_spanicon")
    private WebElement continueButton;

    @FindBy(xpath = "//select[contains(@name, \"REASONS_FOR_SUSPICIONS\")]")
    private WebElement caseReason;

    @FindBy(xpath = "//select[contains(@name, \"ORGANIZATION_UNIT\")]")
    private WebElement organizationUnitDropdown;

    @FindBy(xpath = "//input[contains(@name, \"CASE_NAME\")]")
    private WebElement caseName;

    @FindBy(xpath = "//textarea[contains(@name, \"CASE_DESCRIPTION\")]")
    private WebElement caseDescription;

    @FindBy(xpath = "//select[contains(@name, \"DOMAIN_ID\")]")
    private WebElement typeSubTypeDropDown;

    @FindBy(xpath = "//input[contains(@name, \"DUE_DATE\")]")
    private WebElement dueDate;

    @FindBy(xpath = "//select[contains(@name, \"CASE_RISK\")]")
    private WebElement caseRisk;

    public static CreateCasePage initCreateCasePage() {
        return new CreateCasePage().get();
    }

    public void fillCreateNewCaseFields(CreateCase createCase) {
        waits.waitForElementVisibility(typeSubTypeDropDown);
        utils.selectElementByVisibleText(organizationUnitDropdown, createCase.getOrgUnit());
        utils.selectElementByVisibleText(typeSubTypeDropDown, createCase.getTypeSubType());
        utils.fillTextField(caseName, createCase.getName());
        utils.fillTextField(caseDescription, createCase.getDescription());
        continueButton.click();
        waits.waitForElementVisibility(dueDate);
        utils.fillTextField(dueDate, createCase.getDueDate());
        saveButton.click();
    }

    public void fillCreateNewCaseFirstStepFields(CreateCase createCase) {
        try {
            waits.waitForElementVisibility(typeSubTypeDropDown);
            utils.selectElementByVisibleText(organizationUnitDropdown, createCase.getOrgUnit());
            utils.selectElementByVisibleText(typeSubTypeDropDown, createCase.getTypeSubType());
            utils.fillTextField(caseName, createCase.getName() + (System.currentTimeMillis()));
            utils.fillTextField(caseDescription, createCase.getDescription());
            continueButton.click();
        } catch (Exception e) {
            System.out.println("The screen did not load.");
        }
    }

    public void chooseElementFromOrgUnit(String value) {
        utils.selectElementByVisibleText(organizationUnitDropdown, value);
    }

    public int getNumberOfElementsFromOrgUnitDropdown() {
        return utils.getNumberOfDropdownElements(organizationUnitDropdown);
    }

    public List<String> getTypeSubtypeOptions() {
        return utils.getDropdownOptionsAsStrings(typeSubTypeDropDown, (option) -> !option.isEmpty());
    }

    public List<String> getOrganizationUnitDropdownOptions() {
        waits.waitForElementVisibility(organizationUnitDropdown);
        return utils.getDropdownOptionsAsStrings(organizationUnitDropdown, (option) -> !option.isEmpty());
    }
}