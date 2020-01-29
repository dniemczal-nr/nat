package com.netreveal.pages.other;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.SimpleSupport;
import org.openqa.selenium.By;
import org.openqa.selenium.Keys;
import org.openqa.selenium.NoSuchElementException;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.Select;

import java.util.*;

public class CaseDetailsPage extends CommonNetRevealPage<CaseDetailsPage> {
    public static CaseDetailsPage initCaseDetailsPage() {
        return new CaseDetailsPage().get();
    }

    @FindBy(xpath = "//div[@class='success' and contains(text(),'CFG-20009')"
            + " and contains(text(), 'Workflow action completed')]")
    private WebElement successLabel;

    @FindBy(id = "EIM_CaseEntitiesRelatedAlertstab")
    private WebElement relatedAlertsTab;

    @FindBy(xpath = "//table[@id=\"EIM_CaseEntitiesRelatedAlerts_interactiveListTable\"]/tbody")
    private WebElement relatedAlertsTable;

    @FindBy(id = "EIM_CaseEntitiesAlertstab")
    private WebElement currentAlertsTab;

    @FindBy(xpath = "//table[@id=\"EIM_CaseEntitiesAlerts_interactiveListTable\"]/tbody")
    private WebElement currentAlertsTable;

    @FindBy(xpath = "//a[@class='fg-button ui-button ui-state-default next']")
    private WebElement currentAlertsTableNextButton;

    @FindBy(id = "AML_CaseDetails_v32__ORGANIZATION_UNIT")
    private WebElement organizationUnitDropDown;

    @FindBy(id = "F_EIM_u4eye_spanicon")
    private WebElement u4EyeActionButton;

    @FindBy(id = "AML__CaseDetails_CaseFlags")
    private WebElement caseFlagsSectionExpander;

    @FindBy(xpath = "//div[@id=\"AML_CaseDetails_v32__AML__CaseDetails_CaseFlags\"]"
            + "//tbody//span[contains(@class,'fieldspan_F_AML_PriorityFlag')]")
    private WebElement priorityFlagValue;

    @FindBy(xpath = "//span[contains(@class, 'Fiscal')]")
    private WebElement caseFiscalFlag;

    @FindBy(id = "popup_null__F_AML_PriorityFlag__F_EIM_CasePriorityFlagUpdatePopup")
    private WebElement priorityFlagChangePopUpLink;

    @FindBy(id = "F_EIM_CasePriorityFlagUpdatePopup__PRIORITY_FLAG")
    private WebElement priorityFlagDropdown;

    @FindBy(id = "F_EIM_CasePriorityFlagUpdatePopup__EIM_CustomerPersonalComment_1_3_1")
    private WebElement priorityFlagComment;

    @FindBy(id = "F_EIM_CasePriorityFlagUpdatePopupF_EIM_CasePriorityFlagSave10_spanicon")
    private WebElement priorityFlagSaveButton;

    @FindBy(xpath = "//div[@id=\"AML_CaseDetails_v32__AML__CaseDetails_CaseFlags\"]"
            + "//tbody//span[contains(@class,'fieldspan_F_AML_ComplexFlag')]")
    private WebElement complexFlagValue;

    @FindBy(id = "popup_null__F_AML_ComplexFlag__F_EIM_CaseComplexUpdatePopup")
    private WebElement complexFlagChangePopUpLink;

    @FindBy(id = "F_EIM_CaseComplexUpdatePopup__COMPLEX_FLAG")
    private WebElement complexFlagDropdown;

    @FindBy(id = "F_EIM_CaseComplexUpdatePopup__EIM_CustomerPersonalComment_1_6")
    private WebElement complexFlagComment;

    @FindBy(id = "F_EIM_CaseComplexUpdatePopupF_EIM_ComplexFlagSave10_spanicon")
    private WebElement complexFlagSaveButton;

    @FindBy(xpath = "//div[@id=\"AML_CaseDetails_v32__AML__CaseDetails_CaseFlags\"]"
            + "//tbody//span[contains(@class,'fieldspan_BGL_EIM_FiscalFlagResult')]")
    private WebElement fiscalFlagValue;

