package com.netreveal.pages.other;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.Utils;
import com.netreveal.support.pages.CaseDetails;
import com.util.Config;
import org.openqa.selenium.By;
import org.openqa.selenium.JavascriptExecutor;
import org.openqa.selenium.Keys;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.interactions.Actions;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.Select;

import java.io.File;
import java.text.SimpleDateFormat;
import java.util.*;

public class CaseDetailsPage extends CommonNetRevealPage<CaseDetailsPage> {
    private String caseNameXPath;

    public static CaseDetailsPage initCaseDetailsPage() {
        return new CaseDetailsPage().get();
    }

    @FindBy(xpath = "//div[contains(@class,'success')]")
    private WebElement successLabel;

    @FindBy(xpath = "//button[contains(text(), 'Done')]")
    private WebElement doneButtonInDateFilterPopup;

    @FindBy(xpath = "//button[contains(text(), 'Now')]")
    private WebElement nowButtonInDateFilterPopup;

    @FindBy(xpath = "//input[contains(@title, 'Date From')]")
    private WebElement dateFrom;

    @FindBy(xpath = "//div[contains(@class, 'collapsibleButtons')]//span[contains(text(),'Re-Open')]")
    private WebElement reopenKeyActionButton;

    @FindBy(xpath = "//div[contains(@class, 'collapsibleButtons')]//span[contains(text(),'Close')]")
    private WebElement closeKeyActionButton;

    @FindBy(xpath = "//div[contains(@class, 'collapsibleButtons')]//span")
    private WebElement anyKeyActionButton;

    @FindBy(xpath = "//div[@id='EIM_CaseKeyAction']//div[contains(@class, 'collapsibleButtons')]/a")
    private WebElement anyRTMKeyActionButton;

    @FindBy(xpath = "//input[contains(@class,'filter') and contains(@title,'Name')]")
    private WebElement caseNameFilterInputInRelatedCasesView;

    @FindBy(xpath = "//input[contains(@class,'filter') and contains(@title,'Identifier')]")
    private WebElement alertIdFilterInputInRelatedAlertsView;

    @FindBy(xpath = "//td[contains(@class,'filter') ]//input[contains(@title,'Status')]")
    private WebElement alertStatusFilterInputInRelatedAlertsView;

    @FindBy(xpath = "//span[contains(@class,'change') and contains(@class,'view')]//parent::a")
    private WebElement changeOrResetViewDropdown;

    @FindBy(xpath = "(//a[contains(@class,'reset') and contains(@class,'button')])[1]")
    private WebElement resetResultViewButton;

    @FindBy(xpath = "//a[contains(@id,'back')]")
    private WebElement backButton;

    @FindBy(xpath = "//a[contains(text(), 'Key Actions')]")
    private WebElement statusLabel;

    @FindBy(xpath = "//textarea[contains(@name,'DESCRIPTION')]")
    private WebElement attachedDocumentComment;

    @FindBy(xpath = "//a[contains(@title,'Refresh')]")
    private WebElement refreshButton;

    @FindBy(xpath = "(//td[contains(@class,'STATUS_RESOURCE')])[1]")
    private WebElement firstCurrentAlertStatus;

    @FindBy(xpath = "(//td[contains(@class,'ALERT_IDENTIFIER')]/a)[1]")
    private WebElement firstCurrentAlertId;

    @FindBy(xpath = "//td[contains(text(),'No records found')]")
    private WebElement noRecordsFoundLabel;

    @FindBy(xpath = "//div[contains(text(),'no rows found')]")
    private WebElement noRowsFoundLabel;

    @FindBy(xpath = "//a[contains(@id,'CaseManagemen')]")
    private WebElement caseManagementLabel;

    @FindBy(xpath = "//span[contains(@class,'AssignedTo')]/input")
    private WebElement assignedTo;

    @FindBy(xpath = "//a[contains(@id,'Unlink')]/img")
    private WebElement unlinkIcon;

    @FindBy(xpath = "//img[@src='/netreveal/imgs/AssociatedPartyAdd.png']")
    private WebElement addAssociatedPartyHover;

    @FindBy(xpath = "//input[contains(@name,'CURRENT_CASE_IDENTIFIER')]")
    private WebElement caseIdentifier;

    @FindBy(xpath = "//input[contains(@id, 'AlternativeId')]")
    private WebElement alternativeCaseIdentifier;

    @FindBy(xpath = "//span[contains(text(),'Save')]")
    private WebElement saveButton;

    @FindBy(xpath = "//span[contains(text(),'Save') and contains(@id,'AddNotes')]")
    private WebElement saveNoteButton;

    @FindBy(xpath = "//span[contains(@id,'Search')][contains(text(),'Search')]")
    private WebElement searchButton;

    @FindBy(xpath = "//span[contains(@id,'Submit')][contains(text(),'Submit')]")
    private WebElement txnSubmitButton;

    @FindBy(xpath = "//div[contains(@id,'bottomButtons')]//span[contains(@id,'Update')]"
            + " | //span[contains(@id,'UPDATE')]")
    private WebElement updateCaseDetailsButton;

    @FindBy(xpath = "//span[contains(@id,'GoToAlertDetails')]/img")
    private WebElement currentAlertButton;

    @FindBy(xpath = "//span[contains(@id,'LinkAlertToCurrentCase')]")
    private WebElement linkAlertToCurrentCaseButton;

    @FindBy(xpath = "//span[contains(@id,'LinkToCase')]/img")
    private WebElement linkAlertToTheCaseButton;

    @FindBy(xpath = "//img[@alt='MainActionButton']")
    private WebElement mainActionHover;

    @FindBy(xpath = "//a[contains(@title,'Select View')]/span")
    private WebElement contentSwitchHover;

    @FindBy(xpath = "//div[contains(@id,'interactiveListTable_paginate')]")
    private WebElement previousNextButton;

    @FindBy(xpath = "//td[contains(@class,'UserNameResults')]/a")
    private WebElement userNameButton;

    @FindBy(xpath = "//span[contains(@id,'AttachFile')]/img")
    private WebElement attachFileButton;

    @FindBy(xpath = "//input[contains(@name,'DOCUMENT_URL')]")
    private WebElement chooseFileButton;

    @FindBy(xpath = "//span[contains(@id,'Continue')]")
    private WebElement continueButton;

    @FindBy(xpath = "//span[contains(text(),'Submit')]")
    private WebElement submitButton;

    @FindBy(xpath = "//span[contains(@id,'LinkEmployeeToCase')]/img")
    private WebElement linkEmployeeToCaseButton;

    @FindBy(xpath = "//span[contains(@id,'ChangeCaseType')]")
    private WebElement changeCaseTypeButton;

    @FindBy(xpath = "//span[contains(@id,'AssociatedParties')]/img[contains(@alt,'Link another Associated Party')]")
    private WebElement linkAssociatedPartyButton;

    @FindBy(xpath = "//a[contains(@id,'MainActionButton')]/img")
    private WebElement mainActionButton;

    @FindBy(xpath = "(//img[contains(@alt,'Unlink')])[1]")
    private WebElement firstUnlinkButton;

    @FindBy(xpath = "//img[@alt='Link selected Transaction(s) to the current case']")
    private WebElement mainActionButtonLinkToCurrentCase;

    @FindBy(xpath = "(//span[contains(@id,'AddNote')]/img[contains(@alt,'Add Note')])[1]")
    private WebElement addNoteButton;

    @FindBy(xpath = "(//td[contains(@class,'Results')]/a)[1]")
    private WebElement firstUserNameButton;

    @FindBy(xpath = "//span[contains(@id,'Send')]")
    private WebElement sendButton;

    @FindBy(xpath = "//span[contains(@id,'CaseTask_NewCaseTask')]")
    private WebElement newTaskButton;

    @FindBy(xpath = "//span[contains(@id,'LinkAnotherCaseToTask')]/img")
    private WebElement linkAnotherCaseToTaskButton;

    @FindBy(xpath = "//input[contains(@name,'ALERT_IDENTIFIER')]")
    private WebElement searchAlertId;

    @FindBy(xpath = "(//td[contains(concat('',normalize-space(@class),' '),'SELECT_ALERT')]/a)[1]")
    private WebElement firstAvailableToSelectAlert;

    @FindBy(xpath = "(//td[contains(@class,'ALERT_IDENTIFIER')]//a)[1]")
    private WebElement firstAlert;

    @FindBy(xpath = "//td[contains(@id,'interactiveListTable_EIM_AlertStatus')]/span/input")
    private WebElement statusSubsearcher;

    @FindBy(xpath = "//td[contains(@id,'interactiveListTable_EIM_AlertStatus')]/span/button")
    private WebElement statusSubsearcherArrow;

    @FindBy(xpath = "//img[contains(@alt,'Link another case to this case')]")
    private WebElement linkCaseToCaseArrow;

    @FindBy(xpath = "//span[a/span/img[@src='/netreveal/imgs/CreateItem.png']]"
            + "/following-sibling::ul//a[@title='Create Personal Associated Party']/span")
    private WebElement plusIconArrow;

    @FindBy(xpath = "//img[@alt='Create Associated Party']")
    private WebElement plusIconHover;

    @FindBy(xpath = "//img[@src='/netreveal/imgs/People.png']")
    private WebElement subjectsHover;

    @FindBy(xpath = "//span[a/span/img[@src='/netreveal/imgs/AssociatedPartyAdd.png']]"
            + "/following-sibling::ul//a[@title='Create Personal Associated Party']")
    private WebElement addAssoParty;

    @FindBy(xpath = "//a[contains(@title,'Link Customer To Case')]/span/img")
    private WebElement linkCustomerToCaseArrow;

    @FindBy(xpath = "//span[contains(@id,'Accounts_LinkToCase')]/img")
    private WebElement linkAccountToCaseArrow;

    @FindBy(xpath = "//span/img[contains(@alt,'Link a card to the case')]")
    private WebElement linkCardToCaseArrow;

    @FindBy(xpath = "//span[contains(@id,'LinkTransactionToCase')]/img")
    private WebElement linkTransactionToCaseArrow;

    @FindBy(xpath = "//span[contains(@id,'MatchTxnCases2')]/img")
    private WebElement linkTransactionToCurrentCaseArrow;

    @FindBy(xpath = "//a[contains(@title,'Select View')]/img")
    private WebElement selectTransactionViewArrow;

    @FindBy(xpath = "(//td[@class=' check']/label)[1]")
    private WebElement firstCheckbox;

    @FindBy(xpath = "//span[contains(@class,'AssignedTo')]")
    private WebElement assignment;

    @FindBy(xpath = "(//td[contains(@class,'CaseAttachedFile_DocumentName')]/a[contains(@target,'new')])[1]")
    private WebElement firstAttachedDocumentName;

    @FindBy(xpath = "(//tr[contains(@id,'row')])[1]")
    private WebElement firstAttachedFilesRow;

    @FindBy(xpath = "(//img[contains(@alt,'Delete Attachment')])[1]")
    private WebElement firstDeleteTrashIcon;

    @FindBy(xpath = "(//span[contains(@class,'TypeSubType')])[2]")
    private WebElement caseTypeSubType;

    @FindBy(xpath = "//select[contains(@name,'DOMAIN_ID')]")
    private WebElement typeSubTypeDropdown;

    @FindBy(xpath = "//select[contains(@name,'DOMAIN_ID')]/option[contains(@selected,'selected')]"
            + "[contains(text(),'Correspondent Banking')]")
    private WebElement typeSubTypeDropdownSelectedOptionAmlCb;

    @FindBy(xpath = "//span[contains(@id, 'Correspondence')]/img")
    private WebElement generateCorrespondenceButton;

    @FindBy(xpath = "//select[contains(@name,'DOMAIN_ID')]/option[contains(@selected,'selected')]"
            + "[contains(text(),'Suspicious Activity')]")
    private WebElement typeSubTypeDropdownSelectedOptionAmlSa;

    @FindBy(xpath = "//select[contains(@name,'DOMAIN_ID')]/option[text()='AML']")
    private WebElement typeSubTypeDropdownOptionToSelectAml;

    @FindBy(xpath = "//select[contains(@name,'DOMAIN_ID')]/option[contains(text(),'Suspicious Activity')]")
    private WebElement typeSubTypeDropdownOptionToSelectAmlSa;

    @FindBy(xpath = "(//td[contains(@class,'SELECT_CUSTOMER')]/a)[1]")
    private WebElement firstAvailableToSelectCustomerName;

    @FindBy(xpath = "(//td[contains(@class,'CUSTOMER_SOURCE_REF_ID')])[1]")
    private WebElement firstAvailableToSelectCustomerId;

    @FindBy(xpath = "(//tr[contains(@class,'odd')])[1]")
    private WebElement firstEntitiesRow;

    @FindBy(xpath = "//span[contains(@id,'_LinkCustomerButton')]/img")
    private WebElement personIconLinkCustomer;

    @FindBy(xpath = "//textarea[contains(@name,'DESCRIPTION')]")
    private WebElement descriptionField;

    @FindBy(xpath = "//textarea[contains(@id,'Comment')]")
    private WebElement commentField;

    @FindBy(xpath = "//input[contains(@id,'CreateMinorGroupDetails_Name')]")
    private WebElement minorGroupNameField;

    @FindBy(xpath = "//input[contains(@id,'userName')]")
    private WebElement userNameField;

    @FindBy(xpath = "//input[contains(@name,'DOCUMENT_NAME')]")
    private WebElement documentNameField;

    @FindBy(xpath = "//input[contains(@name,'LASTNAME')]")
    private WebElement associatedPartyLastNameField;

    @FindBy(xpath = "//input[contains(@id,'CustomerSourceRefID')]")
    private WebElement customerIdField;

