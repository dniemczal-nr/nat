package com.netreveal.pages;

import com.netreveal.support.SimpleSupport;
import org.openqa.selenium.*;
import org.openqa.selenium.NoSuchElementException;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.Select;

import java.util.*;

public class AlertDetailsManualPage extends CommonNetRevealPage<AlertDetailsManualPage> {
    public static AlertDetailsManualPage initAlertDetailsManualPage() {
        return new AlertDetailsManualPage().get();
    }

    // AML__iAlertDetails_Manual_v32 -----------------------------------------------------------------------------------
    @FindBy(xpath = "//div[@class='warning' and contains(text(),'EPF-00001')"
            + " and contains(text(), 'You need to be assigned to alert in order to perform this action')]")
    private WebElement alertEditionWarningLabel;

    @FindBy(xpath = "//div[@class='success' and contains(text(),'CFG-20009')"
            + " and contains(text(), 'Workflow action completed')]")
    private WebElement successLabel;

    @FindBy(xpath = "//span[contains(@class, 'pairRight fieldspan_AML__AlertIdentifier_RO_v32')]")
    private WebElement alertId;

    @FindBy(xpath = "//span[contains(@class, 'pairRight fieldspan_AML__TypeSubType_RO_v32')]")
    private WebElement alertTypeSubtype;

    @FindBy(xpath = "//span[contains(@class, 'pairRight fieldspan_AML__Priority_WithStyle_RO_v32 ')]")
    private WebElement alertPriority;

    @FindBy(xpath = "//span[contains(@class, 'pairRight fieldspan_AML__OrgUnit_RO_v32 ')]"
            + "| //span/select[contains(@id, 'ORGUNIT_ID')]/option[contains(@selected,'selected')]")
    private WebElement alertOrgUnit;

    @FindBy(id = "AML__ManualAlertDetails_v32__ORGUNIT_ID")
    private WebElement organizationUnitDropDown;

    @FindBy(xpath = "//span[contains(@class, 'pairRight fieldspan_AML__Status_RO_v32')]")
    private WebElement alertStatus;

    @FindBy(xpath = "//a[contains(@id,'PeopleAndDate')]")
    private WebElement peopleAndDateSubsectionExpander;

    @FindBy(xpath = "//a[contains(@id,'FlagsAndTypes')]")
    private WebElement flagsAndTypesSubsectionExpander;

    @FindBy(xpath = "//a[contains(@id,'Case_Flags')]")
    private WebElement caseFlagssSubsectionExpander;

    @FindBy(xpath = "//a[contains(@id,'PeopleAndDate')]/img[contains(@src,'plus.gif')]")
    private WebElement peopleAndDateSubsectionPlus;

    @FindBy(xpath = "//a[contains(@id,'FlagsAndTypes')]/img[contains(@src,'plus.gif')]")
    private WebElement flagsAndTypesSubsectionPlus;

    @FindBy(xpath = "//a[contains(@id,'Case_Flags')]/img[contains(@src,'plus.gif')]")
    private WebElement caseFlagsSubsectionPlus;

    @FindBy(xpath = "//div[contains(@class,'SectionDivider')]/a[@id='BGL_EIM_OrganizationStructure']")
    private WebElement customerOrganisationStructureSubsectionExpander;

    @FindBy(xpath = "//span[contains(@class, 'pairRight fieldspan_AML__AssignedTo_RO_v32')]")
    private WebElement alertAssignee;

    @FindBy(xpath = "//div[@id=\"AML__ManualAlertDetails_v32__AML__PeopleAndDates_RO_v32\"]"
            + "//span[contains(@class,'fieldspan_AML__AlertLastUpdatedOn_RO_v32')]")
    private WebElement alertLastUpdatedOnDate;

    @FindBy(id = "EIM_AssembleViewAlertInformationEIM_AlertDetailsAssembleViewCaseInformation_AuditLog60")
    private WebElement auditLogLink;

    @FindBy(xpath = ".//a[@id='F_AML_uLinkToNewCase']")
    private WebElement linkToNewCaseButton;

    @FindBy(id = "F_AML_uReopen_spanicon")
    private WebElement reopenActionButton;

