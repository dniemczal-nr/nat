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

    @Then("^Create minor group and verify \"([^\\\"]*)\"$")
    public static  String createMinorGroupAndVerify(String successMessage) throws InterruptedException
    {
        String groupName = "";
        if (Constants.currentUserRole.equals("InvestigatorL2UK") || Constants.currentUserRole.equals("SupervisorUK") || Constants.currentUserRole.equals("FrontLineManagerUK"))
        {
            if (Element.isDisplayed(MinorGroupPage.buttonSaveDisabled))
            {
                Allure.step("Mininor group creation Save button disabled for the user");
            } else {
                fail("Minor group creation Save button enabled for  the user");
            }
        } else {
            groupName = "Minor Group " + System.currentTimeMillis();
            Element.enterText(MinorGroupPage.inputName, "Minor Group Name", groupName);
            Element.click(MinorGroupPage.buttonSave, "Save");
            Element.verifyText(AllCasesPage.labelSuccessMessage, "Work Flow Action Completed Text", successMessage);
        }
        return groupName;
    }

    @Then("^Assign minor group$")
    public static void assignMinorGroup() throws InterruptedException {
        if (Element.isDisplayed(MinorGroupPage.buttonAssign) ) {
            fail("Assign button is available to the user");
        } else {
            Allure.step("No Assign button is available to the user");
        }
    }

    @Then("^Close minor group$")
    public static void closeMinorGroup() throws InterruptedException {
        if (Element.isDisplayed(MinorGroupPage.buttonClose) ) {
            fail("Close button is available to the user");
        } else {
            Allure.step("No Close button is available to the user");
        }
    }

    @When("^Select three minor groups fromS search result$")
    public void selectThreeMinorGroupsFromSearchResult()
    {
        List<WebElement> minorGroupCheckboxList = Element.getListOfAllElements(MinorGroupPage.tableColumnCheckbox); // Modified variable name
        List<WebElement> minorGroupNameList = Element.getListOfAllElements(MinorGroupPage.tableCellMinorGroupName); // Modified variable name
        Constants.minorGroupName = "";
        for (int i = 0; i < 3; i++){

            String minorGroupName = minorGroupNameList.get(i).getText(); // Modified variable name
            Element.javaScriptClickWebElement(minorGroupCheckboxList.get(i), "Check Box of " + minorGroupName);
            Constants.minorGroupName = Constants.minorGroupName + minorGroupName + ",";
        }
    }

    @Then("^Assign minor group mass action$")
    public static void assignMinorGroupMassAction() throws InterruptedException {
        if (Element.isDisplayed(MinorGroupPage.buttonMassAssign) ) {
            if (!Element.isDisplayed(MinorGroupPage.buttonMassAssignDisabled) ) {
                fail("Assign button is available to the user");
            } else {
                Allure.step("Assign is disabled for the user");
            }
        } else {
            Allure.step("Assign is available for the user");
        }
    }
}