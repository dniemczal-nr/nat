package com.netreveal.pages.projectSpecific.lbgProject;

import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;

public class CustomersPage {

	/****************************
	 * Input fields
	 ************************************************************************/
	// Core Attributes
	public static By input_Customer_ID = By.xpath("//input[contains(@name,'CUSTOMER_SOURCE_REF_ID')]");
	public static By input_Tax_Number = By.name("TAX_NUMBER");
	public static By input_Relationship_Manager = By.name("RELATIONSHIP_MANAGER");
	public static By input_Associated_RespondentID = By.name("CS_ASSOCIATED_RESPONDENT_ID");
	public static By input_Customer_Name = By.name("CUSTOMER_NAME");
	public static By input_Branch_Name = By.name("BRANCH_NAME");
	public static By input_Sort_Code = By.name("SORT_CODE");
	public static By input_Associated_Respondent_Name = By.name("CS_ASSOCIATED_RESPONDENT_NAME");
	// Supplementary Attributes
	public static By input_Customer_Segment = By.name("CUSTOMER_SEGMENT");
	public static By input_DATE_OF_BIRTH_FROM = By.name("DATE_OF_BIRTH_FROM");
	public static By input_DATE_OF_BIRTH_TO = By.name("DATE_OF_BIRTH_TO");
	public static By input_OCCUPATION = By.name("OCCUPATION");
	public static By input_EMPLOYER_NAME = By.name("EMPLOYER_NAME");
	public static By input_Company_Reg_No = By.name("REGISTERED_NUMBER");
	public static By input_NATIONALITIY = By.name("CONCAT_NATIONALITIES");
	public static By input_Customer_Middle_Name = By.name("CONCAT_NATIONALITIES");
	public static By input_Association_Date_From = By.name("ACQUISITION_DATE_FROM");
	public static By input_Association_Date_To = By.name("ACQUISITION_DATE_TO");
	public static By input_Registration_Body = By.name("LBG_REGISTRATION_BODY");
	public static By input_Cutomer_First_Name = By.name("FIRST_NAME");
	public static By input_Customer_Last_Name = By.name("LAST_NAME");
	public static By input_Legal_Entity_Number = By.name("LBG_LEGAL_ENTITY_NUMBER");

	/********************************
	 * Drop Down
	 *****************************************************************************/
	// Supplementary Attributes
	public static By dropdown_CUSTOMER_TYPE = By.name("CUSTOMER_TYPE_CODE");
	public static By dropdown_Customer_For = By.name("RANGE_NAME");

	public static By dropdown_ORGUNIT = By.name("ORGUNIT_ID");
	public static By dropdown_CDD_Risk = By.name("RISK_SCORE_NAME");
	public static By dropdown_CUSTOMER_CATEGORY = By.name("CUSTOMER_CATEGORY_CODE");

	// CDD/KYC Risk Attributes
	public static By dropdown_PEP = By.name("PEP_FLAG");
	public static By dropdown_ON_OTHER_WATCH_LIST = By.name("ON_OTHER_WATCH_LIST_FLAG");
	public static By dropdown_SANCTIONED = By.name("SANCTIONED_FLAG");
	public static By dropdown_BANKRUPT = By.name("BANKRUPT_FLAG");

	// list dropdown
	public static By listdropdown_AML_Suspicious_Activity = By.xpath(
			"//*[@id='LBG_EIM_ListCustomersMatchingAML_SA_CustomerSearchBOCreateCaseOneClickLBG_EIM_MatchingCustomers_CustomerSearchBOCreateCase20_spanicon']");
	/*******************************
	 * Check Box
	 *****************************************************************************/
	public static By checkbox_Adverse_Media = By.name("LBG_ADVERSE_MEDIA");
	public static By checkbox_Only_Include_Employees = By.xpath("//input[@name='EMPLOYEE_FLAG']");
	public static By check_Customer_Box = By.name("checkedRow2923");
	public static By create_Case_Icon = By
			.xpath("//span[contains(@id,'ListCustomersMatchingEIM')]/img[contains(@src,'LinkNewCases.png')]");
	public static By selectAll  = By.xpath("//label[text()='Select All']");

	/****************************
	 * Button
	 ***********************************************************************************/

	public static By btn_create_New_Alert_On_Customer = By.xpath("//span/img[@alt='Create an Alert on this customer']");
	public static By btn_create_New_Case_On_Customer = By.xpath("//span/img[@alt='Create a new case on customer']");

	public static By btn_create_New_Case_On_Customer1 = By
			.xpath("//*[@id='LBG_CustAccountCasesPersonal_1LBG_EIM_SubjectCaseListAddCase_1_12_spanicon']/img");