    @FindBy(id = "F_AML_uUnlinkAlert_spanicon")
    private WebElement unlinkActionButton;

    @FindBy(id = "F_AML_uLinkToExistingCase_spanicon")
    private WebElement linkToExistingCaseActionButton;

    @FindBy(xpath = "//div[@id=\"sectionContent-section2817\"]"
            + "//span[contains(@class, 'fieldspan_AML__CaseName_RO_v32 ')]/a")
    private WebElement caseNameLink;

    @FindBy(xpath = "//span[contains(@class, 'pairRight fieldspan_AML__CaseName_RO_v32 ')]/a")
    private WebElement linkToCaseName;

    @FindBy(id = "F_AML_uLinkToExistingCase_spanicon")
    private WebElement linkToExistingCaseButton;

    @FindBy(id = "EIM_AssembleViewAlertInformationEIM_AlertDetailsAssembleViewCaseInformation_Summary0_spanicon")
    private WebElement linkToAlertDetailsPageFromAuditLog;

    @FindBy(id = "AML__SMAlertQANarrativetab")
    private WebElement qaReviewTab;

    @FindBy(id = "AML__SMAlertQANarrative__EIM_AlertQAReview")
    private WebElement qaReviewTextArea;

    @FindBy(id = "AML__SMAlertQANarrativeAML_QAPerformed(QA)(Reopen)2_spanicon")
    private WebElement qaPerformedButton;

    @FindBy(xpath = "//span[contains(@class, 'pairRight fieldspan_F_AML_PriorityFlag ')]")
    private WebElement alertPriorityFlag;

    @FindBy(xpath = "//span[contains(@class, 'pairRight fieldspan_F_AML_RAPATFlag ')]")
    private WebElement alertRapatFlag;

    @FindBy(xpath = "//span[contains(@class, 'pairRight fieldspan_F_AML_TF_Flag ')]")
    private WebElement alertTfFlag;

    @FindBy(xpath = "//span[contains(@class, 'pairRight fieldspan_F_AML_FSIncidentFlag ')]")
    private WebElement alertFsFlag;

    @FindBy(xpath = "//span[contains(@class, 'pairRight fieldspan_BGL_EIM_BranchResult ')]")
    private WebElement alertBranch;

    @FindBy(xpath = "//span[contains(@class, 'pairRight fieldspan_BGL_EIM_MarketResult')]")
    private WebElement alertMarket;

    @FindBy(xpath = "//span[contains(@class, 'pairRight fieldspan_AML__Business_Line')]")
    private WebElement alertBusinessLine;

    @FindBy(xpath = "//span[contains(@class, 'pairRight fieldspan_BGL_EIM_CustomerBranchName ')]")
    private WebElement customerBranchName;

    @FindBy(xpath = "//span[contains(@class, 'pairRight fieldspan_BGL_EIM_CustomerMarket ')]")
    private WebElement customerMarket;

    @FindBy(xpath = "//span[contains(@class, 'pairRight fieldspan_BGL_EIM_CustomerBusinessLineName ')]")
    private WebElement customerBusinessLine;

    @FindBy(xpath = "//a[contains(@id, 'TFFlagUpdatePopup')]")
    private WebElement updateTfFlagPopupImage;

    @FindBy(id = "F_AML_AlertTFFlagUpdatePopup")
    private WebElement updateTfFlagPopup;

    @FindBy(id = "F_AML_AlertTFFlagUpdatePopupEIM_CustomerPersonalPEPSave_1_110_spanicon")
    private WebElement updateTfFlagSaveButton;

    @FindBy(id = "F_AML_AlertTFFlagUpdatePopup__TF_FLAG")
    private WebElement tfFlagDropDown;

    @FindBy(xpath = "//span[contains(@class, 'pairRight fieldspan_BGL_AML_FiscalFlagResult ')]")
    private WebElement alertFiscalFlag;

    @FindBy(xpath = "//a[contains(@id, 'FiscalFlagUpdatePopup')]")
    private WebElement updateFiscalFlagPopupImage;

    @FindBy(id = "F_AML_AlertFiscalFlagUpdatePopup")
    private WebElement updateFiscalFlagPopup;

