package com.netreveal.pages.projectSpecific.lbgProject;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.pages.HomePage;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.By;

public class AllCasesPage extends CommonNetRevealPage<HomePage> {

    @FindBy(xpath = "//input[@name='CASE_IDENTIFIER']")
    public static WebElement inputCaseId;

    @FindBy(name = "NAME")
    public static WebElement inputCaseName;

    @FindBy(name = "ALTERNATE_CASE_ID")
    public static WebElement inputAlternativeIdentifier;

    @FindBy(name = "allCases.ASSIGNED_TO")
    public static WebElement inputAssignedTo;

    @FindBy(name = "CREATION_TIMESTAMP_FROM")
    public static WebElement inputCreatedBetweenFrom;

    @FindBy(name = "CREATION_TIMESTAMP_TO")
    public static WebElement inputCreatedBetweenTo;

    @FindBy(name = "CLOSED_TIMESTAMP_FROM")
    public static WebElement inputClosedBetweenFrom;

    @FindBy(name = "CLOSED_TIMESTAMP_TO")
    public static WebElement inputClosedBetweenTo;

    @FindBy(xpath = "//div/button[text()='Today']") // new xpath added by BAE
    public static WebElement input_Todays_Date;

    @FindBy(name = "CUSTOMER_NAME")
    public static WebElement inputCustomerName;

    @FindBy(name = "CUSTOMER_SOURCE_REF_ID")
    public static WebElement inputCustomerId;

    @FindBy(name = "ACCOUNT_NAME")
    public static WebElement inputAccountName;

    @FindBy(name = "ACCOUNT_SOURCE_REF_ID")
    public static WebElement inputAccountId;

    @FindBy(name = "EMPLOYEE_NAME")
    public static WebElement inputEmployeeName;

    @FindBy(name = "EMPLOYEE_ID")
    public static WebElement inputEmployeeId;

    @FindBy(name = "DESCRIPTION")
    public static WebElement inputDescription;

    @FindBy(name = "DOCUMENT_NAME")
    public static WebElement input_Document_Name;

    @FindBy(name = "DOCUMENT_URL")
    public static WebElement inputDocumentUrl;

    @FindBy(xpath = "//label[@class='btn btn-sm btn-primary']")
    public static WebElement input_Document_Path;

    @FindBy(name = "LBG_PENDING_DATE")
    public static WebElement input_Pending_Date;

    @FindBy(xpath = "//textarea[@name='CASE_NARRATIVE']")
    public static WebElement inputNarrative;

    @FindBy(xpath = "//input[contains(@id,'ListCase_Description')]")
    public static WebElement input_Filter_Description;

    @FindBy(xpath = "//td/input[contains(@id,'CaseID')or contains(@id,'CaseId')]")
    public static WebElement inputFilterCaseId;

    @FindBy(xpath = "//td[contains(@id,'CaseStatus')]/span/input")
    public static WebElement inputFilterCaseStatus;

    @FindBy(xpath = "//td/input[contains(@id,'AlertID')]")
    public static WebElement inputFilterAlertId;

    @FindBy(xpath = "//input[contains(@id,'AccountId')]")
    public static WebElement inputAccountFilterBox;

    @FindBy(xpath = "//td/input[contains(@id,'CustomerSourceRefId')]")
    public static WebElement inputCustomerIdFilterBox;

    @FindBy(xpath = "//td/input[contains(@id,'AssocParties_Name')]")
    public static WebElement inputAssociatedPartyNameFilterBox;

    @FindBy(name = "MESSAGE_BODY")
    public static WebElement input_Email_Body;

    @FindBy(name = "USER_EMAIL")
    public static WebElement input_Email_To;

    @FindBy(name = "SUBJECT")
    public static WebElement input_Email_Subject;

    @FindBy(name = "INVESTIGATION_LENGTH_TO")
    public static WebElement input_Age_T0;

    @FindBy(xpath = "//input[@title='Status']")
    public static WebElement inputStatusDropdown;

    @FindBy(xpath = "//Select[@name='STATUS_ID']")
    public static WebElement dropdownStatus;

    @FindBy(name = "LINK_CODE")
    public static WebElement dropdownLinkedAs;

    @FindBy(name = "DOMAIN_ID")
    public static WebElement dropdownTypeSubType;

    @FindBy(name = "ORGUNIT_ID")
    public static WebElement dropdownOrgUnit;

    @FindBy(name = "PRIORITY")
    public static WebElement dropdown_Priority;

