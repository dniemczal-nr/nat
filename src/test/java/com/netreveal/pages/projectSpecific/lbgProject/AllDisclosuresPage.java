package com.netreveal.pages.projectSpecific.lbgProject;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.pages.HomePage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;


public class AllDisclosuresPage extends CommonNetRevealPage<HomePage> {

		@FindBy(name = "CASE_NAME")
		public static WebElement input_Case_Name;

		@FindBy(name = "CASE_IDENTIFIER")
		public static WebElement input_Case_ID;

		@FindBy(name = "CREATED_DATE_FROM")
		public static WebElement input_Created_Date_From;

		@FindBy(name = "CREATED_DATE_TO")
		public static WebElement input_Created_Date_To;

		@FindBy(name = "UPDT_DATE_FROM")
		public static WebElement input_Updated_Date_From;

		@FindBy(name = "UPDT_DATE_TO")
		public static WebElement input_Updated_Date_To;

		@FindBy(name = "DISC_KEY_SEARCH")
		public static WebElement input_Disclosure_ID;

		@FindBy(name = "URN")
		public static WebElement input_NCA_URN;

		@FindBy(name = "SUBJECT_NAME")
		public static WebElement input_Subject_Name;

		@FindBy(name = "SUBJECT_ID")
		public static WebElement input_Subject_ID;

		@FindBy(xpath = "//input[@name='VAT_NUMBER']")
		public static WebElement input_Tax_Number;

		@FindBy(name = "TIN_ACCOUNT_KEY_SEARCH")
		public static WebElement input_account_Id;

		@FindBy(name = "DATE_FILED_FROM")
		public static WebElement input_Filed_Between_From;

		@FindBy(name = "DATE_FILED_TO")
		public static WebElement input_Filed_Between_To;

		@FindBy(name = "CREATED_BY")
		public static WebElement input_Created_By;

		@FindBy(name = "LAST_UPDATED_BY")
		public static WebElement input_Actioned_By;

		@FindBy(name = "ASSIGNED_TO_NAME")
		public static WebElement input_Assigned_To;

		// Continue the conversion for the rest of the locators
		// ...

		@FindBy(xpath = "//span[text()='Delete']")
		public static WebElement Button_Delete;

		@FindBy(xpath = "(//span[text()='Delete'])[2]")
		public static WebElement Button_Delete2;

		@FindBy(xpath = "//*[@id='DISC_SearchDiscSuppAttributes_1']")
		public static WebElement plus_btn_SuppAttributes;

		@FindBy(xpath = "//a[contains(@id,'SearchOtherAttributes')]")
		public static WebElement plus_btn_SuppAttributes1;

		@FindBy(xpath = "//img[contains(@src,'plusbottom.gif')]")
		public static WebElement plus_btn_account_folder;

	@FindBy(xpath = "//td[contains(@class,'closed')]//div[contains(@id,'AccTrans')]//a[@class='minMaxButton']")
	public static WebElement expand_btn_Accounts;

	@FindBy(xpath = "//*[text()='Search']")
	public static WebElement buttonSearch;

	public static String keyActionStatus = "//*[text()='X']";

	@FindBy(id = "clear_spanicon")
	public static WebElement button_clear;

	@FindBy(xpath = "//td[contains(@class,'closed')]//div[contains(@id,'ReportingSource')]//a[@class='minMaxButton']")
	public static WebElement expand_btn_Reporting_Source;

	@FindBy(xpath = "//td[contains(@class,'closed')]//div[contains(@id,'RepDetailsAndReason')]//a[@class='minMaxButton']")
	public static WebElement expand_btn_ReportingDetails_Reason;

	// Image Buttons
	@FindBy(xpath = "//img[@alt='Manually Add a new Transaction']")
	public static WebElement imgbutton_Add_Manual_Transaction;

	@FindBy(xpath = "//img[@alt='Export to CSV' or @alt='Export CSV']")
	public static WebElement img_ExportToCSV;

	@FindBy(xpath = "//img[@alt='Add Main Party Manual Account']")
	public static WebElement imgbutton_Add_Account;

	@FindBy(xpath = "//img[@alt='Add Main Party Manual Transaction']")
	public static WebElement imgbutton_Add_Transaction;

	// Dropdowns
	@FindBy(xpath = "//*[@id='LBG_DISC_SearchDisclosuresSearchDisclosures__STATUS_ID']")
	public static WebElement dropdown_Disclosure_Status;

	@FindBy(name = "DOMAIN_ID")
	public static WebElement dropdown_Type_Sub_Type;

