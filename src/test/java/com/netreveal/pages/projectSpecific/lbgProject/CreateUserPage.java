package com.netreveal.pages.projectSpecific.lbgProject;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.pages.HomePage;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.WebElement;

public class CreateUserPage extends CommonNetRevealPage<HomePage> {


        @FindBy(name = "LOGIN")
        public static WebElement inputLogin;

        @FindBy(name = "PASSWORD")
        public static WebElement inputPassword;

        @FindBy(name = "CONFIRM_PASSWORD")
        public static WebElement inputConfirmPassword;

        @FindBy(name = "TITLE")
        public static WebElement inputTitle;

        @FindBy(name = "FIRST_NAME")
        public static WebElement inputFirstName;

        @FindBy(name = "LAST_NAME")
        public static WebElement inputLastName;

        @FindBy(name = "ADDRESS1")
        public static WebElement inputAddress1;

        @FindBy(name = "ADDRESS2")
        public static WebElement inputAddress2;

        @FindBy(name = "LOCATION")
        public static WebElement inputLocation;

        @FindBy(name = "FAX")
        public static WebElement inputFax;

        @FindBy(name = "PHONE")
        public static WebElement inputPhone;

        @FindBy(name = "EMAIL")
        public static WebElement inputEmail;

        @FindBy(name = "MOBILE")
        public static WebElement inputMobile;

        @FindBy(name = "MEMO")
        public static WebElement inputMemo;

        @FindBy(name = "PWD_EXPIRY_PERIOD")
        public static WebElement inputPasswordExpiryDays;

        @FindBy(name = "EXTERNAL_ID")
        public static WebElement inputExternalId;

        @FindBy(xpath = "//input[contains(@id,'Users_Login')]")
        public static WebElement inputLoginNameFilter;

        // Checkboxes
        @FindBy(id = "checkbox_base_UserCreateSection__base_Users_ForceChgPassword")
        public static WebElement checkboxForceChangePassword;

        @FindBy(id = "checkbox_base_UserCreateSection__base_Users_NeverDisabled")
        public static WebElement checkboxNeverDisabled;

        @FindBy(id = "checkbox_base_UserCreateSection__base_Users_LdapSync")
        public static WebElement checkboxLdapSync;

        // Dropdowns
        @FindBy(name = "ADMIN_GROUP_OWNER_ID")
        public static WebElement dropdownAdminGroup;

        @FindBy(name = "TIME_ZONE")
        public static WebElement dropdownTimeZone;

        @FindBy(name = "COUNTRY_CODE")
        public static WebElement dropdownCountry;

        @FindBy(name = "LANGUAGE_CODE")
        public static WebElement dropdownLanguage;

        @FindBy(name = "HOME_PAGE_ID")
        public static WebElement dropdownHomePage;

        @FindBy(name = "SECURITY_CLASSIFICATION")
        public static WebElement dropdownSecurityClassification;

        @FindBy(name = "LIST_FROM")
        public static WebElement dropdownAllGroups;

        // Buttons
        @FindBy(xpath = "//*[@id='save']")
        public static WebElement buttonSave;

        @FindBy(xpath = "//a[span='Filters']")
        public static WebElement buttonFilter;

        @FindBy(xpath = "//a[span='Clear Filters']")
        public static WebElement buttonClearFilter;

        // Labels
        @FindBy(xpath = "//div[@class='success']")
        public static WebElement labelSuccessMessage;

        @FindBy(xpath = "//div[@class='fromList']/label[text()='All Groups']")
        public static WebElement labelAllGroupsSection;

        @FindBy(xpath = "//div[@class='toList']/label[text()='Member of']")
        public static WebElement labelMemberOfSection;

        @FindBy(xpath = "//select[@id='base_UserDetailGroups__toListField']")
        public static WebElement labelSelectedGroupsList;

        // Links
        @FindBy(xpath = "//div[contains(@id,'outerSectionbase')]//a[text()='Details']")
        public static WebElement linkDetails;

        @FindBy(xpath = "//div[contains(@id,'outerSectionbase')]//a[text()='Groups']")
        public static WebElement linkGroups;

        @FindBy(xpath = "//div[contains(@id,'outerSectionbase')]//a[text()='Roles']")
        public static WebElement linkRoles;

        @FindBy(xpath = "//div[contains(@id,'outerSectionbase')]//a[text()='Change Password']")
        public static WebElement linkChangePassword;

        @FindBy(xpath = "//div[contains(@id,'outerSectionbase')]//a[text()='Sessions']")
        public static WebElement linkSessions;

        @FindBy(xpath = "//div[contains(@id,'outerSectionbase')]//a[text()='Audit Log']")
        public static WebElement linkAuditLog;

        @FindBy(xpath = "//div[contains(@id,'outerSectionbase')]//a[text()='Effective Permissions']")
        public static WebElement linkEffectivePermissions;

        @FindBy(xpath = "//*[@id='42426']")
        public static WebElement linkUsers;

        @FindBy(xpath = "//td[contains(@class,'LOGIN')]/a")
        public static WebElement tableCellLinkLoginName;

        // Arrows
        @FindBy(xpath = "//*[@id='arrows']/span[1]")
        public static WebElement arrowButtonRight;

}
