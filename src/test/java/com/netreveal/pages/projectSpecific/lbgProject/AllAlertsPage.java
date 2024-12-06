package com.netreveal.pages.projectSpecific.lbgProject;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.pages.HomePage;
import org.openqa.selenium.By;

import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.WebElement;

import java.util.List;


public class AllAlertsPage extends CommonNetRevealPage<HomePage> {

    @FindBy(xpath = "//input[@name='ALERT_IDENTIFIER' and @type='text']")
    public static WebElement input_Alert_ID;

    @FindBy(name = "CUSTOMER_NAME")
    public static WebElement input_Customer_Name;

    @FindBy(xpath = "//td[contains(@class,'ASSIGNED_TO')]")
    public static WebElement table_cell_AssinedTo;

    @FindBy(xpath = "//div[text()='Processing...']")
    public static WebElement popup_processing;

    public static By popup_processing1 = By.xpath("//div[text()='Processing...']");

    @FindBy(id = "LBG_EIM_SearchAllAlerts_LinkedTo")
    public static WebElement plus_btn_LinkedTo;

    @FindBy(xpath = "//a[@id='LBG_EIM_SearchAllAlerts_SupplementaryAttributes' and contains(@class,'collapse collapsed')]")
    public static WebElement plus_btn_Supplementary_Attributes;

    @FindBy(name = "ORGUNIT_ID")
    public static WebElement dropdown_Org_unit;

    @FindBy(xpath = "//select[@name='ACTIVE_FLAG']")
    public static WebElement dropdown_Active_Status;

    @FindBy(xpath = "//*[@id='LBG_EIM_MyAlertsSearchResults_interactiveListTable_LBG_EIM_AlertStatusResourceKey_1_filterCell']/span/button")
    public static WebElement btn_dropdown_Status;

    @FindBy(name = "DOMAIN_ID")
    public static WebElement dropdown_Type_Or_Sub_Type;

    @FindBy(name = "SOURCE_SYSTEM")
    public static WebElement dropdown_Source;

    @FindBy(xpath = "//select[@name='STATUS_ID']")
    public static WebElement dropdown_Status;


    @FindBy(xpath = "//td[contains(@class,'ORGUNIT')]")
    public static WebElement table_cell_Org_Unit;

    @FindBy(xpath = "//td[contains(@class,'EMPLOYEE_NAME')]/a")
    public static WebElement table_cell_Main_Employee_Name;

    @FindBy(xpath = "//span[contains(@class,'EmployeeId') and contains(@class,'Right')]")
    public static WebElement label_Employee_ID;

    @FindBy(xpath = "//*[text()='Today']")
    public static WebElement todayButton;

    @FindBy(xpath = "//a[text()='Alert Management']")
    public static WebElement link_Alert_Management;

    @FindBy(xpath = "//a[contains(@id,'PeopleAndDates')]")
    public static WebElement plus_button_People_And_Date;

    @FindBy(xpath = "//span[contains(@class,'AlertClosedOn') and contains(@class,'Right')]")
    public static WebElement label_Closed_On;

    @FindBy(xpath = "//*[contains(@src,'back.png')]")
    public static WebElement button_Back;

    @FindBy(id = "back")
    public static WebElement button_Back1;

    @FindBy(xpath = "//td[contains(@class,'ALERT_SCORE')]")
    public static WebElement table_cell_Score;

    @FindBy(xpath = "//span[contains(@class,'LastUpdatedOn') and contains(@class,'Right')]")
    public static WebElement label_Last_Updated_On;

    @FindBy(xpath = "//td[contains(@class,'PRIORITY')]/span")
    public static WebElement table_cell_Priority;

    @FindBy(xpath = "//td[contains(@class,'CREATION_TIMESTAMP')]")
    public static WebElement table_cell_Created_On;

    @FindBy(xpath = "//span[contains(@class,'AssignedBy') and contains(@class,'Right')]")
    public static WebElement label_Assigned_By;

    public static By table_cell_Customer_Name = By.xpath("//td[contains(@class,'CUSTOMER_NAME')]/a");

    @FindBy(xpath = "//td[contains(@class,'CUSTOMER_NAME')]/a")
    public static WebElement table_cell_Customer_Name1;

    @FindBy(xpath = "//span[contains(@class,'LBG_EIM_CorpSummary_CustRefID ')]")
    public static WebElement label_Customer_ID;

    @FindBy(xpath = "//span[contains(@class,'pairRight fieldspan_AML__CustomerName_RO_v32')]")
    public static WebElement label_Customer_Name;

    @FindBy(xpath = ".//td[contains(@class,'CASE_IDENTIFIER')]/a")
    public static WebElement table_cell_Case_ID;

    @FindBy(xpath = "//input[contains(@id,'AlertShortDescription')]")
    public static WebElement input_Filter_Description;