	@FindBy(name = "ORGUNIT_CODE")
	public static WebElement dropdown_Org_Unit;

	@FindBy(name = "CONSENT_REQUIRED")
	public static WebElement dropdown_ConsentRequired;

	@FindBy(name = "MAIN_SUBJECT_ID")
	public static WebElement dropdown_MAIN_SUBJECT_ID;

	@FindBy(name = "SUBJECT_STATUS")
	public static WebElement dropdown_Subject_Status;

	@FindBy(name = "ADDRESS_TYPE_CODE")
	public static WebElement dropdown_Address_Type;

	@FindBy(xpath = "//select[@name='ADDRESS_TYPE_CODE']//option")
	public static WebElement dropdown_Address_Type_Option;

	@FindBy(name = "CURRENCY_CODE_ORIG")
	public static WebElement dropdown_Origination_Currency;

	@FindBy(name = "ACCOUNT_ID")
	public static WebElement dropdown_ACCOUNT_ID;

	@FindBy(name = "CREDIT_DEBIT_CODE")
	public static WebElement dropdown_CREDIT_DEBIT_CODE;

	@FindBy(name = "NCA_TXN_TYPE_CODE")
	public static WebElement dropdown_Transaction_Type;

	@FindBy(name = "DISC_REASON")
	public static WebElement dropdown_Disclosure_Reason;

	@FindBy(name = "SORT_CODE")
	public static WebElement dropdown_Branch_SortCode;

	@FindBy(xpath = "//select[@name='OTHER_PARTY_SUBJECT']")
	public static WebElement Dropdown_OtherPartySubject;

	@FindBy(xpath = "//select[@name='PROPERTY_CURRENCY']")
	public static WebElement Dropdown_PropertyCurrency;

	@FindBy(xpath = "//select[@name='LOCATION_TYPE']")
	public static WebElement Dropdown_LocationType;

	@FindBy(xpath = "(//select[@name='COUNTRY'])[2]")
	public static WebElement dropdown_Add_Country;

	@FindBy(xpath = "//select[@name='NCA_TYPE']")
	public static WebElement Dropdown_Type;

	@FindBy(xpath = "//select[@name='CURRENCY_CODE']")
	public static WebElement Dropdown_AccountCurrency;

	@FindBy(xpath = "//select[@name='NCA_FPAYMENT_SENT']")
	public static WebElement Dropdown_ForeignPaymentSent;

	@FindBy(xpath = "//select[@name='NCA_FPAYMENT_RECEIVED']")
	public static WebElement Dropdown_ForeignPaymentReceived;

	@FindBy(xpath = "//select[contains(@name,'COUNTRY')]")
	public static WebElement dropdown_Country;

	@FindBy(xpath = "//select[@name='DISC_TYPE_CODE']")
	public static WebElement dropdown_SAR_Type;

	@FindBy(xpath = "//select[@name='TYPE_OP']")
	public static WebElement Dropdown_Type_OP;

	@FindBy(xpath = "//select[@name='PHONE_TYPE_CODE']")
	public static WebElement dropdown_Number_Type;

	// CSS Dropdown List Options
	@FindBy(xpath = "//li[text()='Arms/Military Goods - XXPBRXX']")
	public static WebElement css_dropdown_option_Arms_Military_Goods;

	@FindBy(xpath = "//li[text()='Benefit Fraud - XXF1XX']")
	public static WebElement css_dropdown_option_Benefit_Fraud;

	@FindBy(xpath = "//li[text()='Bribery and Corruption - XXD9XX']")
	public static WebElement css_dropdown_option_Bribery_And_Corruption;

	@FindBy(xpath = "//li[text()='No codes apply']")
	public static WebElement css_dropdown_option_NoCodes;

	// Disclosure Search Results Table Columns
	@FindBy(xpath = "//td[contains(@class,'Resend')]")
	public static WebElement table_column_resend;

	@FindBy(xpath = "//td[contains(@class,'DISC_KEY')]")
	public static WebElement table_column_Disclosure_ID;

	@FindBy(xpath = "//td[contains(@class,'CREATED_DATE')]")
	public static WebElement table_column_Date_Created;

	@FindBy(xpath = "//td[contains(@class,'CREATED_BY_RESULT')]")
	public static WebElement table_column_Created_By;

	@FindBy(xpath = "//td[contains(@class,'SUBJECT_NAME')]")
	public static WebElement table_column_Subject_Name;

	@FindBy(xpath = "//td[contains(@class,'UPDT_DATE')]")
	public static WebElement table_column_Date_Updated;