	public static By button_Clear = By.id("clear_spanicon");
	public static By button_search = By.xpath("//*[text()='Search']");
	public static By button_View_Full_Details = By.xpath("//*[@alt='View Full Details']");
	public static By button_Back = By.xpath("//*[@id='back']");
	public static By button_addRemoveColumns = By.xpath("//span[text()='+/- Columns']");// span[text()='CDD Risk']
	public static By button_CDDRisk = By.xpath("//span[text()='CDD Risk']");
	public static By button_Customer_category = By.xpath("//span[text()='Customer Category']");
	public static By button_Done              = By.xpath("//button[text()='Done']");
	public static By imgbuttoon_CreateCaseOnSelectedCustomers = By
			.xpath("//*[@id='topButtons-LBG_EIM_ListCustomersMatching']/div[1]/span[1]/ul/li/span|//img[@alt='Create a new case on customer']");
	public static By imgbutton_CreateAlertOnSelectCustomers = By
			.xpath("//a/span/img[@alt='Create Alert on selected customer(s)']");
	public static By imgbuttoon_LinkSelectedCustomersToCurrentCase = By
			.xpath("//span/img[@alt='Link selected customer(s) to the current case']");
	public static By imgbuttoon_LinkSelectedCustomersToCurrentAlert = By.xpath("//img[@alt='Link to Current Alert']|//*[text()='Link to Current Alert']");
	public static By imgbuttoon_LinkSelectedCustomersToExistingCase = By
			.xpath("//span/img[@alt='Link customer(s) to an existing case']");
	public static By plusbutton_Supplementary_Attributes = By
			.xpath("*//a[contains(@id,'OtherCustAttributesPartition')]");
	public static By plusbutton_CDDRisk_Attributes = By.xpath("*//a[contains(@id,'CDDRiskPartition')]");

	/*****************************
	 * Tab
	 *************************************************************************************/
	public static By tab_Search_Cutomer = By.xpath("//li/h3/a[contains(@id,'SearchCustomertab')]");

	/**************************************
	 * Table
	 *************************************************************************/
	public static By tablerow_Customer = By.xpath("//table[contains(@id,'CustomersMatching')]//tbody/tr");
	public static By tablecell_CutomerID = By.xpath("//td[contains(@class,'CUSTOMER_SOURCE_REF_ID')]");
	public static By tablecell_TaxNumber = By.xpath("//td[contains(@class,'TAX_NUMBER')]");
	public static By tablecell_Customer_Segment = By.xpath("//td[contains(@class,'CUSTOMER_SEGMENT')]");
	public static By tablecell_Customer_category = By.xpath("//td[contains(@class,'CUSTOMER_CATEGORY')]");
	public static By tablecell_CDD_Risk = By.xpath("//td[contains(@class,'RISK_SCORE')]");
	public static By tablecell_Nationality_1 = By.xpath("//td[contains(@class,'NATIONALITY_1')]");
	public static By tablecell_Date_Of_Birth = By.xpath("//td[contains(@class,'DATE_OF_BIRTH')]");
	public static By tablecell_Occupation = By.xpath("//td[contains(@class,'OCCUPATION')]");

	// public static By table_column_checkBox
	// =By.xpath("//td[contains(@class,'check')]");
	public static By table_header_Disclosure_NCA_URN = By.xpath("//th[contains(@class,'CustDiscURN')]/a");
	public static By table_CounterPartyName = By
			.xpath("//td[contains(@class,'Counterparty')]/a");
	/***************************************
	 * link
	 **************************************************************************/
	public static By link_Branch_Name = By.xpath("//span[contains(@class,'branchName')]//b");
	public static By link_RelationshipManagerName = By.xpath("//span[contains(@class,'relManager')]//b");
	public static By link_EmployeeFlag = By.xpath("//span[contains(@class,'EmployeeYesNo')]//b");
	public static By link_Content = By.xpath("//*[text()='Content']");
	public static By link_Disclosures = By.xpath("//li[a='Disclosures']/a");
	public static By link_CDD_KYC_Tab = By.xpath("//a[text()='CDD/KYC Risk Factors']");
	/***************************************
	 * Label
	 *************************************************************************/
	public static By label_Sort_Code = By.xpath("//span[contains(@class,'sortCode') and contains(@class,'Right')]");
	public static By label_Org_Unit = By.xpath("//span[contains(@class,'orgUnit') and contains(@class,'Right')]");
	public static By label_CDD_Risk = By.xpath("//span[contains(@class,'CDDRisk') and contains(@class,'Right')]");
	public static By label_Customer_Category = By
			.xpath("//span[contains(@class,'CustomerCategoryDesc') and contains(@class,'Right')]");
	public static By label_Customer_Summary = By
			.xpath("//span[contains(@class,'sumInfo') and contains(@class,'field')]");
	public static By label_PEP = By.xpath("//span[contains(@class,'PEP') and contains(@class,'Right')]");
	public static By label_Sanctioned_status = By
			.xpath("//span[contains(@class,'CustomerSanctioned') and contains(@class,'Right')]");
	public static By label_On_Other_Watch_List = By
			.xpath("//span[contains(@class,'OnWatchList') and contains(@class,'Right')]");
	public static By label_Bankrupt = By.xpath("//span[contains(@class,'Bankrupt') and contains(@class,'Right')]");
	public static By label_Customer_Segment = By
			.xpath("//span[contains(@class,'segment') and contains(@class,'Right')]");
	public static By label_Customer_Association_Date = By.xpath("//input[@name='ACQUISITION_DATE']/..");
	public static By imgbutton_LinkAssocParty_Arrow = By.xpath("//img[@alt='Link another Associated Party']");

