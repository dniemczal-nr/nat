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

    @FindBy(xpath = "//div[@id = 'WLM_CaseDetails']//span[contains(concat(' ',normalize-space(@class),' '),"
            + "'pairRight fieldspan_EIM_CaseSummary_Identifier ')]")
    private WebElement caseIdField;

    @FindBy(xpath = "//div[@id = 'WLM_CaseDetails']//span[contains(concat(' ',normalize-space(@class),' '),"
            + "'pairRight fieldspan_EIM_CaseSummary_AssignedTo ')]")
    private WebElement caseOwnerField;

    @FindBy(xpath = "//div[@id = 'WLM_CaseDetails']//span[contains(concat(' ',normalize-space(@class),' '),"
            + "'pairRight fieldspan_EIM_StatusResourceKey_internationalized ')]")
    private WebElement caseStatusField;

    @FindBy(xpath = "(//table[@id = 'EIM_CaseEntitiesAlerts_interactiveListTable']"
            + "//td[contains(concat(' ',normalize-space(@class),' '), 'ALERT_IDENTIFIER')]/a)[1]")
    private WebElement firstAlertFromList;

    @FindBy(xpath = "//div[@id = 'EIM_CaseEntitiesAlerts_interactiveListTable_info'] |"
            + "//td[text() = 'No records found']")
    private WebElement currentAlertsTableInfo;

    @FindBy(id = "EIM_CaseKeyActiontab")
    private WebElement keyActionsTab;

    @FindBy(id = "EIM_ViewAssembleCaseInformationCaseDetailsEIM_CaseAuditLog_Update6")
    private WebElement auditButton;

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
}
