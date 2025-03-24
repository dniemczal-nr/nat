package com.netreveal.pages.projectSpecific.lbgProject;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.pages.HomePage;
//import org.openqa.selenium.By;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.WebElement;

public class CreateUserPage extends CommonNetRevealPage<HomePage> {


    @FindBy(name = "LOGIN")
    public static WebElement input_Login;

    @FindBy(name = "PASSWORD")
    public static WebElement input_Password;

    @FindBy(name = "CONFIRM_PASSWORD")
    public static WebElement input_ConfirmPassword;

    @FindBy(name = "TITLE")
    public static WebElement input_Title;

    @FindBy(name = "FIRST_NAME")
    public static WebElement input_FirstName;

    @FindBy(name = "LAST_NAME")
    public static WebElement input_LastName;

    @FindBy(name = "ADDRESS1")
    public static WebElement input_Addres1;

    @FindBy(name = "ADDRESS2")
    public static WebElement input_Address2;

    @FindBy(name = "LOCATION")
    public static WebElement input_Location;

    @FindBy(name = "FAX")
    public static WebElement input_Fax;

    @FindBy(name = "PHONE")
    public static WebElement input_Phone;

    @FindBy(name = "EMAIL")
    public static WebElement input_Email;

    @FindBy(name = "MOBILE")
    public static WebElement input_Mobile;

    @FindBy(name = "MEMO")
    public static WebElement input_Memo;

    @FindBy(name = "PWD_EXPIRY_PERIOD")
    public static WebElement input_PasswordExpiryDays;

    @FindBy(name = "EXTERNAL_ID")
    public static WebElement input_ExernalId;

    @FindBy(xpath = "//input[contains(@id,'Users_Login')]")
    public static WebElement input_LoginNameFilter;

    // CheckBox
    @FindBy(id = "checkbox_base_UserCreateSection__base_Users_ForceChgPassword")
    public static WebElement checkbox_ForceChangePassword;

    @FindBy(id = "checkbox_base_UserCreateSection__base_Users_NeverDisabled")
    public static WebElement checkbox_NeverDiabled;

    @FindBy(id = "checkbox_base_UserCreateSection__base_Users_LdapSync")
    public static WebElement checkbox_LDAP_Sync;

    // DropDown
    @FindBy(name = "ADMIN_GROUP_OWNER_ID")
    public static WebElement dropdown_AdminGroup;

    @FindBy(name = "TIME_ZONE")
    public static WebElement dropdown_timeZone;

    @FindBy(name = "COUNTRY_CODE")
    public static WebElement dropdown_Country;

    @FindBy(name = "LANGUAGE_CODE")
    public static WebElement dropdown_Language;

    @FindBy(name = "HOME_PAGE_ID")
    public static WebElement dropdown_HomePage;

    @FindBy(name = "SECURITY_CLASSIFICATION")
    public static WebElement dropdown_SecurityClassification;

    @FindBy(name = "LIST_FROM")
    public static WebElement dropdown_AllGroup;

    // Button
    @FindBy(xpath = "//*[@id='save']")
    public static WebElement button_Save;

    @FindBy(xpath = "//a[span='Filters']")
    public static WebElement button_Filter;

    @FindBy(xpath = "//a[span='Clear Filters']")
    public static WebElement button_ClearFilter;

    // Labels
    @FindBy(xpath = "//div[@class='success']")
    public static WebElement label_SuccessMessage;

    @FindBy(xpath = "//div[@class='fromList']/label[text()='All Groups']")
    public static WebElement label_AllGroupsSection;

    @FindBy(xpath = "//div[@class='toList']/label[text()='Member of']")
    public static WebElement label_MemberOfSection;

    @FindBy(xpath = "//select[@id='base_UserDetailGroups__toListField']")
    public static WebElement label_SelectedGroupsList;

    // Links
    @FindBy(xpath = "//div[contains(@id,'outerSectionbase')]//a[text()='Details']")
    public static WebElement link_Details;

    @FindBy(xpath = "//div[contains(@id,'outerSectionbase')]//a[text()='Groups']")
    public static WebElement link_Groups;

    @FindBy(xpath = "//div[contains(@id,'outerSectionbase')]//a[text()='Roles']")
    public static WebElement link_Roles;

    @FindBy(xpath = "//div[contains(@id,'outerSectionbase')]//a[text()='Change Password']")
    public static WebElement link_ChangePassword;

    @FindBy(xpath = "//div[contains(@id,'outerSectionbase')]//a[text()='Sessions']")
    public static WebElement link_Sessions;

    @FindBy(xpath = "//div[contains(@id,'outerSectionbase')]//a[text()='Audit Log']")
    public static WebElement link_AuditLog;

    @FindBy(xpath = "//div[contains(@id,'outerSectionbase')]//a[text()='Effective Permissions']")
    public static WebElement link_EffectivePermissions;

    @FindBy(xpath = "//*[@id='42426']")
    public static WebElement link_Users;

    @FindBy(xpath = "//td[contains(@class,'LOGIN')]/a")
    public static WebElement link_LoginName_tableCell;

    // Arrow
    @FindBy(xpath = "//*[@id='arrows']/span[1]")
    public static WebElement arrowbutton_Right;

}
