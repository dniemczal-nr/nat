package com.netreveal.pages.projectSpecific.lbgProject;

import org.openqa.selenium.By;

public class AllDisclosuresPage {

	//input
	public static By input_Case_Name		=By.name("CASE_NAME");
	public static By input_Case_ID			=By.name("CASE_IDENTIFIER");
	public static By input_Created_Date_From=By.name("CREATED_DATE_FROM");
	public static By input_Created_Date_To	=By.name("CREATED_DATE_TO");
	public static By input_Updated_Date_From=By.name("UPDT_DATE_FROM");
	public static By input_Updated_Date_To	=By.name("UPDT_DATE_TO");
	public static By input_Disclosure_ID	=By.name("DISC_KEY_SEARCH");
	public static By input_NCA_URN			=By.name("URN");
	public static By input_Subject_Name		=By.name("SUBJECT_NAME");
	public static By input_Subject_ID		=By.name("SUBJECT_ID");
	public static By input_Tax_Number		=By.xpath("//input[@name='VAT_NUMBER']");
	public static By input_account_Id 		=By.name("TIN_ACCOUNT_KEY_SEARCH");
	public static By input_Filed_Between_From=By.name("DATE_FILED_FROM");
	public static By input_Filed_Between_To	 =By.name("DATE_FILED_TO");
	public static By input_Created_By		 =By.name("CREATED_BY");
	public static By input_Actioned_By		 =By.name("LAST_UPDATED_BY");
	public static By input_Assigned_To		 =By.name("ASSIGNED_TO_NAME");
	//public static By input_Bank_Sort_Code	 =By.xpath("//input[@value='Start typing to filter options']");
	public static By input_Information_Value =By.name("INFO_TYPE_VALUE");
	public static By input_Number			 =By.xpath("//input[@name='PHONE_NUMBER']");
	public static By input_Closed_On		=By.name("DATE_CLOSED");
	public static By input_Original_Amount	=By.name("TXN_AMOUNT_ORIG");
	//public static By input_Glossary_of_Terms=By.xpath("//input[@value='Click to Select an Option']");
	public static By input_Glossary_of_Terms=By.xpath("//input[@value='Start typing to filter options']"); // xpath modified by BAE
	public static By input_Surname	=By.name("LAST_NAME");
	public static By input_Forename_1	=By.name("FIRST_NAME");
	public static By input_Company_Name	=By.name("COMPANY_NAME");
	public static By input_FurtherInformation = By.xpath("//*[contains(@id,'Further')]|//textarea[@name='COMMENTS']");
	public static By input_Postal_Code	=By.xpath("//input[@name='POSTAL_CODE']"); //new xpath added by BAE
	public static By Input_Activity_Description       =By.name("ACTIVITY_DESCRIPTION");//13-01
	public static By Input_Activity_Value             =By.name("ACTIVITY_VALUE");//13-01
	public static By input_InformationValue           =By.xpath("//input[@name='INFO_TYPE_VALUE']");
	public static By input_RelatedReportId1           =By.xpath("//input[@id='LBG_DISC_ReportDetails__LBG_DISC_API_RelatedReportID_1']");
	public static By input_RelatedReportId2           =By.xpath("//input[@id='LBG_DISC_ReportDetails__LBG_DISC_API_RelatedReportID_2']");
	public static By input_RelatedReportId3           =By.xpath("//input[@id='LBG_DISC_ReportDetails__LBG_DISC_API_RelatedReportID_3']");
	public static By input_AddressLine1              =By.xpath("//input[@name='ADDRESS_LINE1'] |//input[@name='ADDRESS_LINE_1']");
	public static By input_AddressLine2              =By.xpath("//input[@name='ADDRESS_LINE2'] |//input[@name='ADDRESS_LINE_2']");
	public static By input_AddressLine3              =By.xpath("//input[@name='ADDRESS_LINE3'] |//input[@name='ADDRESS_LINE_3']");
	public static By input_City                      =By.xpath("//input[@name='CITY_TOWN_COUNTY']");
	public static By input_Zip                       =By.xpath("//input[contains(@name,'POSTAL_CODE')]");
	public static By input_FinancialInstitution       =By.xpath("//input[@name='FINANCIAL_INSTITUTION_NAME']");
	public static By input_ACCOUNT_NAME               =By.xpath("//input[@name='ACCOUNT_NAME']");
	public static By input_ACCOUNT_NUMBER             =By.xpath("//input[@name='ACCOUNT_NUMBER']");
	public static By input_SORT_CODE                  =By.xpath("//input[@name='SORT_CODE']");
	public static By input_IBAN                       =By.xpath("//input[@name='IBAN']");
	public static By input_BIC                              =By.xpath("//input[@name='BIC']");
	public static By input_BUILDING_SOCIETY_ROLL_NUM         =By.xpath("//input[@name='BUILDING_SOCIETY_ROLL_NUM']");
	public static By input_CUSTOMER_RFERENCE_NUM         =By.xpath("//input[@name='CUSTOMER_RFERENCE_NUM']");
	public static By input_OTHER_ACCOUNT_REF        =By.xpath("//input[@name='OTHER_ACCOUNT_REF']");
	public static By input_CRYPTO_ASSET_LOCATION         =By.xpath("//textarea[@name='CRYPTO_ASSET_LOCATION']");
	public static By input_DESTINATION_DESCRIPTION         =By.xpath("//textarea[@name='DESTINATION_DESCRIPTION']");
	public static By Input_postalCode               =By.id("LBG_DISC_EditAddressDetails_NCA__LBG_DISC_PostalCode_NCA");
	public static By input_FirstName                =By.xpath("//input[@name='FIRST_NAME']");
	public static By input_surName                  =By.xpath("//input[@name='LAST_NAME']");
    public static By input_PerformedBetweenTo       =By.xpath("//input[@name='LOGTIMESTAMP_TO']");
    public static By input_AccountName= By.xpath("//input[@name='ACCOUNT_NAME']");
	public static By input_AccountNumber= By.xpath("//input[@name='ACCOUNT_NUMBER']");
	public static By input_FinancialInstituationName= By.xpath("//input[@name='HOLDING_BANK_NAME']");
	public static By input_SortCode= By.xpath("//input[@name='BRANCH_SORT_CODE']");
	public static By input_CustomerRefNum= By.xpath("//input[@name='NCA_CUSTOMER_REFERENCE_NUMBER']");
	public static By input_BuildngSocietyRollNum= By.xpath("//input[@name='NCA_BUILDING_SOCIETY_ROLL_NUM']");
	public static By input_IBAN1= By.xpath("//input[@name='IBAN']");
	public static By input_BIC1= By.xpath("//input[@name='NCA_BIC']");
	public static By input_OtherAcRef= By.xpath("//input[@name='NCA_OTHER_ACC_REF']");
	public static By input_CryptoWalletAddress= By.xpath("//input[@name='NCA_CRYPTO_WALLET_ADDRESS']");
	public static By input_CryptoCoin= By.xpath("//input[@name='NCA_CRYPTO_COIN']");	
	public static By input_AccountBalance= By.xpath("//input[@name='ACCOUNT_BALANCE']");
	public static By input_BalanceDateTime= By.xpath("//input[@name='NCA_BALANCE_DATETIME']");
	public static By input_OpenedOn= By.xpath("//input[@name='DATE_OPENED']");
	public static By input_ClosedOn= By.xpath("//input[@name='DATE_CLOSED']");
	public static By input_CreditTurnover= By.xpath("//input[@name='CR_TURNOVER']");
	public static By input_DebitTurnover= By.xpath("//input[@name='DR_TURNOVER']");
	public static By input_3A_CreditTurnover= By.xpath("//input[@name='CREDIT_TURNOVER']");
	public static By input_3A_DebitTurnover= By.xpath("//input[@name='DEBIT_TURNOVER']");
	public static By input_TurnoverPeriod= By.xpath("//input[@name='TURNOVER_PERIOD']");
	public static By input_TurnoverSuspicion= By.xpath("//textarea[@name='NCA_TURNOVER_SUSPICION']");
	public static By input_Bank_Sort_Code	 =By.xpath("//input[contains(@value,'option')]"); //xpath modified by BAE
	public static By input_IPv4_Address=By.xpath("//input[@name='IPV4_ADDRESS']");
	public static By input_IPv6_Address=By.xpath("//input[@name='IPV6_ADDRESS']");
	public static By input_IP_DateTime=By.xpath("//input[@name='IP_DATE_TIME']");
    public static By Input_PropertyDescription = By.xpath("//textarea[contains(@id,'PropertyDescription')]");
	public static By Input_PropertyValue = By.xpath("//input[contains(@id,'PropertyValue')]");
	public static By Input_LocationDescription = By.xpath("//textarea[contains(@id,'PropertyDescription_Location')]");
	public static By input_Add_AddressLine1 = By.xpath("(//input[@name='ADDRESS_LINE_1'])[2]");
	public static By input_Add_AddressLine2 = By.xpath("(//input[@name='ADDRESS_LINE_2'])[2]");
	public static By input_Add_AddressLine3 = By.xpath("(//input[@name='ADDRESS_LINE_3'])[2]");
	public static By input_Add_City = By.xpath("(//input[@name='CITY_TOWN_COUNTY'])[2]");
	public static By input_Add_Zip = By.xpath("(//input[@name='ZIP_POSTAL_CODE'])[2]");
	public static By input_Add_FinancialInstitution = By.xpath("(//input[@name='FINANCIAL_INSTITUTION_NAME'])[2]");
	public static By input_Add_ACCOUNT_NAME = By.xpath("(//input[@name='ACCOUNT_NAME'])[2]");
	public static By input_Add_ACCOUNT_NUMBER = By.xpath("(//input[@name='ACCOUNT_NUMBER'])[2]");
	public static By input_Add_SORT_CODE = By.xpath("(//input[@name='SORT_CODE'])[2]");
	public static By input_Add_IBAN = By.xpath("(//input[@name='IBAN'])[2]");
	public static By input_Add_BIC = By.xpath("(//input[@name='BIC'])[2]");
	public static By input_Add_BUILDING_SOCIETY_ROLL_NUM = By.xpath("(//input[@name='BUILDING_SOCIETY_ROLL_NUM'])[2]");
	public static By input_Add_CUSTOMER_RFERENCE_NUM = By.xpath("(//input[@name='CUSTOMER_RFERENCE_NUM'])[2]");
	public static By input_Add_OTHER_ACCOUNT_REF = By.xpath("(//input[@name='OTHER_ACCOUNT_REF'])[2]");
	public static By input_Add_CRYPTO_ASSET_LOCATION = By.xpath("(//textarea[@name='CRYPTO_ASSET_LOCATION'])[2]");

