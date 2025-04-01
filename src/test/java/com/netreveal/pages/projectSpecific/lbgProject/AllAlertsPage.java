package com.netreveal.pages.projectSpecific.lbgProject;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.pages.HomePage;
import org.openqa.selenium.By;

import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.WebElement;


public class AllAlertsPage extends CommonNetRevealPage<HomePage> {

    @FindBy(xpath = "//input[@name='ALERT_IDENTIFIER' and @type='text']")
    public static WebElement inputAlertId;

    @FindBy(xpath = "")
    public static WebElement alertId;

    @FindBy(xpath = "")
    public static WebElement buttonUpdateFmBookEntity;

    @FindBy(xpath = "")
    public static WebElement dropdownReasonSelected;

    @FindBy(xpath = "")
    public static WebElement valueFmBookEntity;

    @FindBy(xpath = "")
    public static WebElement textFmBookEntity;

    @FindBy(xpath = "")
    public static WebElement tableCellTradeId;

    @FindBy(xpath = "")
    public static WebElement valueTradeId;

    @FindBy(xpath = "")
    public static WebElement valueCaseId;

    @FindBy(xpath = "")
    public static WebElement imgButtonLinkCurrentAlert;

    @FindBy(xpath = "")
    public static WebElement fmBookEntityAction;

    @FindBy(xpath = "")
    public static WebElement linkToolbarCaseId;

    @FindBy(xpath = "")
    public static WebElement buttonInfoReceived;

    @FindBy(xpath = "")
    public static WebElement buttonQaCompleted;

    @FindBy(xpath = "")
    public static WebElement tableCellAssociatedPartyName;

    @FindBy(xpath = "")
    public static WebElement labelAlertReason;

    @FindBy(xpath = "")
    public static WebElement plusButtonManualSarDetails;

    @FindBy(xpath = "")
    public static WebElement labelTypeSubType;

    @FindBy(xpath = "")
    public static WebElement tableCellUserName;

    @FindBy(name = "CUSTOMER_NAME")
    public static WebElement inputCustomerName;

    @FindBy(xpath = "//td[contains(@class,'ASSIGNED_TO')]")
    public static WebElement tableCellAssignedTo;

    @FindBy(xpath = "//div[text()='Processing...']")
    public static WebElement popupProcessing;

    public static By popupProcessing1 = By.xpath("//div[text()='Processing...']");

    @FindBy(id = "LBG_EIM_SearchAllAlerts_LinkedTo")
    public static WebElement plusButtonLinkedTo;

    @FindBy(xpath = "//a[@id='LBG_EIM_SearchAllAlerts_SupplementaryAttributes' and contains(@class,'collapse collapsed')]")
    public static WebElement plusButtonSupplementaryAttributes;

    @FindBy(name = "ORGUNIT_ID")
    public static WebElement dropdownOrgUnit;

    @FindBy(xpath = "//select[@name='ACTIVE_FLAG']")
    public static WebElement dropdownActiveStatus;

    @FindBy(xpath = "//*[@id='LBG_EIM_MyAlertsSearchResults_interactiveListTable_LBG_EIM_AlertStatusResourceKey_1_filterCell']/span/button")
    public static WebElement buttonDropdownStatus;

    @FindBy(name = "DOMAIN_ID")
    public static WebElement dropdownTypeOrSubType;

    @FindBy(name = "SOURCE_SYSTEM")
    public static WebElement dropdownSource;

    @FindBy(xpath = "//select[@name='STATUS_ID']")
    public static WebElement dropdownStatus;

    @FindBy(xpath = "//td[contains(@class,'ORGUNIT')]")
    public static WebElement tableCellOrgUnit;

    @FindBy(xpath = "//td[contains(@class,'EMPLOYEE_NAME')]/a")
    public static WebElement tableCellMainEmployeeName;

    @FindBy(xpath = "//span[contains(@class,'EmployeeId') and contains(@class,'Right')]")
    public static WebElement labelEmployeeId;

    @FindBy(xpath = "//*[text()='Today']")
    public static WebElement todayButton;

    @FindBy(xpath = "//a[text()='Alert Management']")
    public static WebElement linkAlertManagement;

    @FindBy(xpath = "//a[contains(@id,'PeopleAndDates')]")
    public static WebElement plusButtonPeopleAndDate;

    @FindBy(xpath = "//span[contains(@class,'AlertClosedOn') and contains(@class,'Right')]")
    public static WebElement labelClosedOn;

    @FindBy(xpath = "")
    public static WebElement buttonRequestClose;

    @FindBy(xpath = "//*[contains(@src,'back.png')]")
    public static WebElement buttonBack;

    @FindBy(id = "back")
    public static WebElement buttonBack1;

    @FindBy(xpath = "//td[contains(@class,'ALERT_SCORE')]")
    public static WebElement tableCellScore;

    @FindBy(xpath = "//span[contains(@class,'LastUpdatedOn') and contains(@class,'Right')]")
    public static WebElement labelLastUpdatedOn;

    @FindBy(xpath = "//td[contains(@class,'PRIORITY')]/span")
    public static WebElement tableCellPriority;