    @FindBy(xpath = "//input[contains(@name,'CASE_NAME')]")
    private WebElement caseNameField;

    @FindBy(xpath = "//input[contains(@name,'ACCOUNT_NAME')]")
    private WebElement accountNameField;

    @FindBy(xpath = "//input[contains(@name,'CARD_HOLDER_NAME')]")
    private WebElement cardNameField;

    @FindBy(xpath = "//input[contains(@id,'EmployeeSearch_EmployeeId')]")
    private WebElement employeeIdField;

    @FindBy(xpath = "//textarea[contains(@name,'CASE_DESCRIPTION')]")
    private WebElement caseDescriptionField;

    @FindBy(xpath = "//input[contains(@name,'CASE_NAME')]")
    private WebElement createCaseNameField;

    @FindBy(xpath = "//input[contains(@name,'ASSOCIATED_PARTY_NAME')]")
    private WebElement associatedPartyNameField;

    @FindBy(xpath = "//input[contains(@name,'CASE_IDENTIFIER')]")
    private WebElement caseIdField;

    @FindBy(xpath = "//textarea[contains(@name,'COMMENT_TEXT')]")
    private WebElement commentNoteField;

    @FindBy(xpath = "//input[contains(@name,'SOURCE_TXN_NUM')]")
    private WebElement transactionIdField;

    @FindBy(xpath = "//textarea[contains(@id,'Notification')]")
    private WebElement notificationMessageField;

    @FindBy(xpath = "(//td[contains(@class,'ACCOUNT_SOURCE_REF_ID')]/a)[1]")
    private WebElement firstAvailableToSelectAccount;

    @FindBy(xpath = "(//td[contains(@class,'SOURCE_TXN_NUM')]/a)[1]")
    private WebElement firstAvailableTransaction;

    @FindBy(xpath = "(//td[contains(@class,'SELECT_CARD')]/a)[1]")
    private WebElement firstCardNumberAvailableToSelect;

    @FindBy(xpath = "(//td[contains(@class,'SELECT_EMPLOYEE')]/a)[1]")
    private WebElement firstEmployee;

    @FindBy(xpath = "//span[contains(@id,'LinkEmployeeButton')]/img")
    private WebElement personIconLinkEmployee;

    @FindBy(xpath = "//span[contains(@id,'CreateNewCaseLinkEmployee')]/img")
    private WebElement linkEmployeeToNewCaseIcon;

    @FindBy(xpath = "(//td[contains(@class,'EMPLOYEE_NAME')]/a)[1]")
    private WebElement firstEmployeeName;

    @FindBy(xpath = "(//td[contains(@class,'SELECT_CASE')]/a)[1]")
    private WebElement firstCaseName;

    @FindBy(xpath = "(//td[contains(@class,'ASSOCIATED_PARTY_NAME')]/a)[1]")
    private WebElement firstAssociatedParty;

    @FindBy(xpath = "(//td[contains(@class,'SELECT_ASSOCIATED_PARTY')]/a)[1]")
    private WebElement selectFirstAssociatedParty;

    @FindBy(xpath = "(//td[contains(@class,'CUSTOMER_NAME')]/a)[1]")
    private WebElement firstCustomerName;

    @FindBy(xpath = "(//td[contains(@class,'SOURCE_TXN_NUM')]/a)[1]")
    private WebElement firstTransactionId;

    @FindBy(xpath = "(//td[contains(@class,'CARD_NUMBER')]/a)[1]")
    private WebElement firstCardNumber;

    @FindBy(xpath = "(//tr[contains(@id,'CaseContentNote')])[1]")
    private WebElement firstNote;

    @FindBy(xpath = "//span[contains(@id,'LinkToExistingCase')]/img")
    private WebElement linkEmployeeToExistingCaseIcon;

    @FindBy(xpath = "//span[contains(@id,'LinkExistingAssocPartyButton')]/img")
    private WebElement personIconLinkAssoParty;

    @FindBy(xpath = "//div[contains(@class,'screenCellContent')]/div[contains(@id,'Account')]")
    private WebElement accountsSection;

    @FindBy(xpath = "//div[contains(@class,'screenCellContent')]/div[contains(@id,'Customers')]")
    private WebElement customersSection;

    @FindBy(xpath = "//div[contains(@class,'screenCellContent')]/div[contains(@id,'Transaction')]")
    private WebElement transactionsSection;

    @FindBy(xpath = "//div[contains(@class,'screenCellContent')]/div[contains(@id,'Cards')]")
    private WebElement cardsSection;

    @FindBy(xpath = "//div[contains(@class,'screenCellContent')]/div[contains(@id,'Employees')]")
    private WebElement employeesSection;

    @FindBy(xpath = "//div[contains(@class,'screenCellContent')]/div[contains(@id,'AssociatedParties')]")
    private WebElement associatedPartySection;

    @FindBy(xpath = "//div[contains(@class,'screenCellContent')]/div[contains(@id,'Cases')]")
    private WebElement casesSection;

    @FindBy(xpath = "//div[contains(@class,'screenCellContent')]/div[contains(@id,'Task')]")
    private WebElement tasksSection;

    @FindBy(xpath = "(//tr[contains(@id,'EIM_WorkCaseTask')]//label)[1]")
    private WebElement firstDeleteCheckbox;

    @FindBy(xpath = "//div[@id='EIM_AssociatedCustomers_interactiveListTable_processing']")
    private WebElement processing;

    @FindBy(xpath = "//a[contains(@title,'Select Transactions')]/span")
    private WebElement standardTransactionOption;

    @FindBy(xpath = "//a[contains(@id,'AssembleCaseInformation')]/span[contains(text(),'Entities')]")
    private WebElement entitiesTab;

    @FindBy(xpath = "//a[contains(@id,'Case')][contains(text(),'Transactions')]")
    private WebElement transactionsTab;

    @FindBy(xpath = "//a[contains(@id,'Case')][contains(text(),'Cards')]")
    private WebElement cardsTab;

    @FindBy(xpath = "//a[contains(@id,'AssembleCaseInformation')]/span[contains(text(),'Subjects')]")
    private WebElement subjectsTab;

    @FindBy(xpath = "//a[contains(@id,'tab')][contains(text(),'Other Associated Parties')]")
    private WebElement otherAssociatedPartiesTab;

    @FindBy(xpath = "//a[contains(@id,'tab')][contains(text(),'Related Alerts')]")
    private WebElement relatedAlertsTab;

    @FindBy(xpath = "//a[contains(text(),'Current Alerts')]")
    private WebElement currentAlertsTab;

    @FindBy(xpath = "//td[contains(@class,'filterCell')]/input[contains(@id,'CaseName')]")
    private WebElement caseNameFilterCell;

    @FindBy(xpath = "(//td[contains(@class,'CASE_NAME')]/a)[1]")
    private WebElement firstAvailableCase;

    @FindBy(xpath = "(//td[contains(@class,'LINK_CODE')])[1]")
    private WebElement firstLinkedType;

    @FindBy(xpath = "//td[contains(@class,'CODE')]/a[contains(@id,'LinkedAs')]")
    private WebElement firstLinkedTypeIcon;

    @FindBy(xpath = "(//a[contains(@id,'Link')]/img[contains(@alt,'Linked As')])[1]")
    private WebElement firstLinkedTypeCloud;

    @FindBy(xpath = "//select[contains(@name,'LINK_CODE')]")
    private WebElement linkedTypeDropdown;

    @FindBy(xpath = "//select[contains(@name,'LINK_CODE')]/option[contains(text(),'Suspect')]")
    private WebElement linkedTypeSuspect;

    @FindBy(xpath = "//select[contains(@name,'LINK_CODE')]/option[contains(text(),'Unknown')]")
    private WebElement linkedTypeUnknown;

    @FindBy(xpath = "//span[contains(@id,'Update')][contains(text(),'Save')]")
    private WebElement updateRelationshipType;

    @FindBy(xpath = "//span[contains(@id,'Notification')]/img")
    private WebElement sendNotificationIcon;

    @FindBy(xpath = "(//tr[contains(@id,'ContentCommentaryrow')])[1]")
    private WebElement firstNotificationRow;

    @FindBy(xpath = "//input[contains(@name,'DUEDATE')]")
    private WebElement taskDueDateTime;

    @FindBy(xpath = "(//td[contains(@class,'Description')]/a)[1]")
    private WebElement firstTaskDescription;

    @FindBy(xpath = "//span[contains(@id,'Delete')]/img")
    private WebElement trashIcon;

    @FindBy(xpath = "//div[contains(@class,'screenCellContent')]/div[contains(@id,'Email')]")
    private WebElement emailsSection;

    @FindBy(xpath = "//div[contains(@class,'screenCellContent')]/div[contains(@id,'AttachedFile')]")
    private WebElement attachedFileSection;

    @FindBy(xpath = "//img[contains(@alt,'Send email')]")
    private WebElement sendEmailIcon;

    @FindBy(xpath = "//input[contains(@name,'USER_EMAIL')]")
    private WebElement addresseeField;

    @FindBy(xpath = "//span[contains(@class,'MessageBody')]/textarea[contains(@name,'MESSAGE_BODY')]")
    private WebElement messageBodyField;

    @FindBy(xpath = "//span[contains(@class,'chevron-right')]")
    private WebElement nextPageButton;

    @FindBy(xpath = "//h3/a[contains(@id, 'CaseKeyActiontab')]")
    private WebElement keyActionText;

    @FindBy(xpath = "//input[contains(@title,'Alert Identifier')]")
    private WebElement alertIdFilterCell;

    @FindBy(xpath = "//input[contains(@title,'Name')]")
    private WebElement associatedPartyNameFilterCell;

    @FindBy(xpath = "(//tr[contains(@role,'row')][contains(@class,'odd')])[1]")
    private WebElement firstEntityRow;

    @FindBy(xpath = "(//tr[contains(@role,'row')][contains(@class,'odd')])[1]")
    private WebElement firstAlertRow;

    @FindBy(xpath = "//a[contains(@id,'interactiveListTable_next')]")
    private WebElement nextResultPage;

    @FindBy(xpath = "//select[contains(@name,'REASON_CODE')]")
    private WebElement reasonDropdown;

    @FindBy(xpath = "//span[label[contains(text(),'Case Reason')]]"
            + "/following-sibling::span/span[contains(@class,'text-field')]")
    private WebElement caseReason;

    @FindBy(xpath = "//select[contains(@name,'ORGANIZATION_UNIT')]")
    private WebElement orgUnitDropdown;

    @FindBy(xpath = "//select[contains(@name,'DOM_REP_REASON_CODE_PARENT')]")
    private WebElement categoryDropdown;

    @FindBy(xpath = "//span[contains(@class,'SubCategory')]//select[contains(@name,'DOM_REP_REASON_CODE')]")
    private WebElement subCategoryDropdown;

    @FindBy(xpath = "//select[contains(@name,'CASE_RISK')]")
    private WebElement riskDropdown;

    @FindBy(xpath = "//input[contains(@name,'ALTERNATE_CASE_ID')]")
    private WebElement alternativeIdentifier;

    @FindBy(xpath = "//input[contains(@name,'DUE_DATE')]")
    private WebElement caseDueDate;

    @FindBy(xpath = "//a[contains(@id, 'CaseAuditLog')]")
    private WebElement auditButton;

    @FindBy(xpath = "//a[contains(@id, 'CaseAuditLog_Resultstab')]")
    private WebElement auditLogResults;

    @FindBy(xpath = "//span[label[contains(text(),'Priority')]]"
            + "/following-sibling::span/span[contains(@class,'text-field')]")
    private WebElement casePriority;

    @FindBy(xpath = "//td[contains(text(),'Edit Case')]")
    private WebElement editCaseActionRecord;

    @FindBy(xpath = "//a[contains(@class,'disabled')]//span[contains(text(),'Next Page')]")
    private WebElement disabledNextPageButton;

    @FindBy(xpath = "//td[contains(@class, 'filterCell')]//input[contains(@title,'ID')]")
    private WebElement idFilterOfCustomersView;

    @FindBy(xpath = "//div[contains(@class, 'collapsibleButtons')]//span[contains(text(),'Review Case Information')]")
    private WebElement reviewCaseInformationKeyActionButton;

    @FindBy(xpath = "//div[contains(@class, 'collapsibleButtons')]//span[contains(text(),'Transaction Review')]")
    private WebElement transactionReviewKeyActionButton;

    @FindBy(xpath = "//div[contains(@class, 'collapsibleButtons')]//span[contains(text(),'RFI Raised')]")
    private WebElement rfiRaisedKeyActionButton;

    @FindBy(xpath = "//div[contains(@class, 'collapsibleButtons')]//span[contains(text(),'2nd Level Review')]")
    private WebElement secondLevelReviewKeyActionButton;

    @FindBy(xpath = "//div[contains(@class, 'collapsibleButtons')]//span[contains(text(),'Activity Appears to be NOT Unusual')]")
    private WebElement activityNotUnsualKeyActionButton;

    @FindBy(xpath = "//div[contains(@class, 'collapsibleButtons')]//span[contains(text(),'Activity Appears to be Unusual')]")
    private WebElement activityUnsualKeyActionButton;

    @FindBy(xpath = "//div[contains(@class, 'collapsibleButtons')]//span[contains(text(),'Chief Compliance Officer Review')]")
    private WebElement chiefComplianceOfficerReviewKeyActionButton;

    @FindBy(xpath = "//div[contains(@class, 'collapsibleButtons')]//span[contains(text(),'SAR Required')]")
    private WebElement sarRequiredKeyActionButton;

    @FindBy(xpath = "//div[contains(@class, 'collapsibleButtons')]//span[contains(text(),'SAR Not Required')]")
    private WebElement sarNotRequiredKeyActionButton;