    public static By lockSymbol = By.xpath("//*[@class=' ROW_LOCK']//img");

    @FindBy(xpath = "//span[contains(@id,'UnlinkAlert')]")
    public static WebElement btn_Unlink;

    public static By table_cell_Case_ID1 = By.xpath(".//td[contains(@class,'CASE_IDENTIFIER')]/a");

    @FindBy(xpath = "//a[@id='LBG_EIM_AlertKeyActiontab']")
    public static WebElement val_AlertKeyActions;

    @FindBy(xpath = "//span[text()='Link to New Case']")
    public static WebElement btn_Link_To_New_Case;

    @FindBy(xpath = "//img[@alt='Link selected alert(s) to the current case']")
    public static WebElement btn_Link_To_Current_Case_Mass;

    public static By btn_Link_To_Existing_Case1   = By.xpath("//span[text()='Link to Existing Case']");

    public static By table_cell_Status = By.xpath("//td[contains(@class,'STATUS_RESOURCE_KEY')]");
    public static By table_cell_checkBox = By.xpath("//td[contains(@class,'check')]//label");

    @FindBy(xpath = "//*[@id='LBG_EIM_ViewAssembleCaseInformationCaseDetailsEIM_btnEntities3_spanicon' and text()='Entities']")
    public static WebElement imgbutton_Entities_Dropdown1;

    @FindBy(xpath = "//td[contains(@class,'STATUS_RESOURCE_KEY')]")
    public static WebElement table_cell_Status1;

    public static By table_cell_Related_Alerts_Alert_ID = By.xpath("//td[contains(@class,'ALERT_IDENTIFIER')]");

    @FindBy(xpath = "//*[contains(@id,'AlertKeyAction')]|//*[contains(@id,'CaseKeyAction')]")
    public static WebElement tab_AlertKeyActions;

    @FindBy(xpath = "//a[contains(@id,'AlertInformation') and contains(@id,'tab')]")
    public static WebElement link_Assemble_and_Alert_Info;

    @FindBy(xpath = "//img[@alt='Link Customer To Alert']")
    public static WebElement imgbutton_Link_Customer_To_Alert;


    @FindBy(xpath = "//td[contains(@class,'CHANGE_MAIN_EMPLOYEE')]/a")
    public static WebElement table_cell_Make_Main_Employee;

    @FindBy(xpath = "//td[contains(@class,' IS_MAIN_EMPLOYEE')]")
    public static WebElement table_cell_MainEmployee_Flag;

    @FindBy(xpath = "//a//span[text()='Employees']")
    public static WebElement listdropdown_Employees;

    @FindBy(xpath = "//td[contains(@class,'UNLINK_IMG_SRC')]/span[contains(@class,'disabled')]|//a[@class='disabledButton iconbutton right']")
    public static WebElement imgbutton_UnLink_disabled;


    public static By listdropdown_Empoyees1 = By.xpath("//a//span[text()='Employees']");

    @FindBy(id = "LBG_EIM_AssembleViewAlertInformationEIM_AlertDetailsAssembleViewCaseInformation_Subjects20_spanicon")
    public static WebElement imgbutton_Subjects_Dropdown;

    @FindBy(xpath = "//a//span[text()='Customers' and contains(@id,'AssembleViewAlertInformation')]")
    public static WebElement listdropdown_Customers;

    @FindBy(xpath = "//td[contains(@class,'CHANGE_MAIN_CUSTOMER')]/a|//a[text()='Make Main']")
    public static WebElement table_cell_Make_Main_Customer;

    @FindBy(xpath = "//img[@alt='Link Customer']")
    public static WebElement imgbutton_LinkCustomer_Treeview;

    @FindBy(xpath = "//a[contains(@class,'disabled')]//img[@alt='Link Customer']")
    public static WebElement imgbutton_LinkCustomer_Treeview_disabled;

    @FindBy(xpath = "//span[text()='Entities']/img")
    public static WebElement imgbutton_Entities_Dropdown;

    @FindBy(xpath = "//span[text()='Entities']/img/../../following-sibling::a/../following-sibling::ul//a[span='Related Alerts']/span")
    public static WebElement listdropdown_RelatedAlerts;

    // Ensure uniqueness in field naming for duplicates
    @FindBy(xpath = "//span[text()='Link to Existing Case']")
    public static WebElement btn_Link_To_Existing_Case;

    @FindBy(xpath = "//span[text()='Link to Current Case']")
    public static WebElement btn_Link_To_Current_Case;

    // Optionally rename or handle duplicates if they're intended separately
    @FindBy(xpath = "//span[text()='Link to Existing Case']")
    public static WebElement btn_Link_To_Existing_Case_Alt;

    @FindBy(xpath = "//a[text()='Current Alerts']")
    public static WebElement imgbutton_CurrentAlerts;

    @FindBy(xpath = "//img[@alt='Link alert(s) to an existing case']")
    public static WebElement btn_Link_To_Existing_Case_Mass;

