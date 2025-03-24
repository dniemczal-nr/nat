package com.netreveal.glue.projectSpecific.lbgProject;

import static org.junit.Assert.fail;

import java.util.List;

import io.qameta.allure.Allure;
import org.openqa.selenium.WebElement;

import com.netreveal.glue.projectSpecific.lbgProject.commonFunctions.Common;
import com.netreveal.pages.projectSpecific.lbgProject.*;
import com.netreveal.glue.projectSpecific.lbgProject.reusable.*;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;

public class MinorGroupComponents extends Common {

    @Then("^CreateMinorGroupAndVerify \"([^\\\"]*)\"$")
    public static String createMinorGroupAndVerify(String successMessage) throws InterruptedException {
        String groupName = ""; // Modified variable name
        if (Constants.currentUserRole.equals("InvestigatorL2UK") || Constants.currentUserRole.equals("SupervisorUK") || Constants.currentUserRole.equals("FrontLineManagerrUK")) {
            if (Element.isDisplayed(MinorGroupPage.button_Save_Disabled)) {
                Allure.step("Minor group creation Save button disabled for the user");
                // CRAFT_Report.LogInfo("Validate minor group Creation","Minor group creation Save button disabled for the user", Status.PASS);
            } else {
                fail("Minor group creation Save button enabled for the user");
                // CRAFT_Report.LogInfo("Validate minor group Creation","Minor group creation Save button enabled for the user", Status.FAIL);
            }
        } else {
            groupName = "Minor Group " + System.currentTimeMillis();
            Element.enterText(MinorGroupPage.input_Name, "Minor Group Name", groupName);
            Element.click(MinorGroupPage.button_Save, "Save");
            Element.verifyText(AllCasesPage.labelSuccessMessage, "Work Flow Action Completed Text", successMessage);
        }
        return groupName;
    }

    @Then("^AssignMinorGroup$")
    public static void assignMinorGroup() throws InterruptedException {
        if (Element.isDisplayed(MinorGroupPage.button_Assign)) {
            fail("Assign button is available to the user");
            // CRAFT_Report.LogInfo("Verify Assign Key Action is unavailable","Assign button is available to the user", Status.FAIL);
        } else {
            Allure.step("No Assign button is available to the user");
            // CRAFT_Report.LogInfo("Verify Assign Key Action is unavailable","No Assign button is available to the user", Status.PASS);
        }
    }

    @Then("^CloseMinorGroup$")
    public static void closeMinorGroup() throws InterruptedException {
        if (Element.isDisplayed(MinorGroupPage.button_Close)) {
            fail("Close button is available to the user");
            // CRAFT_Report.LogInfo("Verify Close Key Action is unavailable","Close button is available to the user", Status.FAIL);
        } else {
            Allure.step("No Close button is available to the user");
            // CRAFT_Report.LogInfo("Verify Close Key Action is unavailable","No Close button is available to the user", Status.PASS);
        }
    }

    @When("^SelectThreeMinorGroupsFromSearchResult$")
    public void selectThreeMinorGroupsFromSearchResult() {
        List<WebElement> minorGroupCheckboxList = Element.getListOfAllElements(MinorGroupPage.table_column_checkBox); // Modified variable name
        List<WebElement> minorGroupNameList = Element.getListOfAllElements(MinorGroupPage.tablecell_MinorGroupName); // Modified variable name
        Constants.minorGroupName = "";
        for (int i = 0; i < 3; i++) {
            String minorGroupName = minorGroupNameList.get(i).getText(); // Modified variable name
            Element.javaScriptClickWebElement(minorGroupCheckboxList.get(i), "Check Box of " + minorGroupName);
            Constants.minorGroupName = Constants.minorGroupName + minorGroupName + ",";
        }
    }

    @Then("^AssignMinorGroupMassAction$")
    public static void assignMinorGroupMassAction() throws InterruptedException {
        if (Element.isDisplayed(MinorGroupPage.button_Mass_Assign)) {
            if (!Element.isDisplayed(MinorGroupPage.button_Mass_Assign_disabled)) {
                fail("Assign button is available to the user");
                // CRAFT_Report.LogInfo("Verify Assign button is unavailable","Assign button is available to the user", Status.FAIL);
            } else {
                Allure.step("Assign is disabled for the user");
                // CRAFT_Report.LogInfo("Verify Assign button is disabled","Assign is disabled for the user", Status.PASS);
            }
        } else {
            Allure.step("Assign is available for the user");
            // CRAFT_Report.LogInfo("Verify Assign button is unavailable","Assign is available for the user", Status.PASS);
        }
    }
}