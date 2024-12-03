package com.netreveal.pages.projectSpecific.lbgProject;

import org.openqa.selenium.By;

public class HistoricAlertsPage {
	public static By input_Alert_ID=By.name("ALERT_ID_CHAR");
	public static By input_Source_Reference=By.name("SOURCE_REFERENCE_CHAR");
	public static By input_FID=By.xpath("//input[contains(@id,'FID')]");
	public static By input_Sort_Code=By.name("SORT_CODE");
	public static By input_Account_Number=By.name("ACCOUNT_NUMBER");
	public static By input_CustomerId=By.name("CUSTOMER_ID");
	public static By input_ForeName=By.xpath("//input[@name='FIRST_NAME']");
	public static By input_LastName=By.xpath("//input[@name='LAST_NAME']");
	public static By input_Postcode=By.name("POSTCODE");
	public static By input_CompanyName=By.xpath("//input[@name='COMPANY_NAME']");
	public static By input_ProofOfIdentity=By.name("IDENTITY_PROOF");
	public static By input_DATE_OF_BIRTH_FROM=By.name("DOB_FROM");
	public static By input_DATE_OF_BIRTH_TO=By.name("DOB_TO");
	public static By input_OCCUPATION=By.name("OCCUPATION");
	public static By input_Country=By.name("COUNTRY");
	public static By input_NATIONALITIY=By.name("NATIONALITY");
	public static By input_Association_Date_From=By.name("ASSOCIATION_FROM");
	public static By input_Association_Date_To =By.name("ASSOCIATION_TO");
	public static By table_column_Customer_ID =By.id("LBG_HA_SearchHistoricAlertsCustomer_Results_sort0");
	public static By table_column_Customer_Name =By.id("LBG_HA_SearchHistoricAlertsCustomer_Results_sort1");
	public static By table_column_DOB =By.id("LBG_HA_SearchHistoricAlertsCustomer_Results_sort2");
	public static By table_column_Customer_Address =By.id("LBG_HA_SearchHistoricAlertsCustomer_Results_sort3");
	public static By table_column_AssociationDate =By.id("LBG_HA_SearchHistoricAlertsCustomer_Results_sort4");
	public static By table_column_Nationality =By.id("LBG_HA_SearchHistoricAlertsCustomer_Results_sort5");
	public static By table_column_Occupation =By.id("LBG_HA_SearchHistoricAlertsCustomer_Results_sort6");
	public static By table_column_POI =By.id("LBG_HA_SearchHistoricAlertsCustomer_Results_sort7");
	public static By table_column_MoreInfo =By.xpath("//th[@class='cell_LBG_HA_SearchHACustRes_MoreInformation']");
    public static By Customer_hyperlink = By.xpath("//td[@class='cell_LBG_HA_SearchHACustRes_CustomerID']/a/span");
    public static By MoreInfo_PopUp = By.xpath("//img[@alt='More Customer Information']");
    public static By PopupWindow = By.id("screenPopupContainer");
    public static By HistoricAlertTab = By.id("LBG_HA_CustomerHistoricAlertsHeadtab");

    public static By HistoricAlertsFor = By.xpath("//label[contains(text(),'Historic Alerts For')]");
    public static By CustomerCategory = By.xpath("//label[contains(text(),'Customer Category')]");
    public static By SubjectRemediationType = By.xpath("//label[contains(text(),'Subject Remediation Type')]");
    public static By CustomerStatus = By.xpath("//label[contains(text(),'Customer Status')]");
    public static By ListView = By.xpath("//a[contains(text(),'List')]");
    public static By table_column_AlertID = By.id("LBG_HA_CustomerHistoricAlerts_List_sort0");
    public static By table_column_OriginalScore = By.id("LBG_HA_CustomerHistoricAlerts_List_sort1");
    public static By table_column_AlertType = By.id("LBG_HA_CustomerHistoricAlerts_List_sort2");
    public static By table_column_SubType = By.id("LBG_HA_CustomerHistoricAlerts_List_sort3");
    public static By table_column_ExtAlertStatus = By.id("LBG_HA_CustomerHistoricAlerts_List_sort4");
    public static By table_column_ExtAlertPrevStatus = By.id("LBG_HA_CustomerHistoricAlerts_List_sort5");
    public static By table_column_DateRaised = By.id("LBG_HA_CustomerHistoricAlerts_List_sort6");
    public static By table_column_ExtStatusDate = By.id("LBG_HA_CustomerHistoricAlerts_List_sort7");
    public static By table_column_LBGUCAType = By.id("LBG_HA_CustomerHistoricAlerts_List_sort8");
    public static By table_column_Domain = By.id("LBG_HA_CustomerHistoricAlerts_List_sort9");
    public static By button_ExportCSV=By.xpath("//img[@alt='Export to CSV']");
    public static By Text_CustomerStatus =    By.xpath("//span[@class='pairRight fieldspan_LBG_HA_CustomerHistoricAlerts_CustomerStatus ']/span");
    public static By Text_CustomerID =    By.xpath("//label[contains(text(),'Customer ID')]");
    public static By Text_ForeName =    By.xpath("//label[contains(text(),'Forename')]");
    public static By Text_LastName =    By.xpath("//label[contains(text(),'Last Name')]");
    public static By Text_Postcode =    By.xpath("//label[contains(text(),'Post Code')]");
    public static By Text_CompanyName =    By.xpath("//label[contains(text(),'Company Name')]");
	public static By Text_ProofOfIdentity =    By.xpath("//label[contains(text(),'Proof of Identity')]");
	

	public static By Text_DateofBirth =    By.xpath("//label[contains(text(),'Date of Birth')]");
    public static By Text_Country =    By.xpath("//label[contains(text(),'Country')]");
    public static By Text_Occupation =    By.xpath("//label[contains(text(),'Occupation')]");
    public static By Text_Nationality =    By.xpath("//label[contains(text(),'Nationality')]");
    public static By Text_AssociationDate =    By.xpath("//label[contains(text(),'Association Date')]");
   public static By link_CustomerID =    By.xpath("//span[@class='pairRight fieldspan_LBG_HA_CustomerDetailsID ']/a");
	
    public static By button_Clear=By.xpath("//a[span='Clear']");
    public static By button_Search=By.xpath("//a[span='Search']");
    public static By button_Print=By.xpath("//a[span='Print']");

