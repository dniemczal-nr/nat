package com.netreveal.pages.other;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.interactions.Actions;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.ExpectedConditions;

import java.util.ArrayList;
import java.util.Collections;
import java.util.List;

import static com.netreveal.support.ScenarioDataContainer.Property.*;

public class WlmAlertDetailsPage extends CommonNetRevealPage<WlmAlertDetailsPage> {
    public static WlmAlertDetailsPage initWlmAlertDetailsPage() {
        return new WlmAlertDetailsPage().get();
    }

    @FindBy(xpath = "//a[contains(@id, 'Action')]")
    private WebElement keyActionsTab;

    @FindBy(xpath = "//div[contains(@id, 'outerSectionWLM_KeyActions') "
            + "or @id = 'outerSectionEIM_CaseKeyAction']")
    private WebElement keyActionsSection;

    @FindBy(id = "AXA_GC__uEscalateUnassigned_spanicon")
    private WebElement escalateButton;

    @FindBy(xpath = "//a[contains(@id, 'WLM_OutcomeAndReason25')]")
    private WebElement outcomeButton;

    @FindBy(xpath = "//span[contains(@id, 'WLM_MassOutcomePopUpSelectExclusionList')]")
    private WebElement outcomeMultiExceptionListButton;

    @FindBy(xpath = "//div[@class = 'success']")
    private WebElement workflowActionSuccess;

    @FindBy(xpath = "//div[contains(text(), 'Workflow')]")
    private WebElement statusOfWorkflowAction;

    @FindBy(xpath = "//a[@id = 'EIM_BO_Relationships_EimInt_v48tab']")
    private WebElement relationshipsTab;

    @FindBy(xpath = "//div[@class = 'nodata']")
    private WebElement noDataTable;

    @FindBy(xpath = "//table[@id = 'WLM_BatchMatchResult_ListMatches_Limited_EimInt_v47_listTable']"
            + "//tr[contains(@id, 'HeaderRow')]")
    private WebElement allMatchesHeaderRow;

    @FindBy(xpath = "//span[contains(text(), 'Whitelist')]")
    private WebElement whitelistButton;

    @FindBy(xpath = "//span[contains(text(), 'Close')]")
    private WebElement closeButton;

    @FindBy(xpath = "//span[contains(text(), 'Assign')]")
    private WebElement assignButton;

    @FindBy(id = "outerSectionEIM_AssembleViewAlertInformation")
    private WebElement alertInformationSection;

    @FindBy(id = "outerSectionWLM_SubjectAlertDetails_Section_EimInt_v47")
    private WebElement subjectDetailsSection;

    @FindBy(id = "outerSectionWLM_Compare_WPDetails_GenericList_EimInt_v47")
    private WebElement watchpersonDetailsSection;

    @FindBy(id = "outerSectionWLM_AlertKeyInformation_ScoreDetails_EimInt_v47")
    private WebElement scoreDetailsSection;

    @FindBy(id = "outerSectionWLM_BatchMatchResult_ListMatches_Limited_EimInt_v47")
    private WebElement matchesListSection;

    @FindBy(xpath = "//label[text() = 'Stay on this alert']")
    private WebElement stayOnThisAlertRadioButton;

    @FindBy(xpath = "//span[contains(text(), 'Request Information')]")
    private WebElement requestInformationButton;

    @FindBy(xpath = "//span[contains(text(), 'Info Received')]")
    private WebElement infoReceivedButton;

    @FindBy(xpath = "//span[contains(text(), 'Link to existing case')]")
    private WebElement linkToExistingCaseButton;

    @FindBy(xpath = "//span[contains(text(), 'Link alert to new case')]")
    private WebElement linkAlertToNewCaseButton;

    @FindBy(xpath = "//span[contains(text(), 'Reopen')]")
    private WebElement reopenButton;

    @FindBy(xpath = "//span[contains(text(), 'ReopenL1')]")
    private WebElement reopenL1Button;

    @FindBy(xpath = "//span[contains(text(), 'ReopenL2')]")
    private WebElement reopenL2Button;

    @FindBy(xpath = "//span[contains(text(), 'Unlink')]")
    private WebElement unlinkCaseButton;

    @FindBy(xpath = "//span[contains(text(), 'Rework needed')]")
    private WebElement reworkNeededButton;

    @FindBy(xpath = "//span[contains(text(), 'Confirm')]")
    private WebElement confirmButton;