	@FindBy(xpath = "//td[contains(@class,'LAST_UPDATED_BY_RESULT')]")
	public static WebElement table_column_Last_Updated_By;

	@FindBy(xpath = "//td[contains(@class,'CASE_IDENTIFIER')]/a")
	public static WebElement table_column_Case_ID;


	@FindBy(xpath = "//td[contains(@class,'CASE_NAME')]")
	public static WebElement table_column_Case_Name;

	@FindBy(xpath = "//td[contains(@class,'STATUS_NAME')]")
	public static WebElement table_column_Disclosure_Status;

	@FindBy(xpath = "//td[contains(@class,'URN')]")
	public static WebElement table_column_NCA_URN;

	@FindBy(xpath = "//td[contains(@class,'ASSIGNED_TO_NAME_RESULT')]")
	public static WebElement table_column_Assigned_To;

	@FindBy(xpath = "//td[contains(@class,'FILING_TYPE')]")
	public static WebElement table_column_Filing_Type;

	@FindBy(xpath = "//td[contains(@class,'DISC_TYPE_CODE')]")
	public static WebElement table_column_SAR_Type;

	@FindBy(xpath = "//td[contains(@class,'ACTION_CODE')]/a")
	public static WebElement table_column_Action;

	@FindBy(xpath = "//td[contains(@class,'ACTION_CODE')]/a[text()='Rework']")
	public static WebElement table_coloumn_ActionRework;

	@FindBy(xpath = "//td[contains(@class,'AuditView')]/a")
	public static WebElement table_column_View;

	@FindBy(xpath = "//td[contains(@class,'PREVIEW_ACTION_CODE')]/a")
	public static WebElement table_column_Preview;

	// Disclosure Pending for Approval Table
	@FindBy(xpath = "//td[contains(@class,'Disclosure') and contains(@class,'ID')]")
	public static WebElement table_cell_DisclsureID;

	@FindBy(xpath = "//td[contains(@class,'cell_LBG_DISC_PenApp_Consents')]")
	public static WebElement table_cell_Consent;

	@FindBy(xpath = "//tr[@id='LBG_DISC_CaseDiscContentrow0']//td[6]//span|//td[@class=' STATUS_NAME']|//td[@class=' STATUS_RESOURCE_KEY']")
	public static WebElement tabel_cell_DisclosureStatus;

	@FindBy(xpath = "//a[text()='Update SAR ID']|//a[text()='Update URN']")
	public static WebElement table_cell_UpdateSARID;

	@FindBy(xpath = "//td[contains(@class,'Action')]")
	public static WebElement table_cell_ActionStatus;

	// Audit Log Table
	@FindBy(xpath = "//td[contains(@class,'Audit')][1]")
	public static WebElement table_cell_Date;

	@FindBy(xpath = "//td[contains(@class,'Audit')][2]")
	public static WebElement table_cell_Action;

		@FindBy(xpath="//td[contains(@class,'AuditLog_PerformedBy')]//span|//td[contains(@class,'AuditPerformedBy')]")
		public By table_cell_PerformedBy;

		@FindBy(xpath="//td[contains(@class,'AuditLog_FromStatus')]|//td[contains(@class,'AuditFromStatus')]")
		public By table_cell_From;

		@FindBy(xpath="//td[contains(@class,'AuditLog_ToStatus')]//span|//td[contains(@class,'AuditToStatus')]//span")
		public By table_cell_To;

		@FindBy(xpath="//td[contains(@class,'AuditLog_Comment')]|//td[contains(@class,'AuditComment')]")
		public By table_cell_Comment;

		@FindBy(xpath="//td[contains(@class,'Audit')][7]//span")
		public By table_cell_Reason;

		//label
		@FindBy(xpath="//span[contains(@class,'MainSubject') and contains(@class,'Right')]")
		public By label_Main_Subject_Name;

		@FindBy(xpath="//span[contains(@class,'Subject_Type') and contains(@class,'Right')]")
		public By label_Subject_Type;

		@FindBy(xpath="//div[contains(@class,'success')]//p")
		public By label_Success_Message;

		@FindBy(xpath="//div[@class='ab-notification success']")
		public static By label_Success_Message1;

		@FindBy(xpath=".//span[contains(@class,'ValidationRequired') and contains(@class,'Right')]")
		public By label_Validation_Required_Flag;

		//link
		@FindBy(xpath="//div[contains(@id,'Subjects')]//a[contains(text(),'(')]")
		public By link_Subjects;

		@FindBy(xpath=".//*[contains(@id,'Addresses')]/div/a")
		public By link_Main_subject_Address;

