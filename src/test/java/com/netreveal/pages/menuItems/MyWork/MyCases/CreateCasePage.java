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
        Select dropdown = new Select(elementDropdown);
        dropdown.selectByVisibleText(value);
    }

    public void fillCreateCaseFields(CreateCase createCase) {
        waits.waitForElementVisibility(name);
        name.sendKeys(createCase.getName());
        description.sendKeys(createCase.getDescription());
        selectElementByVisibleText(domainType, createCase.getDomainType());
        selectElementByVisibleText(organizationUnitDropDown, createCase.getOrgUnit());
        waits.waitForElementToBeClickable(suiteButton);
        suiteButton.click();
    }
}
