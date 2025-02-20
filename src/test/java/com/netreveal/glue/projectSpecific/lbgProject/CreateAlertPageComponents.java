package com.netreveal.glue.projectSpecific.lbgProject;

import static org.junit.Assert.assertFalse;
import static org.junit.Assert.assertTrue;
import static org.junit.Assert.fail;

import java.io.File;
import io.qameta.allure.Allure;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.interactions.Actions;
import com.netreveal.glue.projectSpecific.lbgProject.commonFunctions.Common;
import com.netreveal.pages.projectSpecific.lbgProject.*;
import com.netreveal.glue.projectSpecific.lbgProject.reusable.*;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;


public class CreateAlertPageComponents extends Common {

    @Then("^CreateAlertAndVerify \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public static void CreateAlertAndVerify(String Alert_Description, String AlertTypeOrSubType, String AlertOrgUnit,
            String ReportingSortCode, String E2E, String Category, String Alert_Reason, String Reported_By,
            String Alert_Type, String Sub_Category, String Due_Date, String Bureau, String consent)
            throws InterruptedException {
        Constants.AlertTypeOrSubType = AlertTypeOrSubType;
        Element.enterText(CreateAlertPage.textarea_Alert_Description, "Type Alert Description", Alert_Description);
        Element.select(CreateAlertPage.dropdown_TypeORSubType, "Select Type/Sub Type", AlertTypeOrSubType);
        Element.select(CreateAlertPage.dropdown_orgnization_unit, "Select Org Unit", AlertOrgUnit);
        Element.click(CreateAlertPage.btn_continue, "Click Continue Button");
        Element.verifyText(CreateAlertPage.label_WorkFlow_Step_Count, "Verify Work Flow Step", "Workflow step 2 of 2");
        // Element.enterText(CreateAlertPage.input_Alert_Score, "Alert Score",
        // CRAFT_DB.getData("AlertScore"));
        // Adding code for E2E alert creation - must specify in the database column E2E
        // = Y to test all create alert functionality,
        // also requires type/sub-type = MANUAL SAR and Org Unit = United Kingdom
        File file = new File("./Test.txt");

        // Reusable.CreateFileIfNotFound();
        Element.enterText(CreateAlertPage.input_File_URL, "File URL", file.getAbsolutePath());
        if (!ReportingSortCode.equals("")) {
            // Element.click(CreateAlertPage.button_Reporting_Sort_Code, "Select Reporting
            // Sort code");
            Thread.sleep(1000);
            Element.enterText(CreateAlertPage.input_Reporting_Sort_Code2, "Enter Reporting Sort code",
                    ReportingSortCode);
            // Element.click(CreateAlertPage.dropdown_Reporting_Sort_Code_Results, "Select
            // first result");

        }
        if (E2E.equalsIgnoreCase("Y") && AlertTypeOrSubType.equals("AML - Manual SAR")
                && AlertOrgUnit.equals("United Kingdom")) {
            Element.select(CreateAlertPage.dropdown_Alert_category, "Category", Category);
            Element.select(CreateAlertPage.dropdown_Alert_Reason, "Alert Reason", Alert_Reason);
            Element.enterText(CreateAlertPage.field_Reported_By, "Reported By", Reported_By);
            Element.select(CreateAlertPage.dropdown_Alert_Type, "Alert Type", Alert_Type);
            // Consent = Not Applicable
            Element.select(CreateAlertPage.dropdown_Consent, "Consent dropdown menu", "Not Applicable");
            Element.select(CreateAlertPage.dropdown_Sub_Category, "Sub Category", Sub_Category);
            Element.enterText(AllAlertsPage.input_Due_Date, "Due Date", Due_Date);
            if (!ReportingSortCode.equals("")) {
                // Element.click(CreateAlertPage.button_Reporting_Sort_Code, "Select Reporting
                // Sort code");
                Element.enterText(CreateAlertPage.input_Reporting_Sort_Code, "Enter Reporting Sort code",
                        ReportingSortCode);
                // Element.click(CreateAlertPage.dropdown_Reporting_Sort_Code_Results, "Select
                // first result");
            }

            Element.select(CreateAlertPage.dropdown_Bureau, "Bureau dropdown menu", Bureau); // Added
            Element.click(CreateAlertPage.checkbox_To_Be_Investigated, "Move To Be Investigated");
            // Select Additonal Checkboxes
            Element.click(CreateAlertPage.checkbox_Sortcode_Account_Number,
                    "Incomplete/incorrect sort code and account number");
            Element.click(CreateAlertPage.checkbox_DOB, "Incomplete Customer DOB");
            Element.click(CreateAlertPage.checkbox_Reason_For_Suspicion, "Incomplete reason/rationale for suspicion");
            Element.click(CreateAlertPage.checkbox_Reporting_Sort_Code, "Incomplete reporting sort code");
            Element.click(CreateAlertPage.checkbox_Reporter_Contacter_Number, "Incomplete reporter contact number");
            Element.click(CreateAlertPage.checkbox_TMU_North_Generated, "TMU North Generated");
            Element.click(CreateAlertPage.checkbox_Pre_Event_TMU, "Incorrectly submitted to Pre Event/TMU");
            Element.click(CreateAlertPage.checkbox_Customer_Name, "Incomplete customer name");
            Element.click(CreateAlertPage.checkbox_Customer_Information, "Incomplete customer information");
            Element.click(CreateAlertPage.checkbox_Transactional_Evidence,
                    "Incomplete supporting transactional evidence");
            Element.click(CreateAlertPage.checkbox_Reporter_Name, "Incomplete reporter name");
            Element.click(CreateAlertPage.checkbox_TMU_South_Generated, "TMU South Generated");
            Element.click(CreateAlertPage.checkbox_Unable_To_Read_Form,
                    "TMU North Generated:       Unable to read form");
        }
        if(AlertTypeOrSubType.equals("AML - Financial Markets")) {
            Element.select(CreateAlertPage.dropdown_Alert_Type, "Alert Type", "AML - Financial Markets");
        }
        if (!AlertOrgUnit.equals("Islands/Gibraltar")) {
            Element.select(CreateAlertPage.dropdown_Consent, "Consent", consent);
        }
        if(!Bureau.equals("")) {
            Element.select(CreateAlertPage.dropdown_Bureau, "Bureau dropdown menu", Bureau);
        }
        Element.click(CreateAlertPage.btn_Save, "Click Save");
        if (!ReportingSortCode.equals("")) {
            // Element.verifyTextContains(CreateAlertPage.button_Reporting_Sort_Code,
            // "Verify Reporting Sort Code",CRAFT_DB.getData("ReportingSortCode"));
            String sortcode = Element.getTextByValue(CreateAlertPage.input_Reporting_Sort_Code2);
            if (sortcode.equals(ReportingSortCode)) {
                Allure.step("matches with expected sort code");
            } else {
                fail("Verify Reporting Sort code\", \"Actual Sort code \"+sortcode +\" doesn't match with expected sort code \"+CRAFT_DB.getData(\"ReportingSortCode");
            }
        }
        Element.waitFor(2000);
        String alertId = Element.getText(AllAlertsPage.AlertID);
//		String header_text = Element.getText(CreateAlertPage.label_header);
//		String[] s1 = header_text.split(":");
//		System.out.println(header_text);
//		System.out.println(s1[2]);
//		Constants.alert_ID = s1[2].replace(" ", "");

        if (Constants.alert_ID.equals("")) {
            Constants.alert_ID = alertId;
            System.out.println(Constants.alert_ID);
        } else {
            if(AlertTypeOrSubType.equals("AML - Financial Markets")) {
                Constants.alert_ID = alertId;
            }
            Constants.alert_ID1 = alertId;
            System.out.println(Constants.alert_ID1);
        }
        Element.verifyText(CreateAlertPage.label_success, "Verify Alert creation",
                "CFG-20009 - Workflow action completed.");
        Allure.step("Generated Alert ID is " + Constants.alert_ID);
        if (E2E.equalsIgnoreCase("Y") && AlertTypeOrSubType.equals("AML - Manual SAR")
                && AlertOrgUnit.equals("United Kingdom")) {
//			VerifyE2EAlert("002_FLM_Alert_Link Account to New Alert", "AML - Suspicious Activity", "United Kingdom",
//					"No", "Cash", "", "", "", "Large cash withdrawal amount(s)", "223046", "");
        }
    }