    @FindBy(xpath = "//div[contains(@class, 'collapsibleButtons')]//span[contains(text(),'Create FinCEN Disclosure')]")
    private WebElement createFincenDisclosureKeyActionButton;

    @FindBy(xpath = "//div[contains(@class, 'collapsibleButtons')]//span[contains(text(),'Closed')]")
    private WebElement closedKeyActionButton;

    @FindBy(xpath = "//div[contains(@class, 'collapsibleButtons')]//span[contains(text(),'Reopen')]")
    private WebElement reopenRtmKeyActionButton;

    @FindBy(xpath = "//span[contains(@class,'AssignedTo') and contains(@class,'Right')]")
    private WebElement assignedToUserRTM;

    @FindBy(xpath = "//span[contains(@class,'ClosedBy') and contains(@class,'Right')]")
    private WebElement closedByRTM;

    @FindBy(xpath = "//span[contains(@class,'ClosedOn') and contains(@class,'Right')]")
    private WebElement closedOnRTM;

    @FindBy(xpath = "//h3[./a[contains(@id, 'AssembleCase')]]")
    private WebElement assembleViewCaseInformationHeader;

    public boolean verifyCaseCreatedSuccessfully() {
        String successLabelCorrect = "CFG-20009 - Workflow action completed. ";
        return successLabel.getText().matches(successLabelCorrect);
    }

    public String getAssignedToValue() {
        return assignedTo.getAttribute("value");
    }

    public void openCaseManagementSection() {
        caseManagementLabel.click();
    }

    public void fillCommentFieldWithDefaultText() {
        commentField.sendKeys("Test comment");
    }

    public void fillCommentField(String commentText) {
        commentField.sendKeys(commentText);
    }

    public boolean isCorrectStatusPresent(String status) {
        String path = "//a[contains(@id,'KeyAction')][contains(text(),'" + status + "')]";
        waits.waitForElementVisibility(statusLabel);
        return utils.isElementPresent(By.xpath(path));
    }

    public boolean isCorrectButtonPresent(String action) {
        String path = "//span[contains(text(),'" + action + "')]";
        return utils.isElementPresent(By.xpath(path));
    }

    public boolean isCorrectIconPresent(String iconName) {
        if (iconName.equals("Link selected alert(s) to the current case")) {
            iconName = "link Alert to current Case";
        }
        String path = "//img[contains(@alt,'" + iconName + "')]";
        return utils.isElementPresent(By.xpath(path));
    }

    public void getCaseIdFromMainContent() {
        waits.waitForElementVisibility(getHeader());
        String caseId = caseIdentifier.getAttribute("value");
        scenarioDataContainer.putValue("caseId", caseId);
    }

    public void getAlternativeCaseIdFromMainContent() {
        String altCaseID = alternativeCaseIdentifier.getAttribute("value");
        scenarioDataContainer.putValue("altCaseId", altCaseID);
    }

    public boolean isAppropriateLinkedAlertStatusPresent(String status) {
        int row = 1;
        while (row <= 20) {
            String path = "(//tr/td[contains(text(),'" + status + "')]/preceding-sibling::td[contains(concat('"
                    + " ',normalize-space(@class),' '),'ALERT_IDENTIFIER')]/a[contains(text(),'"
                    + scenarioDataContainer.getValue("alertId") + "')])[" + row + "]";
            waits.waitForElementVisibility(By.xpath(path));
            if (utils.isElementPresent(By.xpath(path))) {
                return true;
            }
            row++;
        }
        return false;
    }

    public void fillDescriptionField() {
        waits.waitForElementVisibility(descriptionField);
        descriptionField.clear();
        String uniqueText = utils.getTextWithUniqueTimestamp("Test text");
        descriptionField.sendKeys(uniqueText);
        scenarioDataContainer.putValue("sampleText", uniqueText);
        waits.waitForElementToBeClickableAndClick(updateCaseDetailsButton);
    }

    public boolean isTextEnteredDuringEditionPresent() {
        String updatedDescriptionFieldPath = "//textarea[contains(text(),'"
                + scenarioDataContainer.getValue("sampleText") + "')]";
        return utils.isElementPresent(By.xpath(updatedDescriptionFieldPath));
    }

    public boolean isUpdateCaseDetailsButtonPresent() {
        return utils.isElementPresent(updateCaseDetailsButton);
    }

    public void getIntoCardsTab() {
        waits.waitForElementToBeClickableAndClick(entitiesTab);
        waits.waitForElementToBeClickableAndClick(cardsTab);
    }

    public boolean isAppropriateCardPresent() {
        String path = "//a[contains(text(),'" + scenarioDataContainer.getValue("cardNumber") + "')]";
        waits.waitForElementVisibility(getHeader());
        waits.waitForElementVisibility(cardsSection);
        return utils.isElementPresent(By.xpath(path));
    }

    public void clickCurrentAlertButton() {
        waits.waitForElementToBeClickableAndClick(currentAlertButton);
    }

    public void clickLinkAlertToTheCaseButton() {
        waits.waitForElementToBeClickableAndClick(linkAlertToTheCaseButton);
    }

    public void fillSearchAlertIdField(String id) {
        searchAlertId.clear();
        searchAlertId.sendKeys(id);
    }

    public void clickSearch() {
        waits.waitForElementToBeClickableAndClick(searchButton);
    }

    public void selectFirstAvailableAlert() {
        waits.waitForElementToBeClickableAndClick(firstAvailableToSelectAlert);
    }

    public void fillSearchAlertIdFieldWithSpecificId() {
        searchAlertId.clear();
        searchAlertId.sendKeys(scenarioDataContainer.getValue("alertId"));
    }

    public void clickOnRelatedAlertsTab() {
        waits.waitForElementToBeClickableAndClick(relatedAlertsTab);
    }

    public void getAlertIdFromFirstAlertInRelatedAlertsTab() {
        waits.waitForElementVisibility(previousNextButton);
        String alertId = firstAlert.getText();
        scenarioDataContainer.putValue("alertId", alertId);
    }

    public void clickSave() {
        waits.waitForElementToBeClickableAndClick(saveButton);
    }

    public void clickSaveNote() {
        waits.waitForElementToBeClickableAndClick(saveNoteButton);
    }

    public void searchAlertInStatusUsingSubsearcher(String status) {
        waits.waitForElementVisibility(previousNextButton);
        waits.waitForElementVisibility(statusSubsearcher);
        statusSubsearcher.sendKeys(status);
        waits.waitForElementToBeClickableAndClick(statusSubsearcherArrow);
    }

    public void chooseLinkAlertToCurrentCaseIcon() {
        waits.waitForElementToBeClickableAndClick(linkAlertToCurrentCaseButton);
    }

    public void getFirstAlertId() {
        waits.waitForElementVisibility(previousNextButton);
        String alertId = firstAlert.getText();
        scenarioDataContainer.putValue("alertId", alertId);
    }

    public void clickOnCurrentAlertsTab() {
        waits.waitForElementToBeClickableAndClick(currentAlertsTab);
    }

    public boolean isAppropriateAlertIdPresent() {
        waits.waitForElementVisibility(previousNextButton);
        String path = "//a[contains(text(),'" + scenarioDataContainer.getValue("alertId") + "')]";
        return utils.isElementPresent(By.xpath(path));
    }

    public void selectFirstAvailableAlertInRelatedAlertTab() {
        waits.waitForProcessingToFinish(processingTable);
        waits.waitForElementToBeClickableAndClick(firstAlert);
    }

    public void selectCaseAction(String action) {
        String path = "//a[contains(@class,'textbutton')]/span[contains(text(),'" + action + "')]";
        WebElement element = driver.findElement(By.xpath(path));
        JavascriptExecutor je = (JavascriptExecutor) driver;
        je.executeScript("arguments[0].scrollIntoView(true);", element);
        waits.waitForElementToBeClickable(element);
        je.executeScript("arguments[0].click();", element);
    }

    private void keyAction(WebElement action) {
        waits.waitForElementToBeClickable(action);
        new Actions(driver)
                .moveToElement(action)
                .pause(3000)
                .click(action)
                .build()
                .perform();
    }

    public void selectCaseKeyAction(String action) {
        Actions actionLinkNewCase = new Actions(driver);
        actionLinkNewCase.moveToElement(anyKeyActionButton).perform();
        switch (action) {
            case "Close":
                keyAction(closeKeyActionButton);
                break;
            case "Re-Open":
                keyAction(reopenKeyActionButton);
                break;
            default:
                System.out.println("Action not found");
                break;
        }
    }

    public void fillRequiredToLinkCaseToNewMinorGroupField() {
        waits.waitForElementVisibility(minorGroupNameField);
        String uniqueText = utils.getTextWithUniqueTimestamp("Test text");
        minorGroupNameField.sendKeys(uniqueText);
        scenarioDataContainer.putValue("sampleText", uniqueText);
    }

    public boolean isRememberedCardPresent() {
        waits.waitForElementVisibility(cardsSection);
        if (utils.isElementPresent(noRecordsFoundLabel)) {
            return false;
        } else {
            String path = "//td[contains(@class,'CARD_NUMBER')]/a[contains(text(),'"
                    + scenarioDataContainer.getValue("cardNumber") + "')]";
            waits.waitForElementVisibility(firstEntitiesRow);
            return utils.isElementPresent(By.xpath(path));
        }
    }

    public boolean isWorkflowSuccessMsgPresent() {
        String path = "//p[contains(text(), 'Workflow action completed')]";
        return utils.isElementPresent(By.xpath(path));
    }

    public void selectUserToWhomCaseWillBeAssigned(String userName) {
        String name = "%" + userName + "%";
        userNameField.clear();
        userNameField.sendKeys(name);
        waits.waitForElementToBeClickableAndClick(searchButton);
        waits.waitForElementToBeClickableAndClick(userNameButton);
    }

    public boolean isCaseAssignToUser(String user) {
        if (!utils.isElementPresent(assignment)) {
            waits.waitForElementToBeClickableAndClick(caseManagementLabel);
        }
        if (user.equals("admin")) {
            user = "admin lastname";
        }
        String path = "//span[label[contains(text(),'Assigned To')]]"
                + "/following-sibling::span/span[contains(text(),'" + user + "')]";
        return utils.isElementPresent(By.xpath(path));
    }

    public void navigateToSpecifiedTabInContentTab(String tabName) {
        String partOfName = tabName.substring(0, 3);
        String path = "//a[contains(@id,'" + partOfName + "')][contains(text(),'" + tabName + "')]";
        waits.waitForElementToBeClickableAndClick(By.xpath(path));
    }

    public void getFirstAttachedDocumentName() {
        waits.waitForElementVisibility(firstAttachedFilesRow);
        scenarioDataContainer.putValue("documentName", firstAttachedDocumentName.getText());
    }

    public void deleteFirstAttachedDocumentUsingTrashIcon() {
        waits.waitForElementToBeClickableAndClick(firstDeleteTrashIcon);
    }

    public boolean isRememberedDocumentPresentOnCasePage() {
        waits.waitForProcessingToFinish(processingTable);
        waits.waitForElementVisibility(attachedFileSection);

        String rememberedComment = scenarioDataContainer.getValue("documentComment");
        By commentInSpan = By.xpath("//table[contains(@id,'Attached')]//td[contains(@class,'Comment')]"
                + "//span[contains(text(),'" + rememberedComment + "')]");
        By commentInTextarea = By.xpath("//table[contains(@id,'Attached')]//td[contains(@class,'Comment')]"
                + "//textarea[contains(@name,'DESCRIPTION') and contains(text(),'" + rememberedComment + "')]");

        return utils.isElementPresent(commentInSpan) || utils.isElementPresent(commentInTextarea);
    }

    public void getCaseTypeSubType() {
        waits.waitForElementVisibility(caseTypeSubType);
        scenarioDataContainer.putValue("caseTypeSubType", caseTypeSubType.getText());
    }

    public void clickChangeCaseTypeButton() {
        waits.waitForElementToBeClickableAndClick(changeCaseTypeButton);
    }

    public void fillRequiredToChangeCaseTypeFields() {
        waits.waitForElementToBeClickableAndClick(typeSubTypeDropdown);
        if (utils.isElementPresent(typeSubTypeDropdownSelectedOptionAmlCb)
                || utils.isElementPresent(typeSubTypeDropdownSelectedOptionAmlSa)) {
            waits.waitForElementToBeClickableAndClick(typeSubTypeDropdownOptionToSelectAml);
            scenarioDataContainer.putValue("typeSubType", typeSubTypeDropdownOptionToSelectAml.getText());
        } else {
            waits.waitForElementToBeClickableAndClick(typeSubTypeDropdownOptionToSelectAmlSa);
            scenarioDataContainer.putValue("typeSubType", typeSubTypeDropdownOptionToSelectAmlSa.getText());
        }
    }

    public void clickAllUnlinkIcons() {
        utils.clickElementUntilIsPresented(unlinkIcon, initCommonNetRevealPage().getErrorOrWarningMessageWebElement());
    }

    public void clickAttachFileButton() {
        waits.waitForElementToBeClickableAndClick(attachFileButton);
    }

    public void fillRequiredToAttachFileFields() {
        waits.waitForProcessingToFinish(processingTable);
        String fileName = "Test.jpg";
        String uniqueText = utils.getTextWithUniqueTimestamp(fileName);
        scenarioDataContainer.putValue("documentComment", uniqueText);
        File file = new File(Config.getAttachmentsTestFilesFolderPath() + File.separator + fileName);

        WebElement droparea = driver.findElement(By.xpath("//div[contains(@id,'drag')]"));
        Utils.dropFileInDragAndDropField(file, droparea, 0, 0);
        attachedDocumentComment.sendKeys(uniqueText);
    }

