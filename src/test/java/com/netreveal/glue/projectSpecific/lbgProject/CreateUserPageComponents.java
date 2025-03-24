/**
 * 
 */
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


/**
 * @author 9109785
 *
 */
public class CreateUserPageComponents extends Common{

    public static String loginName="";

    @When("^VerifyAllFieldsInCreateUser$")
    public void VerifyAllFieldsInCreateUser()
    {
        Element.IsPresent(CreateUserPage.input_Login, "Login");
        Element.IsPresent(CreateUserPage.input_Password, "Password");
        Element.IsPresent(CreateUserPage.input_ConfirmPassword, "Confirm Password");
        Element.IsPresent(CreateUserPage.input_Title, "Title");
        Element.IsPresent(CreateUserPage.input_FirstName, "First Name");
        Element.IsPresent(CreateUserPage.input_LastName, "Last Name");
        Element.IsPresent(CreateUserPage.input_Addres1, "Addres1");
        Element.IsPresent(CreateUserPage.input_Address2, "Address2");
        Element.IsPresent(CreateUserPage.input_Location, "Location");
        Element.IsPresent(CreateUserPage.input_Fax, "Fax");
        Element.IsPresent(CreateUserPage.input_Phone, "Phone");
        Element.IsPresent(CreateUserPage.input_Email, "Email");
        Element.IsPresent(CreateUserPage.input_Mobile, "Mobile");
        Element.IsPresent(CreateUserPage.dropdown_AdminGroup, "AdminGroup");
        Element.IsPresent(CreateUserPage.input_Memo, "Memo");
        Element.IsPresent(CreateUserPage.input_PasswordExpiryDays, "PasswordExpiryDays");
        Element.IsPresent(CreateUserPage.checkbox_ForceChangePassword, "ForceChangePassword");
        Element.IsPresent(CreateUserPage.checkbox_NeverDiabled, "NeverDiabled");
        Element.IsPresent(CreateUserPage.checkbox_LDAP_Sync, "LDAP_Sync");
        Element.IsPresent(CreateUserPage.dropdown_timeZone, "timeZone");
        Element.IsPresent(CreateUserPage.dropdown_Country, "Country");
        Element.IsPresent(CreateUserPage.dropdown_Language	, "Language");
        Element.IsPresent(CreateUserPage.input_ExernalId, "Login");
        Element.IsPresent(CreateUserPage.dropdown_HomePage, "HomePage");
        Element.IsPresent(CreateUserPage.dropdown_SecurityClassification, "Security Classification");
    }

    @When("^KeyInAllMandatoryFieldsToCreateUser \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void KeyInAllMandatoryFieldsToCreateUser(String UserRole,String SuccessMessage)
    {
        String a=String.valueOf(System.currentTimeMillis());
        loginName=UserRole+a;
        Element.enterText(CreateUserPage.input_Login, "Enter Login NAme", loginName);
        Element.enterText(CreateUserPage.input_Password, "Enter Password", "Password123");
        Element.enterText(CreateUserPage.input_ConfirmPassword, "Enter Confirm Password", "Password123");
        Element.enterText(CreateUserPage.input_FirstName, "Enter First Name", UserRole);
        Element.enterText(CreateUserPage.input_LastName, "Enter Last Name", "Yosuva");

        Element.click(By.xpath("//*[@id='save']"), "Click Save button");
        Element.verifyText(CreateUserPage.label_SuccessMessage, "Verify Success Message",SuccessMessage);
        System.out.println("By Element:"+CreateUserPage.label_SuccessMessage);
    }

    @When("^VerifyAllEditUserTabsDisplayed$")
    public void VerifyAllEditUserTabsDisplayed()
    {
        Element.IsPresent(CreateUserPage.link_Details, "Details Tab");
        Element.IsPresent(CreateUserPage.link_Groups, "Groups Tab");
        Element.IsPresent(CreateUserPage.link_Roles, "Roles Tab");
        Element.IsPresent(CreateUserPage.link_ChangePassword, "ChangePassword Tab");
        Element.IsPresent(CreateUserPage.link_Sessions, "Sessions Tab");
        Element.IsPresent(CreateUserPage.link_AuditLog, "AuditLog Tab");
        Element.IsPresent(CreateUserPage.link_EffectivePermissions, "EffectivePermissions Tab");


    }

    @Then("^ClickGroupTabAndVerifySectionsAndSelectGroups \"([^\\\"]*)\"$")
    public void ClickGroupTabAndVerifySectionsAndSelectGroups(String Groups) throws InterruptedException
    {
        Element.click(CreateUserPage.link_Groups, "Click Group");
        Element.IsPresent(CreateUserPage.label_AllGroupsSection, "All Group Section");
        Element.IsPresent(CreateUserPage.label_MemberOfSection, "Member Of Section");
        Thread.sleep(3000);
            Element.select(CreateUserPage.dropdown_AllGroup, "Select "+Groups, Groups);
            Element.click(CreateUserPage.arrowbutton_Right, "Click Right Arrow");

        Element.click(By.xpath("//*[@id='Save']"), "Click Save");


        Element.click(CreateUserPage.link_Users, "Click Users");
        Thread.sleep(6000);
        //driver.findElement(CreateUserPage.input_LoginNameFilter).clear();
        //Element.click(CreateUserPage.button_Filter, "Filter");
        //Element.click(CreateUserPage.button_ClearFilter, "Clear Filter");
        Element.enterText(CreateUserPage.input_LoginNameFilter, "Enter Login Name", loginName);
        //Element.click(CreateUserPage.link_LoginName_tableCell, "Login Name");
        Thread.sleep(6000);
        Element.verifyText(CreateUserPage.link_LoginName_tableCell, "User Name", loginName);
        Element.click(CreateUserPage.link_LoginName_tableCell, "User Name");
        Element.click(CreateUserPage.link_Groups, "Click Group");
        Element.Wait(CreateUserPage.label_SelectedGroupsList);
        List<WebElement> selected_groups=driver.findElements(CreateUserPage.label_SelectedGroupsList);
        String allSelectedGroups="";
        for(int i=selected_groups.size()-1;i>=0;i--)
        {
            String text=selected_groups.get(i).getText();
            allSelectedGroups=allSelectedGroups+text;
        }
        System.out.println("All Selected Groups : "+allSelectedGroups);
        if(Groups.equals(allSelectedGroups))
        {
            Allure.step("All Groups matched with the expected Groups allSelectedGroups");
            //CRAFT_Report.LogInfo("Verify Group Name", "All Groups matched with the expected Groups: "+allSelectedGroups, Status.PASS);
        }
        else
        {
            fail("All Groups not matched with the expected Groups");
            //CRAFT_Report.LogInfo("Verify Group Name", "All Groups not matched with the expected Groups", Status.FAIL);
        }
    }

}