		@FindBy(xpath="//div[contains(@id,'Other  Customer')]//a")
		public By link_OtherSubject_Address;

		@FindBy(xpath="//div[contains(@id,'Main Subject/Other Information')]//a")
		public By link_Main_subject_Other_Info;

		@FindBy(xpath="//a[contains(text(),'Account :')]")
		public By link_accounts;

		@FindBy(xpath="//div[contains(@id,'Transactions')]")
		public By link_Transactions;

		@FindBy(xpath="//span[a='Report Details']/a")
		public By link_Report_Details;

		@FindBy(xpath="//span[a='Reasons']/a")
		public By link_Reasons;

		@FindBy(xpath="//a[contains(text(),') ***VALIDATE***')]")
		public By link_OtherSubject;

		@FindBy(xpath="//a[contains(text(),'Main Subject')]")
		public By link_Main_subject_Name;

		@FindBy(xpath="//div[contains(@id,'Main Subject/Addresses')]//div//a")
		public By link_MainSubject_Address;

		@FindBy(xpath="//div[contains(@id,'Addresse')]//div//a")
		public By link_Address;

		@FindBy(xpath="//*[text()='Reporting Source']")
		public By link_Reporting_Source;

		@FindBy(xpath="//tr[contains(@id,'LBG_EIM_CaseCorrespondenceAttachedFilerow')]//a[last()]")
		public By link_DownloadRtf;

		@FindBy(xpath="//a[text()=\"Send File\"]")
		public By link_SendFile;

		@FindBy(xpath="//div[@id='LBG_DISC_API_AutoMainPartyTrans']//a")
		public By Link_Step3B;

		@FindBy(xpath="(//div[contains(@id,'Other Information')])[1]//div//a")
		public By link_OtherInformation1;

		@FindBy(xpath="(//div[contains(@id,'Other Information')])[2]//div//a")
		public By link_OtherInformation2;

		@FindBy(xpath="//a[contains(@id,'CriminalTerroristProperty_NodeTitle__LBG_DISC_API_Edit')]//img")
		public By Link_Edit_Terrorist;

		@FindBy(xpath="//a[contains(text(),'***VALIDATE***')]")
		public By Link_validate;

		@FindBy(xpath="(//div[@id='LBG_DISC_API_ManualMainPartyTrans']//div//div//a)[2]")
		public By Link_Edit_MainPartyManualTransaction;

		@FindBy(xpath="(//div[contains(@id,'Other Information')]//a)[1]")
		public By link_DrivingLicence;

		@FindBy(xpath="(//div[contains(@id,'Other Information')]//a)[2]")
		public By link_DrivingLicence2;

		//checkbox
		@FindBy(xpath="//table[contains(@id,'AddAdditionalAccount')]//td/input[@type='checkbox']")
		public By checkbox_Accounts_table;

		@FindBy(xpath="//table[contains(@id,'Add_Transaction')]//td/input[@type='checkbox']")
		public By checkbox_Transactions_table;

		@FindBy(xpath="//input[contains(@id,'ConsentRequiered') and @type='checkbox']")
		public By checkbox_Consent_Required;

		//radio button
		@FindBy(xpath="//input[@value='PoCA2002']")
		public By radio_PoCA2002;

		@FindBy(xpath="//input[@value='Terrorism Act 2000']")
		public By radio_Terrorism_Act_2000;

		@FindBy(xpath="//input[@name='PEP_FLAG'][2]")
		public By radio_IsPEPNo;

		@FindBy(xpath="//input[@name='PEP_FLAG']")
		public By radio_IsPEPYes;

		//error message
		@FindBy(xpath="//p[@id='ab-notification-description']")
		public By errorMsg_Narrative;

		//Disclosure details
		@FindBy(xpath="//table[@id='LBG_DISC_CaseDiscContent_listTable']//tbody//tr//td//span")
		public By Table_Cell_DisclosureId;

		@FindBy(xpath="//td[@class='cell_LBG_DISC_DisclosureID_1']//span|//h1[contains(text(),'EIM:  NCA Disclosures')]")
		public By Get_DisclosureId;

		@FindBy(xpath="//a[text()=\"Attached Files\"]")
		public By tab_AttachedFile;

		@FindBy(xpath="//div[contains(@id,'Main Subject/Other Information')]//div//a[contains(text(),'Car Registration')]")
		public By link_Car;

		@FindBy(xpath="//div[contains(@id,'Main Subject/Other Information')]//div//a[contains(text(),'Pass ID Number')]")
		public By link_PassId;