    @FindBy(name = "RISK")
    public static WebElement dropdownRisk;

    @FindBy(name = "REASON_CODE")
    public static WebElement dropdownReason;

    @FindBy(name = "LBG_PENDING_DAYS")
    public static WebElement dropdownPendingDays;

    @FindBy(xpath = "//select[contains(@id,'Consent')]/following-sibling::*/button")
    public static WebElement dropdownButtonConsent;

    @FindBy(xpath = "//li[@class='ui-menu-item']/a")
    public static WebElement dropdownConsentValues;

    @FindBy(xpath = "//*[@id='LBG_EIM_SearchOtherAttributes_1']")
    public static WebElement plusButtonSupplementaryAttributes;

    @FindBy(xpath = "//span[contains(@id,'LinkCustomer')]")
    public static WebElement btn_treeview_LinkCustomerToCase;

    @FindBy(xpath = "//span[contains(@id,'LinkExistingAssocParty')]")
    public static WebElement buttonTreeviewLinkAssociatedPartyToCase;

    @FindBy(xpath = "//*[contains(text(),'Change Case Type')]")
    public static WebElement buttonChangeCaseType;

    @FindBy(id = "clear")
    public static WebElement clearButton;

    @FindBy(id = "Search_spanicon")
    public static WebElement searchButton;

    @FindBy(xpath = "//span[contains(@id,'AddNote') and text()='Save']")
    public static WebElement buttonAddNoteSaveButton;

    @FindBy(xpath = "//span[contains(@id,'Update') and text()='Save']")
    public static WebElement buttonLinkedAsSaveButton;

    @FindBy(xpath = "//a[contains(@class,'disabled')]/span[contains(@id,'Update') and text()='Save']")
    public static WebElement buttonLinkedAsSaveButtonDisabled;

    @FindBy(xpath = "//button[span='Close']")
    public static WebElement btn_addNote_Close;

    @FindBy(xpath = ".//*[contains(@src,'spellcheck.png') and contains(@id,'NotesField_spellcheck')]")
    public static WebElement buttonAddNoteSpellCheck;

    @FindBy(name = "rsw_changeAllButton")
    public static WebElement buttonAddNoteChangeAll;

    @FindBy(xpath = "//*[@id='back']")
    public static WebElement buttonBack;

    @FindBy(xpath = "//span[contains(@id,'CreateDisclosure')]")
    public static WebElement buttonCreateDisclosure;

    @FindBy(xpath = "//span[text()='Move to Pending']")
    public static WebElement buttonMoveToPending;

    @FindBy(xpath = "//span[text()='Info Received']")
    public static WebElement buttonInfoReceived;

    @FindBy(xpath = "//span[text()='Close']")
    public static WebElement buttonClose;

    @FindBy(xpath = "//span[text()='Request Close']")
    public static WebElement buttonRequestClose;

    @FindBy(xpath = "//span[text()='Re-Open']")
    public static WebElement buttonReopen;

    @FindBy(xpath = "//span[text()='QA Review']")
    public static WebElement buttonCaseQaReview;

    @FindBy(xpath = "//span[text()='Link to a New Minor Group']")
    public static WebElement buttonLinkToNewMinorGroup;

    @FindBy(xpath = "//span[text()='Link to an Existing Minor Group']")
    public static WebElement buttonLinkToExistingMinorGroup;

    @FindBy(xpath = "//span[contains(@id,'Save')]")
    public static WebElement buttonSave;

    @FindBy(xpath = "//button[text()='Today']")
    public static WebElement button_Today;

    @FindBy(xpath = "//span[text()='Show Selected Day']")
    public static WebElement button_show_selected_Day;

    @FindBy(xpath = "//span[text()='Alternate identifier']")
    public static WebElement buttonAlternateId;

    @FindBy(xpath = "//span[text()='Description']")
    public static WebElement button_Description;

    @FindBy(xpath = "//span[text()='Organization Unit']")
    public static WebElement buttonOrgUnit;

    @FindBy(xpath = "//*[contains(@title,'Select to change a view or reset view to default')]")
    public static WebElement buttonLoadView;

    @FindBy(xpath = "//*[@id='ToolTables_LBG_EIM_AlertEntitiesRelatedAlerts_1_interactiveListTable_0']")
    public static WebElement button_Load_View1;

    @FindBy(xpath = "//*[@id='ui-datepicker-div']/div[contains(@class,'buttonpane')]/button[text()='Today']")
    // new xpath added by BAE
    public static WebElement buttonCalendarToday;

