package com.netreveal.pages.projectSpecific.lbgProject;

import org.openqa.selenium.By;

public class AllCasesPage {

	public static By input_Case_ID					=By.xpath("//input[@name='CASE_IDENTIFIER']");
	public static By input_Case_Name				=By.name("NAME");
	public static By input_Alternative_Identifier	=By.name("ALTERNATE_CASE_ID");
	public static By input_Assigned_To				=By.name("allCases.ASSIGNED_TO");
	public static By input_Created_Between_From		=By.name("CREATION_TIMESTAMP_FROM");
	public static By input_Created_Between_To		=By.name("CREATION_TIMESTAMP_TO");
	public static By input_Closed_Between_From		=By.name("CLOSED_TIMESTAMP_FROM");
	public static By input_Closed_Between_To		=By.name("CLOSED_TIMESTAMP_TO");
    public static By input_Todays_Date = By.xpath("//div/button[text()='Today']"); //new xpath added by BAE
	public static By input_Customer_Name			=By.name("CUSTOMER_NAME");
	public static By input_Customer_Id				=By.name("CUSTOMER_SOURCE_REF_ID");
	public static By input_Account_Name				=By.name("ACCOUNT_NAME");
	public static By input_Account_Id				=By.name("ACCOUNT_SOURCE_REF_ID");
	public static By input_Employee_Name			=By.name("EMPLOYEE_NAME");
	public static By input_Employee_Id				=By.name("EMPLOYEE_ID");
	public static By input_Description				=By.name("DESCRIPTION");
	public static By input_Document_Name			=By.name("DOCUMENT_NAME");
	public static By input_Document_URL				=By.name("DOCUMENT_URL");
	public static By input_Document_Path            =By.xpath("//label[@class='btn btn-sm btn-primary']");
	public static By input_Pending_Date				=By.name("LBG_PENDING_DATE");
	public static By input_Narrative       =By.xpath("//textarea[@name='CASE_NARRATIVE']");
	public static By input_Filter_Description       =By.xpath("//input[contains(@id,'ListCase_Description')]");
	public static By input_Filter_CaseId			=By.xpath("//td/input[contains(@id,'CaseID')or contains(@id,'CaseId')]");
	public static By input_Filter_CaseStatus		=By.xpath("//td[contains(@id,'CaseStatus')]/span/input");
	public static By input_Filter_Alert_ID			=By.xpath("//td/input[contains(@id,'AlertID')]");
	public static By input_Account_filterBox		=By.xpath("//input[contains(@id,'AccountId')]");
	public static By input_Customer_id_filterBox	=By.xpath("//td/input[contains(@id,'CustomerSourceRefId')]");
	public static By input_AssociatedPartyName_filterBox	=By.xpath("//td/input[contains(@id,'AssocParties_Name')]");
	public static By input_Email_Body				=By.name("MESSAGE_BODY");
	public static By input_Email_To					=By.name("USER_EMAIL");
	public static By input_Email_Subject			=By.name("SUBJECT");
	public static By input_Age_T0                   =By.name("INVESTIGATION_LENGTH_TO");
	public static By input_Status_dropdown          =By.xpath("//input[@title='Status']");

