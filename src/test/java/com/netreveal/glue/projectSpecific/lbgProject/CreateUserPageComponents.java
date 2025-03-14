package com.netreveal.glue.projectSpecific.lbgProject;

import static org.junit.Assert.fail;

import java.util.List;
import io.qameta.allure.Allure;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import com.netreveal.glue.projectSpecific.lbgProject.commonFunctions.Common;
import com.netreveal.pages.projectSpecific.lbgProject.*;
import com.netreveal.glue.projectSpecific.lbgProject.reusable.*;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;


public class CreateUserPageComponents extends Common {

    public static String loginName = "";

    @When("^Verify all fields in create user$")
    public void verifyAllFieldsInCreateUser()
    {
        Element.IsPresent(CreateUserPage.inputLogin, "Login");
        Element.IsPresent(CreateUserPage.inputPassword, "Password");
        Element.IsPresent(CreateUserPage.inputConfirmPassword, "Confirm Password");
        Element.IsPresent(CreateUserPage.inputTitle, "Title");
        Element.IsPresent(CreateUserPage.inputFirstName, "First Name");
        Element.IsPresent(CreateUserPage.inputLastName, "Last Name");
        Element.IsPresent(CreateUserPage.inputAddress1, "Address1");
        Element.IsPresent(CreateUserPage.inputAddress2, "Address2");
        Element.IsPresent(CreateUserPage.inputLocation, "Location");
        Element.IsPresent(CreateUserPage.inputFax, "Fax");
        Element.IsPresent(CreateUserPage.inputPhone, "Phone");
        Element.IsPresent(CreateUserPage.inputEmail, "Email");
        Element.IsPresent(CreateUserPage.inputMobile, "Mobile");
        Element.IsPresent(CreateUserPage.dropdownAdminGroup, "AdminGroup");
        Element.IsPresent(CreateUserPage.inputMemo, "Memo");
        Element.IsPresent(CreateUserPage.inputPasswordExpiryDays, "PasswordExpiryDays");
        Element.IsPresent(CreateUserPage.checkboxForceChangePassword, "ForceChangePassword");
        Element.IsPresent(CreateUserPage.checkboxNeverDisabled, "NeverDisabled");
        Element.IsPresent(CreateUserPage.checkboxLdapSync, "LDAP_Sync");
        Element.IsPresent(CreateUserPage.dropdownTimeZone, "timeZone");
        Element.IsPresent(CreateUserPage.dropdownCountry, "Country");
        Element.IsPresent(CreateUserPage.dropdownLanguage, "Language");
        Element.IsPresent(CreateUserPage.inputExternalId, "ExternalID");
        Element.IsPresent(CreateUserPage.dropdownHomePage, "HomePage");
        Element.IsPresent(CreateUserPage.dropdownSecurityClassification, "Security Classification");
    }

    @When("^Provide all mandatory fields to create user \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void provideInAllMandatoryFieldsToCreateUser(String userRole,String successMessage)
    {
        String a = String.valueOf(System.currentTimeMillis());
        loginName = userRole + a;
        Element.enterText(CreateUserPage.inputLogin, "Enter Login NAme", loginName);
        Element.enterText(CreateUserPage.inputPassword, "Enter Password", "Password123");
        Element.enterText(CreateUserPage.inputConfirmPassword, "Enter Confirm Password", "Password123");
        Element.enterText(CreateUserPage.inputFirstName, "Enter First Name", userRole);
        Element.enterText(CreateUserPage.inputLastName, "Enter Last Name", "Yosuva");
        Element.click(By.xpath("//*[@id='save']"), "Click Save button");
        Element.verifyText(CreateUserPage.labelSuccessMessage, "Verify Success Message",successMessage);
    }

    @When("^Verify all edit user tabs displayed$")
    public void verifyAllEditUserTabsDisplayed()
    {
        Element.IsPresent(CreateUserPage.linkDetails, "Details Tab");
        Element.IsPresent(CreateUserPage.linkGroups, "Groups Tab");
        Element.IsPresent(CreateUserPage.linkRoles, "Roles Tab");
        Element.IsPresent(CreateUserPage.linkChangePassword, "ChangePassword Tab");
        Element.IsPresent(CreateUserPage.linkSessions, "Sessions Tab");
        Element.IsPresent(CreateUserPage.linkAuditLog, "AuditLog Tab");
        Element.IsPresent(CreateUserPage.linkEffectivePermissions, "EffectivePermissions Tab");
    }

    @Then("^Click groups tab and verify sections and select groups \"([^\\\"]*)\"$")
    public void clickGroupsTabAndVerifySectionsAndSelectGroups(String groups) throws InterruptedException
    {
        Element.click(CreateUserPage.linkGroups, "Click Group");
        Element.IsPresent(CreateUserPage.labelAllGroupsSection, "All Group Section");
        Element.IsPresent(CreateUserPage.labelMemberOfSection, "Member Of Section");
        Thread.sleep(3000);
        Element.select(CreateUserPage.dropdownAllGroups, "Select " + groups, groups);
        Element.click(CreateUserPage.arrowButtonRight, "Click Right Arrow");
        Element.click(By.xpath("//*[@id='Save']"), "Click Save");
        Element.click(CreateUserPage.linkUsers, "Click Users");
        Thread.sleep(6000);
        Element.enterText(CreateUserPage.inputLoginNameFilter, "Enter Login Name", loginName);
        Thread.sleep(6000);
        Element.verifyText(CreateUserPage.tableCellLinkLoginName, "User Name", loginName);
        Element.click(CreateUserPage.tableCellLinkLoginName, "User Name");
        Element.click(CreateUserPage.linkGroups, "Click Group");
        Element.Wait(CreateUserPage.labelSelectedGroupsList);
        List<WebElement> selectedGroups = driver.findElements(CreateUserPage.labelSelectedGroupsList);
        String allSelectedGroups = "";
        for (int i = selectedGroups.size() - 1; i >= 0; i--)
        {
            String text = selectedGroups.get(i).getText();
            allSelectedGroups = allSelectedGroups + text;
        }
        if (groups.equals(allSelectedGroups))
        {
            Allure.step("All Groups matched with the expected Groups allSelectedGroups");
        } else {
            fail("All Groups not matched with the expected Groups");
        }
    }
}