	//Tab
	public static By Commentary_Tab = By.xpath("//*[@id='LBG_HA_AlertDetails_Commentarytab']");
	public static By Attachments_Tab = By.xpath("//*[@id='LBG_HA_AlertDetails_Attachmentstab']");
	public static By Disclosures_Tab = By.xpath("//*[@id='LBG_HA_AlertDetails_Disclosurestab']");
	public static By AlertTriggers_Tab = By.xpath("//*[@id='LBG_HA_AlertTriggerstab']");
	public static By SearchHistoricAlertByCustomerTab =By.xpath("//*[@id='LBG_HA_SearchHistoricAlertsCustomer_Searchtab']");
	public static By SearchForHistoricAlert =By.xpath("//*[@id='LBG_HA_SearchHistoricAlerts_Searchtab']");
	public static By SearchForHistoricAlertByAccountTab =By.xpath("//*[@id='LBG_HA_SearchHistoricAlertAccount_Searchtab']");
	public static By HAdetails_Tab = By.xpath("//*[@id='LBG_HA_HistoricAccountDetailstab']");
	public static By HA_Tab_AccountDetails = By.xpath("//*[@id='LBG_HA_AccountHistoricAlertsHeadtab']");

	public static By table_AT_SortCode=By.xpath("//td[contains(@class,'cell_LBG_HA_SortCode')]");
	public static By table_AT_AccountNumber=By.xpath("//td[contains(@class,'cell_LBG_HA_AccountNumber')]");
	public static By table_AT_Scenario=By.xpath("//td[contains(@class,'cell_LBG_HA_Scenario')]");
	public static By table_AT_AlertSource=By.xpath("//td[contains(@class,'cell_LBG_HA_AlertSource')]");

	public static By table_Commentary_Date=By.xpath("//td[contains(@class,'cell_LBG_HA_Date')]");
	public static By table_Commentary_Action=By.xpath("//td[contains(@class,'cell_LBG_HA_Action')]");
	public static By table_Commentary_State=By.xpath("//td[contains(@class,'cell_LBG_HA_State')]");
	public static By table_Commentary_PerformedBy=By.xpath("//td[contains(@class,'cell_LBG_HA_PerformedBy')]");
	public static By table_Commentary_Comment=By.xpath("//td[contains(@class,'cell_LBG_HA_Comment')]");

	public static By table_Attachments_FileName=By.xpath("//th[contains(@class,'Filename')]");
	public static By table_Cell_Attachments_FileName=By.xpath("//td[contains(@class,'Filename')]");
	//public static By Link_Cell_Attachments_FileName=By.xpath("//td[contains(@class,'Filename')]/a");
	public static By Link_Cell_Attachments_FileName=By.xpath("//td[contains(@class,'cell_LBG_HA_AlertDetails_AttachmentFilename')]/a[contains(text(),'.')]");

	//link
	public static By link_CustomerId=By.xpath("//span[contains(@class,'pairRight') and contains(@class,'CustomerSourceRefID')]/a/b/span");
	public static By link_AccountId=By.xpath("//span[contains(@class,'pairRight') and contains(@class,'AccSrcID')]/a/b/span");
	public static By link_AccountNumber=By.xpath("//td[contains(@class,'AccountNumber')]/a/span");
	public static By link_AccountNumber_HADetails=By.xpath("//span[contains(@class,'pairRight') and contains(@class,'AccountNumber')]/a/b/span");
	public static By AccountName_HADetails=By.xpath("//span[contains(@class,'pairRight') and contains(@class,'AccountName')]/span");
	public static By SortCode_HADetails=By.xpath("//span[contains(@class,'pairRight') and contains(@class,'SortCode')]/span");
	public static By AccountSummary_HADetails=By.xpath("//span[contains(@class,'pairRight') and contains(@class,'AccountSummary')]/span");
	public static By Disclosuredetails_View=By.xpath("//td[@class='cell_LBG_HA_Disc_DisclosureDetails']/a");

	//table
	public static By table_cell_AlertID=By.xpath("//td[contains(@class,'cell_LBG_HA_SearchHARes_AlertID')]/a");
	public static By table_cell_AlertID_HADetails=By.xpath("//td[contains(@class,'cell_LBG_HA_HistoricAlertAlertID')]/a");
	public static By table_cell_SortCode=By.xpath("//td[contains(@class,'cell_LBG_HA_SortCode')]");
	public static By table_cell_AccountNumber=By.xpath("//td[contains(@class,'cell_LBG_HA_AccountNumber')]");
	public static By table_cell_AccountName=By.xpath("//td[contains(@class,'cell_LBG_HA_AccountName')]");
	public static By table_Header_AlertID=By.xpath("//td[contains(@class,'cell_LBG_HA_HistoricAlertAlertID')]");
	public static By table_Header_Score=By.xpath("//td[contains(@class,'cell_LBG_HA_HistoricAlertScore')]");
	public static By table_Header_AlertType=By.xpath("//td[contains(@class,'cell_LBG_HA_HistoricAlertType')]");
	public static By table_Header_AlertSubType=By.xpath("//td[contains(@class,'cell_LBG_HA_HistoricAlertSubType')]");
	public static By table_Header_AlertStatus=By.xpath("//td[contains(@class,'cell_LBG_HA_HistoricAlertStatus')]");
	public static By table_Header_AlertPreviousStatus=By.xpath("//td[contains(@class,'cell_LBG_HA_HistoricAlertPrevStatus')]");
	public static By table_Header_AlertDateRaised=By.xpath("//td[contains(@class,'cell_LBG_HA_HistoricAlertDateRaised')]");
	public static By table_Header_AlertStatusDate=By.xpath("//td[contains(@class,'cell_LBG_HA_HistoricAlertLastStatusDate')]");
	public static By table_Header_UCAType=By.xpath("//td[contains(@class,'cell_LBG_HA_HistoricAlertUCAType')]");
	public static By table_Header_Domain=By.xpath("//td[contains(@class,'cell_LBG_HA_HistoricAlertDomain')]");