    @FindBy(id = "popup_null__BGL_AML_FiscalFlagResult__BGL_AML_AlertFiscalUpdatePopup")
    private WebElement updateFiscalFlagPopupLink;

    @FindBy(id = "F_AML_AlertFiscalFlagUpdatePopupEIM_CustomerPersonalPEPSave_1_110_spanicon")
    private WebElement updateFiscalFlagSaveButton;

    @FindBy(id = "F_AML_AlertFiscalFlagUpdatePopup__TF_FLAG")
    private WebElement fiscalFlagDropDown;

    @FindBy(xpath = "//span[contains(@id,'F_AML_AlertAssign') and contains(@id,'_spanicon')]")
    private WebElement assignKeyActionButton;

    @FindBy(id = "F_AML_uLinkToCurrentCase_spanicon")
    private WebElement linkToCurrentCaseActionButton;

    @FindBy(id = "AML__ManualAlertDetails_v32__AML__AlertDescription_Edit_v32")
    private WebElement descriptionTextArea;

    @FindBy(id = "AML__ManualAlertDetails_v32AML__AlertUpdateSave_v321_spanicon")
    private WebElement alertDetailsSaveButton;

    @FindBy(id = "popup_null__BGL_AML_FiscalFlagResult__BGL_AML_AlertFiscalUpdatePopup")
    private WebElement fiscalFlagChangePopUpLink;

    @FindBy(id = "//*[@id='AML__iAlertDetails_ManualAlert_FlagsAndTypes' or @id='F_AML_FlagsAndTypes']")
    private WebElement alertFlagsSectionExpander;

    @FindBy(id = "BGL_AML_AlertFiscalUpdatePopup__FISCAL_FLAG")
    private WebElement fiscalFlagDropdown;

    @FindBy(id = "BGL_AML_AlertFiscalUpdatePopup__EIM_CustomerPersonalComment")
    private WebElement fiscalFlagComment;

    @FindBy(id = "BGL_AML_AlertFiscalUpdatePopupBGL_AML_FiscalFlagSave_Btn10_spanicon")
    private WebElement fiscalFlagSaveButton;

    @FindBy(xpath = "//span[contains(@class,'fieldspan_BGL_AML_FiscalFlagResult')]")
    private WebElement fiscalFlagValue;

    @FindBy(xpath = "//span[contains(@class, 'fieldspan_BGL_EIM_BranchResult ')]")
    private WebElement branch;

    @FindBy(id = "F_AML_uRequestForInfo_spanicon")
    private WebElement requestInformationButton;

    @FindBy(id = "F_AML_uInfoReceived_spanicon")
    private WebElement infoResultButton;

    @FindBy(xpath = "//span[contains(@id,'Save')]")
    private WebElement saveButton;

    @FindBy(id = "AML__ManualAlertDetails_v32__AML__AlertDescription_Edit_v32")
    private WebElement descriptionTextarea;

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

    //@FindBy(id = "F_AML_uAssignToMe(New)_spanicon")
    @FindBy(xpath = "//span[contains(@id,'F_AML_uAssignToMe') and contains(@id,'_spanicon') ]")
    private WebElement assignToMeKeyActionButton;

    @FindBy(id = "AML__SMAlertManagement_v32tab")
    private WebElement alertManagementTab;

    @FindBy(id = "load")
    private WebElement processing;

    @FindBy(id = "AML__SMAlertManagement_v32tab")
    private WebElement subjectDetailsTab;

    @FindBy(id = "F_AML_uClose_spanicon")
    private WebElement closeAlertKeyActionButton;

    @FindBy(id = "F_AML_uEscalate(InProgress)_spanicon")
    private WebElement escalateAlertKeyActionButton;

    @FindBy(id = "outerSectionEIM_AlertKeyAction")
    private WebElement keyActionSection;

    @FindBy(id = "AML__ManualAlertDetails_v32__AL_DOM_REP_REASON_CODE_PARENT")
    private WebElement alertCategoryDropdown;

    @FindBy(id = "F_AML_uQualityAssurance_spanicon")
    private WebElement qualityAssuranceActionButton;