	public static By input_PaymentCardNumber = By.xpath("//input[@name='PAYMENT_CARD_NR']");
	public static By input_ISIN= By.xpath("//input[@name='ISIN']");
	public static By input_ISINExchange= By.xpath("//input[@name='ISIN_EXCHANGE']");
	public static By input_AccountName_MP= By.xpath("//input[@name='ACC_NAME_MP']");
	public static By input_AccountNumber_MP= By.xpath("//input[@name='ACC_NUMBER_MP']");
	public static By input_FinancialInstituationName_MP= By.xpath("//input[@name='FIN_INSTITUTION_MP']");
	public static By input_SortCode_MP= By.xpath("//input[@name='SORT_CODE_MP']");
	public static By input_CustomerRefNum_MP= By.xpath("//input[@name='CUSTOMER_REF_NUM_MP']");
	public static By input_BuildngSocietyRollNum_MP= By.xpath("//input[@name='BUILDING_SOCIETY_NR_MP']");
	public static By input_IBAN_MP= By.xpath("//input[@name='IBAN_MP']");
	public static By input_BIC_MP= By.xpath("//input[@name='BIC_MP']");
	public static By input_OtherAcRef_MP= By.xpath("//input[@name='OTHER_ACC_REF_MP']");
	public static By input_CryptoWalletAddress_MP= By.xpath("//input[@name='CRYPTO_WALLET_ADDRESS_MP']");
	public static By input_CryptoCoin_MP= By.xpath("//input[@name='CRYPTO_COIN_MP']");
	public static By input_AccountName_OP= By.xpath("//input[@name='ACC_NAME_OP']");
	public static By input_AccountNumber_OP= By.xpath("//input[@name='ACC_NUMBER_OP']");
	public static By input_FinancialInstituationName_OP= By.xpath("//input[@name='FIN_INSTITUTION_OP']");
	public static By input_SortCode_OP= By.xpath("//input[@name='SORT_CODE_OP']");
	public static By input_CustomerRefNum_OP= By.xpath("//input[@name='CUSTOMER_REF_NUM_OP']");
	public static By input_BuildngSocietyRollNum_OP= By.xpath("//input[@name='BUILDING_SOCIETY_NR_OP']");
	public static By input_IBAN_OP= By.xpath("//input[@name='IBAN_OP']");
	public static By input_BIC_OP= By.xpath("//input[@name='BIC_OP']");
	public static By input_OtherAcRef_OP= By.xpath("//input[@name='OTHER_ACC_REF_OP']");
	public static By input_CryptoWalletAddress_OP= By.xpath("//input[@name='CRYPTO_WALLET_ADDRESS_OP']");
	public static By input_CryptoCoin_OP= By.xpath("//input[@name='CRYPTO_COIN_OP']");
    public static By input_Transaction_Date	=By.xpath("//input[contains(@name,'POSTING_DATE')]");


