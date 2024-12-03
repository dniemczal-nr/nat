package com.netreveal.pages.projectSpecific.lbgProject;

import org.openqa.selenium.By;

//import cucumber.api.java.en.Then;
import io.cucumber.java.en.When;

public class AllAlertsPage {

	/* Input field objects */
	public static By input_Alert_ID             = By.xpath("//input[@name='ALERT_IDENTIFIER' and @type='text']");
	public static By input_Customer_Name        = By.name("CUSTOMER_NAME");
	public static By input_Case_ID              = By.name("CASE_IDENTIFIER");
	public static By input_customer_ID          = By.name("CUSTOMER_SOURCE_REF_ID");
	public static By input_Created_Between_From = By.name("CREATION_TIMESTAMP_FROM");
	public static By input_Created_Between_To   = By.xpath("//input[contains(@id,'_TO')]|//input[contains(@name,'CREATION_TIMESTAMP_TO')]");
	public static By input_Last_Updated_Between_From = By.name("LATEST_ACTION_TIMESTAMP_FROM");
	public static By input_Last_Updated_Between_To = By.xpath("//input[@name='ACTION_DATE_TO']|//input[@name='LATEST_ACTION_TIMESTAMP_TO']");
	public static By input_Closed_Between_From  = By.name("CLOSED_ON_TIMESTAMP_FROM");
	public static By input_Closed_Between_To    = By.name("CLOSED_ON_TIMESTAMP_TO");
	public static By input_Case_Name            = By.name("CASE_NAME");
	public static By input_Alternate_ID         = By.name("ALTERNATE_CASE_ID");
	public static By input_Assigned_To          = By.name("allAlerts.ASSIGNED_TO");
	public static By input_Assigned_By          = By.name("allAlerts.ASSIGNED_BY");
	public static By input_Main_Employee_Name   = By.name("EMPLOYEE_NAME");
	public static By input_Main_Employee_Id     = By.name("EMPLOYEE_ID");
	public static By input_Alert_Score_From     = By.name("ALERT_SCORE_FROM");
	public static By input_Alert_Score_To       = By.name("ALERT_SCORE_TO");
	public static By input_Due_Date             = By.name("DUE_DATE");
	public static By input_AlertID_filterBox    = By.xpath(".//input[contains(@id,'AlertId')]| //input[@title='Alert Identifier']");// My alerts page
	public static By input_CustomerID_filterBox = By.xpath("//input[contains(@id,'CustomerSourceRefId')]");
	public static By input_EmplopyeeID_filterBox= By.xpath("//input[contains(@id,'EmpEmployeeId')]");
	public static By input_Account_filterBox    = By.xpath("//input[contains(@id,'AccountsrcID')]");
	public static By input_Transaction_filterBox= By.xpath("//input[contains(@id,'TransactionSourceId')]");
	public static By input_AssociatedPartyName_filterBox = By.xpath("//input[contains(@id,'AssociatedPartiesName')]");
	public static By input_UserName              = By.name("USER_NAME");
	public static By input_Filter_Description    = By.xpath("//input[contains(@id,'AlertShortDescription')]");

	/* Button Objects */
	public static By btn_LinkAlertToNewCase      = By.id("LBG_AML__uLinkAlertToNewCaseToBeInvestigatedStatus_spanicon");
	public static By btn_Clear                   = By.id("clear");
	public static By btn_Search                  = By.xpath("//*[@id='Search_spanicon']");
	public static By button_Assign               = By.xpath("//span[text()='Assign']");
	public static By button_Reopen               = By.xpath("//span[text()='Reopen']");
	public static By Button_CreateCase_ManageCustomer = By.xpath("//*[text()='Create Case - Manage Customer']");
	public static By btn_Link_To_New_Case        = By.xpath("//span[text()='Link to New Case']");
	public static By btn_Link_To_New_Case_Mass   = By.xpath("//span/img[@alt='Link alert(s) to a new case']");
	public static By btn_Link_To_Existing_Case   = By.xpath("//span[text()='Link to Existing Case']");
	public static By btn_Link_To_Existing_Case_Mass = By.xpath("//img[@alt='Link alert(s) to an existing case']");
	public static By btn_Link_To_Current_Case    = By.xpath("//span[text()='Link to Current Case']");
	public static By btn_Link_To_Current_Case_Mass= By.xpath("//img[@alt='Link selected alert(s) to the current case']");
	public static By btn_CloseAs_Non_Suspicious   = By.xpath("//span[text()='Close as Non Suspicious']|//span[text()='Close Non-Suspicious']");
	public static By button_Request_Close         = By.xpath("//span[text()='Request Close']");
	public static By button_QAReview              = By.xpath("//span[text()='QA Review']");
	public static By btn_QACompleted              = By.xpath("//span[text()='QA Completed']");
	public static By btn_Save                     = By.id("Save_spanicon");
	public static By button_Save_Alert_Details    = By.xpath("//span[contains(@id,'AlertUpdate') and text()='Save']");
	public static By btn_LinkedAs_Save_button     = By.xpath("//span[contains(@id,'LinkedAs') and text()='Save']");
	public static By btn_addNote_Save_button      = By.xpath("//span[contains(@id,'AddNote') and text()='Save']");
	public static By btn_Send_For_Approval        = By.xpath("//a[span='Send for Approval']");
	public static By btn_Alert_status_dropdown    = By.xpath("//*[@id='LBG_EIM_AlertEntitiesRelatedAlerts_1_interactiveListTable_EIM_AlertStatusResourceKey_filterCell']/span/button");
	public static By input_Alert_status_dropdown  = By.xpath("//*[contains(@title,'Status')]");
	public static By clickingonscreen             = By.xpath("//*[@id='LBG_EIM_AlertEntitiesRelatedAlerts_1_interactiveListTable_ilToolbar_']/span");

