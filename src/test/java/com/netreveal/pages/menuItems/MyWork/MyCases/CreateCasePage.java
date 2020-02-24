package com.netreveal.pages.menuItems.MyWork.MyCases;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.CreateCase;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;


public class CreateCasePage extends CommonNetRevealPage<CreateCasePage> {
    public static CreateCasePage initCreateCasePage() {
        return new CreateCasePage().get();
    }


    @FindBy(xpath = "//input[contains(@name,\'CASE_NAME\')]")
    private WebElement name;

    @FindBy(xpath = "//*[contains(@name,\'CASE_DESCRIPTION\')]")
    private WebElement description;

    @FindBy(xpath = "//*[contains(@name,\'DOMAIN_ID\')]")
    private WebElement domainType;

    @FindBy(xpath = "//*[contains(@name,\'ORGANIZATION_UNIT\')]")
    private WebElement organizationUnitDropDown;

    @FindBy(xpath = "//input[contains(@name,\'ALTERNATE_CASE_ID\')]")
    private WebElement alternateIdentifier;

    @FindBy(xpath = "//a[contains(.,\'Continue\')]")
    private WebElement continueButton;

    @FindBy(id = "Save_spanicon")
    private WebElement saveButton;

    public void clickOnSaveButton() {
        waits.waitForElementToBeClickableAndClick(saveButton);
        dateFromServer.saveDateToCommonContainer();
    }

    public void fillCreateCaseFields(CreateCase createCase) {
        waits.waitForElementVisibility(name);
        name.sendKeys(createCase.getName());
        description.sendKeys(createCase.getDescription());
        selectElementByVisibleText(domainType, createCase.getDomainType());
        selectElementByVisibleText(organizationUnitDropDown, createCase.getOrgUnit());
        waits.waitForElementToBeClickableAndClick(continueButton);
    }

    public void fillCreateCaseFieldsWithAlternativeId(CreateCase createCase) {
        waits.waitForElementVisibility(name);
        name.sendKeys(createCase.getName());
        alternateIdentifier.sendKeys(createCase.getAlternateIdentifier());
        description.sendKeys(createCase.getDescription());
        selectElementByVisibleText(domainType, createCase.getDomainType());
        selectElementByVisibleText(organizationUnitDropDown, createCase.getOrgUnit());
        waits.waitForElementToBeClickableAndClick(continueButton);

    }
}