    public void clickContinue() {
        waits.waitForElementToBeClickableAndClick(continueButton);
    }

    public boolean isRememberedTypeSubTypePresent() {
        String path = "//span[contains(@class,'TypeSubType')]/span[contains(text(),'"
                + scenarioDataContainer.getValue("typeSubType") + "')]";
        return utils.isElementPresent(By.xpath(path));
    }

    public void makeSureThatCaseHasDescription() {
        if (descriptionField.getText().equals("")) {
            descriptionField.sendKeys(utils.getTextWithUniqueTimestamp("Test text"));
        }
    }

    public void navigateToSpecifiedTabInSubjectsTab(String tabName) {
        if (utils.isElementPresent(processing)) {
            waits.waitForElementInvisibility(processing);
        }
        Actions action = new Actions(driver);
        action.moveToElement(subjectsHover)
                .build()
                .perform();
        String path = "//a[contains(@id,'EIM_ViewAssemble')]/span[contains(text(),'" + tabName + "')]";
        waits.waitForElementToBeClickableAndClick(By.xpath(path));
    }

    public void clickPlusIconToAddAssociatedParty(String option) {
        waits.waitForProcessingToFinish(processingTable);
        String path = "//span[contains(@id,'LinkNewParty')][contains(text(),'" + option + "')]";
        Actions action = new Actions(driver);
        action.moveToElement(plusIconHover)
                .build()
                .perform();
        waits.waitForElementToBeClickableAndClick(By.xpath(path));
    }

    public void fillRequiredToAddPersonalAssociatedPartyField() {
        waits.waitForElementVisibility(associatedPartyLastNameField);
        String uniqueText = utils.getTextWithUniqueTimestamp("Test text");
        associatedPartyLastNameField.sendKeys(uniqueText);
        scenarioDataContainer.putValue("associatedPartyName", uniqueText);
    }

    public void clickSubmit() {
        waits.waitForElementToBeClickableAndClick(submitButton);
    }

    public boolean isRememberedAssociatedPartyPresent() {
        waits.waitForProcessingToFinish(processingTable);
        String associatedPartyName = scenarioDataContainer.getValue("associatedPartyName");
        return isAssociatedPartyPresentOnPage(associatedPartyName);
    }

    public boolean isAssociatedPartyPresentOnPage(String associatedPartyName) {
        String path = "//td[contains(@class,'ASSOCIATED_PARTY_NAME')]/a[contains(text(),'"
                + associatedPartyName + "')]";
        boolean isPresent = utils.isElementPresent(By.xpath(path));
        while (!isPresent && goToNextPageIfExists()) {
            waits.waitForElementVisibility(getHeader());
            isPresent = utils.isElementPresent(By.xpath(path));
        }
        return isPresent;
    }

    public boolean goToNextPageIfExists() {
        boolean disabledNextPageButtonNotExists = !utils.isElementPresent(disabledNextPageButton);
        if (disabledNextPageButtonNotExists) {
            nextPageButton.click();
        }
        return disabledNextPageButtonNotExists;
    }

    public void clickPersonIconToAddAssociatedParty(String option) {
        Actions action = new Actions(driver);
        action.moveToElement(addAssociatedPartyHover)
                .build()
                .perform();
        waits.waitForElementToBeClickableAndClick(addAssoParty);
    }

    public void navigateToTabInCaseDetailsTab(String tabName) {
        String path = "//span[contains(text(),'" + tabName + "')]";
        waits.waitForElementToBeClickableAndClick(By.xpath(path));
    }

    public void clickLinkCustomerToCaseArrow() {
        waits.waitForElementVisibility(customersSection);
        waits.waitForElementToBeClickableAndClick(linkCustomerToCaseArrow);
    }

    public void findCustomerById(String customerId) {
        waits.waitForElementVisibility(customerIdField);
        customerIdField.clear();
        customerIdField.sendKeys(customerId);
        searchButton.click();
    }

    public void getFirstAvailableCustomerName() {
        String firstCustomerName = firstAvailableToSelectCustomerName.getText();
        String customerName = firstCustomerName.substring(7);
        scenarioDataContainer.putValue("customerName", customerName);
    }

    public void getFirstAvailableCustomerId() {
        String firstCustomerId = firstAvailableToSelectCustomerId.getText();
        scenarioDataContainer.putValue("customerId", firstCustomerId);
    }

    public void selectFirstAvailableCustomer() {
        waits.waitForElementToBeClickableAndClick(firstAvailableToSelectCustomerName);
    }

    public boolean isRememberedCustomerPresent() {
        waits.waitForElementVisibility(customersSection);
        waits.waitForProcessingToFinish(processingTable);
        if (utils.isElementPresent(noRecordsFoundLabel)) {
            return false;
        } else {
            String path = "//td[contains(@class,'CUSTOMER_NAME')]/a[contains(text(),'"
                    + scenarioDataContainer.getValue("customerName") + "')]";
            waits.waitForElementVisibility(firstEntitiesRow);
            return utils.isElementPresent(By.xpath(path));
        }
    }

    public boolean isRememberedCustomerIdPresent() {
        waits.waitForElementVisibility(customersSection);
        if (utils.isElementPresent(noRecordsFoundLabel)) {
            return false;
        } else {
            String path = "//td[contains(@class,'CUSTOMER_SOURCE_REF_ID') and contains(text(),'"
                    + scenarioDataContainer.getValue("customerId") + "')]";
            waits.waitForProcessingToFinish(processingTable);
            return utils.isElementPresent(By.xpath(path));
        }
    }

    public void selectRememberedCustomer() {
        String path = "//td[contains(@class,'CUSTOMER_NAME')]/a[contains(text(),'"
                + scenarioDataContainer.getValue("customerName") + "')]";
        waits.waitForElementVisibility(firstEntitiesRow);
        waits.waitForElementToBeClickableAndClick(By.xpath(path));
    }

    public boolean isCorrespondenceDisplayed(String template) {
        return utils.isElementPresent(By.xpath("//span[contains(text(),'" + template + "')]"));
    }

    public void clickPersonIconToLinkCustomer() {
        waits.waitForElementToBeClickableAndClick(personIconLinkCustomer);
    }

    public void getCaseName() {
        waits.waitForElementVisibility(caseNameField);
        scenarioDataContainer.putValue("caseName", caseNameField.getAttribute("value"));
    }

    public boolean isRememberedAccountPresent() {
        waits.waitForElementVisibility(accountsSection);
        if (utils.isElementPresent(noRecordsFoundLabel)) {
            return false;
        } else {
            String path = "//td[contains(@class,'ACCOUNT_SOURCE_REF_ID')]/a[contains(text(),'"
                    + scenarioDataContainer.getValue("accountId") + "')]";
            waits.waitForElementVisibility(firstEntitiesRow);
            return utils.isElementPresent(By.xpath(path));
        }
    }

    public void selectRememberedAccount() {
        String path = "//td[contains(@class,'ACCOUNT_SOURCE_REF_ID')]/a[contains(text(),'"
                + scenarioDataContainer.getValue("accountId") + "')]";
        waits.waitForElementToBeClickableAndClick(By.xpath(path));
    }

    public void clickLinkAccountToCaseArrow() {
        waits.waitForElementToBeClickableAndClick(linkAccountToCaseArrow);
    }

    public void clickLinkTransactionToCaseArrow() {
        waits.waitForElementToBeClickableAndClick(linkTransactionToCaseArrow);
    }

    public void findAccountByName(String accountName) {
        waits.waitForElementVisibility(accountNameField);
        accountNameField.clear();
        accountNameField.sendKeys(accountName);
        searchButton.click();
    }

    public void findTransactionById(String id) {
        waits.waitForElementVisibility(transactionIdField);
        accountNameField.clear();
        accountNameField.sendKeys(id);
        searchButton.click();
    }

    public void getFirstAvailableAccountName() {
        String firstAccountName = firstAvailableToSelectAccount.getText();
        String accountName = firstAccountName.substring(7);
        scenarioDataContainer.putValue("accountId", accountName);
    }

    public void selectFirstAvailableAccount() {
        waits.waitForElementVisibility(firstEntitiesRow);
        waits.waitForElementToBeClickableAndClick(firstAvailableToSelectAccount);
    }

    public void selectFirstAvailableTransaction() {
        waits.waitForElementVisibility(firstEntitiesRow);
        waits.waitForElementToBeClickableAndClick(firstAvailableTransaction);
    }

    public boolean isRememberedTransactionPresent() {
        waits.waitForElementVisibility(transactionsSection);
        if (utils.isElementPresent(noRecordsFoundLabel)) {
            return false;
        } else {
            String path = "//td[contains(@class,'SOURCE_TXN_NUM')]/a[contains(text(),'"
                    + scenarioDataContainer.getValue("transactionId") + "')]";
            waits.waitForElementVisibility(firstEntitiesRow);
            return utils.isElementPresent(By.xpath(path));
        }
    }

    public void selectRememberedTransaction() {
        String path = "//td[contains(@class,'SOURCE_TXN_NUM')]/a[contains(text(),'"
                + scenarioDataContainer.getValue("transactionId") + "')]";
        waits.waitForElementToBeClickableAndClick(By.xpath(path));
    }

    public void clickLinkCardToCaseArrow() {
        waits.waitForElementToBeClickableAndClick(linkCardToCaseArrow);
    }

    public void findCardByName(String cardName) {
        waits.waitForElementVisibility(cardNameField);
        cardNameField.clear();
        cardNameField.sendKeys(cardName);
        searchButton.click();
    }

    public void getFirstCardNumberAvailableToSelect() {
        String cardNumber = firstCardNumberAvailableToSelect.getText();
        String selectedCardNumber = cardNumber.substring(7);
        scenarioDataContainer.putValue("cardNumber", selectedCardNumber);
    }

    public void selectFirstCard() {
        waits.waitForElementToBeClickableAndClick(firstCardNumberAvailableToSelect);
    }

    public void selectRememberedCard() {
        String path = "//td[contains(@class,'CARD_NUMBER')]/a[contains(text(),'"
                + scenarioDataContainer.getValue("cardNumber") + "')]";
        waits.waitForElementToBeClickableAndClick(By.xpath(path));
    }

    public void clickLinkEmployeeToCaseButton() {
        waits.waitForElementToBeClickableAndClick(linkEmployeeToCaseButton);
    }

    public void findEmployeeById(String employeeId) {
        waits.waitForElementVisibility(employeeIdField);
        employeeIdField.clear();
        employeeIdField.sendKeys(employeeId);
        searchButton.click();
    }

    public void getFirstEmployeeNameAvailableToSelect() {
        String employeeName = firstEmployee.getText();
        String selectedEmployee = employeeName.substring(7);
        scenarioDataContainer.putValue("employeeName", selectedEmployee);
    }

    public void selectFirstEmployee() {
        waits.waitForElementToBeClickableAndClick(firstEmployee);
    }

    public boolean isRememberedEmployeePresent() {
        waits.waitForElementVisibility(employeesSection);
        if (utils.isElementPresent(noRecordsFoundLabel)) {
            return false;
        } else {
            String path = "//td[contains(@class,'EMPLOYEE_NAME')]/a[contains(text(),'"
                    + scenarioDataContainer.getValue("employeeName") + "')]";
            waits.waitForElementVisibility(firstEntitiesRow);
            return utils.isElementPresent(By.xpath(path));
        }
    }

    public void clickPersonIconToLinkEmployee() {
        waits.waitForElementToBeClickableAndClick(personIconLinkEmployee);
    }

    public void selectFirstCheckbox() {
        waits.waitForElementVisibility(firstEntitiesRow);
        waits.waitForElementToBeClickable(firstCheckbox);
        firstCheckbox.click();
    }

    public void fillRequiredToCreateNewCaseFields() {
        waits.waitForElementVisibility(createCaseNameField);
        createCaseNameField.sendKeys(utils.getTextWithUniqueTimestamp("Test text"));
        scenarioDataContainer.putValue("caseName", utils.getTextWithUniqueTimestamp("Test text"));
        waits.waitForElementVisibility(caseDescriptionField);
        caseDescriptionField.sendKeys(utils.getTextWithUniqueTimestamp("Test text"));
    }

    public void clickLinkEmployeeToNewCaseIcon() {
        waits.waitForElementToBeClickableAndClick(linkEmployeeToNewCaseIcon);
    }

    public void getFirstAvailableEmployeeNameInSubjectTab() {
        waits.waitForElementVisibility(firstEmployeeName);
        scenarioDataContainer.putValue("employeeName", firstEmployeeName.getText());
    }

    public void selectFirstAvailableEmployee() {
        waits.waitForElementToBeClickableAndClick(firstEmployeeName);
    }

    public void clickLinkEmployeeToExistingCaseIcon() {
        waits.waitForElementToBeClickableAndClick(linkEmployeeToExistingCaseIcon);
    }

    public void findCaseById(String caseId) {
        waits.waitForElementVisibility(caseIdField);
        caseIdField.clear();
        caseIdField.sendKeys(caseId);
        searchButton.click();
    }

    public void getFirstCaseNameAvailableToSelect() {
        String caseName = firstCaseName.getText();
        String selectedCaseName = caseName.substring(7);
        scenarioDataContainer.putValue("caseName", selectedCaseName);
    }

    public void selectFirstCase() {
        waits.waitForElementToBeClickableAndClick(firstCaseName);
    }

    public void selectAnotherCaseThanRememberedOneAndSaveItsName() {
        waits.waitForProcessingToFinish(processingTable);
        By caseNameToAvoidXpath = By.xpath("(//td[contains(@class,'SELECT_CASE')]/a[not(contains(@title,'"
                + scenarioDataContainer.getValue("caseName") + "'))])[1]");
        String newCaseName = driver.findElement(caseNameToAvoidXpath).getText();
        scenarioDataContainer.putValue("caseName", newCaseName);
        waits.waitForElementToBeClickableAndClick(caseNameToAvoidXpath);
    }

