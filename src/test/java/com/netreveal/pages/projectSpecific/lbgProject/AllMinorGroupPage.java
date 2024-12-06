package com.netreveal.pages.projectSpecific.lbgProject;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.pages.HomePage;
import org.openqa.selenium.By;

import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.WebElement;

public class AllMinorGroupPage extends CommonNetRevealPage<HomePage> {
	


		@FindBy(name = "MINORGROUP_NAME")
		public static WebElement input_Name;
		@FindBy(name = "MINORGROUP_IDENTIFIER")
		public static WebElement input_Minor_Group_ID;
		@FindBy(name = "DESCRIPTION")
		public static WebElement input_Description;
		@FindBy(name = "allMinor.CREATED_BY")
		public static WebElement input_CreatedBy;
		@FindBy(name = "allMinor.ASSIGNED_TO")
		public static WebElement input_AssignedTo;
		@FindBy(name = "INVESTIGATION_LENGTH_FROM")
		public static WebElement input_Age_From;
		@FindBy(name = "INVESTIGATION_LENGTH_TO")
		public static WebElement input_Age_To;
		@FindBy(name = "CLOSED_TIMESTAMP_FROM")
		public static WebElement input_Closed_From;
		@FindBy(name = "CLOSED_TIMESTAMP_TO")
		public static WebElement input_Closed_To;

		//dropdown
		@FindBy(name = "STATUS_CODE")
		public static WebElement dropdown_Minor_Group_Status;
		@FindBy(name = "DOMAIN_ID")
		public static WebElement dropdown_Type_Sub_Type;
		@FindBy(name = "ORG_UNIT_ID")
		public static WebElement dropdown_Org_Unit;
		@FindBy(name = "RISK")
		public static WebElement dropdown_Risk;
		@FindBy(name = "PRIORITY")
		public static WebElement dropdown_Priority;
		@FindBy(name = "RANGE_NAME")
		public static WebElement dropdown_NumberOfCases;

		//button
		@FindBy(id = "clear_spanicon")
		public static WebElement button_Clear;
		@FindBy(id = "Search_spanicon")
		public static WebElement button_Search;
		@FindBy(xpath = "//a[text()='Next']")
		public static WebElement button_Next;
		@FindBy(xpath = "//span[text()='Cases']/img")
		public static WebElement imgbutton_Cases;
		@FindBy(xpath = "//img[@alt='Link another Case to this Minor Group']")
		public static WebElement imgbutton_LinkCaseToMinorGroup;

		//table
		//All minor group search result table
		@FindBy(xpath = "//td[contains(@class,'Name')]/a")
		public static WebElement table_column_Name;
		@FindBy(xpath = "//td[contains(@class,'Status')]")
		public static WebElement table_column_Status;
		@FindBy(xpath = "//td[contains(@class,'TypeSubType')]")
		public static WebElement table_column_Type_SubType;
		@FindBy(xpath = "//td[contains(@class,'NumCases')]")
		public static WebElement table_column_NoOfCases;
		@FindBy(xpath = "//td[contains(@class,'AssignedTo')]")
		public static WebElement table_column_AssignedTo;
		@FindBy(xpath = "//td[contains(@class,'InvestigationLength')]")
		public static WebElement table_column_MinorGroup_Age;
		@FindBy(xpath = "//td[contains(@class,'DueDate')]")
		public static WebElement table_column_Due_Date;
		@FindBy(xpath = "//td[contains(@class,'Orgunit')]")
		public static WebElement table_column_Org_Unit;

		//MinorGroup Linked Cases table
		@FindBy(xpath = "//td[contains(@class,'NAME')]")
		public static WebElement table_column_Case_Name;
		@FindBy(xpath = "//td[contains(@class,'CASE_IDENTIFIER')]")
		public static WebElement table_column_Case_ID;
		@FindBy(xpath = "//td[contains(@class,'UNLINK_IMG_SRC')]")
		public static WebElement table_column_Unlink;

		//label
		@FindBy(xpath = "//span[contains(@class,'Identifier') and contains(@class,'Right')]")
		public static WebElement label_Identifier;
		@FindBy(xpath = "//span[contains(@class,'ClosedOn') and contains(@class,'Right') ]")
		public static WebElement label_Closed_On;
}