    @FindBy(id = "popup_null__BGL_EIM_FiscalFlagResult__BGL_EIM_CaseFiscalUpdatePopup")
    private WebElement fiscalFlagChangePopUpLink;

    @FindBy(id = "BGL_EIM_CaseFiscalUpdatePopup__FISCAL_FLAG")
    private WebElement fiscalFlagDropdown;

    @FindBy(id = "BGL_EIM_CaseFiscalUpdatePopup__EIM_CustomerPersonalComment")
    private WebElement fiscalFlagComment;

    @FindBy(id = "BGL_EIM_CaseFiscalUpdatePopupBGL_EIM_CaseFiscalFlagSave_Btn10_spanicon")
    private WebElement fiscalFlagSaveButton;

    @FindBy(xpath = "//div[@id=\"AML_CaseDetails_v32__AML__CaseDetails_CaseFlags\"]"
            + "//tbody//span[contains(@class,'fieldspan_F_AML_TF_Flag')]")
    private WebElement tfFlagValue;

    @FindBy(id = "popup_null__F_AML_TF_Flag__F_EIM_CaseTFFlagUpdatePopup")
    private WebElement tfFlagChangePopUpLink;

    @FindBy(id = "F_EIM_CaseTFFlagUpdatePopup__TF_FLAG")
    private WebElement tfFlagDropdown;

    @FindBy(id = "F_EIM_CaseTFFlagUpdatePopupF_EIM_TFFlagSave10_spanicon")
    private WebElement tfFlagSaveButton;

    @FindBy(id = "F_EIM_CaseTFFlagUpdatePopup__EIM_CustomerPersonalComment_1_1_1_1")
    private WebElement tfFlagComment;

    @FindBy(id = "EIM_ViewAssembleCaseInformationCaseDetailsEIM_CaseAuditLog_Update6_spanicon")
    private WebElement auditLogLink;

    @FindBy(id = "EIM_SearchAuditLog_1__EIM_SearchAuditLog_PerformedBetween_1__FROM")
    private WebElement fromDateAudiLogInput;

    @FindBy(id = "Search_spanicon")
    private WebElement searchAuditLogButton;

    @FindBy(xpath = "//table[@id=\"F_EIM_AuditLog_listTable\"]/tbody")
    private WebElement auditLogTable;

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

    @FindBy(xpath = "//span[contains(text(), 'SAR Sign Off')]")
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

    @FindBy(id = "EIM_CaseEntitiesAlerts_interactiveListTable_EIM_CaseEntitiesAlerts_AlertID_filterCell_0")
    private WebElement alertIdCurrentAlertsInputSearch;

    @FindBy(xpath = "//span[contains(text(), 'Assign to me')]")
    private WebElement assignToMeButton;

    @FindBy(id = "F_EIM_uFile_spanicon")
    private WebElement fileButton;

    @FindBy(xpath = "//span[contains(text(), 'Close')]")
    private WebElement closeButton;

    @FindBy(xpath = "//span[contains(text(), 'Rework')]")
    private WebElement reworkButton;

    @FindBy(id = "F_EIM_uInfoReceived_spanicon")
    private WebElement infoResultButton;

    @FindBy(id = "EIM_ViewAssembleCaseInformationCaseDetailsEIM_btnSummary0_spanicon")
    private WebElement caseDetailsReturnFromCaseAuditLogLink;

    @FindBy(id = "EIM_CaseEntitiesAlerts_interactiveListTable_processing")
    private WebElement processing;

    @FindBy(id = "load")
    private WebElement loadPage;

    @FindBy(xpath = "//span[contains(@class, 'fieldspan_BGL_EIM_BranchResult')]")
    private WebElement branch;

    @FindBy(xpath = "//span[contains(@class, 'pairRight fieldspan_F_AML_TF_Flag ')]")
    private WebElement caseTfFlag;

    @FindBy(id = "screenPopupContainer")
    private WebElement updateTfFlagPopup;

    @FindBy(id = "popup_null__F_AML_TF_Flag__F_EIM_CaseTFFlagUpdatePopup")
    private WebElement updateTfFlagPopupImage;

    @FindBy(id = "F_EIM_CaseTFFlagUpdatePopup__TF_FLAG")
    private WebElement tfFlagDropDown;

    @FindBy(id = "screenPopupContainer")
    private WebElement updateFiscalFlagPopup;