	//text area
	public static By textarea_Narrative=By.name("NARRATIVE");
	public static By textarea_Comment	=By.name("COMMENT");
	public static By textarea_FurtherInformation=By.xpath("//textarea[contains(@id,'Further_Info')]");

	//button
	public static By btn_delete                                   =By.xpath("//span[contains(@id,'ReportDelete')]");
	public static By btn_confirm_delete                           =By.xpath("//span[text()='Confirm']");
	public static By button_AppendGlossaryCodesAndCaseNarrative		=By.xpath("//span[text()='Append Glossary Codes and Case Narrative']");
	public static By button_clear		=By.id("clear_spanicon");
	public static By button_Search		=By.xpath("//*[text()='Search']");
	public static By button_Confirm		=By.id("Confirm_spanicon");
	public static By button_Send_For_Approval=By.xpath("//span[text()='Send for Approval']");
	public static By button_Disabled_Send_For_Aprroval=By.xpath("//a[contains(@class,'disabled')]/span[text()='Send for Approval']");
	public static By button_Approve		=By.xpath("//span[text()='Approve']|//span[text()='Send for Approval']");
	public static By button_Rework		=By.xpath("//span[text()='Rework']");
	public static By button_Reject		=By.xpath("//span[text()='Reject']");
	//public static By btn_Validate_And_Save	=By.xpath("//*[@title='Validate Reporting Source']");
//	public static By btn_Validate_And_Save	=By.xpath("//*[text()='Validate and Save']"); //xpath modified by BAE
	public static By btn_Validate_And_Save1	=By.xpath("//*[@title='Validate and Save']");
	public static By button_Select_Checked_Accounts=By.xpath("//a[span='Select Checked Accounts']");
	public static By button_Select_Checked_Transactions=By.xpath("//a[span='Select Checked Transactions']");
	public static By button_Save			=By.xpath("//span[text()='Save']");
	public static By button_Massvalidate_Subject			=By.xpath("//span[text()='Mass Validate Subject']");
	public static By Button_CalculateTurnover=By.xpath("//span[text()='Calculate Turnover']");
	public static By Button_3D_AddManualMainPartyTrans=By.xpath("//span[contains(@id,'AddManualMainPartyTrans0_spanicon')]//img");
	public static By Button_Edit_Delete=By.xpath("//span[contains(@id,'EditCriminalTerroristProperty_Delete')]");
	public static By Button_Hint = By.xpath("//span[contains(@id,'Hint')]//img");
	public static By Button_Close = By.xpath("//button[@title='Close']//span");
	public static By Button_AddCriminalTerroristProperty = By.xpath("//span[contains(@id,'AddCriminalTerroristProperty')]//img");
    public static By Button_SaveAddCriminalTerroristProperty                           =By.xpath("//span[text()='Save and Add Criminal/Terrorist Property']");
    public static By Button_AddManualMainPartyTrans=By.xpath("//span[contains(@id,'AddManualMainPartyTrans0_spanicon')]//img");
	public static By btn_Validate_And_Save = By.xpath("//span[contains(text(),'Save')]"); // xpath modified by BAE
	public static By btn_DeleteAddress                 =By.xpath("//a[@title='Delete Address']"); 
	public static By btn_Today             =By.xpath("//button[text()='Today']");
	public static By Button_Delete=By.xpath("//span[text()='Delete']");
	public static By Button_Delete2=By.xpath("(//span[text()='Delete'])[2]");
	
	//plus or minus button
	public static By plus_btn_SuppAttributes  =By.xpath("//*[@id='DISC_SearchDiscSuppAttributes_1']");
	public static By plus_btn_SuppAttributes1  =By.xpath("//a[contains(@id,'SearchOtherAttributes')]");

	public static By plus_btn_account_folder=By.xpath("//img[contains(@src,'plusbottom.gif')]");
	public static By expand_btn_Subject		  =By.xpath("//td[contains(@class,'closed')]//div[contains(@id,'RepSubjects')]//a[@class='minMaxButton']");
	public static By expand_btn_Accounts	  =By.xpath("//td[contains(@class,'closed')]//div[contains(@id,'AccTrans')]//a[@class='minMaxButton']");
	public static By expand_btn_Reporting_Source=By.xpath("//td[contains(@class,'closed')]//div[contains(@id,'ReportingSource')]//a[@class='minMaxButton']");
	//public static By expand_btn_ReportingDetails_Reason=By.xpath("//*[@id='outerSectionLBG_DISC_RepDetailsAndReason']/div[1]/span");
	public static By expand_btn_ReportingDetails_Reason=By.xpath("//td[contains(@class,'closed')]//div[contains(@id,'RepDetailsAndReason')]//a[@class='minMaxButton']"); //xpath modified by BAE
	//img buttom
	public static By imgbutton_Add_Manual_Transaction	=By.xpath("//img[@alt='Manually Add a new Transaction']");
    public static By img_ExportToCSV                   =By.xpath("//img[@alt='Export to CSV' or @alt='Export CSV']");
    public static By imgbutton_Add_Account		=By.xpath("//img[@alt='Add Main Party Manual Account']");
    public static By imgbutton_Add_Transaction	=By.xpath("//img[@alt='Add Main Party Manual Transaction']");

