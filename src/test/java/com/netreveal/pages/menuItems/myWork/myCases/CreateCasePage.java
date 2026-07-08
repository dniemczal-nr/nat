package com.netreveal.pages.menuItems.myWork.myCases;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.pages.MainMenuPage;
import com.netreveal.support.ScenarioDataContainer;
import com.netreveal.support.pages.CreateCase;
import org.openqa.selenium.ElementClickInterceptedException;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.Map;
import java.util.UUID;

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

    @FindBy(xpath = "//select[contains(@name,'CASE_RISK')]")
    private WebElement riskDropdown;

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

    @FindBy(xpath = "(//td[contains(@class, 'datepicker-today')])[1]")
    private WebElement todayHighlightedCalendarDayButton;

    @FindBy(xpath = "//select[contains(@name,'REASONS')]")
    private WebElement caseReason;

    public void fillCreateCaseFieldsAml(CreateCase createCase) {
        waits.waitForElementVisibility(name);
        name.sendKeys(createCase.getName());
        waits.waitForElementVisibility(description);
        description.sendKeys(createCase.getDescription());
        waits.waitForElementVisibility(domainType);
        utils.chooseValueFromSelectDropdown(domainType, createCase.getDomainType());
        waits.waitForElementVisibility(orgUnit);
        utils.chooseValueFromSelectDropdown(orgUnit, createCase.getOrgUnit());
        waits.waitForElementToBeClickableAndClick(continueButton);
        waits.waitForElementToBeClickableAndClick(saveButton);
    }

    public void fillCreateCaseFieldsOdd(CreateCase createCase) {
        waits.waitForElementVisibility(name);
        name.sendKeys(createCase.getName());
        waits.waitForElementVisibility(description);
        description.sendKeys(createCase.getDescription());
        waits.waitForElementVisibility(domainType);
        utils.chooseValueFromSelectDropdown(domainType, createCase.getDomainType());
        waits.waitForElementVisibility(orgUnit);
        utils.chooseValueFromSelectDropdown(orgUnit, createCase.getOrgUnit());
        waits.waitForElementToBeClickableAndClick(continueButton);
        waits.waitForElementVisibility(dueDate);
        dueDate.sendKeys(createCase.getDueDate());
        waits.waitForElementToBeClickableAndClick(saveButton);
    }

    public void fillCreateCaseFieldsWlm(CreateCase createCase) {
        String nameToPass = createCase.getName();
        if (nameToPass.contains("timestamp")) {
            nameToPass = nameToPass.replace("timestamp", utils.getTextWithUniqueTimestamp(""));
        }
        waits.waitForElementVisibility(name);
        name.sendKeys(nameToPass);
        waits.waitForElementVisibility(description);
        description.sendKeys(createCase.getDescription());
        waits.waitForElementVisibility(domainType);
        utils.chooseValueFromSelectDropdown(domainType, createCase.getDomainType());
        waits.waitForElementVisibility(orgUnit);
        utils.chooseValueFromSelectDropdown(orgUnit, createCase.getOrgUnit());
        waits.waitForElementToBeClickableAndClick(continueButton);
        waits.waitForElementVisibility(riskDropdown);
        utils.chooseValueFromSelectDropdown(riskDropdown, "High");
        waits.waitForElementToBeClickableAndClick(dueDate);
        int i = 0;
        while (i < 5) {
            try {
                waits.waitForElementToBeClickableAndClick(todayHighlightedCalendarDayButton);
                i = 5;
            } catch (ElementClickInterceptedException e) {
                i++;
            }
        }
        waits.waitForElementInvisibility(todayHighlightedCalendarDayButton);
        waits.waitForElementToBeClickableAndClick(saveButton);
    }

    public void linkToNewCaseCreateWLM(CreateCase createCase) {
        waits.waitForElementVisibility(name);
        name.sendKeys(createCase.getName());
        waits.waitForElementVisibility(description);
        description.sendKeys(createCase.getDescription());
        waits.waitForElementVisibility(continueButton);
        waits.waitForElementToBeClickableAndClick(continueButton);
        waits.waitForElementVisibility(dueDate);
        waits.waitForElementToBeClickableAndClick(dueDate);
        waits.waitForElementToBeClickableAndClick(todayButton);
        waits.waitForElementToBeClickableAndClick(saveButton);
    }

    public void fillCreateCaseRTM(Map<String, String> data) {
        waits.waitForElementVisibility(name);
        String caseName = data.get("Case Name Prefix");
        String uniqueId = UUID.randomUUID().toString().replace("-", "").substring(0, 5);
        String newCaseName = caseName + "-" + uniqueId;
        ScenarioDataContainer.getInstance().putValue("newCaseName", newCaseName);
        name.sendKeys(newCaseName);
        description.sendKeys(newCaseName);
        String typeSubType = data.get("Type/Sub-Type");
        utils.chooseValueFromSelectDropdownIfNotSelected(domainType, typeSubType);
        String orgUnitValue = data.get("Organization Unit");
        utils.chooseValueFromSelectDropdownIfNotSelected(orgUnit, orgUnitValue);
        waits.waitForElementToBeClickableAndClick(continueButton);
        waits.waitForElementVisibility(risk);
        String riskValue = data.get("Risk");
        utils.chooseValueFromSelectDropdownIfNotSelected(risk, riskValue);
        String caseReasonValue = data.get("Case Reason");
        utils.chooseValueFromSelectDropdownIfNotSelected(caseReason, caseReasonValue);
        waits.waitForElementToBeClickableAndClick(saveButton);
    }

    public void createCaseRTM() {
        MainMenuPage mainMenuPage = MainMenuPage.initMainMenuPage();
        mainMenuPage.goToMainMenuSection();
        mainMenuPage.goToPage("My Work->My Cases->Create Case");
        waits.waitForElementVisibility(name);
        String caseName = "CaseForDisclosure";
        String uniqueId = UUID.randomUUID().toString().replace("-", "").substring(0, 5);
        String newCaseName = caseName + "-" + uniqueId;
        name.sendKeys(newCaseName);
        description.sendKeys(newCaseName);
        utils.chooseValueFromSelectDropdownIfNotSelected(domainType, "AML - Suspicious Activity B2BC");
        utils.chooseValueFromSelectDropdownIfNotSelected(orgUnit, "B2BC");
        waits.waitForElementToBeClickableAndClick(continueButton);
        waits.waitForElementVisibility(risk);
        utils.chooseValueFromSelectDropdownIfNotSelected(risk, "High");
        utils.chooseValueFromSelectDropdownIfNotSelected(caseReason, "Case created");
        waits.waitForElementToBeClickableAndClick(saveButton);
        verifyWorkflowActionCompletion();
    }
}