    @FindBy(id = "popup_null__F_AML_TF_Flag__F_EIM_CaseFiscalFlagUpdatePopup")
    private WebElement updateFiscalFlagPopupImage;

    @FindBy(id = "F_EIM_CaseFiscalFlagUpdatePopup__TF_FLAG")
    private WebElement fiscalFlagDropDown;

    @FindBy(id = "F_EIM_uAnalyse_spanicon")
    private WebElement analyseActionButton;

    @FindBy(id = "F_EIM_uSarSignOff_spanicon")
    private WebElement sarSignOffActionButton;

    @FindBy(id = "F_EIM_uFile_spanicon")
    private WebElement fileActionButton;

    @FindBy(xpath = "//span[contains(@id,'F_EIM_uRework') and contains(@id,'_spanicon')]")
    private WebElement reworkActionButton;

    @FindBy(id = "F_EIM_uDecline_spanicon")
    private  WebElement declineActionButton;

    public boolean isOrgUnitOptionPresent(String option) {
        try {
            new Select(organizationUnitDropDown).selectByVisibleText(option);
            return true;
        } catch (Exception e) {
            return false;
        }
    }

    public void selectTheFirstRelatedAlert() throws Exception {
        waits.waitForElementToBeClickableAndClick(relatedAlertsTab);
        waits.waitForElementVisibility(
                relatedAlertsTable);
        List<WebElement> relatedAlerts = relatedAlertsTable.findElements(
                By.xpath("//td[contains(@class,'ALERT_IDENTIFIER')]/a"));
        if (relatedAlerts.isEmpty()) {
            throw new Exception("List of Related Alerts contains no rows!");
        }
        waits.waitForElementToBeClickableAndClick(relatedAlerts.get(0));
    }

    public void selectTheFirstCurrentAlert() throws Exception {
        waits.waitForElementToBeClickableAndClick(currentAlertsTab);
        waits.waitForElementVisibility(currentAlertsTable);
        List<WebElement> currentAlerts = currentAlertsTable.findElements(
                By.xpath(".//td[contains(@class,'ALERT_IDENTIFIER')]/a"));
        if (currentAlerts.isEmpty()) {
            throw new Exception("List of Current Alerts contains no rows!");
        }
        waits.waitForElementToBeClickableAndClick(currentAlerts.get(0));
    }

    public void click4EyeActionButton() {
        waits.waitForElementToBeClickableAndClick(u4EyeActionButton);
    }

    public boolean isPriorityFlagChangeAvailable() {
        try {
            waits.waitForElementVisibility(priorityFlagValue, 1);
        } catch (Exception e) {
            waits.waitForElementToBeClickableAndClick(caseFlagsSectionExpander);
            waits.waitForElementVisibility(priorityFlagValue, 5);
        }
        try {
            return priorityFlagChangePopUpLink.isDisplayed();
        } catch (Exception e) {
            return false;
        }
    }

    public void changePriorityFlagTo(boolean flag) {
        try {
            waits.waitForElementVisibility(priorityFlagChangePopUpLink, 1);
            priorityFlagChangePopUpLink.click();
        } catch (Exception e) {
            waits.waitForElementToBeClickableAndClick(caseFlagsSectionExpander);
            waits.waitForElementToBeClickableAndClick(priorityFlagChangePopUpLink);
        }
        waits.waitForElementVisibility(priorityFlagDropdown);
        waits.waitForElementVisibility(priorityFlagComment);
        if (flag) {
            utils.selectElementByVisibleText(priorityFlagDropdown, "Yes");
        } else {
            utils.selectElementByVisibleText(priorityFlagDropdown, "No");
        }
        priorityFlagComment.sendKeys("AutoTest");
        waits.waitForElementToBeClickableAndClick(priorityFlagSaveButton);
    }