	public static By btn_Calendar_Today   = By.xpath("//*[@id='ui-datepicker-div']/div[contains(@class,'buttonpane')]/button[text()='Today']"); // new xpath added by BAE
	public static By btn_Unlink           = By.xpath("//span[contains(@id,'UnlinkAlert')]");
	public static By button_ReOpen        = By.xpath("//span[contains(@id,'Reopen')]");
	public static By button_Close         = By.xpath("//span[text()='Close']");
	public static By button_Back          = By.xpath("//*[contains(@src,'back.png')]");
	public static By button_Back1         = By.xpath("//*[@id='back']");

	public static By btn_NextPage         = By.id("LBG_EIM_ListAssociatedPartiesMatching_interactiveListTable_next"); // new xpath added by BAE
	public static By button_To_Be_Investigated = By.xpath("//span[contains(@id,'ToBeInvestigated')]");
	public static By plus_button_People_And_Date = By.xpath("//a[contains(@id,'PeopleAndDates')]");
	public static By plus_button_Manual_SAR_Details = By.xpath("//a[contains(@id,'ManualSARDetails')]");
	public static By imgbutton_Tasks      = By.xpath("//img[@alt='Alert Tasks']");
	public static By imgbutton_New_Task   = By.xpath("//img[@alt='Create new task']");
	public static By imgbutton_Subjects_Dropdown = By.xpath(
			"//*[@id='LBG_EIM_AssembleViewAlertInformationEIM_AlertDetailsAssembleViewCaseInformation_Subjects20_spanicon']");
	// public static By imgbutton_Entities_Dropdown
	// =By.xpath("//*[@id='LBG_EIM_AssembleViewAlertInformationEIM_AlertDetailsAssembleViewCaseInformation_Entities30_spanicon']");
	// public static By imgbutton_Entities_Dropdown1
	// =By.xpath("//*[@id='LBG_EIM_ViewAssembleCaseInformationCaseDetailsEIM_btnEntities3_spanicon']");
	public static By imgbutton_Entities_Dropdown = By.xpath(
			"//span[text()='Entities']/img"); // xpath
																																						// modified
	public static By imgbutton_Entities_Dropdown1 = By.xpath(
			"//*[@id='LBG_EIM_ViewAssembleCaseInformationCaseDetailsEIM_btnEntities3_spanicon' and text()='Entities']"); // xpath
	
	public static By imgButtno_Subjects=By.xpath("//*[text()='Subjects']//img");
																															// modified
																															// by
																															// BAE

	public static By imgbutton_Content_Dropdown = By.xpath(
			"//span[text()='Content']//img");
	public static By imgbutton_Link_Customer = By.xpath("//img[@alt='Link Customer']");
	public static By imgbutton_UnLink = By.xpath("//td[contains(@class,'UNLINK_IMG_SRC')]/a");
	public static By imgbutton_addNote = By.xpath("//img[@alt='Add a note to Alert']");
	public static By imgbutton_Link_AccountToAlert = By.xpath("//img[@alt='Link an account to the Alert']");
	public static By imgbutton_Link_TransactionToAlert = By
			.xpath("//img[@alt='Link another transaction to the Alert']");
	public static By imgbutton_Link_Customer_To_Alert = By.xpath("//img[@alt='Link Customer To Alert']");
	public static By imgbutton_Link_Employees_To_Alert = By.xpath("//img[@alt='Link Employee']");
	public static By imgbutton_Link_AssociatedParty_To_Alert = By.xpath("//img[@alt='Link another Associated Party']");
	public static By imgbutton_Link_AssociatedParty_Treeview = By.xpath("//img[@alt='Link Associated Party']");
	public static By imgbutton_LinkCustomer_Treeview = By.xpath("//img[@alt='Link Customer']");
	public static By imgbutton_LinkCustomer_Treeview_disabled = By
			.xpath("//a[contains(@class,'disabled')]//img[@alt='Link Customer']");
	public static By imgbutton_Link_Employees_To_Alert_disabled = By
			.xpath("//td[contains(@class,'UNLINK_IMG_SRC')]/span[contains(@class,'disabled')]");
	public static By imgbutton_UnLink_disabled = By.xpath(
			"//td[contains(@class,'UNLINK_IMG_SRC')]/span[contains(@class,'disabled')]|//a[@class='disabledButton iconbutton right']");
	// public static By
	// imgbutton_Link_Disbled=By.xpath("//a[contains(@class,'disabled')]//img[contains(@src,'imgs/Link.png')]");
	public static By imgbutton_Link_Disbled = By
			.xpath("//a[contains(@class,'disabled')]//img[contains(@src,'Link.png')]"); // xpath modified by BAE