		@FindBy(xpath="//div[contains(@id,'Main Subject/Other Information')]//div//a[contains(text(),'Website Address')]")
		public By link_WebsiteAddress;

		@FindBy(xpath="//div[contains(@id,'Main Subject/Other Information')]//div//a[contains(text(),'National Health Service Number')]")
		public By link_NHS;

		@FindBy(xpath="//div[contains(@id,'Main Subject/Other Information')]//div//a[contains(text(),'Other')]")
		public By link_Other;

		@FindBy(xpath="(//div[contains(@id,'Other Information')])[2]//div//a[contains(text(),'Car Registration')]")
		public By link_Car1;

		@FindBy(xpath="(//div[contains(@id,'Other Information')])[2]//div//a[contains(text(),'Pass ID Number')]")
		public By link_PassId1;

		@FindBy(xpath="/html[1]/body[1]/table[1]/tbody[1]/tr[2]/td[1]/div[1]/div[2]/div[1]/div[1]/div[2]/table[1]/tbody[1]/tr[1]/td[2]/span[2]/a[1]")
		public By link_reportingSource;

		@FindBy(xpath="//*[text()='Edit']")
		public By link_editDis;

		@FindBy(xpath="//a[text()='Submit Disclosure']")
		public By link_SubmitDisclosure;

		@FindBy(xpath="//a[text()='Manually Submit File']|//a[text()='Manually Send File']")
		public By link_ManuallySubmitFile;

		@FindBy(xpath="(//*[text()='View'])[2]")
		public By Link_view;

		@FindBy(xpath="(//div[contains(@id,'Other Information')])[2]//div//a[contains(text(),'National Health Service Number')]")
		public By link_NHS1;

		@FindBy(xpath="(//div[contains(@id,'Other Information')])[2]//div//a[contains(text(),'Other')]")
		public By link_Other1;

		@FindBy(xpath="//a[text()='Defence Request Details']")
		public By Link_DefenceRequestDetail;

		@FindBy(xpath="//span[text()='N/A - Request Defence or Threshold Variation not equal to DAML/DATF']")
		public By text_DRD;

		@FindBy(xpath="//div[contains(@id,'Main Subject/Other Information')]//a[contains(text(),'Passport Number')]")
		public By link_Passport;

		@FindBy(xpath="(//div[contains(@id,'Other Information')])[2]//a[contains(text(),'Passport Number')]")
		public By link_Passport1;

		@FindBy(xpath="//a[text()='Audit Log']")
		public By link_AuditLog;

		@FindBy(xpath="//a[contains(text(),'Mobile')]|//a[contains(text(),'Fixed')]")
		public By link_Phone;

		@FindBy(xpath="//label[text()='Acquiring']")
		public By checkbox_Acquiring;

		@FindBy(xpath="//label[text()='Insuring']")
		public By checkbox_Insuring;

		@FindBy(xpath="//input[@id='checkbox_LBG_DISC_API_Step4_EditDefenceRequest_DATF__LBG_DISC_API_Funding_NCA']//following-sibling::label[text()='field.LBG_DISC_API_Funding_NCA.caption']")
		public By Checkbox_Funding;

		@FindBy(xpath="//input[contains(@id,'LBG_DISC_API_Arranging_NCA')][2]")
		public By Checkbox_Arranging;

		@FindBy(xpath="//input[contains(@id,'LBG_DISC_API_Arranging_NCA')][@type='checkbox']")
		public By checkbox_Arranging;

		@FindBy(xpath="//label[text()='Select Row']")
		public By checkbox_AdditionalSubject;

		@FindBy(xpath="//label[text()='PoCA2002']")
		public By Checkbox_PoCA2002;

		@FindBy(xpath="//label[text()='Terrorism Act 2000']")
		public By Checkbox_TerrorismAct200;

			@FindBy(xpath = "//input[contains(@name,'FUNDS_TO_OVERSEAS')][1]")
			public static WebElement radio_FundsToOverseasYes;

			@FindBy(xpath = "//input[contains(@name,'FUNDS_TO_OVERSEAS')][2]")
			public static WebElement radio_FundsToOverseasNo;

			@FindBy(xpath = "//input[@name='LEA_INTEREST_FLAG'][1]")
			public static WebElement radio_KnownLEAYes;

			@FindBy(xpath = "//input[@name='LEA_INTEREST_FLAG'][2]")
			public static WebElement radio_KnownLEANo;

			@FindBy(xpath = "//input[@class='ab-value ab-mandatory ab-control  mandatoryFieldBkgColour  radio']")
			public static WebElement radio_isPEP;