    @FindBy(id = "F_AML_uAssuranceNOK_spanicon")
    private WebElement assuranceNOKActionButton;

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
        waits.waitForElementVisibility(alertAssignee,300);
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

    public String getNoteFromAnalysisTextarea() {
        waits.waitForElementVisibility(textareaAnalysisTab);
        return textareaAnalysisTab.getText();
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

    public void switchToQaReviewTab() {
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
        List<String> dataFields = Arrays
                .asList("Date", "Action", "Comment", "PerformedBy", "FromStatus", "ToStatus", "Reason", "AssignedTo");
        for (String key : expectedData.keySet()) {
            if (!dataFields.contains(key)) {
                throw new Exception("Exception: Expected data field not recognised!"
                        + "\nAvailable fields are:\n"
                        + Arrays.toString(dataFields.toArray()));
            }
            try {
                switch (key) {
                    case "Comment":
                        rowIsCorrect = rowIsCorrect && row.findElement(
                                By.xpath("td[@class='cell_EIM_AuditComment']/textarea[contains(text(), '"
                                        + expectedData.get(key) + "')]"))
                                .isDisplayed();
                        break;
                    case "Date":
                        rowIsCorrect = rowIsCorrect && row.findElement(
                                By.xpath("td[@class='cell_EIM_AuditActionDate' and contains(text(), '"
                                        + expectedData.get(key) + "')]"))
                                .isDisplayed();
                        break;
                    case "AssignedTo":
                        rowIsCorrect = rowIsCorrect && row.findElement(
                                By.xpath("td[@class='cell_EIM_AssignedTo' and contains(text(), '"
                                        + expectedData.get(key) + "')]"))
                                .isDisplayed();
                        break;
                    default:
                        rowIsCorrect = rowIsCorrect && row.findElement(
                                By.xpath("td[@class='cell_EIM_Audit" + key + "' and contains(text(), '"
                                        + expectedData.get(key) + "')]"))
                                .isDisplayed();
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
            waits.waitForElementToBeClickableAndClick(alertManagementTab);
            waits.waitForElementVisibility(alertId);
            return alertId.getText();
        }
    }

    public String getAlertBranch() {
        try {
            waits.waitForElementVisibility(alertBranch, 1);
        } catch (Exception e) {
            waits.waitForElementToBeClickableAndClick(flagsAndTypesSubsectionExpander);
            waits.waitForElementVisibility(alertBranch);
        }
        return alertBranch.getText().trim();
    }


    /**
     * method that verify if alert property matches to alerted customer property
     *
     * @param propertyName
     */
    public boolean compareAlertAndCustomerProperty(String propertyName) {
        Map<String, List<WebElement>> map = new HashMap<String, List<WebElement>>();
        map.put("branch", new ArrayList<WebElement>(Arrays.asList(alertBranch, flagsAndTypesSubsectionExpander,
                customerBranchName, customerOrganisationStructureSubsectionExpander)));
        map.put("market", new ArrayList<WebElement>(Arrays.asList(alertMarket, flagsAndTypesSubsectionExpander,
                customerMarket, customerOrganisationStructureSubsectionExpander)));
        map.put("business line",
                new ArrayList<WebElement>(Arrays.asList(alertBusinessLine, flagsAndTypesSubsectionExpander,
                        customerBusinessLine, customerOrganisationStructureSubsectionExpander)));
        WebElement alertProperty = map.get(propertyName.toLowerCase()).get(0);
        WebElement alertSubsectionExpander = map.get(propertyName.toLowerCase()).get(1);
        WebElement customerProperty = map.get(propertyName.toLowerCase()).get(2);
        WebElement customerSubsectionExpander = map.get(propertyName.toLowerCase()).get(3);
        if (!alertProperty.isDisplayed()) {
            waits.waitForElementToBeClickableAndClick(alertSubsectionExpander);
        }
        String alertPropertyValue = alertProperty.getText().trim();
        if (!alertProperty.isDisplayed()) {
            waits.waitForElementToBeClickableAndClick(subjectDetailsTab);
        } else if (!alertProperty.isDisplayed()) {
            waits.waitForElementToBeClickableAndClick(customerSubsectionExpander);
        }
        return alertPropertyValue.equals(customerProperty.getText().trim());
    }

    public String getCaseName() {
        try {
            return linkToCaseName.getText();
        } catch (Exception e) {
            waits.waitForElementToBeClickableAndClick(alertManagementTab);
            waits.waitForElementVisibility(linkToCaseName);
            return linkToCaseName.getText();
        }
    }

    public void assignAlertToMe() {
        waits.waitForElementToBeClickableAndClick(assignToMeKeyActionButton);
        waits.waitForElementVisibility(successLabel);
    }

    private void changeToAlertManagementTab() {
        try {
            waits.waitForElementToBeClickable(alertManagementTab, 3);
            alertManagementTab.click();
            waits.waitForElementInvisibility(processing);
        } catch (Exception ignore) {
            waits.waitForElementInvisibility(processing);
        }
    }

    /**
     * method that verify Properties on CaseDetailsPages
     *
     * @param expectedData Description is a Map containing property name and value
     */
    public boolean verifyAlertProperties(Map<String, String> expectedData) throws Exception {
        changeToAlertManagementTab();
        boolean alertCorrect = true;
        for (String key : expectedData.keySet()) {
            switch (key.toLowerCase()) {
                case "status":
                    alertCorrect = alertCorrect && verifyAlertProperty(alertStatus, expectedData.get(key));
                    break;
                case "description":
                    alertCorrect = alertCorrect && verifyAlertProperty(descriptionTextArea, expectedData.get(key));
                    break;
                case "assigned to":
                case "assignedto":
                    alertCorrect = alertCorrect && verifyAlertProperty(
                            alertAssignee, peopleAndDateSubsectionPlus, expectedData.get(key));
                    break;
                case "type/sub-type":
                    alertCorrect = alertCorrect && verifyAlertProperty(alertTypeSubtype, expectedData.get(key));
                    break;
                case "org unit":
                    alertCorrect = alertCorrect && verifyAlertProperty(alertOrgUnit, expectedData.get(key));
                    break;
                case "priority":
                    alertCorrect = alertCorrect && verifyAlertProperty(alertPriority, expectedData.get(key));
                    break;
                case "rapat flag":
                    alertCorrect = alertCorrect && verifyAlertProperty(
                            alertRapatFlag, flagsAndTypesSubsectionPlus, expectedData.get(key));
                    break;
                case "priority flag":
                    alertCorrect = alertCorrect && verifyAlertProperty(
                            alertPriorityFlag, flagsAndTypesSubsectionPlus, expectedData.get(key));
                    break;
                case "tf flag":
                    alertCorrect = alertCorrect && verifyAlertProperty(
                            alertTfFlag, flagsAndTypesSubsectionPlus, expectedData.get(key));
                    break;
                case "fs incident flag":
                case "fs flag":
                    alertCorrect = alertCorrect && verifyAlertProperty(
                            alertFsFlag, flagsAndTypesSubsectionPlus, expectedData.get(key));
                    break;
                case "category":
                    alertCorrect = alertCorrect && verifyAlertCategory(expectedData.get(key));
                    break;
                default:
                    throw new Exception("Exception: Property not recognised!: " + key);
            }
        }
        return alertCorrect;
    }

    private boolean verifyAlertProperty(
            WebElement propertyType, WebElement alertSubsectionExpander, String expectedValue) {
        try {
            waits.waitForElementVisibility(propertyType,3);
        } catch (Exception e) {
            waits.waitForElementToBeClickableAndClick(alertSubsectionExpander);
            waits.waitForElementVisibility(propertyType);
        }
        if (!propertyType.getText().trim().matches(expectedValue)) {
            System.out.println("Expected value equals:" + expectedValue + "|");
            System.out.println("Property value equals:" + propertyType.getText().trim() + "|");
        }
        return propertyType.getText().trim().matches(expectedValue);
    }

    private boolean verifyAlertProperty(WebElement propertyType, String expectedValue) {
        waits.waitForElementVisibility(propertyType);
        if (!propertyType.getText().trim().matches(expectedValue)) {
            System.out.println("Expected value equals:" + expectedValue + "|");
            System.out.println("Property value equals:" + propertyType.getText().trim() + "|");
        }
        return propertyType.getText().trim().matches(expectedValue.trim());
    }

    private boolean verifyAlertCategory(String expectedCategory) {
        waits.waitForElementVisibility(alertCategoryDropdown);
        return (new Select(alertCategoryDropdown)).getFirstSelectedOption().getText().trim().matches(expectedCategory);
    }

    public void clickCloseAlertKeyActionButton() {
        waits.waitForElementToBeClickableAndClick(closeAlertKeyActionButton);
    }

    public void clickEscalateAlertKeyActionButton() {
        waits.waitForElementToBeClickableAndClick(escalateAlertKeyActionButton);
    }

    public void clickLinkToNewCaseButton() throws InterruptedException {
        Thread.sleep(20000);
        //waits.waitForElementVisibility(linkToNewCaseButton);
        linkToNewCaseButton.click();
    }

    public void returnToAlertDetailsPageFromAuditLog() {
        waits.waitForElementToBeClickableAndClick(linkToAlertDetailsPageFromAuditLog);
    }

    public void clickNewCaseNameLink() {
        try {
            waits.waitForElementVisibility(linkToCaseName, 2);
            linkToCaseName.click();
        } catch (Exception e) {
            waits.waitForElementToBeClickableAndClick(linkToAlertDetailsPageFromAuditLog);
            waits.waitForElementToBeClickableAndClick(linkToCaseName);
        }
    }

    public void clickLinkToExistingCaseButton() {
        waits.waitForElementToBeClickableAndClick(linkToExistingCaseButton);
    }

    public String getLastUpdatedOnDate() {
        try {
            waits.waitForElementVisibility(alertLastUpdatedOnDate, 1);
        } catch (Exception e) {
            waits.waitForElementToBeClickableAndClick(peopleAndDateSubsectionExpander);
        }
        waits.waitForElementVisibility(alertLastUpdatedOnDate);
        return alertLastUpdatedOnDate.getText();
    }

    public void clickReopenActionButton() {
        waits.waitForElementToBeClickableAndClick(reopenActionButton);
    }

    public void clickUnlinkActionButton() {
        waits.waitForElementToBeClickableAndClick(unlinkActionButton);
    }

    public void clickAssignKeyActionButton() {
        waits.waitForElementToBeClickableAndClick(assignKeyActionButton);
    }

    public void clickRequestInformationButton() {
        waits.waitForElementToBeClickableAndClick(requestInformationButton);
    }

    public void clickInfoResultButton() {
        waits.waitForElementToBeClickableAndClick(infoResultButton);
    }

    public void clickAssignToMeKeyActionButton() {
        waits.waitForElementToBeClickableAndClick(assignToMeKeyActionButton);
    }

    public void editProperties(Map<String, String> elements) throws Exception {
        for (String key : elements.keySet()) {
            switch (key.toLowerCase()) {
                case "tf flag":
                    changeTfFlag(elements.get(key));
                    break;
                case "fiscal flag":
                    changeFiscalFlag(elements.get(key));
                    break;
                case "description":
                    editAlertDescription(elements.get(key));
                    break;
                default:
                    throw new Exception("Exception: Element not recognised!");
            }
        }
    }

    private void changeTfFlag(String value) {
        try {
            waits.waitForElementVisibility(alertTfFlag, 1);
        } catch (Exception e) {
            waits.waitForElementToBeClickableAndClick(flagsAndTypesSubsectionExpander);
        }
        waits.waitForElementVisibility(alertTfFlag);
        waits.waitForElementToBeClickableAndClick(updateTfFlagPopupImage);
        waits.waitForElementVisibility(updateTfFlagPopup);
        utils.selectElementByVisibleText(tfFlagDropDown, value);
        waits.waitForElementToBeClickableAndClick(updateTfFlagSaveButton);
    }

    private void changeFiscalFlag(String value) {
        waits.waitForElementToBeClickableAndClick(alertManagementTab);
        try {
            waits.waitForElementVisibility(alertFiscalFlag, 1);
        } catch (Exception e) {
            waits.waitForElementVisibility(flagsAndTypesSubsectionExpander);
            waits.waitForElementToBeClickableAndClick(flagsAndTypesSubsectionExpander);
        }
        waits.waitForElementVisibility(alertFiscalFlag);
        waits.waitForElementToBeClickableAndClick(updateFiscalFlagPopupImage);
        waits.waitForElementVisibility(updateFiscalFlagPopup);
        utils.selectElementByVisibleText(fiscalFlagDropDown, value);
        waits.waitForElementToBeClickableAndClick(updateFiscalFlagSaveButton);
    }

    public boolean isButtonDisplayed(String button) {
        WebElement buttonName;
        switch (button.toLowerCase()) {
            case "save":
                buttonName = saveButton;
                break;
            default:
                return false;
        }
        return utils.isElementPresent(buttonName);
    }

    public boolean isAnalystNoteCorrect(String note) {
        return getNoteFromAnalysisTextarea().equals(note);
    }

    public void editAlertDescription() {
        waits.waitForElementVisibility(descriptionTextarea);
        descriptionTextarea.clear();
        descriptionTextarea.sendKeys("AutoTest - description edited");
        waits.waitForElementToBeClickableAndClick(saveButton);
    }

    public void editAlertDescription(String newDescription) {
        waits.waitForElementVisibility(descriptionTextarea);
        descriptionTextarea.clear();
        descriptionTextarea.sendKeys(newDescription);
        waits.waitForElementToBeClickableAndClick(saveButton);
    }

    public void clickLinkToCurrentCaseButton() {
        waits.waitForElementToBeClickableAndClick(linkToCurrentCaseActionButton);
    }

    public void changeFiscalFlagTo(boolean flag) {
        try {
            waits.waitForElementVisibility(fiscalFlagChangePopUpLink, 1);
            fiscalFlagChangePopUpLink.click();
        } catch (Exception e) {
            waits.waitForElementToBeClickableAndClick(flagsAndTypesSubsectionPlus);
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

    public boolean isFiscalFlagChangeAvailable() {
        waits.waitForElementVisibility(By.partialLinkText("Alert Details"));
        try {
            waits.waitForElementToBeClickableAndClick(alertManagementTab, 2);
        } catch (Exception ignore) {
            //ignore
        }
        try {
            waits.waitForElementVisibility(alertPriorityFlag, 1);
        } catch (Exception e) {
            waits.waitForElementToBeClickableAndClick(flagsAndTypesSubsectionExpander);
            waits.waitForElementVisibility(alertPriorityFlag, 5);
        }
        try {
            return fiscalFlagChangePopUpLink.isDisplayed();
        } catch (Exception e) {
            return false;
        }
    }

    public String getFiscalFlagValue() {
        try {
            waits.waitForElementVisibility(fiscalFlagValue, 1);
        } catch (Exception e) {
            waits.waitForElementToBeClickableAndClick(flagsAndTypesSubsectionExpander);
            waits.waitForElementVisibility(fiscalFlagValue);
        }
        if (fiscalFlagValue.getText().trim().matches("Yes")) {
            return fiscalFlagValue.getText().trim();
        } else {
            return "empty";
        }
    }

    public boolean userCanEditAlertProperties() {
        List<WebElement> buttons = driver.findElements(
                By.id("AML__ManualAlertDetails_v32AML__AlertUpdateSave_v321_spanicon"));
        if (buttons.size() > 0 && buttons.get(0).isDisplayed()) {
            return true;
        }
        return false;
    }

    public String getBranch() {
        try {
            waits.waitForElementVisibility(branch, 2);
        } catch (Exception e) {
            waits.waitForElementToBeClickableAndClick(flagsAndTypesSubsectionPlus);
            waits.waitForElementVisibility(branch, 200);
        }
        return branch.getText().trim();
    }

    public void clickQualityAssuranceActionButton() {
        waits.waitForElementToBeClickableAndClick(qualityAssuranceActionButton);
    }

    public void clickAssuranceNOKActionButton() {
        waits.waitForElementToBeClickableAndClick(assuranceNOKActionButton);
    }
}