    public void clickLinkAssociatedPartyButton() {
        waits.waitForElementToBeClickableAndClick(linkAssociatedPartyButton);
    }

    public void findAssociatedPartyByName(String associatedPartyName) {
        waits.waitForElementVisibility(associatedPartyNameField);
        associatedPartyNameField.clear();
        associatedPartyNameField.sendKeys(associatedPartyName);
        searchButton.click();
    }

    public void getFirstAssociatedPartyName() {
        waits.waitForElementVisibility(firstAssociatedParty);
        scenarioDataContainer.putValue("associatedPartyName", firstAssociatedParty.getText());
    }

    public void selectFirstAssociatedParty() {
        waits.waitForElementToBeClickableAndClick(firstAssociatedParty);
    }

    public void selectAssociatedParty() {
        waits.waitForElementToBeClickableAndClick(selectFirstAssociatedParty);
    }

    public void clickMainActionButtonWithOption(String option) {
        Actions actions = new Actions(driver);
        actions.moveToElement(mainActionHover)
                .build()
                .perform();
        String path = "//img[@alt='" + option + "']";
        waits.waitForElementToBeClickableAndClick(By.xpath(path));
    }

    public void clickPersonIconToLinkAssociatedParty() {
        waits.waitForElementToBeClickableAndClick(personIconLinkAssoParty);
    }

    public void getFirstSelectAssociatedPartyName() {
        String associatedPartyName = selectFirstAssociatedParty.getText();
        String selectedAssociatedParty = associatedPartyName.substring(7);
        scenarioDataContainer.putValue("associatedPartyName", selectedAssociatedParty);
    }

    public void selectRememberedAssociatedParty() {
        String path = "//td[contains(@class,'ASSOCIATED_PARTY_NAME')]/a[contains(text(),'"
                + scenarioDataContainer.getValue("associatedPartyName") + "')]";
        waits.waitForElementToBeClickableAndClick(By.xpath(path));
    }

    public void getFirstCustomerName() {
        waits.waitForElementVisibility(firstCustomerName);
        scenarioDataContainer.putValue("customerName", firstCustomerName.getText());
    }

    public void clickFirstUnlinkButton() {
        waits.waitForProcessingToFinish(processingTable);
        waits.waitForElementToBeClickableAndClick(firstUnlinkButton);
    }

    public void unlinkDesiredTransactions(int transactionCount) {
        if (transactionCount < 1) {
            throw new IllegalArgumentException("Transaction count must be greater than zero: " + transactionCount);
        }
        List<String> transactionIds = scenarioDataContainer.getList("transactionIds");
        if (transactionIds == null || transactionIds.isEmpty()) {
            String transactionId = scenarioDataContainer.getValue("transactionId");
            if (transactionId == null || transactionId.trim().isEmpty()) {
                throw new AssertionError("No transaction IDs were stored to unlink desired transactions");
            }
            transactionIds = Collections.singletonList(transactionId.trim());
        }
        if (transactionIds.size() < transactionCount) {
            throw new AssertionError("Requested to unlink " + transactionCount
                    + " transaction(s), but only " + transactionIds.size() + " remembered transaction ID(s) are available");
        }

        List<String> unlinkedTransactionIds = new ArrayList<>();
        waits.waitForProcessingToFinish(processingTable);
        for (int i = 0; i < transactionCount; i++) {
            String transactionId = transactionIds.get(i).trim();
            By unlinkBy = By.xpath("//tr[.//td[contains(@class,'SOURCE_TXN_NUM') and normalize-space()="
                    + xpathLiteral(transactionId) + "]"
                    + " or .//td[contains(@class,'SOURCE_TXN_NUM')]//a[normalize-space()="
                    + xpathLiteral(transactionId) + "]]//img[contains(@alt,'Unlink')]");
            if (!utils.isElementPresent(unlinkBy)) {
                throw new AssertionError("No unlink action found for transaction ID: " + transactionId);
            }
            waits.waitForElementToBeClickableAndClick(unlinkBy);
            waits.waitForProcessingToFinish(processingTable);
            unlinkedTransactionIds.add(transactionId);
        }
        scenarioDataContainer.putList("unlinkedTransactionIds", unlinkedTransactionIds);
        scenarioDataContainer.putValue("transactionId", unlinkedTransactionIds.get(0));
    }

    public void generateCorrespondence(String template) {
        waits.waitForElementToBeClickableAndClick(generateCorrespondenceButton);
        By radioButtonPath = By.xpath("//input[@type='radio']/following-sibling::label[contains(text(), '"
                + template + "')]");
        waits.waitForElementToBeClickableAndClick(radioButtonPath);
        waits.waitForElementToBeClickableAndClick(continueButton);
    }

    public void getFirstAccountId() {
        waits.waitForElementVisibility(firstAvailableToSelectAccount);
        scenarioDataContainer.putValue("accountId", firstAvailableToSelectAccount.getText());
    }

    public void getFirstTransactionId() {
        waits.waitForElementVisibility(firstTransactionId);
        scenarioDataContainer.putValue("transactionId", firstTransactionId.getText());
    }

    public void getFirstCardNumber() {
        waits.waitForElementVisibility(firstCardNumber);
        scenarioDataContainer.putValue("cardNumber", firstCardNumber.getText());
    }

    public void linkCustomerIfThereIsNoCustomerLinked() {
        waits.waitForElementVisibility(customersSection);
        if (utils.isElementPresent(noRecordsFoundLabel) || !utils.isElementPresent(firstLinkedType)) {
            waits.waitForElementVisibility(customersSection);
            waits.waitForElementToBeClickableAndClick(linkCustomerToCaseArrow);
            waits.waitForElementVisibility(customerIdField);
            customerIdField.clear();
            customerIdField.sendKeys("%C%");
            searchButton.click();
            waits.waitForElementToBeClickableAndClick(firstAvailableToSelectCustomerName);
        }
    }

    public void linkAccountIfThereIsNoAccountLinked() {
        if (utils.isElementPresent(noRecordsFoundLabel) || !utils.isElementPresent(firstUnlinkButton)) {
            waits.waitForElementToBeClickableAndClick(linkAccountToCaseArrow);
            waits.waitForElementVisibility(accountNameField);
            accountNameField.clear();
            accountNameField.sendKeys("%A%");
            searchButton.click();
            waits.waitForElementVisibility(firstEntitiesRow);
            waits.waitForElementToBeClickableAndClick(firstAvailableToSelectAccount);
        }
    }

    public void linkTransactionIfThereIsNoTransactionLinked() {
        if (utils.isElementPresent(noRecordsFoundLabel) || !utils.isElementPresent(firstUnlinkButton)) {
            waits.waitForElementToBeClickableAndClick(linkTransactionToCaseArrow);
            Actions actions = new Actions(driver);
            actions.moveToElement(contentSwitchHover)
                    .build()
                    .perform();
            waits.waitForElementToBeClickableAndClick(standardTransactionOption);
            waits.waitForElementVisibility(transactionIdField);
            transactionIdField.clear();
            transactionIdField.sendKeys("%T%");
            searchButton.click();
            waits.waitForElementVisibility(firstEntitiesRow);
            waits.waitForElementToBeClickableAndClick(firstTransactionId);
            actions.moveToElement(mainActionHover)
                    .build()
                    .perform();
            waits.waitForElementToBeClickableAndClick(mainActionButtonLinkToCurrentCase);
            waits.waitForElementToBeClickableAndClick(entitiesTab);
            waits.waitForElementToBeClickableAndClick(transactionsTab);
        }
    }

    public void linkTransactionToCurrentCaseUsingWildcardAndDate(String wildcardSearch, String transactionDateBetween) {
        waits.waitForElementToBeClickableAndClick(linkTransactionToCaseArrow);
        By standardTransactionOptionBy = By.xpath("//a[contains(@title,'Select Transactions')]/span");
        if (!driver.findElements(standardTransactionOptionBy).isEmpty()) {
            waits.waitForElementToBeClickableAndClick(standardTransactionOptionBy);
        }
        waits.waitForElementVisibility(transactionIdField);
        transactionIdField.clear();
        transactionIdField.sendKeys(wildcardSearch);
        fillTransactionDateBetweenIfPresent(transactionDateBetween);
        txnSubmitButton.click();
        selectFirstCheckbox();
        getFirstTransactionId();
        By mainActionButtonBy = By.xpath("//a[contains(@id,'MainActionButton')]/img");
        if (!driver.findElements(mainActionButtonBy).isEmpty()) {
            waits.waitForElementToBeClickableAndClick(mainActionButtonBy);
        }
        waits.waitForElementToBeClickableAndClick(mainActionButtonLinkToCurrentCase);
    }

    public void linkTransactionsToCurrentCaseUsingWildcardAndDate(String wildcardSearch, String transactionDateBetween,
                                                                   int transactionCount) {
        if (transactionCount < 1) {
            throw new IllegalArgumentException("Transaction count must be greater than zero: " + transactionCount);
        }
        waits.waitForElementToBeClickableAndClick(linkTransactionToCurrentCaseArrow);
        By standardTransactionOptionBy = By.xpath("//a[contains(@title,'Select Transactions')]/span");
        if (!driver.findElements(standardTransactionOptionBy).isEmpty()) {
            waits.waitForElementToBeClickableAndClick(standardTransactionOptionBy);
        }
        waits.waitForElementVisibility(transactionIdField);
        transactionIdField.clear();
        transactionIdField.sendKeys(wildcardSearch);
        fillTransactionDateBetweenIfPresent(transactionDateBetween);
        txnSubmitButton.click();
        selectAvailableTransactionsAndRememberIds(transactionCount);
        By mainActionButtonBy = By.xpath("//a[contains(@id,'MainActionButton')]/img");
        if (!driver.findElements(mainActionButtonBy).isEmpty()) {
            waits.waitForElementToBeClickableAndClick(mainActionButtonBy);
        }
        waits.waitForElementToBeClickableAndClick(mainActionButtonLinkToCurrentCase);
    }

    private void selectAvailableTransactionsAndRememberIds(int transactionCount) {
        waits.waitForElementToBeClickable(firstCheckbox);
        List<WebElement> transactionIds = driver.findElements(By.xpath("//td[contains(@class,'SOURCE_TXN_NUM')]/a"));
        List<WebElement> transactionCheckboxes = driver.findElements(By.xpath("//td[contains(@class,'check')]"
                + "/label[contains(@class,'checkbox')]"));

        if (transactionIds.size() < transactionCount || transactionCheckboxes.size() < transactionCount) {
            throw new NoSuchElementException("Expected at least " + transactionCount
                    + " transactions available for current case link, but found "
                    + Math.min(transactionIds.size(), transactionCheckboxes.size()));
        }

        List<String> selectedTransactionIds = new ArrayList<>();
        for (int i = 0; i < transactionCount; i++) {
            selectedTransactionIds.add(transactionIds.get(i).getText().trim());
            waits.waitForElementToBeClickableAndClick(transactionCheckboxes.get(i));
        }
        scenarioDataContainer.putList("transactionIds", selectedTransactionIds);
        scenarioDataContainer.putValue("transactionId", selectedTransactionIds.get(0));
    }

    private void fillTransactionDateBetweenIfPresent(String transactionDateBetween) {
        if (transactionDateBetween == null || transactionDateBetween.trim().isEmpty()) {
            return;
        }
        By byLabel = By.xpath("//label[normalize-space()='Transaction Date Between']/following::input[1]");
        WebElement dateInput = null;
        if (!driver.findElements(byLabel).isEmpty()) {
            dateInput = driver.findElements(byLabel).get(0);
        }
        if (dateInput == null) {
            return;
        }
        waits.waitForElementToBeClickable(dateInput);
        dateInput.clear();
        dateInput.sendKeys(transactionDateBetween);
        dateInput.sendKeys(Keys.ESCAPE);
    }

    private String xpathLiteral(String value) {
        if (!value.contains("'")) {
            return "'" + value + "'";
        }
        if (!value.contains("\"")) {
            return "\"" + value + "\"";
        }
        return "concat('" + value.replace("'", "', \"'\", '") + "')";
    }



    public void linkCardIfThereIsNoCardLinked() {
        if (utils.isElementPresent(noRecordsFoundLabel)) {
            waits.waitForElementToBeClickableAndClick(linkCardToCaseArrow);
            waits.waitForElementVisibility(cardNameField);
            cardNameField.clear();
            cardNameField.sendKeys("%C%");
            searchButton.click();
            waits.waitForElementToBeClickableAndClick(firstCardNumberAvailableToSelect);
        }
    }

    public void linkEmployeeIfThereIsNoEmployeeLinked() {
        if (utils.isElementPresent(noRecordsFoundLabel) || !utils.isElementPresent(firstUnlinkButton)) {
            waits.waitForElementToBeClickableAndClick(linkEmployeeToCaseButton);
            waits.waitForElementVisibility(employeeIdField);
            employeeIdField.clear();
            employeeIdField.sendKeys("%E%");
            searchButton.click();
            waits.waitForElementToBeClickableAndClick(firstEmployee);
        }
    }

    public void linkAssociatedPartyIfThereIsNoAssociatedPartyLinked() {
        if (utils.isElementPresent(noRecordsFoundLabel)) {
            waits.waitForElementToBeClickableAndClick(linkAssociatedPartyButton);
            waits.waitForElementVisibility(associatedPartyNameField);
            associatedPartyNameField.clear();
            associatedPartyNameField.sendKeys("%A%");
            searchButton.click();
            waits.waitForElementToBeClickableAndClick(firstAssociatedParty);
            waits.waitForElementToBeClickableAndClick(mainActionButton);
            waits.waitForElementToBeClickableAndClick(mainActionButtonLinkToCurrentCase);
            waits.waitForElementToBeClickableAndClick(subjectsTab);
            waits.waitForElementToBeClickableAndClick(otherAssociatedPartiesTab);
        }
    }