	// ----->NCA Author------>Prasanth

	// public static By
	// edit_Input_Number=By.id("EIM_EditPassport_4__EIM_AddPassport_Number_5");
//	public static By edit_ddn_CountryOfIssue=By.id("EIM_EditPassport_4__COUNTRYOFISSUE");
	// public static By
	// Btn_AddPassport_Save=By.id("EIM_AddPassport_2EIM_CreateAssociatedInfoStep2_141_spanicon");

	public static By Btn_AddAddress = By.xpath("//a[@title='Add Address']");
	// public static By Btn_AddAddress_Save=By.xpath("//a[@title='Save']//span");
	public static By btn_Copy = By.xpath("//span[text()='Copy']");
	public static By Button_addPhoneNumber = By
			.xpath("//a[@id='LBG_EIM_AssocInfo_TreeViewEIM_AssocInfo_AddPhoneNoItem_1EIM_AssocInfo_AddInfoItem_17']");
	public static By back_Arrow = By.xpath("//span[@class='ab-icon ab-icon-arrow-left']");
	public static By Subject = By.xpath("//a[text()='Subjects']");
	public static By errorMsg = By.id("ab-notification-description");
	public static By btn_NextPage = By.xpath("//span[@title='Go To Next Page']");
	public static By btn_PassportSave = By.xpath("//div[contains(@id,'Passport')]//a[@title='Save']");
	public static By btn_OtherStandardSave = By.xpath("//div[contains(@id,'OtherSt')]//a[@title='Save']");

	public static By tab_AssociatedInformation = By.xpath("//a[text()='Associated Information']");
	public static By tab_BiographicalSummary = By.xpath("//a[text()='Biographical Summary']");
	public static By Address_treeView = By.xpath("//div[@id='dAddresses']//div//a");

	public static By edit_Save = By.xpath("//div[contains(@id,'AssociatedInformation')]//a[@title='Save']");
	public static By edit_Address = By.xpath("//div[@id='dAddresses']//img");
	public static By edit_line1 = By.xpath("//input[@name='ADDRESSLINE1']");
	public static By edit_Type = By.xpath("//select[@name='ADDRESS_TYPE_CODE']");
	public static By edit_typeSelected = By.xpath("//select[@name='ADDRESS_TYPE_CODE']//option[@selected]");
	public static By edit_CurrentAddressSelected = By.xpath("//select[@name='CURRENTADDRESS']//option[@selected]");
	public static By edit_Delete = By.xpath("//span[text()=\"Delete\"]");
	public static By edit_Email = By.xpath("//div[@id='dEmail Addresses']//img");
	// public static By
	// Email_Save=By.xpath("//div[contains(@id,'NewAssociatedInformationEmail')]//span[text()=\"Save\"]");
	public static By Edit_phone = By.xpath("//div[@id='dPhones']//img");
	public static By Edit_Number = By.xpath(
			"//a[@id='popup_LBG_EIM_AssocInfo_PhoneNodebranch0__LBG_EIM_NODETITLE__LBG_EIM_EditAssociatedInformationPhoneNumber_4']");
	public static By PhoneTreeView = By.xpath("//div[@id='dPhones']//div//a");
	public static By Edit_relatedas = By.xpath(
			"//a[@id='popup_LBG_EIM_CustomerAssociatedCustomersrow0__EIM_CusAssocCus_LinkedAs_1__LBG_EIM_ChangeCustomerToCustomerAssociation']//img[@alt='Related as']");
	public static By Email_treeView = By.xpath("//div[@id='dEmail Addresses']//div//a");
	public static By disclosurestep4 = By.xpath(
			"//td[@data-smt='{collapsed=false, collapsible=false, direction=standard, collapsibleClass=opened_horizontal}'][2]");