    @FindBy(id = "LBG_AML__uLinkAlertToNewCaseToBeInvestigatedStatus_spanicon")
    public static WebElement btn_LinkAlertToNewCase;

    @FindBy(xpath = "//input[@value='C']")
    public static WebElement radio_btn_Go_to_case_details;

    @FindBy(id = "Save_spanicon")
    public static WebElement btn_Save;

    @FindBy(xpath = "//span/img[@alt='Link alert(s) to a new case']")
    public static WebElement btn_Link_To_New_Case_Mass;

    public static By table_rows_Alert_Table = By
            .xpath("//table[@id='EIM_AlertsSearchResults_interactiveListTable']//tbody//tr");

    public static By btn_Alert_status_dropdown    = By.xpath("//*[@id='LBG_EIM_AlertEntitiesRelatedAlerts_1_interactiveListTable_EIM_AlertStatusResourceKey_filterCell']/span/button");

    @FindBy(xpath = "//*[@id='LBG_EIM_AlertEntitiesRelatedAlerts_1_interactiveListTable_EIM_AlertStatusResourceKey_filterCell']/span/button")
    public static WebElement btn_Alert_status_dropdown1;

    public static By status_dropdown_Value_Closed = By.xpath(
            "//table[@id='EIM_AlertsSearchResults_interactiveListTable']//thead/tr[1]/td[@id='EIM_AlertsSearchResults_interactiveListTable_EIM_AlertStatusResourceKey_filterCell']//ul//li[@class='ui-menu-item' and a='Closed']/a");
    public static By table_cell_Consent_Status = By.xpath("//td[contains(@class,'CONSENT')]");

    public static By table_cell_Created_On1 = By.xpath("//td[contains(@class,'CREATION_TIMESTAMP')]");

    public static By table_cell_Score1 = By.xpath("//td[contains(@class,'ALERT_SCORE')]");

    public static By table_cell_Main_Employee_Name1 = By.xpath("//td[contains(@class,'EMPLOYEE_NAME')]/a");

    @FindBy(name = "CASE_IDENTIFIER")
    public static WebElement input_Case_ID;

    @FindBy(name = "CUSTOMER_SOURCE_REF_ID")
    public static WebElement input_customer_ID;

    @FindBy(name = "CREATION_TIMESTAMP_FROM")
    public static WebElement input_Created_Between_From;

    @FindBy(xpath = "//input[contains(@id,'_TO')]|//input[contains(@name,'CREATION_TIMESTAMP_TO')]")
    public static WebElement input_Created_Between_To;

    @FindBy(name = "LATEST_ACTION_TIMESTAMP_FROM")
    public static WebElement input_Last_Updated_Between_From;

    @FindBy(xpath = "//input[@name='ACTION_DATE_TO']|//input[@name='LATEST_ACTION_TIMESTAMP_TO']")
    public static WebElement input_Last_Updated_Between_To;

    @FindBy(name = "CLOSED_ON_TIMESTAMP_FROM")
    public static WebElement input_Closed_Between_From;

    @FindBy(name = "CLOSED_ON_TIMESTAMP_TO")
    public static WebElement input_Closed_Between_To;

    @FindBy(name = "CASE_NAME")
    public static WebElement input_Case_Name;

    @FindBy(name = "ALTERNATE_CASE_ID")
    public static WebElement input_Alternate_ID;

    @FindBy(name = "allAlerts.ASSIGNED_TO")
    public static WebElement input_Assigned_To;

    @FindBy(name = "allAlerts.ASSIGNED_BY")
    public static WebElement input_Assigned_By;

    @FindBy(name = "EMPLOYEE_NAME")
    public static WebElement input_Main_Employee_Name;

    @FindBy(name = "EMPLOYEE_ID")
    public static WebElement input_Main_Employee_Id;

    @FindBy(name = "ALERT_SCORE_FROM")
    public static WebElement input_Alert_Score_From;

    @FindBy(name = "ALERT_SCORE_TO")
    public static WebElement input_Alert_Score_To;

    @FindBy(xpath = "//div[@class='ab-notification success']")
    public static WebElement label_Success_Message;

    @FindBy(name = "DUE_DATE")
    public static WebElement input_Due_Date;

    @FindBy(xpath = ".//input[contains(@id,'AlertId')]| //input[@title='Alert Identifier']")
    public static WebElement input_AlertID_filterBox;

    @FindBy(xpath = "//input[contains(@id,'CustomerSourceRefId')]")
    public static WebElement input_CustomerID_filterBox;

    @FindBy(xpath = "//input[contains(@id,'EmpEmployeeId')]")
    public static WebElement input_EmplopyeeID_filterBox;

    @FindBy(xpath = "//input[contains(@id,'AccountsrcID')]")
    public static WebElement input_Account_filterBox;

