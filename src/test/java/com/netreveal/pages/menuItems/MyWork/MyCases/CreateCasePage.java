package com.netreveal.pages.menuItems.MyWork.MyCases;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.CreateCase;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.Select;

public class CreateCasePage extends CommonNetRevealPage<CreateCasePage> {
    public static CreateCasePage initCreateCasePage() {
        return new CreateCasePage().get();
    }

    @FindBy(id = "EIM_CreateCase_1__EIM_NameCreateCase")
    private WebElement name;

    @FindBy(id = "EIM_CreateCase_1__EIM_DescriptionCreateCase")
    private WebElement description;

    @FindBy(id = "EIM_CreateCase_1__DOMAIN_ID")
    private WebElement domainType;

    @FindBy(id = "EIM_CreateCase_1__ORGANIZATION_UNIT")
    private WebElement organizationUnitDropDown;

    @FindBy(id = "AML__CreateCaseStep2_v32__ORGANIZATION_UNIT")
    private WebElement organizationUnitDropDown2;

    @FindBy(id = "Suite_spanicon")
    private WebElement suiteButton;

    @FindBy(id = "Continue_spanicon")
    private WebElement continueButton;

    @FindBy(id = "Save_spanicon")
    private WebElement saveButton;

    @FindBy(id = "AML_CaseDetails_v32__AML__CaseDescription_SpellCheck_Edit_v32")
    private WebElement caseDetailsDescription;

    public boolean isOrgUnitOptionPresent(String option, String screenNumber) {
        Select orgUnitDropDown = new Select(
                (screenNumber.equals("1")) ? organizationUnitDropDown : organizationUnitDropDown2);
        try {
            orgUnitDropDown.selectByVisibleText(option);
            return true;
        } catch (Exception e) {
            return false;
        }
    }

    private void selectElementByVisibleText(WebElement elementDropdown, String value) {
        new Select(elementDropdown).selectByVisibleText(value);
    }

    public void fillCreateCaseFields(CreateCase createCase) {
        waits.waitForElementVisibility(name);
        name.sendKeys(createCase.getName());
        waits.waitForElementVisibility(description);
        description.sendKeys(createCase.getDescription());
        waits.waitForElementVisibility(domainType);
        utils.selectElementByVisibleText(domainType, createCase.getDomainType());
        waits.waitForElementToBeClickableAndClick(continueButton);
        waits.waitForElementToBeClickable(saveButton);
        saveButton.click();
    }
}