	public static By imgbutton_Send_Notifications = By
			.xpath("//img[contains(@alt,'Send') and( contains(@alt,'Notification') or contains(@alt,'notification'))]");
	public static By imgbutton_OpenAMLAlerts = By.xpath("//a[text()='Open AML Alerts']");
	public static By imgbutton_CurrentAlerts = By.xpath("//a[text()='Current Alerts']");
	public static By img_AlertDetails = By.xpath("//img[contains(@alt,'Go back to Alert')]");
	public static By img_Print = By.xpath("//img[@alt='Print Summary']");

	public static By Customer_Name_linktext = By.xpath("//td[contains(@class,'CUSTOMER_NAME')]/a");

	public static By collapsibleButtonsOuter = By.className("collapsibleButtonsOuter");

	public static By text_area_Comment = By.name("COMMENT");
	public static By textarea_Comment_Text = By.name("COMMENT_TEXT");
	public static By radio_btn_Stay_On_This_Alert = By.xpath("//label[text()='Stay on this alert']");
	public static By radio_btn_Go_to_case_details = By.xpath("//input[@value='C']");

	// Create Disclosure

	// NCA Disclosure

	public static By minMaxButton_Reporting_Source = By
			.xpath("//div[@id='outerSectionDISC_ReportingSource']//a[@class='minMaxButton']");
	public static By minMaxButton_Search_MyAlerts = By.xpath("//*[@class='minMaxButton']");
	public static By minMaxButton_Search_MyAlerts1 = By.xpath("//span[contains(@class,'minMaxButton')]");
	public static By img_MyAlert = By.xpath("//img[@alt='My Alerts']");
	public static By link_Reporting_Source = By.linkText("Reporting Source");
	public static By select_disc_Reason = By.name("DISC_REASON");
	public static By field_Sort_Code = By.xpath("//a[span='Select an Option']");
	public static By select_sort_code = By.xpath("//li[@class='active-result' and text()='223046']");

	public static By minMaxButton_Subjects = By
			.xpath("//div[@id='outerSectionLBG_DISC_RepSubjects']//a[@class='minMaxButton']");
	public static By minMaxButton_AccountandTrans = By
			.xpath("//div[@id='outerSectionDISC_AccTrans']//a[@class='minMaxButton']");

	public static By minMaxButton_RepDetailAndReason = By
			.xpath("//div[@id='outerSectionDISC_RepDetailsAndReason']//a[@class='minMaxButton']");
	public static By link_Report_Details = By.linkText("Report Details");
	public static By radio_btn_Terrorism_Act = By.xpath("//input[@value='Terrorism Act 2000']");
	public static By link_Reasons = By.linkText("Reasons");
	public static By select_GlossaryOfTerms = By.name("GLOSSARY_OF_TERMS");
	public static By plus_btn_LinkedTo = By.xpath("//*[@id='LBG_EIM_SearchAllAlerts_LinkedTo']");
	public static By plus_btn_Supplementary_Attributes = By.xpath(
			"//a[@id='LBG_EIM_SearchAllAlerts_SupplementaryAttributes' and contains(@class,'collapse collapsed')]");
	public static By minus_btn_LinkedTo = By.xpath("//a[contains(@id,'LinkedTo')]/img[contains(@src,'minus.gif')]");
	// Table cell

	public static By lockSymbol = By.xpath("//*[@class=' ROW_LOCK']//img");

	// public static By lockSymbol =By.xpath("//*[@alt='Row locked']");