	//Dropdown
	public static By dropdown_Status				=By.xpath("//Select[@name='STATUS_ID']");
	public static By dropdown_Linked_As				=By.name("LINK_CODE");
	public static By dropdown_Type_Sub_Type			=By.name("DOMAIN_ID");
	public static By dropdown_Org_unit				=By.name("ORGUNIT_ID");
	public static By dropdown_Priority				=By.name("PRIORITY");
	public static By dropdown_Risk					=By.name("RISK");
	public static By dropdown_Reason				=By.name("REASON_CODE");
	public static By dropdown_Pending_Days			=By.name("LBG_PENDING_DAYS");
	public static By ddnBtn_consent                 =By.xpath("//select[contains(@id,'Consent')]/following-sibling::*/button");
	public static By  ddn_Consent_values            =By.xpath("//li[@class='ui-menu-item']/a");
	//button
	public static By plusbutton_SupplementaryAttributes		=By.xpath("//*[@id='LBG_EIM_SearchOtherAttributes_1']");
	public static By btn_treeview_LinkCustomerToCase = By.xpath("//span[contains(@id,'LinkCustomer')]"); 
	public static By btn_treeview_LinkAssociatedPartyToCase=By.xpath("//span[contains(@id,'LinkExistingAssocParty')]");
	public static By btn_change_case_type           =By.xpath("//*[contains(text(),'Change Case Type')]");
	public static By Clear_btn						=By.id("clear");
	public static By Serach_btn						=By.id("Search_spanicon");
	public static By btn_addNote_Save_button		=By.xpath("//span[contains(@id,'AddNote') and text()='Save']");
	public static By btn_LinkedAs_Save_button		=By.xpath("//span[contains(@id,'Update') and text()='Save']");
	public static By btn_LinkedAs_Save_button_Disabled=By.xpath("//a[contains(@class,'disabled')]/span[contains(@id,'Update') and text()='Save']");
	public static By btn_addNote_Close				=By.xpath("//button[span='Close']");
	public static By btn_addNote_Spell_Check		=By.xpath(".//*[contains(@src,'spellcheck.png') and contains(@id,'NotesField_spellcheck')]");
	public static By btn_addNote_ChangeAll			=By.name("rsw_changeAllButton");
	//public static By button_Back					=By.xpath("//*[contains(@src,'back.png')]");
	public static By button_Back					=By.xpath("//*[@id='back']");
	public static By button_Create_Disclosure		=By.xpath("//span[contains(@id,'CreateDisclosure')]");
	public static By button_MoveToPending			=By.xpath("//span[text()='Move to Pending']");
	public static By button_Info_Received			=By.xpath("//span[text()='Info Received']");
	public static By button_Close					=By.xpath("//span[text()='Close']");
	public static By button_Request_Close			=By.xpath("//span[text()='Request Close']");
	public static By button_Reopen					=By.xpath("//span[text()='Re-Open']");
	public static By button_CaseQAReview 			=By.xpath("//span[text()='QA Review']");
	public static By button_LinkTo_New_Minor_Group	=By.xpath("//span[text()='Link to a New Minor Group']");
	public static By button_LinkTo_Existing_Minor_Group	=By.xpath("//span[text()='Link to an Existing Minor Group']");
	public static By button_Save					=By.xpath("//span[contains(@id,'Save')]");
	public static By button_Today					=By.xpath("//button[text()='Today']");
	public static By button_show_selected_Day		=By.xpath("//span[text()='Show Selected Day']");
	public static By button_AlternateID				=By.xpath("//span[text()='Alternate identifier']");
	public static By button_Description				=By.xpath("//span[text()='Description']");
	public static By button_Organization_Unit		=By.xpath("//span[text()='Organization Unit']");
	public static By button_Load_View				=By.xpath("//*[contains(@title,'Select to change a view or reset view to default')]");
	public static By button_Load_View1				=By.xpath("//*[@id='ToolTables_LBG_EIM_AlertEntitiesRelatedAlerts_1_interactiveListTable_0']");
	public static By btn_Calendar_Today             = By.xpath("//*[@id='ui-datepicker-div']/div[contains(@class,'buttonpane')]/button[text()='Today']"); //new xpath added by BAE
	public static By btn_Save                       =By.xpath("//span[text()='Save']");
	public static By btn_Cancel                     =By.xpath("(//span[text()='Cancel'])[2]");
	public static By Button_Consent_Assumed         =By.xpath("//*[text()='Consent Assumed']");
	public static By Button_Consent_Granted         =By.xpath("//*[text()='Consent Granted']");
	public static By Button_Consent_Refused         =By.xpath("//*[text()='Consent Refused']");
	public static By Button_Order_Received          =By.xpath("//*[text()='Order Received']");
	public static By Button_Manage_Customer         =By.xpath("//*[text()='Manage Customer(s)']");
//	public static By Button_Customer_Decision_Complete_NoExits      =By.xpath("//*[text()='Customer Decision Complete (All Maintained)']");
	public static By Button_Customer_Decision_Complete_AtLeast1Exit =By.xpath("//*[text()='Customer Decision Complete (At Least 1 Exit)']");
	public static By Button_Customer_Management_not_Reviewed =By.xpath("//*[text()='Customer Management not Reviewed']");
	public static By button_plus_minus_columns                      = By.xpath(".//a[@title='Select to hide or show columns']/span"); //new xpath added by BAE
	public static By Button_Customer_Decision_Complete_All_Maintained =By.xpath("//*[text()='Customer Decision Complete (All Maintained)']");
	public static By popup_processing = By.xpath("//div[text()='Processing...']"); //new xpath added by BAE
	