	//Dropdown
	public static By dropdown_Disclosure_Status=By.xpath("//*[@id=\'LBG_DISC_SearchDisclosuresSearchDisclosures__STATUS_ID']");
	public static By dropdown_Type_Sub_Type		=By.name("DOMAIN_ID");
	public static By dropdown_Org_Unit			=By.name("ORGUNIT_CODE");
	public static By dropdown_ConsentRequired	=By.name("CONSENT_REQUIRED");
	//public static By dropdown_Sort_code_Value	=By.xpath("//div[contains(@id,'BranchName')]//a/span");
	public static By dropdown_MAIN_SUBJECT_ID	=By.name("MAIN_SUBJECT_ID");
	public static By dropdown_Subject_Status	=By.name("SUBJECT_STATUS");
	public static By dropdown_Address_Type		=By.name("ADDRESS_TYPE_CODE");
	public static By dropdown_Address_Type_Option=By.xpath("//select[@name='ADDRESS_TYPE_CODE']//option");
	public static By dropdown_Origination_Currency=By.name("CURRENCY_CODE_ORIG");
	public static By dropdown_ACCOUNT_ID		 =By.name("ACCOUNT_ID");
	public static By dropdown_CREDIT_DEBIT_CODE  =By.name("CREDIT_DEBIT_CODE");
	public static By dropdown_Transaction_Type  =By.name("NCA_TXN_TYPE_CODE");
	public static By dropdown_Disclosure_Reason=By.name("DISC_REASON");
	public static By dropdown_Branch_SortCode=By.name("SORT_CODE");
	public static By Dropdown_OtherPartySubject=By.xpath("//select[@name='OTHER_PARTY_SUBJECT']");
	public static By Dropdown_PropertyCurrency = By.xpath("//select[@name='PROPERTY_CURRENCY']");
	public static By Dropdown_LocationType = By.xpath("//select[@name='LOCATION_TYPE']");
	public static By dropdown_Add_Country = By.xpath("(//select[@name='COUNTRY'])[2]");
	public static By Dropdown_Type= By.xpath("//select[@name='NCA_TYPE']");
	public static By Dropdown_AccountCurrency= By.xpath("//select[@name='CURRENCY_CODE']");
	public static By Dropdown_ForeignPaymentSent= By.xpath("//select[@name='NCA_FPAYMENT_SENT']");
	public static By Dropdown_ForeignPaymentReceived= By.xpath("//select[@name='NCA_FPAYMENT_RECEIVED']");
	public static By dropdown_Country                   =By.xpath("//select[contains(@name,'COUNTRY')]");
	public static By dropdown_SAR_Type			=By.xpath("//select[@name='DISC_TYPE_CODE']");
	public static By Dropdown_Type_OP= By.xpath("//select[@name='TYPE_OP']");
	public static By dropdown_Number_Type=By.xpath("//select[@name='PHONE_TYPE_CODE']"); //new xpath added by BAE
	
	
	//css dropdown list options
	public static By css_dropdown_option_Arms_Military_Goods=By.xpath("//li[text()='Arms/Military Goods - XXPBRXX']");
	public static By css_dropdown_option_Benefit_Fraud=By.xpath("//li[text()='Benefit Fraud - XXF1XX']");
	public static By css_dropdown_option_Bribery_And_Corruption=By.xpath("//li[text()='Bribery and Corruption - XXD9XX']");
	public static By css_dropdown_option_NoCodes=By.xpath("//li[text()='No codes apply']");



	//Disclosure search results table columns
	public static By table_column_resend            =By.xpath("//td[contains(@class,'Resend')]");
	public static By table_column_Disclosure_ID		=By.xpath("//td[contains(@class,'DISC_KEY')]");
	public static By table_column_Date_Created		=By.xpath("//td[contains(@class,'CREATED_DATE')]");
	public static By table_column_Created_By		=By.xpath("//td[contains(@class,'CREATED_BY_RESULT')]");
	public static By table_column_Subject_Name		=By.xpath("//td[contains(@class,'SUBJECT_NAME')]");
	public static By table_column_Date_Updated		=By.xpath("//td[contains(@class,'UPDT_DATE')]");
	public static By table_column_Last_Updated_By	=By.xpath("//td[contains(@class,'LAST_UPDATED_BY_RESULT')]");
	public static By table_column_Case_ID			=By.xpath("//td[contains(@class,'CASE_IDENTIFIER')]/a");
	public static By table_column_Case_Name			=By.xpath("//td[contains(@class,'CASE_NAME')]");
	public static By table_column_Disclosure_Status	=By.xpath("//td[contains(@class,'STATUS_NAME')]");
	public static By table_column_NCA_URN			=By.xpath("//td[contains(@class,'URN')]");
	public static By table_column_Assigned_To		=By.xpath("//td[contains(@class,'ASSIGNED_TO_NAME_RESULT')]");
	public static By table_column_Filing_Type		=By.xpath("//td[contains(@class,'FILING_TYPE')]");
	public static By table_column_SAR_Type			=By.xpath("//td[contains(@class,'DISC_TYPE_CODE')]");
	public static By table_column_Action			=By.xpath("//td[contains(@class,'ACTION_CODE')]/a");
	public static By table_coloumn_ActionRework    =By.xpath("//td[contains(@class,'ACTION_CODE')]/a[text()='Rework']");
	public static By table_column_View				=By.xpath("//td[contains(@class,'AuditView')]/a");
	public static By table_column_Preview			=By.xpath("//td[contains(@class,'PREVIEW_ACTION_CODE')]/a");
	//Disclsure Peding for approval Table
	public static By table_cell_DisclsureID			=By.xpath("//td[contains(@class,'Disclosure') and contains(@class,'ID')]");
	public static By table_cell_Consent   		    =By.xpath("//td[contains(@class,'cell_LBG_DISC_PenApp_Consents')]");
	public static By tabel_cell_DisclosureStatus    =By.xpath("//tr[@id='LBG_DISC_CaseDiscContentrow0']//td[6]//span|//td[@class=' STATUS_NAME']|//td[@class=' STATUS_RESOURCE_KEY']");
    public static By table_cell_UpdateSARID         =By.xpath("//a[text()='Update SAR ID']|//a[text()='Update URN']");
    public static By table_cell_ActionStatus              =By.xpath("//td[contains(@class,'Action')]");