    @FindBy(xpath = "//span[text()='Save']")
    public static WebElement buttonSaveSpan;

    @FindBy(xpath = "(//span[text()='Cancel'])[2]")
    public static WebElement buttonCancel;

    @FindBy(xpath = "//*[text()='Consent Assumed']")
    public static WebElement buttonConsentAssumed;

    @FindBy(xpath = "//*[text()='Consent Granted']")
    public static WebElement buttonConsentGranted;

    @FindBy(xpath = "//*[text()='Consent Refused']")
    public static WebElement buttonConsentRefused;

    @FindBy(xpath = "//*[text()='Order Received']")
    public static WebElement buttonOrderReceived;

    @FindBy(xpath = "//*[text()='Manage Customer(s)']")
    public static WebElement buttonManageCustomer;

    @FindBy(xpath = "//*[text()='Customer Decision Complete (At Least 1 Exit)']")
    public static WebElement Button_Customer_Decision_Complete_AtLeast1Exit;

    @FindBy(xpath = "//*[text()='Customer Management not Reviewed']")
    public static WebElement buttonCustomerManagementNotReviewed;

    @FindBy(xpath = ".//a[@title='Select to hide or show columns']/span")
    public static WebElement buttonPlusMinusColumns;

    @FindBy(xpath = "//*[text()='Customer Decision Complete (All Maintained)']")
    public static WebElement buttonCustomerDecisionCompleteAllMaintained;

    @FindBy(xpath = "//div[text()='Processing...']")
    public static WebElement popupProcessing;

    @FindBy(xpath = "//span[text()='Alternate identifier']/preceding-sibling::input")
    public static WebElement checkboxAlternateId;

    @FindBy(xpath = "//span[text()='Reset to Default View']")
    public static WebElement buttonResetToDefaultView;

    @FindBy(xpath = "//a[text()='Next']")
    public static WebElement button_Next;

    @FindBy(xpath = "//*[@id='LBG_EIM_LinkedTo_3_1']")
    public static WebElement expandButtonLinkedTo;

    @FindBy(xpath = "//a[contains(@id,'AssignmentAttributes')]/img[contains(@src,'plus.gif')]")
    public static WebElement expandbutton_Assignment;

    @FindBy(xpath = "//a[contains(@id,'CaseDetails')]")
    public static WebElement expandButtonOtherAttributes;

    @FindBy(xpath = "//span[contains(@class,\"add-remove-columns\")]")
    public static WebElement buttonAddRemoveColumns;

    @FindBy(xpath = "//img[@alt='Link Customer']")
    public static WebElement imgbutton_Link_Customer;

    @FindBy(xpath = "//span[text()='Subjects']//img")
    public static WebElement imgButtonSubjectsDropdown;

    @FindBy(xpath = "//*[@id='LBG_EIM_ViewAssembleCaseInformationCaseDetailsEIM_btnContent4_spanicon']")
    public static WebElement imgButtonContentDropdown;

    @FindBy(xpath = "//*[@id='LBG_EIM_ViewAssembleCaseInformationCaseDetailsEIM_btnEntities3_spanicon'] | //*[text()='Entities']")
    public static WebElement imgButtonEntitiesDropdown;

    @FindBy(xpath = "//img[@alt='Link an account to the Case']")
    public static WebElement imgButtonLinkAccountToCase;

    @FindBy(xpath = "//img[contains(@alt,'Link another transaction to the')]")
    public static WebElement imgButtonLinkTransactionToCase;

    @FindBy(xpath = "//img[@alt='Link Customer To Case']")
    public static WebElement imgButtonLinkCustomerToCase;

    @FindBy(xpath = "//img[@alt='Link Employee']")
    public static WebElement imgButtonLinkEmployeesToCase;

    @FindBy(xpath = "//img[@alt='Link Associated Party']")
    public static WebElement imgButtonLinkAssociatedPartyToCase;

    @FindBy(xpath = "//img[@alt='Link selected cases to current case']")
    public static WebElement imgButtonLinkSelectedCaseToCurrentCase;

    @FindBy(xpath = "//img[contains(@alt,'Go back to Case')]")
    public static WebElement imgButtonGoBackToCase;

    @FindBy(xpath = "//img[contains(@id,'UnlinkTask')]")
    public static WebElement tableCellUnlink;

    @FindBy(xpath = "//*[@title='Link Associated Party']")
    public static WebElement imgButtonLinkAssociatedParty;