	public static By table_header_Alert_ID = By.xpath("//th[contains(@class,'ALERT_IDENTIFIER')]");
	public static By table_header_Status = By.xpath("//th[div='Status']");
	public static By table_cell_consent_AlertID = By.xpath("//div[normalize-space()='Alert Identifier']");
	public static By table_cell_UserName = By.xpath("//td[contains(@class,'AlertUserNameResults')]/a");
	public static By table_cell_Note = By.xpath("//td[contains(@class,'cell_LBG_EIM_AlertNote')]");
	public static By table_All_Alert_Search = By.xpath("//table[contains(@id,'AlertsSearchResults')]");
	public static By table_cell_Alert_ID = By
			.xpath("//td[contains(@class,'ALERT_IDENTIFIER')]//a|//td[contains(@class,'SELECT_ALERT')]//a");
	public static By table_rows_Alert_Table = By
			.xpath("//table[@id='EIM_AlertsSearchResults_interactiveListTable']//tbody//tr");
	public static By table_filter_description = By
			.id("LBG_EIM_AlertsSearchResults_interactiveListTable_LBG_EIM_AlertShortDescription_filterCell_0"); // new
	public static By table_cell_checkBox = By.xpath("//td[contains(@class,'check')]//label");
	public static By table_cell_Unlock_Alert_ID = By.xpath("//*[@role='row'][" + "a" + "]//a[1]");
	public static By table_cell_Related_Alerts_Alert_ID = By.xpath("//td[contains(@class,'ALERT_IDENTIFIER')]");
	public static By table_cell_Alert_Desc = By.xpath("//td[contains(@class,'DESCRIPTION')]"); // new xpath added by BAE
	public static By table_cell_Case_ID = By.xpath(".//td[contains(@class,'CASE_IDENTIFIER')]/a");
	public static By table_cell_Customer_Name = By.xpath("//td[contains(@class,'CUSTOMER_NAME')]/a");
	public static By table_cell_AssinedTo = By.xpath("//td[contains(@class,'ASSIGNED_TO')]");
	public static By table_cell_Created_On = By.xpath("//td[contains(@class,'CREATION_TIMESTAMP')]");
	public static By table_cell_Main_Employee_Name = By.xpath("//td[contains(@class,'EMPLOYEE_NAME')]/a");
	public static By table_cell_Org_Unit = By.xpath("//td[contains(@class,'ORGUNIT')]");
	public static By table_cell_Type_Or_SubTpe = By.xpath("//td[contains(@class,'DOMAIN_CODE')]");
	public static By table_cell_Priority = By.xpath("//td[contains(@class,'PRIORITY')]/span");
	public static By table_cell_Score = By.xpath("//td[contains(@class,'ALERT_SCORE')]");
	public static By table_cell_Status = By.xpath("//td[contains(@class,'STATUS_RESOURCE_KEY')]");
	public static By table_cell_AssinedTo_Link = By.xpath("//td[contains(@class,'ASSIGNED_TO')]/a");
	public static By table_cell__Select_Alert = By
			.xpath("//td[contains(@class,'SELECT_ALERT')]/a|//a[contains(@title,'Alert Identifier')]");
	public static By table_cell_Consent_Status = By.xpath("//td[contains(@class,'CONSENT')]");
	// public static By table_cell_Consent_Status
	// =By.xpath("//td[contains(@class,'CONSENT sorting_1')]");

	// linked customer table
	public static By table_rows_Customers = By.xpath("//table[contains(@id,'AlertCustomers')]/tbody/tr");
	public static By tabel_cell_customer_ID = By.xpath("//td[contains(@class,'CUSTOMER_SOURCE_REF_ID')]");
	public static By table_row_Record_NotFound = By.xpath("//td[text()='No records found']");
	public static By table_cell_LinkedAs_bubble = By.xpath("//td[contains(@class,'LINK_TYPE')]/a");
	public static By table_cell_Trade_id = By.xpath("//td[@class=' DATASOURCE_RECORD_REF_ID']//a");
	public static By table_cell_LinkedAs = By.xpath("//td[contains(@class,'LINK_TYPE')]");
	public static By table_cell_Make_Main_Customer = By
			.xpath("//td[contains(@class,'CHANGE_MAIN_CUSTOMER')]/a|//a[text()='Make Main']");
	public static By table_cell_MainCustomer_Flag = By.xpath("//td[contains(@class,'IS_MAIN_CUSTOMER')]");
	public static By table_cell_Make_Main_Employee = By.xpath("//td[contains(@class,'CHANGE_MAIN_EMPLOYEE')]/a");
	public static By table_cell_MainEmployee_Flag = By.xpath("//td[contains(@class,' IS_MAIN_EMPLOYEE')]");
	// employee table
	public static By tabel_cell_employee_ID = By.xpath("//td[contains(@class,'EMPLOYEE_ID')]");
	// Associated Party table
	public static By tabel_cell_AssociatedParty_Name = By.xpath("//td[contains(@class,'ASSOCIATED_PARTY_NAME')]/a");
	// linked accounts
	public static By table_rows_Accounts = By.xpath("//table[contains(@id,'AlertEntitiesAccount')]/tbody/tr");
	public static By table_cell_Account_Id = By.xpath("//td[contains(@class,'ACCOUNT_SOURCE_REF_ID')]/a");
	// transactions table
	public static By table_rows_Transaction = By.xpath("//table[contains(@id,'Transactions')]/tbody/tr");
	public static By table_cell_Transaction_ID = By.xpath("//td[contains(@class,'SOURCE_TXN_NUM')]/a");
	// Link
	public static By hyperlink_ActionComment = By.xpath("//a[contains (@id,'ReasonAndComment')] ");
	public static By link_Attached_Files = By.xpath("//a[text()='Attached Files']");
	public static By link_Customer_ID = By
			.xpath("//span[contains(@class,'pairRight fieldspan_AML__CustomerSourceRefID_RO_v32')]//b");
	public static By link_Alert_Management = By.xpath("//a[text()='Alert Management']");
	public static By link_Case_Name = By.xpath("//span[contains(@class,'pairRight fieldspan_AML__CaseName_RO_v32')]/a");
	public static By link_toolbar_CaseID = By.xpath("//a[contains(@title,'Go back to Case:')]/span");
	public static By link_toolbar_AlertID = By.xpath("//a[contains(@title,'Go back to Alert')]/span");
	public static By link_UserName_SearchResult = By
			.xpath("//td[contains(@class,'UserName') or contains(@class,'userName') ]/a");
	public static By label_header = By.id("main-content");
	// public static By
	// label_Success_Message=By.xpath("//div[contains(@class,'success')]");
	public static By label_Customer_Name = By
			.xpath("//span[contains(@class,'pairRight fieldspan_AML__CustomerName_RO_v32')]");
	// public static By
	// label_Customer_ID=By.xpath("//span[contains(@class,'CustRefId') and
	// contains(@class,'Right')]");
	// xpath modified by BAE
	public static By label_Customer_ID = By.xpath("//span[contains(@class,'LBG_EIM_CorpSummary_CustRefID ')]");
	public static By label_Last_Updated_On = By
			.xpath("//span[contains(@class,'LastUpdatedOn') and contains(@class,'Right')]");
	public static By label_Closed_On = By
			.xpath("//span[contains(@class,'AlertClosedOn') and contains(@class,'Right')]");
	public static By label_Assigned_By = By.xpath("//span[contains(@class,'AssignedBy') and contains(@class,'Right')]");
	public static By label_Employee_ID = By.xpath("//span[contains(@class,'EmployeeId') and contains(@class,'Right')]");
	public static By link_Assemble_and_Alert_Info = By
			.xpath("//a[contains(@id,'AlertInformation') and contains(@id,'tab')]");
	public static By label_Type_Sub_Type = By
			.xpath("//span[contains(@class,'TypeSub') and contains (@class, 'Right')]");
	public static By label_Alert_Reason = By
			.xpath("//span[contains(@class,'AlertReason') and contains(@class,'pairRight')]");
	public static By label_Notification_Success_Message = By.xpath("//div[contains(@class,'success')]"); // new xpath
	public static By label_Success_Message = By.xpath("//div[@class='ab-notification success']"); // xpath modified by
	public static By label_Assigned_To = By.xpath(
			"//span[contains(@class,'AssignedTo')]//span");
	public static By label_Created_On = By.xpath("//*[text()='Created On']");
	// BAE
	// Alert table Rows
	// xpath
	// added
	// by
	// BAE
	// button

