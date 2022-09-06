package com.netreveal.pages.menuItems.myWork.myCases;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.pages.CreateCase;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class CreateCasePage extends CommonNetRevealPage<CreateCasePage> {
    public static CreateCasePage initCreateCasePage() {
        return new CreateCasePage().get();
    }

    @FindBy(xpath = "//input[contains(@id,'NameCreateCase')]")
    private WebElement name;

    @FindBy(xpath = "//textarea[contains(@id,'DescriptionCreateCase')]")
    private WebElement description;

    @FindBy(xpath = "//select[contains(@id,'DOMAIN_ID')]")
    private WebElement domainType;

    @FindBy(xpath = "//select[contains(@id,'ORGANIZATION_UNIT')]")
    private WebElement orgUnit;

    @FindBy(xpath = "//select[contains(@id,'CASE_RISK')]")
    private WebElement risk;

    @FindBy(xpath = "//span[contains(@id,'Continue')]")
    private WebElement continueButton;

    @FindBy(xpath = "//span[contains(@id,'Save')]")
    private WebElement saveButton;

    @FindBy(xpath = "//input[contains(@id,'DueDate')]")
    private WebElement dueDate;

    @FindBy(xpath = "//div[contains(@id,'datepicker')]//button[contains(text(),'Today')]")
    private WebElement todayButton;

    @FindBy(xpath = "(//div[contains(@id, 'datepicker')]//td[contains(@class, 'week')]//a[contains(text(),'1')])[1]")
    private WebElement anyCalendarDayButton;

    public void fillCreateCaseFieldsAml(CreateCase createCase) {
        waits.waitForElementVisibility(name);
        name.sendKeys(createCase.getName());
        waits.waitForElementVisibility(description);
        description.sendKeys(createCase.getDescription());
        waits.waitForElementVisibility(domainType);
        utils.selectElementByVisibleText(domainType, createCase.getDomainType());
        waits.waitForElementVisibility(orgUnit);
        utils.selectElementByVisibleText(orgUnit, createCase.getOrgUnit());
        waits.waitForElementToBeClickableAndClick(continueButton);
        waits.waitForElementToBeClickableAndClick(saveButton);
    }

    public void fillCreateCaseFieldsWlm(CreateCase createCase) {
        waits.waitForElementVisibility(name);
        name.sendKeys(createCase.getName());
        waits.waitForElementVisibility(description);
        description.sendKeys(createCase.getDescription());
        waits.waitForElementVisibility(domainType);
        utils.selectElementByVisibleText(domainType, createCase.getDomainType());
        waits.waitForElementVisibility(orgUnit);
        utils.selectElementByVisibleText(orgUnit, createCase.getOrgUnit());
        waits.waitForElementToBeClickableAndClick(continueButton);
        waits.waitForElementToBeClickableAndClick(dueDate);
        waits.waitForElementToBeClickableAndClick(anyCalendarDayButton);
        waits.waitForElementInvisibility(anyCalendarDayButton);
        waits.waitForElementToBeClickableAndClick(saveButton);
    }

    public void linkToNewCaseCreateWLM(CreateCase createCase) {
        waits.waitForElementVisibility(name);
        name.sendKeys(createCase.getName());
        waits.waitForElementVisibility(description);
        description.sendKeys(createCase.getDescription());
        waits.waitForElementToBeClickableAndClick(continueButton);
        waits.waitForElementToBeClickableAndClick(dueDate);
        waits.waitForElementToBeClickableAndClick(todayButton);
        waits.waitForElementToBeClickableAndClick(saveButton);
    }
}