    @FindBy(xpath = "//img[@alt='Attach File']")
    public static WebElement imgButtonAttachFiles;

    @FindBy(id = "EIM_EditAlertAttachment__EIM_SelectFiles-file-input")
    public static WebElement imgbutton_File_Upload;

    @FindBy(xpath = "//td[contains(@class,'Delete')]/a")
    public static WebElement imgbutton_Delete;

    @FindBy(xpath = "//img[contains(@title,'Delete Attachment')]")
    public static WebElement imgButtonDelete1;

    @FindBy(xpath = "//img[@alt='Case Tasks']")
    public static WebElement imgButtonTasks;

    @FindBy(xpath = "//img[@alt='My Tasks']")
    public static WebElement imgbutton_MyTask;

    @FindBy(xpath = "//img[@alt='Create New Task' or @alt='Create new task']")
    public static WebElement imgButtonNewTask;

    @FindBy(xpath = "//img[@alt='Create New Minor Group on selected Cases']")
    public static WebElement imgButtonLinkToNewMinorGroup;

    @FindBy(xpath = "//img[@alt='Link to existing Minor Group']")
    public static WebElement imgButtonLinkToExistingMinorGroup;

    @FindBy(xpath = "//img[contains(@src,'cal')]")
    public static WebElement imgbutton_Calendar_Icon;

    @FindBy(xpath = ".//img[@alt='Link another Case to this task']")
    public static WebElement imgButtonLinkAnotherCaseToTask;

    @FindBy(xpath = "//img[@alt='Link another case to this case']")
    public static WebElement imgButtonLinkAnotherCaseToCase;

    @FindBy(xpath = "//td[contains(@class,'SOURCE_URL')]//img")
    public static WebElement imgButtonUnlinkCase;

    @FindBy(xpath = "//td[contains(@class,'UNLINK_IMG_SRC')]//img")
    public static WebElement imgButtonUnlinkAlert;

    @FindBy(xpath = "//img[@alt='Send Email']")
    public static WebElement imgButtonSendEmail;

    @FindBy(xpath = "//a[text()='Email Application']")
    public static WebElement linkEmailApplication;

    @FindBy(xpath = "//img[@alt='Refresh']")
    public static WebElement imgButtonRefresh;

    @FindBy(id = "LBG_EIM_ListAssociatedPartiesMatching_interactiveListTable_next")
    public static WebElement btn_NextPage;

    @FindBy(xpath = "//td[contains(@class,'CONSENT')]")
    public static WebElement tableCellCaseConsentStatus;

    public static By tableCellCaseConsentStatus1 = By.xpath("//td[contains(@class,'CONSENT')]");

    @FindBy(xpath = "//table[contains(@id,'AllCasesSearchResults')]//tbody/tr")
    public static WebElement tablerow_All_Cases;

    @FindBy(xpath = "//table[contains(@id,'AllCasesSearchResults')]//tbody//td[contains(@class,'check')]/input")
    public static WebElement tableColumnCheckbox;

    @FindBy(xpath = ".//td[contains(@class,'CASE_IDENTIFIER')]/a")
    public static WebElement table_colum_Lock;

    @FindBy(xpath = "//td[contains(@class,'ALTERNATE_CASE_ID')]")
    public static WebElement tableColumnAlternateId;

    @FindBy(xpath = "//td[contains(@class,'CASE_NAME')]")
    public static WebElement tableColumnCaseName;

    @FindBy(xpath = "//td[contains(@class,'DOMAIN_CODE')]")
    public static WebElement tableColumnTypeSubType;

    @FindBy(xpath = "//td[contains(@class,'ORG_UNIT')]")
    public static WebElement tableColumnOrgUnit;

    @FindBy(xpath = "//td[contains(@class,'STATUS_RESOURCE_KEY')]")
    public static WebElement tableColumnStatus;

    @FindBy(xpath = "//td[contains(@class,'PRIORITY')]")
    public static WebElement tableColumnPriority;

    @FindBy(xpath = "//td[contains(@class,'RISK')]")
    public static WebElement tableColumnRisk;

    @FindBy(xpath = "//td[contains(@class,'DESCRIPTION')]")
    public static WebElement tableColumnDescription;

    @FindBy(xpath = "//td[contains(@class,'ASSIGNED_TO')]")
    public static WebElement tableColumnAssignedTo;

    @FindBy(xpath = "//td[contains(@class,'CREATION_TIMESTAMP')]")
    public static WebElement tableColumnCreatedOn;

