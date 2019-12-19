package com.netreveal.pages.other;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.List;

import static com.netreveal.support.ScenarioDataContainer.Property.alertId;

public class WlmAlertDetailsPage extends CommonNetRevealPage<WlmAlertDetailsPage> {
    public static WlmAlertDetailsPage initWlmAlertDetailsPage() {
        return new WlmAlertDetailsPage().get();
    }

    @FindBy(id = "WLM_BatchAlert_Actions_EimInt_v47tab")
    private WebElement keyActionsTab;

    @FindBy(id = "outerSectionWLM_BatchAlert_Actions_EimInt_v47")
    private WebElement keyActionsSection;

    @FindBy(id = "AXA_GC__uEscalateUnassigned_spanicon")
    private WebElement escalateButton;

    @FindBy(xpath = "//div[@class = 'success']")
    private WebElement workflowActionSuccess;

    @FindBy(xpath = "//a[@id = 'EIM_BO_Relationships_EimInt_v48tab']")
    private WebElement relationshipsTab;

    @FindBy(xpath = "//div[@class = 'nodata']")
    private WebElement noDataTable;

    @FindBy(xpath = "//table[@id = 'WLM_BatchMatchResult_ListMatches_Limited_EimInt_v47_listTable']"
            + "//tr[contains(@id, 'HeaderRow')]")
    private WebElement allMatchesHeaderRow;

    @FindBy(id = "WLM__uBatchAlertDisprove(New)_v46_EimInt_spanicon")
    private WebElement disproveButton;

    public boolean isKeyActionSectionPresent() {
        return utils.isElementPresent(keyActionsSection);
    }

    public void clickEscalateButton() {
        waits.waitForElementToBeClickableAndClick(escalateButton);
    }

    public boolean isWorkflowActionSuccessPresent() {
        return utils.isElementPresent(workflowActionSuccess);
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

    public void excludeAllMatches() {
        waits.waitForElementVisibility(allMatchesHeaderRow);
        List<WebElement> allMatchesRowsXpath = driver.findElements(By.xpath(
                "//tr[contains(@id, 'WLM_BatchMatchResult')]"));
        List<WebElement> individualScoreDetailsMatchesXpath = driver.findElements(By.xpath(
                "//tr[contains(@id, 'WLM_AlertKeyInformation_ScoreDetails')]"));
        if (allMatchesRowsXpath.size() == 1 && individualScoreDetailsMatchesXpath.size() == 1) {
            waits.waitForElementToBeClickableAndClick(disproveButton);
            performDisproveWorkflow();
        } else if (allMatchesRowsXpath.size() < 2) {
            excludeIndividualScoreAlerts();
            performDisproveWorkflow();
        } else {
            for (int i = 1; i <= allMatchesRowsXpath.size(); i++) {
                waits.waitForElementToBeClickableAndClick(By.xpath(
                        "(//td[@class = 'cell_WLM_MatchSummary_Link_Limited_v47']/a)[" + i + "]"));
                excludeIndividualScoreAlerts();
                performDisproveWorkflow();
            }
        }
    }

    private void excludeIndividualScoreAlerts() {
        waits.waitForElementToBeClickableAndClick(By.xpath("(//input[@name = 'allbox'])[2]"));
        waits.waitForElementToBeClickableAndClick(By.xpath("(//span[text() = 'Exclude'])[2]"));
    }

    private void performDisproveWorkflow() {
        String commentFieldOnExcludeWorkflowXpath = "//textarea[contains(@id, 'ExcludeReasonComment')]";
        WebElement commentField = driver.findElement(By.xpath(commentFieldOnExcludeWorkflowXpath));
        commentField.sendKeys("auto test");
        waits.waitForElementToBeClickableAndClick(By.id("Save_spanicon"));
    }

    public boolean isStatusOfAlertCorrect(String statusOfAlert) {
        String path = "//div[@id = 'outerSectionWLM_BatchAlert_Actions_EimInt_v47']"
                + "//a[text() = '" + statusOfAlert + ": Key Actions']";
        return utils.isElementPresent(By.xpath(path));
    }

    public void saveAlertIdValue() {
        System.out.println("AlertID: " + getAlertIdFromHeader());
        scenarioDataContainer.putValue(alertId, getAlertIdFromHeader());
    }

    public String getAlertIdFromHeader() {
        String[] splitedHeader = getHeader().getText().split(": ");
        String lastPartOfSplittedHeader =  splitedHeader[splitedHeader.length - 1];
        String alertId;
        if (lastPartOfSplittedHeader.contains("-")) {
            String[] alertIdWithName =  lastPartOfSplittedHeader.split(" - ");
            alertId = alertIdWithName[0];
        } else {
            alertId = lastPartOfSplittedHeader;
        }
        return alertId;
    }

    public String getAlertIdValueFromContainer() throws Exception {
        return scenarioDataContainer.getValue(alertId);
    }

    public boolean isOpenedAlertIdSameAsSavedAlertId() throws Exception {
        return scenarioDataContainer.getValue(alertId).equals(getAlertIdFromHeader());
    }

    public boolean isButtonAvailable(String buttonName) {
        String actionButtonsXpath = "//span[contains(text(), '" + buttonName + "')]";
        return utils.isElementPresent(By.xpath(actionButtonsXpath));
    }
}