	//Audit Log Table

	public static By table_cell_Date              =By.xpath("//td[contains(@class,'Audit')][1]");
	public static By table_cell_Action            =By.xpath("//td[contains(@class,'Audit')][2]");
	public static By table_cell_PerformedBy        =By.xpath("//td[contains(@class,'AuditLog_PerformedBy')]//span|//td[contains(@class,'AuditPerformedBy')]");
	public static By table_cell_From              =By.xpath("//td[contains(@class,'AuditLog_FromStatus')]|//td[contains(@class,'AuditFromStatus')]");
	public static By table_cell_To                =By.xpath("//td[contains(@class,'AuditLog_ToStatus')]//span|//td[contains(@class,'AuditToStatus')]//span");
	public static By table_cell_Comment            =By.xpath("//td[contains(@class,'AuditLog_Comment')]|//td[contains(@class,'AuditComment')]");
	public static By table_cell_Reason             =By.xpath("//td[contains(@class,'Audit')][7]//span");

	//label

	public static By label_Main_Subject_Name		=By.xpath("//span[contains(@class,'MainSubject') and contains(@class,'Right')]");
	public static By label_Subject_Type				=By.xpath("//span[contains(@class,'Subject_Type') and contains(@class,'Right')]");
	public static By label_Success_Message			=By.xpath("//div[contains(@class,'success')]//p");
	public static By label_Success_Message1			=By.xpath("//div[@class='ab-notification success']");
	public static By label_Validation_Required_Flag=By.xpath(".//span[contains(@class,'ValidationRequired') and contains(@class,'Right')]");
	//link
	public static By link_Subjects					=By.xpath("//div[contains(@id,'Subjects')]//a[contains(text(),'(')]");
	public static By link_Main_subject_Address		=By.xpath(".//*[contains(@id,'Addresses')]/div/a");
	public static By link_OtherSubject_Address      =By.xpath("//div[contains(@id,'Other  Customer')]//a");
	public static By link_Main_subject_Other_Info	=By.xpath("//div[contains(@id,'Main Subject/Other Information')]//a");
	public static By link_accounts					=By.xpath("//a[contains(text(),'Account :')]");
	public static By link_Transactions				=By.xpath("//div[contains(@id,'Transactions')]");
	//public static By link_Reporting_Source			=By.linkText("Reporting Source");
	//public static By link_Reporting_Source			=By.xpath("//*[@id='sectionContent-section5977']/table/tbody/tr/td[2]/span[2]/a");
	//xpath modified by BAE
	public static By link_Report_Details			=By.xpath("//span[a='Report Details']/a");
	public static By link_Reasons					=By.xpath("//span[a='Reasons']/a");
	public static By link_OtherSubject              =By.xpath("//a[contains(text(),') ***VALIDATE***')]");//updated by muthu on 7/7/2022
	public static By link_Main_subject_Name			=By.xpath("//a[contains(text(),'Main Subject')]");
	public static By link_MainSubject_Address       =By.xpath("//div[contains(@id,'Main Subject/Addresses')]//div//a");
	public static By link_Address                   =By.xpath("//div[contains(@id,'Addresse')]//div//a");
	public static By link_Reporting_Source			=By.xpath("//*[text()='Reporting Source']");
	public static By link_DownloadRtf               =By.xpath("//tr[contains(@id,'LBG_EIM_CaseCorrespondenceAttachedFilerow')]//a[last()]");
	public static By link_SendFile                  =By.xpath("//a[text()=\"Send File\"]");
	public static By Link_Step3B                    =By.xpath("//div[@id='LBG_DISC_API_AutoMainPartyTrans']//a");
	public static By link_OtherInformation1         = By.xpath("(//div[contains(@id,'Other Information')])[1]//div//a");
	public static By link_OtherInformation2         = By.xpath("(//div[contains(@id,'Other Information')])[2]//div//a");
	public static By Link_Edit_Terrorist            = By.xpath("//a[contains(@id,'CriminalTerroristProperty_NodeTitle__LBG_DISC_API_Edit')]//img");
	public static By Link_validate                  = By.xpath("//a[contains(text(),'***VALIDATE***')]");
	public static By Link_Edit_MainPartyManualTransaction= By.xpath("(//div[@id='LBG_DISC_API_ManualMainPartyTrans']//div//div//a)[2]");
	public static By link_DrivingLicence = By.xpath("(//div[contains(@id,'Other Information')]//a)[1]");
	public static By link_DrivingLicence2 = By.xpath("(//div[contains(@id,'Other Information')]//a)[2]");
//	public static By Link_Edit_Terrorist = By.xpath("//a[contains(@id,'LBG_DISC_API_CriminalTerroristProperty_NodeTitle__LBG_DISC_API_Edit')]//img");
	
	
	//check box
	public static By checkbox_Accounts_table		=By.xpath("//table[contains(@id,'AddAdditionalAccount')]//td/input[@type='checkbox']");
	public static By checkbox_Transactions_table	=By.xpath("//table[contains(@id,'Add_Transaction')]//td/input[@type='checkbox']");
	public static By checkbox_Consent_Required		=By.xpath("//input[contains(@id,'ConsentRequiered') and @type='checkbox']");

	//radio button
	public static By radio_PoCA2002					=By.xpath("//input[@value='PoCA2002']");
	public static By radio_Terrorism_Act_2000		=By.xpath("//input[@value='Terrorism Act 2000']");
	public static By radio_IsPEPNo                  =By.xpath("//input[@name='PEP_FLAG'][2]");
	public static By radio_IsPEPYes                 =By.xpath("//input[@name='PEP_FLAG']");



	//----------->Below codes were added due to NCA changes
	//----------->Updated by BAE               Author Prasanth

	
	public static By errorMsg_Narrative             =By.xpath("//p[@id='ab-notification-description']");