    @When("^VerifyAssignedToForNewAlerts$")
    public void VerifyAssignedToForNewAlerts() throws InterruptedException {
        if (Element.IsDisplayed(AllAlertsPage.plus_button_People_And_Date)) {
            Element.click(AllAlertsPage.plus_button_People_And_Date, "plus_button_People_And_Date");
        }
        Element.verifyText(AllAlertsPage.label_Assigned_To, "Assigned To", " ");
    }

    @When("^VerifyAttachment$")
    public static void VerifyAttachment() {
        Element.click(AllAlertsPage.imgbutton_Content_Dropdown, "Contents");
        Element.click(AllAlertsPage.listdropdown_Attached_Files, "Attached Files");
        Element.click(AllAlertsPage.link_Attached_Files, "Attached Files");
        Element.verifyText(AllCasesPage.link_Document_Name, "Document Name", "Test.txt");
    }

    @When("^ChangeReportingSortCode \"([^\\\"]*)\"$")
    public void ChangeReportingSortCode(String ReportingSortCode) {
        // click select and option
        Element.click(CreateAlertPage.new_txt_Reporting_Sort_Code, "Reporting Sort code");
        Element.enterText(CreateAlertPage.new_txt_Reporting_Sort_Code, "Reporting Sort code", ReportingSortCode);
        Element.click(AllAlertsPage.button_Save_Alert_Details, "Save");
        // Element.click(CreateAlertPage.dropdown_Reporting_Sort_Code_Results, "Select
        // first result");
        String sortcode = Element.getTextByValue(CreateAlertPage.new_txt_Reporting_Sort_Code);
        System.out.println(sortcode);
        if (sortcode.equals(ReportingSortCode)) {
            Allure.step("Verify Reporting Sort code, Actual Sort code " + sortcode
                    + " matches with expected sort code " + ReportingSortCode); // modified by BAE
            // CRAFT_Report.LogInfo("Verify Reporting Sort code", "Actual Sort code
            // "+sortcode +" matches with expected sort code
            // "+CRAFT_DB.getData("ReportingSortCode"), Status.PASS);
        } else {

            fail("Verify Reporting Sort code\", \"Actual Sort code \"+sortcode +\" doesn't match with expected sort code \"ReportingSortCode\"");
            // CRAFT_Report.LogInfo("Verify Reporting Sort code", "Actual Sort code
            // "+sortcode +" doesn't match with expected sort code
            // "+CRAFT_DB.getData("ReportingSortCode"), Status.FAIL);
        }
    }