    @FindBy(xpath = "//td[contains(@class,'CREATION_TIMESTAMP')]")
    public static WebElement tableCellCreatedOn;

    @FindBy(xpath = "//span[contains(@class,'AssignedBy') and contains(@class,'Right')]")
    public static WebElement labelAssignedBy;

    public static By tableCellCustomerName = By.xpath("//td[contains(@class,'CUSTOMER_NAME')]/a");

    @FindBy(xpath = "//td[contains(@class,'CUSTOMER_NAME')]/a")
    public static WebElement tableCellCustomerName1;

    @FindBy(xpath = "//span[contains(@class,'LBG_EIM_CorpSummary_CustRefID ')]")
    public static WebElement labelCustomerId;

    @FindBy(xpath = "//span[contains(@class,'pairRight fieldspan_AML__CustomerName_RO_v32')]")
    public static WebElement labelCustomerName;

    @FindBy(xpath = ".//td[contains(@class,'CASE_IDENTIFIER')]/a")
    public static WebElement tableCellCaseId;

    @FindBy(xpath = "//input[contains(@id,'AlertShortDescription')]")
    public static WebElement inputFilterDescription;

    public static By lockSymbol = By.xpath("//*[@class=' ROW_LOCK']//img");

    @FindBy(xpath = "//span[contains(@id,'UnlinkAlert')]")
    public static WebElement buttonUnlink;

    public static By tableCellCaseId1 = By.xpath(".//td[contains(@class,'CASE_IDENTIFIER')]/a");

    @FindBy(xpath = "//a[@id='LBG_EIM_AlertKeyActiontab']")
    public static WebElement valAlertKeyActions;

    @FindBy(xpath = "//span[text()='Link to New Case']")
    public static WebElement buttonLinkToNewCase;

    @FindBy(xpath = "//img[@alt='Link selected alert(s) to the current case']")
    public static WebElement buttonLinkToCurrentCaseMass;

    public static By buttonLinkToExistingCase1 = By.xpath("//span[text()='Link to Existing Case']");

    public static By tableCellStatus = By.xpath("//td[contains(@class,'STATUS_RESOURCE_KEY')]");
    public static By tableCellCheckbox = By.xpath("//td[contains(@class,'check')]//label");

    @FindBy(xpath = "//*[@id='LBG_EIM_ViewAssembleCaseInformationCaseDetailsEIM_btnEntities3_spanicon' and text()='Entities']")
    public static WebElement imgButtonEntitiesDropdown1;

    @FindBy(xpath = "//td[contains(@class,'STATUS_RESOURCE_KEY')]")
    public static WebElement tableCellStatus1;

    public static By tableCellRelatedAlertsAlertId = By.xpath("//td[contains(@class,'ALERT_IDENTIFIER')]");

    @FindBy(xpath = "//*[contains(@id,'AlertKeyAction')]|//*[contains(@id,'CaseKeyAction')]")
    public static WebElement tabAlertKeyActions;

    @FindBy(xpath = "//a[contains(@id,'AlertInformation') and contains(@id,'tab')]")
    public static WebElement linkAssembleAndAlertInfo;

    @FindBy(xpath = "//img[@alt='Link Customer To Alert']")
    public static WebElement imgButtonLinkCustomerToAlert;

    @FindBy(xpath = "//td[contains(@class,'CHANGE_MAIN_EMPLOYEE')]/a")
    public static WebElement tableCellMakeMainEmployee;

    @FindBy(xpath = "//td[contains(@class,' IS_MAIN_EMPLOYEE')]")
    public static WebElement tableCellMainEmployeeFlag;

    @FindBy(xpath = "//a//span[text()='Employees']")
    public static WebElement listDropdownEmployees;

    @FindBy(xpath = "//td[contains(@class,'UNLINK_IMG_SRC')]/span[contains(@class,'disabled')]|//a[@class='disabledButton iconbutton right']")
    public static WebElement imgButtonUnlinkDisabled;

    @FindBy(id = "LBG_EIM_AssembleViewAlertInformationEIM_AlertDetailsAssembleViewCaseInformation_Subjects20_spanicon")
    public static WebElement imgButtonSubjectsDropdown;

    @FindBy(xpath = "//a//span[text()='Customers' and contains(@id,'AssembleViewAlertInformation')]")
    public static WebElement listDropdownCustomers;

    @FindBy(xpath = "//td[contains(@class,'CHANGE_MAIN_CUSTOMER')]/a|//a[text()='Make Main']")
    public static WebElement tableCellMakeMainCustomer;

    @FindBy(xpath = "//img[@alt='Link Customer']")
    public static WebElement imgButtonLinkCustomerTreeView;

    @FindBy(xpath = "//a[contains(@class,'disabled')]//img[@alt='Link Customer']")
    public static WebElement imgButtonLinkCustomerTreeViewDisabled;

    @FindBy(xpath = "//span[text()='Entities']/img")
    public static WebElement imgButtonEntitiesDropdown;

    @FindBy(xpath = "//span[text()='Entities']/img/../../following-sibling::a/../following-sibling::ul//a[span='Related Alerts']/span")
    public static WebElement listDropdownRelatedAlerts;