	public static By checkbox_AlternateID           = By.xpath("//span[text()='Alternate identifier']/preceding-sibling::input"); //new xpath added by BAE
	public static By button_Reset_To_Default_View	=By.xpath("//span[text()='Reset to Default View']");
	public static By button_Next					=By.xpath("//a[text()='Next']");
	public static By expandbutton_Linked_To			=By.xpath("//*[@id='LBG_EIM_LinkedTo_3_1']");
	public static By expandbutton_Assignment		=By.xpath("//a[contains(@id,'AssignmentAttributes')]/img[contains(@src,'plus.gif')]");
	public static By expandbutton_OtherAttributes	=By.xpath("//a[contains(@id,'CaseDetails')]");
	public static By button_Add_Remove_columns		=By.xpath("//span[contains(@class,\"add-remove-columns\")]"); //modified by BAE
	public static By imgbutton_Link_Customer		=By.xpath("//img[@alt='Link Customer']");
	public static By imgbutton_Subjects_Dropdown = By.xpath("//span[text()='Subjects']//img"); //xpath modified by BAE
	public static By imgbutton_Content_Dropdown		=By.xpath("//*[@id='LBG_EIM_ViewAssembleCaseInformationCaseDetailsEIM_btnContent4_spanicon']");
	public static By imgbutton_Entities_Dropdown = By.xpath(
			"//*[@id='LBG_EIM_ViewAssembleCaseInformationCaseDetailsEIM_btnEntities3_spanicon'] | //*[text()='Entities']"); //xpath modified by BAE
	public static By imgbutton_Link_AccountToCase	=By.xpath("//img[@alt='Link an account to the Case']");
	public static By imgbutton_Link_TransactionToCase=By.xpath("//img[contains(@alt,'Link another transaction to the')]");
	public static By imgbutton_Link_Customer_To_Case=By.xpath("//img[@alt='Link Customer To Case']");
	public static By imgbutton_Link_Employees_To_Case=By.xpath("//img[@alt='Link Employee']");
	public static By imgbutton_Link_AssociatedParty_To_Case=By.xpath("//img[@alt='Link Associated Party']");
	public static By imgbutton_Link_SelectedCaseTo_CurrentCase=By.xpath("//img[@alt='Link selected cases to current case']");
	public static By imgbutton_Go_BackToCase		=By.xpath("//img[contains(@alt,'Go back to Case')]");
	public static By table_cell_Unlink=By.xpath("//img[contains(@id,'UnlinkTask')]");
	public static By imgbutton_LinkAssociatedParty	=By.xpath("//*[@title='Link Associated Party']");
	
	public static By imgbutton_Attach_Files			=By.xpath("//img[@alt='Attach File']");
	