    // Continue similarly for all other By locators...

    @FindBy(id = "clear")
    public static WebElement btn_Clear;

    @FindBy(xpath = "//*[@id='Search_spanicon']")
    public static WebElement btn_Search;

    @FindBy(xpath = "//span[text()='Assign']")
    public static WebElement button_Assign;

    @FindBy(xpath = "//span[text()='Reopen']")
    public static WebElement button_Reopen;

    // Continue similarly for other button By locators...

    @FindBy(xpath = "//td[contains(@class,'CUSTOMER_NAME')]/a")
    public static WebElement Customer_Name_linktext;

    @FindBy(className = "collapsibleButtonsOuter")
    public static WebElement collapsibleButtonsOuter;

    @FindBy(name = "COMMENT")
    public static WebElement text_area_Comment;


    @FindBy(name = "COMMENT_TEXT")
    public static WebElement textarea_Comment_Text;

    @FindBy(name = "PRIORITY")
    public static WebElement dropdown_Priority;

    @FindBy(xpath = "//td[contains(@class,'ALERT_IDENTIFIER')]//a|//td[contains(@class,'SELECT_ALERT')]//a")
    public static WebElement table_cell_Alert_ID;

    public static By table_cell_Alert_ID1= By
            .xpath("//td[contains(@class,'ALERT_IDENTIFIER')]//a|//td[contains(@class,'SELECT_ALERT')]//a");

    // Continue similarly for other table cell locators...

    @FindBy(xpath = "//*[@id='dcDataCount']/*")
    public static WebElement getTotalRecordCount;

    @FindBy(xpath = "(//*[contains(text(),'Under Investigation') and contains(@class,'row')]//parent::*)[1]")
    public static WebElement grpahUnderInvesConsentCase;

    @FindBy(xpath = "//div[@id='chart2']//*[contains(text(),'Status')]//parent::p//a[text()='Reset']")
    public static WebElement resetStatusGraphConsentCase;

    @FindBy(xpath = "(//*[contains(text(),'No Queue') and contains(@class,'row')]//parent::*)[1]")
    public static WebElement graphNoQueueFMAlertDash;

    @FindBy(xpath = "(//*[contains(text(),'High Risk Instrument') and contains(@class,'row')]//parent::*)[1]")
    public static WebElement graphHighRiskInstrumentDetectionboard;

    @FindBy(xpath = "//div[@id='chart2']//*[contains(text(),'Detections')]//parent::p//a[text()='Reset']")
    public static WebElement resetDetectionGraphDetectinoDashboard;

    public static String getAlertType = "//select[@name='ALERT_TYPE']//option[contains(text(),'X') and @selected]";

    @FindBy(xpath = "//a[text()='Commentary']")
    public static WebElement imgbutton_addCommentary;

    @FindBy(xpath = "//img[@alt='Send Notification']")
    public static WebElement imageSendNotification;

    @FindBy(xpath = "//img[contains(@alt,'Create Alert on selected customer')]")
    public static WebElement createNewAlertFromCUstomer;

    @FindBy(xpath = "(//*[contains(@class,'cs-checkbox')])[2]")
    public static WebElement selectCheckBox;

    @FindBy(xpath = "//img[contains(@alt,'Create a new alert  on selected Transaction')]")
    public static WebElement createNewAlertFromTransaction;

    @FindBy(xpath = "//img[contains(@alt,'Create a new alert  on selected card')]")
    public static WebElement createNewAlertFromSelectCards;

    @FindBy(xpath = "//td[contains(@class,'IS_MAIN_CUSTOMER')]")
    public static WebElement table_cell_get_MainSub_AParty;

    @FindBy(xpath = "//a[contains(@id,'AssociatedPartiesChangeMainCust')]")
    public static WebElement makeMainAssosiatePartLink;

    @FindBy(xpath = "//*[@id='LBG_EIM_AlertCardstab' and text()='Cards']")
    public static WebElement listDropDown_Entites_Cards;

    @FindBy(xpath = "//img[@alt='Link a card to the Alert']")
    public static WebElement img_button_linkCardToAlert;

    @FindBy(name = "ISSUED_DATE_TO")
    public static WebElement input_issuedDate_Card;

    @FindBy(xpath = "//td[contains(@class,'SELECT_CARD')]/a")
    public static WebElement selectCard;

    @FindBy(xpath = "//a[@id='LBG_EIM_AlertCustomerstab']")
    public static WebElement selectCustomerTab;

    @FindBy(xpath = "//*[@id='LBG_EIM_CaseEntitiesCardstab' and text()='Cards']")
    public static WebElement case_Entites_Cards;

    @FindBy(xpath = "//img[@alt='Link a card to the case']")
    public static WebElement img_button_linkCardToCase;