    // Ensure uniqueness in field naming for duplicates
    @FindBy(xpath = "//span[text()='Link to Existing Case']")
    public static WebElement buttonLinkToExistingCase;

    @FindBy(xpath = "//span[text()='Link to Current Case']")
    public static WebElement buttonLinkToCurrentCase;

    // Optionally rename or handle duplicates if they're intended separately
    @FindBy(xpath = "//span[text()='Link to Existing Case']")
    public static WebElement buttonLinkToExistingCaseAlt;

    @FindBy(xpath = "//a[text()='Current Alerts']")
    public static WebElement imgButtonCurrentAlerts;

    @FindBy(xpath = "//img[@alt='Link alert(s) to an existing case']")
    public static WebElement buttonLinkToExistingCaseMass;

    @FindBy(id = "LBG_AML__uLinkAlertToNewCaseToBeInvestigatedStatus_spanicon")
    public static WebElement buttonLinkAlertToNewCase;

    @FindBy(xpath = "//input[@value='C']")
    public static WebElement radioButtonGoToCaseDetails;

    @FindBy(id = "Save_spanicon")
    public static WebElement buttonSave;

    @FindBy(xpath = "//span/img[@alt='Link alert(s) to a new case']")
    public static WebElement buttonLinkToNewCaseMass;

    public static By tableRowsAlertTable = By
            .xpath("//table[@id='EIM_AlertsSearchResults_interactiveListTable']//tbody//tr");

    public static By buttonAlertStatusDropdown = By
            .xpath("//*[@id='LBG_EIM_AlertEntitiesRelatedAlerts_1_interactiveListTable_EIM_AlertStatusResourceKey_filterCell']/span/button");

    @FindBy(xpath = "//*[@id='LBG_EIM_AlertEntitiesRelatedAlerts_1_interactiveListTable_EIM_AlertStatusResourceKey_filterCell']/span/button")
    public static WebElement buttonAlertStatusDropdown1;

    @FindBy(xpath = "")
    public static WebElement tableRowRecordNotFound;

    public static By statusDropdownValueClosed = By.xpath(
            "//table[@id='EIM_AlertsSearchResults_interactiveListTable']//thead/tr[1]/td[@id='EIM_AlertsSearchResults_interactiveListTable_EIM_AlertStatusResourceKey_filterCell']//ul//li[@class='ui-menu-item' and a='Closed']/a");
    public static By tableCellConsentStatus = By.xpath("//td[contains(@class,'CONSENT')]");

    public static By tableCellCreatedOn1 = By.xpath("//td[contains(@class,'CREATION_TIMESTAMP')]");

    public static By tableCellScore1 = By.xpath("//td[contains(@class,'ALERT_SCORE')]");

    public static By tableCellMainEmployeeName1 = By.xpath("//td[contains(@class,'EMPLOYEE_NAME')]/a");

    @FindBy(name = "CASE_IDENTIFIER")
    public static WebElement inputCaseId;

    @FindBy(name = "CUSTOMER_SOURCE_REF_ID")
    public static WebElement inputCustomerId;

    @FindBy(name = "CREATION_TIMESTAMP_FROM")
    public static WebElement inputCreatedBetweenFrom;

    @FindBy(xpath = "//input[contains(@id,'_TO')]|//input[contains(@name,'CREATION_TIMESTAMP_TO')]")
    public static WebElement inputCreatedBetweenTo;

    @FindBy(name = "LATEST_ACTION_TIMESTAMP_FROM")
    public static WebElement inputLastUpdatedBetweenFrom;

    @FindBy(xpath = "//input[@name='ACTION_DATE_TO']|//input[@name='LATEST_ACTION_TIMESTAMP_TO']")
    public static WebElement inputLastUpdatedBetweenTo;

    @FindBy(name = "CLOSED_ON_TIMESTAMP_FROM")
    public static WebElement inputClosedBetweenFrom;

    @FindBy(name = "CLOSED_ON_TIMESTAMP_TO")
    public static WebElement inputClosedBetweenTo;

    @FindBy(name = "CASE_NAME")
    public static WebElement inputCaseName;

    @FindBy(name = "ALTERNATE_CASE_ID")
    public static WebElement inputAlternateId;

    @FindBy(name = "allAlerts.ASSIGNED_TO")
    public static WebElement inputAssignedTo;

    @FindBy(name = "allAlerts.ASSIGNED_BY")
    public static WebElement inputAssignedBy;

    @FindBy(name = "EMPLOYEE_NAME")
    public static WebElement inputMainEmployeeName;

    @FindBy(name = "EMPLOYEE_ID")
    public static WebElement inputMainEmployeeId;

    @FindBy(name = "ALERT_SCORE_FROM")
    public static WebElement inputAlertScoreFrom;

    @FindBy(name = "ALERT_SCORE_TO")
    public static WebElement inputAlertScoreTo;

    @FindBy(xpath = "//div[@class='ab-notification success']")
    public static WebElement labelSuccessMessage;

    @FindBy(name = "DUE_DATE")
    public static WebElement inputDueDate;

    @FindBy(xpath = ".//input[contains(@id,'AlertId')]| //input[@title='Alert Identifier']")
    public static WebElement inputAlertIdFilterBox;