			@FindBy(id = "DISC_EditOtherSubjectCorporate__LBG_DISC_API_AliasOfMainSubject__0")
			public static WebElement radio_No_AliasofMain_corp;

			@FindBy(id = "DISC_EditOtherSubjectPersonal__LBG_DISC_API_AliasOfMainSubject__0")
			public static WebElement radio_No_AliasofMain_pers;

			@FindBy(id = "DISC_EditOtherSubjectCorporate__LBG_DISC_API_AliasOfMainSubject__1")
			public static WebElement radio_yes_AliasofMain_corp;

			@FindBy(id = "DISC_EditOtherSubjectPersonal__LBG_DISC_API_AliasOfMainSubject__1")
			public static WebElement radio_yes_AliasOfMain_personal;

			@FindBy(xpath = "//select[@name='NCA_TYPE']//option[@selected]")
			public static WebElement Dropdown_Type_Selected;

			@FindBy(xpath = "//select[@name='GENDER_CODE']//option[@selected]")
			public static WebElement dropdown_GenderSelected;

			@FindBy(xpath = "//select[@name='GENDER_CODE']")
			public static WebElement dropdown_Gender;

			@FindBy(name = "CP_SUBJ_TYPE_UPDATE")
			public static WebElement Dropdown_counterPartyType;

			@FindBy(xpath = "//select[contains(@name,'PEP_TYPE')]")
			public static WebElement dropdown_PEPType;

			@FindBy(xpath = "//select[contains(@name,'PEP_TYPE')]//option")
			public static WebElement dropdown_PEPType_Selected;

			@FindBy(xpath = "//select[@id='LBG_DISC_ReportDetails__REQ_DEF_THSH_VAR']")
			public static WebElement dropdown_RequestDefence;

			@FindBy(xpath = "//select[@name='PHONE_TYPE_CODE']")
			public static WebElement dropdown_NumberType;

			@FindBy(id = "LBG_DISC_EditMainSubjectCorporate__SUBJECT_STATUS")
			public static WebElement dropdown_subStatus;

			@FindBy(xpath = "//select[@name='CURRENT_ADDRESS']")
			public static WebElement dropdown_CurrentAddress;

			@FindBy(xpath = "//select[@name='LEA_INTEREST_LOCATION']")
			public static WebElement dropdown_LEA;

			@FindBy(xpath = "//select[@name='DESTINATION_TYPE']")
			public static WebElement dropdown_DestinationType;

			@FindBy(xpath = "//select[@name='STATUS_ID']")
			public static WebElement dropdown_Status;

			@FindBy(xpath = "//select[@name='STATUS_ID']//option")
			public static WebElement dropdown_statusList;

			@FindBy(xpath = "//select[contains(@name,'CURRENT')]")
			public static WebElement ddn_CurrentAddress;

			@FindBy(xpath = "//select[contains(@name,'PEP_FLAG')]")
			public static WebElement dropdown_PEP;

			@FindBy(xpath = "//select[@name='COUNTRY_CODE']")
			public static WebElement ddn_CountryOfIssue;

			@FindBy(xpath = "//select[@name='COUNTRY_CODE']//option[@selected='selected']")
			public static WebElement ddn_CountryOfIssueSelected;

			@FindBy(xpath = "//select[@name='SUMMARY_REASON']")
			public static WebElement dropdown_SummaryReason;

			@FindBy(xpath = "//select[@name='COUNTRY_CODE']")
			public static WebElement ddn_Nationality;

			@FindBy(xpath = "//select[@name='COUNTRY_CODE_1']")
			public static WebElement ddn_Nationality2;

			@FindBy(xpath = "//select[@name='COUNTRY_CODE_2']")
			public static WebElement ddn_Nationality3;

			@FindBy(xpath = "//select[@name='TYPE_MP']|//select[@name='NCA_TYPE']")
			public static WebElement Dropdown_Type_MP;

			@FindBy(xpath = "//a[text()='Edit']")
			public static WebElement button_Edit;

			@FindBy(xpath = "//span[@id='DISC_PreviewReport_AvailableDISC_ReportPreview1_spanicon']")
			public static WebElement button_Preview;

			@FindBy(xpath = "//*[text()='Cancel']")
			public static WebElement button_Cancel;

			@FindBy(xpath = "//span[text()='Related Reports']//preceding-sibling::*")
			public static WebElement btn_RelatedReports;

			@FindBy(xpath = "//span[text()='Append Glossary Codes']")
			public static WebElement button_AppendGlossaryCodes;