    public void changeTfFlagTo(boolean flag) {
        try {
            waits.waitForElementVisibility(tfFlagChangePopUpLink, 1);
            tfFlagChangePopUpLink.click();
        } catch (Exception e) {
            waits.waitForElementToBeClickableAndClick(caseFlagsSectionExpander);
            waits.waitForElementToBeClickableAndClick(tfFlagChangePopUpLink);
        }
        waits.waitForElementVisibility(tfFlagDropdown);
        waits.waitForElementVisibility(tfFlagComment);
        if (flag) {
            utils.selectElementByVisibleText(tfFlagDropdown, "Yes");
        } else {
            utils.selectElementByVisibleText(tfFlagDropdown, "No");
        }
        tfFlagComment.sendKeys("AutoTest");
        waits.waitForElementToBeClickableAndClick(tfFlagSaveButton);
    }

    public boolean isSuccessLabelVisible() {
        waits.waitForElementVisibility(successLabel);
        return successLabel.isDisplayed();
    }

    private boolean rowContainsCorrectData(WebElement row, Map<String, String> expectedData) throws Exception {
        if (expectedData.isEmpty()) {
            throw new Exception("Exception: Expected Data is empty!");
        }
        waits.waitForElementVisibility(row);
        boolean rowIsCorrect = true;
        List<String> dataFields = Arrays
                .asList("Date", "Action", "Comment", "PerformedBy", "FromStatus", "ToStatus", "Reason");
        for (String key : expectedData.keySet()) {
            if (!dataFields.contains(key)) {
                throw new Exception("Exception: Expected data field not recognised!"
                        + "\nAvailable fields are:\n"
                        + Arrays.toString(dataFields.toArray()));
            }
            try {
                if (key.equals("Comment")) {
                    rowIsCorrect = rowIsCorrect && row.findElement(
                            By.xpath("td[@class='cell_EIM_AuditLog_CommentText']/textarea[contains(text(), '"
                                    + expectedData.get(key) + "')]"))
                            .isDisplayed();
                } else {
                    rowIsCorrect = rowIsCorrect && row.findElement(
                            By.xpath("td[@class='cell_EIM_AuditLog_" + key + "' and contains(text(), '"
                                    + expectedData.get(key) + "')]"))
                            .isDisplayed();
                }
            } catch (NoSuchElementException e) {
                return false;
            }
        }
        return rowIsCorrect;
    }

    /**
     * method that complete/update sections on CaseDetailsPages
     *
     * @param sectionName Description Webelement on homepage
     */
    public String iAmOnCaseDetailsPageAndICompleteSection(String sectionName, String note) {
        waits.waitForElementVisibility(caseDetailsPageScreen);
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
                    String noteBeforeUpdate = getInvestigationNote();
                    while (noteBeforeUpdate.equals(note)) {
                        investigationTextArea.clear();
                        System.out.println(investigationTextArea.getText());
                        investigationTextArea.sendKeys(note + " updated");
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
                    String noteBeforeUpdate = getSarNote();
                    while (noteBeforeUpdate.equals(note)) {
                        sarNarrativeTextArea.clear();
                        sarNarrativeTextArea.sendKeys(note + " updated");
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


    public String iAmOnCaseDetailsPageAndICompleteSectionUsingMultilineString(String sectionName) {
        waits.waitForElementVisibility(caseDetailsPageScreen);
        String note = "";
        switch (sectionName.toLowerCase()) {
            case "sar":
                waits.waitForElementToBeClickableAndClick(sarNarrativeSectionButton);
                waits.waitForElementVisibility(sarNarrativeTextArea);
                String text = sectionName + "\ntest narrative\n-------------";
                text = text.replace("\n", Keys.chord(Keys.SHIFT, Keys.ENTER));
                sarNarrativeTextArea.sendKeys(text);
                waits.waitForElementToBeClickableAndClick(sarSaveButton);
                waits.waitForElementVisibility(successLabel);
                note = getSarNote();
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
            case "analyse":
                waits.waitForElementToBeClickableAndClick(analyseActionButton);
                break;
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
            case "rework":
                waits.waitForElementToBeClickableAndClick(reworkButton);
                break;
            case "info result":
                waits.waitForElementToBeClickableAndClick(infoResultButton);
                break;
            case "decline":
                waits.waitForElementToBeClickableAndClick(declineActionButton);
                break;
            default:
                break;
        }
    }

    /**
     * method that verify Case Properties
     *
     * @param expectedData describe property and property value
     */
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
                case "fiscal flag":
                    if (expectedData.get(key).toLowerCase().equals("empty")) {
                        caseCorrect = caseCorrect && utils.isElementPresent(fiscalFlagValue);
                    } else {
                        caseCorrect = caseCorrect && verifyFiscalFlag(expectedData.get(key));
                    }
                    break;
                default:
                    throw new Exception("Exception: Property not recognised!");
            }
        }
        return caseCorrect;
    }