    public static String actionButton = "//a/*[text()='X']";
    public static String fromToStatusAuditLog = "//td[contains(@class,'FromStatus')]/*[text()='X']//parent::td//parent::tr//td[contains(@class,'ToStatus')]/*[text()='Y']";

    @FindBy(xpath = "(//*[contains(text(),'LBG Personal To Be Investigated') and contains(@class,'row')]//parent::*)[1]")
    public static WebElement personalToBeInvestigatedgraph;

    @FindBy(xpath = "(//td[contains(@class,'AuditLog_Date')]/span)[1]")
    public static WebElement auditDate;

    @FindBy(xpath = "(//td[contains(@class,'AuditLog_Action')]/span)[1]")
    public static WebElement auditAction;

    @FindBy(xpath = "(//td[contains(@class,'AuditLog_CommentText')])[1]")
    public static WebElement auditComment;

    @FindBy(xpath = "(//td[contains(@class,'AuditLog_PerformedBy')]/span)[1]")
    public static WebElement actionPerformedBy;

    @FindBy(xpath = "(//td[contains(@class,'AuditLog_Reason')]/span)[1]")
    public static WebElement audtitReaon;

    @FindBy(xpath = "(//td[contains(@class,'AuditActionDate')]/span)[1]")
    public static WebElement alertAuditDate;

    @FindBy(xpath = "(//td[@class='cell_EIM_AuditAction']/span)[1]")
    public static WebElement alertAuditAction;

    @FindBy(xpath = "(//td[contains(@class,'AuditComment')])[1]")
    public static WebElement alertAuditComment;

    @FindBy(xpath = "(//td[contains(@class,'AuditPerformedBy')]/span)[1]")
    public static WebElement alertActionPerformedBy;

    @FindBy(xpath = "(//td[contains(@class,'AuditReason')]/span)[1]")
    public static WebElement alertAudtitReaon;

    public static String updateTextInPage = "//*[text()='X']";

    @FindBy(xpath = "(//a[contains(text(),'Customer:')])[1]")
    public static WebElement accoutnDtlsTreeView;

    @FindBy(xpath = "//img[@alt='Link selected account(s) to the current alert']")
    public static WebElement linkAccountToCrntAlert;

    @FindBy(xpath = "//a[@id='LBG_EIM_CustAccountListPersonaltab']")
    public static WebElement accountListTab;

    @FindBy(xpath = "AllAlertsPage.linkAccountToCrntAlert")
    public static WebElement linkConsentErrorMsg;

    @FindBy(xpath = "//a[@title='MainActionButton'][1]")
    public static WebElement mainActionButton;

    @FindBy(xpath = "//img[@alt='Link entity to current alert']")
    public static WebElement linktoCurrentAlert;

    @FindBy(xpath = "//img[@alt='Linked As']")
    public static WebElement linkedAsBubble;

    @FindBy(name = "LINK_CODE")
    public static WebElement linkedAsDropdown;

    @FindBy(xpath = "//*[contains(@id,'ChangeAPAssociationTypeLBG')]//span[text()='Save']")
    public static WebElement saveLinkedAsType;

    @FindBy(xpath = "//td[@class=' LINK_CODE']")
    public static WebElement getLinkedAsText;

    @FindBy(xpath = "//td[contains(@class,'LBG_EIM_CaseCounterparty_LinkedAs')]/span")
    public static WebElement getLinkTextCP;

    @FindBy(xpath = "//*[contains(@id,'ChangeCustomerAssociationTypeLBG')]//span[text()='Save']")
    public static WebElement saveCustomerLinkedType;

    @FindBy(xpath = "//*[contains(@id,'ChangeCounterpartyAssociationTypeLBG')]//span[text()='Save']")
    public static WebElement saveCPLinkedType;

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


    @FindBy(id = "LBG_EIM_AlertsSearchResults_interactiveListTable_LBG_EIM_AlertShortDescription_filterCell_0")
    public static WebElement tableFilterDescription;

    @FindBy(xpath = "//div[contains(@class,'success')]")
    public static WebElement labelNotificationSuccessMessage;

    @FindBy(xpath = "//td[contains(@class,'ALERT_IDENTIFIER')]/a")
    public  static WebElement alertResults;

    @FindBy(xpath = "(//td[contains(@class,'ALERT_IDENTIFIER')])[1]/a")
    public static WebElement selectAlertID;

    @FindBy(xpath = "(//td[contains(@class,'AuditToStatus')]//*)[1]")
    public static WebElement auditToStatus;

    @FindBy(xpath = "//*[contains(text(),'Total Alerts')]//*")
    public static WebElement getTotalAlertsFromDashboard;

    @FindBy(xpath = "//*[contains(@id,'DataTable')]//tr[@class='header']//th//div")
    public static WebElement getColumns;

    public static By getColumns1 = By.xpath(".//td[contains(@class,'CASE_IDENTIFIER')]/a");

