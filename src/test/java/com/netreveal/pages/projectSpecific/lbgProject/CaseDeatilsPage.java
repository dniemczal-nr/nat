package com.netreveal.pages.projectSpecific.lbgProject;

import org.openqa.selenium.By;

public class CaseDeatilsPage {

	//dropdown
	public static By dropdown_Org_Unit=By.name("ORGANIZATION_UNIT");
	public static By dropdown_Org_Unit_Selected = By
			.xpath("//select[contains(@name,'ORG')]/option[@selected='selected']");
	public static By dropdown_Action	=By.xpath("//select[@name='ACTION']");
	
	
	//Label
	public static By label_Type_Or_SubType = By.xpath(
			"//td/span[contains(@class,'TypeSubType') and contains(@class,'Right')]//select//option[@selected='selected'] | //span[contains(@class,'TypeSubType')]//span");

	public static By Tab_Customer=By.xpath("//a[text()='Customers']");
	public static By Tab_AssociatecParties=By.xpath("//a[text()='Other Associated Parties']");
	
	public static By Expand_CaseManagement =By.xpath("//a[contains(@id,'CaseManagement')]");
    public static By AssignedTo            =By.xpath("//span[contains(@class,'AssignedTo')]/span");
		
}