	public static By link_Close = By.xpath("//span[@class='cs-icon cs-icon-delete']|//button[@title='Close']");
	public static By link_AddEmail = By.xpath("//span[text()=\"Email Address\"]");
	public static By link_AddOtherStandard = By.xpath("//span[text()='Other (Standard)']");
	public static By link_AddOtherIdentification = By.xpath("//span[text()='Other Identification']");
	public static By link_AddPassport = By.xpath("//a[@title='Add Passport Details']");
	public static By img_AddItem = By.id("LBG_EIM_AssocInfo_TreeViewEIM_AssocInfo_AddInfoItem_11_spanicon");
	public static By img_OtherIdentification = By.xpath("//div[@id='dOther Identification']//img");
	public static By img_EditPassPort = By.xpath("//a[contains(@id,'EditPassport')]");
	public static By list_CustomersName = By.xpath(
			"//table[contains(@id,'LBG_EIM_CaseAssociatedCustomers_interactiveListTable')]//tbody//tr//td[contains(@class,'CUSTOMER_NAME')]");
	public static By tablecell_select_Customer = By
			.xpath("//table[@id='LBG_EIM__SearchCustomer_SearchResult_interactiveListTable']//tbody//tr//td[2]/a");
	public static By treeView_Passport = By.xpath("//div[@id='dPassports']//a");

	public static By input_AddAddress_line1 = By.xpath("//input[@name='ADDRESSLINE1']");
	public static By input_AddAddress_line2 = By.xpath("//input[@name='ADDRESSLINE2']");
	public static By input_AddAddress_line3 = By.xpath("//input[@name='ADDRESSLINE3']");
	public static By input_State = By.xpath("//input[@name='CITY']");
	public static By input_Number = By.xpath("//input[@name='NUMBERID']");
	public static By input_Zip = By.xpath("//input[@name='ZIP']");
	public static By input_From = By.xpath("//input[@name='VALID_FROM']");
	public static By input_To = By.xpath("//input[@name='VALID_TO']");
	public static By input_Email = By.xpath("//input[@name='EMAIL']");
	public static By input_InformationValue = By.xpath("//input[contains(@id,'Value')]");// updated on 24/08/2022
	public static By input_IdNumber = By.xpath("//input[@name='ID_NUMBER']");
	public static By input_IdDetails = By.xpath("//textarea[@name='ID_DETAILS']");
	public static By input_phonenumber = By.xpath("//input[@name='PHONENUMBER']");
	public static By input_ValidFrom = By.xpath("//input[@name='VALID_FROM']");
	public static By input_ValidTo = By.xpath("//input[@name='VALID_TO']");
	public static By input_tradeTimeStamp              =By.xpath("//input[@name='TRADE_TIMESTAMP_FROM']");
	public static By input_tradeTimeStampTo              =By.xpath("//input[@name='TRADE_TIMESTAMP_TO']");
	public static By input_SettlementDate              =By.xpath("//input[@name='SETTLEMENT_DATE_FROM']");
	public static By input_SettlementDateTo              =By.xpath("//input[@name='SETTLEMENT_DATE_TO']");

	public static By dropdown_CountryIssue = By.xpath("//select[@name='COUNTRYOFISSUE']");
	public static By dropdown_Consent = By.xpath("//select[@name='CONSENT']");
	public static By dropdown_AddAddress_Type = By.xpath("//select[@name='ADDRESS_TYPE_CODE']");
	public static By dropdown_CurrentAddress = By.xpath("//select[@name='CURRENTADDRESS']");
	public static By dropdown_CurrentAddressEmail = By.xpath("//select[@name='CURRENT_EMAIL_FLAG']");
	public static By dropdown_EmailType = By.xpath("//select[@name='EMAIL_TYPE']");
	public static By dropdown_InformationType = By.xpath("//select[@name='STYPE']");
	public static By dropdown_IdType = By.xpath("//select[@name='ID_TYPE']");
	public static By edit_ddn_CountryOfIssueSelected = By
			.xpath("//select[contains(@name,'COUNTRY')]//option[@selected='selected']");
	public static By dropdown_Num_perBus = By
			.xpath("//select[@id='LBG_EIM_NewAssociatedInformationPhoneNumber_2__BUSINESSUSE']");
	public static By dropdown_edit_perBus = By
			.xpath("//select[@id='LBG_EIM_EditAssociatedInformationPhoneNumber_4__BUSINESSUSE']");
	public static By dropdown_Edit_NumberType = By.xpath("//select[@name='PHONETYPE']");
	public static By dropdown_relatedas = By
			.xpath("//select[@id='LBG_EIM_ChangeCustomerToCustomerAssociation__RELATED_AS']");
	public static By PersonalorBusiness_Selected = By.xpath("//select[@name='BUSINESSUSE']//option[@selected]");
	public static By Numtype_Selected = By.xpath("//select[@name='PHONETYPE']//option[@selected]");