    @FindBy(xpath = "//tr[contains(@class,'dc-table-row')]//td[3]/a")
    public static WebElement alertIDfromTableFromDashboard;

    @FindBy(xpath = "//div[contains(@class,'heading-navigation')]//h1")
    public static WebElement alertDetailsHeader;

    @FindBy(xpath = "//*[text()='no rows found']")
    public static WebElement noRowsFound;

        @FindBy(xpath = "//img[@alt='Link Employee']")
        public static WebElement imgbutton_Link_Employees_To_Alert;

        @FindBy(xpath = "//td[contains(@class,'UNLINK_IMG_SRC')]/a")
        public static WebElement imgbutton_UnLink;

        @FindBy(xpath = "//span[contains(@id,'LinkedAs') and text()='Save']")
        public static WebElement btn_LinkedAs_Save_button;

        @FindBy(xpath = "//span[text()='Assign']")
        public static WebElement btn_Assign;

        @FindBy(xpath = "//span[contains(@id,'ToBeInvestigated')]")
        public static WebElement btn_To_Be_Investigated;


        @FindBy(xpath = "//img[@alt='Link Customer']")
        public static WebElement btn_LinkCustomers;

        @FindBy(xpath = "//*[contains(@id,'GROUP_ID')]")
        public static WebElement dropdown_InGroup;

        @FindBy(name = "LINK_CODE")
        public static WebElement dropdown_Linked_As;

        @FindBy(name = "DOMAIN_ID")
        public static WebElement dropdown_TypeORSubType;

        @FindBy(name = "ALERT_TYPE")
        public static WebElement dropdown_Alert_Type;

        @FindBy(name = "USER_NAME")
        public static WebElement input_UserName;


        @FindBy(name = "CUSTOMER_NAME")
        public static WebElement input_Main_Customer_Name;

        // ...

        @FindBy(xpath = "//td[contains(@class,'EMPLOYEE_ID')]")
        public static WebElement tabel_cell_employee_ID;

        @FindBy(xpath = "//a//span[text()='Employees']")
        public static WebElement listdropdown_Empoyees;

        @FindBy(xpath = "//img[@alt='Link an account to the Alert']")
        public static WebElement imgbutton_Link_AccountToAlert;

        @FindBy(xpath = "//a[span='Accounts']/span")
        public static WebElement listdropdown_Accounts;


        @FindBy(xpath = "//*[@id='LBG_EIM_EntityAlertTransactionstab' and text()='Transactions']")
        public static WebElement listdropdown_Transactions;

        @FindBy(xpath = "//img[@alt='Link another transaction to the Alert']")
        public static WebElement imgbutton_Link_TransactionToAlert;

        @FindBy(xpath = "//input[contains(@id,'TransactionSourceId')]")
        public static WebElement input_Transaction_filterBox;

        @FindBy(xpath = "//*[@id='LBG_EIM_AlertEntitiesAccounttab' and text()='Accounts']")
        public static WebElement listdropdown_Accounts1;
        // ...

        @FindBy(xpath = "//img[@alt='Link another Associated Party']")
        public static WebElement imgbutton_Link_AssociatedParty_To_Alert;

        @FindBy(xpath = "//a[contains(@class,'disabled')]//img[contains(@src,'Link.png')]")
        public static WebElement imgbutton_Link_Disbled;

        @FindBy(xpath = "//*[@id='LBG_EIM_AlertSubjects_AssociatedPartiestab']")
        public static WebElement listdropdown_OtherAssociatedParties;

        @FindBy(xpath = "//img[@alt='Link Associated Party']")
        public static WebElement imgbutton_Link_AssociatedParty_Treeview;

        @FindBy(xpath = "//input[contains(@id,'AssociatedPartiesName')]")
        public static WebElement input_AssociatedPartyName_filterBox;

        @FindBy(xpath = "//span[text()='Close']")
        public static WebElement button_Close;

        @FindBy(name = "REASON_CODE")
        public static WebElement dropdown_Reason;

        @FindBy(xpath = "//a[contains(@title,'Go back to Alert')]/span")
        public static WebElement link_toolbar_AlertID;

        @FindBy(xpath = "//span[contains(@id,'Reopen')]")
        public static WebElement button_ReOpen;

        @FindBy(xpath = "//span[contains(@id,'ToBeInvestigated')]")
        public static WebElement button_To_Be_Investigated;


    @FindBy(xpath = "//span[contains(@id,'AlertUpdate') and text()='Save']")
    public static WebElement button_Save_Alert_Details;


    @FindBy(xpath = "//span[contains(@class,'minMaxButton')]")
    public static WebElement minMaxButton_Search_MyAlerts1;

    @FindBy(xpath = "//img[contains(@alt,'Send') and( contains(@alt,'Notification') or contains(@alt,'notification'))]")
    public static WebElement imgbutton_Send_Notifications;

