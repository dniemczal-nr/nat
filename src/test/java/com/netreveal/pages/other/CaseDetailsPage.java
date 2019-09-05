package com.netreveal.pages.other;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.SimpleSupport;
import org.openqa.selenium.By;
import org.openqa.selenium.NoSuchElementException;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.Select;

import java.util.Calendar;
import java.util.List;
import java.util.Map;

public class CaseDetailsPage extends CommonNetRevealPage<CaseDetailsPage> {
    public static CaseDetailsPage initCaseDetailsPage() {
        return new CaseDetailsPage().get();
    }

    @FindBy(xpath = "//div[@class='success' and contains(text(),'CFG-20009')"
            + " and contains(text(), 'Workflow action completed')]")
    private WebElement successLabel;

    @FindBy(id = "AML_CaseDetails_v32__ORGANIZATION_UNIT")
    private WebElement organizationUnitDropDown;

    @FindBy(xpath = "//table[@data-screen-name=\"AML__iCaseDetails_v32\"]")
    private WebElement caseDetailsPageScreen;

    @FindBy(id = "EIM_Narrative_3tab")
    private WebElement investigationSectionButton;

    @FindBy(id = "EIM_NarrativeSARtab")
    private WebElement sarNarrativeSectionButton;

    @FindBy(id = "EIM_Narrative_3__EIM_CaseNarrative_2")
    private WebElement investigationTextArea;

    @FindBy(id = "EIM_NarrativeSAR__EIM_CaseSARNarrative_3")
    private WebElement sarNarrativeTextArea;

    @FindBy(id = "EIM_Narrative_3EIM_UpdateNarrative10")
    private WebElement investigationSaveButton;

    @FindBy(id = "EIM_NarrativeSAREIM_UpdateSARNarrative1_spanicon")
    private WebElement sarSaveButton;

    @FindBy(id = "F_EIM_uSarSignOff_spanicon")
    private WebElement sarSignOffButton;

    @FindBy(id = "F_EIM_u4eye_spanicon")
    private WebElement forEyeButton;

    @FindBy(id = "F_EIM_uRequestForInfo_spanicon")
    private WebElement requestForInfoButton;

    @FindBy(xpath = "//span[contains(@class, 'pairRight fieldspan_AML__TypeSubType_RO_v32 ')]")
    private WebElement caseTypeSubtype;

    @FindBy(xpath = "//span[contains(@class, 'pairRight fieldspan_AML__Priority_WithStyle_RO_v32  ')]")
    private WebElement casePriority;

    @FindBy(xpath = "//a[@id=\"AML__CaseDetails_CaseManagement_RO_v32\"]/img")
    private WebElement caseManagementExpander;

    @FindBy(xpath = "//span[contains(@class, 'pairRight fieldspan_AML__CaseDetails_Status ')]")
    private WebElement caseStatus;

    @FindBy(xpath = "//span[contains(@class, 'pairRight fieldspan_AML__AssignedTo_RO_v32 ')]")
    private WebElement caseAssignee;

    @FindBy(xpath = "//table[@id=\"EIM_CaseEntitiesAlerts_interactiveListTable\"]/tbody")
    private WebElement alertIdCasesTabBody;

    @FindBy(id = "EIM_CaseEntitiesAlerts_interactiveListTable_EIM_CaseEntitiesAlerts_AlertID_filterCell_0")
    private WebElement alertIdSarReviewCasesInputSearch;

    @FindBy(id = "EIM_ViewAssembleCaseInformationCaseDetailsEIM_CaseAuditLog_Update6_spanicon")
    private WebElement auditLogLink;

    @FindBy(xpath = "//span[contains(text(), 'Assign to me')]")
    private WebElement assignToMeButton;

    @FindBy(id = "F_EIM_uFile_spanicon")
    private WebElement fileButton;

    @FindBy(xpath = "//span[contains(text(), 'Close')]")
    private WebElement closeButton;

    // EIM_Case_AuditLog ----------------------------------------------------------------------------------------------

    @FindBy(id = "EIM_SearchAuditLog_1__EIM_SearchAuditLog_PerformedBetween_1__FROM")
    private WebElement fromDateAudiLogInput;

    @FindBy(id = "Search_spanicon")
    private WebElement searchAuditLogButton;

    @FindBy(xpath = "//table[@id=\"F_EIM_AuditLog_listTable\"]/tbody")
    private WebElement auditLogTable;

    @FindBy(id = "EIM_ViewAssembleCaseInformationCaseDetailsEIM_btnSummary0_spanicon")
    private WebElement caseDetailsReturnFromCaseAuditLogLink;