	//TableSearchforHAAlert
	public static By tablesearchforHA_Header_AlertID=By.xpath("//th[contains(@class,'cell_LBG_HA_SearchHARes_AlertID')]");
	public static By tablesearchforHA_Header_OriginalScore=By.xpath("//th[contains(@class,'cell_LBG_HA_SearchHARes_OrigScore')]");
	public static By tablesearchforHA_Header_AlertType=By.xpath("//th[contains(@class,'cell_LBG_HA_SearchHARes_AlertType')]");
	public static By tablesearchforHA_Header_AlertSubType=By.xpath("//th[contains(@class,'cell_LBG_HA_SearchHARes_SubType')]");
	public static By tablesearchforHA_Header_AlertStatus=By.xpath("//th[contains(@class,'cell_LBG_HA_SearchHARes_ExtStatus')]");
	public static By tablesearchforHA_Header_AlertPreviousStatus=By.xpath("//th[contains(@class,'cell_LBG_HA_SearchHARes_ExtPrevStatus')]");
	public static By tablesearchforHA_Header_AlertDateRaised=By.xpath("//th[contains(@class,'cell_LBG_HA_SearchHARes_DateRaised')]");
	public static By tablesearchforHA_Header_AlertStatusDate=By.xpath("//th[contains(@class,'cell_LBG_HA_SearchHARes_ExtStatusDate')]");
	public static By tablesearchforHA_Header_UCAType=By.xpath("//th[contains(@class,'cell_LBG_HA_SearchHARes_UCAType')]");
	public static By tablesearchforHA_Header_UCASubType=By.xpath("//th[contains(@class,'cell_LBG_HA_SearchHARes_UCASubType')]");
	public static By tablesearchforHA_Header_Domain=By.xpath("//th[contains(@class,'cell_LBG_HA_SearchHARes_Domain')]");
	public static By tablesearchforHA_Header_FID=By.xpath("//th[contains(@class,'cell_LBG_HA_SearchHARes_FID')]");
	public static By tablesearchforHA_Header_SourceReference=By.xpath("//th[contains(@class,'cell_LBG_HA_SearchHARes_SourceSystem')]");
	public static By tablesearchforHA_Header_CustomerName=By.xpath("//th[contains(@class,'cell_LBG_HA_SearchHARes_CustomerName')]");
	public static By tablesearchforHA_Header_DOB=By.xpath("//th[contains(@class,'cell_LBG_HA_SearchHARes_DOB')]");
	public static By tablesearchforHA_Header_Address=By.xpath("//th[contains(@class,'cell_LBG_HA_SearchHARes_CustomerAddress')]");
	public static By tablesearchforHA_Cell_AlertID=By.xpath("//table[@id='LBG_HA_SearchHistoricAlert_Results_listTable']//tbody//tr//td[0]");
	public static By tablesearchforHA_Cell_OriginalScore=By.xpath("//td[contains(@class,'cell_LBG_HA_SearchHARes_OrigScore')]");
	public static By tablesearchforHA_Cell_AlertType=By.xpath("//td[contains(@class,'cell_LBG_HA_SearchHARes_AlertType')]");
	public static By tablesearchforHA_Cell_AlertSubType=By.xpath("//td[contains(@class,'cell_LBG_HA_SearchHARes_SubType')]");
	public static By tablesearchforHA_Cell_AlertStatus=By.xpath("//td[contains(@class,'cell_LBG_HA_SearchHARes_ExtStatus')]");
	public static By tablesearchforHA_Cell_AlertPreviousStatus=By.xpath("//td[contains(@class,'cell_LBG_HA_SearchHARes_ExtPrevStatus')]");
	public static By tablesearchforHA_Cell_AlertDateRaised=By.xpath("//td[contains(@class,'cell_LBG_HA_SearchHARes_DateRaised')]");
	public static By tablesearchforHA_Cell_AlertStatusDate=By.xpath("//td[contains(@class,'cell_LBG_HA_SearchHARes_ExtStatusDate')]");
	public static By tablesearchforHA_Cell_UCAType=By.xpath("//td[contains(@class,'cell_LBG_HA_SearchHARes_UCAType')]");
	public static By tablesearchforHA_Cell_UCASubType=By.xpath("//td[contains(@class,'cell_LBG_HA_SearchHARes_UCASubType')]");
	public static By tablesearchforHA_Cell_Domain=By.xpath("//td[contains(@class,'cell_LBG_HA_SearchHARes_Domain')]");
	public static By tablesearchforHA_Cell_FID=By.xpath("//td[contains(@class,'Res_FID')]//span");
	public static By tablesearchforHA_Cell_SourceReference=By.xpath("//td[contains(@class,'cell_LBG_HA_SearchHARes_SourceSystem')]");
	public static By tablesearchforHA_Cell_CustomerName=By.xpath("//td[contains(@class,'cell_LBG_HA_SearchHARes_CustomerName')]");
	public static By tablesearchforHA_Cell_DOB=By.xpath("//td[contains(@class,'cell_LBG_HA_SearchHARes_DOB')]");
	public static By tablesearchforHA_Cell_Address=By.xpath("//td[contains(@class,'cell_LBG_HA_SearchHARes_CustomerAddress')]");


	public static By AMLTrx_Status=By.xpath("//span[contains(@class,'pairRight') and contains(@class,'StatusResourceKey_internationalized')]");
	public static By AMLTrx_Warning=By.xpath("//span[contains(@class,'pairRight') and contains(@class,'Warning_value')]");

