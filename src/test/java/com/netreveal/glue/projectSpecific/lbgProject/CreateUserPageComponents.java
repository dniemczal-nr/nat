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
    public void verifyAllFieldsInCreateUser() {
        Element.isPresent(CreateUserPage.inputLogin, "Login");
        Element.isPresent(CreateUserPage.inputPassword, "Password");
        Element.isPresent(CreateUserPage.inputConfirmPassword, "Confirm Password");
        Element.isPresent(CreateUserPage.inputTitle, "Title");
        Element.isPresent(CreateUserPage.inputFirstName, "First Name");
        Element.isPresent(CreateUserPage.inputLastName, "Last Name");
        Element.isPresent(CreateUserPage.inputAddress1, "Address1");
        Element.isPresent(CreateUserPage.inputAddress2, "Address2");
        Element.isPresent(CreateUserPage.inputLocation, "Location");
        Element.isPresent(CreateUserPage.inputFax, "Fax");
        Element.isPresent(CreateUserPage.inputPhone, "Phone");
        Element.isPresent(CreateUserPage.inputEmail, "Email");
        Element.isPresent(CreateUserPage.inputMobile, "Mobile");
        Element.isPresent(CreateUserPage.dropdownAdminGroup, "AdminGroup");
        Element.isPresent(CreateUserPage.inputMemo, "Memo");
        Element.isPresent(CreateUserPage.inputPasswordExpiryDays, "PasswordExpiryDays");
        Element.isPresent(CreateUserPage.checkboxForceChangePassword, "ForceChangePassword");
        Element.isPresent(CreateUserPage.checkboxNeverDisabled, "NeverDisabled");
        Element.isPresent(CreateUserPage.checkboxLdapSync, "LDAP_Sync");
        Element.isPresent(CreateUserPage.dropdownTimeZone, "timeZone");
        Element.isPresent(CreateUserPage.dropdownCountry, "Country");
        Element.isPresent(CreateUserPage.dropdownLanguage, "Language");
        Element.isPresent(CreateUserPage.inputExternalId, "ExternalID");
        Element.isPresent(CreateUserPage.dropdownHomePage, "HomePage");
        Element.isPresent(CreateUserPage.dropdownSecurityClassification, "Security Classification");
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
        Element.verifyText(CreateUserPage.labelSuccessMessage, "Verify Success Message", successMessage);
    }

    @When("^Verify all edit user tabs displayed$")
    public void verifyAllEditUserTabsDisplayed() {
        Element.isPresent(CreateUserPage.linkDetails, "Details Tab");
        Element.isPresent(CreateUserPage.linkGroups, "Groups Tab");
        Element.isPresent(CreateUserPage.linkRoles, "Roles Tab");
        Element.isPresent(CreateUserPage.linkChangePassword, "ChangePassword Tab");
        Element.isPresent(CreateUserPage.linkSessions, "Sessions Tab");
        Element.isPresent(CreateUserPage.linkAuditLog, "AuditLog Tab");
        Element.isPresent(CreateUserPage.linkEffectivePermissions, "EffectivePermissions Tab");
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
        Element.wait(CreateUserPage.labelSelectedGroupsList);
        List<WebElement> selectedGroups = driver.findElements((By) CreateUserPage.labelSelectedGroupsList);
        String allSelectedGroups = "";
        for (int i = selectedGroups.size() - 1; i >= 0; i--) {
            String text = selectedGroups.get(i).getText();
            allSelectedGroups = allSelectedGroups + text;
        }
        if (groups.equals(allSelectedGroups)) {
            Allure.step("All Groups matched with the expected Groups allSelectedGroups");
        } else {
            fail("All Groups not matched with the expected Groups");
        }
    }
}