	public static By imgbutton_File_Upload = By.id("EIM_EditAlertAttachment__EIM_SelectFiles-file-input"); //new xpath added by BAE
//	public static By imgbutton_File_Upload = By.xpath("//label[text()=' Drop file(s) to upload or click to browse']"); //new xpath added by BAE
	public static By imgbutton_Delete				=By.xpath("//td[contains(@class,'Delete')]/a");
	public static By imgbutton_Delete1				=By.xpath("//img[contains(@title,'Delete Attachment')]");
	public static By imgbutton_Tasks				=By.xpath("//img[@alt='Case Tasks']");
	public static By imgbutton_MyTask				=By.xpath("//img[@alt='My Tasks']");
	public static By imgbutton_New_Task				=By.xpath("//img[@alt='Create New Task' or @alt='Create new task']");
	public static By imgbutton_LinkTo_New_MinorGroup=By.xpath("//img[@alt='Create New Minor Group on selected Cases']");
	public static By imgbutton_LinkToExisting_MinorGroup=By.xpath("//img[@alt='Link to existing Minor Group']");
	public static By imgbutton_Calendar_Icon		=By.xpath("//img[contains(@src,'cal')]");
	public static By imgbutton_Link_AnotherCaseToTask=By.xpath(".//img[@alt='Link another Case to this task']");
	public static By imgbutton_Link_AnotherCaseToCase=By.xpath("//img[@alt='Link another case to this case']");
	public static By imgbutton_Unlink_Case			=By.xpath("//td[contains(@class,'SOURCE_URL')]//img");
	public static By imgbutton_Unlink_Alert			=By.xpath("//td[contains(@class,'UNLINK_IMG_SRC')]//img");
	public static By imgbutton_SendEmail			=By.xpath("//img[@alt='Send Email']");
	public static By link_Email_Application			=By.xpath("//a[text()='Email Application']");
	public static By imgbutton_Refresh				=By.xpath("//img[@alt='Refresh']");
	public static By imgbutton_Link_Case_To_Another_Case=By.xpath("//img[@alt='Link another case to this case']");
	public static By btn_NextPage=By.id("LBG_EIM_ListAssociatedPartiesMatching_interactiveListTable_next"); //new xpath added by BAE
	//********************************table*************************************************************
	//All Cases
	public static By table_cell_Case_Consent_Status	=By.xpath("//td[contains(@class,'CONSENT')]");
	public static By tablerow_All_Cases				=By.xpath("//table[contains(@id,'AllCasesSearchResults')]//tbody/tr");
	public static By table_column_checkBox			=By.xpath("//table[contains(@id,'AllCasesSearchResults')]//tbody//td[contains(@class,'check')]/input");
	public static By table_colum_Lock				=By.xpath(".//td[contains(@class,'CASE_IDENTIFIER')]/a");
	public static By table_column_Alternate_ID		=By.xpath("//td[contains(@class,'ALTERNATE_CASE_ID')]");
	public static By table_Colum_Case_Name			=By.xpath("//td[contains(@class,'CASE_NAME')]");
	public static By table_column_Type_OR_Sub_Type  =By.xpath("//td[contains(@class,'DOMAIN_CODE')]");
	public static By table_column_Org_Unit			=By.xpath("//td[contains(@class,'ORG_UNIT')]");
	public static By table_column_Staus				=By.xpath("//td[contains(@class,'STATUS_RESOURCE_KEY')]");
	public static By table_column_Priority			=By.xpath("//td[contains(@class,'PRIORITY')]");
	public static By table_column_Risk				=By.xpath("//td[contains(@class,'RISK')]");
	public static By table_column_Description		=By.xpath("//td[contains(@class,'DESCRIPTION')]");
	public static By table_column_Assigned_To		=By.xpath("//td[contains(@class,'ASSIGNED_TO')]");
	public static By table_column_Created_On		=By.xpath("//td[contains(@class,'CREATION_TIMESTAMP')]");
	public static By table_column_Closed_On			=By.xpath("//td[contains(@class,'CLOSED_TIMESTAMP')]");
	public static By table_column_Select_Case		=By.xpath(".//td[contains(@class,'SELECT_CASE')]/a");
	public static By table_column_Privious_Status   =By.xpath("//td[contains(@class,' PREVIOUS_STATUS')]");
	public static By table_column_task_due_date     =By.xpath("//td[contains(@class,'Task_DateDue')]");
	public static By table_cell_Case_number			=By.xpath("//td[@class='cell_field_1297']//span");
	public static By table_colum_Case_ID			=By.xpath("//td[contains(@class,'CASE_IDENTIFIER')]//a|//a[contains(@title,'Case Identifer')] | //td[contains(@class,'SELECT_CASE')]//a"); //xpath modified by BAE
	public static By table_header_Consent          =By.xpath("//th/div[contains(text(),'Consent')]");
	//Disclosure table
	public static By table_header_CreatedOn=By.xpath("//th[contains(@class,'CREATION_TIMESTAMP')]");
	public static By table_header_Disclosure_ID                  =By.xpath("//th[contains(@class,'DisclosureID')]/a");
	public static By table_header_Disclosure_DateCreated         =By.xpath("//th[contains(@class,'DateCreated')]/a");
	public static By table_header_Disclosure_CreatedBy           =By.xpath("//th[contains(@class,'DiscCreatedBy')]/a");
	public static By table_header_Disclosure_DateLastUpdated     =By.xpath("//th[contains(@class,'DiscLastUpdated')]/a");
	public static By table_header_Disclosure_LastUpdatedBy       =By.xpath("//th[contains(@class,'DiscLastUpdatedBy')]/a");
	public static By table_header_Disclosure_Status              =By.xpath("//th[contains(@class,'DiscStatus')]/a");
	public static By table_header_Disclosure_EFile_ID            =By.xpath("//th[contains(@class,'E-File_ID')]/a");
	public static By table_header_Disclosure_URN                 =By.xpath("//th[contains(@class,'Disc_URN')]/a");
	public static By table_header_Disclosure_AssignedTo          =By.xpath("//th[contains(@class,'Disc_AssignedTo')]/a");
	public static By table_header_Disclosure_FilingType          =By.xpath("//th[contains(@class,'Disc_FilingType')]/a");
	public static By table_header_Disclosure_SAR_Type            =By.xpath("//th[contains(@class,'DiscSAR_Type')]/a");
	public static By table_header_Disclosure_Action              =By.xpath("//th[contains(@class,'Disc_Action')]/a");
	public static By table_header_Disclosure_View                 =By.xpath("//th[contains(@class,'DiscViewPreview')]/a");

