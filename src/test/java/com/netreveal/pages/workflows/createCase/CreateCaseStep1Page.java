package com.netreveal.pages.workflows.createCase;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.Select;

public class CreateCaseStep1Page extends CommonNetRevealPage<CreateCaseStep1Page> {
    public static CreateCaseStep1Page initCreateCaseStep1Page() {
        return new CreateCaseStep1Page().get();
    }

    @FindBy(id = "EIM_CreateCase_1__EIM_NameCreateCase")
    private WebElement nameInput;

    @FindBy(id = "EIM_CreateCase_1__EIM_DescriptionCreateCase")
    private WebElement descriptionInput;

    @FindBy(id = "EIM_CreateCase_1__DOMAIN_ID")
    private WebElement typeSubTypeDropdown;

    @FindBy(id = "Continue")
    private WebElement continueButton;

    @FindBy(id = "EIM_CreateCase_1__ORGANIZATION_UNIT")
    private WebElement organizationUnitDropdown;

    public void enterCaseName(String caseName) {
        waits.waitForElementVisibility(nameInput);
        nameInput.sendKeys(caseName);
    }

    public void enterCaseDescription(String caseDescription) {
        waits.waitForElementVisibility(descriptionInput);
        descriptionInput.sendKeys(caseDescription);
    }

    public void selectOptionFromTypeSubTypeDropdown(String dropdownOption) {
        waits.waitForElementVisibility(typeSubTypeDropdown);
        new Select(typeSubTypeDropdown).selectByVisibleText(dropdownOption);
    }

    public void selectOptionFromOrganizationUnitDropdown(String orgUnit) {
        waits.waitForElementVisibility(organizationUnitDropdown);
        new Select(organizationUnitDropdown).selectByVisibleText(orgUnit);
    }

    public void clickContinueButton() {
        waits.waitForElementToBeClickableAndClick(continueButton);
    }
}