    public void searchAndlinkAssociatedParty() {
        waits.waitForElementVisibility(associatedPartyNameField);
        associatedPartyNameField.clear();
        associatedPartyNameField.sendKeys("%0%");
        searchButton.click();
        selectAssociatedParty();
    }

    public void clickAddNoteButton() {
        waits.waitForElementToBeClickableAndClick(addNoteButton);
    }

    public void fillRequiredToAddNoteFields() {
        String uniqueText = utils.getTextWithUniqueTimestamp("Test Test");
        commentNoteField.sendKeys(uniqueText);
        scenarioDataContainer.putValue("sampleText", uniqueText);
    }

    public boolean isCorrectNotePresent() {
        String path = "//td[contains(@class,'Note')]/textarea[contains(text(),'"
                + scenarioDataContainer.getValue("sampleText") + "')]";
        waits.waitForElementVisibility(firstNote);
        return utils.isElementPresent(By.xpath(path));
    }

    public boolean isMostRecentNoteWithAuthorPresent() {
        String firstNoteRowPath = "(//tr[contains(@id,'CaseContentNote')])[1]";
        String notePath = firstNoteRowPath + "//td[contains(@class,'Note')]/textarea[contains(text(),'"
                + scenarioDataContainer.getValue("sampleText") + "')]";
        String authorPath = firstNoteRowPath + "//td[contains(@class,'Author')][normalize-space(.)!='']";
        waits.waitForElementVisibility(firstNote);
        return utils.isElementPresent(By.xpath(notePath)) && utils.isElementPresent(By.xpath(authorPath));
    }

    public void clickLinkCaseToCaseArrow() {
        waits.waitForElementToBeClickableAndClick(linkCaseToCaseArrow);
    }

    public boolean isRememberedCasePresent() {
        String caseName = scenarioDataContainer.getValue("caseName");
        if (caseName.length() > 25) {
            caseName = caseName.substring(0, 24);
        }
        String caseNameXPath = "//td[contains(@class,'CASE_IDENTIFIER')][contains(text(),'" + caseName + "')]";
        boolean isPresent = utils.isElementPresent(By.xpath(caseNameXPath));
        while (!isPresent && goToNextPageIfExists()) {
            waits.waitForElementVisibility(getHeader());
            isPresent = utils.isElementPresent(By.xpath(caseNameXPath));
        }
        return isPresent;
    }

    public boolean isRememberedCaseNamePresent() {
        int i = 2;
        Boolean found = false;
        waits.waitForElementVisibility(casesSection);
        waits.waitForProcessingToFinish(processingTable);
        if (utils.isElementPresent(noRecordsFoundLabel)) {
            return false;
        } else {
            String caseName = scenarioDataContainer.getValue("caseName");
            if (caseName.length() > 25) {
                caseName = caseName.substring(0, 24);
            }
            waits.waitForElementVisibility(firstEntitiesRow);
            String path = "//td[contains(@class,'ASSOC_CASE_NAME')]/a[contains(text(),'" + caseName + "')]";
            boolean isNextPagePresent = utils.isElementPresent(nextPageButton);
            if (!isNextPagePresent) {
                return utils.isElementPresent(By.xpath(path));
            } else {
                while (isNextPagePresent) {
                    try {
                        waits.waitForProcessingToFinish(processingTable);
                        Thread.sleep(2000);
                    } catch (InterruptedException e) {
                        e.printStackTrace();
                    }
                    if (utils.isElementPresent(By.xpath(path))) {
                        return utils.isElementPresent(By.xpath(path));
                    }
                    if (utils.isElementPresent(nextPageButton) && nextPageButton.isDisplayed()) {
                        nextPageButton.click();
                        try {
                            waits.waitForProcessingToFinish(processingTable);
                            Thread.sleep(2000);
                        } catch (InterruptedException e) {
                            e.printStackTrace();
                        }
                    }
                    isNextPagePresent = utils.isElementPresent(nextPageButton);
                }
            }
            return utils.isElementPresent(By.xpath(path));
        }
    }

    public boolean isRememberedLinkedCasePresent() {
        String caseId = scenarioDataContainer.getValue("caseName");
        String path = "//td[contains(@class,'CASE_IDENTIFIER') and contains(text(),'" + caseId + "')]";
        return utils.isElementPresent(By.xpath(path));
    }

    public void searchRememberedCaseUsingFilterCell() {
        waits.waitForElementVisibility(caseNameFilterCell);
        caseNameFilterCell.clear();
        String caseName = scenarioDataContainer.getValue("caseName");
        if (caseName.length() > 25) {
            caseName = caseName.substring(0, 24);
        }
        caseNameFilterCell.sendKeys(caseName);
    }

    public void getFirstCaseName() {
        waits.waitForElementVisibility(firstAvailableCase);
        scenarioDataContainer.putValue("caseName", firstAvailableCase.getText());
    }

    public void changeRelationshipType() {
        waits.waitForElementVisibility(firstLinkedType);
        String firstLinkedTypeText = firstLinkedType.getText();
        waits.waitForElementToBeClickableAndClick(firstLinkedTypeCloud);
        waits.waitForElementToBeClickableAndClick(linkedTypeDropdown);
        if (firstLinkedTypeText.equals("Unknown")) {
            waits.waitForElementToBeClickableAndClick(linkedTypeSuspect);
            scenarioDataContainer.putValue("linkedType", "Suspect");
        } else {
            waits.waitForElementToBeClickableAndClick(linkedTypeUnknown);
            scenarioDataContainer.putValue("linkedType", "Unknown");
        }
        waits.waitForElementToBeClickableAndClick(updateRelationshipType);
    }

    public void changeRelationshipType(String newRelationshipType) {
        waits.waitForElementVisibility(firstLinkedTypeIcon);
        String firstLinkedTypeText = firstLinkedType.getText();
        scenarioDataContainer.putValue("previousRelationshipType", firstLinkedTypeText);
        scenarioDataContainer.putValue("newRelationshipType", newRelationshipType);
        waits.waitForElementToBeClickableAndClick(firstLinkedTypeIcon);
        utils.chooseValueFromSelectDropdown(linkedTypeDropdown, newRelationshipType);
        waits.waitForElementVisibility(linkedTypeDropdown);
        waits.waitForElementToBeClickableAndClick(updateRelationshipType);
    }

    public boolean isRememberedRelationshipTypePresent() {
        String path = "//tr[1]/td[contains(@class,'LINK_CODE')][contains(text(),'"
                + scenarioDataContainer.getValue("linkedType") + "')]";
        waits.waitForElementVisibility(firstEntitiesRow);
        return utils.isElementPresent(By.xpath(path));
    }

    public boolean isRelationshipTypeChanged() {
        waits.waitForProcessingToFinish(processingTable);
        waits.waitForElementVisibility(firstLinkedTypeIcon);
        String firstLinkedTypeText = firstLinkedType.getText();
        String previousLinkedTypeText = scenarioDataContainer.getValue("previousRelationshipType");
        String expectedLinkedTypeText = scenarioDataContainer.getValue("newRelationshipType");
        boolean isCurrentRelationshipDifferentThanPreviousOne = !firstLinkedTypeText.equals(previousLinkedTypeText);
        boolean isCurrentRelationshipAsExpected = firstLinkedTypeText.equals(expectedLinkedTypeText);
        if (!isCurrentRelationshipDifferentThanPreviousOne) {
            logger.error("Current relationship type is not different that the previous one. "
                    + "Previous relationship type: '" + previousLinkedTypeText + "' Current relationship type: '"
                    + firstLinkedTypeText + "'");
        }
        if (!isCurrentRelationshipAsExpected) {
            logger.error("Current relationship type is not as expected. "
                    + "Expected relationship type: '" + expectedLinkedTypeText + "' Current relationship type: '"
                    + firstLinkedTypeText + "'");
        }
        return isCurrentRelationshipDifferentThanPreviousOne && isCurrentRelationshipAsExpected;
    }

    public void clickSendNotificationIcon() {
        waits.waitForElementToBeClickableAndClick(sendNotificationIcon);
    }

    public void selectUserToWhomNotificationWillBeSent(String user) {
        switch (user) {
            case "admin":
                user = "admin lastname";
                break;
            case "relationship_manager":
                user = "ISP Relationship Manager";
                break;
            case "aml_governance":
                user = "Governance Audit";
                break;
            case "aml_governance2":
                user = "Governance2";
                break;
            case "group_delegate":
                user = "delegate2";
                break;
            default:
                break;
        }
        waits.waitForElementVisibility(userNameField);
        userNameField.clear();
        userNameField.sendKeys("%" + user + "%");
        waits.waitForElementToBeClickableAndClick(searchButton);
        waits.waitForElementToBeClickableAndClick(firstUserNameButton);
    }

    public void fillNotificationMessage() {
        waits.waitForElementVisibility(notificationMessageField);
        String uniqueText = utils.getTextWithUniqueTimestamp("Test text");
        notificationMessageField.sendKeys(uniqueText);
        scenarioDataContainer.putValue("sampleText", uniqueText);
    }

    public void clickSend() {
        waits.waitForElementToBeClickableAndClick(sendButton);
    }

    public boolean isNotificationPresent() {
        String path = "//td[contains(@class,'CommentaryNote')]/textarea[contains(text(),'"
                + scenarioDataContainer.getValue("sampleText") + "')]";
        waits.waitForElementVisibility(firstNotificationRow);
        return utils.isElementPresent(By.xpath(path));
    }

    public void clickNewTaskButton() {
        waits.waitForElementToBeClickableAndClick(newTaskButton);
    }

    public void fillRequiredToCreateNewTaskFields() {
        waits.waitForElementVisibility(descriptionField);
        String uniqueText = utils.getTextWithUniqueTimestamp("Test text");
        descriptionField.sendKeys(uniqueText);
        scenarioDataContainer.putValue("taskDescription", uniqueText);
        waits.waitForElementVisibility(taskDueDateTime);
        taskDueDateTime.sendKeys(utils.getSampleDate());
    }

    public boolean isTaskPresent() {
        String path = "//td[contains(@class,'CaseTask_Description')]/a[contains(text(),'"
                + scenarioDataContainer.getValue("taskDescription") + "')]";
        return utils.isElementPresent(By.xpath(path));
    }

    public void clickFirstTaskDescription() {
        waits.waitForElementToBeClickableAndClick(firstTaskDescription);
    }

    public void navigateToSpecifiedTabInTaskTab(String tabName) {
        String path = "//a[contains(@id,'Task')][contains(text(),'" + tabName + "')]";
        waits.waitForElementToBeClickableAndClick(By.xpath(path));
    }

    public void clickLinkAnotherCaseToTaskButton() {
        waits.waitForElementToBeClickableAndClick(linkAnotherCaseToTaskButton);
    }

    public void getFirstCaseAvailableToSelect() {
        waits.waitForElementVisibility(firstCaseName);
        String firstCase = firstCaseName.getText().substring(7);
        scenarioDataContainer.putValue("caseName", firstCase);
    }

    public void selectFirstCaseAvailableToSelect() {
        waits.waitForElementToBeClickableAndClick(firstCaseName);
    }

    public boolean isRememberedCaseLinkedToTask() {
        waits.waitForElementVisibility(tasksSection);
        if (utils.isElementPresent(noRecordsFoundLabel)) {
            return false;
        } else {
            String caseName = scenarioDataContainer.getValue("caseName");
            if (caseName.length() > 25) {
                caseName = caseName.substring(0, 24);
            }
            String path = "//td[contains(@class,'CASE_NAME')][contains(text(),'"
                    + caseName + "')]";
            waits.waitForElementVisibility(firstEntitiesRow);
            return utils.isElementPresent(By.xpath(path));
        }
    }

    public void addATaskIfThereIsNoTaskAdded() {
        waits.waitForElementVisibility(tasksSection);
        if (utils.isElementPresent(noRowsFoundLabel)) {
            waits.waitForElementToBeClickableAndClick(newTaskButton);
            waits.waitForElementVisibility(descriptionField);
            String uniqueText = utils.getTextWithUniqueTimestamp("Test text");
            descriptionField.sendKeys(uniqueText);
            scenarioDataContainer.putValue("taskDescription", uniqueText);
            waits.waitForElementVisibility(taskDueDateTime);
            taskDueDateTime.sendKeys(utils.getSampleDate());
            waits.waitForElementToBeClickableAndClick(saveButton);
        }
    }

    public void getTaskDescriptionFromFirstAvailableTask() {
        waits.waitForElementVisibility(tasksSection);
        String taskDescription = firstTaskDescription.getText();
        scenarioDataContainer.putValue("taskDescription", taskDescription);
    }

    public void selectFirstAvailableTask() {
        waits.waitForElementVisibility(tasksSection);
        waits.waitForElementToBeClickableAndClick(firstDeleteCheckbox);
    }

    public void clickTrashIcon() {
        waits.waitForElementToBeClickableAndClick(trashIcon);
    }

    public boolean isEmailPresent() {
        waits.waitForElementVisibility(emailsSection);
        String path = "//textarea[contains(@name,'MESSAGE_BODY')][contains(text(),'"
                + scenarioDataContainer.getValue("messageBody") + "')]";
        return utils.isElementPresent(By.xpath(path));
    }

    public void clickSendEmailIcon() {
        waits.waitForElementToBeClickableAndClick(sendEmailIcon);
    }

