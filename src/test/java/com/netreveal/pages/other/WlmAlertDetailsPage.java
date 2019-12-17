package com.netreveal.pages.other;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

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

    @FindBy(xpath = "//div[@class = 'success'")
    private WebElement workflowActionSuccess;

    @FindBy(id = "WLM_RelatedAlerts_Subject_EimInt_v47tab")
    private WebElement relatedAlertsTab;

    @FindBy(xpath = "//div[@class = \"nodata\"]")
    private WebElement noDataRelatedAlertsTable;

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

    public boolean isStatusOfAlertCorrect(String statusOfAlert) {
        String path = "//div[@id = 'outerSectionWLM_BatchAlert_Actions_EimInt_v47']"
                + "//a[text() = '" + statusOfAlert + ": Key Actions']";
        return utils.isElementPresent(By.xpath(path));
    }

    public void saveAlertIdValue() {
        String[] splitedHeader = getHeader().getText().split(" : ");
        String alertIdValue = splitedHeader[splitedHeader.length - 1];
        scenarioDataContainer.putValue(alertId, alertIdValue);
    }

    public String getAlertIdValue() throws Exception {
        return scenarioDataContainer.getValue(alertId);
    }
}