    public boolean isOrgUnitOptionPresent(String option) {
        try {
            new Select(organizationUnitDropDown).selectByVisibleText(option);
            return true;
        } catch (Exception e) {
            return false;
        }
    }

    /**
     * method that complete/update sections on CaseDetailsPages
     *
     * @param sectionName Description Webelement on homepage
     */
    public String iAmOnCaseDetailsPageAndICompleteSection(String sectionName) {
        waits.waitForElementVisibility(caseDetailsPageScreen);
        String note = "";
        switch (sectionName.toLowerCase()) {
            case "investigation":
                waits.waitForElementToBeClickableAndClick(investigationSectionButton);
                waits.waitForElementVisibility(investigationTextArea);
                if (investigationTextArea.getText().isEmpty()) {
                    investigationTextArea.sendKeys(sectionName + " test narrative");
                    waits.waitForElementToBeClickableAndClick(investigationSaveButton);
                    waits.waitForElementVisibility(successLabel);
                    note = getInvestigationNote();
                } else {
                    while (!note.equals(sectionName + " test narrative updated")) {
                        investigationTextArea.clear();
                        investigationTextArea.sendKeys(sectionName + " test narrative updated");
                        waits.waitForElementToBeClickableAndClick(investigationSaveButton);
                        waits.waitForElementVisibility(successLabel);
                        note = getInvestigationNote();
                    }
                }
                break;
            case "sar":
                waits.waitForElementToBeClickableAndClick(sarNarrativeSectionButton);
                waits.waitForElementVisibility(sarNarrativeTextArea);
                if (sarNarrativeTextArea.getText().isEmpty()) {
                    sarNarrativeTextArea.sendKeys(sectionName + " test narrative");
                    waits.waitForElementToBeClickableAndClick(sarSaveButton);
                    waits.waitForElementVisibility(successLabel);
                    note = getSarNote();
                } else {
                    while (!note.equals(sectionName + " test narrative updated")) {
                        sarNarrativeTextArea.clear();
                        sarNarrativeTextArea.sendKeys(sectionName + " test narrative updated");
                        waits.waitForElementToBeClickableAndClick(sarSaveButton);
                        waits.waitForElementVisibility(successLabel);
                        note = getSarNote();
                    }
                }
                break;
            default:
                note = "";
                break;
        }
        return note;
    }

    /**
     * method that select buttons on CaseDetailsPages
     *
     * @param buttonName Description button Webelement on homepage
     */
    public void iAmOnCaseDetailsPageAndSelectButton(String buttonName) {
        waits.waitForElementVisibility(caseDetailsPageScreen);
        switch (buttonName.toLowerCase()) {
            case "sar sign off":
                waits.waitForElementToBeClickableAndClick(sarSignOffButton);
                break;
            case "4 eye":
                waits.waitForElementToBeClickableAndClick(forEyeButton);
                break;
            case "request for info":
                waits.waitForElementToBeClickableAndClick(requestForInfoButton);
                break;
            case "assign to me":
                waits.waitForElementToBeClickableAndClick(assignToMeButton);
                break;
            case "file":
                waits.waitForElementToBeClickableAndClick(fileButton);
                break;
            case "close":
                waits.waitForElementToBeClickableAndClick(closeButton);
                break;
            default:
                break;
        }
    }

    public boolean verifyCaseProperties(Map<String, String> expectedData) throws Exception {
        boolean caseCorrect = true;
        for (String key : expectedData.keySet()) {
            switch (key.toLowerCase()) {
                case "status":
                    caseCorrect = caseCorrect && verifyCaseStatus(expectedData.get(key));
                    break;
                case "assigned to":
                    caseCorrect = caseCorrect && verifyCaseAssignee(expectedData.get(key));
                    break;
                case "type/sub-type":
                    caseCorrect = caseCorrect && verifyCaseTypeSubtype(expectedData.get(key));
                    break;
                case "priority":
                    caseCorrect = caseCorrect && verifyCasePriority(expectedData.get(key));
                    break;
                default:
                    throw new Exception("Exception: Property not recognised!");
            }
        }
        return caseCorrect;
    }

    private boolean verifyCaseStatus(String expectedStatus) {
        waits.waitForElementVisibility(caseStatus);
        return caseStatus.getText().matches(expectedStatus);
    }