    @FindBy(xpath = "//td[contains(@class,'CLOSED_TIMESTAMP')]")
    public static WebElement tableColumnClosedOn;

    @FindBy(xpath = ".//td[contains(@class,'SELECT_CASE')]/a")
    public static WebElement tableColumnSelectCase;

    public static By tableColumnSelectCase1 = By.xpath(".//td[contains(@class,'SELECT_CASE')]/a");

    @FindBy(xpath = "//td[contains(@class,' PREVIOUS_STATUS')]")
    public static WebElement tableColumnPreviousStatus;

    @FindBy(xpath = "//td[contains(@class,'Task_DateDue')]")
    public static WebElement tableColumnTaskDueDate;

    @FindBy(xpath = "//td[@class='cell_field_1297']//span")
    public static WebElement table_cell_Case_number;

    @FindBy(xpath = "//td[contains(@class,'CASE_IDENTIFIER')]//a|//a[contains(@title,'Case Identifer')] | //td[contains(@class,'SELECT_CASE')]//a")
    public static WebElement tableColumnCaseId;

    @FindBy(xpath = "//th/div[contains(text(),'Consent')]")
    public static WebElement tableHeaderConsent;

    @FindBy(xpath = "//th[contains(@class,'CREATION_TIMESTAMP')]")
    public static WebElement tableHeaderCreatedOn;

    @FindBy(xpath = "//th[contains(@class,'DisclosureID')]/a")
    public static WebElement table_header_Disclosure_ID;

    @FindBy(xpath = "//th[contains(@class,'DateCreated')]/a")
    public static WebElement table_header_Disclosure_DateCreated;

    @FindBy(xpath = "//th[contains(@class,'DiscCreatedBy')]/a")
    public static WebElement table_header_Disclosure_CreatedBy;

    @FindBy(xpath = "//th[contains(@class,'DiscLastUpdated')]/a")
    public static WebElement table_header_Disclosure_DateLastUpdated;

    @FindBy(xpath = "//th[contains(@class,'DiscLastUpdatedBy')]/a")
    public static WebElement table_header_Disclosure_LastUpdatedBy;

    @FindBy(xpath = "//th[contains(@class,'DiscStatus')]/a")
    public static WebElement table_header_Disclosure_Status;

    @FindBy(xpath = "//th[contains(@class,'E-File_ID')]/a")
    public static WebElement table_header_Disclosure_EFile_ID;

    @FindBy(xpath = "//th[contains(@class,'Disc_URN')]/a")
    public static WebElement table_header_Disclosure_URN;

    @FindBy(xpath = "//th[contains(@class,'Disc_AssignedTo')]/a")
    public static WebElement table_header_Disclosure_AssignedTo;

    @FindBy(xpath = "//th[contains(@class,'Disc_FilingType')]/a")
    public static WebElement table_header_Disclosure_FilingType;

    @FindBy(xpath = "//th[contains(@class,'DiscSAR_Type')]/a")
    public static WebElement table_header_Disclosure_SAR_Type;

    @FindBy(xpath = "//th[contains(@class,'Disc_Action')]/a")
    public static WebElement table_header_Disclosure_Action;

    @FindBy(xpath = "//th[contains(@class,'DiscViewPreview')]/a")
    public static WebElement table_header_Disclosure_View;

    @FindBy(xpath = "//th[contains(@class,'Task_DateDue')]/a")
    public static WebElement tableHeaderTaskDueDate;

    @FindBy(xpath = "//td[contains(@class,'DisclosureID')]")
    public static WebElement tableCellDisclosureId;

    @FindBy(xpath = "//td[contains(@class,'DiscStatus')]")
    public static WebElement tableCellDisclosureStatus;

    @FindBy(xpath = "//td[contains(@class,'Disc_Action')]/a")
    public static WebElement table_cell_Disclosure_Action;

    @FindBy(xpath = "//img[@alt='Unlink Customer from Case']")
    public static WebElement tableCellCustomerUnlink;

    @FindBy(xpath = "//img[@alt='Unlink Account from Case']")
    public static WebElement tableCellAccountUnlink;

    @FindBy(xpath = "//img[@alt='Unlink this transaction from case']")
    public static WebElement table_cell_transaction_Unlink;

    @FindBy(xpath = "//img[@alt='Unlink Employee from Case']")
    public static WebElement tableCellEmployeeUnlink;

    @FindBy(xpath = "//td[contains(@class,'UNLINK_IMG_SRC')]/span[contains(@class,'disabled')]")
    public static WebElement tableCellEmployeeUnlinkDisabled;