    /**
     * method that collect from Linked Alerts from Current Alerts Table one of properties
     */
    public ArrayList<String> collectLinkedAlertsPropertyOnCaseDetailsPage(String propertyColumnClassName) {
        waits.waitForElementVisibility(caseDetailsPageScreen);
        waits.waitForElementToBeClickableAndClick(caseDetailsReturnFromCaseAuditLogLink);
        waits.waitForElementInvisibility(processing,1000);
        waits.waitForElementVisibility(caseDetailsPageScreen);
        waits.waitForElementVisibility(currentAlertsTable);
        ArrayList<String> linkedAlertsPropertyList = new ArrayList<>();
        int numberOfAlertsOnPage = currentAlertsTable.findElements(
                By.xpath("//td[@class='" + propertyColumnClassName + "']")).size();
        for (int i = 0; i < numberOfAlertsOnPage; i++) {
            linkedAlertsPropertyList.add(currentAlertsTable.findElement(
                    By.xpath("(//td[@class='" + propertyColumnClassName + "'])[" + (i + 1) + "]")).getText());
        }
        while (utils.isElementPresent(currentAlertsTableNextButton)) {
            waits.waitForElementToBeClickableAndClick(currentAlertsTableNextButton);
            waits.waitForElementInvisibility(processing,1000);
            waits.waitForElementVisibility(currentAlertsTable);
            numberOfAlertsOnPage = currentAlertsTable.findElements(
                    By.xpath("//td[@class='" + propertyColumnClassName + "']")).size();
            for (int i = 0; i < numberOfAlertsOnPage; i++) {
                linkedAlertsPropertyList.add(currentAlertsTable.findElement(
                        By.xpath("(//td[@class='" + propertyColumnClassName + "'])[" + (i + 1) + "]")).getText());
            }
        }
        return linkedAlertsPropertyList;
    }

    /**
     * method that check from Linked Alerts from Current Alerts Table one of properties
     *
     * @param expectedData Alert Property Description
     */
    public boolean verifyLinkedAlertsPropertiesOnCaseDetailsPage(Map<String, String> expectedData) throws Exception {
        boolean alertCorrect = true;
        String propertyColumnClassName;
        ArrayList<String> propertyList = new ArrayList<>();
        HashSet<String> uniqueSet = new HashSet<String>();
        for (String key : expectedData.keySet()) {
            switch (key.toLowerCase()) {
                case "status":
                    propertyColumnClassName = " STATUS_RESOURCE_KEY";
                    break;
                case "assigned to":
                    propertyColumnClassName = " ASSIGNED_TO";
                    break;
                case "type/sub-type":
                    propertyColumnClassName = " DOMAIN_CODE";
                    break;
                default:
                    throw new Exception("Exception: Property not recognised!");
            }
            propertyList = collectLinkedAlertsPropertyOnCaseDetailsPage(propertyColumnClassName);
            uniqueSet.clear();
            uniqueSet.addAll(propertyList);
            System.out.println(uniqueSet);
            if (!(uniqueSet.size() == 1 && uniqueSet.contains(expectedData.get(key)))) {
                alertCorrect = alertCorrect && false;
            }
        }
        return alertCorrect;
    }

    private boolean verifyCaseStatus(String expectedStatus) {
        waits.waitForElementVisibility(caseStatus);
        System.out.println(caseStatus.getText().trim());
        return caseStatus.getText().trim().matches(expectedStatus);
    }

    private boolean verifyCaseAssignee(String expectedStatus) {
        try {
            waits.waitForElementVisibility(caseAssignee, 1);
        } catch (Exception e) {
            waits.waitForElementToBeClickableAndClick(caseManagementExpander);
        }
        waits.waitForElementVisibility(caseStatus);
        System.out.println(caseAssignee.getText().trim());
        return caseAssignee.getText().trim().matches(expectedStatus);
    }