    public void fillRequiredToSendEmailFields(String addressee) {
        waits.waitForElementVisibility(emailsSection);
        addresseeField.clear();
        addresseeField.sendKeys(addressee);
        String uniqueText = utils.getTextWithUniqueTimestamp("Test text");
        messageBodyField.clear();
        messageBodyField.sendKeys(uniqueText);
        scenarioDataContainer.putValue("messageBody", uniqueText);
    }

    public void attachDocumentIfThereIsNoDocumentsAdded() {
        waits.waitForElementVisibility(attachedFileSection);
        if (utils.isElementPresent(noRowsFoundLabel)) {
            waits.waitForElementToBeClickableAndClick(attachFileButton);
            fillRequiredToAttachFileFields();
            clickSave();
        }
    }

    public void searchRememberedAlertIdUsingSubsearcher() {
        waits.waitForElementVisibility(alertIdFilterCell);
        waits.waitForElementToBeClickable(alertIdFilterCell);
        alertIdFilterCell.clear();
        alertIdFilterCell.sendKeys(scenarioDataContainer.getValue("alertId"));
    }

    public void selectRememberedAlert() {
        waits.waitForProcessingToFinish(processingTable);
        String path = "//td[contains(@class,'ALERT_IDENTIFIER')]/a[contains(text(),'"
                + scenarioDataContainer.getValue("alertId") + "')]";
        waits.waitForElementToBeClickableAndClick(By.xpath(path));
    }

    public void searchRememberedAssociatedPartyNameUsingSubsearcher() {
        waits.waitForElementToBeClickable(associatedPartyNameFilterCell);
        associatedPartyNameFilterCell.clear();
        associatedPartyNameFilterCell.sendKeys(scenarioDataContainer.getValue("associatedPartyName"));
        clickRefreshButton();
        waits.waitForElementVisibility(firstEntityRow);
    }

    public boolean isRememberedAlertIdPresent() {
        Thread currentThread = Thread.currentThread();
        String path = "//td[contains(@class,'ALERT_IDENTIFIER')]/a[contains(text(),'"
                + scenarioDataContainer.getValue("alertId") + "')]";
        waits.waitForElementVisibility(firstAlertRow);
        return utils.isElementPresent(By.xpath(path));
    }

    public void clickLinkAlertToCaseButton() {
        waits.waitForElementToBeClickableAndClick(linkAlertToTheCaseButton);
    }

    public void selectFirstNotLockedAlert() {
        boolean found = false;
        while (!found) {
            for (int i = 1; i < 21; i++) {
                String firstNotLockedRecordPath = "//table[contains(@id,'AlertsSearchResults')]/tbody/tr[" + i + "]"
                        + "/td[contains(@class,'ROW_LOCK')][not(.//img)]";
                String firstNotLockedAlertIdPath = "//table[contains(@id,'AlertsSearchResults')]/tbody/tr[" + i
                        + "]/td[contains(@class,'SELECT_ALERT')]/a";
                waits.waitForElementToBeClickable(firstAvailableToSelectAlert);
                if (!utils.isElementPresent(By.xpath(firstNotLockedRecordPath)) && i == 20) {
                    waits.waitForElementToBeClickableAndClick(nextResultPage);
                } else if (utils.isElementPresent(By.xpath(firstNotLockedRecordPath))
                        && utils.isElementPresent(By.xpath(firstNotLockedAlertIdPath))) {
                    getAlertId(i);
                    waits.waitForElementToBeClickableAndClick(By.xpath(firstNotLockedAlertIdPath));
                    found = true;
                    break;
                }
            }
        }
    }

    private String getAlertId(int i) {
        String alertId = driver.findElement(By.xpath("//table/tbody/tr["
                + i + "]//td[contains(@class,'ALERT')]/a")).getText();
        if (alertId.startsWith("Select:")) {
            alertId = alertId.substring(7);
        }
        scenarioDataContainer.putValue("alertId", alertId);
        return alertId;
    }

    public void selectReason(String reason) {
        waits.waitForElementToBeClickableAndClick(reasonDropdown);
        String reasonOptionPath = "//select[contains(@name,'REASON_CODE')]/option[contains(text(),'" + reason + "')]";
        waits.waitForElementToBeClickableAndClick(By.xpath(reasonOptionPath));
    }

    public boolean isAnyUnlinkIconVisible() {
        return utils.isElementPresent(unlinkIcon);
    }

    public String getCaseReason() {
        waits.waitForElementVisibility(caseReason);
        return (caseReason.getText());
    }

    public String getCasePriority() {
        waits.waitForElementVisibility(casePriority);
        return (casePriority.getText());
    }

    public void fillCaseDetailsFields(CaseDetails caseDetails) {
        if (caseDetails.getName() != null) {
            waits.waitForElementVisibility(createCaseNameField);
            createCaseNameField.clear();
            createCaseNameField.sendKeys(caseDetails.getName());
        }
        if (caseDetails.getDescription() != null) {
            waits.waitForElementVisibility(caseDescriptionField);
            caseDescriptionField.clear();
            caseDescriptionField.sendKeys(caseDetails.getDescription());
        }
        if (caseDetails.getOrgUnit() != null) {
            waits.waitForElementVisibility(orgUnitDropdown);
            utils.chooseValueFromSelectDropdown(orgUnitDropdown, caseDetails.getOrgUnit());
        }
        if (caseDetails.getCategory() != null) {
            waits.waitForElementVisibility(categoryDropdown);
            utils.chooseValueFromSelectDropdown(categoryDropdown, caseDetails.getCategory());
        }
        if (caseDetails.getSubCategory() != null) {
            waits.waitForElementVisibility(subCategoryDropdown);
            utils.chooseValueFromSelectDropdown(subCategoryDropdown, caseDetails.getSubCategory());
        }
        if (caseDetails.getRisk() != null) {
            waits.waitForElementVisibility(riskDropdown);
            utils.chooseValueFromSelectDropdown(riskDropdown, caseDetails.getRisk());
        }
        if (caseDetails.getDueDate() != null) {
            waits.waitForElementVisibility(caseDueDate);
            caseDueDate.clear();
            caseDueDate.sendKeys(caseDetails.getDueDate());
        }
        if (caseDetails.getAlternativeIdentifier() != null) {
            waits.waitForElementVisibility(alternativeIdentifier);
            alternativeIdentifier.clear();
            alternativeIdentifier.sendKeys(caseDetails.getAlternativeIdentifier());
        }
        waits.waitForElementToBeClickableAndClick(updateCaseDetailsButton);
    }

    public void editCaseDetailsOrgUnitAndRisks(CaseDetails caseDetails) {
        waits.waitForElementVisibility(orgUnitDropdown);
        utils.chooseValueFromSelectDropdown(orgUnitDropdown, caseDetails.getOrgUnit());
        waits.waitForElementVisibility(riskDropdown);
        utils.chooseValueFromSelectDropdown(riskDropdown, caseDetails.getRisk());
    }

    public void fillDateFromFilterFieldWithCurrentDatetimeWithMinutesSubtracted(int minutes) {
        Date today = Calendar.getInstance().getTime();
        SimpleDateFormat sdf = new SimpleDateFormat("dd/MM/yyyy, HH:mm:ss");
        waits.waitForElementToBeClickableAndClick(dateFrom);
        try {
            String twoMinutesBeforeDate = utils.getDateWithMinutesChanged(sdf.format(today),
                    "dd/MM/yyyy, HH:mm:ss", minutes);
            dateFrom.clear();
            dateFrom.sendKeys(twoMinutesBeforeDate);
            doneButtonInDateFilterPopup.click();
        } catch (Exception ex) {
            nowButtonInDateFilterPopup.click();
        }
    }

    public void storeCaseAuditLogEntries() {
        List<Map<String, String>> listOfMaps = new ArrayList<>();

        do {
            waits.waitForProcessingToFinish(processingTable);
            By auditLogRowsXpath = By.xpath("//table[contains(@id,'Audit')]//tbody//tr");
            List<WebElement> auditLogRows = driver.findElements(auditLogRowsXpath);

            for (int i = 1; i <= auditLogRows.size(); i++) {
                Map<String, String> map = new HashMap<>();

                map.put("Action", driver.findElement(By.xpath(
                        "(//td[contains(@class, 'ACTION_RESOURCE')])[" + i + "]")).getText());

                String comment = driver.findElement(By.xpath(
                        "(//td[contains(@class, 'COMMENT')])[" + i + "]")).getText();
                int idx = comment.toLowerCase().indexOf("comment:") + 8;
                comment = comment.toLowerCase()
                        .contains("comment:") ? comment.substring(idx).trim().toLowerCase() : comment;
                System.out.println(comment);

                map.put("Comment", comment);

                map.put("Performed By", driver.findElement(By.xpath(
                        "(//td[contains(@class, 'PERFORMED')])[" + i + "]")).getText());

                map.put("Reason", driver.findElement(By.xpath(
                        "(//td[contains(@class, 'REASON')])[" + i + "]")).getText());

                map.put("From Status", driver.findElement(By.xpath(
                        "(//td[contains(@class, 'FROM_STATUS')])[" + i + "]")).getText());

                map.put("To Status", driver.findElement(By.xpath(
                        "(//td[contains(@class, 'TO_STATUS')])[" + i + "]")).getText());

                listOfMaps.add(map);
            }
        }
        while (goToNextPageIfExists());

        scenarioDataContainer.putListOfMaps(listOfMaps);
    }

    public List<Map<String, String>> getStoredCaseAuditLogEntries() {
        return scenarioDataContainer.getListOfMaps();
    }

    public boolean doesAuditLogsContainEntryWithSuchColumnsValues(
            List<Map<String, String>> expectedAuditLogColumnsValues) {
        Map<String, String> mapConvertedFromListOfMaps = utils.convertListOfMapsIntoMap(expectedAuditLogColumnsValues);

        mapConvertedFromListOfMaps.forEach((key, value) -> {
            if (key.equals("Comment") && value.equals("REMEMBERED")) {
                mapConvertedFromListOfMaps.replace("Comment", "REMEMBERED",
                        scenarioDataContainer.getValue("Comment").toLowerCase());
            }
            if (key.equals("Comment")) {
                mapConvertedFromListOfMaps.replace("Comment", mapConvertedFromListOfMaps.get("Comment").toLowerCase());
            }
        });

        List<Map<String, String>> storedAuditLogEntries = getStoredCaseAuditLogEntries();
        boolean result = false;
        for (Map<String, String> auditLogEntry : storedAuditLogEntries) {
            if (utils.doesMapContainKeysAndValuesFromAnotherMap(auditLogEntry, mapConvertedFromListOfMaps)) {
                result = true;
            }
        }
        return result;
    }

    public void editUniqueCaseName(CaseDetails caseDetails) {
        String timestamp = String.valueOf(System.currentTimeMillis() / 100000);
        waits.waitForElementVisibility(createCaseNameField);
        createCaseNameField.clear();
        createCaseNameField.sendKeys(caseDetails.getName() + timestamp);
    }

    public void editUniqueDescription(CaseDetails caseDetails) {
        String timestamp = String.valueOf(System.currentTimeMillis() / 100000);
        waits.waitForElementVisibility(caseDescriptionField);
        caseDescriptionField.clear();
        caseDescriptionField.sendKeys(caseDetails.getDescription() + timestamp);
    }

    public void setUniqueAlternativeCaseIdentifier() {
        String timestamp = String.valueOf(System.currentTimeMillis() / 100000);
        waits.waitForElementVisibility(alternativeIdentifier);
        alternativeIdentifier.clear();
        alternativeIdentifier.sendKeys("AltID " + timestamp);
    }

    public void saveCaseDetails() {
        waits.waitForElementToBeClickableAndClick(updateCaseDetailsButton);
    }

    public boolean checkCaseDetailsFields(CaseDetails caseDetails) {
        boolean check = true;
        waits.waitForElementVisibility(createCaseNameField);
        if (!(createCaseNameField.getAttribute("value").equals(caseDetails.getName()))
                && caseDetails.getName() != null) {
            check = false;
        }
        waits.waitForElementVisibility(caseDescriptionField);
        if (!(caseDescriptionField.getText().equals(caseDetails.getDescription()))
                && caseDetails.getDescription() != null) {
            check = false;
        }
        waits.waitForElementVisibility(orgUnitDropdown);
        Select orgUnit = new Select(orgUnitDropdown);
        if (!(orgUnit.getFirstSelectedOption().getText().equals(caseDetails.getOrgUnit()))
                && caseDetails.getOrgUnit() != null) {
            check = false;
        }
        waits.waitForElementVisibility(categoryDropdown);
        Select category = new Select(categoryDropdown);
        if (!(category.getFirstSelectedOption().getText().equals(caseDetails.getCategory()))
                && caseDetails.getCategory() != null) {
            check = false;
        }
        waits.waitForElementVisibility(subCategoryDropdown);
        Select subCategory = new Select(subCategoryDropdown);
        if (!(subCategory.getFirstSelectedOption().getText().equals(caseDetails.getSubCategory()))
                && caseDetails.getSubCategory() != null) {
            check = false;
        }
        waits.waitForElementVisibility(riskDropdown);
        Select risk = new Select(riskDropdown);
        if (!(risk.getFirstSelectedOption().getText().equals(caseDetails.getRisk()))
                && caseDetails.getRisk() != null) {
            check = false;
        }
        waits.waitForElementVisibility(caseDueDate);
        if (!(caseDueDate.getAttribute("value").equals(caseDetails.getDueDate()))
                && caseDetails.getDueDate() != null) {
            check = false;
        }
        waits.waitForElementVisibility(alternativeIdentifier);
        if (!(alternativeIdentifier.getAttribute("value").equals(caseDetails.getAlternativeIdentifier()))
                && caseDetails.getAlternativeIdentifier() != null) {
            check = false;
        }
        return check;
    }