    @FindBy(xpath = "//img[@alt='Unlink Associated Party from Case']")
    public static WebElement tableCellAssociatedPartyUnlink;

    @FindBy(xpath = ".//td[contains(@class,'LINK_CODE')]/a")
    public static WebElement tableCellLinkedAs;

    @FindBy(xpath = ".//td[contains(@class,'LINK_CODE')]")
    public static WebElement tableCellLinkedAsValue;

    @FindBy(xpath = "//td[contains(@class,'ASSOCIATED_PARTY_NAME')]/a")
    public static WebElement tableCellAssociatedPartyName;

    @FindBy(xpath = "//td[contains(@class,'MG_Name')]/a")
    public static WebElement tableCellMinorGroupName;

    @FindBy(xpath = ".//td//img[@alt='Unlink Case from Minor Group']")
    public static WebElement tableCellMinorGroupUnlinkIcon;

    @FindBy(xpath = ".//td[contains(@class,'Name')]/a")
    public static WebElement tableCellMinorGroupSelect;

    @FindBy(xpath = ".//td[contains(@class,'CASE_IDENTIFIER')]")
    public static WebElement tableRelatedCasesCaseId;

    @FindBy(xpath = "//td[contains(@class,'SOURCE_URL')]/a")
    public static WebElement table_RelatedCases_Unlink;

    @FindBy(xpath = "//table[contains(@id,'AttachedFile')]//tr[contains(@id,'row')]")
    public static WebElement table_AttachedFiles_Rows;

    @FindBy(xpath = "//th[contains(@class,'DiscViewPreview')]/a")
    public static WebElement table_header_AttachedFiles_Name;

    @FindBy(xpath = "//td[contains(@class,'Date')]")
    public static WebElement tableCellAttachedFileDate;

    @FindBy(xpath = "//td[contains(@class,'DocumentName')]//a[@target]")
    public static WebElement tableCellAttachedFileName;

    @FindBy(xpath = "//td[contains(@class,'TaskDaily')]/a")
    public static WebElement table_cell_Task_Description;

    @FindBy(xpath = "//td[contains(@class,'UNLINK')]/a")
    public static WebElement table_cell_Task_Cases_Unlink;

    @FindBy(xpath = "//td[contains(@class, 'EmailMessageBody')]/td")
    public static WebElement table_cell_Email_EmailPreview;

    @FindBy(xpath = "//*[contains(@id, 'ContentEmail')]/td[2]")
    public static WebElement tableCellEmailAuthor;

    @FindBy(xpath = "//*[@id='LBG_AML_AssociatedPartySummary_CasesEIM_AssociatedPartyCase_CreateCaseLink_11_spanicon']/img")
    public static WebElement Createcase_Asso;

    @FindBy(xpath = "//div[@class='btn-toolbar cs-toolbar cs-navbar-toolbar-primary']/..//div//h1")
    public static WebElement headCaseId;

    @FindBy(xpath = "//span[contains(@class,'AccountName') and contains(@class,'Right') ]")
    public static WebElement label_Account_Name;

    @FindBy(xpath = "//span[text()='Entities']//img")
    public static WebElement labelEntities;

    @FindBy(xpath = "//*[@id='LBG_EIM_CaseEntitiesSimilarCasestab']")
    public static WebElement labelRelatedCases;

    @FindBy(xpath = "//div[@class='ab-notification success']//p")
    public static WebElement labelSuccessMessage;

    @FindBy(xpath = "//table[@id='EIM_CaseSummaryNotes_listTable']/tbody//tr[@id='EIM_CaseSummaryNotesrow0']//td[@class='cell_EIM_Note_1']/textarea |  //textarea[contains(@name,'NOTE')]")
    public static WebElement labelFirstRowNote;

    @FindBy(xpath = "//div[text()='no rows found']")
    public static WebElement labelNoRowsFound;

    @FindBy(xpath = "//a[@id='LBG_EIM_CaseKeyAction_1tab'] | //a[@id='LBG_EIM_AlertKeyActiontab']")
    public static WebElement labelKeyActionCaseStatus;

    @FindBy(xpath = "//span[contains(@id,'AddNote')]")
    public static WebElement linkAddNote;

    @FindBy(xpath = "//a[contains(text(),'Customer:')]")
    public static WebElement linkCustomers;

    @FindBy(xpath = "//a[contains(text(),'Employee:')]")
    public static WebElement linkEmployee;