    @FindBy(xpath = "//td[contains(@class,'UserName') or contains(@class,'userName') ]/a")
    public static WebElement link_UserName_SearchResult;

    @FindBy(xpath = "//td[contains(@class,'LINK_TYPE')]/a")
    public static WebElement table_cell_LinkedAs_bubble;

    @FindBy(xpath = "//td[contains(@class,'LINK_TYPE')]")
    public static WebElement table_cell_LinkedAs;

    @FindBy(xpath = "//span[text()='Content']//img")
    public static WebElement imgbutton_Content_Dropdown;

    @FindBy(xpath = "//*[@id='LBG_EIM_View_AlertContentNotestab']")
    public static WebElement listdropdown_Notes;

    @FindBy(xpath = "//img[@alt='Add a note to Alert']")
    public static WebElement imgbutton_addNote;

    @FindBy(xpath = "//span[contains(@id,'AddNote') and text()='Save']")
    public static WebElement btn_addNote_Save_button;

    @FindBy(xpath = "//td[contains(@class,'cell_LBG_EIM_AlertNote')]")
    public static WebElement table_cell_Note;

    @FindBy(xpath = "//a[text()='Attached Files']")
    public static WebElement link_Attached_Files;

    @FindBy(xpath = "//a[span='Attached Files']/span")
    public static WebElement listdropdown_Attached_Files;


    @FindBy(xpath = "//img[@alt='Alert Tasks']")
    public static WebElement imgbutton_Tasks;

    @FindBy(xpath = "//td[contains(@class,'ASSIGNED_TO')]/a")
    public static WebElement table_cell_AssinedTo_Link;

    @FindBy(xpath = "//td[contains(@class,'SELECT_ALERT')]/a|//a[contains(@title,'Alert Identifier')]")
    public static WebElement table_cell__Select_Alert;

    @FindBy(xpath = "//td[contains(@class,'CUSTOMER_SOURCE_REF_ID')]")
    public static WebElement tabel_cell_customer_ID;

    @FindBy(xpath = "//td[contains(@class,'ACCOUNT_SOURCE_REF_ID')]/a")
    public static WebElement table_cell_Account_Id;

    @FindBy(xpath = "//td[contains(@class,'SOURCE_TXN_NUM')]/a")
    public static WebElement table_cell_Transaction_ID;

    @FindBy(xpath = "//span[text()='QA Review']")
    public static WebElement button_QAReview;

    @FindBy(xpath = "//*[@id='ui-datepicker-div']/div[contains(@class,'buttonpane')]/button[text()='Today']")
    public static WebElement btn_Calendar_Today;

    @FindBy(id = "LBG_EIM_AlertsSearchResults_interactiveListTable_LBG_EIM_AlertShortDescription_filterCell_0")
    public static WebElement table_filter_description;

    @FindBy(xpath = "//td[contains(@class,'DESCRIPTION')]")
    public static WebElement table_cell_Alert_Desc;

    @FindBy(xpath = "//label[text()='Stay on this alert']")
    public static WebElement radio_btn_Stay_On_This_Alert;

    @FindBy(xpath = "//span[text()='Close as Non Suspicious']|//span[text()='Close Non-Suspicious']")
    public static WebElement btn_CloseAs_Non_Suspicious;

    @FindBy(xpath = "//div[contains(@class,'success')]")
    public static WebElement label_Notification_Success_Message;

    @FindBy(xpath = "//*[text()='Update Consent']")
    public static WebElement Button_UpdateConsent;

    @FindBy(xpath = "//div[normalize-space()='Alert Identifier']")
    public static WebElement table_cell_consent_AlertID;

    public static By table_cell_consent_AlertID1 = By.xpath("//div[normalize-space()='Alert Identifier']");

    @FindBy(xpath = "//a[text()='Open AML Alerts']")
    public static WebElement imgbutton_OpenAMLAlerts;

    @FindBy(xpath = "//img[contains(@alt,'Go back to Alert')]")
    public static WebElement img_AlertDetails;

    @FindBy(xpath = "//img[@alt='Print Summary']")
    public static WebElement img_Print;

    @FindBy(xpath = "//img[@alt='My Alerts']")
    public static WebElement img_MyAlert;

    @FindBy(xpath = "//a[text()='Trade Summary']")
    public static WebElement Tab_TradeSummary;

    @FindBy(xpath = "//*[text()='Assign to me']")
    public static WebElement Link_AssignToMe;

    @FindBy(xpath = "//span[contains(@class,'pairRight fieldspan_LBG_AML__Consent_Static')]")
    public static WebElement text_verify_consent;

    @FindBy(xpath = "//*[text()='People And Dates']/..//a[@title='Expand']")
    public static WebElement PlusButton_PeopleAndDates;

    @FindBy(xpath = "//span[@class='pairRight fieldspan_LBG_AML__AssignedTo_RO_v32 ']//span")
    public static WebElement text_AssignedTo;