	public static By table_header_task_duedate       =By.xpath("//th[contains(@class,'Task_DateDue')]/a");

	public static By table_cell_Disclosure_ID		=By.xpath("//td[contains(@class,'DisclosureID')]");
	public static By table_cell_Disclosure_Satus	=By.xpath("//td[contains(@class,'DiscStatus')]");
	public static By table_cell_Disclosure_Action	=By.xpath("//td[contains(@class,'Disc_Action')]/a");
	//Customer table
	public static By table_cell_customer_Unlink		=By.xpath("//img[@alt='Unlink Customer from Case']");
	//account table
	public static By table_cell_account_Unlink		=By.xpath("//img[@alt='Unlink Account from Case']");
	//transactions table
	public static By table_cell_transaction_Unlink	=By.xpath("//img[@alt='Unlink this transaction from case']");
	//Employee table
	public static By table_cell_Employee_Unlink		=By.xpath("//img[@alt='Unlink Employee from Case']");
	public static By table_cell_Employee_Unlink_disabled=By.xpath("//td[contains(@class,'UNLINK_IMG_SRC')]/span[contains(@class,'disabled')]");
	//Associated Party table
	public static By table_cell_AssociatedParty_Unlink=By.xpath("//img[@alt='Unlink Associated Party from Case']");
	public static By table_cell_LinkedAs			=By.xpath(".//td[contains(@class,'LINK_CODE')]/a");
	public static By table_cell_LinkedAs_Value		=By.xpath(".//td[contains(@class,'LINK_CODE')]");
	public static By table_cell_AssociatedPartyName	=By.xpath("//td[contains(@class,'ASSOCIATED_PARTY_NAME')]/a");
	//Minor Group Table
	public static By table_cell_MinorGroup_Name		=By.xpath("//td[contains(@class,'MG_Name')]/a");
	public static By table_cell_MinorGroup_Unlink_icon=By.xpath(".//td//img[@alt='Unlink Case from Minor Group']");
	public static By table_cell_MinorGroup_Select	=By.xpath(".//td[contains(@class,'Name')]/a");
	//Related Cases Table
	public static By table_RelatedCases_CaseID		=By.xpath(".//td[contains(@class,'CASE_IDENTIFIER')]");
	public static By table_RelatedCases_Unlink		=By.xpath("//td[contains(@class,'SOURCE_URL')]/a");
	//Attach files table
	public static By table_AttachedFiles_Rows		=By.xpath("//table[contains(@id,'AttachedFile')]//tr[contains(@id,'row')]");
	public static By table_header_AttachedFiles_Name=By.xpath("//th[contains(@class,'DiscViewPreview')]/a");
	public static By table_cell_AttachedFile_Date	=By.xpath("//td[contains(@class,'Date')]");
	public static By table_cell_Attached_File_Name	=By.xpath("//td[contains(@class,'DocumentName')]//a[@target]");
	//task table
	public static By table_cell_Task_Description	=By.xpath("//td[contains(@class,'TaskDaily')]/a");
	//task linked to cases table
	public static By table_cell_Task_Cases_Unlink	=By.xpath("//td[contains(@class,'UNLINK')]/a");
	//email tab
	public static By table_cell_Email_EmailPreview 	=By.xpath("//td[contains(@class, 'EmailMessageBody')]/td");
	public static By table_cell_Email_Author 		=By.xpath("//*[contains(@id, 'ContentEmail')]/td[2]");