	//disclosures table
	public static By table_Header_DisclosureDate=By.xpath("//th[contains(@class,'cell_LBG_HA_Disc_DisclosureDate')]");
	public static By table_Header_DisclosureCode=By.xpath("//th[contains(@class,'cell_LBG_HA_Disc_DisclosureCode')]");
	public static By table_Header_Submission=By.xpath("//th[contains(@class,'cell_LBG_HA_Disc_Submission')]");
	public static By table_Cell_Submission=By.xpath("//td[contains(@class,'cell_LBG_HA_Disc_Submission')]");
	public static By table_Header_ElmerIntelId=By.xpath("//th[contains(@class,'cell_LBG_HA_Disc_ElmerIntelID')]");
	public static By table_Header_DisclosureDetails=By.xpath("//th[contains(@class,'cell_LBG_HA_Disc_DisclosureDetails')]");
	public static By table_Cell_ElmerIntelId=By.xpath("//td[@class='cell_LBG_HA_Disc_ElmerIntelID']//span");
	public static By table_Cell_DisclosureCode=By.xpath("//td[@class='cell_LBG_HA_Disc_DisclosureCode']//span");
	//Label
	public static By AlertDetailsSummary_AlertID=By.xpath("//span[contains(@class,'pairLeft') and contains(@class,'Identifier')]");
	public static By AlertDetailsSummary_Value_AlertID=By.xpath("//span[contains(@class,'pairRight') and contains(@class,'Identifier')]");
	public static By AlertDetailsSummary_OriginalScore=By.xpath("//span[contains(@class,'pairLeft') and contains(@class,'OriginalScore')]");
	public static By AlertDetailsSummary_AlertType=By.xpath("//span[contains(@class,'pairLeft') and contains(@class,'AlertType')]");
	public static By AlertDetailsSummary_AlertSubType=By.xpath("//span[contains(@class,'pairLeft') and contains(@class,'TypeSubType')]");
	public static By AlertDetailsSummary_AlertStatus=By.xpath("//span[contains(@class,'pairLeft') and contains(@class,'ExternalAlertStatus')]");
	public static By AlertDetailsSummary_AlertPreviousStatus=By.xpath("//span[contains(@class,'pairLeft') and contains(@class,'ExtAlertPrevStatus')]");
	public static By AlertDetailsSummary_UCAType=By.xpath("//span[contains(@class,'pairLeft') and contains(@class,'LbgUcaType')]");
	public static By AlertDetailsSummary_UCASubType=By.xpath("//span[contains(@class,'pairLeft') and contains(@class,'LbgUcaSubType')]");
	public static By AlertDetailsSummary_FID=By.xpath("//span[contains(@class,'pairLeft') and contains(@class,'FID')]");
	public static By AlertDetailsSummary_CustomerName=By.xpath("//span[contains(@class,'pairLeft') and contains(@class,'Name')]");
	public static By AlertDetailsSummary_Address=By.xpath("//span[contains(@class,'pairLeft') and contains(@class,'BranchAddress')]");
	public static By AlertDetailsSummary_CustomerID=By.xpath("//span[contains(@class,'pairLeft') and contains(@class,'CustomerSourceRefID')]");
	public static By AlertDetailsSummary_CreatedDate=By.xpath("//span[contains(@class,'pairLeft') and contains(@class,'CreatedOn')]");
	public static By AlertDetailsSummary_ReportingBranch=By.xpath("//span[contains(@class,'pairLeft') and contains(@class,'ReportingBranch')]");
	public static By AlertDetailsSummary_AccountID=By.xpath("//span[contains(@class,'pairLeft') and contains(@class,'AccSrcID')]");
	public static By AlertDetailsSummary_AccountOpened=By.xpath("//span[contains(@class,'pairLeft') and contains(@class,'AccountOpened')]");
	public static By AlertDetailsSummary_EventDate=By.xpath("//span[contains(@class,'pairLeft') and contains(@class,'EventDate')]");
	public static By AlertDetailsSummary_ExtStatusDate=By.xpath("//span[contains(@class,'pairLeft') and contains(@class,'ExtAlertStatusDate')]");
	public static By AlertDetailsSummary_ProductType=By.xpath("//span[contains(@class,'pairLeft') and contains(@class,'ProductType')]");
	public static By AlertDetailsSummary_RankedScore=By.xpath("//span[contains(@class,'pairLeft') and contains(@class,'RankedScore')]");
	public static By AlertDetailsSummary_Branch=By.xpath("(//span[contains(@class,'pairLeft') and contains(@class,'HA_Branch')])[3]");
	public static By AlertDetailsSummary_BranchTNTCode=By.xpath("(//span[contains(@class,'pairLeft') and contains(@class,'HA_Branch')])[2]");
	public static By AlertDetailsSummary_AccountNumber=By.xpath("//span[contains(@class,'pairLeft') and contains(@class,'AccountNumber')]");
	public static By AlertDetailsSummary_Domain=By.xpath("//span[contains(@class,'pairLeft') and contains(@class,'Domain')]");
	public static By DisclosureDetailsSummary_AlertID=By.xpath("//span[contains(@class,'pairLeft') and contains(@class,'AlertID')]");
	public static By DisclosureDetailsSummary_Value_AlertID=By.xpath("//span[contains(@class,'pairRight') and contains(@class,'AlertID')]");
	public static By DisclosureDetailsSummary_InstitutionName=By.xpath("//span[contains(@class,'pairLeft') and contains(@class,'InstitutionName')]");
	public static By DisclosureDetailsSummary_DisclosureDate=By.xpath("//span[contains(@class,'pairLeft') and contains(@class,'DisclosureDate')]");
	public static By DisclosureDetailsSummary_ConstructiveTrust=By.xpath("//span[contains(@class,'pairLeft') and contains(@class,'ConstructiveTrust')]");
	public static By DisclosureDetailsSummary_FurtherInformation=By.xpath("//span[contains(@class,'pairLeft') and contains(@class,'FurtherInformation')]");
	public static By DisclosureDetailsSummary_Reason=By.xpath("//span[contains(@class,'pairLeft') and contains(@class,'Reason')]");
	public static By DisclosureDetailsSummary_DisclosureType=By.xpath("//span[contains(@class,'pairLeft') and contains(@class,'DisclosureType')]");
	public static By DisclosureDetailsSummary_BranchCode=By.xpath("//span[contains(@class,'pairLeft') and contains(@class,'BranchCode')]");
	public static By DisclosureDetailsSummary_InstitutionAddress=By.xpath("//span[contains(@class,'pairLeft') and contains(@class,'Address')]");
	public static By DisclosureDetailsSummary_DisclosureCode =By.xpath("//span[contains(@class,'pairLeft') and contains(@class,'DisclosureCode')]");
	public static By DisclosureDetailsSummary_Consent=By.xpath("//span[contains(@class,'pairLeft') and contains(@class,'Consent')]");
	public static By DisclosureDetailsSummary_ElemerIntelID=By.xpath("//span[contains(@class,'pairLeft') and contains(@class,'ElmerIntelID')]");
	public static By DisclosureDetailsSummary_Value_DisclosureCode=By.xpath("//span[@class='pairRight fieldspan_LBG_HA_Disc_DisclosureCode ']//span");
	public static By DisclosureDetailsSummary_Value_ElmetInterID=By.xpath("//span[@class='pairRight fieldspan_LBG_HA_Disc_ElmerIntelID ']//span");
	public static By button_ExportToCSV=By.xpath("//img[@alt='Export to CSV']");
	public static By DisclosureDetailsSummary_Value_ReasonForDisclosure=By.xpath("//span[@class='pairRight fieldspan_LBG_HA_Disc_ReasonForDisclosure ']//span");
    //Notification