    @FindBy(xpath = "//*[text()='Create Case - Manage Customer']")
    public static WebElement Button_CreateCase_ManageCustomer;

    @FindBy(xpath = "//*[text()='Search for Alerts by Account/Scenario']")
    public static WebElement Button_SearchForAlertsByAccountOrScenario;

    @FindBy(xpath = "//input[@name='REASON_NAME']")
    public static WebElement Input_Scenario;


        @FindBy(xpath = "//*[text()='Reporting Sort Code']")
        public static WebElement Field_ReportingSortCode;

        @FindBy(xpath = "//a[@title='Select to change a view or reset view to default']")
        public static WebElement Button_ResetViewToDefault;

        @FindBy(xpath = "//*[contains(@title,'Status')]")
        public static WebElement input_Alert_status_dropdown;

        @FindBy(xpath = "//*[text()='Alert Status']")
        public static WebElement Field_AlertStatus;

        @FindBy(xpath = "//a[@title='Select to clear or hide/show filters']")
        public static WebElement Button_SelectToClearorHideShowFilters;

        @FindBy(xpath = "//*[text()='Created On']")
        public static WebElement label_Created_On;

        @FindBy(xpath = "//*[text()='Alert Management']")
        public static WebElement Tab_AlertManagement;

        @FindBy(xpath = "//*[contains(@class,'ab-icon-arrow-left')]")
        public static WebElement BTN_BackLink;

        @FindBy(xpath = "//span[@class='pairRight fieldspan_LBG_AMLCB__Consent_Static ']")
        public static WebElement Text_NilConsent;

        @FindBy(xpath = "//*[text()='Update Consent']")
        public static WebElement BTN_UpdateConsent;

        @FindBy(name = "REASON_CODE")
        public static WebElement DropDown_ConsentReason;

        @FindBy(id = "LBG_EIM_ReasonAndCommentEdit__LBG_EIM_Comment_1")
        public static WebElement TextBox_ConsentDescription;

        @FindBy(id = "Save")
        public static WebElement BTN_SaveConsent;

        @FindBy(xpath = "//td[contains(@class,'STATUS_RESOURCE')]")
        public static WebElement getAlertStatus;

        @FindBy(xpath = "//*[contains(text(),'Total Alerts')]//*")
        public static WebElement getTotalAlertsFromDasboard;

        @FindBy(xpath = "//*[contains(text(),'LBG Consent To be Investigated') and contains(@class,'row')]//parent::*")
        public static WebElement graphSecPersonalyCustomerType;

        @FindBy(xpath = "//*[contains(text(),'Queue Name')]//parent::p//*[text()='Reset']")
        public static WebElement resetCustomerTyperChart;

        @FindBy(xpath = "//a[contains(@id,'AssociatedPartiesChangeMainCust')]")
        public static WebElement makeMainCP;

        @FindBy(xpath = "//td[contains(@class,'IS_MAIN_CUSTOMER')]")
        public static WebElement table_IsMainCp;


        public static String Link_ConsentAlertID = "//span[contains(@class,'pairRight fieldspan_AML__Consent_Static')]//*[text()='X']";

        @FindBy(id = "back")
        public static WebElement backToconsentAlert;
    public static By table_cell_Transaction_ID1 = By.xpath("//td[contains(@class,'SOURCE_TXN_NUM')]/a");

        public static By tabel_cell_customer_ID1 = By.xpath("//td[contains(@class,'CUSTOMER_SOURCE_REF_ID')]");

        public static String AlertDetails_AlertID="//*[contains(@class,'navigation')]//*[contains(text(),'X')]";

    public static By table_cell_Alert_Desc1 = By.xpath("//td[contains(@class,'DESCRIPTION')]"); // new xpath added by BAE

    public static By table_cell_Account_Id1 = By.xpath("//td[contains(@class,'ACCOUNT_SOURCE_REF_ID')]/a");

        @FindBy(xpath = "//*[text()='Subjects']//img")
        public static WebElement imgButtno_Subjects;


        @FindBy(xpath = "//a[@id='LBG_EIM_AirwayBillCounterpartyContenttab']")
        public static WebElement counterPartyTab;


        @FindBy(xpath = "//*[text()='Reset to Default View']")
        public static WebElement Button_ResetToDefaultView;

        @FindBy(xpath = "//*[text()='Clear Filters']")
        public static WebElement Button_ClearFilters;

        @FindBy(xpath = "//span[contains(@class,'AssignedTo')]//span")
        public static WebElement label_Assigned_To;

        @FindBy(xpath = "//*[@id='ab-notification-description' and contains(text(),'has been locked by user')]")
        public static WebElement Link_UserLocked;

        @FindBy(xpath = "(//*[contains(@class,'REASON_RAISED_ON_NAME')])[3]")
        public static WebElement Text_CounterParty;




    }