	public static By Createcase_Asso	            =By.xpath("//*[@id='LBG_AML_AssociatedPartySummary_CasesEIM_AssociatedPartyCase_CreateCaseLink_11_spanicon']/img");
	public static By Head_CaseId                    = By.xpath("//div[@class='btn-toolbar cs-toolbar cs-navbar-toolbar-primary']/..//div//h1");
	//labels
	public static By label_Account_Name				=By.xpath("//span[contains(@class,'AccountName') and contains(@class,'Right') ]");
	public static By label_Entities					=By.xpath("//span[text()='Entities']//img");
	public static By label_RelatedCases				=By.xpath("//*[@id='LBG_EIM_CaseEntitiesSimilarCasestab']");
	public static By label_Success_Message			=By.xpath("//div[@class='ab-notification success']//p");
	public static By label_first_row_Note			=By.xpath("//table[@id='EIM_CaseSummaryNotes_listTable']/tbody//tr[@id='EIM_CaseSummaryNotesrow0']//td[@class='cell_EIM_Note_1']/textarea |  //textarea[contains(@name,'NOTE')]");
	public static By label_No_Rows_Found			=By.xpath("//div[text()='no rows found']");
	public static By label_KeyAction_Case_Status	=By.xpath("//a[@id='LBG_EIM_CaseKeyAction_1tab'] | //a[@id='LBG_EIM_AlertKeyActiontab']");
	//(//ul[@class='heading configuratorTabs']//h3/a)[2]
	//public static By label_KeyAction_Case_Status1	=By.xpath("//*[@id='LBG_EIM_CaseKeyAction_1tab']");