	public static By Error = By.xpath("//p[@id='ab-notification-description']");
	//Disclosure
	public static By CustomerName = By.xpath("//span[@class='pairRight fieldspan_LBG_HA_AlertSMCustomerName ']/span");
	public static By Name_Disclosure = By.xpath("//td[@class='cell_LBG_HA_Disc_Name']/span");
	public static By Button_Address_Disclosure= By.xpath("//td/span[contains(text(),'Ashley')]/../../td/a/img[@alt='Address']");
	public static By Transaction_Disclosure= By.id("LBG_HA_Disc_Transactionstab");
	public static By Address_Disclosure= By.id("popup_LBG_HA_Disc_PersonalNameDetailsrow0__LBG_HA_Disc_Address__LBG_HA_Disc_PersAddress_Popup");
	public static By label_HistoricalAlertID_Disclosure = By.xpath("//label[contains(text(),'Historical Alert ID')]");
	public static By label_ElmerIntelID_Disclosure = By.xpath("//label[contains(text(),'Elmer Intel ID')]");
	public static By label_FinInstitutionName_Disclosure = By.xpath("//label[contains(text(),'Fin. Institution Name')]");
	public static By label_DisclosureDate_Disclosure = By.xpath("//label[contains(text(),'Disclosure Date')]");
	public static By label_ConstructiveTrust_Disclosure = By.xpath("//label[contains(text(),'Constructive Trust')]");
	public static By label_FurtherInformation_Disclosure = By.xpath("//label[contains(text(),'Further Information')]");
	public static By label_ReasonForDisclosure_Disclosure = By.xpath("//label[contains(text(),'Reason for Disclosure')]");
	public static By label_DisclosureType_Disclosure = By.xpath("//label[contains(text(),'Disclosure Type')]");
	public static By label_BranchCode_Disclosure = By.xpath("//label[contains(text(),'Branch Code')]");
	public static By label_FinInstitutionAddress_Disclosure = By.xpath("//label[contains(text(),'Fin. Institution Address')]");
	public static By label_DisclosureCode_Disclosure = By.xpath("//label[contains(text(),'Disclosure Code')]");
	public static By label_Consent_Disclosure = By.xpath("//label[contains(text(),'Consent')]");
	//PersonalDetails_Disclosure
	public static By label_MainAssociated = By.id("LBG_HA_Disc_PersonalNameDetails_sort0");
	public static By label_Status = By.id("LBG_HA_Disc_PersonalNameDetails_sort1");
	public static By label_Name = By.id("LBG_HA_Disc_PersonalNameDetails_sort2");
	public static By label_Occupation = By.id("LBG_HA_Disc_PersonalNameDetails_sort3");
	public static By label_Employer = By.id("LBG_HA_Disc_PersonalNameDetails_sort4");
	public static By label_DoB = By.id("LBG_HA_Disc_PersonalNameDetails_sort5");
	public static By label_Gender = By.id("LBG_HA_Disc_PersonalNameDetails_sort6");
	public static By label_ReasonForAssociation = By.id("LBG_HA_Disc_PersonalNameDetails_sort7");
	public static By label_Address = By.xpath("//th[@class='cell_LBG_HA_Disc_Address']");
	public static By label_Information = By.id("LBG_HA_Disc_PersonalNameDetails_sort8");
	//AddressPopUp_Disclosure
	public static By label_Name_Popup = By.id("LBG_HA_Disc_PersAddress_Popup_sort0");
	public static By label_PrimaryAddress = By.id("LBG_HA_Disc_PersAddress_Popup_sort1");
	public static By label_AddressType = By.id("LBG_HA_Disc_PersAddress_Popup_sort2");
	public static By label_Address_Popup = By.id("LBG_HA_Disc_PersAddress_Popup_sort3");
	//Transaction_Disclosure
	public static By label_TransactionAmount = By.id("LBG_HA_Disc_Transactions_sort0");
	public static By label_TxnCurrency = By.id("LBG_HA_Disc_Transactions_sort1");
	public static By label_TxnType = By.id("LBG_HA_Disc_Transactions_sort2");
	public static By label_TxnDate = By.id("LBG_HA_Disc_Transactions_sort3");
	public static By label_TxnAmtGBP = By.id("LBG_HA_Disc_Transactions_sort4");
	public static By label_TxnNote = By.id("LBG_HA_Disc_Transactions_sort5");
	public static By label_FIName = By.id("LBG_HA_Disc_Transactions_sort6");
	public static By label_Sortcode = By.id("LBG_HA_Disc_Transactions_sort7");
	public static By label_AccountName = By.id("LBG_HA_Disc_Transactions_sort8");
	public static By label_AccountNum = By.id("LBG_HA_Disc_Transactions_sort9");
	public static By label_AccountBal = By.id("LBG_HA_Disc_Transactions_sort10");
	public static By label_Opened = By.id("LBG_HA_Disc_Transactions_sort11");
	public static By label_Closed = By.id("LBG_HA_Disc_Transactions_sort12");
	public static By label_BalDate = By.id("LBG_HA_Disc_Transactions_sort13");
	public static By label_DB_CR = By.id("LBG_HA_Disc_Transactions_sort14");
	public static By label_Pre1992 = By.id("LBG_HA_Disc_Transactions_sort15");
	public static By label_AccountCurrency = By.id("LBG_HA_Disc_Transactions_sort16");
	public static By label_T_OverDB = By.id("LBG_HA_Disc_Transactions_sort17");
	public static By label_T_OverCR = By.id("LBG_HA_Disc_Transactions_sort18");
	public static By label_T_OverPeriod = By.id("LBG_HA_Disc_Transactions_sort19");
	public static By label_FINameOther = By.id("LBG_HA_Disc_Transactions_sort20");
	public static By label_SortCodeOther = By.id("LBG_HA_Disc_Transactions_sort21");
	public static By label_T_AccountNameOther = By.id("LBG_HA_Disc_Transactions_sort22");
	public static By label_T_AccountNumOther = By.id("LBG_HA_Disc_Transactions_sort23");
	//CompanyNameDetails_Disclosure
	public static By Label_MainAssociated_Company = By.id("LBG_HA_Disc_CompanyNameDetails_sort0");
	public static By Label_Status_Company = By.id("LBG_HA_Disc_CompanyNameDetails_sort1");
	public static By Label_CompanyName = By.id("LBG_HA_Disc_CompanyNameDetails_sort2");
	public static By Label_VATNumber = By.id("LBG_HA_Disc_CompanyNameDetails_sort3");
	public static By Label_Country_Company = By.id("LBG_HA_Disc_CompanyNameDetails_sort4");
	public static By Label_Business = By.id("LBG_HA_Disc_CompanyNameDetails_sort5");
	public static By Label_ReasonForAssociation_Company= By.id("LBG_HA_Disc_CompanyNameDetails_sort6");
	public static By Label_Address_Company = By.id("LBG_HA_Disc_CompanyNameDetails_sort7");
	public static By Label_Information_Company = By.id("LBG_HA_Disc_CompanyNameDetails_sort8");
	//InformationPopUp_Disclosure
	public static By Button_Information=By.xpath("//td/span[contains(text(),'Ashley')]/../../td/a/img[@alt='Information']");
	public static By Label_Name_Information= By.id("LBG_HA_Disc_PersInformation_Popup_sort0");
	public static By Label_InformationType= By.id("LBG_HA_Disc_PersInformation_Popup_sort1");
	public static By Label_ReferenceNumber= By.id("LBG_HA_Disc_PersInformation_Popup_sort2");
	public static By Label_Other= By.id("LBG_HA_Disc_PersInformation_Popup_sort3");

	//Printfiledetails
	public static By DisclosureDetails_Print= By.xpath("/html/body/h2[1]");
	public static By DisclosureDetails_Print_HAID= By.xpath("/html/body/table[1]/tbody/tr[1]/td[1]/strong");
	public static By DisclosureDetails_Print_DisclosureType= By.xpath("/html/body/table[1]/tbody/tr[1]/td[3]/strong");
	public static By DisclosureDetails_Print_ElmerIntelID= By.xpath("/html/body/table[1]/tbody/tr[1]/td[5]/strong");
	public static By DisclosureDetails_Print_BranchCode= By.xpath("/html/body/table[1]/tbody/tr[2]/td[1]/strong");
	public static By DisclosureDetails_Print_InstitutionName= By.xpath("/html/body/table[1]/tbody/tr[2]/td[3]/strong");
	public static By DisclosureDetails_Print_InstitutionAddress= By.xpath("/html/body/table[1]/tbody/tr[2]/td[5]/strong");
	public static By DisclosureDetails_Print_DisclosureDate= By.xpath("/html/body/table[1]/tbody/tr[3]/td[1]/strong");
	public static By DisclosureDetails_Print_DisclosureCode= By.xpath("/html/body/table[1]/tbody/tr[3]/td[3]/strong");
	public static By DisclosureDetails_Print_Trust= By.xpath("/html/body/table[1]/tbody/tr[3]/td[5]/strong");
	public static By DisclosureDetails_Print_Consent= By.xpath("/html/body/table[1]/tbody/tr[4]/td[1]/strong");
	public static By DisclosureDetails_Print_FurtherInformation= By.xpath("/html/body/table[1]/tbody/tr[4]/td[3]/strong");
	public static By DisclosureDetails_Print_ReasonForDisclosure= By.xpath("/html/body/table[1]/tbody/tr[5]/td[1]/strong");


