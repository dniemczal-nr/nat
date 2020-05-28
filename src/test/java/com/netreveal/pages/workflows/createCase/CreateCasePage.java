package com.netreveal.pages.workflows.createCase;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.pages.CreateCase;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.Select;

import java.util.List;
import java.util.Map;

public class CreateCasePage extends CommonNetRevealPage<CreateCasePage> {
    public static CreateCasePage initCreateCasePage() {
        return new CreateCasePage().get();
    }

    @FindBy(id = "EIM_CreateCase_1__EIM_NameCreateCase")
    private WebElement name;

    @FindBy(id = "EIM_CreateCase_1__EIM_DescriptionCreateCase")
    private WebElement description;

    @FindBy(xpath = "//select[@id = 'EIM_CreateCase_1__DOMAIN_ID']")
    private WebElement domainType;

    @FindBy(xpath = "//select[@id = 'EIM_CreateCase_1__ORGANIZATION_UNIT']")
    private WebElement organizationUnit;

    @FindBy(xpath = "//select[@id = 'WLM_CreateCaseStep2__EIM_CreateCaseStep2AML_DueDate']")
    private WebElement organizationUnitDropDown2;

    @FindBy(id = "Suite_spanicon")
    private WebElement suiteButton;

    @FindBy(xpath = "//select[@id = 'WLM_CreateCaseStep2__CASE_RISK']")
    private WebElement risk;

    @FindBy(xpath = "//select[@id = 'WLM_CreateCaseStep2__REASONS_FOR_SUSPICIONS']")
    private WebElement caseReason;

    @FindBy(xpath = "//input[@id = 'WLM_CreateCaseStep2__EIM_CreateCaseStep2AML_DueDate']")
    private WebElement dueDate;

    @FindBy(id = "Continue_spanicon")
    private WebElement continueButton;

    @FindBy(id = "Save_spanicon")
    private WebElement saveButton;

    public boolean isOrgUnitOptionPresent(String option, String screenNumber) {
        Select orgUnitDropDown = new Select(
                (screenNumber.equals("1")) ? organizationUnit : organizationUnitDropDown2);
        try {
            orgUnitDropDown.selectByVisibleText(option);
            return true;
        } catch (Exception e) {
            return false;
        }
    }

    public void clickSaveButton() {
        waits.waitForElementToBeClickableAndClick(saveButton);
    }

    public void fillCreateCaseFields(CreateCase createCase, List<Map<String, String>> mapList) {
        for (Map<String, String> aList : mapList) {
            String field = aList.get("field");
            String value = aList.get("value");
            if (value != null) {
                switch (field) {
                    case "Name":
                        waits.waitForElementVisibility(name);
                        name.clear();
                        name.sendKeys(createCase.getName());
                        break;
                    case "Description":
                        waits.waitForElementVisibility(description);
                        description.clear();
                        description.sendKeys(createCase.getDescription());
                        break;
                    case "Type/Sub-Type":
                        waits.waitForElementVisibility(domainType);
                        utils.selectElementByVisibleText(domainType, createCase.getDomainType());
                        break;
                    case "Organization Unit":
                        waits.waitForElementVisibility(organizationUnit);
                        utils.selectElementByVisibleText(organizationUnit, createCase.getOrgUnit());
                        if (!utils.isElementPresent(risk)) {
                            waits.waitForElementToBeClickableAndClick(continueButton);
                        }
                        break;
                    case "Risk":
                        waits.waitForElementVisibility(risk);
                        utils.selectElementByVisibleText(risk, createCase.getRisk());
                        break;
                    case "Case Reason":
                        waits.waitForElementVisibility(caseReason);
                        utils.selectElementByVisibleText(caseReason, createCase.getCaseReason());
                        break;
                    case "Due Date":
                        waits.waitForElementVisibility(dueDate);
                        dueDate.clear();
                        dueDate.sendKeys(createCase.getDueDate());
                        break;
                    default:
                        break;
                }
            }
        }

    }

    public void enterNameOfTheCase(String caseName) {
        waits.waitForElementToBeClickable(name);
        name.sendKeys(caseName);
    }

    public void enterDescription(String text) {
        waits.waitForElementToBeClickable(description);
        description.sendKeys(text);
    }

    public void clickContinueButton() {
        waits.waitForElementToBeClickableAndClick(continueButton);
    }
}