	public static By label_Nationality = By
			.xpath("//label[text()='Nationality']//parent::span//following-sibling::span//span");

	public static By checkbox_CustomerAll = By.xpath("//label[text()='Select All']");
	public static By Table_cust1 = By.xpath(
			"/html[1]/body[1]/table[1]/tbody[1]/tr[3]/td[1]/div[1]/div[2]/div[1]/div[1]/div[2]/div[1]/form[1]/div[1]/div[4]/table[1]/tbody[1]/tr[1]/td[4]/a[1]");
	public static By Table_cust2 = By.xpath(
			"/html[1]/body[1]/table[1]/tbody[1]/tr[3]/td[1]/div[1]/div[2]/div[1]/div[1]/div[2]/div[1]/form[1]/div[1]/div[4]/table[1]/tbody[1]/tr[2]/td[4]/a[1]");
//Updated on 02/09/2022
	public static By Button_addDrivingLicence = By.xpath("//span[text()='Driving License']");
	public static By btn_cancel = By.xpath("//a[@title='Cancel']");
	public static By dropdown_CountryofIssue = By.xpath("//select[contains(@name,'COUNTRY')]");
	public static By input_DLnumber = By.xpath("//input[@name='NUMBERID']");
	public static By Edit_OtherStd = By.xpath("(//a[contains(@id,'EditOtherStd')]//img)[1]");
	public static By treeView_OtherStd = By.xpath("//div[@id='dOther - Standard']//a");
	public static By Edit_DrivingLicence = By.xpath("//div[@id='dDriving Licenses']//img");
	public static By DLTreeView = By.xpath("//div[@id='dDriving Licenses']//div//a");

	public static By input_VAT_NUMBER = By.xpath("//input[contains(@name,'VAT_NUMBER')]");

	public static By table_column_checkBox = By.xpath("//td[contains(@class,'check')]//label"); // xpath modified by BAE

	public static By tablecell_CutomerName = By.xpath("//td[contains(@class,'CUSTOMER_NAME')]/a");
	public static By edit_Save1 = By.xpath("(//*[text()='Save'])[2]");

	public static By edit_Save2 = By.xpath("(//*[text()='Save'])[3]");
	public static By edit_PhoneSave = By.xpath(
			"//span[contains(@id,'SaveAssociatedInformationPhone')] | //span[contains(@id,'_CreateAssociatedInfoStep2')]");
	public static By dropdown_Nationality = By.xpath("//select[contains(@name,'COUNTRY')]");
	public static By Tab_Entities = By.xpath("//span[text()='Entities']//img");
	public static By Tab_Current_Alerts= By.xpath("//a[text()='Current Alerts']");
	public static By Tab_CBTransaction= By.xpath("//span[text()='CB Transactions']");
	public static By Tab_Alerts= By.xpath("//a[text()='Alerts *']|//a[@id='LBG_AML_CustomerAlerts_Alerts_1tab']");
	public static By Tab_Cases= By.xpath("//a[text()='Cases *']");
	public static By Tab_Trades= By.xpath("//a[text()='Trades']");
	public static By Btn_ExportToCSU= By.xpath("//img[@alt='Export to CSV']");
    public static By Button_MainActionButton=By.xpath("//img[@alt='MainActionButton']");
    public static By btn_CreateAlertOnCustomer=By.xpath("//a[@title='Create an Alert on this customer']");
    
    //Trade List view
    
    public static By filter_TradeTimestampFrom     =By.xpath("//input[@title='Trade Timestamp From'][@placeHolder='from']") ;
    public static By filter_TradeTimestampTo       =By.xpath("//input[@title='Trade Timestamp To'][@placeHolder='to']");
    
	public static By filter_SettlementDateFrom     =By.xpath("//input[@title='Settlement Date From'][@placeHolder='from']");
	public static By filter_SettlementDateTo     =By.xpath("//input[@title='Settlement Date To'][@placeHolder='to']");
	
	public static By table_TradeTimestamp         =By.xpath("//td[@class=' TRADE_TIMESTAMP']");
	public static By table_SettlementDate         =By.xpath("//td[@class=' SETTLEMENT_DATE']");
	