	//public static By label_Case_ID_With_Unlink_icon	=By.xpath("//td[contains(@class,'SOURCE_URL')]//img//parent::a/../preceding-sibling::td[contains(@class,'CASE_IDENTIFIER')]");
	//a[@id='EIM_CaseKeyActiontab']
	///tbody//tr[@id='EIM_CaseSummaryNotesrow0']//td[@class='cell_EIM_Note_1']/textarea
	//link
	public static By link_addNote					=By.xpath("//span[contains(@id,'AddNote')]");
	public static By link_Customers					=By.xpath("//a[contains(text(),'Customer:')]");
	public static By link_Employee					=By.xpath("//a[contains(text(),'Employee:')]");
	public static By link_Assoc_Party				=By.xpath("//a[contains(text(),'Assoc Party:')]");
	public static By link_Accounts					=By.xpath("//div[contains(@id,'Accounts')]//a|//a[text()='Accounts']");
	public static By link_subjects					=By.xpath("//a[text()='Subjects' and contains(@id,'Subjects')]");
	public static By link_Assemble_and_Case_Info	=By.xpath("//a[contains(@id,'CaseInformation') and contains(@id,'tab')]");
	public static By link_EditDisclosure			=By.xpath("//td[a='Edit']/a");
	public static By link_Attached_Files_Tab		=By.xpath("//*[@id='LBG_EIM_CaseCorrespondenceAttachedFiletab']");
	public static By link_Document_Name				=By.xpath("//td[contains(@class,'DocumentName') ]/a[@target='_new']");
	public static By link_LinkedToCses				=By.xpath("//a[text()='Linked to Case(s)']");
	public static By link_Current_Alerts			=By.xpath("//img[@alt='Link an Alert to the Case']");
	public static By link_Email_Tab					=By.xpath("//a[text()='Email']");
	public static By link_CounterParties	=By.xpath("//a[contains(@id,'Counterpartiestab')]");
	public static By linkcase_counterparty=By.xpath("//img[@alt='Link Counterparty']");
	public static By link_AssociatedParties=By.xpath("//a[@title='Other Associated Parties']");

	//text area
	public static By textarea_Comment_Text			=By.xpath("//textarea[contains(@name,'COMMENT')]");
	public static By textarea_Attachfile_Comment	=By.name("DESCRIPTION");
	public static By textarea_Comment_Close_case	=By.name("COMMENT");
	//Check Box
	public static By checkbox_Created_On			=By.xpath("//span[text()='Created On']");
	public static By checkbox_Closed_On				=By.xpath("//span[text()='Closed On']"); //modified by BAE
	public static By checkbox_Discription			=By.xpath("//span[text()='Description']");
	//tab
	public static By tab_CaseKeyActions				=By.xpath("//*[@id='LBG_EIM_CaseKeyAction_1tab']");
	public static By tab_Alerts                     =By.xpath("//ul[@class='tabs multipleTabs nav nav-tabs cs-secondary-tabs ab-key']//a[contains(@id,'CustomerAlert')]");
	public static By tab_CurrentAlert               =By.xpath("//a[text()='Current Alerts']");
	public static By tab_Narrative                  =By.xpath("//a[text()=\"Narrative\"]");
	public static By Tab_Audit                     =By.xpath("//span[text()='Audit']//img");
	
	//List options
	public static By listdropdown_Disclosure		=By.xpath("//a[span='Disclosures']/span");
	public static By listdropdown_Accounts			=By.xpath("//*[@id='LBG_EIM_CaseEntitiesAccountstab']");
	public static By listdropdown_Transactions		=By.xpath("//*[contains(@id,'Transactionstab')]");
	public static By listdropdown_Attached_Files	=By.xpath("//a[span='Attached Files']/span");
	public static By listdropdown_Customers			=By.xpath("//a[text()='Customers']");
	public static By listdropdown_Employess			=By.xpath("//*[@id='LBG_EIM_CaseEmployeestab']");
	public static By listdropdown_AssociatedParties	=By.xpath("//*[@id='LBG_EIM_Case_OtherAssociatedPartiestab']");
	public static By listdropdown_Minor_Groups		=By.xpath("//a//span[contains(@id,'AssembleCaseInformationCaseDetails') and text()='Minor Groups']");
	public static By listdropdown_Email				=By.xpath("//a[span='Email']/span");
	public static By dropdown_Active_Status         =By.xpath("//select[@id='LBG_EIM_SearchCase__ACTIVE_FLAG']");
	public static By table_cell_Customer_Type	    =By.xpath("//*[contains(@class, 'CUSTOMER_TYPE')]");
	