    @FindBy(xpath = "//span[contains(text(), 'Create disclosure')]")
    private WebElement createDisclosureButton;

    @FindBy(xpath = "//span[contains(text(), 'Audit')]")
    private WebElement auditButton;

    @FindBy(xpath = "//a[contains(@title, 'Refresh')]")
    private WebElement refreshButton;

    @FindBy(xpath = "//div[contains(@id, 'interactiveListTable_processing')]")
    private WebElement processingField;

    @FindBy(id = "back")
    private WebElement backButton;

    @FindBy(xpath = "//div[@class = 'toolBarLink']//a[@id = 'history']")
    private WebElement historyListDropdown;

    @FindBy(xpath = "//span[contains(@id, 'UnlinkAlertFromCase')]")
    private WebElement unlinkButton;

    @FindBy(xpath = "(//label[contains(@for, 'allbox')])[2]")
    private WebElement selectAllIndividualScoreAlerts;

    @FindBy(xpath = "(//span[text() = 'Exclude'])[2]")
    private WebElement excludeAllIndividualScoreAlerts;

    @FindBy(xpath = "//span[contains(@class, 'WLM_StatusName')]/span[contains(@class, 'text-field')]")
    private WebElement statusAlertManagement;

    @FindBy(xpath = "//label[text() = 'Subject ID']/ancestor::td/span[contains(@class, 'pairRight')]/a")
    private WebElement subjectIdHyperlink;

    @FindBy(xpath = "(//td[@class = 'cell_WLM_MatchDetailed_Link_Limited_v47']//span[text() = 'Detailed'])[1]")
    private WebElement detailedHyperlink;

    public boolean isKeyActionSectionPresent() {
        return utils.isElementPresent(keyActionsSection);
    }

    public void clickEscalateButton() {
        waits.waitForElementToBeClickableAndClick(escalateButton);
    }

    public void clickOutcomeButton() {
        waits.waitForElementToBeClickableAndClick(outcomeButton);
    }

    public void clickRequestInformationButton() {
        waits.waitForElementToBeClickableAndClick(requestInformationButton);
    }

    public void clickInfoReceivedButton() {
        waits.waitForElementToBeClickableAndClick(infoReceivedButton);
    }

    public void clickLinkToExistingCaseButton() {
        waits.waitForElementToBeClickableAndClick(linkToExistingCaseButton);
    }

    public void clickReworkNeededButton() {
        waits.waitForElementToBeClickableAndClick(reworkNeededButton);
    }

    public void clickConfirmButton() {
        waits.waitForElementToBeClickableAndClick(confirmButton);
    }

    public void clickCreateDisclosureButton() {
        waits.waitForElementToBeClickableAndClick(createDisclosureButton);
    }

    public boolean isUnlinkCaseButtonPresent() {
        return utils.isElementPresent(unlinkCaseButton);
    }

    public void clickLinkAlertToNewCaseButton() {
        hoverMouseOverAvailableKeyActionsArea();
        waits.waitForElementToBeClickableAndClick(linkAlertToNewCaseButton);
    }

    public String isWorkflowActionSuccessPresent() {
        utils.isElementPresent(statusOfWorkflowAction);
        return statusOfWorkflowAction.getAttribute("class");
    }

    public String getKeyActionTabText() {
        waits.waitForElementToBeClickable(keyActionsTab);
        return keyActionsTab.getText();
    }

    public boolean isAnyAlertInRelationshipsTab() {
        waits.waitForElementToBeClickable(relationshipsTab);
        relationshipsTab.click();
        waits.waitForElementVisibility(noDataTable);
        return utils.isElementPresent(noDataTable);
    }

    private void processingWait() {
        By xpath = By.xpath("//div[contains(@id, 'interactiveListTable_processing')]");
        wait.until(ExpectedConditions.invisibilityOfElementLocated(xpath));
    }