    @When("^AssignAlert \"([^\\\"]*)\"$")
    public void AssignAlert(String Name) throws InterruptedException {

        if (Constants.CurrentUserRole.equals("SupervisorUK") || Constants.CurrentUserRole.equals("FrontLineManagerUK")
                || Constants.CurrentUserRole.equals("TeamManagerUK") || Constants.CurrentUserRole.equals("")) {

            String assignedTo = Element.getText(AllAlertsPage.label_Assigned_To);
            System.out.println("Assigned To:" + assignedTo);
            Element.click(AllAlertsPage.button_Assign, "Assign");
            Element.select(AllAlertsPage.dropdown_Reason, "Reason", "Alert to be Assigned");
            Element.enterText(AllAlertsPage.text_area_Comment, "Comment", "Assigning this alert to another user");
            Element.click(AllAlertsPage.btn_Save, "Save");
            String name = Name;
            if (Name.equalsIgnoreCase("")) {
                name = Constants.CurrentUserName;
            }

            Element.enterText(AllAlertsPage.input_UserName, "User Name", name);
            Element.click(AllAlertsPage.btn_Search, "Search");
            /*
             * List<WebElement>
             * names=Element.GetListOfAllElements(AllAlertsPage.link_UserName_SearchResult);
             * for(int i=0;i<names.size();i++) { username=names.get(i).getText();
             * if(!assignedTo.equals(username)) {
             *
             * } }
             */
            Element.click(AllAlertsPage.link_UserName_SearchResult, "User name:" + name);

            if (Element.IsDisplayed(AllAlertsPage.link_Alert_Management)) {
                Element.click(AllAlertsPage.link_Alert_Management, "Alert Management");
                Element.click(AllAlertsPage.plus_button_People_And_Date, "plus_button_People_And_Date");
            } else {
                if (Element.IsDisplayed(AllAlertsPage.plus_button_People_And_Date)) {
                    Element.click(AllAlertsPage.plus_button_People_And_Date, "plus_button_People_And_Date");
                }
            }

            /*
             * if (Constants.alert_ID.contains("SM")) {
             * Element.click(AllAlertsPage.link_Alert_Management, "Alert Management"); }
             * else { if (Element.IsDisplayed(AllAlertsPage.plus_button_People_And_Date)) {
             * Element.click(AllAlertsPage.plus_button_People_And_Date,
             * "plus_button_People_And_Date"); } }
             */

            String updatedUSername = Element.getText(AllAlertsPage.label_Assigned_To);
            if (updatedUSername.equals(name)) {

                Allure.step(
                        "Validate whether alert assigned to " + name + "Alert successfully assigned to " + name); // modified
                                                                                                                    // by
                                                                                                                    // BAE
                // CRAFT_Report.LogInfo("Validate whether alert assigned to "+name, "Alert
                // successfully assigned to "+name, Status.PASS);
            } else {

                fail("Validate whether alert assigned to " + name + "Alert not assigned to " + name); // modified by BAE
                // CRAFT_Report.LogInfo("Validate whether alert assigned to "+name, "Alert not
                // assigned to "+name, Status.FAIL);
            }
        } else if (Constants.CurrentUserRole.equals("InvestigatorL1UK")
                || Constants.CurrentUserRole.equals("InvestigatorL2UK")) {
            if (!Element.IsDisplayed(AllAlertsPage.button_Assign)) {
                Allure.step("Validate Assign button from Key Actions: Assign button not shown to the user"); // modified
                                                                                                                        // by
                                                                                                                        // BAE
                // CRAFT_Report.LogInfo("Validate Assign button From Key Actions", "Assign
                // button not shown to the user "+Constants.CurrentUserRole, Status.PASS);
//				if (Constants.CurrentUserRole.equals("InvestigatorL1UK")
//						|| Constants.CurrentUserRole.equals("InvestigatorL2UK")) {
//					HomePageComponents home = new HomePageComponents();
//					home.NavigateToGroupWorkAndAllAlerts();
//					AllAlertsPageComponents a = new AllAlertsPageComponents();
//					a.SearchAlertByAlertID("A1807001023");
//					a.ClickAssignToMeAndVerify("CFG-20009 - Workflow action completed.");
            }
        } else {
            fail("Validate Assign button from Key Actions: Assign button shown to the user "); // modified by BAE
            // CRAFT_Report.LogInfo("Validate Assign button From Key Actions", "Assign
            // button shown to the user "+Constants.CurrentUserRole, Status.FAIL);
        }
    }

