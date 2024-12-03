package com.netreveal.pages.projectSpecific.lbgProject;

import org.openqa.selenium.By;

public class AccountsPage {
	public static By input_Account_Number=By.name("ACCOUNT_SOURCE_REF_ID");
	public static By input_Account_Name=By.name("ACCOUNT_NAME");
	public static By input_Customer_Name=By.name("CUSTOMER_NAME");
	public static By input_Customer_Id=By.name("CUSTOMER_SOURCE_REF_ID");
	public static By input_Branch_Name=By.name("BRANCH_NAME");
	public static By input_Sort_Code=By.name("SORT_CODE");
	public static By input_Relationship_Manger=By.name("RELATIONSHIP_MANAGER");
	
	//button
	public static By button_Clear=By.xpath("//a[span='Clear']");
	public static By button_Search=By.xpath("//a[span='Search']");
	//public static By mousehoverLinkingSingleCaseorAlert=By.xpath("//img[contains(@alt,'MainActionButton')]");
	//public static By mousehoverLinkingSingleCaseorAlert=By.xpath("//*[@id='EIM_EntityDetails_ToolbarLBG_EIM_Toolbar_MainActionButton200_dd_icon']");
	public static By mousehoverLinkingSingleCaseorAlert=By.xpath("//div[@id='topButtons-EIM_EntityDetails_Toolbar']//div[contains(@class,'group-right')]//span[contains(@class,'iconbutton iconbuttonTopLevel')]");


	public static By Disable_LinkToNewCase=By.xpath("//*[@title='Link entity to new case']");
	public static By Disable_LinkToCurrentCase=By.xpath("//*[@title='Link entity to current case']");
	public static By Disable_LinkToExistingCase=By.xpath("//*[@title='Link entity to existing case']");
	public static By Disable_LinkToNewAlert=By.xpath("//*[@title='Link entity to new alert']");
	public static By Disable_LinkToCurrentAlert=By.xpath("//*[@title='Link entity to current alert']");


	public static By imgbuttoon_LinkSelectedAccountsToCurrentCase=By.xpath("//span/img[contains(@alt,'Link selected account(s) to')]");
	public static By imgbuttoon_LinkSelectedAccountsToCurrentCase1=By.xpath("//*[@id=\"LBG_EIM_SearchAccountResultsEIM_AlertEntitiesAccounts_LinkToExistingCase_13_spanicon\"]/img");
	public static By imgbuttoon_LinkSelectedAccountsToCurrentAlert=By.xpath("//span/img[@alt='Link selected account(s) to the current alert']");
	public static By imgbutton_ViewFullDetails=By.xpath("//img[@alt='View Full Details']");
	public static By imgbutton_Create_Case_FOr_Selected_Accounts=By.xpath("//*[@id='LBG_EIM_SearchAccountResultsEIM_AlertEntities_CreateCaseLinkAccounts1_spanicon']/img");
	public static By imgbutton_Create_Alert_FOr_Selected_Accounts=By.xpath("//a[@class='menuClickPoint']/img[@alt='Create new alert on selected account(s)']|//a[@title='Create an Alert on this Account']");
	public static By imgbuttoon_LinkSelectedAccountsToExistingCase=By.xpath("//span/img[@alt='Link selected account(s) to an existing case']");
	
	public static By option_Create_Case_AML_Suspicious_Accounts=By.xpath("//*[@id='LBG_EIM_SearchAccountResultsAML_SA_AlertEntities_CreateCaseLinkAccountsOneClickEIM_AlertEntities_CreateCaseLinkAccounts20_spanicon']");
	public static By option_Create_Alert_AML_MAnual_SAR=By.xpath("//a[span='AML - Manual SAR' and contains(@id,'CreateAlertLinkAcc')]");
	//plus button
	public static By plusbutton_OtherAccountAttributes=By.xpath("//a[contains(@id,'SearchAccountAttributesPartition')]");
	//label
	public static By label_SortCode=By.xpath("//span[contains(@class,'Right') and contains(@class,'SortCode')]");
	public static By label_Org_Unit=By.xpath("//span[contains(@class,'Right') and contains(@class,'OrgUnit')]");
	public static By label_Open_For=By.xpath("//span[contains(@class,'Right') and contains(@class,'OpenFor')]");
	//link
	public static By link_BranchName=By.xpath("//span[contains(@class,'Right') and contains(@class,'BranchName')]/a/b");
	public static By link_Relationship_Manager=By.xpath("//span[contains(@class,'Right') and contains(@class,'RelationshipManager')]/a/b");
	//dropdown
	public static By dropdown_Account_Type=By.name("ACCOUNT_TYPE_CODE");
	public static By dropdown_Organization_Unit=By.name("ORGUNIT_ID");
	public static By dropdown_Open_For=By.name("OPEN_FOR_RANGE");
	//table
	public static By table_cell_AccountID=By.xpath("//td[contains(@class,'ACCOUNT_SOURCE_REF_ID')]/a");
	public static By table_cell_AccountType=By.xpath("//td[contains(@class,'ACCOUNT_TYPE')]");
	public static By table_cell_AccountName=By.xpath("//td[contains(@class,'ACCOUNT_NAME')]");
	public static By table_cell_CustomerName=By.xpath("//td[contains(@class,'CUSTOMER_NAME')]/a");
	public static By table_cell_Dormant_Account=By.xpath("//td[contains(@class,'DORMANT_STATUS_FLAG')]");
	
	//checkbox
	public static By checkbox_Dormant_Flag=By.xpath("//input[contains(@id,'DORMANT_STATUS_FLAG') and @type='checkbox']");
	public static By account_details_Create_Case=By.xpath("//span/img[@alt='Create new case on Account']");
	public static By account_details_Create_Alert=By.xpath("//span/img[@alt='Create an Alert on this Account']");
	public static By account_details_Create_Case_dropdown = By.xpath("//*[@id='LBG_AML_SubjectAccountCasesEIM_SubjectAccountCasesCreateCaseAndLink_12_dd_icon']");
	public static By account_details_Create_Case_ManualSAR = By.xpath("//*[@id='LBG_AML_SubjectAccountCasesLBG_AML_SubjectAccountCasesCreateCaseAndLinkOneClick_ManualSAR_1EIM_SubjectAccountCasesCreateCaseAndLink_140']");

	public static By dropdown_LinkAccToCurrentCase = By.id("EIM_EntityDetails_ToolbarEIM_Toolbar_LinkEntityToCurrentCase_1LBG_EIM_Toolbar_MainActionButton20");
	//public static By imgbutton_Link_To_Case = By.xpath("//*[@alt='MainActionButton']");
	public static By imgbutton_Link_To_Case = By.xpath("//img[@alt='MainActionButton']"); //xpath modified by BAE
	public static By AlertDescription=By.xpath("//th[contains(@class,'DESCRIPTION')]");
	public static By selectAccountcheckbox=By.xpath("(//label[contains(@for,'checkedRow')])[1]");
	public static By createAlertOnSelectedAccount=By.xpath("//img[@alt='Create new alert on selected account(s)']");
	public static By createCaseOnSelectedAccount=By.xpath("//img[@alt='Create cases on selected account(s)']");
}

