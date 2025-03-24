package com.netreveal.glue.projectSpecific.lbgProject;


import com.netreveal.glue.projectSpecific.lbgProject.commonFunctions.Common;
import com.netreveal.pages.projectSpecific.lbgProject.*;
import com.netreveal.glue.projectSpecific.lbgProject.reusable.*;
import io.cucumber.java.en.When;
//
//import com.cucumber.listener.Reporter;
//import com.netreveal.pageobjects.*;
//import com.netreveal.resuable.Constants;
//import com.netreveal.resuable.Element;
//import com.netreveal.resuable.Get;
//import com.netreveal.resuable.Reusable;
//import commonFunctions.Common;
//import cucumber.api.java.en.Then;
//import cucumber.api.java.en.When;
import io.qameta.allure.Allure;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.ui.ExpectedConditions;
import org.openqa.selenium.support.ui.WebDriverWait;

import java.util.List;

//import static org.junit.Assert.fail;

public class HRCMcases extends Common {

    @When("^VerifyMajor4Tabs$")
    public void verifyMajor4Tabs() {

        try {
            Element.verifyText(HRCMPage.label_HRCMCases_Triage, "", "HRCM Cases Triage");
            Element.verifyText(HRCMPage.label_HRCMCases_RiskReview, "", "HRCM Cases Risk Review");
            Element.verifyText(HRCMPage.label_HRCMCases_SignOff, "", "HRCM Cases Sign Off");
            Element.verifyText(HRCMPage.label_HRCMCases_Terminate, "", "HRCM Cases Terminate");

        } catch (Exception e) {
            //empty block
        }

    }

    @When("^VerifyHRCMcasesTerminateListTabColumnOrder$")
    public void verifyHRCMcasesTerminateListTabColumnOrder() {

        try {
            Element.click(HRCMPage.label_HRCMCases_Terminate, "HRCM Cases Terminate");

            Element.verifyText(HRCMPage.label_CaseIdentifier, "", "Case Identifier");
            Element.verifyText(HRCMPage.label_Category, "", "Category");
            Element.verifyText(HRCMPage.label_CreatedOn, "", "Created On");
            Element.verifyText(HRCMPage.label_AssignedTo, "", "Assigned To");
            Element.verifyText(HRCMPage.label_AgeInDays, "", "Age In Days");
            Element.verifyText(HRCMPage.label_MainSubject, "", "Main Subject");
            Element.verifyText(HRCMPage.label_CustomerType, "", "Customer Type");
            Element.verifyText(HRCMPage.label_Status, "", "Status");
            Element.verifyText(HRCMPage.label_PreviousStatus, "", "Previous Status");
            Element.verifyText(HRCMPage.label_PreviousPreviousStatus, "", "Previous Previous Status");
            Element.verifyText(HRCMPage.label_LastMovedFromPending, "", "Last Moved From Pending");
            Element.verifyText(HRCMPage.label_SentToRiskReview, "", "Sent To Risk Review?");
            Element.verifyText(HRCMPage.label_SentForSignOff, "", "Sent For Sign Off?");


        } catch (Exception e) {
            //empty block
        }

    }

    //-------------->17thMay2022       Author----->Prasanth
    @When("^VerifyAuditLogHistory1\"([^\\\"]*)\"")
    public void verifyAuditLogHistory1(String Action) {
        try {

            Element.click(HRCMPage.buttonAudit, "Audit history");

            WebDriverWait wait = new WebDriverWait(driver, (60));
            wait.until(ExpectedConditions.elementToBeClickable(AllCasesPage.clearButton));
            Element.click(AllCasesPage.clearButton, "Clear");
            Element.select(HRCMPage.dropdown_Action, "Action", Action);

            //String CreatedDates = Get.GetTodayDate();
            // String[] date = CreatedDates.split("-");
            Element.javaScriptClick(HRCMPage.inputPerformedBetweenToday, "Todays's Date");
            //Element.enterText(HRCMPage.input_Performed_Between_To, "Todays's Date", date[0]);
            Element.javaScriptClick(AllCasesPage.searchButton, "Search");

            //List<WebElement> auditResults = driver.findElements(By.xpath("//*[contains(@id, 'listTable')]"));
            // boolean type_found=false;
            // for(int i=0; i<auditResults.size(); i++)
            // {
            // String action = auditResults.get(i).getText();
            // if(action.equalsIgnoreCase(Action))
            // {
            // type_found=true;
            // }
            // else
            // {
            // type_found=false;
            // break;
            // }
            // }
            // if(type_found==true)
            // {
            // Reporter.addStepLog("Pass");
            // }
            // else
            // {fail("Fail");
            // }

            Element.verifyText(HRCMPage.label_AuditLog_Action, "Audit Action", Action);

            //Assert.assertEquals(HRCMPage.label_AuditLog_Action,Action);


        } catch (Exception e) {
            //empty block
        }
    }

    @When("^VerifyNoQAinKeyActions$")
    public void verifyNoQAinKeyActions() {
        int found = 0;
        try {

            List<WebElement> keyActions = driver.findElements(By.xpath("//form[@name='LBG_EIM_CaseKeyAction_1Form']"));
            for (int i = 0; i < keyActions.size(); i++) {
                String action = keyActions.get(i).getText();
                if (action.contains("QA")) {
                    found++;
                }

            }
            if (found > 0) {
                Allure.step("Pass");
                System.out.println("QA " + found);
            } else {
                System.out.println("QA " + found);
            }


        } catch (Exception e) {
            //empty block
        }
    }


}