	public static By DisclosureDetails_Print_PersonalNameDetails= By.xpath("/html/body/h2[2]");
	public static By DisclosureDetails_Print_MainOrAssociated= By.xpath("/html/body/table[2]/tbody/tr[1]/th[1]/strong");
	public static By DisclosureDetails_Print_Status= By.xpath("/html/body/table[2]/tbody/tr[1]/th[2]/strong");
	public static By DisclosureDetails_Print_Name= By.xpath("/html/body/table[2]/tbody/tr[1]/th[3]/strong");
	public static By DisclosureDetails_Print_Occupation= By.xpath("/html/body/table[2]/tbody/tr[1]/th[4]/strong");
	public static By DisclosureDetails_Print_Employer= By.xpath("/html/body/table[2]/tbody/tr[1]/th[5]/strong");
	public static By DisclosureDetails_Print_DOB= By.xpath("/html/body/table[2]/tbody/tr[1]/th[6]/strong");
	public static By DisclosureDetails_Print_Gender= By.xpath("/html/body/table[2]/tbody/tr[1]/th[7]/strong");
	public static By DisclosureDetails_Print_Reason= By.xpath("/html/body/table[2]/tbody/tr[1]/th[8]/strong");

	public static By DisclosureDetails_Print_CompanyNameDetails= By.xpath("/html/body/h2[3]");
	public static By DisclosureDetails_Print_CompanyMainOrAssociated= By.xpath("/html/body/table[3]/tbody/tr[1]/th[1]/strong");
	public static By DisclosureDetails_Print_CompanyStatus= By.xpath("/html/body/table[3]/tbody/tr[1]/th[2]/strong");
	public static By DisclosureDetails_Print_CompanyName= By.xpath("/html/body/table[3]/tbody/tr[1]/th[3]/strong");
	public static By DisclosureDetails_Print_CompanyNumber= By.xpath("/html/body/table[3]/tbody/tr[1]/th[4]/strong");
	public static By DisclosureDetails_Print_VATNumber= By.xpath("/html/body/table[3]/tbody/tr[1]/th[4]/strong");
	public static By DisclosureDetails_Print_Country= By.xpath("/html/body/table[3]/tbody/tr[1]/th[6]/strong");
	public static By DisclosureDetails_Print_Business= By.xpath("/html/body/table[3]/tbody/tr[1]/th[7]/strong");
	public static By DisclosureDetails_Print_CompanyReason= By.xpath("/html/body/table[3]/tbody/tr[1]/th[8]/strong");

	public static By DisclosureDetails_Print_AddressDetails= By.xpath("/html/body/h2[4]");
	public static By DisclosureDetails_Print_AddressName= By.xpath("/html/body/table[4]/tbody/tr[1]/th[1]/strong");
	public static By DisclosureDetails_Print_PrimaryAddress= By.xpath("/html/body/table[4]/tbody/tr[1]/th[2]/strong");
	public static By DisclosureDetails_Print_AddressType= By.xpath("/html/body/table[4]/tbody/tr[1]/th[3]/strong");
	public static By DisclosureDetails_Print_AddressAddress= By.xpath("/html/body/table[4]/tbody/tr[1]/th[4]/strong");


	public static By DisclosureDetails_Print_InformationDetails= By.xpath("/html/body/h2[5]");
	public static By DisclosureDetails_Print_InfoName= By.xpath("/html/body/table[5]/tbody/tr[1]/th[1]/strong");
	public static By DisclosureDetails_Print_RefNo= By.xpath("/html/body/table[5]/tbody/tr[1]/th[3]/strong");
	public static By DisclosureDetails_Print_InfoType= By.xpath("/html/body/table[5]/tbody/tr[1]/th[2]/strong");
	public static By DisclosureDetails_Print_Other= By.xpath("/html/body/table[5]/tbody/tr[1]/th[4]/strong");

	public static By DisclosureDetails_Print_TransactionDetails= By.xpath("/html/body/h2[6]");
	public static By DisclosureDetails_Print_TrxAmount= By.xpath("/html/body/table[5]/tbody/tr[1]/td[1]/strong");
	public static By DisclosureDetails_Print_TrxDate= By.xpath("/html/body/table[5]/tbody/tr[2]/td[1]/strong");
	public static By DisclosureDetails_Print_FIName= By.xpath("/html/body/table[5]/tbody/tr[3]/td[1]/strong");
	public static By DisclosureDetails_Print_AccountNumber= By.xpath("/html/body/table[5]/tbody/tr[4]/td[1]/strong");
	public static By DisclosureDetails_Print_Closed= By.xpath("/html/body/table[5]/tbody/tr[5]/td[1]/strong");
	public static By DisclosureDetails_Print_1992= By.xpath("/html/body/table[5]/tbody/tr[6]/td[1]/strong");
	public static By DisclosureDetails_Print_OverCR= By.xpath("/html/body/table[5]/tbody/tr[7]/td[1]/strong");
	public static By DisclosureDetails_Print_SortCodeOther= By.xpath("/html/body/table[5]/tbody/tr[8]/td[1]/strong");
	public static By DisclosureDetails_Print_TrxCurrency= By.xpath("/html/body/table[5]/tbody/tr[1]/td[3]/strong");
	public static By DisclosureDetails_Print_TrxAmtGBP= By.xpath("/html/body/table[5]/tbody/tr[2]/td[3]/strong");
	public static By DisclosureDetails_Print_SortCOde= By.xpath("/html/body/table[5]/tbody/tr[3]/td[3]/strong");
	public static By DisclosureDetails_Print_AccountBal= By.xpath("/html/body/table[5]/tbody/tr[4]/td[3]/strong");
	public static By DisclosureDetails_Print_BalDate= By.xpath("/html/body/table[5]/tbody/tr[5]/td[3]/strong");
	public static By DisclosureDetails_Print_AccCurrency= By.xpath("/html/body/table[5]/tbody/tr[6]/td[3]/strong");
	public static By DisclosureDetails_Print_OverPeriod= By.xpath("/html/body/table[5]/tbody/tr[7]/td[3]/strong");
	public static By DisclosureDetails_Print_AccNameOther= By.xpath("/html/body/table[5]/tbody/tr[8]/td[3]/strong");
	public static By DisclosureDetails_Print_TrxType= By.xpath("/html/body/table[5]/tbody/tr[1]/td[5]/strong");
	public static By DisclosureDetails_Print_TrxNote= By.xpath("/html/body/table[5]/tbody/tr[2]/td[5]/strong");
	public static By DisclosureDetails_Print_AccountName= By.xpath("/html/body/table[5]/tbody/tr[3]/td[5]/strong");
	public static By DisclosureDetails_Print_Opened= By.xpath("/html/body/table[5]/tbody/tr[4]/td[5]/strong");
	public static By DisclosureDetails_Print_DBOrCR= By.xpath("/html/body/table[5]/tbody/tr[5]/td[5]/strong");
	public static By DisclosureDetails_Print_OverDB= By.xpath("/html/body/table[5]/tbody/tr[6]/td[5]/strong");
	public static By DisclosureDetails_Print_FINameOther= By.xpath("/html/body/table[5]/tbody/tr[7]/td[5]/strong");
	public static By DisclosureDetails_Print_AccNumOther= By.xpath("/html/body/table[5]/tbody/tr[8]/td[5]/strong");

