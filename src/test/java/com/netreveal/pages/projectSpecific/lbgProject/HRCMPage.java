package com.netreveal.pages.projectSpecific.lbgProject;

import org.openqa.selenium.By;

public class HRCMPage {
	public static By input_Account_Number=By.name("ACCOUNT_SOURCE_REF_ID");

	
	//button
	public static By button_Clear=By.xpath("");
	//plus button
	public static By plusbutton_OtherAccountAttributes=By.xpath("");
	//label
	public static By label_HRCMCases_Triage=By.xpath("//a[@id='LBG_AML_HRCMCases_Triagetab']");
	public static By label_HRCMCases_RiskReview=By.xpath("//a[@id='LBG_AML_HRCMCases_RiskReviewtab']");
	public static By label_HRCMCases_SignOff=By.xpath("//a[@id='LBG_AML_HRCMCases_SignOfftab']");
	public static By label_HRCMCases_Terminate=By.xpath("//a[@id='LBG_AML_HRCMCases_Terminatetab']");

	public static By label_CaseIdentifier=By.xpath("//div[normalize-space()='Case Identifier']");
	public static By label_Category=By.xpath("//div[normalize-space()='Category']");
	public static By label_CreatedOn=By.xpath("//div[normalize-space()='Created On']");
	public static By label_AssignedTo=By.xpath("//div[normalize-space()='Assigned To']");
	public static By label_AgeInDays=By.xpath("//div[normalize-space()='Age in Days']");
	public static By label_MainSubject=By.xpath("//div[normalize-space()='Main Subject']");
	public static By label_CustomerType=By.xpath("//div[normalize-space()='Customer Type']");
	public static By label_Status=By.xpath("//div[normalize-space()='Status']");
	public static By label_PreviousStatus=By.xpath("//div[normalize-space()='Previous Status']");
	public static By label_PreviousPreviousStatus=By.xpath("//div[normalize-space()='Previous Previous Status']");
	public static By label_LastMovedFromPending=By.xpath("//div[@id='LBG_AML_HRCMCases_Terminate_interactiveListTable_processing']");
	public static By label_SentToRiskReview=By.xpath("//div[normalize-space()='Sent to Risk Review?']");
	public static By label_SentForSignOff=By.xpath("//div[normalize-space()='Sent for Sign Off?']");


	//link
	public static By link_BranchName=By.xpath("");
	public static By link_Relationship_Manager=By.xpath("");

	//table
	public static By table_cell_AccountID=By.xpath("");

	//checkbox
	public static By checkbox_Dormant_Flag=By.xpath("");
	
	//--->17thMay 2022 BAE
	public static By button_Audit=By.xpath("//*[contains(@id, 'Audit')]");
	public static By dropdown_Action=By.xpath("//select[contains(@id, '__ACTION')]");
	public static By input_Performed_Between_Today=By.xpath("//button[text()=\"Today\"]");
	public static By input_Performed_Between_To=By.xpath("//*[contains(@title,'To')]");
	public static By label_AuditLog_Action=By.xpath("//tr[contains(@id, 'row0')]/td[2]");

}