    @FindBy(xpath = "//input[contains(@id,'CustomerSourceRefId')]")
    public static WebElement inputCustomerIdFilterBox;

    @FindBy(xpath = "//input[contains(@id,'EmpEmployeeId')]")
    public static WebElement inputEmployeeIdFilterBox;

    @FindBy(xpath = "//input[contains(@id,'AccountsrcID')]")
    public static WebElement inputAccountFilterBox;

    @FindBy(id = "clear")
    public static WebElement buttonClear;

    @FindBy(xpath = "//*[@id='Search_spanicon']")
    public static WebElement buttonSearch;

    @FindBy(xpath = "//span[text()='Assign']")
    public static WebElement buttonAssign;

    @FindBy(xpath = "//td[contains(@class,'CUSTOMER_NAME')]/a")
    public static WebElement customerNameLinkText;

    @FindBy(className = "collapsibleButtonsOuter")
    public static WebElement collapsibleButtonsOuter;

    @FindBy(name = "COMMENT")
    public static WebElement textAreaComment;

    @FindBy(name = "COMMENT_TEXT")
    public static WebElement textAreaCommentText;

    @FindBy(name = "PRIORITY")
    public static WebElement dropdownPriority;

    @FindBy(xpath = "//td[contains(@class,'ALERT_IDENTIFIER')]//a|//td[contains(@class,'SELECT_ALERT')]//a")
    public static WebElement tableCellAlertId;

    public static By tableCellAlertId1 = By
            .xpath("//td[contains(@class,'ALERT_IDENTIFIER')]//a|//td[contains(@class,'SELECT_ALERT')]//a");

    @FindBy(xpath = "//*[@id='dcDataCount']/*")
    public static WebElement getTotalRecordCount;

    @FindBy(xpath = "(//*[contains(text(),'Under Investigation') and contains(@class,'row')]//parent::*)[1]")
    public static WebElement graphUnderInvstgtnConsentCase;

    @FindBy(xpath = "//div[@id='chart2']//*[contains(text(),'Status')]//parent::p//a[text()='Reset']")
    public static WebElement resetStatusGraphConsentCase;

    @FindBy(xpath = "(//*[contains(text(),'No Queue') and contains(@class,'row')]//parent::*)[1]")
    public static WebElement graphNoQueueFmAlertDash;

    @FindBy(xpath = "(//*[contains(text(),'High Risk Instrument') and contains(@class,'row')]//parent::*)[1]")
    public static WebElement graphHighRiskInstrumentDetectionBoard;

    @FindBy(xpath = "//div[@id='chart2']//*[contains(text(),'Detections')]//parent::p//a[text()='Reset']")
    public static WebElement resetDetectionGraphDetectionDashboard;

    public static String getAlertType = "//select[@name='ALERT_TYPE']//option[contains(text(),'X') and @selected]";

    @FindBy(xpath = "//a[text()='Commentary']")
    public static WebElement imgButtonAddCommentary;

    @FindBy(xpath = "//img[@alt='Send Notification']")
    public static WebElement imageSendNotification;

    @FindBy(xpath = "//img[contains(@alt,'Create Alert on selected customer')]")
    public static WebElement createNewAlertFromCustomer;

    @FindBy(xpath = "(//*[contains(@class,'cs-checkbox')])[2]")
    public static WebElement selectCheckBox;

    @FindBy(xpath = "//img[contains(@alt,'Create a new alert  on selected Transaction')]")
    public static WebElement createNewAlertFromTransaction;

    @FindBy(xpath = "//img[contains(@alt,'Create a new alert  on selected card')]")
    public static WebElement createNewAlertFromSelectCards;

    @FindBy(xpath = "//td[contains(@class,'IS_MAIN_CUSTOMER')]")
    public static WebElement tableCellGetMainSubAParty;

    @FindBy(xpath = "//a[contains(@id,'AssociatedPartiesChangeMainCust')]")
    public static WebElement makeMainAssociatedPartyLink;

    @FindBy(xpath = "//*[@id='LBG_EIM_AlertCardstab' and text()='Cards']")
    public static WebElement listDropdownEntitiesCards;

    @FindBy(xpath = "//img[@alt='Link a card to the Alert']")
    public static WebElement imgButtonLinkCardToAlert;

    @FindBy(name = "ISSUED_DATE_TO")
    public static WebElement inputIssuedDateCard;

    @FindBy(xpath = "//td[contains(@class,'SELECT_CARD')]/a")
    public static WebElement selectCard;

    @FindBy(xpath = "//a[@id='LBG_EIM_AlertCustomerstab']")
    public static WebElement selectCustomerTab;

    @FindBy(xpath = "//*[@id='LBG_EIM_CaseEntitiesCardstab' and text()='Cards']")
    public static WebElement caseEntitiesCards;

    @FindBy(xpath = "//img[@alt='Link a card to the case']")
    public static WebElement imgButtonLinkCardToCase;

    public static String actionButton = "//a/*[text()='X']";
    public static String fromToStatusAuditLog = "//td[contains(@class,'FromStatus')]/*[text()='X']//parent::td//parent::tr//td[contains(@class,'ToStatus')]/*[text()='Y']";