	public static String moveToCustomerFromTableTo =  "//table[contains(@id,'ListCustomersMatching_interactiveListTable')]//tr[1]//td[@clASS=' CUSTOMER_NAME']";
	public static By selectCustomerFromTable =  By.xpath("//table[contains(@id,'ListCustomersMatching_interactiveListTable')]//tr[1]//td[@clASS=' CUSTOMER_NAME']/a");
	public static By subjectTabInCustomerDetail = By.xpath("//a[@id='LBG_EIM_CustAssocSubjectsHeadSubjectstab']");
	public static By counterPartyTabSelect = By.xpath("//a[@id='EIM_CustSubj_SearchCounterpartiestab']");
	public static By enterCounterPartyID = By.xpath("//input[@id='LBG_EIM_CustSubj_SearchCounterparties__LBG_EIM_CustSubj_Counterparty_ID']");
	public static By supplementaryAttribute = By.xpath("//*[@id='LBG_EIM_CustSubj_SupplementaryAttribs' and @title='Expand']");
	public static By selectSupplementaryDropdown = By.name("CS_ORGUNIT_CODE");
	public static By counterPartyErrorText = By.xpath("//*[contains(text(),'System Error! A general error occurred while trying to perform the requested action')]");
	public static String selectCustomerCheckBoxOdd = "(//tr[@role='row' and @class='odd']//*[contains(@class,'check')]//input[@type='checkbox'])[1]";
	public static By createAlertOnSelecteCustomer = By.xpath("//img[contains(@alt,'Create Alert on selected customer')]");
	public static By createAlertOnSelectedCP = By.xpath("//img[contains(@alt,'Create Alert on selected Counterparties')]");
	public static By createAlertOnAP = By.xpath("//img[contains(@alt,'Create Alert on selected Associated Parties')]");
	public static String createAlertIcon = "//img[contains(@alt,'Create Alert on selected customer')]";
	public static By selectCustomerByCheckBoxOdd = By.xpath("(//tr[@role='row' and @class='odd']//*[contains(@class,'check')]//label)[1]");
	public static By getCustomerName = By.xpath("//tr[@role='row' and contains(@class,'selected')]//td[contains(@class,'CUSTOMER_NAME')]");
	public static By getHeaderDetails = By.xpath("//*[contains(@class,'cs-heading-navigation')]//h1");
	public static By getAssPartyName = By.xpath("//tr[@role='row' and contains(@class,'selected')]//td[contains(@class,'ASSOCIATED_PARTY_NAME')]");
	public static String  checkAPlockedState = "(//td[contains(@class,'ASSOCIATED_PARTY_NAME')]//parent::tr//td[contains(@class,' ROW_LOCK')]/img)[X]";
	public static By totalAP = By.xpath("//td[contains(@class,'ASSOCIATED_PARTY_NAME')]//parent::tr//td[contains(@class,' ROW_LOCK')]");
	public static String selectAPByCheckBoxOdd = "(//tr[@role='row' and @class='odd']//*[contains(@class,'check')]//label)[X]";
	public static String createAlertAP = "//img[contains(@alt,'Create Alert on selected Associated Parties')]";
	public static String selectCP = "(//tr[@class='odd']//*[contains(@class,'checkbox')])[1]";
	public static By selectCounterParty = By.xpath("(//tr[@class='odd']//*[contains(@class,'checkbox')])[1]");
	public static By getCPName =  By.xpath("(//tr[@class='odd']//*[contains(@class,'Counterparty')]//span)[1]");
	public static By subjectDropdown = By.xpath("//*[contains(@title,'People and businesses related to the alert')][1]");
	public static By counterParySelect = By.xpath("//*[contains(@id,'AssembleViewAlertInformationLBG')]//*[text()='Counterparties']");
	public static By getCPNameFromTable = By.xpath("//*[contains(@id,'LBG_EIM_AlertCounterpartiesrow')]//td[contains(@class,'AlertCP_iban_acc')]");
	public static By toalAccounts= By.xpath("//td[contains(@class,'ACCOUNT_SOURCE_REF_ID')]//parent::tr[@role='row']//*[@class=' ROW_LOCK']");
	public static String checkAccountLockedState = "(//td[contains(@class,'ACCOUNT_SOURCE_REF_ID')]//parent::tr[@role='row']//*[@class=' ROW_LOCK']/img)[X]";
	public static By getAccRefID = By.xpath("//tr[@role='row' and contains(@class,'selected')]//td[contains(@class,'ACCOUNT_SOURCE_REF_ID')]/a");
	public static By getTrxRefID = By.xpath("//tr[@role='row' and contains(@class,'selected')]//td[contains(@class,'TXN_NUM')]/a");
	public static String createAlertAccID = "//img[contains(@alt,'Create new alert on selected account')]";
	public static By entityDropDown = By.xpath("//*[contains(@id,'AlertDetailsAssembleViewCaseInformation_Entities30_spanicon')]//img//parent::*[text()='Entities']");
	public static By selectAccount = By.xpath("//a[@title='Accounts']");
	public static By selectTrx = By.xpath("//a[@title='Transactions']");
	public static By getAccIDfromTable = By.xpath("//td[contains(@class,'ACCOUNT_SOURCE_REF_ID')]");
	public static By getTrxIDfromTable = By.xpath("//td[contains(@class,'SOURCE_TXN_NUM sorting')]");
	public static By createAlertAccIDIcon = By.xpath("//img[contains(@alt,'Create new alert on selected account')]");
	public static By ValueToDate = By.xpath("(//*[@class='input-group-addon'])[2]//i");
	public static By todayButton = By.xpath("//*[text()='Today']");
	public static By totalTrx = By.xpath("//td[contains(@class,'ROW_LOCK')]//parent::tr[@role='row']");
	public static String checkTrxLockedState = "(//td[contains(@class,'SRC_TXN_NUM')]//parent::tr[@role='row']//*[@class=' ROW_LOCK']/img)[X]";
	public static String createAlertTrx = "//*[contains(@id,'LinkTransactionsWithNewAlert')]/img";
	public static By createAlertTrxIcon = By.xpath("//*[contains(@id,'LinkTransactionsWithNewAlert')]/img");
    public static By trx_value_ToDate = By.name("POSTING_DATE_TO");	
    public static By selectTrxView = By.xpath("(//*[contains(text(),'View:')])[1]");
    public static By selectTrxViewfromDrp = By.xpath("//*[@title='Select Transactions']//*[text()='Transactions']");
    public static By cbTransactionTab = By.xpath("//*[text()='CB Transactions']");
    public static By originToDate = By.name("TXN_DATE_TO");
    public static By coreAttributeCollapsed = By.xpath("//a[contains(@id,'CoreAttr_Static') and contains(@class,'collapsed')]");
    public static By supplementaryAttributeCollapsed = By.xpath("//a[contains(@id,'SupplementaryAttr') and contains(@class,'collapsed')]");
    public static By currencyDropdown = By.xpath("//select[contains(@id,'TransactionsSearch__CURRENCY_ORIG')]");
    public static By searchCBcollapsed = By.xpath("//*[contains(@id,'TransactionsSearch')]//span[contains(@class,'collapsed')]");
	public static By CBsearchErrorMessage = By.xpath("//*[contains(text(),'CBP-10200 - System Error! A general error occurred while trying to perform the requested action')]");
	public static By selectFirstAccount = By.xpath("(//td[contains(@class,'ACCOUNT_SOURCE_REF_ID')])[1]/a");
	public static By selectFirstCP = By.xpath("(//td[contains(@class,'EIM_Counterparty_Name')]/a)[1]");
	public static By AssignTask = By.xpath("//*[text()='Assign']");
	public static By EnterAssignComment = By.name("COMMENT");
	public static By saveComment = By.xpath("//*[text()='Save']");
	public static By selectGroupId = By.xpath("//select[@name='GROUP_ID']");
	public static String getGroupIds = "//select[@name='GROUP_ID']/option";
	public static By searchAssignGroup = By.xpath("//*[text()='Search']");
	public static String selectUserToAssign = "//tr[contains(@id,'Results')]//*[text()='X']";
	public static By expandPeopleAndDates = By.xpath("//*[contains(@id,'PeopleAndDates') and contains(@class,'collapsed')]");
	public static By getAssignedToDtls = By.xpath("//*[@name='ASSIGNED_TO']//parent::*//span");
	public static By getAssignedtoDtlsInTable = By.xpath("//td[contains(@class,'ASSIGNED_TO')]");
	public static By expandCaseManagement = By.xpath("//*[contains(@id,'CaseManagement') and contains(@class,'collapsed')]");
	public static By subjectDropDown = By.xpath("//*[contains(@id,'AssembleViewAlertInformation')]//*[text()='Subjects']");
	public static By OtherAssosiatedParty = By.xpath("//*[contains(@id,'AssembleViewAlertInformation')]//*[text()='Other Associated Parties']");
	public static By linkAssosiatedParty = By.xpath("//*[@title='Link another Associated Party']");
	public static By searchByTaxNumber = By.xpath("//input[contains(@id,'SearchAssocParty_TaxNumber')]");
	public static By linkAP = By.xpath("//td[contains(@class,'ASSOCIATED_PARTY_NAME')]/a");
	public static By entityDropdown = By.xpath("//*[contains(@id,'AssembleViewAlertInformation')]//*[text()='Entities']");
	public static By relatedAlerts = By.xpath("//*[contains(@id,'AssembleViewAlertInformation')]//*[text()='Related Alerts']");
	public static By selectAllAlert = By.xpath("//*[text()='Select All']");
	public static By assignButton = By.xpath("//a[@class='iconbutton left']//*[text()='Assign']");
	public static By selectAlertID = By.xpath("//*[contains(@class,'ALERT_IDENTIFIER')]/a[contains(@title,'Alert Identifier')]");
	public static String moveAlertID = "//*[contains(@class,'ALERT_IDENTIFIER')]/a[contains(@title,'Alert Identifier')]";
	public static String scrollToMatchingAlert = "//input[contains(@id,'checkedRow')]";
	public static By assignSearchAlert = By.xpath("//*[@title='Assign']");
	public static By selectMatchingAlert = By.xpath("//input[contains(@id,'checkedRow')]//parent::td//label");
	public static By errorText = By.xpath("//*[contains(text(),'System Error! A general error occurred while trying to perform the requested action')]");
	public static By pepFlag = By.xpath("//select[@name='PEP_FLAG']");
	public static By sanctionedFlag = By.xpath("//select[@name='SANCTIONED_FLAG']");
	public static By subjectTab=By.xpath("//li/a[text()='Subjects']");
	public static By lockedCustomerMsg=By.xpath("//*[contains(text(),'CFG-80017')]");
	public static String moveToCustomerDetails=  "//table[contains(@id,'ListCustomersMatching_interactiveListTable')]//tr[X]//td[@clASS=' CUSTOMER_NAME']";
	public static String selectCustomerFromTableToDtls =  "//table[contains(@id,'ListCustomersMatching_interactiveListTable')]//tr[X]//td[@clASS=' CUSTOMER_NAME']/a";
	public static By contentTabSelect=By.xpath("//li/a[text()='Content']");
	public static By notesTabSelect=By.xpath("//li/a[text()='Notes']");
	public static By addNewNote=By.xpath("//img[contains(@alt,'Add a New Note')]");
	public static By label_first_row_Note =By.xpath("//textarea[contains(@name,'NOTE')]");
	public static By customerTab=By.xpath("//li/a[text()='Customers']");
	public static By summaryTab=By.xpath("//li/a[text()='Summary']");
	public static By selectCutomer=By.xpath("(//td[contains(@class,'SELECT_CUSTOMER')]/a)[1]");
	public static By linkAnotheCustomer=By.xpath("//img[@alt='Link another Customer']");
	public static By selectCategory=By.xpath("//select[contains(@name,'CUSTOMER_CATEGORY_CODE')]");
	public static By createNewAlertImg=By.xpath("//img[@alt='Create New Alert']");
	public static By customerMainAction=By.xpath("//img[@alt='MainActionButton']");
	public static By createNewAlertFromMain=By.xpath("//*[text()='Link to New Alert']");
	public static By selectCheckBox=By.xpath("(//td[contains(@class,'check')]//label[contains(@for,'checkedRow')])[1]");
	public static By createNewAlertFromSelectedCus=By.xpath("//img[@alt='Create Alert on selected customer(s)']");
	public static By createNewCaseImg=By.xpath("//img[@alt='Create New Case']");
	public static By createNewCaseFromMain=By.xpath("//*[text()='Link to New Case']");
	public static By createNewCaseFromSelectedCus=By.xpath("//img[@alt='Create case on selected customer(s)']");
	public static By alertTab=By.xpath("//a[contains(@id,'LBG_AML_CustomerAlerts')]");
	public static By createAlertOnCustomer=By.xpath("//img[@alt='Create an Alert on this customer']");
	public static By alertTabCP=By.xpath("//a[text()='Alerts']");
	public static By createAlertOnCP=By.xpath("//img[@alt='Create an Alert on this counterparty']");
	public static By createAlertOnAccount=By.xpath("//img[@alt='Create an Alert on this Account']");
	public static By createAlertOnTRX=By.xpath("//img[@alt='Create an Alert on Transaction']");
	public static By caseTabCustomer=By.xpath("//a[contains(text(),'Cases *')]");
	public static By createCaseOnCus=By.xpath("//img[@alt='Create a new case on customer']");
	public static By caseTab=By.xpath("//a[text()='Cases']");
	public static By createCaseAP=By.xpath("//img[@alt='Create a new case on Associated Party']");
	public static By createCaseCP=By.xpath("//img[@alt='Create a new case on counterparty']");
	public static By createCaseAcnt=By.xpath("//img[@alt='Create new case on Account']");
	public static By createCaseTrx=By.xpath("//img[@alt='Create a new Case on this transaction']");
	public static By customerTypeDropDown=By.name("csr.CUSTOMER_TYPE_CODE");
	public static By assignToMeLink=By.xpath("(//a[text()='Assign to me'])[1]");
	public static By relatedAsBubble=By.xpath("//img[@alt='Related As']");
	public static By twelveMonthsTrxTab=By.xpath("//a[contains(text(),'12 Month Counterparty CB Transaction Dashboard')]");
	public static By lockedNotification=By.xpath("//*[contains(text(),'has been locked by user')]");
	
}