    public void excludeAllMatches() {
        waits.waitForElementVisibility(allMatchesHeaderRow);
        List<WebElement> allMatchesRowsXpath = driver.findElements(By.xpath(
                "//tr[contains(@id, 'WLM_BatchMatchResult')]"));
        List<WebElement> individualScoreDetailsMatchesXpath = driver.findElements(By.xpath(
                "//tr[contains(@id, 'WLM_AlertKeyInformation_ScoreDetails')]"));

        if (allMatchesRowsXpath.size() == 1 && individualScoreDetailsMatchesXpath.size() == 1) {
            hoverMouseOverAvailableKeyActionsArea();
            waits.waitForElementToBeClickableAndClick(whitelistButton);
            performWhitelistWorkflow();
        } else if (allMatchesRowsXpath.size() < 2) {
            excludeIndividualScoreAlerts();
            performWhitelistWorkflow();
        } else {
            for (int i = 1; i <= allMatchesRowsXpath.size(); i++) {
                waits.waitForElementToBeClickableAndClick(By.xpath(
                        "(//td[@class = 'cell_WLM_MatchSummary_Link_Limited_v47']/a)[" + i + "]"));
                processingWait();
                excludeIndividualScoreAlerts();
                performWhitelistWorkflow();
            }
        }
    }
    
    public void outcomeAllMatches() {
        waits.waitForElementToBeClickableAndClick(outcomeButton);
        waits.waitForElementToBeClickableAndClick(outcomeMultiExceptionListButton);

        WebElement allBox = driver.findElement(By.xpath("//label[contains(@for, "
                + "'allboxId_WLM_OutcomeAndReasonMultiForPEP')]"));
        waits.waitForElementToBeClickableAndClick(allBox);

        List<WebElement> allMatchesRowsXpath = driver.findElements(By.xpath(
                "//tr[contains(@id, 'WLM_OutcomeAndReasonMultiForPEP')]"));

        for (int i = 1; i <= allMatchesRowsXpath.size(); i++) {
            String rowXpath = "//tr[contains(@id, 'WLM_OutcomeAndReasonMultiForPEP')][" + i + "]";

            WebElement selectOutcome = driver.findElement(By.xpath(rowXpath
                    + "//select[contains(@id, 'WLM_OutcomeAndReasonMultiForPEP__REASON_OUTCOME_ID')]"));
            utils.selectElementByVisibleText(selectOutcome, "Other");

            WebElement matchAgainst = driver.findElement(By.xpath(rowXpath
                    + "/td[contains(@class, 'WLM_MatchAgainstList')]"));
            WebElement selectExclusionList = driver.findElement(By.xpath(rowXpath
                    + "//select[contains(@id, 'WLM_OutcomeAndReasonMultiForPEP__EXCLUSION_LIST_ID')]"));
            String axaGroupComplianceExclusionListOption = "Subject AXA Group Compliance Hard Exclusion list";
            String axaInternalExclusionList = "Subject AXA Internal Hard Exclusion list";

            if (matchAgainst.getText().equals("AXA Group Compliance black list")) {
                utils.selectElementByVisibleText(selectExclusionList, axaGroupComplianceExclusionListOption);
            } else {
                utils.selectElementByVisibleText(selectExclusionList, axaInternalExclusionList);
            }
        }

        waits.waitForElementToBeClickableAndClick(By.xpath("//a[contains(@title, 'Save')]"));
    }

    private void excludeIndividualScoreAlerts() {
        waits.waitForElementVisibility(selectAllIndividualScoreAlerts);
        waits.waitForElementToBeClickableAndClick(selectAllIndividualScoreAlerts);
        waits.waitForElementToBeClickableAndClick(excludeAllIndividualScoreAlerts);
    }

    private void performWhitelistWorkflow() {
        String commentFieldOnExcludeWorkflowXpath = "//textarea[contains(@id, 'ExcludeReasonComment') "
                + "or contains(@id, 'WLM_SelectReasonAndComment_GetNext__EIM_Comment')]";
        waits.waitForElementVisibility(By.xpath(commentFieldOnExcludeWorkflowXpath));
        WebElement commentField = driver.findElement(By.xpath(commentFieldOnExcludeWorkflowXpath));
        commentField.sendKeys("auto test");
        if (utils.isElementPresent(stayOnThisAlertRadioButton)) {
            stayOnThisAlertRadioButton.click();
        }
        waits.waitForElementToBeClickableAndClick(By.id("Save_spanicon"));
    }

    public boolean isStatusOfAlertCorrect(String statusOfAlert) {
        String path = "//div[contains(@id, 'outerSectionWLM_KeyActions')]"
                + "//a[text() = '" + statusOfAlert + ": Key Actions']";
        return utils.isElementPresent(By.xpath(path));
    }

    public String getPrefixFromAlertId(String alertId) {
        String prefix = "";
        if (alertId.length() > 3) {
            prefix = alertId.substring(0, 3);
        } else {
            prefix = alertId;
        }
        return prefix;
    }