        @When("^AssignMyAlerts \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void AssignMyAlerts(String Name, String AssignedTo) throws InterruptedException {
        /*
         * List<WebElement>
         * myalerts=Element.GetListOfAllElements(AllAlertsPage.table_cell_Status);
         * List<WebElement>
         * checkbox=Element.GetListOfAllElements(AllAlertsPage.table_cell_checkBox);
         * List<WebElement>
         * alert_id=Element.GetListOfAllElements(AllAlertsPage.table_cell_Alert_ID);
         * for(int i=0;i<myalerts.size();i++) { String status=myalerts.get(i).getText();
         * if(!status.equals("Linked")) { Element.clickWebElement(checkbox.get(i),
         * "Check box of alert "+status); Constants.alert_ID=alert_id.get(i).getText();
         * break; } }
         */
//		L2  user added  by Muthu on 10/08/23
        if (Constants.CurrentUserRole.equals("SupervisorUK") || Constants.CurrentUserRole.equals("FrontLineManagerUK")
                || Constants.CurrentUserRole.equals("TeamManagerUK") || Constants.CurrentUserRole.equals("InvestigatorL2UK")|| Constants.CurrentUserRole.equals("")) {
            Element.click(AllAlertsPage.button_Assign, "Assign");
            Element.enterText(AllAlertsPage.text_area_Comment, "Comment", "Test");
            Element.click(AllAlertsPage.btn_Save, "Save");
            Element.enterText(AllAlertsPage.input_UserName, "User Name", Name);
            Element.click(AllAlertsPage.btn_Search, "Search");
            String username = AssignedTo;
            Element.click(AllAlertsPage.link_UserName_SearchResult, "User name:" + username);
        } else {
            if (!Element.IsDisplayed(AllAlertsPage.button_Assign)) {

                Allure.step("Validate Assign button\", \"Assign Button not shown to the user");
                // CRAFT_Report.LogInfo("Validate Assign button", "Assign Button not shown to
                // the user"+Constants.CurrentUserRole, Status.PASS);
            } else {

                fail("Validate Assign button\", \"Assign Button  shown to the user\"+Constants.CurrentUserRole");
                // CRAFT_Report.LogInfo("Validate Assign button", "Assign Button shown to the
                // user"+Constants.CurrentUserRole, Status.FAIL);
            }
        }
    }

    @When("^ValidateAssignedAlerts \"([^\\\"]*)\"$")
    public void ValidateAssignedAlerts(String Name) {
        String alerts[] = Constants.alert_ID.split(",");
        for (int i = 0; i < alerts.length; i++) {
            Element.click(AllAlertsPage.btn_Clear, "Clear");
            Element.enterText(AllAlertsPage.input_AlertID_filterBox, "Alert ID Filter Box", alerts[i]);
            Element.click(AllAlertsPage.btn_Search, "Search");
            Element.verifyText(AllAlertsPage.table_cell_AssinedTo, "Assigned To", Name);
        }
    }