    @FindBy(xpath = "(//*[contains(text(),'LBG Personal To Be Investigated') and contains(@class,'row')]//parent::*)[1]")
    public static WebElement personalToBeInvestigatedGraph;

    @FindBy(xpath = "(//td[contains(@class,'AuditLog_Date')]/span)[1]")
    public static WebElement auditDate;

    @FindBy(xpath = "(//td[contains(@class,'AuditLog_Action')]/span)[1]")
    public static WebElement auditAction;

    @FindBy(xpath = "(//td[contains(@class,'AuditLog_CommentText')])[1]")
    public static WebElement auditComment;

    @FindBy(xpath = "(//td[contains(@class,'AuditLog_PerformedBy')]/span)[1]")
    public static WebElement actionPerformedBy;

    @FindBy(xpath = "(//td[contains(@class,'AuditLog_Reason')]/span)[1]")
    public static WebElement auditReason;

    @FindBy(xpath = "(//td[contains(@class,'AuditActionDate')]/span)[1]")
    public static WebElement alertAuditDate;

    @FindBy(xpath = "(//td[@class='cell_EIM_AuditAction']/span)[1]")
    public static WebElement alertAuditAction;

    @FindBy(xpath = "(//td[contains(@class,'AuditComment')])[1]")
    public static WebElement alertAuditComment;

    @FindBy(xpath = "(//td[contains(@class,'AuditPerformedBy')]/span)[1]")
    public static WebElement alertActionPerformedBy;

    @FindBy(xpath = "(//td[contains(@class,'AuditReason')]/span)[1]")
    public static WebElement alertAuditReason;

    public static String updateTextInPage = "//*[text()='X']";

    @FindBy(xpath = "(//a[contains(text(),'Customer:')])[1]")
    public static WebElement accountDetailsTreeView;

    @FindBy(xpath = "//img[@alt='Link selected account(s) to the current alert']")
    public static WebElement linkAccountToCurrentAlert;

    @FindBy(xpath = "//a[@id='LBG_EIM_CustAccountListPersonaltab']")
    public static WebElement accountListTab;

    @FindBy(xpath = "AllAlertsPage.linkAccountToCrntAlert")
    public static WebElement linkConsentErrorMsg;

    @FindBy(xpath = "//a[@title='MainActionButton'][1]")
    public static WebElement mainActionButton;

    @FindBy(xpath = "//img[@alt='Link entity to current alert']")
    public static WebElement linkToCurrentAlert;

    @FindBy(xpath = "//img[@alt='Linked As']")
    public static WebElement linkedAsBubble;

    @FindBy(name = "LINK_CODE")
    public static WebElement linkedAsDropdown;

    @FindBy(xpath = "//*[contains(@id,'ChangeAPAssociationTypeLBG')]//span[text()='Save']")
    public static WebElement saveLinkedAsType;

    @FindBy(xpath = "//td[@class=' LINK_CODE']")
    public static WebElement getLinkedAsText;

    @FindBy(xpath = "//td[contains(@class,'LBG_EIM_CaseCounterparty_LinkedAs')]/span")
    public static WebElement getLinkTextCp;

    @FindBy(xpath = "//*[contains(@id,'ChangeCustomerAssociationTypeLBG')]//span[text()='Save']")
    public static WebElement saveCustomerLinkedType;

    @FindBy(xpath = "//*[contains(@id,'ChangeCounterpartyAssociationTypeLBG')]//span[text()='Save']")
    public static WebElement saveCpLinkedType;

    @FindBy(xpath = "//a/*[text()='Customers']")
    public static WebElement selectCustomerFromDropDown;

    @FindBy(xpath = "//*[contains(@id,'ChangeCustomerAssociationTypeLBG')]//span[text()='Save']")
    public static WebElement saveCustomerMainSub;

    @FindBy(xpath = "//td[@class=' LINK_CODE']")
    public static WebElement getLinkType;

    public static String moveToAlertDetails = "//table[contains(@id,'LBG_EIM_AlertsSearchResults')]//tr[X]//td[contains(@class,'ALERT_IDENTIFIER')]";
    public static String selectAlert = "//table[contains(@id,'LBG_EIM_AlertsSearchResults')]//tr[X]//td[contains(@class,'ALERT_IDENTIFIER')]/a";

    @FindBy(xpath = "//*[contains(text(),'CFG-80017')]")
    public static WebElement lockedMsg;

    @FindBy(xpath = "//a[text()='Alert Management']")
    public static WebElement alertManTab;

    @FindBy(xpath = "//a[@title='Expand']//parent::div//span[text()='People And Dates']")
    public static WebElement expandPeopleAndDates;

    @FindBy(xpath = "//label[text()='Case ID']//ancestor::td[contains(@class,'sectionDetailRow')]//a")
    public static WebElement selectCaseFromAlertManTab;

    @FindBy(xpath = "//*[contains(text(),'CGF-81002')]")
    public static WebElement errorMsg;

    public static String asPartyAsCus = "//*[text()='X']//parent::td//parent::tr//*[text()='Y']";
    public static String getCusName = "//*[text()='X']//parent::td//parent::tr//td[@class=' CUSTOMER_NAME']";
    public static String cusNameHyperlink = "//*[text()='X']//parent::td//parent::tr//td[@class=' CUSTOMER_NAME']/a";

