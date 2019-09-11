package com.netreveal.pages;

import com.netreveal.support.SimpleSupport;
import org.openqa.selenium.By;
import org.openqa.selenium.NoSuchElementException;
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

    @FindBy(xpath = "//span[contains(@class, 'pairRight fieldspan_AML__TypeSubType_RO_v32')]")
    private WebElement alertTypeSubtype;

    @FindBy(id = "AML__ManualAlertDetails_v32__ORGUNIT_ID")
    private WebElement organizationUnitDropDown;

    @FindBy(xpath = "//span[contains(@class, 'pairRight fieldspan_AML__Status_RO_v32')]")
    private WebElement alertStatus;

    @FindBy(xpath = "//a[@id=\"AML__PeopleAndDates_RO_v32\"]/img")
    private WebElement peopleAndDateSubsectionExpander;

    @FindBy(xpath = "//span[contains(@class, 'pairRight fieldspan_AML__AssignedTo_RO_v32')]")
    private WebElement alertAssignee;

    @FindBy(id = "EIM_AssembleViewAlertInformationEIM_AlertDetailsAssembleViewCaseInformation_AuditLog60")
    private WebElement auditLogLink;

    @FindBy(id = "F_AML_uLinkToNewCase_spanicon")
    private WebElement linkToNewCaseButton;

    @FindBy(id = "F_AML_uLinkToExistingCase_spanicon")
    private WebElement linkToExistingCaseButton;

    @FindBy(id = "EIM_AssembleViewAlertInformationEIM_AlertDetailsAssembleViewCaseInformation_Summary0_spanicon")
    private WebElement linkToAlertDetailsPageFromAuditLog;

    @FindBy(xpath = "//span[contains(@class, 'pairRight fieldspan_AML__CaseName_RO_v32 ')]/a")
    private WebElement linkToCaseName;

    @FindBy(id = "AML__SMAlertQANarrativetab")
    private WebElement qaReviewTab;

    @FindBy(id = "AML__SMAlertQANarrative__EIM_AlertQAReview")
    private WebElement qaReviewTextArea;

    @FindBy(id = "AML__SMAlertQANarrativeAML_QAPerformed(QA)(Reopen)2_spanicon")
    private WebElement qaPerformedButton;

    // EIM_Alert_AuditLog ----------------------------------------------------------------------------------------------
    @FindBy(id = "EIM_AlertAuditLogs__ACTION")
    private WebElement actionAuditLogDropDown;

    @FindBy(id = "F_EIM_AlertAuditLogs__EIM_AlertAuditLogs__FROM")
    private WebElement fromDateAudiLogInput;

    @FindBy(id = "Search_spanicon")
    private WebElement searchAuditLogButton;

    @FindBy(xpath = "//table[@id=\"F_EIM_AlertAuditLogResults_listTable\"]/tbody")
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

    @FindBy(id = "F_AML_uClose_spanicon")
    private WebElement closeAlertKeyActionButton;

    @FindBy(id = "F_AML_uEscalate(InProgress)_spanicon")
    private WebElement escalateAlertKeyActionButton;

    public boolean verifyAlertCreatedSuccessfully() {
        return alertId.getText().startsWith("A") && successLabel.isDisplayed();
    }

    public boolean isSuccessLabelDisplayed() {
        return successLabel.isDisplayed();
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
        waits.waitForElementToBeClickableAndClick(peopleAndDateSubsectionExpander);
        waits.waitForElementVisibility(alertAssignee);
        return alertStatus.getText().equals(map.get("status"))
                && alertAssignee.getText().equals(map.get("assignedTo"));
    }

    public void putNoteIntoAnalysisTextarea(String analysisNote) {
        waits.waitForElementVisibility(textareaAnalysisTab);
        textareaAnalysisTab.clear();
        textareaAnalysisTab.sendKeys(analysisNote);
    }

    public void putNoteIntoQaReviewTextArea(String analysisNote) {
        waits.waitForElementVisibility(qaReviewTextArea);
        qaReviewTextArea.clear();
        qaReviewTextArea.sendKeys(analysisNote);
    }

    public void saveAnalysisNote() {
        waits.waitForElementToBeClickableAndClick(saveButtonAnalysisTab);
    }

    public void performQaReview() {
        waits.waitForElementToBeClickableAndClick(qaPerformedButton);
    }

    public void switchToAnalysisTab() {
        waits.waitForElementToBeClickableAndClick(analysisTab);
    }

    public void switchToQAReviewTab() {
        waits.waitForElementToBeClickableAndClick(qaReviewTab);
    }

    public void goToAuditLogAndListActions() {
        waits.waitForElementToBeClickableAndClick(auditLogLink);
        waits.waitForElementVisibility(fromDateAudiLogInput);
        fromDateAudiLogInput.clear();
        fromDateAudiLogInput.sendKeys(new SimpleSupport().getDateString(
                Calendar.getInstance().getTime()));
        waits.waitForElementToBeClickableAndClick(searchAuditLogButton);
    }

    public boolean isActionCorrectlyVisibleInAuditLog(Map<String, String> data) throws Exception {
        List<WebElement> logRows = auditLogTable.findElements(
                By.xpath("tr[contains(@id, 'EIM_AlertAuditLogResultsrow')]"));
        if (logRows.isEmpty()) {
            throw new Exception("Exception: The log table contain no rows or couldn't find any!");
        }
        for (WebElement row : logRows) {
            if (rowContainsCorrectData(row, data)) {
                return true;
            }
        }
        return false;
    }

    private boolean rowContainsCorrectData(WebElement row, Map<String, String> expectedData) throws Exception {
        if (expectedData.isEmpty()) {
            throw new Exception("Exception: Expected Data is empty!");
        }
        waits.waitForElementVisibility(row);
        boolean rowIsCorrect = true;
        for (String key : expectedData.keySet()) {
            try {
                switch (key) {
                    case "Date":
                        rowIsCorrect = rowIsCorrect && row.findElement(
                                By.xpath("td[@class='cell_EIM_AuditActionDate' and contains(text(), '"
                                        + expectedData.get(key) + "')]"))
                                .isDisplayed();
                        break;
                    case "Action":
                        rowIsCorrect = rowIsCorrect && row.findElement(
                                By.xpath("td[@class='cell_EIM_AuditAction' and contains(text(), '"
                                        + expectedData.get(key) + "')]"))
                                .isDisplayed();
                        break;
                    case "Comment":
                        rowIsCorrect = rowIsCorrect && row.findElement(
                                By.xpath("td[@class='cell_EIM_AuditComment']/textarea[contains(text(), '"
                                        + expectedData.get(key) + "')]"))
                                .isDisplayed();
                        break;
                    case "PerformedBy":
                        rowIsCorrect = rowIsCorrect && row.findElement(
                                By.xpath("td[@class='cell_EIM_AuditPerformedBy' and contains(text(), '"
                                        + expectedData.get(key) + "')]"))
                                .isDisplayed();
                        break;
                    case "FromStatus":
                        rowIsCorrect = rowIsCorrect && row.findElement(
                                By.xpath("td[@class='cell_EIM_AuditFromStatus' and contains(text(), '"
                                        + expectedData.get(key) + "')]"))
                                .isDisplayed();
                        break;
                    case "ToStatus":
                        rowIsCorrect = rowIsCorrect && row.findElement(
                                By.xpath("td[@class='cell_EIM_AuditToStatus' and contains(text(), '"
                                        + expectedData.get(key) + "')]"))
                                .isDisplayed();
                        break;
                    case "Reason":
                        rowIsCorrect = rowIsCorrect && row.findElement(
                                By.xpath("td[@class='cell_EIM_AuditReason' and contains(text(), '"
                                        + expectedData.get(key) + "')]"))
                                .isDisplayed();
                        break;
                    default:
                        throw new Exception("Exception: Expected data field not recognised!"
                                + "\nAvailable fields are:"
                                + " Date, Action, Comment, PerformedBy, FromStatus, ToStatus, Reason");
                }
            } catch (NoSuchElementException e) {
                return false;
            }
        }
        return rowIsCorrect;
    }

    public String getAlertId() {
        try {
            return alertId.getText();
        } catch (Exception e) {
            waits.waitForElementToBeClickableAndClick(alertManagmentTab);
            waits.waitForElementVisibility(alertId);
            return alertId.getText();
        }
    }

    public String getCaseName() {
        try {
            return linkToCaseName.getText();
        } catch (Exception e) {
            waits.waitForElementToBeClickableAndClick(alertManagmentTab);
            waits.waitForElementVisibility(linkToCaseName);
            return linkToCaseName.getText();
        }
    }

    public void assignAlertToMe() {
        waits.waitForElementToBeClickableAndClick(assignToMeKeyActionButton);
        waits.waitForElementVisibility(successLabel);
    }

    public boolean verifyAlertProperties(Map<String, String> expectedData) throws Exception {
        if (utils.isElementPresent(alertManagmentTab)) {
            waits.waitForElementToBeClickableAndClick(alertManagmentTab);
        }
        boolean alertCorrect = true;
        for (String key : expectedData.keySet()) {
            switch (key.toLowerCase()) {
                case "status":
                    alertCorrect = alertCorrect && verifyAlertStatus(expectedData.get(key));
                    break;
                case "assigned to":
                    alertCorrect = alertCorrect && verifyAlertAssignee(expectedData.get(key));
                    break;
                case "type/sub-type":
                    alertCorrect = alertCorrect && verifyAlertTypeSubtype(expectedData.get(key));
                    break;
                default:
                    throw new Exception("Exception: Property not recognised!");
            }
        }
        return alertCorrect;
    }

    private boolean verifyAlertStatus(String expectedStatus) {
        waits.waitForElementVisibility(alertStatus);
        return alertStatus.getText().matches(expectedStatus);
    }

    private boolean verifyAlertAssignee(String expectedAssignee) {
        try {
            waits.waitForElementVisibility(alertAssignee, 1);
        } catch (Exception e) {
            waits.waitForElementToBeClickableAndClick(peopleAndDateSubsectionExpander);
        }
        waits.waitForElementVisibility(alertAssignee);
        return alertAssignee.getText().matches(expectedAssignee);
    }

    private boolean verifyAlertTypeSubtype(String expectedType) {
        waits.waitForElementVisibility(alertTypeSubtype);
        return alertTypeSubtype.getText().matches(expectedType);
    }

    public void clickCloseAlertKeyActionButton() {
        waits.waitForElementToBeClickableAndClick(closeAlertKeyActionButton);
    }

    public void clickEscalateAlertKeyActionButton() {
        waits.waitForElementToBeClickableAndClick(escalateAlertKeyActionButton);
    }

    public void clickLinkToNewCaseButton() {
        waits.waitForElementToBeClickableAndClick(linkToNewCaseButton);
    }

    public void returnToAlertDetailsPageFromAuditLog() {
        waits.waitForElementToBeClickableAndClick(linkToAlertDetailsPageFromAuditLog);
    }

    public void clickNewCaseNameLink() {
        waits.waitForElementToBeClickableAndClick(linkToCaseName);
    }

    public void clickLinkToExistingCaseButton() {
        waits.waitForElementToBeClickableAndClick(linkToExistingCaseButton);
    }
}