	public static By DisclosureDetails_Print_Orientation= By.xpath("//div[@class='greyStile']");
	//Add attachments to print
	public static By AddAttachments_PrintReport= By.id("LBG_HA_AlertDetails_AttachmentsLBG_HA_AlertDetails_Attachments_Submit0_spanicon");

	public static By Print_HAID= By.xpath("/html/body/table[1]/tbody/tr[1]/td[1]/strong");
	public static By Print_AlertType= By.xpath("/html/body/table[1]/tbody/tr[1]/td[3]/strong");
	public static By Print_AlertSubType= By.xpath("/html/body/table[1]/tbody/tr[1]/td[5]/strong");
	public static By Print_Domain= By.xpath("/html/body/table[1]/tbody/tr[2]/td[1]/strong");
	public static By Print_CustomerId= By.xpath("/html/body/table[1]/tbody/tr[3]/td[1]/strong");
	public static By Print_CustomerName= By.xpath("/html/body/table[1]/tbody/tr[3]/td[3]/strong");
	public static By Print_OriginalScore= By.xpath("/html/body/table[1]/tbody/tr[3]/td[5]/strong");
	public static By Print_CreatedOn= By.xpath("/html/body/table[1]/tbody/tr[4]/td[1]/strong");
	public static By Print_EventDate= By.xpath("/html/body/table[1]/tbody/tr[4]/td[3]/strong");
	public static By Print_RankedScore= By.xpath("/html/body/table[1]/tbody/tr[4]/td[5]/strong");
	public static By Print_AlertStatus= By.xpath("/html/body/table[1]/tbody/tr[5]/td[1]/strong");
	public static By Print_StatusDate= By.xpath("/html/body/table[1]/tbody/tr[5]/td[3]/strong");
	public static By Print_PreviousStatus= By.xpath("/html/body/table[1]/tbody/tr[5]/td[5]/strong");
	public static By Print_UCAType= By.xpath("/html/body/table[1]/tbody/tr[6]/td[1]/strong");
	public static By Print_UCASubType= By.xpath("/html/body/table[1]/tbody/tr[6]/td[3]/strong");
	public static By Print_FID= By.xpath("/html/body/table[1]/tbody/tr[6]/td[5]/strong");
	public static By Print_SortBranch= By.xpath("/html/body/table[1]/tbody/tr[7]/td[1]/strong");
	public static By Print_BranchAddress= By.xpath("/html/body/table[1]/tbody/tr[7]/td[3]/strong");
	public static By Print_BranchCode= By.xpath("/html/body/table[1]/tbody/tr[7]/td[5]/strong");
	public static By Print_AccountID= By.xpath("/html/body/table[1]/tbody/tr[8]/td[1]/strong");
	public static By Print_AccountNumber= By.xpath("/html/body/table[1]/tbody/tr[8]/td[3]/strong");
	public static By Print_Branch= By.xpath("/html/body/table[1]/tbody/tr[8]/td[5]/strong");
	public static By Print_AccountOpened= By.xpath("/html/body/table[1]/tbody/tr[9]/td[1]/strong");
	public static By Print_ProductType= By.xpath("/html/body/table[1]/tbody/tr[9]/td[3]/strong");

	public static By Print_Value_HAID= By.xpath("/html/body/table[1]/tbody/tr[1]/td[2]");
	public static By Print_Value_AlertType= By.xpath("/html/body/table[1]/tbody/tr[1]/td[4]");
	public static By Print_Value_AlertSubType= By.xpath("/html/body/table[1]/tbody/tr[1]/td[6]");
	public static By Print_Value_Domain= By.xpath("/html/body/table[1]/tbody/tr[2]/td[2]");
	public static By Print_Value_CustomerId= By.xpath("/html/body/table[1]/tbody/tr[3]/td[2]");
	public static By Print_Value_CustomerName= By.xpath("/html/body/table[1]/tbody/tr[3]/td[4]");
	public static By Print_Value_OriginalScore= By.xpath("/html/body/table[1]/tbody/tr[3]/td[6]");
	public static By Print_Value_CreatedOn= By.xpath("/html/body/table[1]/tbody/tr[4]/td[2]");
	public static By Print_Value_EventDate= By.xpath("/html/body/table[1]/tbody/tr[4]/td[4]");
	public static By Print_Value_RankedScore= By.xpath("/html/body/table[1]/tbody/tr[4]/td[6]");
	public static By Print_Value_AlertStatus= By.xpath("/html/body/table[1]/tbody/tr[5]/td[2]");
	public static By Print_Value_StatusDate= By.xpath("/html/body/table[1]/tbody/tr[5]/td[4]");
	public static By Print_Value_PreviousStatus= By.xpath("/html/body/table[1]/tbody/tr[5]/td[6]");
	public static By Print_Value_UCAType= By.xpath("/html/body/table[1]/tbody/tr[6]/td[2]");
	public static By Print_Value_UCASubType= By.xpath("/html/body/table[1]/tbody/tr[6]/td[4]");
	public static By Print_Value_FID= By.xpath("/html/body/table[1]/tbody/tr[6]/td[6]");
	public static By Print_Value_SortBranch= By.xpath("/html/body/table[1]/tbody/tr[7]/td[2]");
	public static By Print_Value_BranchAddress= By.xpath("/html/body/table[1]/tbody/tr[7]/td[4]");
	public static By Print_Value_BranchCode= By.xpath("/html/body/table[1]/tbody/tr[7]/td[6]");
	public static By Print_Value_AccountID= By.xpath("/html/body/table[1]/tbody/tr[8]/td[2]");
	public static By Print_Value_AccountNumber= By.xpath("/html/body/table[1]/tbody/tr[8]/td[4]");
	public static By Print_Value_Branch= By.xpath("/html/body/table[1]/tbody/tr[8]/td[6]");
	public static By Print_Value_AccountOpened= By.xpath("/html/body/table[1]/tbody/tr[9]/td[2]");
	public static By Print_Value_ProductType= By.xpath("/html/body/table[1]/tbody/tr[9]/td[4]");