			@FindBy(xpath = "//*[text()='Cancel']")
			public static WebElement Button_Cancel;

			@FindBy(xpath = "//*[text()='Update']")
			public static WebElement Button_Update;

			@FindBy(xpath = "//a[@id='LBG_EIM_AssociatedPartyManualPersonaPEP_EditLBG_EIM_AssociatedPartyPersonaPEPSave10']")
			public static WebElement Save2;

			@FindBy(xpath = "//a[@id='popup_null__EIM_AssocPartyPEP_1__LBG_EIM_AssociatedPartyManualPersonaPEP_Edit']")
			public static WebElement Edit_PEP;

			@FindBy(xpath = "//a[@title='Select Checked Subjects']")
			public static WebElement btn_SelectCheckedSubjects;

			@FindBy(xpath = "//img[@alt='Edit Additional Subject']")
			public static WebElement imgBtn_EditAdditionalSubject;

			@FindBy(xpath = "//a[@title='Go To Next Page']")
			public static WebElement btn_NextPage;

			@FindBy(xpath = "//a[text()='1']")
			public static WebElement btn_Page1;

			@FindBy(id = "LBG_DISC_API_RelatedReports")
			public static WebElement RelatedReport;

			@FindBy(xpath = "//*[text()='Related to Main As']")
			public static WebElement Verify_relatedField;

			@FindBy(xpath = "//input[@id='LBG_DISC_ReportDetails__LBG_DISC_API_RelatedReportID_2']")
			public static WebElement RelatedReportValue20;

			@FindBy(xpath = "//*[contains(text(),'Related Report ')]")
			public static WebElement RelatedReportFields20;

			@FindBy(className = "collapsed")
			public static WebElement Collapsed_ProhibitedActs;

			@FindBy(className = "expanded")
			public static WebElement Expanded_ProhibitedActs;

			@FindBy(xpath = "//p[@id='ab-notification-description']")
			public static WebElement labelErrorMsg;

			@FindBy(xpath = "//label[text()='Count of Other Parties']//parent::span//following-sibling::span//span")
			public static WebElement Label_countOfOtherParties;

			@FindBy(xpath = "//span[contains(@class,'OtherPartySubjectID')]")
			public static WebElement label_otherPartySubjectId;

			@FindBy(xpath = "(//div[@id='LBG_DISC_API_ManualMainPartyAcc']//div//div//div//a)[2]")
			public static WebElement Edit_Step3C_MainPartyManualAccounts;

			@FindBy(xpath = "(//div[@id='LBG_DISC_API_AutoMainPartyAcc']//div//div//a)[2]")
			public static WebElement Edit_Step3A_MainPartyAccounts;

			@FindBy(xpath = "//span[@id='LBG_DISC_API_ManualMainPartyAccLBG_DISC_API_AddManualMainPartyAcc0_spanicon']//img")
			public static WebElement Add_Step3c_MainPartyManualAc;

			@FindBy(xpath = "//*[contains(@class,'icon-arrow-left')]")
			public static WebElement applicationBack_Link;

			// The remaining locators should be converted similarly...

			@FindBy(name = "COMMENT")
			public static WebElement enterComment;

			@FindBy(xpath = "//select[@name='REASON_CODE']")
			public static WebElement selectReviewReason;

			@FindBy(name = "ACTION_DATE_TO")
			public static WebElement actionToDate;

			@FindBy(xpath = "//button[text()='Today']")
			public static WebElement todayBTN;

			@FindBy(xpath = "//*[text()='Search']")
			public static WebElement searchAction;

			// ...

			@FindBy(name = "CUSTOMER_MANAGEMENT_CATEGORY")
			public static WebElement customerManCategory;

			@FindBy(name = "LBG_PENDING_DAYS")
			public static WebElement pendingPeriod;

			@FindBy(xpath = "//img[@alt='Add Criminal/Terrorist Property']")
			public static WebElement addItemsImg;

			@FindBy(xpath = "(//*[contains(@class,'PropertyDescription')]//*[contains(@id,'PropertyDescription')])[1]")
			public static WebElement properyDesc;

			@FindBy(xpath = "//input[contains(@id,'PropertyValue')]")
			public static WebElement propertyValue;

			@FindBy(name = "PROPERTY_CURRENCY")
			public static WebElement properyCurrency;

			@FindBy(name = "LOCATION_TYPE")
			public static WebElement locationType;

			@FindBy(name = "LOCATION_DESCRIPTION")
			public static WebElement locationDes;