	// dropdown values
	public static By status_dropdown_Value_Closed = By.xpath(
			"//table[@id='EIM_AlertsSearchResults_interactiveListTable']//thead/tr[1]/td[@id='EIM_AlertsSearchResults_interactiveListTable_EIM_AlertStatusResourceKey_filterCell']//ul//li[@class='ui-menu-item' and a='Closed']/a");
	public static By dropdown_Linked_As = By.name("LINK_CODE");
	public static By dropdown_Org_unit = By.name("ORGUNIT_ID");
	public static By dropdown_Type_Or_Sub_Type = By.name("DOMAIN_ID");
	public static By dropdown_Priority = By.name("PRIORITY");
	public static By dropdown_Active_Status = By.xpath("//select[@name='ACTIVE_FLAG']");
	public static By btn_dropdown_Status = By.xpath("//*[@id='LBG_EIM_MyAlertsSearchResults_interactiveListTable_LBG_EIM_AlertStatusResourceKey_1_filterCell']/span/button");
	public static By ddn_Alert_Status = By.xpath("(//button[@class='ui-button ui-widget ui-button-icon-only ui-corner-right ui-button-icon ui-combobox-button'])[2]/following::ul/li/a[text()='Closed Non Suspicious']");
	public static By dropdown_Status = By.xpath("//select[@name='STATUS_ID']");
	public static By dropdown_Source = By.name("SOURCE_SYSTEM");
	public static By dropdown_Reason = By.name("REASON_CODE");
	public static By dropdown_Reason_Selected = By.xpath("//select[@name='REASON_CODE']//option");
	public static By dropdown_InGroup = By.xpath("//*[contains(@id,'GROUP_ID')]");