    @When("^RequestCloseAlert \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void RequestCloseAlert(String AssignedTo, String Groups) throws InterruptedException {
        // Element.click(CreateAlertPage.tab_AlertKeyActions, "Alert Key Actions Tab");
        Actions action = new Actions(driver);
        WebElement collapsible_btn = driver.findElement(AllAlertsPage.tab_AlertKeyActions);
        action.moveToElement(collapsible_btn).build().perform();

        Element.click(AllAlertsPage.button_Request_Close, "Request Clsoe");
        Constants.AlertAction = "Request Close";
        Element.enterText(AllAlertsPage.input_UserName, "User Name", AssignedTo);
        if (Groups.equals("")) {
            Element.selectByIndex(CreateAlertPage.dropdown_group_ID, "Group", 1);
        } else {
            Element.select(CreateAlertPage.dropdown_group_ID, "Group", Groups);
        }
        Element.click(CreateAlertPage.button_Search, "Search");
        Element.click(AllAlertsPage.table_cell_UserName, "UserName");
        Element.enterText(AllAlertsPage.text_area_Comment, "Comment",
                "Alert Already Investigated.So I am closing this Alert");
        Element.click(CreateAlertPage.btn_Save, "Save");
        String actual_status = Element.getText(AllAlertsPage.val_AlertKeyActions).split(":")[0];
        if (actual_status.equals("Close Requested")) {
            Allure.step("Alert status mached with expected value Close Requested");
            // CRAFT_Report.LogInfo("Verify Alert Status", "Alert status matched with
            // expected value Close Requested", Status.PASS);
        } else {

            fail("Alert status not matched with expected value Close Requested");
            // CRAFT_Report.LogInfo("Verify Alert Status", "Alert status not matched with
            // expected value Close Requested", Status.FAIL);
        }
        if (Element.IsDisplayed(AllAlertsPage.plus_button_People_And_Date)) {
            Element.click(AllAlertsPage.plus_button_People_And_Date, "plus_button_People_And_Date");
        }
//		Element.verifyText(AllAlertsPage.label_Assigned_To, "Assigned To", AssignedTo);
    }
    @When("^CloseAlertAsNoNSuspicious$")
    public void CloseAlertAsNoNSuspicious() throws InterruptedException {
        if (Constants.CurrentUserRole.equals("InvestigatorL1UK")) {
            if (!Element.IsDisplayed(AllAlertsPage.btn_CloseAs_Non_Suspicious)) {
                Allure.step("Close As Non Suspicious Button not shown to the user");
            } else {
                fail("Close As Non Suspicious Button shown to the user");
            }
            return;
        }
        Element.click(AllAlertsPage.btn_CloseAs_Non_Suspicious, "Close as Non Suspicious");
        Element.enterText(AllAlertsPage.text_area_Comment, "Comment",
                "Nothing To Report.So I am closing this alert as non Suspicious");
         Element.click(AllAlertsPage.radio_btn_Stay_On_This_Alert, "Stay On this Alert");
        Element.click(CreateAlertPage.btn_Save, "Save");
        Element.verifyText(AllCasesPage.label_Success_Message, "Work Flow Action Completed Text",
                "CFG-20009 - Workflow action completed.");
//		String actual_text = Element.getText(AllAlertsPage.val_AlertKeyActions);
        /*
         * String actual_status = actual_text.split(":")[0]; if
         * (actual_status.equals("Closed Non Suspicious")) { Reporter.
         * addStepLog("Alert status matched with expected value Closed Non Suspicious");
         * } else {
         * fail("Alert status not matched with expected value Closed Non Suspicious"); }
         */
    }

    @When("^CloseAlertAsNoNSuspicious1$")
    public void CloseAlertAsNoNSuspicious1() throws InterruptedException {
        // if(Constants.CurrentUserRole.equals("InvestigatorL1UK"))

        if (Element.IsDisplayed(AllAlertsPage.btn_CloseAs_Non_Suspicious)) {

            Allure.step("Verify Close As Non Suspicious Button");
            // CRAFT_Report.LogInfo("Verify Close As Non Suspicious Button", "Close As Non
            // Suspicious Button not shown to the user", Status.PASS);
        } else {
            fail("Close As Non Suspicious Button not shown to the user");
            // CRAFT_Report.LogInfo("Verify Close As Non Suspicious Button", "Close As Non
            // Suspicious Button shown to the user", Status.FAIL);

        }
        // return;

        Element.click(AllAlertsPage.btn_CloseAs_Non_Suspicious, "Close as Non Suspicious");
        Element.enterText(AllAlertsPage.text_area_Comment, "Comment",
                "Nothing To Report.So I am closing this alert as non Suspicious");
//		Element.click(AllAlertsPage.radio_btn_Stay_On_This_Alert, "Stay On this Alert");
        Element.click(CreateAlertPage.btn_Save, "Save");
        if (!Element.IsDisplayed(AllAlertsPage.tab_AlertKeyActions)) {
            Element.click(AllAlertsPage.link_toolbar_AlertID,"AlertId");
        }
        String actual_status = Element.getText(AllAlertsPage.tab_AlertKeyActions).split(":")[0];

        if (actual_status.contains("Closed")) {

            Allure.step("Alert status matched with expected value Closed Non Suspicious");
            // CRAFT_Report.LogInfo("Verify Alert Status", "Alert status mached with
            // expected value Closed Non Suspicious", Status.PASS);
        } else {

            fail("Alert status not mached with expected value Closed Non Suspicious");
            // CRAFT_Report.LogInfo("Verify Alert Status", "Alert status not mached with
            // expected value Closed Non Suspicious", Status.FAIL);
        }

    }

