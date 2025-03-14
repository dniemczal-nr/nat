package com.netreveal.glue.projectSpecific.lbgProject;

//import SupportLibraries.CRAFT_DB;
//import SupportLibraries.CRAFT_Report;
//import SupportLibraries.CRAFT_Report.Status;
//import commonFunctions.Common;
//import cucumber.api.java.en.Then;
//import cucumber.api.java.en.When;

import static org.junit.Assert.fail;

import java.util.List;

import io.qameta.allure.Allure;
import org.openqa.selenium.WebElement;

//import com.cucumber.listener.Reporter;
//import com.netreveal.pageobjects.AllCasesPage;
//import com.netreveal.pageobjects.MinorGroupPage;
//import com.netreveal.resuable.Constants;
//import com.netreveal.resuable.Element;

import com.netreveal.glue.projectSpecific.lbgProject.commonFunctions.Common;
import com.netreveal.pages.projectSpecific.lbgProject.*;
import com.netreveal.glue.projectSpecific.lbgProject.reusable.*;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;
//import SeleniumHelper.SeleniumHelper;

public class MinorGroupComponents extends Common{

    @Then("^CreateMinorGroupAndVerify \"([^\\\"]*)\"$")
    public static  String CreateMinorGroupAndVerify(String SuccessMessage) throws InterruptedException
    {
        String groupname="";
        if(Constants.currentUserRole.equals("InvestigatorL2UK")||Constants.currentUserRole.equals("SupervisorUK")||Constants.currentUserRole.equals("FrontLineManagerrUK"))
        {
            if(Element.IsDisplayed(MinorGroupPage.button_Save_Disabled))
            {
                Allure.step("Mininor group creation Save button disabled for the user");

                  // CRAFT_Report.LogInfo("Validate minor group Creation","Mininor group creation Save button disabled for the user", Status.PASS);
            }
            else{

                fail("Mininor group creation Save button enabled for  the user");
                   //CRAFT_Report.LogInfo("Validate minor group Creation","Mininor group creation Save button enabled for  the user", Status.FAIL);
            }
        }
        else
        {
         groupname="Minor Group "+System.currentTimeMillis();
        Element.enterText(MinorGroupPage.input_Name, "Minor Group Name", groupname);
        Element.click(MinorGroupPage.button_Save, "Save");
        Element.verifyText(AllCasesPage.labelSuccessMessage, "Work Flow Action Completed Text", SuccessMessage);

        }
        return groupname;

    }

    @Then("^AssignMinorGroup$")
    public static void AssignMinorGroup() throws InterruptedException{
        if (Element.IsDisplayed(MinorGroupPage.button_Assign) ){
               

            fail("Assign button is available to the user");
            //CRAFT_Report.LogInfo("Verify Assign Key Action is unavailable","Assign button is available to the user", Status.FAIL);
        }
        else {

            Allure.step("No Assign button is available to the user");
               //CRAFT_Report.LogInfo("Verify Assign Key Action is unavailable","No Assign button is available to the user", Status.PASS);
        }
 }

    @Then("^CloseMinorGroup$")
    public static void CloseMinorGroup() throws InterruptedException{
        if (Element.IsDisplayed(MinorGroupPage.button_Close) ){

            fail("Close button is available to the user");
               //CRAFT_Report.LogInfo("Verify Close Key Action is unavailable","Close button is available to the user", Status.FAIL);
        }
        else {
            Allure.step("No Close button is available to the user");
        
            //CRAFT_Report.LogInfo("Verify Close Key Action is unavailable","No Close button is available to the user", Status.PASS);
        }
 }

    @When("^SelectThreeMinorGroupsFromSearchResult$")
    public void SelectThreeMinorGroupsFromSearchResult()
    {
           List<WebElement> minor_group_checkbox_list=Element.GetListOfAllElements(MinorGroupPage.table_column_checkBox);
           List<WebElement> minor_group_name_list=Element.GetListOfAllElements(MinorGroupPage.tablecell_MinorGroupName);
           Constants.minorGroupName ="";
           for(int i=0;i<3;i++)
           {
                  String minor_group_name=minor_group_name_list.get(i).getText();
                        Element.javaScriptClickWebElement(minor_group_checkbox_list.get(i), "Check Box of "+minor_group_name);
                        Constants.minorGroupName =Constants.minorGroupName +minor_group_name+",";
           }
           
    }

    @Then("^AssignMinorGroupMassAction$")
    public static void AssignMinorGroupMassAction() throws InterruptedException{
        if (Element.IsDisplayed(MinorGroupPage.button_Mass_Assign)  ){

             if (!Element.IsDisplayed(MinorGroupPage.button_Mass_Assign_disabled)  ){
                 
                 fail("Assign button is available to the user");
                 //CRAFT_Report.LogInfo("Verify Assign button is unavailable","Assign button is available to the user", Status.FAIL);
             }
             else
             {

                 Allure.step("Assign is disabled for the user");
                 //CRAFT_Report.LogInfo("Verify Assign button is disabled","Assign is disabled for the user", Status.PASS);
             }
        }
        else {
               
            Allure.step("Assign is available for the user");
            //CRAFT_Report.LogInfo("Verify Assign button is unavailable","Assign is available for the user", Status.PASS);
        }
 }




}
