package com.netreveal.pages.menuItems.MyWork;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.CreateCase;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class CreateCasePage extends CommonNetRevealPage<CreateCasePage> {
    public static CreateCasePage initCreateCasePage() {
        return new CreateCasePage().get();
    }

    @FindBy(id = "Save_spanicon")
    private WebElement saveButton;

    @FindBy(id = "Continue_spanicon")
    private WebElement continueButton;

    @FindBy(id = "AML__CreateCaseStep2_v32__AML__DueDate_Edit_v32")
    private WebElement caseReason;

    @FindBy(xpath = "//select[contains(@name, \"ORGANIZATION_UNIT\")]")
    private WebElement organizationUnitDropDown;

    @FindBy(id = "EIM_CreateCase_1__EIM_NameCreateCase")
    private WebElement caseNameField;

    @FindBy(id = "EIM_CreateCase_1__EIM_DescriptionCreateCase")
    private WebElement caseDescription;

    @FindBy(xpath = "//select[contains(@name, \"DOMAIN_ID\")]")
    private WebElement typeSubTypeDropDown;

    public void fillCreateNewCaseFields(CreateCase createCase) {
        waits.waitForElementVisibility(typeSubTypeDropDown);
        utils.selectElementByVisibleText(organizationUnitDropDown, createCase.getOrgUnit());
        utils.selectElementByVisibleText(typeSubTypeDropDown, createCase.getTypeSubType());
        utils.fillTextField(caseNameField, createCase.getName() + (System.currentTimeMillis()));
        utils.fillTextField(caseDescription, createCase.getDescription());
        continueButton.click();
        waits.waitForElementVisibility(caseReason);
        saveButton.click();
    }
}