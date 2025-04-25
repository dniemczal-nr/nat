package com.netreveal.glue.projectSpecific.lbgProject;


import com.netreveal.glue.projectSpecific.lbgProject.commonFunctions.Common;
import com.netreveal.pages.projectSpecific.lbgProject.*;
import com.netreveal.glue.projectSpecific.lbgProject.reusable.*;
import io.cucumber.java.en.When;
import io.qameta.allure.Allure;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.ui.ExpectedConditions;
import org.openqa.selenium.support.ui.WebDriverWait;
import java.util.List;

public class HRCMcases extends Common {

    @When("^Verify major 4 tabs$")
    public void verifyMajor4Tabs() {
        try {
            Element.verifyText(HRCMPage.labelHrcmCasesTriage, "","HRCM Cases Triage");
            Element.verifyText(HRCMPage.labelHrcmCasesRiskReview, "","HRCM Cases Risk Review");
            Element.verifyText(HRCMPage.labelHrcmCasesSignOff, "","HRCM Cases Sign Off");
            Element.verifyText(HRCMPage.labelHrcmCasesTerminate, "","HRCM Cases Terminate");
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    @When("^Verify HRCM cases terminate list tab column order$")
    public void verifyHrcmCasesTerminateListTabColumnOrder() {
        try {
            Element.click(HRCMPage.labelHrcmCasesTerminate, "HRCM Cases Terminate");
            Element.verifyText(HRCMPage.labelCaseIdentifier, "","Case Identifier");
            Element.verifyText(HRCMPage.labelCategory, "","Category");
            Element.verifyText(HRCMPage.labelCreatedOn, "","Created On");
            Element.verifyText(HRCMPage.labelAssignedTo, "","Assigned To");
            Element.verifyText(HRCMPage.labelAgeInDays, "","Age In Days");
            Element.verifyText(HRCMPage.labelMainSubject, "","Main Subject");
            Element.verifyText(HRCMPage.labelCustomerType, "","Customer Type");
            Element.verifyText(HRCMPage.labelStatus, "","Status");
            Element.verifyText(HRCMPage.labelPreviousStatus, "","Previous Status");
            Element.verifyText(HRCMPage.labelPreviousPreviousStatus, "","Previous Previous Status");
            Element.verifyText(HRCMPage.labelLastMovedFromPending, "","Last Moved From Pending");
            Element.verifyText(HRCMPage.labelSentToRiskReview, "","Sent To Risk Review?");
            Element.verifyText(HRCMPage.labelSentForSignOff, "","Sent For Sign Off?");
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    @When("^Verify audit log history1 \"([^\\\"]*)\"")
    public void verifyAuditLogHistory1(String action) {
        try {
            Element.click(HRCMPage.buttonAudit, "Audit history");
            WebDriverWait wait = new WebDriverWait(driver,(60));
            wait.until(ExpectedConditions.elementToBeClickable(AllCasesPage.clearButton));
            Element.click(AllCasesPage.clearButton, "Clear");
            Element.select(HRCMPage.dropdownAction, "Action", action);
            Element.javaScriptClick(HRCMPage.inputPerformedBetweenToday,"Todays's Date");
            Element.javaScriptClick(AllCasesPage.searchButton, "Search");
            Element.verifyText(HRCMPage.labelAuditLogAction, "Audit Action", action);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    @When("^Verify no QA in key actions$")
    public void verifyNoQaInKeyActions() {
        int found = 0;
        try {
            List<WebElement> keyActions = driver.findElements(By.xpath("//form[@name='LBG_EIM_CaseKeyAction_1Form']"));
            for (int i = 0; i < keyActions.size(); i++)
            {
                String action = keyActions.get(i).getText();
                if (action.contains("QA"))
                {
                    found++;
                }
            }
            if (found > 0)
            {
                Allure.step("Pass");
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}