    private boolean verifyCaseAssignee(String expectedStatus) {
        try {
            waits.waitForElementVisibility(caseAssignee, 1);
        } catch (Exception e) {
            waits.waitForElementToBeClickableAndClick(caseManagementExpander);
        }
        waits.waitForElementVisibility(caseStatus);
        return caseAssignee.getText().matches(expectedStatus);
    }

    private boolean verifyCaseTypeSubtype(String expectedType) {
        waits.waitForElementVisibility(caseTypeSubtype);
        return caseTypeSubtype.getText().matches(expectedType);
    }

    private boolean verifyCasePriority(String expectedType) {
        waits.waitForElementVisibility(casePriority);
        return casePriority.getText().matches(expectedType);
    }

    public void iSelectTheAlertFromCurrentAlertsSectionOnCaseDetailsPage(String alertId) {
        waits.waitForElementVisibility(alertIdSarReviewCasesInputSearch);
        alertIdSarReviewCasesInputSearch.clear();
        alertIdSarReviewCasesInputSearch.sendKeys(alertId);
        waits.waitForElementVisibility(alertIdCasesTabBody);
        waits.waitForElementToBeClickableAndClick(alertIdCasesTabBody.findElement(
                By.xpath("tr/td/a[contains(text(),'" + alertId + "')]")));
    }

    public void goToAuditLogAndListActions() {
        waits.waitForElementToBeClickableAndClick(auditLogLink);
        waits.waitForElementVisibility(fromDateAudiLogInput);
        fromDateAudiLogInput.clear();
        fromDateAudiLogInput.sendKeys(new SimpleSupport()
                .getDateString(Calendar.getInstance().getTime()));
        waits.waitForElementToBeClickableAndClick(searchAuditLogButton);
    }

    public boolean isActionCorrectlyVisibleInAuditLog(Map<String, String> data) throws Exception {
        List<WebElement> logRows = auditLogTable.findElements(
                By.xpath("tr[contains(@id, 'EIM_AuditLogrow')]"));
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
                                By.xpath("td[@class='cell_EIM_AuditLog_Date' and contains(text(), '"
                                        + expectedData.get(key) + "')]"))
                                .isDisplayed();
                        break;
                    case "Action":
                        rowIsCorrect = rowIsCorrect && row.findElement(
                                By.xpath("td[@class='cell_EIM_AuditLog_Action' and contains(text(), '"
                                        + expectedData.get(key) + "')]"))
                                .isDisplayed();
                        break;
                    case "Comment":
                        rowIsCorrect = rowIsCorrect && row.findElement(
                                By.xpath("td[@class='cell_EIM_AuditLog_CommentText']/textarea[contains(text(), '"
                                        + expectedData.get(key) + "')]"))
                                .isDisplayed();
                        break;
                    case "PerformedBy":
                        rowIsCorrect = rowIsCorrect && row.findElement(
                                By.xpath("td[@class='cell_EIM_AuditLog_PerformedBy' and contains(text(), '"
                                        + expectedData.get(key) + "')]"))
                                .isDisplayed();
                        break;
                    case "FromStatus":
                        rowIsCorrect = rowIsCorrect && row.findElement(
                                By.xpath("td[@class='cell_EIM_AuditLog_FromStatus' and contains(text(), '"
                                        + expectedData.get(key) + "')]"))
                                .isDisplayed();
                        break;
                    case "ToStatus":
                        rowIsCorrect = rowIsCorrect && row.findElement(
                                By.xpath("td[@class='cell_EIM_AuditLog_ToStatus' and contains(text(), '"
                                        + expectedData.get(key) + "')]"))
                                .isDisplayed();
                        break;
                    case "Reason":
                        rowIsCorrect = rowIsCorrect && row.findElement(
                                By.xpath("td[@class='cell_EIM_AuditLog_Reason' and contains(text(), '"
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

    public void returnFromAuditLogToCaseDetailsPage() {
        waits.waitForElementToBeClickableAndClick(caseDetailsReturnFromCaseAuditLogLink);
    }

    public String getInvestigationNote() {
        return investigationTextArea.getText();
    }

    public String getSarNote() {
        return sarNarrativeTextArea.getText();
    }

    public boolean isInvestigationNotesMatches(String investigationNote) {
        waits.waitForElementToBeClickableAndClick(investigationSectionButton);
        waits.waitForElementVisibility(investigationTextArea);
        return investigationNote.matches(getInvestigationNote());
    }

    public boolean isSarNotesMatches(String sarNote) {
        waits.waitForElementToBeClickableAndClick(sarNarrativeSectionButton);
        waits.waitForElementVisibility(sarNarrativeTextArea);
        return sarNote.matches(getSarNote());
    }
}