    @FindBy(xpath = "//a[contains(text(),'Assoc Party:')]")
    public static WebElement link_Assoc_Party;

    @FindBy(xpath = "//div[contains(@id,'Accounts')]//a|//a[text()='Accounts']")
    public static WebElement linkAccounts;

    @FindBy(xpath = "//a[text()='Subjects' and contains(@id,'Subjects')]")
    public static WebElement linkSubjects;

    @FindBy(xpath = "//a[contains(@id,'CaseInformation') and contains(@id,'tab')]")
    public static WebElement linkAssembleAndCaseInfo;

    @FindBy(xpath = "//td[a='Edit']/a")
    public static WebElement link_EditDisclosure;

    @FindBy(xpath = "//*[@id='LBG_EIM_CaseCorrespondenceAttachedFiletab']")
    public static WebElement link_Attached_Files_Tab;

    @FindBy(xpath = "//td[contains(@class,'DocumentName') ]/a[@target='_new']")
    public static WebElement linkDocumentName;

    @FindBy(xpath = "//a[text()='Linked to Case(s)']")
    public static WebElement linkLinkedToCases;

    @FindBy(xpath = "//img[@alt='Link an Alert to the Case']")
    public static WebElement linkCurrentAlerts;

    @FindBy(xpath = "//a[text()='Email']")
    public static WebElement link_Email_Tab;

    @FindBy(xpath = "//a[contains(@id,'Counterpartiestab')]")
    public static WebElement link_CounterParties;

    @FindBy(xpath = "//img[@alt='Link Counterparty']")
    public static WebElement linkcase_counterparty;

    @FindBy(xpath = "//a[@title='Other Associated Parties']")
    public static WebElement linkAssociatedParties;

    @FindBy(xpath = "//textarea[contains(@name,'COMMENT')]")
    public static WebElement textAreaCommentText;

    @FindBy(name = "DESCRIPTION")
    public static WebElement textAreaAttachFileComment;

    @FindBy(name = "COMMENT")
    public static WebElement textAreaCommentCloseCase;

    @FindBy(xpath = "//span[text()='Created On']")
    public static WebElement checkboxCreatedOn;

    @FindBy(xpath = "//span[text()='Closed On']")
    public static WebElement checkboxClosedOn;

    @FindBy(xpath = "//span[text()='Description']")
    public static WebElement checkboxDescription;

    @FindBy(xpath = "//*[@id='LBG_EIM_CaseKeyAction_1tab']")
    public static WebElement tabCaseKeyActions;

    @FindBy(xpath = "//ul[@class='tabs multipleTabs nav nav-tabs cs-secondary-tabs ab-key']//a[contains(@id,'CustomerAlert')]")
    public static WebElement tabAlerts;

    @FindBy(xpath = "//a[text()='Current Alerts']")
    public static WebElement tabCurrentAlert;

    @FindBy(xpath = "//a[text()=\"Narrative\"]")
    public static WebElement tabNarrative;

    @FindBy(xpath = "//span[text()='Audit']//img")
    public static WebElement tabAudit;

    @FindBy(xpath = "//a[span='Disclosures']/span")
    public static WebElement listdropdown_Disclosure;

    @FindBy(xpath = "//*[@id='LBG_EIM_CaseEntitiesAccountstab']")
    public static WebElement listDropdownAccounts;

    @FindBy(xpath = "//*[contains(@id,'Transactionstab')]")
    public static WebElement listDropdownTransactions;

    @FindBy(xpath = "//a[span='Attached Files']/span")
    public static WebElement listdropdown_Attached_Files;

    @FindBy(xpath = "//a[text()='Customers']")
    public static WebElement listDropdownCustomers;

    @FindBy(xpath = "//*[@id='LBG_EIM_CaseEmployeestab']")
    public static WebElement listDropdownEmployess;

    @FindBy(xpath = "//*[@id='LBG_EIM_Case_OtherAssociatedPartiestab']")
    public static WebElement listDropdownAssociatedParties;

    @FindBy(xpath = "//a//span[contains(@id,'AssembleCaseInformationCaseDetails') and text()='Minor Groups']")
    public static WebElement listDropdownMinorGroups;

    @FindBy(xpath = "//a[span='Email']/span")
    public static WebElement listdropdown_Email;

    @FindBy(xpath = "//select[@id='LBG_EIM_SearchCase__ACTIVE_FLAG']")
    public static WebElement dropdownActiveStatus;

    @FindBy(xpath = "//*[contains(@class, 'CUSTOMER_TYPE')]")
    public static WebElement tableCellCustomerType;