    @FindBy(xpath = "//div[@class='cs-heading-navigation']//h1")
    public static WebElement getHeadingText;

    @FindBy(xpath = "//td[contains(@class,'ALERT_IDENTIFIER')]/a")
    public static WebElement alertResults;

    @FindBy(xpath = "(//td[contains(@class,'ALERT_IDENTIFIER')])[1]/a")
    public static WebElement selectAlertId;

    @FindBy(xpath = "(//td[contains(@class,'AuditToStatus')]//*)[1]")
    public static WebElement auditToStatus;

    @FindBy(xpath = "//*[contains(text(),'Total Alerts')]//*")
    public static WebElement getTotalAlertsFromDashboard;

    @FindBy(xpath = "//*[contains(@id,'DataTable')]//tr[@class='header']//th//div")
    public static WebElement getColumns;

    public static By getColumns1 = By.xpath(".//td[contains(@class,'CASE_IDENTIFIER')]/a");

    @FindBy(xpath = "//tr[contains(@class,'dc-table-row')]//td[3]/a")
    public static WebElement alertIdFromTableFromDashboard;

    @FindBy(xpath = "//div[contains(@class,'heading-navigation')]//h1")
    public static WebElement alertDetailsHeader;

    @FindBy(xpath = "//*[text()='no rows found']")
    public static WebElement noRowsFound;

    @FindBy(xpath = "//img[@alt='Link Employee']")
    public static WebElement imgButtonLinkEmployeesToAlert;

    @FindBy(xpath = "//td[contains(@class,'UNLINK_IMG_SRC')]/a")
    public static WebElement imgButtonUnlink;

    @FindBy(xpath = "//span[contains(@id,'LinkedAs') and text()='Save']")
    public static WebElement buttonLinkedAsSaveButton;

    @FindBy(xpath = "//img[@alt='Link Customer']")
    public static WebElement buttonLinkCustomers;
    @FindBy(xpath = "//span[text()='Assign']")
    public static WebElement btn_Assign;

    @FindBy(xpath = "//span[contains(@id,'ToBeInvestigated')]")
    public static WebElement btn_To_Be_Investigated;


    @FindBy(xpath = "//img[@alt='Link Customer']")
    public static WebElement btn_LinkCustomers;

    @FindBy(xpath = "//*[contains(@id,'GROUP_ID')]")
    public static WebElement dropdownInGroup;

    @FindBy(name = "LINK_CODE")
    public static WebElement dropdownLinkedAs;

    @FindBy(name = "ALERT_TYPE")
    public static WebElement dropdownAlertType;
    @FindBy(name = "DOMAIN_ID")
    public static WebElement dropdown_TypeORSubType;

    @FindBy(name = "ALERT_TYPE")
    public static WebElement dropdown_Alert_Type;

    @FindBy(name = "USER_NAME")
    public static WebElement inputUserName;

    @FindBy(name = "CUSTOMER_NAME")
    public static WebElement inputMainCustomerName;

    @FindBy(xpath = "//td[contains(@class,'EMPLOYEE_ID')]")
    public static WebElement tableCellEmployeeId;

    @FindBy(xpath = "//img[@alt='Link an account to the Alert']")
    public static WebElement imgButtonLinkAccountToAlert;

    @FindBy(xpath = "//a[span='Accounts']/span")
    public static WebElement listDropdownAccounts;

    @FindBy(xpath = "//*[@id='LBG_EIM_EntityAlertTransactionstab' and text()='Transactions']")
    public static WebElement listDropdownTransactions;

    @FindBy(xpath = "//img[@alt='Link another transaction to the Alert']")
    public static WebElement imgButtonLinkTransactionToAlert;

    @FindBy(xpath = "//input[contains(@id,'TransactionSourceId')]")
    public static WebElement inputTransactionFilterBox;

    @FindBy(xpath = "//*[@id='LBG_EIM_AlertEntitiesAccounttab' and text()='Accounts']")
    public static WebElement listDropdownAccounts1;

    @FindBy(xpath = "//img[@alt='Link another Associated Party']")
    public static WebElement imgButtonLinkAssociatedPartyToAlert;

    @FindBy(xpath = "//a[contains(@class,'disabled')]//img[contains(@src,'Link.png')]")
    public static WebElement imgButtonLinkDisabled;

    @FindBy(xpath = "//*[@id='LBG_EIM_AlertSubjects_AssociatedPartiestab']")
    public static WebElement listDropdownOtherAssociatedParties;

    @FindBy(xpath = "//img[@alt='Link Associated Party']")
    public static WebElement imgButtonLinkAssociatedPartyTreeView;

    @FindBy(xpath = "//input[contains(@id,'AssociatedPartiesName')]")
    public static WebElement inputAssociatedPartyNameFilterBox;

    @FindBy(xpath = "//span[text()='Close']")
    public static WebElement buttonClose;

    @FindBy(name = "REASON_CODE")
    public static WebElement dropdownReason;

    @FindBy(xpath = "//a[contains(@title,'Go back to Alert')]/span")
    public static WebElement linkToolbarAlertId;

