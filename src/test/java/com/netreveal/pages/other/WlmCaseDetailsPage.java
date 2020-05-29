package com.netreveal.pages.other;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.ScenarioDataContainer;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.List;

public class WlmCaseDetailsPage extends CommonNetRevealPage<WlmCaseDetailsPage> {
    public static WlmCaseDetailsPage initCaseDetailsPage() {
        return new WlmCaseDetailsPage().get();
    }

    @FindBy(xpath = "//div[@class = 'success']")
    private WebElement workflowActionSuccess;

    @FindBy(xpath = "//span[contains(@class,'Right') and contains(@class,'CaseSummary_Identifier')]")
    private WebElement caseIdField;

    @FindBy(xpath = "//textarea[contains(@id,'Description')]")
    private WebElement caseDescription;

    @FindBy(xpath = "//input[contains(@id,'CaseSummary_Name')]")
    private WebElement caseName;

    @FindBy(xpath = "//span[contains(@class,'Right') and contains(@class,'AssignedTo')]")
    private WebElement caseOwnerField;

    @FindBy(xpath = "//span[contains(@class,'Right') and contains(@class,'StatusResourceKey')]")
    private WebElement caseStatusField;

    @FindBy(xpath = "//select[contains(@name,'RISK')]")
    private WebElement caseRiskDropdown;

    @FindBy(xpath = "//select[contains(@name,'ORGANIZATION_UNIT')]")
    private WebElement caseOrgUnitDropdown;

    @FindBy(xpath = "(//table[@id = 'EIM_CaseEntitiesAlerts_interactiveListTable']"
            + "//td[contains(concat(' ',normalize-space(@class),' '), 'ALERT_IDENTIFIER')]/a)[1]")
    private WebElement firstAlertFromList;

    @FindBy(xpath = "//div[@id = 'EIM_CaseEntitiesAlerts_interactiveListTable_info'] |"
            + "//td[text() = 'No records found']")
    private WebElement currentAlertsTableInfo;

    @FindBy(xpath = "//a[contains(@id,'CaseKeyActiontab')]")
    private WebElement keyActionsTab;

    @FindBy(xpath = "//span[contains(@id,'CaseAuditLog')]")
    private WebElement auditButton;

    @FindBy(xpath = "//span[contains(@id,'CaseFraudSubjects')]")
    private WebElement subjectButton;

    @FindBy(xpath = "//span[contains(@id,'UPDATE')]")
    private WebElement updateCaseDetailsButton;

    public boolean isWorkflowActionSuccessPresent() {
        return utils.isElementPresent(workflowActionSuccess);
    }

    public void saveCaseId() {
        waits.waitForElementToBeClickable(caseIdField);
        scenarioDataContainer.putValue(ScenarioDataContainer.Property.caseId, caseIdField.getText());
    }

    public void goToAlertDetailsFromFirstRow() {
        waits.waitForElementToBeClickableAndClick(firstAlertFromList);
    }

    public List<WebElement> getListOfAlertsAssignedToCase() {
        By alertIdXpath = By.xpath("//table[@id = 'EIM_CaseEntitiesAlerts_interactiveListTable']"
                + "//td[contains(concat(' ',normalize-space(@class),' '), 'ALERT_IDENTIFIER')]/a");
        waits.waitForElementVisibility(currentAlertsTableInfo);
        return driver.findElements(alertIdXpath);
    }

    public void clickAuditButton() {
        waits.waitForElementToBeClickableAndClick(auditButton);
    }

    public void clickSubjectButton() {
        waits.waitForElementToBeClickableAndClick(subjectButton);
    }

    public String getCaseStatus() {
        waits.waitForElementVisibility(caseStatusField);
        return caseStatusField.getText();
    }

    public String getCaseOwner() {
        waits.waitForElementVisibility(caseOwnerField);
        return caseOwnerField.getText();
    }

    public void clickFirstAlertFromList() {
        waits.waitForElementVisibility(currentAlertsTableInfo);
        waits.waitForElementToBeClickableAndClick(firstAlertFromList);
    }

    public void clickElementOnAssembleAndViewCaseInformation(String elementName) {
        waits.waitForElementToBeClickableAndClick(
                By.xpath("//span[contains(@id,'AssembleCaseInformation') and contains(text(),'" + elementName + "')]"));
    }

    public void clickOnTab(String tabName) {
        waits.waitForElementToBeClickableAndClick(
                By.xpath("//li/a[contains(text(),'" + tabName + "')]"));
    }

    public void clickOnButton(String buttonAltName) {
        waits.waitForElementToBeClickableAndClick(
                By.xpath("//span/img[contains(@alt,'" + buttonAltName + "')]"));
    }

    public void editDescription() {
        caseDescription.clear();
        caseDescription.sendKeys("Edited description");
        waits.waitForElementToBeClickableAndClick(updateCaseDetailsButton);
    }

    public void editCaseRisk(String value) {
        utils.selectElementByVisibleText(caseRiskDropdown, value);
        waits.waitForElementToBeClickableAndClick(updateCaseDetailsButton);
    }

    public void editOrgUnit(String value) {
        utils.selectElementByVisibleText(caseOrgUnitDropdown, value);
        waits.waitForElementToBeClickableAndClick(updateCaseDetailsButton);
    }
}
