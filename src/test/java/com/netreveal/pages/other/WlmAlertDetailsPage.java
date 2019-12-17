package com.netreveal.pages.other;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.pages.MainMenuPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.List;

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

    @FindBy(xpath = "//div[@class = 'success' "
            + "and contains(normalize-space(text()), 'CFG-20009 - Workflow action completed.')]")
    private WebElement workflowActionSuccess;

    @FindBy(id = "WLM_RelatedAlerts_Subject_EimInt_v47tab")
    private WebElement relatedAlertsTab;

    @FindBy(xpath = "//div[@class = \"nodata\"]")
    private WebElement noDataRelatedAlertsTable;

    @FindBy(xpath = "//table[@id = 'WLM_BatchMatchResult_ListMatches_Limited_EimInt_v47_listTable']"
            + "//tr[contains(@id, 'HeaderRow')]")
    private WebElement allMatchesHeaderRow;

    private CommonNetRevealPage commonNetRevealPage;
    private MainMenuPage mainMenuPage;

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

    public boolean isAnyAlertAssigned() {
        waits.waitForElementToBeClickable(relatedAlertsTab);
        relatedAlertsTab.click();
        waits.waitForElementVisibility(noDataRelatedAlertsTable);
        return utils.isElementPresent(noDataRelatedAlertsTable);
    }

    public void excludeAllMatches() {
        waits.waitForElementVisibility(allMatchesHeaderRow);
        List<WebElement> allMatchesRowsXpath = driver.findElements(By.xpath(
                "//tr[contains(@id, 'WLM_BatchMatchResult')]"));
        List<WebElement> individualScoreDetailsMatchesXpath = driver.findElements(By.xpath(
                "//tr[contains(@id, 'WLM_AlertKeyInformation_ScoreDetails')]"));
        while (allMatchesRowsXpath.size() < 2 && individualScoreDetailsMatchesXpath.size() < 2) {
            waits.waitForElementToBeClickableAndClick(By.xpath("//span[contains(text(), 'Close')]"));
            iOpenMenuItem("My Work->Get Next Alert");
        }
    }

    public void iOpenMenuItem(String pageName) {
        commonNetRevealPage = mainMenuPage.goToPage(pageName);
    }
}