    @FindBy(xpath = "//span[contains(@id,'Reopen')]")
    public static WebElement buttonReopen;

    @FindBy(xpath = "//span[text()='Reopen']")
    public static WebElement buttonReopen1;

    @FindBy(xpath = "//span[contains(@id,'ToBeInvestigated')]")
    public static WebElement buttonToBeInvestigated;

    @FindBy(xpath = "//span[contains(@id,'AlertUpdate') and text()='Save']")
    public static WebElement buttonSaveAlertDetails;

    @FindBy(xpath = "//span[contains(@class,'minMaxButton')]")
    public static WebElement minMaxButtonSearchMyAlerts1;

    @FindBy(xpath = "//img[contains(@alt,'Send') and( contains(@alt,'Notification') or contains(@alt,'notification'))]")
    public static WebElement imgButtonSendNotification;

    @FindBy(xpath = "//td[contains(@class,'UserName') or contains(@class,'userName') ]/a")
    public static WebElement linkUserNameSearchResult;

    @FindBy(xpath = "//td[contains(@class,'LINK_TYPE')]/a")
    public static WebElement tableCellLinkedAsBubble;

    @FindBy(xpath = "//td[contains(@class,'LINK_TYPE')]")
    public static WebElement tableCellLinkedAs;

    @FindBy(xpath = "//span[text()='Content']//img")
    public static WebElement imgButtonContentDropdown;

    @FindBy(xpath = "//*[@id='LBG_EIM_View_AlertContentNotestab']")
    public static WebElement listDropdownNotes;

    @FindBy(xpath = "//img[@alt='Add a note to Alert']")
    public static WebElement imgButtonAddNote;

    @FindBy(xpath = "//span[contains(@id,'AddNote') and text()='Save']")
    public static WebElement buttonAddNoteSaveButton;

    @FindBy(xpath = "//td[contains(@class,'cell_LBG_EIM_AlertNote')]")
    public static WebElement tableCellNote;

    @FindBy(xpath = "//a[text()='Attached Files']")
    public static WebElement linkAttachedFiles;

    @FindBy(xpath = "//a[span='Attached Files']/span")
    public static WebElement listDropdownAttachedFiles;

    @FindBy(xpath = "//img[@alt='Alert Tasks']")
    public static WebElement imgButtonTasks;

    @FindBy(xpath = "//td[contains(@class,'ASSIGNED_TO')]/a")
    public static WebElement tableCellAssignedToLink;

    @FindBy(xpath = "//td[contains(@class,'SELECT_ALERT')]/a|//a[contains(@title,'Alert Identifier')]")
    public static WebElement tableCellSelectAlert;

    @FindBy(xpath = "//td[contains(@class,'CUSTOMER_SOURCE_REF_ID')]")
    public static WebElement tableCellCustomerId;

    @FindBy(xpath = "//td[contains(@class,'ACCOUNT_SOURCE_REF_ID')]/a")
    public static WebElement tableCellAccountId;

    @FindBy(xpath = "//td[contains(@class,'SOURCE_TXN_NUM')]/a")
    public static WebElement tableCellTransactionId;

    @FindBy(xpath = "//span[text()='QA Review']")
    public static WebElement buttonQaReview;

    @FindBy(xpath = "//*[@id='ui-datepicker-div']/div[contains(@class,'buttonpane')]/button[text()='Today']")
    public static WebElement buttonCalendarToday;

    @FindBy(id = "LBG_EIM_AlertsSearchResults_interactiveListTable_LBG_EIM_AlertShortDescription_filterCell_0")
    public static WebElement tableFilterDescription;

    @FindBy(xpath = "//td[contains(@class,'DESCRIPTION')]")
    public static WebElement tableCellAlertDesc;

    @FindBy(xpath = "//label[text()='Stay on this alert']")
    public static WebElement radioButtonStayOnThisAlert;

    @FindBy(xpath = "//span[text()='Close as Non Suspicious']|//span[text()='Close Non-Suspicious']")
    public static WebElement buttonCloseAsNonSuspicious;

    @FindBy(xpath = "//div[contains(@class,'success')]")
    public static WebElement labelNotificationSuccessMessage;

    @FindBy(xpath = "//*[text()='Update Consent']")
    public static WebElement buttonUpdateConsent;

    @FindBy(xpath = "//div[normalize-space()='Alert Identifier']")
    public static WebElement tableCellConsentAlertId;

    public static By tableCellConsentAlertId1 = By.xpath("//div[normalize-space()='Alert Identifier']");

    @FindBy(xpath = "//a[text()='Open AML Alerts']")
    public static WebElement imgButtonOpenAmlAlerts;

    @FindBy(xpath = "//img[contains(@alt,'Go back to Alert')]")
    public static WebElement imgAlertDetails;

    @FindBy(xpath = "//img[@alt='Print Summary']")
    public static WebElement imgPrint;

    @FindBy(xpath = "//img[@alt='My Alerts']")
    public static WebElement imgMyAlert;

    @FindBy(xpath = "//a[text()='Trade Summary']")
    public static WebElement tabTradeSummary;

