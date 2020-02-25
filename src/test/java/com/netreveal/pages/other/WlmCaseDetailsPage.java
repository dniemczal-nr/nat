package com.netreveal.pages.other;

import com.netreveal.glue.AdministrationStepDefs;
import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.pages.MainMenuPage;
import com.netreveal.pages.menuItems.GroupWork.AllCasesPage;
import com.netreveal.pages.workflows.alertsWorkflows.SelectReasonAndCommentPage;
import com.netreveal.support.ScenarioDataContainer;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.List;
import java.util.logging.Logger;

public class WlmCaseDetailsPage extends CommonNetRevealPage<WlmCaseDetailsPage> {
    public static WlmCaseDetailsPage initCaseDetailsPage() {
        return new WlmCaseDetailsPage().get();
    }

    @FindBy(xpath = "//div[@class = 'success']")
    private WebElement workflowActionSuccess;

    @FindBy(xpath = "//div[@id = 'WLM_CaseDetails']//span[contains(concat(' ',normalize-space(@class),' '),"
            + "'pairRight fieldspan_EIM_CaseSummary_Identifier ')]")
    private WebElement caseIdField;

    @FindBy(xpath = "(//table[@id = 'EIM_CaseEntitiesAlerts_interactiveListTable']"
            + "//td[contains(concat(' ',normalize-space(@class),' '), 'ALERT_IDENTIFIER')]/a)[1]")
    private WebElement firstAlertFromList;

    @FindBy(xpath = "//div[@id = 'EIM_CaseEntitiesAlerts_interactiveListTable_info'] |"
            + "//td[text() = 'No records found']")
    private WebElement currentAlertsTableInfo;

    @FindBy(id = "EIM_CaseKeyActiontab")
    private WebElement keyActionsTab;

    private AllCasesPage allCasesPage;
    private CommonNetRevealPage commonNetRevealPage;
    private MainMenuPage mainMenuPage;
    private SelectReasonAndCommentPage selectReasonAndCommentPage;
    private WlmAlertDetailsPage wlmAlertDetailsPage;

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

    public void unlinkAllAlerts() throws Exception {
        By alertIdXpath = By.xpath("//table[@id = 'EIM_CaseEntitiesAlerts_interactiveListTable']"
                + "//td[contains(concat(' ',normalize-space(@class),' '), 'ALERT_IDENTIFIER')]/a");

        waits.waitForElementVisibility(currentAlertsTableInfo);
        List<WebElement> listOfAlerts = driver.findElements(alertIdXpath);

        if (listOfAlerts.size() > 0) {
            while (listOfAlerts.size() > 0) {
                waits.waitForElementVisibility(currentAlertsTableInfo);
                waits.waitForElementToBeClickableAndClick(firstAlertFromList);

                wlmAlertDetailsPage = WlmAlertDetailsPage.initWlmAlertDetailsPage();
                wlmAlertDetailsPage.clickUnlinkButton();

                selectReasonAndCommentPage = SelectReasonAndCommentPage.initSelectReasonAndCommentPage();
                selectReasonAndCommentPage.clickSaveButton();

                mainMenuPage = MainMenuPage.initMainMenuPage();
                mainMenuPage.goToMainMenuSection();
                commonNetRevealPage = mainMenuPage.goToPage("Group Work->All Cases");

                allCasesPage = AllCasesPage.initAllCasesPage();
                allCasesPage.searchForSavedCaseId();
                allCasesPage.selectFirstCase();
            }
        } else {
            Logger logger = Logger.getLogger(AdministrationStepDefs.class.getName());
            logger.info("No alerts were linked to that case.");
        }
    }

    public String getCaseStatus() {
        waits.waitForElementVisibility(keyActionsTab);
        String[] splitSectionName = keyActionsTab.getText().split(": ");
        return splitSectionName[0];
    }
}