    public String getStatusOfAlert() {
        waits.waitForElementVisibility(keyActionsTab);
        String[] splitSectionName = keyActionsTab.getText().split(": ");
        return splitSectionName[0];
    }

    public String getStatusOfAlertInAlertManagement() {
        waits.waitForElementVisibility(statusAlertManagement);
        return statusAlertManagement.getText();
    }

    public void saveAlertIdValue() {
        scenarioDataContainer.putValue(alertId, getAlertIdFromHeader());
    }

    public void saveTypeOfAlertIdValue(String alertIdentifier) {
        scenarioDataContainer.putValue(alertId, alertIdentifier);
    }

    public String getAlertIdFromHeader() {
        waits.waitForElementVisibility(getHeader());
        String[] splittedHeader = getHeader().getText().split(": ");
        String lastPartOfSplittedHeader = splittedHeader[splittedHeader.length - 1];
        String alertId;
        if (lastPartOfSplittedHeader.contains("-")) {
            String[] alertIdWithName = lastPartOfSplittedHeader.split(" - ");
            alertId = alertIdWithName[0];
        } else {
            alertId = lastPartOfSplittedHeader;
        }
        return alertId;
    }

    public String getAlertIdValueFromContainer() throws Exception {
        return scenarioDataContainer.getValue(alertId);
    }

    public String getStatusValueFromContainer() throws Exception {
        return scenarioDataContainer.getValue(alertStatus);
    }

    public boolean isOpenedAlertIdSameAsSavedAlertId() throws Exception {
        return scenarioDataContainer.getValue(alertId).equals(getAlertIdFromHeader());
    }

    public boolean isButtonAvailable(String buttonName) {
        String actionButtonsXpath = "//span[contains(text(), '" + buttonName + "')]";
        return utils.isElementPresent(By.xpath(actionButtonsXpath));
    }

    public void saveExcludedStatuses() {
        scenarioDataContainer.putValue(excludedStatusesList, excludedStatuses());
        System.out.println(excludedStatuses());
    }

    public void saveExcludedStatusesOnceAgain() {
        scenarioDataContainer.putValue(secondExcludedStatusesList, excludedStatuses());
        System.out.println(excludedStatuses());
    }

    private List<String> excludedStatuses() {
        By xpath = By.xpath("(//td[contains(@class, 'cell_WLM_Excluded')])");
        String listMatchesPath = "//tr[contains(@id, 'WLM_BatchMatchResult_ListMatches')]";
        String helperPath = "(//tr[contains(@id, 'WLM_AlertKeyInformation')])";
        String linkToWatchListEntryIdPath =
                "(//tr[contains(@id, 'WLM_BatchMatchResult_ListMatches')]/td[@class = "
                        + "'cell_WLM_MatchSummary_Link_Limited_v47']/a)";
        List<WebElement> batchMatches = driver.findElements(By.xpath(listMatchesPath));
        List<WebElement> watchListEntriesMatches;
        List<WebElement> batchAndWatchListEntriesMatches = driver.findElements(xpath);
        List<String> excludedStatuses = new ArrayList<>();
        for (WebElement element : batchAndWatchListEntriesMatches) {
            excludedStatuses.add(element.getText());
        }

        if (batchMatches.size() > 1) {
            for (int i = 2; i < batchMatches.size(); i++) {
                waits.waitForElementToBeClickableAndClick(By.xpath(linkToWatchListEntryIdPath + "[" + i + "]"));
                waits.waitForElementVisibility(By.xpath(
                        "//table[@id = 'WLM_AlertKeyInformation_ScoreDetails_EimInt_v47_listTable']/tbody/tr[1]"));
                watchListEntriesMatches = driver.findElements(By.xpath(helperPath));
                for (WebElement element : watchListEntriesMatches) {
                    excludedStatuses.add(element.getText());
                }
            }
        }

        return excludedStatuses;
    }

    public List<String> getCheckNamesText() {
        String path = "(//tr[contains(@id, 'WLM_AlertKeyInformation')]"
                + "//td[contains(@class, 'cell_WLM_MatchCheck_Name')])";
        List<WebElement> watchListCheckNames = driver.findElements(By.xpath(path));

        List<String> checkNames = new ArrayList<>();
        for (WebElement element : watchListCheckNames) {
            checkNames.add(element.getText());
        }
        return checkNames;
    }

    @SuppressWarnings("unchecked")
    public List<String> getExcludedStatusesValues() throws Exception {
        return scenarioDataContainer.getValues(excludedStatusesList);
    }

