package com.netreveal.pages.projectSpecific.lbgProject;

import org.openqa.selenium.By;

public class CreateUserPage {
	
	/*input fields*/
	public static By input_Login=By.name("LOGIN");
	public static By input_Password=By.name("PASSWORD");
	public static By input_ConfirmPassword=By.name("CONFIRM_PASSWORD");
	public static By input_Title=By.name("TITLE");
	public static By input_FirstName=By.name("FIRST_NAME");
	public static By input_LastName=By.name("LAST_NAME");
	public static By input_Addres1=By.name("ADDRESS1");
	public static By input_Address2=By.name("ADDRESS2");
	public static By input_Location=By.name("LOCATION");
	public static By input_Fax=By.name("FAX");
	public static By input_Phone=By.name("PHONE");
	public static By input_Email=By.name("EMAIL");
	public static By input_Mobile=By.name("MOBILE");
	public static By input_Memo=By.name("MEMO");
	public static By input_PasswordExpiryDays=By.name("PWD_EXPIRY_PERIOD");
	public static By input_ExernalId=By.name("EXTERNAL_ID");
	
	public static By input_LoginNameFilter=By.xpath("//input[contains(@id,'Users_Login')]");
	
	//checkBox
	public static By checkbox_ForceChangePassword=By.id("checkbox_base_UserCreateSection__base_Users_ForceChgPassword");
	public static By checkbox_NeverDiabled=By.id("checkbox_base_UserCreateSection__base_Users_NeverDisabled");
	public static By checkbox_LDAP_Sync=By.id("checkbox_base_UserCreateSection__base_Users_LdapSync");
	
	
	//DropDown
	public static By dropdown_AdminGroup=By.name("ADMIN_GROUP_OWNER_ID");
	public static By dropdown_timeZone=By.name("TIME_ZONE");
	public static By dropdown_Country=By.name("COUNTRY_CODE");
	public static By dropdown_Language=By.name("LANGUAGE_CODE");
	public static By dropdown_HomePage=By.name("HOME_PAGE_ID");
	public static By dropdown_SecurityClassification=By.name("SECURITY_CLASSIFICATION");
	
	public static By dropdown_AllGroup=By.name("LIST_FROM");
	
	//button
	public static By button_Save=By.xpath("//*[@id='save']");
	public static By button_Filter=By.xpath("//a[span='Filters']");
	public static By button_ClearFilter=By.xpath("//a[span='Clear Filters']");
	//Labels
	public static By label_SuccessMessage=By.xpath("//div[@class='success']");
	public static By label_AllGroupsSection=By.xpath("//div[@class='fromList']/label[text()='All Groups']");
	public static By label_MemberOfSection=By.xpath("//div[@class='toList']/label[text()='Member of']");
	public static By label_SelectedGroupsList=By.xpath("//select[@id='base_UserDetailGroups__toListField']");
	
	//Links
	public static By link_Details=By.xpath("//div[contains(@id,'outerSectionbase')]//a[text()='Details']");
	public static By link_Groups=By.xpath("//div[contains(@id,'outerSectionbase')]//a[text()='Groups']");
	public static By link_Roles=By.xpath("//div[contains(@id,'outerSectionbase')]//a[text()='Roles']");
	public static By link_ChangePassword=By.xpath("//div[contains(@id,'outerSectionbase')]//a[text()='Change Password']");
	public static By link_Sessions=By.xpath("//div[contains(@id,'outerSectionbase')]//a[text()='Sessions']");
	public static By link_AuditLog=By.xpath("//div[contains(@id,'outerSectionbase')]//a[text()='Audit Log']");
	public static By link_EffectivePermissions=By.xpath("//div[contains(@id,'outerSectionbase')]//a[text()='Effective Permissions']");

	public static By link_Users=By.xpath("//*[@id='42426']");
	
	public static By link_LoginName_tableCell=By.xpath("//td[contains(@class,'LOGIN')]/a");
	//Arrow
	public static By arrowbutton_Right=By.xpath("//*[@id='arrows']/span[1]");
	
	
}