		public static By Table_Cell_DisclosureId                   =By.xpath("//table[@id='LBG_DISC_CaseDiscContent_listTable']//tbody//tr//td//span");
		public static By Get_DisclosureId =  By.xpath("//td[@class='cell_LBG_DISC_DisclosureID_1']//span|//h1[contains(text(),'EIM:  NCA Disclosures')]");
	public static By tab_AttachedFile               =By.xpath("//a[text()=\"Attached Files\"]");

//	public static By link_OtherInformation1         =By.xpath("//div[contains(@id,'Main Subject/Other Information')]//div//a");
	public static By link_Car                       =By.xpath("//div[contains(@id,'Main Subject/Other Information')]//div//a[contains(text(),'Car Registration')]");
	public static By link_PassId                    =By.xpath("//div[contains(@id,'Main Subject/Other Information')]//div//a[contains(text(),'Pass ID Number')]");
	public static By link_WebsiteAddress            =By.xpath("//div[contains(@id,'Main Subject/Other Information')]//div//a[contains(text(),'Website Address')]");
	public static By link_NHS                       =By.xpath("//div[contains(@id,'Main Subject/Other Information')]//div//a[contains(text(),'National Health Service Number')]");
	public static By link_Other                     =By.xpath("//div[contains(@id,'Main Subject/Other Information')]//div//a[contains(text(),'Other')]");
//	public static By link_OtherInformation2         =By.xpath("(//div[contains(@id,'Other Information')])[2]//div//a");
	public static By link_Car1                      =By.xpath("(//div[contains(@id,'Other Information')])[2]//div//a[contains(text(),'Car Registration')]");
	public static By link_PassId1                   =By.xpath("(//div[contains(@id,'Other Information')])[2]//div//a[contains(text(),'Pass ID Number')]");
//	public static By Link_validate                  =By.xpath("//div[contains(@id,'Main Subject/Other Information')]//a");
	public static By link_reportingSource           =By.xpath("/html[1]/body[1]/table[1]/tbody[1]/tr[2]/td[1]/div[1]/div[2]/div[1]/div[1]/div[2]/table[1]/tbody[1]/tr[1]/td[2]/span[2]/a[1]");
	public static By link_editDis                   =By.xpath("//*[text()='Edit']");
	public static By link_SubmitDisclosure          =By.xpath("//a[text()='Submit Disclosure']");
	public static By link_ManuallySubmitFile        =By.xpath("//a[text()='Manually Submit File']|//a[text()='Manually Send File']");
	public static By Link_view                      =By.xpath("(//*[text()='View'])[2]");
	public static By link_NHS1                      =By.xpath("(//div[contains(@id,'Other Information')])[2]//div//a[contains(text(),'National Health Service Number')]");	public static By link_Other1                     =By.xpath("(//div[contains(@id,'Other Information')])[2]//div//a[contains(text(),'Other')]");
	public static By Link_DefenceRequestDetail      =By.xpath("//a[text()='Defence Request Details']");    
	public static By text_DRD                       =By.xpath("//span[text()='N/A - Request Defence or Threshold Variation not equal to DAML/DATF']");
    public static By link_Passport                  =By.xpath("//div[contains(@id,'Main Subject/Other Information')]//a[contains(text(),'Passport Number')]");
	public static By link_Passport1                 =By.xpath("(//div[contains(@id,'Other Information')])[2]//a[contains(text(),'Passport Number')]");
	public static By link_AuditLog                  =By.xpath("//a[text()='Audit Log']");
	public static By link_Phone                =By.xpath("//a[contains(text(),'Mobile')]|//a[contains(text(),'Fixed')]");
	public static By checkbox_Acquiring              =By.xpath("//label[text()='Acquiring']");
	public static By checkbox_Insuring               =By.xpath("//label[text()='Insuring']");
	public static By Checkbox_Funding=By.xpath("//input[@id='checkbox_LBG_DISC_API_Step4_EditDefenceRequest_DATF__LBG_DISC_API_Funding_NCA']//following-sibling::label[text()='field.LBG_DISC_API_Funding_NCA.caption']");
	public static By Checkbox_Arranging=By.xpath("//input[contains(@id,'LBG_DISC_API_Arranging_NCA')][2]");
	public static By checkbox_Arranging              =By.xpath("//input[contains(@id,'LBG_DISC_API_Arranging_NCA')][@type='checkbox']");    
    public static By checkbox_AdditionalSubject      =By.xpath("//label[text()='Select Row']");
    public static By Checkbox_PoCA2002 = By.xpath("//label[text()='PoCA2002']");
    public static By Checkbox_TerrorismAct2000 = By.xpath("//label[text()='Terrorism Act 2000']");
    
	public static By radio_FundsToOverseasYes        =By.xpath("//input[contains(@name,'FUNDS_TO_OVERSEAS')][1]");
	public static By radio_FundsToOverseasNo         =By.xpath("//input[contains(@name,'FUNDS_TO_OVERSEAS')][2]");
	public static By radio_KnownLEAYes               =By.xpath("//input[@name='LEA_INTEREST_FLAG'][1]");
	public static By radio_KnownLEANo                =By.xpath("//input[@name='LEA_INTEREST_FLAG'][2]");
	public static By radio_isPEP                     =By.xpath("//input[@class='ab-value ab-mandatory ab-control  mandatoryFieldBkgColour  radio']");
	public static By radio_No_AliasofMain_corp       =By.id("DISC_EditOtherSubjectCorporate__LBG_DISC_API_AliasOfMainSubject__0");
	public static By radio_No_AliasofMain_pers       =By.id("DISC_EditOtherSubjectPersonal__LBG_DISC_API_AliasOfMainSubject__0");
	public static By radio_yes_AliasofMain_corp      =By.id("DISC_EditOtherSubjectCorporate__LBG_DISC_API_AliasOfMainSubject__1");
	public static By radio_yes_AliasofMain_personal  =By.id("DISC_EditOtherSubjectPersonal__LBG_DISC_API_AliasOfMainSubject__1");

