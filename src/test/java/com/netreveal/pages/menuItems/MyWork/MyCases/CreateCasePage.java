package com.netreveal.pages.menuItems.MyWork.MyCases;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.CreateCase;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.Select;

import java.util.ArrayList;
import java.util.List;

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

    @FindBy(id = "AML__CreateCaseStep2_v32__DOM_REP_REASON_CODE_PARENT")
    private WebElement category;

    @FindBy(id = "EIM_CreateCase_1__ORGANIZATION_UNIT")
    private WebElement organizationUnitDropDown;

    @FindBy(id = "AML__CreateCaseStep2_v32__ORGANIZATION_UNIT")
    private WebElement organizationUnitDropDown2;

    @FindBy(id = "Continue_spanicon")
    private WebElement continueButton;

    @FindBy(id = "Save_spanicon")
    private WebElement saveButton;

    @FindBy(id = "EIM_CreateCase_1__DOMAIN_ID")
    private WebElement domainTypeDropDown;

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

    public List<String> getDomainOptions() {
        waits.waitForElementVisibility(domainType);
        List<WebElement> webElementOptions = new Select(domainType).getOptions();
        List<String> options = new ArrayList<>();
        for (WebElement element : webElementOptions) {
            options.add(element.getAttribute("textContent"));
        }
        return options;
    }

    private void selectElementByVisibleText(WebElement elementDropdown, String value) {
        new Select(elementDropdown).selectByVisibleText(value);
    }

    public void fillCreateCaseFields(CreateCase createCase) {
        fillCreateCaseFields(createCase, "");
    }

    public void fillCreateCaseFields(CreateCase createCase, String alertId) {
        waits.waitForElementVisibility(name);
        name.sendKeys(createCase.getName() + alertId);
        description.sendKeys(createCase.getDescription());
        if (createCase.getDomainType() != null && !createCase.getDomainType().isEmpty()) {
            selectElementByVisibleText(domainType, createCase.getDomainType());
        }
        if (createCase.getOrgUnit() != null && !createCase.getOrgUnit().isEmpty()) {
            selectElementByVisibleText(organizationUnitDropDown, createCase.getOrgUnit());
        }
    }

    private void filCreateCaseFields2(CreateCase createCase) {
        if (createCase.getCategory() != null && !createCase.getCategory().isEmpty()) {
            waits.waitForElementVisibility(category);
            selectElementByVisibleText(category, createCase.getCategory());
        }
    }

    public void clickContinueButton(CreateCase createCase) {
        waits.waitForElementToBeClickableAndClick(continueButton);
        filCreateCaseFields2(createCase);
    }

    public void clickSaveButton() {
        waits.waitForElementToBeClickableAndClick(saveButton);
    }

    public int getNumberOfOptionsInDomainTypeDropDown() {
        waits.waitForElementVisibility(domainTypeDropDown);
        try {
            return new Select(domainTypeDropDown).getAllSelectedOptions().size();
        } catch (Exception e) {
            return -1;
        }
    }

    public boolean isOptionVisibleInDomainTypeDropdown(String option) {
        return utils.isOptionVisibleOnDropdown(domainTypeDropDown, option);
    }
}