    private boolean verifyCaseTypeSubtype(String expectedType) {
        waits.waitForElementVisibility(caseTypeSubtype);
        System.out.println(caseTypeSubtype.getText().trim());
        return caseTypeSubtype.getText().trim().matches(expectedType);
    }

    private boolean verifyCasePriority(String expectedType) {
        waits.waitForElementVisibility(casePriority);
        return casePriority.getText().trim().matches(expectedType);
    }

    private boolean verifyFiscalFlag(String expectedStatus) {
        try {
            waits.waitForElementVisibility(caseFiscalFlag, 1);
        } catch (Exception e) {
            waits.waitForElementToBeClickableAndClick(caseFlagsSectionExpander);
        }
        waits.waitForElementVisibility(caseFiscalFlag);
        return caseFiscalFlag.getText().trim().matches(expectedStatus);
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
        waits.waitForElementVisibility(auditLogLink);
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

    public void editProperties(Map<String, String> elements) throws Exception {
        for (String key : elements.keySet()) {
            switch (key.toLowerCase()) {
                case "tf flag":
                    changeTfFlag(elements.get(key));
                    break;
                case "fiscal flag":
                    changeTfFlag(elements.get(key));
                    break;
                default:
                    throw new Exception("Exception: Element not recognised!");
            }
        }
    }

    private void changeTfFlag(String value) {
        try {
            waits.waitForElementVisibility(caseTfFlag, 1);
        } catch (Exception e) {
            waits.waitForElementToBeClickableAndClick(caseFlagsSectionExpander);
        }
        waits.waitForElementVisibility(caseTfFlag);
        waits.waitForElementToBeClickableAndClick(updateTfFlagPopupImage);
        waits.waitForElementVisibility(updateTfFlagPopup);
        utils.selectElementByVisibleText(tfFlagDropDown, value);
        waits.waitForElementToBeClickableAndClick(tfFlagSaveButton);
    }

    private void changeFiscalFlag(String value) {
        try {
            waits.waitForElementVisibility(caseFiscalFlag, 1);
        } catch (Exception e) {
            waits.waitForElementToBeClickableAndClick(caseFlagsSectionExpander);
        }
        waits.waitForElementVisibility(caseFiscalFlag);
        waits.waitForElementToBeClickableAndClick(updateFiscalFlagPopupImage);
        waits.waitForElementVisibility(updateFiscalFlagPopup);
        utils.selectElementByVisibleText(fiscalFlagDropDown, value);
        waits.waitForElementToBeClickableAndClick(fiscalFlagSaveButton);
    }

    public boolean isCaseAndAlertBranchEqual(String alertBranch) {
        return alertBranch.equals(getCaseBranch());
    }

    //todo return statement
    private String getCaseBranch() {
        return null;
    }

    public boolean isAlertVisibleOnCurrentAlertsTab(String alertId) {
        waits.waitForElementToBeClickableAndClick(currentAlertsTab);
        waits.waitForElementVisibility(alertIdCurrentAlertsInputSearch);
        alertIdCurrentAlertsInputSearch.sendKeys(alertId);
        waits.waitForElementInvisibility(processing);
        waits.waitForElementVisibility(alertIdCasesTabBody);
        try {
            return alertIdCasesTabBody.findElement(By.linkText(alertId)).isDisplayed();
        } catch (Exception e) {
            return false;
        }
    }

    public void clickAssignToMeActionButton() {
        waits.waitForElementToBeClickableAndClick(assignToMeButton);
    }

    private void waitForFlagVisibility(WebElement flag) {
        try {
            waits.waitForElementVisibility(flag, 1);
        } catch (Exception e) {
            waits.waitForElementToBeClickableAndClick(caseFlagsSectionExpander);
            waits.waitForElementVisibility(flag);
        }
    }

    public String getPriorityFlagValue() {
        waitForFlagVisibility(priorityFlagValue);
        return priorityFlagValue.getText();
    }

    public String getTfFlagValue() {
        waitForFlagVisibility(tfFlagValue);
        return tfFlagValue.getText();
    }

    public boolean isTfFlagChangeAvailable() {
        waitForFlagVisibility(tfFlagValue);
        try {
            return tfFlagChangePopUpLink.isDisplayed();
        } catch (Exception e) {
            return false;
        }
    }

    public boolean isComplexFlagChangeAvailable() {
        waitForFlagVisibility(complexFlagValue);
        try {
            return complexFlagChangePopUpLink.isDisplayed();
        } catch (Exception e) {
            return false;
        }
    }

    public void changeComplexFlagTo(boolean flag) {
        try {
            waits.waitForElementVisibility(complexFlagChangePopUpLink, 3);
            complexFlagChangePopUpLink.click();
        } catch (Exception e) {
            waits.waitForElementToBeClickableAndClick(caseFlagsSectionExpander);
            waits.waitForElementToBeClickableAndClick(complexFlagChangePopUpLink);
        }
        waits.waitForElementVisibility(complexFlagDropdown);
        waits.waitForElementVisibility(complexFlagComment);
        if (flag) {
            utils.selectElementByVisibleText(complexFlagDropdown, "Yes");
        } else {
            utils.selectElementByVisibleText(complexFlagDropdown, "No");
        }
        complexFlagComment.sendKeys("AutoTest");
        waits.waitForElementToBeClickableAndClick(complexFlagSaveButton);
    }

    public String getComplexFlagValue() {
        try {
            waits.waitForElementVisibility(complexFlagValue, 1);
        } catch (Exception e) {
            waits.waitForElementToBeClickableAndClick(caseFlagsSectionExpander);
            waits.waitForElementVisibility(complexFlagValue);
        }
        return complexFlagValue.getText();
    }

    public void changeFiscalFlagTo(boolean flag) {
        try {
            waits.waitForElementVisibility(fiscalFlagChangePopUpLink, 1);
            fiscalFlagChangePopUpLink.click();
        } catch (Exception e) {
            waits.waitForElementToBeClickableAndClick(caseFlagsSectionExpander);
            waits.waitForElementToBeClickableAndClick(fiscalFlagChangePopUpLink);
        }
        waits.waitForElementVisibility(fiscalFlagDropdown);
        waits.waitForElementVisibility(fiscalFlagComment);
        if (flag) {
            utils.selectElementByVisibleText(fiscalFlagDropdown, "Yes");
        } else {
            utils.selectElementByVisibleText(fiscalFlagDropdown, "Empty");
        }
        fiscalFlagComment.sendKeys("AutoTest");
        waits.waitForElementToBeClickableAndClick(fiscalFlagSaveButton);
    }

    public String getFiscalFlagValue() {
        try {
            waits.waitForElementVisibility(fiscalFlagValue, 1);
        } catch (Exception e) {
            waits.waitForElementToBeClickableAndClick(caseFlagsSectionExpander);
            waits.waitForElementVisibility(fiscalFlagValue);
        }
        return fiscalFlagValue.getText().trim();
    }

    public boolean isFiscalFlagChangeAvailable() {
        try {
            waits.waitForElementVisibility(complexFlagValue, 1); //fiscal does not exist when 'NO'
        } catch (Exception e) {
            waits.waitForElementToBeClickableAndClick(caseFlagsSectionExpander);
            waits.waitForElementVisibility(complexFlagValue, 5);
        }
        try {
            return fiscalFlagChangePopUpLink.isDisplayed();
        } catch (Exception e) {
            return false;
        }
    }

    public String getBranch() {
        try {
            waits.waitForElementVisibility(branch, 2);
        } catch (Exception e) {
            waits.waitForElementToBeClickableAndClick(caseFlagsSectionExpander);
        }
        waits.waitForElementVisibility(branch, 10);
        return branch.getText();
    }

    public void clickAnalyseActionButton() {
        waits.waitForElementToBeClickableAndClick(analyseActionButton);
    }

    public void clickRequestForInfoActionButton() {
        waits.waitForElementToBeClickableAndClick(requestForInfoButton);
    }

    public void clickSarSignOffActionButton() {
        waits.waitForElementToBeClickableAndClick(sarSignOffActionButton);
    }

    public void clickFileActionButton() {
        waits.waitForElementToBeClickableAndClick(fileActionButton);
    }

    public void clickReworkActionButton() {
        waits.waitForElementToBeClickableAndClick(reworkActionButton);
    }

    public void clickDeclineActionButton() {
        waits.waitForElementToBeClickableAndClick(declineActionButton);
    }
}