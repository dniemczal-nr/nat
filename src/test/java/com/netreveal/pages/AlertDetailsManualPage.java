package com.netreveal.pages;

import com.netreveal.support.SimpleSupport;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.Select;

import java.util.Calendar;
import java.util.List;
import java.util.Map;

public class AlertDetailsManualPage extends CommonNetRevealPage<AlertDetailsManualPage> {
    public static AlertDetailsManualPage initAlertDetailsManualPage() {
        return new AlertDetailsManualPage().get();
    }

    // AML__iAlertDetails_Manual_v32 -----------------------------------------------------------------------------------
    @FindBy(xpath = "//div[@class='success' and contains(text(),'CFG-20009')"
            + " and contains(text(), 'Workflow action completed')]")
    private WebElement successLabel;

    @FindBy(xpath = "//span[contains(@class, 'pairRight fieldspan_AML__AlertIdentifier_RO_v32')]")
    private WebElement alertId;

    @FindBy(id = "AML__ManualAlertDetails_v32__ORGUNIT_ID")
    private WebElement organizationUnitDropDown;

    @FindBy(xpath = "//span[contains(@class, 'pairRight fieldspan_AML__Status_RO_v32')]")
    private WebElement alertStatus;

    @FindBy(id = "AML__PeopleAndDates_RO_v32")
    private WebElement peopleAndDateSubsectionExpander;

    @FindBy(xpath = "//span[contains(@class, 'pairRight fieldspan_AML__AssignedTo_RO_v32')]")
    private WebElement alertAssignee;

    @FindBy(id = "AML__iAlertDetails_ManualAlert_FlagsAndTypes")
    private WebElement flagsAndTypesSubsectionExpander;

    @FindBy(id = "F_AML_Case_Flags")
    private WebElement caseFlagsSubsectionsExpander;

    @FindBy(id = "EIM_AssembleViewAlertInformationEIM_AlertDetailsAssembleViewCaseInformation_AuditLog60")
    private WebElement auditLogHyperlink;

    // EIM_Alert_AuditLog ----------------------------------------------------------------------------------------------
    @FindBy(id = "EIM_AlertAuditLogs__ACTION")
    private WebElement actionAuditLogDropDown;

    @FindBy(id = "EIM_AlertAuditLogs__EIM_AlertAuditLogs__FROM")
    private WebElement fromDateAudiLogInput;

    @FindBy(id = "Search_spanicon")
    private WebElement searchButtonAuditLog;

    @FindBy(xpath = "//table[@id=\"EIM_AlertAuditLogResults_listTable\"]/tbody")
    private WebElement auditLogTable;

    // AML__iAlertDetails_SM_v45 ---------------------------------------------------------------------------------------
    @FindBy(id = "AML__SMAlertAnalysistab")
    private WebElement analysisTab;

    @FindBy(id = "AML__SMAlertAnalysis__EIM_AlertAnalysis")
    private WebElement textareaAnalysisTab;

    @FindBy(id = "AML__SMAlertAnalysisAML_AlertAnalysisSave2")
    private WebElement saveButtonAnalysisTab;

    @FindBy(id = "F_AML_uAssignToMe(New)_spanicon")
    private WebElement assignToMeKeyActionButton;

    @FindBy(id = "AML__SMAlertManagement_v32tab")
    private WebElement alertManagmentTab;

    private final String analysisNote = "AutoTest: Analysis note.";

    public boolean verifyAlertCreatedSuccessfully() {
        return alertId.getText().startsWith("A") && successLabel.isDisplayed();
    }

    public boolean isOrgUnitOptionPresent(String option) {
        Select orgUnitDropDown = new Select(organizationUnitDropDown);
        try {
            orgUnitDropDown.selectByVisibleText(option);
            return true;
        } catch (Exception e) {
            return false;
        }
    }

    public boolean verifyNewAlertProperties(Map<String, String> map) {
        expandAlertDetailsSubsections();
        waits.waitForElementVisibility(alertAssignee);
        return alertStatus.getText().equals(map.get("status"))
                && alertAssignee.getText().equals(map.get("assignedTo"));
    }

    private void expandAlertDetailsSubsections() {
        waits.waitForElementToBeClickableAndClick(peopleAndDateSubsectionExpander);
        //waits.waitForElementToBeClickableAndClick(flagsAndTypesSubsectionExpander);
    }

    public void putNoteIntoAnalysisTextarea() {
        waits.waitForElementVisibility(textareaAnalysisTab);
        textareaAnalysisTab.sendKeys(analysisNote);
    }

    public void saveAnalysisNote() {
        waits.waitForElementToBeClickableAndClick(saveButtonAnalysisTab);
    }

    public void switchToAnalysisTab() {
        waits.waitForElementToBeClickableAndClick(analysisTab);
    }

    public void switchToAuditLogAndListActions() {
        waits.waitForElementToBeClickableAndClick(auditLogHyperlink);
        waits.waitForElementVisibility(fromDateAudiLogInput);
        fromDateAudiLogInput.sendKeys(new SimpleSupport().getDateString(
                Calendar.getInstance().getTime()
        ));
        waits.waitForElementToBeClickableAndClick(searchButtonAuditLog);
    }

    public boolean isAlertCreationActionCorrectInAuditLog(Map<String, String> map) {
        List<WebElement> logRows = auditLogTable.findElements(
                By.xpath("tr[contains(@id, 'EIM_AlertAuditLogResultsrow')]"));
        if (logRows.isEmpty()) {
            return false;
        }
        for (WebElement row : logRows) {
            if (!isRowOk(row, map)) {
                return false;
            }
        }
        return true;
    }

    private boolean isRowOk(WebElement row, Map<String, String> map) {
        return row.findElement(By.xpath("td[@class='cell_EIM_AuditActionDate']")).getText()
                .contains(new SimpleSupport().getDateString(Calendar.getInstance().getTime()))
                && row.findElement(By.xpath("td[@class='cell_EIM_AuditAction']")).getText()
                .equals(map.get("Action"))
                && row.findElement(By.xpath("td[@class='cell_EIM_AuditPerformedBy']")).getText()
                .equals(map.get("PerformedBy"));
    }

    public String getAlertId() {
        return alertId.getText();
    }

    public void assigneAlertToMe() {
        waits.waitForElementToBeClickableAndClick(assignToMeKeyActionButton);
    }

    public boolean verifyAlertProperties(Map<String, String> map) {
        waits.waitForElementToBeClickableAndClick(alertManagmentTab);
        expandAlertDetailsSubsections();
        waits.waitForElementVisibility(alertAssignee);
        return alertStatus.getText().matches(map.get("status"))
                && alertAssignee.getText().matches(map.get("assignedTo"));
    }
}