	public static By Button_PendingSignOff	    =By.xpath("//*[text()='Pending Sign Off']");
	public static By Button_SignOffCompleted	    =By.xpath("//*[text()='Sign Off Completed']");

	public static By Dropdown_CUSTOMER_MANAGEMENT_CATEGORY	    =By.xpath("//select[@name='CUSTOMER_MANAGEMENT_CATEGORY']");

	public static By Button_ExitConfirmed	    =By.xpath("//*[text()='Exit Confirmed']");
	public static By Button_ExitNotConfirmed	    =By.xpath("//*[text()='Exit Not Confirmed']");
	public static By label_Sort_CaseNumber     =By.xpath("//a[@id='sys_cc_report_detailed_view_section_sort0']");
	public static By other_assosiated_party = By.xpath("//a[text()='Other Associated Parties']");
	public static String select_case = "//*[text()='X']";
	public static By expand_Supplementarty_Link = By.xpath("//a[@title='Expand']//parent::*//*[text()='Supplementary Attributes:']//parent::*//a");
	public static By expand_LinkedTo_Link = By.xpath("//a[@title='Expand']//parent::*//*[text()='Linked to:']//parent::*//a");
	public static By caseSearchResults = By.xpath("(//*[contains(@id,'ListAllCasesSearchResults')]//td[contains(@class,'CASE_IDENTIFIER')])[1]");
	public static By cddKycRiskAttributesExpand = By.xpath("//a[@title='Expand']//parent::*//*[text()='CDD/KYC Risk Attributes']//parent::*//a");
	public static By expand_supplementarty = By.xpath("//a[@title='Expand']//parent::*//*[text()='Supplementary attributes']//parent::*//a");
	public static By select_org_unit = By.xpath("//select[@name='ORGUNIT_CODE']");
	public static By select_CaseID = By.xpath("//td[contains(@class,'CASE_IDENTIFIER')]//a");
	public static String getCardListCount = "//table[contains(@id,'CaseEntitiesCard')]//tbody//tr";
	public static By selctCheckBox=By.xpath("//table[contains(@id,'CaseEntitiesCard')]//tbody//tr[1]//input[contains(@name,'checkedRow')]//parent::td");
	public static By unLinkCard=By.xpath("//table[contains(@id,'CaseEntitiesCard')]//tbody//tr[1]//td//img[@title='Unlink Card from Case']");
	public static By newCaseFromCustomer = By.xpath("//img[contains(@alt,'Create case on selected customer')]");
	public static By newCaseFromAccount = By.xpath("//img[contains(@alt,'Create cases on selected account')]");
	public static By newCaseFromTRx = By.xpath("//img[contains(@alt,'Create a new case on selected Transaction')]");
	public static By newCaseFromCard = By.xpath("//img[contains(@alt,'Create a new case on selected card')]");
	public static By selectCheckkBox = By.xpath("(//table//tr//tbody//input[@type='checkbox']//parent::td)[1]");
	public static By customerManSec = By.xpath("//span[@class='SectionDivider ' and text()='Case Management']");
	public static By customerManSecExpand = By.xpath("//span[@class='SectionDivider ' and text()='Case Management']//parent::div/a");
	public static By caseDeatails = By.xpath("//a[contains(@title,'Go back to Case')][1]");
	public static By disclosureStatus = By.xpath("//td[contains(@class,'DISC_DiscStatus')]/span");
	public static By changeAlertType = By.xpath("//textarea[contains(@id,'AlertDescription')]");
	public static By changeCaseType = By.xpath("//textarea[contains(@id,'CaseDescription')]");
	public static By caseTab = By.xpath("//a[text()='Cases *']");
	public static By createNewCaseOnCustomer = By.xpath("//img[@alt='Create a new case on customer']");
}