    @SuppressWarnings("unchecked")
    public List<String> getAnotherExcludedStatusesValues() throws Exception {
        return scenarioDataContainer.getValues(secondExcludedStatusesList);
    }

    public void clickCloseButton() {
        waits.waitForElementToBeClickableAndClick(closeButton);
    }

    public void clickAssignButton() {
        waits.waitForElementToBeClickableAndClick(assignButton);
    }

    public boolean isSectionPresent(String sectionName) {
        switch (sectionName) {
            case "Assemble and View Alert Information":
                return utils.isElementPresent(alertInformationSection);
            case "Key Actions":
                return utils.isElementPresent(keyActionsSection);
            case "Subject Details":
                return utils.isElementPresent(subjectDetailsSection);
            case "Watchperson Details":
                return utils.isElementPresent(watchpersonDetailsSection);
            case "Matches List":
                return utils.isElementPresent(matchesListSection);
            case "Score Details":
                return utils.isElementPresent(scoreDetailsSection);
            default:
                return false;
        }
    }

    public void clickReopenButton() {
        waits.waitForElementToBeClickableAndClick(reopenButton);
    }

    public void clickReopenL1Button() {
        waits.waitForElementToBeClickableAndClick(reopenL1Button);
    }

    public void clickReopenL2Button() {
        waits.waitForElementToBeClickableAndClick(reopenL2Button);
    }

    public boolean isTabPresent(String tabName) {
        return utils.isElementPresent(By.xpath("//a[text() = '" + tabName + "']"));
    }

    public boolean isLabelPresent(String labelName) {
        return utils.isElementPresent(By.xpath("//span[text() = '" + labelName + "']"));
    }

    public void clickAuditButton() {
        waits.waitForElementToBeClickableAndClick(auditButton);
    }

    public void clickRefreshButton() {
        waits.waitForElementToBeClickableAndClick(refreshButton);
    }

    public void clickBackButton() {
        waits.waitForElementToBeClickableAndClick(backButton);
    }

    public void goToPageUsingHistoryList(String screenName) {
        By xpath = By.xpath("//div[@class = 'toolBarLink']//a[contains(text(), '" + screenName + "')]");
        waits.waitForElementToBeClickableAndClick(historyListDropdown);
        waits.waitForElementToBeClickableAndClick(xpath);
    }

    public void goToTab(String tabName) {
        By xpath = By.xpath("//a[text() = '" + tabName + "']");
        waits.waitForElementToBeClickableAndClick(driver.findElement(xpath));
    }

    public void clickUnlinkButton() {
        waits.waitForElementToBeClickableAndClick(unlinkButton);
    }

    public void clickKeyActionButton(String buttonName) {
        String actionButtonsXpath = "//span[contains(text(), '" + buttonName + "')]";
        WebElement keyActionButton = driver.findElement(By.xpath(actionButtonsXpath));
        keyActionButton.click();
    }

    public List<String> getListOfKeyActions() {
        By xpath = By.xpath("//div[contains(@id, 'outerSectionWLM_KeyActions')]//a/span");
        List<WebElement> webElements = driver.findElements(xpath);
        List<String> listOfKeyActions = new ArrayList<>();
        webElements.forEach(webElement -> listOfKeyActions.add(webElement.getText()));
        Collections.sort(listOfKeyActions);
        return listOfKeyActions;
    }

    public void clickSubjectIdHyperlink() {
        waits.waitForElementToBeClickableAndClick(subjectIdHyperlink);
    }

    public void clickDetailedHyperlink() {
        waits.waitForElementToBeClickableAndClick(detailedHyperlink);
    }

    public void hoverMouseOverAvailableKeyActionsArea() {
        By xpath = By.xpath("//div[contains(@id, 'outerSectionWLM_KeyActions')]"
                + "//div[@class = 'collapsibleButtonsOuter']");

        WebElement element = driver.findElement(xpath);
        Actions action = new Actions(driver);
        action.moveToElement(element).perform();
    }

    public String getNotificationMessage() {
        By xpath = By.xpath("//div[contains(concat(' ',normalize-space(@class),' '),'ab-notification')]");
        return driver.findElement(xpath).getText();
    }

    public boolean isErrorMessagePresent() {
        By xpath = By.xpath("//div[contains(@class, 'error')]");
        return utils.isElementPresent(xpath);
    }
}