	public static By Print_AlertSource= By.xpath("/html/body/table[2]/tbody/tr[2]/td[1]");
	public static By Print_Scenario= By.xpath("/html/body/table[2]/tbody/tr[2]/td[2]");
	public static By Print_AccountNumberAlertTriggers= By.xpath("/html/body/table[2]/tbody/tr[2]/td[3]");
	public static By Print_SortCode= By.xpath("/html/body/table[2]/tbody/tr[2]/td[4]");

	public static By Print_Date= By.xpath("/html/body/table[3]/tbody/tr[2]/td[1]");
	public static By Print_Action= By.xpath("/html/body/table[3]/tbody/tr[2]/td[2]");
	public static By Print_State= By.xpath("/html/body/table[3]/tbody/tr[2]/td[3]");
	public static By Print_PerformedBy= By.xpath("/html/body/table[3]/tbody/tr[2]/td[4]");
	public static By Print_Comment= By.xpath("/html/body/table[3]/tbody/tr[2]/td[5]");

	public static By Print_AttachmentsName= By.xpath("/html/body/table[4]/tbody/tr[2]/td[1]");

	public static By Print_NoAT= By.xpath("//html/body/text()[1]");
	public static By Print_NoComments= By.xpath("//html/body/text()[2]");
	public static By Print_NoAttachments= By.xpath("//html/body/text()[3]");
	public static By button_Update=By.xpath("//a[span='Update']");

	public static By AlertDetailsSummary_Value_OriginalScore=By.xpath("//span[contains(@class,'pairRight') and contains(@class,'OriginalScore')]");
	public static By AlertDetailsSummary_Value_AlertType=By.xpath("//span[contains(@class,'pairRight') and contains(@class,'AlertType')]");
	public static By AlertDetailsSummary_Value_AlertSubType=By.xpath("//span[contains(@class,'pairRight') and contains(@class,'TypeSubType')]");
	public static By AlertDetailsSummary_Value_AlertStatus=By.xpath("//span[contains(@class,'pairRight') and contains(@class,'ExternalAlertStatus')]");
	public static By AlertDetailsSummary_Value_AlertPreviousStatus=By.xpath("//span[contains(@class,'pairRight') and contains(@class,'ExtAlertPrevStatus')]");
	public static By AlertDetailsSummary_Value_UCAType=By.xpath("//span[contains(@class,'pairRight') and contains(@class,'LbgUcaType')]");
	public static By AlertDetailsSummary_Value_UCASubType=By.xpath("//span[contains(@class,'pairRight') and contains(@class,'LbgUcaSubType')]");
	public static By AlertDetailsSummary_Value_FID=By.xpath("//span[contains(@class,'pairRight') and contains(@class,'FID')]");
	public static By AlertDetailsSummary_Value_CustomerName=By.xpath("//span[contains(@class,'pairRight') and contains(@class,'Name')]");
	public static By AlertDetailsSummary_Value_Address=By.xpath("//span[contains(@class,'pairRight') and contains(@class,'BranchAddress')]");
	public static By AlertDetailsSummary_Value_CustomerID=By.xpath("//span[contains(@class,'pairRight') and contains(@class,'CustomerSourceRefID')]");
	public static By AlertDetailsSummary_Value_CreatedDate=By.xpath("//span[contains(@class,'pairRight') and contains(@class,'CreatedOn')]");
	public static By AlertDetailsSummary_Value_ReportingBranch=By.xpath("//span[contains(@class,'pairRight') and contains(@class,'ReportingBranch')]");
	public static By AlertDetailsSummary_Value_AccountID=By.xpath("//span[contains(@class,'pairRight') and contains(@class,'AccSrcID')]");
	public static By AlertDetailsSummary_Value_AccountOpened=By.xpath("//span[contains(@class,'pairRight') and contains(@class,'AccountOpened')]");
	public static By AlertDetailsSummary_Value_EventDate=By.xpath("//span[contains(@class,'pairRight') and contains(@class,'EventDate')]");
	public static By AlertDetailsSummary_Value_ExtStatusDate=By.xpath("//span[contains(@class,'pairRight') and contains(@class,'ExtAlertStatusDate')]");
	public static By AlertDetailsSummary_Value_ProductType=By.xpath("//span[contains(@class,'pairRight') and contains(@class,'ProductType')]");
	public static By AlertDetailsSummary_Value_RankedScore=By.xpath("//span[contains(@class,'pairRight') and contains(@class,'RankedScore')]");
	public static By AlertDetailsSummary_Value_Branch=By.xpath("(//span[contains(@class,'pairRight') and contains(@class,'HA_Branch')])[3]");
	public static By AlertDetailsSummary_Value_BranchTNTCode=By.xpath("(//span[contains(@class,'pairRight') and contains(@class,'HA_Branch')])[2]");
	public static By AlertDetailsSummary_Value_AccountNumber=By.xpath("//span[contains(@class,'pairRight') and contains(@class,'AccountNumber')]");
	public static By AlertDetailsSummary_Value_Domain=By.xpath("//span[contains(@class,'pairRight') and contains(@class,'Domain')]");

	//Historic Customer Details
	
	public static By cutomerId    =By.cssSelector("span.pairRight.fieldspan_LBG_HA_CustomerDetailsID a");
	public static String alertIDLink="//*[text()='X']//parent::a";
	public static By navigateBack=By.xpath("//span[contains(@class,'icon-arrow-left')]");
	public static By getAlertTitle=By.xpath("//*[@class='cs-heading-navigation']//h1");
	public static By disclosureHeader=By.xpath("//a[text()='Disclosure Details']");
	public static By companyNameDts=By.xpath("//a[text()='Company Name Details']");
	public static By transationDtlsHeader=By.xpath("//a[text()='Transactions']");
	public static By customerIDLink=By.xpath("//a[contains(@title,'Customer ID')]");
	public static By historicCustomerDtls=By.xpath("//a[text()='Historic Customer Details']");
	public static By FIDlink=By.xpath("//a[contains(@title,'FID')]");
	public static By accoutnIDLink=By.xpath("//a[contains(@title,'Account Number')]");
	public static By historicAcntDtls=By.xpath("//a[text()='Historic Account Details']");
	public static By historicAlert=By.xpath("//a[text()='Historic Alert']");
	public static By companyName=By.xpath("//input[contains(@id,'CompanyName')]");
	public static By foreName=By.xpath("//input[contains(@id,'Forename')]");
	public static By lastName=By.xpath("//input[contains(@id,'Lastname')]");
	public static By historicAlertList=By.xpath("//table[@id='LBG_HA_HistoricAlertAccount_listTable']");
	
}