    public void clickAuditButton() {
        waits.waitForElementToBeClickableAndClick(auditButton);
        waits.waitForElementVisibility(auditLogResults);
    }

    public void selectFirstCheckboxSafely() {
        waits.waitForElementVisibility(firstEntitiesRow);
        waits.waitForElementToBeClickableAndClickSafely(firstCheckbox);
    }

    public void unlinkDesiredTransactionsSafely(int transactionCount) {
        if (transactionCount < 1) {
            throw new IllegalArgumentException("Transaction count must be greater than zero: " + transactionCount);
        }
        List<String> transactionIds = scenarioDataContainer.getList("transactionIds");
        if (transactionIds == null || transactionIds.isEmpty()) {
            String transactionId = scenarioDataContainer.getValue("transactionId");
            if (transactionId == null || transactionId.trim().isEmpty()) {
                throw new AssertionError("No transaction IDs were stored to unlink desired transactions");
            }
            transactionIds = Collections.singletonList(transactionId.trim());
        }
        if (transactionIds.size() < transactionCount) {
            throw new AssertionError("Requested to unlink " + transactionCount
                    + " transaction(s), but only " + transactionIds.size() + " remembered transaction ID(s) are available");
        }

        List<String> unlinkedTransactionIds = new ArrayList<>();
        waits.waitForProcessingToFinish(processingTable);
        for (int i = 0; i < transactionCount; i++) {
            String transactionId = transactionIds.get(i).trim();
            By unlinkBy = By.xpath("//tr[.//td[contains(@class,'SOURCE_TXN_NUM') and normalize-space()="
                    + xpathLiteral(transactionId) + "]"
                    + " or .//td[contains(@class,'SOURCE_TXN_NUM')]//a[normalize-space()="
                    + xpathLiteral(transactionId) + "]]//img[contains(@alt,'Unlink')]");
            if (!utils.isElementPresent(unlinkBy)) {
                throw new AssertionError("No unlink action found for transaction ID: " + transactionId);
            }
            waits.waitForElementToBeClickableAndClickSafely(unlinkBy);
            waits.waitForProcessingToFinish(processingTable);
            unlinkedTransactionIds.add(transactionId);
        }
        scenarioDataContainer.putList("unlinkedTransactionIds", unlinkedTransactionIds);
        scenarioDataContainer.putValue("transactionId", unlinkedTransactionIds.get(0));
    }

    public void linkTransactionToCurrentCaseUsingWildcardAndDateSafely(String wildcardSearch, String transactionDateBetween) {
        waits.waitForElementToBeClickableAndClickSafely(linkTransactionToCaseArrow);
        By standardTransactionOptionBy = By.xpath("//a[contains(@title,'Select Transactions')]/span");
        if (!driver.findElements(standardTransactionOptionBy).isEmpty()) {
            waits.waitForElementToBeClickableAndClickSafely(standardTransactionOptionBy);
        }
        waits.waitForElementVisibility(transactionIdField);
        transactionIdField.clear();
        transactionIdField.sendKeys(wildcardSearch);
        fillTransactionDateBetweenIfPresent(transactionDateBetween);
        waits.waitForElementToBeClickableAndClickSafely(txnSubmitButton);
        selectFirstCheckboxSafely();
        getFirstTransactionId();
        By mainActionButtonBy = By.xpath("//a[contains(@id,'MainActionButton')]/img");
        if (!driver.findElements(mainActionButtonBy).isEmpty()) {
            waits.waitForElementToBeClickableAndClickSafely(mainActionButtonBy);
        }
        waits.waitForElementToBeClickableAndClickSafely(mainActionButtonLinkToCurrentCase);
    }

    public void clickAddNoteButtonSafely() {
        waits.waitForProcessingToFinish(processingTable);
        By addNoteButtonBy = By.xpath("(//span[contains(@id,'AddNote')]//img[contains(@alt,'Add Note')])[1]");
        waits.waitForElementToBeClickableAndClickSafely(addNoteButtonBy);
    }

    public void clickAuditButtonSafely() {
        waits.waitForElementToBeClickableAndClickSafely(auditButton);
        waits.waitForProcessingToFinish(processingTable);
        By auditLogResultsBy = By.xpath("//a[contains(@id, 'CaseAuditLog_Resultstab')]");
        By auditRowsBy = By.xpath("//table[contains(@id,'CaseAuditLog_Results')]//tbody//tr");
        new org.openqa.selenium.support.ui.WebDriverWait(driver, 30).until(webDriver ->
                !webDriver.findElements(auditLogResultsBy).isEmpty()
                        || !webDriver.findElements(auditRowsBy).isEmpty());
    }

    public String getLatestCaseAuditAction() {
        waits.waitForProcessingToFinish(processingTable);
        By latestActionCellLocator = By.xpath(
                "(//table[contains(@id,'CaseAuditLog_Results')]//tbody//tr[1]//td[contains(@class,'ACTION_RESOURCE') or contains(@class,'ACTION_RESOURCE_KEY')])[1]");
        waits.waitForElementVisibility(latestActionCellLocator);
        WebElement latestActionCell = driver.findElement(latestActionCellLocator);
        return latestActionCell.getText().trim();
    }

    public void iWaitRefreshAndCheckStatus(String statusName) {
        String currentStatus;
        try {
            for (int i = 0; i <= 6; i++) {
                refreshButton.click();
                currentStatus = keyActionText.getText().substring(0, keyActionText.getText().indexOf(":"));
                if (currentStatus.equals(statusName)) {
                    break;
                }
                waits.waitForSeconds("10");
            }
        } catch (InterruptedException ex) {
            throw new RuntimeException(ex.getMessage());
        }
    }

    public boolean isCorrectAssociatedPartyOccupationPresent() {
        waits.waitForProcessingToFinish(processingTable);
        String path = "//td[contains(text(),'" + scenarioDataContainer.getValue("sampleText") + "')]";
        return utils.isElementPresent(By.xpath(path));
    }

    public boolean editRecordIsPresent() {
        return utils.isElementPresent(editCaseActionRecord);
    }

    public boolean isFirstCurrentAlertStatusCorrect(String status) {
        return firstCurrentAlertStatus.getText().equals(status);
    }

    public void iClickOnFirstCurrentAlertId() {
        waits.waitForElementToBeClickableAndClick(firstCurrentAlertId);
    }

    public void resetResultView() {
        waits.waitForProcessingToFinish(processingTable);
        waits.waitForElementToBeClickableAndClick(changeOrResetViewDropdown);
        waits.waitForElementToBeClickableAndClick(resetResultViewButton);
    }

    public void applyFiltersToRelatedCasesView(List<Map<String, String>> mapList) {
        resetResultView();
        waits.waitForProcessingToFinish(processingTable);
        for (Map<String, String> aList : mapList) {
            String field = aList.get("field");
            String value = aList.get("value");

            if (value != null) {
                switch (field) {
                    case "Name":
                        value = value.equals("rememberedName")
                                ? scenarioDataContainer.getValue("caseName") : value;
                        caseNameFilterInputInRelatedCasesView.sendKeys(value);
                        caseNameFilterInputInRelatedCasesView.sendKeys(Keys.ENTER);
                        break;
                    default:
                        logger.info("\"" + field + "\"" + " - SUCH FILTER IS NOT IMPLEMENTED");
                        break;
                }
            }
        }
    }

    public void applyFiltersToRelatedAlertsView(List<Map<String, String>> mapList) {
        resetResultView();
        waits.waitForProcessingToFinish(processingTable);
        for (Map<String, String> aList : mapList) {
            String field = aList.get("field");
            String value = aList.get("value");

            if (value != null) {
                switch (field) {
                    case "Alert ID":
                        value = value.equals("remembered")
                                ? scenarioDataContainer.getValue("alertId") : value;
                        alertIdFilterInputInRelatedAlertsView.sendKeys(value);
                        alertIdFilterInputInRelatedAlertsView.sendKeys(Keys.ENTER);
                        break;
                    case "Status":
                        alertStatusFilterInputInRelatedAlertsView.sendKeys(value);
                        alertStatusFilterInputInRelatedAlertsView.sendKeys(Keys.ENTER);
                        break;
                    default:
                        logger.info("\"" + field + "\"" + " - SUCH FILTER IS NOT IMPLEMENTED");
                        break;
                }
            }
        }
    }

    public void applyFiltersToCurrentAlertsView(List<Map<String, String>> mapList) {
        resetResultView();
        waits.waitForProcessingToFinish(processingTable);
        for (Map<String, String> aList : mapList) {
            String field = aList.get("field");
            String value = aList.get("value");

            if (value != null) {
                switch (field) {
                    case "Alert ID":
                        value = value.equals("remembered")
                                ? scenarioDataContainer.getValue("alertId") : value;
                        alertIdFilterInputInRelatedAlertsView.sendKeys(value);
                        alertIdFilterInputInRelatedAlertsView.sendKeys(Keys.ENTER);
                        break;
                    case "Status":
                        alertStatusFilterInputInRelatedAlertsView.sendKeys(value);
                        alertStatusFilterInputInRelatedAlertsView.sendKeys(Keys.ENTER);
                        break;
                    default:
                        logger.info("\"" + field + "\"" + " - SUCH FILTER IS NOT IMPLEMENTED");
                        break;
                }
            }
        }
    }

    public void applyFiltersToCustomersView(List<Map<String, String>> mapList) {
        resetResultView();
        for (Map<String, String> aList : mapList) {
            String field = aList.get("field");
            String value = aList.get("value");

            if (value != null) {
                switch (field) {
                    case "customerId":
                        value = value.equals("rememberedCustomerId")
                                ? scenarioDataContainer.getValue("customerId") : value;
                        waits.waitForProcessingToFinish(processingTable);
                        idFilterOfCustomersView.sendKeys(value);
                        idFilterOfCustomersView.sendKeys(Keys.ENTER);
                        break;
                    default:
                        logger.info("\"" + field + "\"" + " - SUCH FILTER IS NOT IMPLEMENTED");
                        break;
                }
            }
        }
    }

    public void selectRTMCaseKeyAction(String action) {
        waits.waitForElementVisibility(anyRTMKeyActionButton);
        Actions actionLinkNewCase = new Actions(driver);
        actionLinkNewCase.moveToElement(anyRTMKeyActionButton).perform();
        switch (action) {
            case "Review Case Information":
                keyAction(reviewCaseInformationKeyActionButton);
                break;
            case "Transaction Review":
                keyAction(transactionReviewKeyActionButton);
                break;
            case "RFI Raised":
                keyAction(rfiRaisedKeyActionButton);
                break;
            case "2nd Level Review":
                keyAction(secondLevelReviewKeyActionButton);
                break;
            case "Activity Appears to be NOT Unusual":
                keyAction(activityNotUnsualKeyActionButton);
                break;
            case "Activity Appears to be Unusual":
                keyAction(activityUnsualKeyActionButton);
                break;
            case "Closed":
                keyAction(closedKeyActionButton);
                break;
            case "Reopen":
                keyAction(reopenRtmKeyActionButton);
                break;
            case "Chief Compliance Officer Review":
                keyAction(chiefComplianceOfficerReviewKeyActionButton);
                break;
            case "SAR Required":
                keyAction(sarRequiredKeyActionButton);
                break;
            case "SAR Not Required":
                keyAction(sarNotRequiredKeyActionButton);
                break;
            case "Create FinCEN Disclosure":
                keyAction(createFincenDisclosureKeyActionButton);
                break;
            default:
                System.out.println("Action not found");
                break;
        }
    }

    public String getCaseStatus() {
        waits.waitForElementVisibility(keyActionText);
        return keyActionText.getText().substring(0, keyActionText.getText().indexOf(":"));
    }

    public void expandCaseManagementIfCollapsed() {
        if (caseManagementLabel.getAttribute("class").contains("collapsed")) {
            JavascriptExecutor js = (JavascriptExecutor) driver;
            js.executeScript("arguments[0].click();", caseManagementLabel);
            waits.waitForElementVisibility(assignedToUserRTM);
        }
    }

    public String getAssignedToUserRTM() {
        waits.waitForElementVisibility(assignedToUserRTM);
        return assignedToUserRTM.getText().trim();
    }

    public String getClosedByUserRTM() {
        waits.waitForElementVisibility(closedByRTM);
        return closedByRTM.getText().trim();
    }

    public String getClosedOnRTM() {
        return closedOnRTM.getText().trim();
    }

    public void comeBackToAllCasesPage() {
        waits.waitForElementToBeClickableAndClick(backButton);
    }

    public String getFlowForCaseStatus(String toStatus) {
        switch (toStatus) {
            case "Transaction Review":
                return "Review Case Information->Transaction Review";
            case "RFI Raised":
                return "Review Case Information->Transaction Review->RFI Raised";
            case "2nd Level Review":
                return "Review Case Information->Transaction Review->2nd Level Review";
            case "Activity Appears to be Unusual":
                return "Review Case Information->Transaction Review->2nd Level Review->Activity Appears to be Unusual";
            case "Closed":
                return "Review Case Information->Transaction Review->Activity Appears to be NOT Unusual->Closed";
            case "Activity Appears to be NOT Unusual":
                return "Review Case Information->Transaction Review->Activity Appears to be NOT Unusual";
            default:
                throw new IllegalArgumentException("flow for case status: " + toStatus + " is not present");
        }
    }

    public void iWaitUntilUserIsPresentOnCaseDetails() {
        waits.waitForElementVisibility(assembleViewCaseInformationHeader);
    }

    public void createDisclosure() {
        selectRTMCaseKeyAction("Create FinCEN Disclosure");
        verifyWorkflowActionCompletion();
    }
}