    @When("^CloseAlertAsNoNSuspicious2$")
    public void CloseAlertAsNoNSuspicious2() throws InterruptedException {
        if (Constants.CurrentUserRole.equals("InvestigatorL1UK")) {
            if (!Element.IsDisplayed(AllAlertsPage.btn_CloseAs_Non_Suspicious)) {
                Allure.step("Close As Non Suspicious Button not shown to the user");
            } else {
                fail("Close As Non Suspicious Button shown to the user");
            }
            return;
        }
        Element.click(AllAlertsPage.btn_CloseAs_Non_Suspicious, "Close as Non Suspicious");
        Element.enterText(AllAlertsPage.text_area_Comment, "Comment",
                "Automation - closing this alert as non Suspicious");
        Element.click(CreateAlertPage.btn_Save, "Save");

        Constants.alert_ID = Element.getText(AllAlertsPage.table_cell_Alert_ID);
        Element.click(AllAlertsPage.table_cell_Alert_ID, "Alert ID " + Constants.alert_ID);
    }

    @When("^AssignedToCheck$")
    public void AssignedToCheck() throws InterruptedException {
        if (Element.IsDisplayed(AllAlertsPage.plus_button_People_And_Date)) {
            Element.click(AllAlertsPage.plus_button_People_And_Date, "plus_button_People_And_Date");
        }
        Element.verifyText(AllAlertsPage.label_Assigned_To, "Assigned To", " ");

    }

    @When("^VerifyToBeInvestigatedAlertStatus$")
    public void VerifyToBeInvestigatedAlertStatus() {
        String actual_status = Element.getText(AllAlertsPage.tab_AlertKeyActions).split(":")[0];
        System.out.println(actual_status);
        if (actual_status.equals("To Be Investigated")) {
            Allure.step("Alert status matched with expected value To Be Investigated");
            // CRAFT_Report.LogInfo("Verify Alert Status", "Alert status matched with
            // expected value To Be Investigated", Status.PASS);
        } else {
            fail("Alert status not matched with expected value To Be Investigated");
            // CRAFT_Report.LogInfo("Verify Alert Status", "Alert status not matched with
            // expected value To Be Investigated", Status.FAIL);
        }
    }

    @When("^NavigateToAlertContentsEmail$")
    public static void NavigateToAlertContentsEmail() {
        // Element.click(AllAlertsPage.imgbutton_Content_Dropdown, "Content");
        // //commented by BAE
        Element.javaScriptClick(AllAlertsPage.imgbutton_Content_Dropdown, "Content"); // added by BAE
        Element.click(AllCasesPage.listdropdown_Email, "Email from Content List");
        Element.click(AllCasesPage.link_Email_Tab, "Email Tab");
    }

    public void CreateAlertFromHomePage() throws InterruptedException {
        Element.click(CreateAlertPage.btn_CreateAlertHomePage, "Quick Create Alert");
        CreateAlertAndVerify("002_FLM_Alert_Link Account to New Alert", "AML - Suspicious Activity", "United Kingdom",
                "223046", "", "Cash", "", "", "", "Large cash withdrawal amount(s)", "", "No", "");
    }

    @Then("^QuickCreateAlertFromHomePage$")
    public void QuickCreateAlertFromHomePage() {
        Element.MouseOverForMenu(CreateAlertPage.btn_QuickCreateAlertHomePage, "Quick Create Alert Icon");
        Element.click(CreateAlertPage.btn_QuickCreateManualSARAlert, "Quick Create Alert");
        String caseType = Element.getText(CreateCasePage.label_type_subType);
        if (caseType.equals("AML - Manual SAR")) {

            Allure.step("The Alert has been created successfully");
            // CRAFT_Report.LogInfo("Quick Create Manual SAR Alert From Home Page", "The
            // Alert has been created successfully", Status.PASS);
        }

        else {

            fail("The Alert has not been created successfully");
            // CRAFT_Report.LogInfo("Quick Create Manual SAR Alert From Home Page", "The
            // Alert has not been created successfully", Status.FAIL);
        }
        String header_text = Element.getText(CreateAlertPage.label_header);
        String[] s1 = header_text.split(":");
        System.out.println(header_text);
        System.out.println(s1[2]);
        Constants.alert_ID = s1[2].replace(" ", "");
    }