	// list values
	public static By listdropdown_Customers = By
			.xpath("//a//span[text()='Customers' and contains(@id,'AssembleViewAlertInformation')]");
	public static By listdropdown_Empoyees = By.xpath("//a//span[text()='Employees']");
	// List options
	public static By listdropdown_Accounts = By.xpath("//a[span='Accounts']/span");
	// public static By listdropdown_Accounts1
	// =By.xpath("//*[@id='LBG_EIM_AlertEntitiesAccounttab']");
	public static By listdropdown_Accounts1 = By
			.xpath("//*[@id='LBG_EIM_AlertEntitiesAccounttab' and text()='Accounts']"); // xpath modified by BAE
	public static By listdropdown_RelatedAlerts = By.xpath(
			"//span[text()='Entities']/img/../../following-sibling::a/../following-sibling::ul//a[span='Related Alerts']/span");
	public static By listdropdown_Notes = By.xpath("//*[@id='LBG_EIM_View_AlertContentNotestab']");
	// public static By
	// listdropdown_Transactions=By.xpath("//*[@id='LBG_EIM_EntityAlertTransactionstab']");
	public static By listdropdown_Transactions = By
			.xpath("//*[@id='LBG_EIM_EntityAlertTransactionstab' and text()='Transactions']"); // xpath modified by BAE
	// *[@id='LBG_EIM_EntityAlertTransactionstab']
	public static By listdropdown_Attached_Files = By.xpath("//a[span='Attached Files']/span");
	public static By listdropdown_OtherAssociatedParties = By
			.xpath("//*[@id='LBG_EIM_AlertSubjects_AssociatedPartiestab']");
	// loading
	public static By popup_processing = By.xpath("//div[text()='Processing...']");
	// tabs/section
	public static By tab_AlertKeyActions = By.xpath("//*[contains(@id,'AlertKeyAction')]|//*[contains(@id,'CaseKeyAction')]");
	// link
	public static By link_AlertKeyActions   = By.xpath("//a[@id='EIM_AlertKeyActiontab']");
	public static By Button_UpdateConsent     = By.xpath("//*[text()='Update Consent']");

	public static By val_AlertKeyActions    = By.xpath("//a[@id='LBG_EIM_AlertKeyActiontab']");
	public static By Btn_UpdateFMBookEntity = By.xpath("//*[text()='Update FM Book Entity']");
	public static By text_FMBookEntity      = By.xpath("//*[text()='FM Book Entity']");
	public static By value_FMBookEntity     = By.xpath("//input[@name='FM_BOOK_ENTITY']");
	public static By value_TraderId         = By.xpath("//span[@class='pairRight fieldspan_LBGAMLFM_TradeId ']");
	
	
	public static By header_text = By.xpath("/html/body/header/nav/div[1]/h1"); // new xpath added by BAE
	public static By AlertID = By.xpath("//span[contains(@class,'AlertIdentifier')]/span"); // added by
	public static By text_verify_consent = By.xpath("//span[contains(@class,'pairRight fieldspan_LBG_AML__Consent_Static')]");
	public static By text_AssignedTo = By.xpath("//span[@class='pairRight fieldspan_LBG_AML__AssignedTo_RO_v32 ']//span");
	public static By Tab_TradeSummary=By.xpath("//a[text()='Trade Summary']");
	public static By Link_AssignToMe=By.xpath("//*[text()='Assign to me']");
	public static By PlusButton_PeopleAndDates=By.xpath("//*[text()='People And Dates']/..//a[@title='Expand']");
	public static By Button_InfoReceived=By.xpath("//*[text()='Info Received']");
	public static By Button_SearchForAlertsByAccountOrScenario=By.xpath("//*[text()='Search for Alerts by Account/Scenario']");