			@FindBy(xpath = "//*[text()='Save']")
			public static WebElement saveProperty;

			@FindBy(xpath = "//*[text()='Validate and Save']")
			public static WebElement validateAndSave;

			@FindBy(xpath = "//img[@alt='Queue Size']")
			public static WebElement queueSizeBubble;

			@FindBy(xpath = "//input[@name='QUEUE_SIZE']//parent::*//span")
			public static WebElement getQueueSize;

			@FindBy(xpath = "//button[@title='Close']")
			public static WebElement closeBubble;

			@FindBy(xpath = "//span[text()='Get Next Alert']")
			public static WebElement getNextAlert;

			@FindBy(xpath = "//*[text()='Delete']")
			public static WebElement deleteDisclosure;

			@FindBy(xpath = "//*[text()='Confirm']")
			public static WebElement confirmDisclosure;

			@FindBy(xpath = "(//a[text()='View'])[2]")
			public static WebElement viewDisclosure;

			@FindBy(xpath = "//label[text()='Pending Date']//parent::span//following-sibling::span//span")
			public static WebElement getPendingDate;

			@FindBy(xpath = "//a[text()='Main Party Transaction']")
			public static WebElement mainPartyTrx;

			@FindBy(xpath = "//*[text()='Main Party Account Information']")
			public static WebElement mainAcntInfo;

			@FindBy(xpath = "//*[text()='Other Party Account Information']")
			public static WebElement otherPartyAcntInfo;

			@FindBy(xpath = "//input[@name='TXN_AMOUNT_ORIG']")
			public static WebElement enterOriginalAmount;

			@FindBy(xpath = "//*[@id='ab-notification-description']")
			public static WebElement getNotification;

			@FindBy(xpath = "//img[@alt='Add Main Party Manual Transaction']")
			public static WebElement addManualTrx;

			@FindBy(xpath = "//select[@name='CURRENCY_CODE_ORIG']")
			public static WebElement currencyCode;

			@FindBy(xpath = "//input[@name='POSTING_DATETIME']")
			public static WebElement postingDate;

			@FindBy(xpath = "//button[text()='Now']")
			public static WebElement postingDateNow;

			@FindBy(xpath = "//select[@name='NCA_TXN_TYPE_CODE']")
			public static WebElement selectTyepCode;

			@FindBy(xpath = "//select[@name='OTHER_PARTY_SUBJECT']")
			public static WebElement otherPartySub;

			@FindBy(xpath = "//select[@name='CREDIT_DEBIT_CODE']")
			public static WebElement credtiDebit;

			@FindBy(xpath = "//a[text()='Main Party Manual Transaction']")
			public static WebElement mainPartyManualTrx;

			@FindBy(xpath = "//*[text()='Delete']")
			public static WebElement delDisclosureBTN;

			@FindBy(xpath = "//a[@title='Confirm Delete Disclosure']")
			public static WebElement confirmDelete;

			@FindBy(xpath = "(//a[text()='View'])[1]")
			public static WebElement viewHyperLink;

			@FindBy(xpath = "//a[@title='Preview']")
			public static WebElement previewButton;

			@FindBy(xpath = "//span[contains(@class,'icon-arrow-left')]")
			public static WebElement backNavigation;

			@FindBy(xpath = "(//td[@class=' CASE_IDENTIFIER']/a)[1]")
			public static WebElement caseIDLink;

			@FindBy(xpath = "(//td[contains(@class,'DiscViewPreview')]//a[text()='View'])[1]")
			public static WebElement viewDisHyperLink;

			@FindBy(xpath = "(//td[contains(@class,'CaseAttachedFile_DocumentName')]//a[2])[1]")
			public static WebElement downloadDocLink;

			@FindBy(xpath = "//a//*[text()='Mass Validate Subject']")
			public static WebElement massValidateSub;

			@FindBy(xpath = "//a[text()='Rework']")
			public static WebElement reworkBTN;

			@FindBy(xpath = "//a//*[text()='Send for Approval']")
			public static WebElement sendForApproval;

			@FindBy(xpath = "//label[text()='Further Information']")
			public static WebElement furtherInformationLabel;

			@FindBy(xpath = "//textarea[contains(@id,'Further_Information')]")
			public static WebElement getFurtherInformation;

			@FindBy(xpath = "//span[text()='Note: Prepopulated Information above has been added to ensure the uniqueness of the records submitted to NCA. If this is removed or overwritten, please provide sufficient commentary to ensure the uniqueness of transaction records, else the disclosure might be rejected.']")
			public static WebElement mainPartyTrxNoteOne;

}