    @Then("^VerifyE2EAlert \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    // This method verifies every field that can be selected upon creating an alert
    // and is only intended to be used if testing an E2E alert
    public static void VerifyE2EAlert(String Alert_Description, String AlertTypeOrSubType, String AlertOrgUnit,
            String Bureau, String Category, String Alert_Reason, String Reported_By, String Alert_Type,
            String Sub_Category, String ReportingSortCode, String Due_Date) {
        Element.verifyTextareaText(CreateAlertPage.textarea_Alert_Description, "Type Alert Description",
                Alert_Description);
        Element.verifyText(AllAlertsPage.label_Type_Sub_Type, "Select Type/Sub Type", AlertTypeOrSubType);
        Element.verifyTextContains(CreateAlertPage.dropdown_orgnization_unit, "Select Org Unit", AlertOrgUnit);
        Element.verifyTextContains(CreateAlertPage.dropdown_Consent, "Verify Consent = Not Applicable",
                "Not Applicable");
        Element.verifyTextContains(CreateAlertPage.dropdown_Bureau, "Verify Bureau Value", Bureau);
        Element.verifyTextContains(AllAlertsPage.tab_AlertKeyActions, "Verify Alert Status", "To Be Investigated");
        // Verify additional checkboxes
        // Expand Manual Sar Details

        Element.click(AllAlertsPage.plus_button_Manual_SAR_Details, "Manual SAR Details");
        Element.isChecked(CreateAlertPage.checkbox_Customer_Information, "Incomplete customer information");
        Element.isChecked(CreateAlertPage.checkbox_Customer_Name, "Incomplete customer name");
        Element.isChecked(CreateAlertPage.checkbox_DOB, "Incomplete Customer DOB");
        Element.isChecked(CreateAlertPage.checkbox_Pre_Event_TMU, "Incorrectly submitted to Pre Event/TMU");
        Element.isChecked(CreateAlertPage.checkbox_Reason_For_Suspicion, "Incomplete reason/rationale for suspicion");
        Element.isChecked(CreateAlertPage.checkbox_Reporter_Contacter_Number, "Incomplete reporter contact number");
        Element.isChecked(CreateAlertPage.checkbox_Reporter_Name, "Incomplete reporter name");
        Element.isChecked(CreateAlertPage.checkbox_Reporting_Sort_Code, "Incomplete reporting sort code");
        Element.isChecked(CreateAlertPage.checkbox_Sortcode_Account_Number,
                "Incomplete/incorrect sort code and account number");
        Element.isChecked(CreateAlertPage.checkbox_TMU_North_Generated, "TMU North Generated");
        Element.isChecked(CreateAlertPage.checkbox_TMU_South_Generated, "TMU South Generated");
        Element.isChecked(CreateAlertPage.checkbox_Transactional_Evidence,
                "Incomplete supporting transactional evidence");
        Element.isChecked(CreateAlertPage.checkbox_Unable_To_Read_Form,
                "TMU North Generated:       Unable to read form");

        // Verify Dropdown Menus
        Element.verifyTextContains(CreateAlertPage.dropdown_Alert_category, "Category", Category);
        Element.verifyText(AllAlertsPage.label_Alert_Reason, "Alert Reason", Alert_Reason);
        // verify Reported By
        String reportedBy = Element.getTextByValue(CreateAlertPage.field_Reported_By);
        if (reportedBy.equals(Reported_By)) {

            Allure.step("Verify Reported By field\", \"Reported By field correctly populated");
            // CRAFT_Report.LogInfo("Verify Reported By field", "Reported By field correctly
            // populated", Status.PASS);
        } else {

            fail("Reported By field incorrectly populated");
            // CRAFT_Report.LogInfo("Verify Reported By field", "Reported By field
            // incorrectly populated", Status.FAIL);
        }
        Element.verifyTextContains(CreateAlertPage.dropdown_Alert_Type, "Alert Type", Alert_Type);
        Element.verifyTextContains(CreateAlertPage.dropdown_Sub_Category, "Sub Category", Sub_Category);
        // Need to Verify newly create alert is unassigned
        String dueDate = Element.getTextByValue(AllAlertsPage.input_Due_Date);
        if (dueDate.equals(Due_Date)) {

            Allure.step("Due Date field correctly populated");
            // CRAFT_Report.LogInfo("Verify Due Date field", "Due Date field correctly
            // populated", Status.PASS);
        } else {

            fail("Due Date field incorrectly populated");
            // CRAFT_Report.LogInfo("Verify Due Date field", "Due Date field incorrectly
            // populated", Status.FAIL);
        }
        Element.verifyTextContains(CreateAlertPage.button_Reporting_Sort_Code, "Verify Reporting Sort Code",
                ReportingSortCode);
        // Verify document is attached
        Element.click(AllAlertsPage.imgbutton_Content_Dropdown, "Contents");
        Element.click(AllAlertsPage.listdropdown_Attached_Files, "Attached Files tab");
        VerifyAttachment();

    }

    @Then("^Verify CloseAs_Non_Suspicious Key action is present\"([^\\\"]*)\",\\\"([^\\\\\\\"]*)\\\"$")
    public void verify_CloseAs_Non_Suspicious_Key_action_is_present(String ddn, String SuccessMessage)
            throws Throwable {
        assertTrue(Element.IsDisplayed(AllAlertsPage.btn_CloseAs_Non_Suspicious));
        Element.javaScriptClick(AllAlertsPage.btn_CloseAs_Non_Suspicious, "CloseAs_Non_Suspicious");
        Element.select(CreateAlertPage.dropdown_Alert_Reason, "Reason", ddn);
        Element.enterText(NCADisclosureManagementPage.text_comment, "Comment", "TestAutomation");
        Element.javaScriptClick(NCADisclosureManagementPage.btn_Save, "save");
        Element.verifyTextContains(AllCasesPage.label_Success_Message, "Suucess Message", SuccessMessage);

    }

    @Then("^Verify CloseAs Non suspicious Key action is not present$")
    public void verify_CloseAs_Non_suspicious_Key_action_is_not_present() throws Throwable {
        assertFalse(Element.IsDisplayed(AllAlertsPage.btn_CloseAs_Non_Suspicious));

    }

    @When("^Link Counter Party To Current Alert \"([^\"]*)\"$")
    public void link_Counter_Parties_To_Current_Alert(String CounterPartyName) throws Throwable {
        Element.check(AllCasesPage.imgbutton_Subjects_Dropdown, "Subject");
        Element.click(AllCasesPage.link_CounterParties, "CounterParty Tab");
        Element.click(AllCasesPage.linkcase_counterparty, "link Arrow");
        Element.click(AssociatedPartiesPage.button_Clear, "Clear");
        Element.enterText(AssociatedPartiesPage.Type_counterpartyName, "Counter Party Name", CounterPartyName);
        Element.click(AssociatedPartiesPage.button_Search, "Search");
        Element.click(CounterPartiesPage.table_column_checkBox, "First CounterParty");
        Element.click(CounterPartiesPage.img_linkToCurrentAlert, "link to current Alert");

    }

    @When("^CustomerDecisionComplete\\(Atlease (\\d+) Exit\\)$")
    public void customerdecisioncomplete_Atlease_Exit(int arg1) throws Throwable {
        if (Element.IsDisplayed(AllCasesPage.Button_Customer_Decision_Complete_AtLeast1Exit)) {
            Element.click(AllCasesPage.Button_Customer_Decision_Complete_AtLeast1Exit,
                    "Customer_Decision_Complete_AtLeast1Exit");
            Constants.AlertAction = "Customer Decision Complete (Atlease one Exits)";
            Element.enterText(NCADisclosureManagementPage.text_comment, "Comment", "Testing Practice");
            Element.javaScriptClick(NCADisclosureManagementPage.btn_Save, "Save");
        }else {
            fail("Customer_Decision_Complete_AtLeast1Exit Keyaction is not displayed");
        }
    }

    @Then("^link CP to New Alert \"([^\"]*)\"$")
    public void link_CP_to_New_Alert(String type) throws Throwable {
        Element.click(CounterPartiesPage.table_column_checkBox, "First CounterParty");
        Constants.CounterParties = Element.getText(CounterPartiesPage.tablecell_Name);
        Element.click(CounterPartiesPage.img_createAlertOnAssociatedCP, "create new Alert");
        CreateAlertPageComponents.CreateAlertAndVerify("002_FLM_Alert_Link Account to New Alert", type,
                "United Kingdom", "111111", "", "Cash", "", "", "", "Large cash withdrawal amount(s)", "", "No", "");

    }

    @When("^Unlink$")
    public void unlink() throws Throwable {
        Element.click(AllCasesPage.imgbutton_Entities_Dropdown, "Entited");
        Element.click(AllCasesPage.tab_CurrentAlert, "CurrentAlert");
        Element.click(AllAlertsPage.table_cell_Alert_ID, "AlertID");
        Element.click(AllAlertsPage.btn_Unlink, "UnLink");
        Element.enterText(AllAlertsPage.text_area_Comment, "Comment", "Test");
        Element.click(AllAlertsPage.btn_Save, "save");

    }

    @When("^SelectGroupAndMatchingUser \"([^\\\"]*)\", \"([^\\\"]*)\"$")
    public void SelectGroupAndMatchingUser(String Group, String MatchginUser) {
        Element.select(AllAlertsPage.dropdown_InGroup, "Select Role", Group);
        Element.click(AllAlertsPage.btn_Search, "Search");
        String matchginUserElement=AllAlertsPage.actionButton.replaceAll("X", MatchginUser);
        By matchginUserSelect=By.xpath(matchginUserElement);
        Element.click(matchginUserSelect, "MatchginUser");
    }


    @When("^Verify whether fields are greyed out for the alert$")
    public void VerifyGreyedOutAlertFields() {
        if(Element.IsEnabled(AllCasesPage.changeAlertType)) {
            System.out.println("Alert fields are enabled");
            fail("Alert fields are enabled");
        }else {
            System.out.println("Alert fields are not enabled");
            Allure.step("Alert fields are not enabled");
        }
    }

    @When("^Verify whether fields are greyed out for the case$")
    public void VerifyGreyedOutCaseField() {
        if(Element.IsEnabled(AllCasesPage.changeCaseType)) {
            System.out.println("Case fields are enabled");
            fail("Case fields are enabled");
        }else {
            System.out.println("Case fields are not enabled");
            Allure.step("Case fields are not enabled");
        }
    }


}