    @FindBy(xpath = "//*[text()='Pending Sign Off']")
    public static WebElement buttonPendingSignOff;

    @FindBy(xpath = "//*[text()='Sign Off Completed']")
    public static WebElement buttonSignOffCompleted;

    @FindBy(xpath = "//select[@name='CUSTOMER_MANAGEMENT_CATEGORY']")
    public static WebElement dropdownCustomerManagementCategory;

    @FindBy(xpath = "//*[text()='Exit Confirmed']")
    public static WebElement buttonExitConfirmed;

    @FindBy(xpath = "//*[text()='Exit Not Confirmed']")
    public static WebElement buttonExitNotConfirmed;

    @FindBy(xpath = "//a[@id='sys_cc_report_detailed_view_section_sort0']")
    public static WebElement label_Sort_CaseNumber;

    @FindBy(xpath = "//a[text()='Other Associated Parties']")
    public static WebElement other_assosiated_party;

    public static String selectCase = "//*[text()='X']";

    @FindBy(xpath = "//a[@title='Expand']//parent::*//*[text()='Supplementary Attributes:']//parent::*//a")
    public static WebElement expand_Supplementarty_Link;

    @FindBy(xpath = "//a[@title='Expand']//parent::*//*[text()='Linked to:']//parent::*//a")
    public static WebElement expand_LinkedTo_Link;

    @FindBy(xpath = "(//*[contains(@id,'ListAllCasesSearchResults')]//td[contains(@class,'CASE_IDENTIFIER')])[1]")
    public static WebElement caseSearchResults;

    @FindBy(xpath = "//a[@title='Expand']//parent::*//*[text()='CDD/KYC Risk Attributes']//parent::*//a")
    public static WebElement cddKycRiskAttributesExpand;

    @FindBy(xpath = "//a[@title='Expand']//parent::*//*[text()='Supplementary attributes']//parent::*//a")
    public static WebElement expandSupplementary;

    @FindBy(xpath = "//select[@name='ORGUNIT_CODE']")
    public static WebElement selectOrgUnit;

    @FindBy(xpath = "//td[contains(@class,'CASE_IDENTIFIER')]//a")
    public static WebElement select_CaseID;

    public static String getCardListCount = "//table[contains(@id,'CaseEntitiesCard')]//tbody//tr";

    @FindBy(xpath = "//table[contains(@id,'CaseEntitiesCard')]//tbody//tr[1]//input[contains(@name,'checkedRow')]//parent::td")
    public static WebElement selctCheckBox;

    @FindBy(xpath = "//table[contains(@id,'CaseEntitiesCard')]//tbody//tr[1]//td//img[@title='Unlink Card from Case']")
    public static WebElement unLinkCard;

    @FindBy(xpath = "//img[contains(@alt,'Create case on selected customer')]")
    public static WebElement newCaseFromCustomer;

    @FindBy(xpath = "//img[contains(@alt,'Create cases on selected account')]")
    public static WebElement newCaseFromAccount;

    @FindBy(xpath = "//img[contains(@alt,'Create a new case on selected Transaction')]")
    public static WebElement newCaseFromTRx;

    @FindBy(xpath = "//img[contains(@alt,'Create a new case on selected card')]")
    public static WebElement newCaseFromCard;

    @FindBy(xpath = "(//table//tr//tbody//input[@type='checkbox']//parent::td)[1]")
    public static WebElement selectCheckkBox;

    @FindBy(xpath = "//span[@class='SectionDivider ' and text()='Case Management']")
    public static WebElement customerManSec;

    @FindBy(xpath = "//span[@class='SectionDivider ' and text()='Case Management']//parent::div/a")
    public static WebElement customerManSecExpand;

    @FindBy(xpath = "//a[contains(@title,'Go back to Case')][1]")
    public static WebElement caseDeatails;

    @FindBy(xpath = "//td[contains(@class,'DISC_DiscStatus')]/span")
    public static WebElement disclosureStatus;

    @FindBy(xpath = "//textarea[contains(@id,'AlertDescription')]")
    public static WebElement changeAlertType;

    @FindBy(xpath = "//textarea[contains(@id,'CaseDescription')]")
    public static WebElement changeCaseType;

    @FindBy(xpath = "//a[text()='Cases *']")
    public static WebElement caseTab;

    @FindBy(xpath = "//img[@alt='Create a new case on customer']")
    public static WebElement createNewCaseOnCustomer;


}