    public static By Dropdown_Type_Selected             = By.xpath("//select[@name='NCA_TYPE']//option[@selected]");
	public static By dropdown_GenderSelected            =By.xpath("//select[@name='GENDER_CODE']//option[@selected]");
	public static By dropdown_Gender                    =By.xpath("//select[@name='GENDER_CODE']");
	public static By Dropdown_counterPartyType          =By.name("CP_SUBJ_TYPE_UPDATE");
	public static By dropdown_PEPType                   =By.xpath("//select[contains(@name,'PEP_TYPE')]");
	public static By dropdown_PEPType_Selected          =By.xpath("//select[contains(@name,'PEP_TYPE')]//option");
	public static By dropdown_RequestDefence            =By.xpath("//select[@id='LBG_DISC_ReportDetails__REQ_DEF_THSH_VAR']");
	public static By dropdown_NumberType                =By.xpath("//select[@name='PHONE_TYPE_CODE']");//updated on 7/7/2022
	public static By dropdown_subStatus                 =By.id("LBG_DISC_EditMainSubjectCorporate__SUBJECT_STATUS");
	public static By dropdown_CurrentAddress            =By.xpath("//select[@name='CURRENT_ADDRESS']");
	public static By dropdown_LEA                       =By.xpath("//select[@name='LEA_INTEREST_LOCATION']");
	public static By dropdown_DestinationType           =By.xpath("//select[@name='DESTINATION_TYPE']");
	public static By dropdown_Status                    =By.xpath("//select[@name='STATUS_ID']");
	public static By dropdown_statusList                =By.xpath("//select[@name='STATUS_ID']//option");
	public static By ddn_CurrentAddress                 =By.xpath("//select[contains(@name,'CURRENT')]");
	public static By dropdown_PEP                         =By.xpath("//select[contains(@name,'PEP_FLAG')]");
	public static By ddn_CountryOfIssue                 =By.xpath("//select[@name='COUNTRY_CODE']");
	public static By ddn_CountryOfIssueSelected         =By.xpath("//select[@name='COUNTRY_CODE']//option[@selected='selected']");
	public static By dropdown_SummaryReason             =By.xpath("//select[@name='SUMMARY_REASON']");
	public static By ddn_Nationality                     =By.xpath("//select[@name='COUNTRY_CODE']");
	public static By ddn_Nationality2                    =By.xpath("//select[@name='COUNTRY_CODE_1']");
	public static By ddn_Nationality3                    =By.xpath("//select[@name='COUNTRY_CODE_2']");
	public static By Dropdown_Type_MP= By.xpath("//select[@name='TYPE_MP']|//select[@name='NCA_TYPE']");

	public static By button_Edit				=By.xpath("//a[text()='Edit']");
	public static By button_Preview					=By.xpath("//span[@id='DISC_PreviewReport_AvailableDISC_ReportPreview1_spanicon']");
	public static By button_Cancel                  =By.xpath("//*[text()='Cancel']");
	public static By btn_RelatedReports             =By.xpath("//span[text()='Related Reports']//preceding-sibling::*");
	public static By button_AppendGlossaryCodes       =By.xpath("//span[text()='Append Glossary Codes']");
	public static By Button_Cancel                    = By.xpath("//*[text()='Cancel']");
	public static By Button_Update                    = By.xpath("//*[text()='Update']");
	public static By Save2                            = By.xpath("//a[@id='LBG_EIM_AssociatedPartyManualPersonaPEP_EditLBG_EIM_AssociatedPartyPersonaPEPSave10']");
	public static By Edit_PEP                         =By.xpath("//a[@id='popup_null__EIM_AssocPartyPEP_1__LBG_EIM_AssociatedPartyManualPersonaPEP_Edit']");
    public static By btn_SelectCheckedSubjects        =By.xpath("//a[@title='Select Checked Subjects']");
	public static By imgBtn_EditAdditionalSubject     =By.xpath("//img[@alt='Edit Additional Subject']");
	public static By btn_NextPage                     =By.xpath("//a[@title='Go To Next Page']");
	public static By btn_Page1                        =By.xpath("//a[text()='1']");
	
    public static By RelatedReport                    =By.id("LBG_DISC_API_RelatedReports");
	public static By Verify_relatedField              =By.xpath("//*[text()='Related to Main As']");
	public static By RelatedReportValue20             =By.xpath("//input[@id='LBG_DISC_ReportDetails__LBG_DISC_API_RelatedReportID_2']");
	public static By RelatedReportFields20            =By.xpath("//*[contains(text(),'Related Report ')]");
	public static By Collapsed_ProhibitedActs         =By.className("collapsed");
	public static By Expanded_ProhibitedActs          =By.className("expanded");
	public static By Label_errorMsg                   =By.xpath("//p[@id='ab-notification-description']"); 
	public static By Label_countOfOtherParties        = By.xpath("//label[text()='Count of Other Parties']//parent::span//following-sibling::span//span");
	public static By label_otherPartySubjectId         =By.xpath("//span[contains(@class,'OtherPartySubjectID')]");

