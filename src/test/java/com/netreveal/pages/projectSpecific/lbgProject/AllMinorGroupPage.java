package com.netreveal.pages.projectSpecific.lbgProject;

import org.openqa.selenium.By;

public class AllMinorGroupPage {
	
	//input
	public static By input_Name		=By.name("MINORGROUP_NAME");
	public static By input_Minor_Group_ID=By.name("MINORGROUP_IDENTIFIER");
	public static By input_Description		=By.name("DESCRIPTION");
	public static By input_CreatedBy		=By.name("allMinor.CREATED_BY");
	public static By input_AssignedTo		=By.name("allMinor.ASSIGNED_TO");
	public static By input_Age_From	=By.name("INVESTIGATION_LENGTH_FROM");
	public static By input_Age_To	=By.name("INVESTIGATION_LENGTH_TO");
	public static By input_Closed_From		=By.name("CLOSED_TIMESTAMP_FROM");
	public static By input_Closed_To		=By.name("CLOSED_TIMESTAMP_TO");
	

	//dropdown
	public static By dropdown_Minor_Group_Status=By.name("STATUS_CODE");
	public static By dropdown_Type_Sub_Type=By.name("DOMAIN_ID");
	public static By dropdown_Org_Unit=By.name("ORG_UNIT_ID");
	public static By dropdown_Risk=By.name("RISK");
	public static By dropdown_Priority=By.name("PRIORITY");
	public static By dropdown_NumberOfCases=By.name("RANGE_NAME");
	
	//button
	
	public static By button_Clear	=By.id("clear_spanicon");
	public static By button_Search	=By.id("Search_spanicon");
	public static By button_Next	=By.xpath("//a[text()='Next']");
	public static By imgbutton_Cases=By.xpath("//span[text()='Cases']/img");
	public static By imgbutton_LinkCaseToMinorGroup=By.xpath("//img[@alt='Link another Case to this Minor Group']");
	//table
	//All minor group search result table
	public static By table_column_Name=By.xpath("//td[contains(@class,'Name')]/a");
	public static By table_column_Status=By.xpath("//td[contains(@class,'Status')]");
	public static By table_column_Type_SubType=By.xpath("//td[contains(@class,'TypeSubType')]");
	public static By table_column_NoOfCases=By.xpath("//td[contains(@class,'NumCases')]");
	public static By table_column_AssignedTo=By.xpath("//td[contains(@class,'AssignedTo')]");
	public static By table_column_MinorGroup_Age=By.xpath("//td[contains(@class,'InvestigationLength')]");
	public static By table_column_Due_Date=By.xpath("//td[contains(@class,'DueDate')]");
	public static By table_column_Org_Unit=By.xpath("//td[contains(@class,'Orgunit')]");
	//MinorGroup Linked Cases table
	public static By table_column_Case_Name=By.xpath("//td[contains(@class,'NAME')]");
	public static By table_column_Case_ID  =By.xpath("//td[contains(@class,'CASE_IDENTIFIER')]");
	public static By table_column_Unlink =By.xpath("//td[contains(@class,'UNLINK_IMG_SRC')]");
	//td//img[@alt='Unlink Case']
	//label
	public static By label_Identifier=By.xpath("//span[contains(@class,'Identifier') and contains(@class,'Right')]");
	public static By label_Closed_On=By.xpath("//span[contains(@class,'ClosedOn') and contains(@class,'Right') ]");
	
}