    @FindBy(xpath = "//*[text()='Assign to me']")
    public static WebElement linkAssignToMe;

    @FindBy(xpath = "//span[contains(@class,'pairRight fieldspan_LBG_AML__Consent_Static')]")
    public static WebElement textVerifyConsent;

    @FindBy(xpath = "//*[text()='People And Dates']/..//a[@title='Expand']")
    public static WebElement plusButtonPeopleAndDates;

    @FindBy(xpath = "//span[@class='pairRight fieldspan_LBG_AML__AssignedTo_RO_v32 ']//span")
    public static WebElement textAssignedTo;

    @FindBy(xpath = "//*[text()='Create Case - Manage Customer']")
    public static WebElement buttonCreateCaseManageCustomer;

    @FindBy(xpath = "//*[text()='Search for Alerts by Account/Scenario']")
    public static WebElement buttonSearchForAlertsByAccountOrScenario;

    @FindBy(xpath = "//input[@name='REASON_NAME']")
    public static WebElement inputScenario;

    @FindBy(xpath = "//*[text()='Reporting Sort Code']")
    public static WebElement fieldReportingSortCode;

    @FindBy(xpath = "//a[@title='Select to change a view or reset view to default']")
    public static WebElement buttonResetViewToDefault;

    @FindBy(xpath = "//*[contains(@title,'Status')]")
    public static WebElement inputAlertStatusDropdown;

    @FindBy(xpath = "//*[text()='Alert Status']")
    public static WebElement fieldAlertStatus;

    @FindBy(xpath = "//a[@title='Select to clear or hide/show filters']")
    public static WebElement buttonSelectToClearOrHideShowFilters;

    @FindBy(xpath = "//*[text()='Created On']")
    public static WebElement labelCreatedOn;

    @FindBy(xpath = "//*[text()='Alert Management']")
    public static WebElement tabAlertManagement;

    @FindBy(xpath = "//*[contains(@class,'ab-icon-arrow-left')]")
    public static WebElement buttonBackLink;

    @FindBy(xpath = "//span[@class='pairRight fieldspan_LBG_AMLCB__Consent_Static ']")
    public static WebElement textNilConsent;

    @FindBy(name = "REASON_CODE")
    public static WebElement dropdownConsentReason;

    @FindBy(id = "LBG_EIM_ReasonAndCommentEdit__LBG_EIM_Comment_1")
    public static WebElement textBoxConsentDescription;

    @FindBy(id = "Save")
    public static WebElement buttonSaveConsent;

    @FindBy(xpath = "//td[contains(@class,'STATUS_RESOURCE')]")
    public static WebElement getAlertStatus;

    @FindBy(xpath = "//*[contains(text(),'Total Alerts')]//*")
    public static WebElement getTotalAlertsFromDasboard;

    @FindBy(xpath = "//*[contains(text(),'LBG Consent To be Investigated') and contains(@class,'row')]//parent::*")
    public static WebElement graphSecPersonalCustomerType;

    @FindBy(xpath = "//*[contains(text(),'Queue Name')]//parent::p//*[text()='Reset']")
    public static WebElement resetCustomerTypeChart;

    @FindBy(xpath = "//a[contains(@id,'AssociatedPartiesChangeMainCust')]")
    public static WebElement makeMainCp;

    @FindBy(xpath = "//td[contains(@class,'IS_MAIN_CUSTOMER')]")
    public static WebElement tableIsMainCp;

    public static String linkConsentAlertId = "//span[contains(@class,'pairRight fieldspan_AML__Consent_Static')]//*[text()='X']";

    @FindBy(id = "back")
    public static WebElement backToConsentAlert;

    public static By tableCellTransactionId1 = By.xpath("//td[contains(@class,'SOURCE_TXN_NUM')]/a");

    public static By tableCellCustomerId1 = By.xpath("//td[contains(@class,'CUSTOMER_SOURCE_REF_ID')]");

    public static String AlertDetailsAlertId = "//*[contains(@class,'navigation')]//*[contains(text(),'X')]";

    public static By tableCellAlertDesc1 = By.xpath("//td[contains(@class,'DESCRIPTION')]"); // new xpath added by BAE

    public static By tableCellAccountId1 = By.xpath("//td[contains(@class,'ACCOUNT_SOURCE_REF_ID')]/a");

    @FindBy(xpath = "//*[text()='Subjects']//img")
    public static WebElement imgButtonSubjects;

    @FindBy(xpath = "//a[@id='LBG_EIM_AirwayBillCounterpartyContenttab']")
    public static WebElement counterpartyTab;

    @FindBy(xpath = "//*[text()='Reset to Default View']")
    public static WebElement buttonResetToDefaultView;

    @FindBy(xpath = "//*[text()='Clear Filters']")
    public static WebElement buttonClearFilters;

    @FindBy(xpath = "//span[contains(@class,'AssignedTo')]//span")
    public static WebElement labelAssignedTo;

    @FindBy(xpath = "//*[@id='ab-notification-description' and contains(text(),'has been locked by user')]")
    public static WebElement linkUserLocked;

    @FindBy(xpath = "(//*[contains(@class,'REASON_RAISED_ON_NAME')])[3]")
    public static WebElement textCounterparty;




    }