    public static By Edit_Step3C_MainPartyManualAccounts=By.xpath("(//div[@id='LBG_DISC_API_ManualMainPartyAcc']//div//div//div//a)[2]");
    public static By Edit_Step3A_MainPartyAccounts=By.xpath("(//div[@id='LBG_DISC_API_AutoMainPartyAcc']//div//div//a)[2]");
    //("(//a[contains(text(),'M-TXN')])[2]");
    //img buttom
    public static By Add_Step3c_MainPartyManualAc= By.xpath("//span[@id='LBG_DISC_API_ManualMainPartyAccLBG_DISC_API_AddManualMainPartyAcc0_spanicon']//img");
    public static By applicationBack_Link = By.xpath("//*[contains(@class,'icon-arrow-left')]");
    public static String keyActionStatus = "//*[text()='X']";
    public static By actionCommentSection = By.xpath("//*[text()='Action Comment Section']");
    public static By actionLabel = By.xpath("//*[text()='Action']");
    public static By reasonLabel = By.xpath("//*[text()='Reason']");
    public static By commentLabel = By.xpath("//*[text()='Comment']");
    public static By cancelLabel = By.xpath("//*[text()='Cancel']");
    public static By saveLabel =   By.xpath("//*[text()='Save']");
    public static By cutomerManKeyActionLabel = By.xpath("//*[contains(@class,'LBG_EIM_Action')]//*[contains(@class,'read-only') and text()='Customer Management not Reviewed']");
    public static By customerReviewNotComplete = By.xpath("//select//option[text()='Customer review not completed - referred to other Business Unit']");
    public static By customerReviewNotCompleteNotWithInCurrent = By.xpath("//select//option[text()='Customer review not completed - not within current risk appetite or guidelines']");
    public static By customerReviewNotCompleteREviewOrExist = By.xpath("//select//option[text()='Customer review not completed - review or exit already underway']");
    public static By customerReviewOther = By.xpath("//select//option[text()='Other']");
    public static By enterComment = By.name("COMMENT");
    public static By selectReviewReason = By.xpath("//select[@name='REASON_CODE']");
    public static By actionToDate = By.name("ACTION_DATE_TO");
    public static By todayBTN = By.xpath("//button[text()='Today']");
    public static By searchAction = By.xpath("//*[text()='Search']");
    public static String getAuditLogColumnHeader = "//tr[contains(@id,'HeaderRow')]//a";
    public static By goToAlertDetails = By.xpath("//*[contains(@id,'GoToAlertDetails') and contains(@id,'EIM_Toolbar')]/img");
    public static By alertLinkedStatus = By.xpath("//*[contains(@class,'Status')]//*[text()='Linked']");
    public static By contentDropDown = By.xpath("//*[text()='Content' and contains(@id,'btnContent')]");
    public static By disclosureLink = By.xpath("//*[text()='Disclosures' and contains(@id,'btnContent')]");
    public static By editDisclosure = By.xpath("//a[text()='Edit']");
    public static By goToCaseDetails = By.xpath("//*[contains(@title,'Go back to Case')]//img");
    public static By sumbitDisclosure = By.xpath("//a[text()='Submit Disclosure']");
    public static By manuallySubmitFile = By.xpath("//a[text()='Manually Submit File']");
    public static By updateSARID = By.xpath("//*[text()='Update SAR ID']");
    public static By reworkButton = By.xpath("//*[text()='Rework']");
    public static By editButton = By.xpath("//*[text()='Edit']");
    public static By disclosureComment = By.xpath("//label[text()='Comment']//parent::*//following-sibling::*//*[contains(@id,'ReasonAndCommentEdit')]");
    public static By customerManCategory = By.name("CUSTOMER_MANAGEMENT_CATEGORY");
    public static By pendingPeriod = By.name("LBG_PENDING_DAYS");
    public static By addItemsImg= By.xpath("//img[@alt='Add Criminal/Terrorist Property']");
    public static By properyDesc= By.xpath("(//*[contains(@class,'PropertyDescription')]//*[contains(@id,'PropertyDescription')])[1]");
    public static By propertyValue=By.xpath("//input[contains(@id,'PropertyValue')]");
    public static By properyCurrency= By.name("PROPERTY_CURRENCY");
    public static By locationType= By.name("LOCATION_TYPE");
    public static By locationDes= By.name("LOCATION_DESCRIPTION");
    public static By saveProperty= By.xpath("//*[text()='Save']");
    public static By validateAndSave= By.xpath("//*[text()='Validate and Save']");
    public static By queueSizeBubble= By.xpath("//img[@alt='Queue Size']");
    public static By getQueueSize= By.xpath("//input[@name='QUEUE_SIZE']//parent::*//span");
    public static By closeBubble = By.xpath("//button[@title='Close']");
    public static By getNextAlert = By.xpath("//span[text()='Get Next Alert']");
    public static String getPendingActionDD = "//select[@name='REASON_CODE']/option";
    public static String getCustomerCategory = "//select[@name='CUSTOMER_MANAGEMENT_CATEGORY']/option";
    public static By deleteDisclosure=By.xpath("//*[text()='Delete']");
    public static By confirmDisclosure=By.xpath("//*[text()='Confirm']");
    public static By viewDisclosure=By.xpath("(//a[text()='View'])[2]");    
    public static By getPendingDate=By.xpath("//label[text()='Pending Date']//parent::span//following-sibling::span//span");
    public static String trxDisclosureDtls="//div[@class='node']//a[contains(text(),'X')]";
    public static By mainPartyTrx=By.xpath("//a[text()='Main Party Transaction']");
    public static By mainAcntInfo=By.xpath("//*[text()='Main Party Account Information']");
    public static By otherPartyAcntInfo=By.xpath("//*[text()='Other Party Account Information']");
    public static By enterOriginalAmount=By.xpath("//input[@name='TXN_AMOUNT_ORIG']");
    public static By getNotification=By.xpath("//*[@id='ab-notification-description']");    
    public static By addManualTrx=By.xpath("//img[@alt='Add Main Party Manual Transaction']");
    public static By currencyCode=By.xpath("//select[@name='CURRENCY_CODE_ORIG']");
    public static By postingDate=By.xpath("//input[@name='POSTING_DATETIME']");
    public static By postingDateNow=By.xpath("//button[text()='Now']");
    public static By selectTyepCode=By.xpath("//select[@name='NCA_TXN_TYPE_CODE']");
    public static By otherPartySub=By.xpath("//select[@name='OTHER_PARTY_SUBJECT']");
    public static By credtiDebit=By.xpath("//select[@name='CREDIT_DEBIT_CODE']");
    public static By mainPartyManualTrx=By.xpath("//a[text()='Main Party Manual Transaction']");  
    public static By delDisclosureBTN=By.xpath("//*[text()='Delete']");
    public static By confirmDelete=By.xpath("//a[@title='Confirm Delete Disclosure']");
    public static By viewHyperLink=By.xpath("(//a[text()='View'])[1]");
    public static By previewButton=By.xpath("//a[@title='Preview']");
    public static By backNavigation=By.xpath("//span[contains(@class,'icon-arrow-left')]");
    public static By caseIDLink=By.xpath("(//td[@class=' CASE_IDENTIFIER']/a)[1]");
    public static By viewDisHyperLink=By.xpath("(//td[contains(@class,'DiscViewPreview')]//a[text()='View'])[1]");
    public static By downloadDocLink=By.xpath("(//td[contains(@class,'CaseAttachedFile_DocumentName')]//a[2])[1]");
    public static By massValidateSub=By.xpath("//a//*[text()='Mass Validate Subject']");
    public static By reworkBTN=By.xpath("//a[text()='Rework']");
    public static By sendForApproval=By.xpath("//a//*[text()='Send for Approval']");
    public static By furtherInformationLabel=By.xpath("//label[text()='Further Information']");
    public static By getFurtherInformation=By.xpath("//textarea[contains(@id,'Further_Information')]");
    public static By mainPartyTrxNoteOne=By.xpath("//span[text()='Note: Prepopulated Information above has been added to ensure the uniqueness of the records submitted to NCA. If this is removed or overwritten, please provide sufficient commentary to ensure the uniqueness of transaction records, else the disclosure might be rejected.']");
}