	public static By Input_Scenario=By.xpath("//input[@name='REASON_NAME']");
	public static By Field_ReportingSortCode=By.xpath("//*[text()='Reporting Sort Code']");
	public static By Field_AlertStatus=By.xpath("//*[text()='Alert Status']");
	public static By Button_SelectToClearorHideShowFilters=By.xpath("//a[@title='Select to clear or hide/show filters']");
	public static By Button_ClearFilters=By.xpath("//*[text()='Clear Filters']");
	public static By Value_Case_ID    =By.xpath("//span[contains(@class,'pairRight fieldspan_LBG_AML__CaseIdentifier_RO_v32')]//a|//span[@class='pairRight fieldspan_LBGAMLFM_CaseIdentifier ']//a|//span[@class='pairRight fieldspan_LBG_AML__CASE_IDENTIFIER ']//a");
	public static By table_user     =By.xpath("//td[@class='cell_EIM_UserNameResults']//span");
	public static By Button_ResetViewToDefault=By.xpath("//a[@title='Select to change a view or reset view to default']");
	public static By Button_ResetToDefaultView=By.xpath("//*[text()='Reset to Default View']");
	public static By imgbutton_Link_CurrentAlert =By.xpath("//img[@alt='Link an Alert to the Case']");
	public static By input_Main_Customer_Name   = By.name("CUSTOMER_NAME");
	public static By Text_CounterParty   = By.xpath("(//*[contains(@class,'REASON_RAISED_ON_NAME')])[3]");
	public static By BTN_BackLink = By.xpath("//*[contains(@class,'ab-icon-arrow-left')]");
	public static By Tab_AlertManagement = By.xpath("//*[text()='Alert Management']");
	public static By Text_NilConsent = By.xpath("//span[@class='pairRight fieldspan_LBG_AMLCB__Consent_Static ']");
	public static By BTN_UpdateConsent = By.xpath("//*[text()='Update Consent']");
	public static By DropDown_ConsentReason = By.name("REASON_CODE");
	public static By TextBox_ConsentDescription = By.id("LBG_EIM_ReasonAndCommentEdit__LBG_EIM_Comment_1");
	public static By BTN_SaveConsent = By.id("Save");
	public static By Link_UserLocked = By.xpath("//*[@id='ab-notification-description' and contains(text(),'has been locked by user')]");
	public static String Link_ConsentAlertID = "//*[text()='X']";
	public static String AlertDetails_AlertID = "//*[contains(@class,'navigation')]//*[contains(text(),'X')]";
	public static By backToconsentAlert = By.id("back");
	public static By toBeInvestigateKeyAction = By.xpath("//*[text()='To Be Investigated']");
	public static By keyActionComment = By.xpath("//*[contains(@id,'AlertToBeInvestigated_Comment')]");
	public static By saveAction = By.xpath("//*[text()='Save']");
	public static By headingText = By.xpath("//*[contains(@class,'navigation')]//h1");
	public static By alertResults = By.xpath("//td[contains(@class,'ALERT_IDENTIFIER')]/a");
    public static By getAlertStatus = By.xpath("//td[contains(@class,'STATUS_RESOURCE')]");
    public static By selectAlertID = By.xpath("(//td[contains(@class,'ALERT_IDENTIFIER')])[1]/a");
    public static By todayButton =By.xpath("//*[text()='Today']");
    public static By auditToStatus = By.xpath("(//td[contains(@class,'AuditToStatus')]//*)[1]");
    public static By getTotalAlertsFromDasboard = By.xpath("//*[contains(text(),'Total Alerts')]//*");
    public static By graphSecPersonalyCustomerType = By.xpath("//*[contains(text(),'LBG Consent To be Investigated') and contains(@class,'row')]//parent::*");
    public static By resetCustomerTyperChart = By.xpath("//*[contains(text(),'Queue Name')]//parent::p//*[text()='Reset']");
    public static By getColumns = By.xpath("//*[contains(@id,'DataTable')]//tr[@class='header']//th//div");
    public static By alertIDfromTableFromDashboard = By.xpath("//tr[contains(@class,'dc-table-row')]//td[3]/a");
    public static By alertDetailsHeader = By.xpath("//div[contains(@class,'heading-navigation')]//h1");
    public static By FMBookentityAction = By.xpath("//*[text()='Update FM Book Entity']");
    public static By noRowsFound = By.xpath("//*[text()='no rows found']");
    public static By getTotalRecordCount = By.xpath("//*[@id='dcDataCount']/*");
    public static By grpahUnderInvesConsentCase = By.xpath("(//*[contains(text(),'Under Investigation') and contains(@class,'row')]//parent::*)[1]");
    public static By resetStatusGraphConsentCase = By.xpath("//div[@id='chart2']//*[contains(text(),'Status')]//parent::p//a[text()='Reset']");
    public static By graphNoQueueFMAlertDash = By.xpath("(//*[contains(text(),'No Queue') and contains(@class,'row')]//parent::*)[1]");
    public static By graphHighRiskInstrumentDetectionboard =By.xpath("(//*[contains(text(),'High Risk Instrument') and contains(@class,'row')]//parent::*)[1]");
    public static By resetDetectionGraphDetectinoDashboard = By.xpath("//div[@id='chart2']//*[contains(text(),'Detections')]//parent::p//a[text()='Reset']");
    public static String getAlertType = "//select[@name='ALERT_TYPE']//option[contains(text(),'X') and @selected]";
    public static By imgbutton_addCommentary = By.xpath("//a[text()='Commentary']");
    public static By imageSendNotification = By.xpath("//img[@alt='Send Notification']");
    public static By createNewAlertFromCUstomer= By.xpath("//img[contains(@alt,'Create Alert on selected customer')]");
    public static By selectCheckBox = By.xpath("(//*[contains(@class,'cs-checkbox')])[2]");
    public static By createNewAlertFromTransaction= By.xpath("//img[contains(@alt,'Create a new alert  on selected Transaction')]");
    public static By createNewAlertFromSelectCards=By.xpath("//img[contains(@alt,'Create a new alert  on selected card')]");
    public static By table_cell_get_MainSub_AParty= By.xpath("//td[contains(@class,'IS_MAIN_CUSTOMER')]");
    public static By makeMainAssosiatePartLink= By.xpath("//a[contains(@id,'AssociatedPartiesChangeMainCust')]");
    public static By listDropDown_Entites_Cards = By.xpath("//*[@id='LBG_EIM_AlertCardstab' and text()='Cards']");
    public static By img_button_linkCardToAlert=By.xpath("//img[@alt='Link a card to the Alert']");
    public static By input_issuedDate_Card=By.name("ISSUED_DATE_TO");
    public static By selectCard =By.xpath("//td[contains(@class,'SELECT_CARD')]/a");
    public static By selectCustomerTab = By.xpath("//a[@id='LBG_EIM_AlertCustomerstab']");
    public static By case_Entites_Cards = By.xpath("//*[@id='LBG_EIM_CaseEntitiesCardstab' and text()='Cards']");
    public static By img_button_linkCardToCase=By.xpath("//img[@alt='Link a card to the case']");
    public static String actionButton="//a/*[text()='X']";
    public static String fromToStatusAuditLog="//td[contains(@class,'FromStatus')]/*[text()='X']//parent::td//parent::tr//td[contains(@class,'ToStatus')]/*[text()='Y']";
    public static By personalToBeInvestigatedgraph = By.xpath("(//*[contains(text(),'LBG Personal To Be Investigated') and contains(@class,'row')]//parent::*)[1]");
    public static By auditDate=By.xpath("(//td[contains(@class,'AuditLog_Date')]/span)[1]");
    public static By auditAction=By.xpath("(//td[contains(@class,'AuditLog_Action')]/span)[1]");
    public static By auditComment=By.xpath("(//td[contains(@class,'AuditLog_CommentText')])[1]");
    public static By actionPerformedBy=By.xpath("(//td[contains(@class,'AuditLog_PerformedBy')]/span)[1]");
    public static By audtitReaon=By.xpath("(//td[contains(@class,'AuditLog_Reason')]/span)[1]");
    public static By alertAuditDate=By.xpath("(//td[contains(@class,'AuditActionDate')]/span)[1]");
    public static By alertAuditAction=By.xpath("(//td[@class='cell_EIM_AuditAction']/span)[1]");
    public static By alertAuditComment=By.xpath("(//td[contains(@class,'AuditComment')])[1]");
    public static By alertActionPerformedBy=By.xpath("(//td[contains(@class,'AuditPerformedBy')]/span)[1]");
    public static By alertAudtitReaon=By.xpath("(//td[contains(@class,'AuditReason')]/span)[1]");
    public static String updateTextInPage= "//*[text()='X']";
    public static By accoutnDtlsTreeView=By.xpath("(//a[contains(text(),'Customer:')])[1]");
    public static By linkAccountToCrntAlert=By.xpath("//img[@alt='Link selected account(s) to the current alert']");
    public static By accountListTab=By.xpath("//a[@id='LBG_EIM_CustAccountListPersonaltab']");
    public static By linkConsentErrorMsg=By.xpath("AllAlertsPage.linkAccountToCrntAlert");
    public static By mainActionButton=By.xpath("//a[@title='MainActionButton'][1]");
    public static By linktoCurrentAlert=By.xpath("//img[@alt='Link entity to current alert']");
    public static By linkedAsBubble=By.xpath("//img[@alt='Linked As']");
    public static By linkedAsDropdown=By.name("LINK_CODE");
    public static By saveLinkedAsType=By.xpath("//*[contains(@id,'ChangeAPAssociationTypeLBG')]//span[text()='Save']");
    public static By getLinkedAsText=By.xpath("//td[@class=' LINK_CODE']");
    public static By getLinkTextCP=By.xpath("//td[contains(@class,'LBG_EIM_CaseCounterparty_LinkedAs')]/span");
    public static By saveCustomerLinkedType=By.xpath("//*[contains(@id,'ChangeCustomerAssociationTypeLBG')]//span[text()='Save']");
    public static By saveCPLinkedType=By.xpath("//*[contains(@id,'ChangeCounterpartyAssociationTypeLBG')]//span[text()='Save']");
    public static By selectCustomerFromDropDown=By.xpath("//a/*[text()='Customers']");
    public static By saveCustomerMainSub=By.xpath("//*[contains(@id,'ChangeCustomerAssociationTypeLBG')]//span[text()='Save']");
    public static By getLinkType=By.xpath("//td[@class=' LINK_CODE']");
    public static String moveToAlertDetails=  "//table[contains(@id,'LBG_EIM_AlertsSearchResults')]//tr[X]//td[contains(@class,'ALERT_IDENTIFIER')]";
    public static String selectAlert="//table[contains(@id,'LBG_EIM_AlertsSearchResults')]//tr[X]//td[contains(@class,'ALERT_IDENTIFIER')]/a";
    public static By lockedMsg=By.xpath("//*[contains(text(),'CFG-80017')]");
    public static By alertManTab=By.xpath("//a[text()='Alert Management']");
    public static By expandPeopleAndDates=By.xpath("//a[@title='Expand']//parent::div//span[text()='People And Dates']");
    public static By selectCaseFromAlertManTab=By.xpath("//label[text()='Case ID']//ancestor::td[contains(@class,'sectionDetailRow')]//a");
    public static By errorMsg=By.xpath("//*[contains(text(),'CGF-81002')]");
    public static String asPartyAsCus="//*[text()='X']//parent::td//parent::tr//*[text()='Y']";
    public static String getCusName="//*[text()='X']//parent::td//parent::tr//td[@class=' CUSTOMER_NAME']";
    public static String cusNameHyperlink="//*[text()='X']//parent::td//parent::tr//td[@class=' CUSTOMER_NAME']/a";
    public static By getHeadingText=By.xpath("//div[@class='cs-heading-navigation']//h1");    
}
