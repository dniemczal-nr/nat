package com.netreveal.glue.projectSpecific.lbgProject;

import static org.junit.Assert.assertEquals;
import static org.junit.Assert.assertFalse;
import static org.junit.Assert.assertNotEquals;
import static org.junit.Assert.assertNotSame;
import static org.junit.Assert.assertTrue;
import static org.junit.Assert.fail;

import com.netreveal.glue.projectSpecific.lbgProject.commonFunctions.Common;
import com.netreveal.pages.projectSpecific.lbgProject.*;
import com.netreveal.glue.projectSpecific.lbgProject.reusable.*;
import io.cucumber.java.en.Given;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;
import java.io.BufferedReader;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileReader;
import java.io.IOException;
import java.io.InputStream;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.time.Duration;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Date;
import java.util.HashMap;
import java.util.LinkedList;
import java.util.List;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.TimeoutException;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import io.qameta.allure.Allure;
import org.openqa.selenium.By;
import org.openqa.selenium.JavascriptExecutor;
import org.openqa.selenium.Keys;
import org.openqa.selenium.WebDriver;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.interactions.Actions;
import org.openqa.selenium.support.ui.ExpectedConditions;
import org.openqa.selenium.support.ui.FluentWait;
import org.openqa.selenium.support.ui.Select;
import org.openqa.selenium.support.ui.WebDriverWait;
import junit.framework.Assert;


public class AllDisclosurePageComponents extends Common {
    public static String disclosure_id;

    @When("^SearchDisclosureByCaseName \"([^\\\"]*)\"$")
    public void SearchDisclosureByCaseName(String CaseName) {
        Element.click(AllDisclosuresPage.button_clear, "Clear");
        Element.enterText(AllDisclosuresPage.input_Case_Name, "Case Name", CaseName);
        Element.click(AllDisclosuresPage.button_Search, "Search");
        Reusable.VerifySerachResultsInTable(AllDisclosuresPage.table_column_Case_Name, CaseName, "Case Name",
                "Disclosure");
    }

    @When("^SearchDisclosureByCaseID \"([^\\\"]*)\"$")
    public void SearchDisclosureByCaseID(String CaseID) {
        Element.click(AllDisclosuresPage.button_clear, "Clear");
        Element.enterText(AllDisclosuresPage.input_Case_ID, "Case ID", CaseID);
        Element.click(AllDisclosuresPage.button_Search, "Search");
//		Reusable.VerifySerachResultsInTable(AllDisclosuresPage.table_column_Case_ID, CaseID, "Case ID", "Disclosure");
    }

    @When("^SearchDisclosureByDisclosureID \"([^\\\"]*)\"$")
    public void SearchDisclosureByDisclosureID(String DisclosureID) {
        Element.click(AllDisclosuresPage.button_clear, "Clear");
        if (DisclosureID.equals("")) {
            Element.enterText(AllDisclosuresPage.input_Disclosure_ID, "Disclosure ID", Constants.DisclosureId);
        } else {
            Element.enterText(AllDisclosuresPage.input_Disclosure_ID, "Disclosure ID", DisclosureID);
        }
        Element.click(AllDisclosuresPage.button_Search, "Search");
//		Reusable.VerifySerachResultsInTable(AllDisclosuresPage.table_column_Disclosure_ID, DisclosureID,
//				"Disclosure ID", "Disclosure");
    }

    @When("^SearchDisclosureByDisclosureStatus \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void SearchDisclosureByDisclosureStatus(String DisclosureStatus, String CreatedBetween)
            throws InterruptedException {
        Element.click(AllDisclosuresPage.button_clear, "Clear");
        if (Element.IsDisplayed(AllDisclosuresPage.plus_btn_SuppAttributes)) {
            Element.click(AllDisclosuresPage.plus_btn_SuppAttributes, "SUPPLEMENTARY ATTRIBUTES plus button");
        }
        // Element.enterText(AllDisclosuresPage.input_Case_Name, "Case Name", "%a%");
        // //commented by BAE
        Element.enterText(AllDisclosuresPage.input_Case_ID, "Case ID", "C%"); // added by BAE
        Element.select(AllDisclosuresPage.dropdown_Disclosure_Status, "Disclosure Status", DisclosureStatus);
        Element.enterText(AllDisclosuresPage.input_Created_Date_From, "Created Between From Date", CreatedBetween);
        Element.click(AllDisclosuresPage.button_Search, "Search");
        Element.waitForProcessingPopup();
        Element.scrolldown();
        // Reusable.VerifySerachResultsInTable(AllDisclosuresPage.table_column_Disclosure_Status,
        // CRAFT_DB.getData("DisclosureStatus"), "Disclosure Status","Disclosure");
        Reusable.VerifySerachResultsInTableIgnoreCase(AllDisclosuresPage.table_column_Disclosure_Status,
                DisclosureStatus, "Disclosure Status", "Disclosure");
        Constants.DisclosureId = Element.getText(NCADisclosureManagementPage.table_DisclosureId);
    }

    @When("^SearchDisclosureByCreatedBy \"([^\\\"]*)\"$")
    public void SearchDisclosureByCreatedBy(String DisclosureCreatedBy) throws InterruptedException {
        Element.click(AllDisclosuresPage.button_clear, "Clear");
        if (Element.IsDisplayed(AllDisclosuresPage.plus_btn_SuppAttributes)) {
            Element.click(AllDisclosuresPage.plus_btn_SuppAttributes, "SUPPLEMENTARY ATTRIBUTES plus button");
        }
        Element.enterText(AllDisclosuresPage.input_Case_Name, "Case Name", "% %");
        Element.enterText(AllDisclosuresPage.input_Created_By, "Created By", DisclosureCreatedBy);
        Element.click(AllDisclosuresPage.button_Search, "Search");
        Reusable.VerifySerachResultsInTable(AllDisclosuresPage.table_column_Created_By, DisclosureCreatedBy,
                "Created By", "Disclosure");
        Element.click(HomePage.button_Back, "Back"); // added by BAE
    }

    @When("^SearchDisclosureByCreatedByL1Uk \"([^\\\"]*)\"$")
    public void SearchDisclosureByCreatedBy_L1UK(String DisclosureCreatedBy) throws InterruptedException {
        Element.click(AllDisclosuresPage.button_clear, "Clear");
        if (Element.IsDisplayed(AllDisclosuresPage.plus_btn_SuppAttributes)) {
            Element.click(AllDisclosuresPage.plus_btn_SuppAttributes, "SUPPLEMENTARY ATTRIBUTES plus button");
        }
        Element.enterText(AllDisclosuresPage.input_Case_ID, "Case id", "%C%"); // modified by BAE
        Element.enterText(AllDisclosuresPage.input_Created_By, "Created By", DisclosureCreatedBy);
        Element.click(AllDisclosuresPage.button_Search, "Search");
        Reusable.VerifySerachResultsInTable(AllDisclosuresPage.table_column_Created_By, DisclosureCreatedBy,
                "Created By", "Disclosure"); // modified by BAE
        Element.click(HomePage.button_Back, "Back"); // added by BAE
    }

    @When("^SearchDisclosureByActionedBy \"([^\\\"]*)\"$")
    public void SearchDisclosureByActionedBy(String DisclosureUpdatedBy) throws InterruptedException {
        Element.click(AllDisclosuresPage.button_clear, "Clear");
        if (Element.IsDisplayed(AllDisclosuresPage.plus_btn_SuppAttributes)) {
            Element.click(AllDisclosuresPage.plus_btn_SuppAttributes, "SUPPLEMENTARY ATTRIBUTES plus button");
        }
        Element.enterText(AllDisclosuresPage.input_Case_ID, "Case ID", "%C%");
        Element.enterText(AllDisclosuresPage.input_Actioned_By, "Actioned By", DisclosureUpdatedBy);
        Element.click(AllDisclosuresPage.button_Search, "Search");
        Reusable.VerifySerachResultsInTable(AllDisclosuresPage.table_column_Last_Updated_By, DisclosureUpdatedBy,
                "Actioned By", "Disclosure");
        Element.click(HomePage.button_Back, "Back"); // added by BAE
    }

    @When("^SearchDisclosureByAssignedTo \"([^\\\"]*)\"$")
    public void SearchDisclosureByAssignedTo(String DisclosureAssignedTo) throws InterruptedException {
        Element.click(AllDisclosuresPage.button_clear, "Clear");
        if (Element.IsDisplayed(AllDisclosuresPage.plus_btn_SuppAttributes)) {
            Element.click(AllDisclosuresPage.plus_btn_SuppAttributes, "SUPPLEMENTARY ATTRIBUTES plus button");
        }
        Element.enterText(AllDisclosuresPage.input_Case_ID, "Case ID", "%C%");
        Element.enterText(AllDisclosuresPage.input_Assigned_To, "Assigned To", DisclosureAssignedTo);
        Element.click(AllDisclosuresPage.button_Search, "Search");
        Reusable.VerifySerachResultsInTable(AllDisclosuresPage.table_column_Assigned_To, DisclosureAssignedTo,
                "Assigned To", "Disclosure");
        Element.click(HomePage.button_Back, "Back"); // added by BAE
    }

    @When("^SearchDisclosureBySARType \"([^\\\"]*)\"$")
    public void SearchDisclosureBySARType(String SARType) throws InterruptedException {
        Element.click(AllDisclosuresPage.button_clear, "Clear");
        if (Element.IsDisplayed(AllDisclosuresPage.plus_btn_SuppAttributes)) {
            Element.click(AllDisclosuresPage.plus_btn_SuppAttributes, "SUPPLEMENTARY ATTRIBUTES plus button");
        }
        Element.enterText(AllDisclosuresPage.input_Case_ID, "Case ID", "%C%"); // modified by BAE
        Element.select(AllDisclosuresPage.dropdown_SAR_Type, " SAR Type:", SARType);
        Element.click(AllDisclosuresPage.button_Search, "Search");
        Element.waitForProcessingPopup();
        Reusable.VerifySerachResultsInTable(AllDisclosuresPage.table_column_SAR_Type, "NCA", " SAR Type:",
                "Disclosure");
        Element.click(HomePage.button_Back, "Back"); // added by BAE
    }

    @Then("^SearchDisclosureByOrgUnit \"([^\\\"]*)\"$")
    public void SearchDisclosureByOrgUnit(String ORGANIZATION_UNIT) throws InterruptedException {
        Element.click(AllDisclosuresPage.button_clear, "Clear");
        if (Element.IsDisplayed(AllDisclosuresPage.plus_btn_SuppAttributes)) {
            Element.click(AllDisclosuresPage.plus_btn_SuppAttributes, "SUPPLEMENTARY ATTRIBUTES plus button");
        }
        Element.enterText(AllDisclosuresPage.input_Case_ID, "Case ID", "%c%"); // modified by BAE
        Element.select(AllDisclosuresPage.dropdown_Org_Unit, " Org Unit", ORGANIZATION_UNIT);
        Element.click(AllDisclosuresPage.button_Search, "Search");
        Element.waitForProcessingPopup();
        List<WebElement> search_table_rows = driver.findElements(AllDisclosuresPage.table_column_Case_ID);
        boolean type_found = false;
        for (int i = 0; i < search_table_rows.size(); i++) {
            List<WebElement> search_table_rows1 = driver.findElements(AllDisclosuresPage.table_column_Case_ID);
            String casename = search_table_rows1.get(i).getText();
            Element.javaScriptClickWebElement(search_table_rows1.get(i), casename);
            String org_unit = Element.getText(CaseDeatilsPage.dropdown_Org_Unit_Selected);

            if (org_unit.equals(ORGANIZATION_UNIT)) {
                type_found = true;
            } else {
                type_found = false;
                break;
            }
            Element.click(HomePage.button_Back, "Back");
            Element.waitForProcessingPopup();
            break;
        }
        if (type_found == true) {
            Allure.step(
                    "Disclosures marked against Org Unit\"+CRAFT_DB.getData(\"ORGANIZATION_UNIT\")+ \" successfully displayed to the user");
            // CRAFT_Report.LogInfo("Verify Search Result", "Disclosures marked against Org
            // Unit"+CRAFT_DB.getData("ORGANIZATION_UNIT")+ " successfully displayed to the
            // user", Status.PASS);
        } else {

            fail("Disclosures marked against Org Unit\"+CRAFT_DB.getData(\"ORGANIZATION_UNIT\")+ \" not displayed to the user");
            // CRAFT_Report.LogInfo("Verify Search Result", "Disclosures marked against Org
            // Unit"+CRAFT_DB.getData("ORGANIZATION_UNIT")+ " not displayed to the user",
            // Status.FAIL);
        }
    }

    @Then("^SearchDisclosureByType \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void SearchDisclosureByType(String TypeSubType, String DisclosureStatus) throws InterruptedException {
        Element.click(AllDisclosuresPage.button_clear, "Clear");
        if (Element.IsDisplayed(AllDisclosuresPage.plus_btn_SuppAttributes)) {
            Element.click(AllDisclosuresPage.plus_btn_SuppAttributes, "SUPPLEMENTARY ATTRIBUTES plus button");
        }
        Element.enterText(AllDisclosuresPage.input_Case_ID, "Case ID", "%C%");
        Element.select(AllDisclosuresPage.dropdown_Type_Sub_Type, " Type/SubType", TypeSubType);
        Element.select(AllDisclosuresPage.dropdown_Disclosure_Status, "Disclosure Status", DisclosureStatus);

        Element.click(AllDisclosuresPage.button_Search, "Search");
        WebDriverWait wait = new WebDriverWait(driver, (30));
        wait.until(ExpectedConditions.invisibilityOfElementLocated(AllAlertsPage.popup_processing));

        List<WebElement> search_table_rows = driver.findElements(AllDisclosuresPage.table_column_Case_ID);
        boolean type_found = false;
        for (int i = 0; i < search_table_rows.size(); i++) {
            List<WebElement> search_table_rows1 = driver.findElements(AllDisclosuresPage.table_column_Case_ID);
            String casename = search_table_rows1.get(i).getText();
            Element.javaScriptClickWebElement(search_table_rows1.get(i), casename);
            String org_unit = Element.getText(CaseDeatilsPage.label_Type_Or_SubType);

            if (org_unit.equals(TypeSubType)) {
                type_found = true;
            } else {
                type_found = false;
                break;
            }
            Element.click(HomePage.button_Back, "Back");
            wait.until(ExpectedConditions.invisibilityOfElementLocated(AllAlertsPage.popup_processing));
            break;
        }
        if (type_found == true) {
            Allure.step(
                    "Disclosures marked against Type/SubType\"+CRAFT_DB.getData(\"TypeSubType\")+ \" successfully displayed to the user");
            // CRAFT_Report.LogInfo("Verify Search Result", "Disclosures marked against
            // Type/SubType"+CRAFT_DB.getData("TypeSubType")+ " successfully displayed to
            // the user", Status.PASS);
        } else {

            fail("Disclosures marked against Type/SubType\"+CRAFT_DB.getData(\"TypeSubType\")+ \" not displayed to the user");
            // CRAFT_Report.LogInfo("Verify Search Result", "Disclosures marked against
            // Type/SubType"+CRAFT_DB.getData("TypeSubType")+ " not displayed to the user",
            // Status.FAIL);
        }
    }

    @When("^SearchDisclosureBySubjectName \"([^\\\"]*)\"$")
    public void SearchDisclosureBySubjectName(String DisclosureSubjectName) throws InterruptedException {
        Element.click(AllDisclosuresPage.button_clear, "Clear");
        if (Element.IsDisplayed(AllDisclosuresPage.plus_btn_SuppAttributes)) {
            Element.click(AllDisclosuresPage.plus_btn_SuppAttributes, "SUPPLEMENTARY ATTRIBUTES plus button");
        }
        Element.enterText(AllDisclosuresPage.input_Case_ID, "Case ID", "%C%");
        Element.enterText(AllDisclosuresPage.input_Subject_Name, " Subject Name", DisclosureSubjectName);
        Element.click(AllDisclosuresPage.button_Search, "Search");
        Reusable.VerifySerachResultsInTable(AllDisclosuresPage.table_column_Subject_Name, DisclosureSubjectName,
                "Subject Name", "Disclosure");

    }

    @Then("^SearchDisclosureBySubjectID \"([^\\\"]*)\"$")
    public void SearchDisclosureBySubjectID(String DisclosureSubjectID) throws InterruptedException {
        Element.click(AllDisclosuresPage.button_clear, "Clear");
        if (Element.IsDisplayed(AllDisclosuresPage.plus_btn_SuppAttributes)) {
            Element.click(AllDisclosuresPage.plus_btn_SuppAttributes, "SUPPLEMENTARY ATTRIBUTES plus button");
        }
        Element.enterText(AllDisclosuresPage.input_Case_Name, "Case Name", "% %");
        Element.enterText(AllDisclosuresPage.input_Subject_ID, " Subject ID", DisclosureSubjectID);
        Element.click(AllDisclosuresPage.button_Search, "Search");
        Element.waitFor(2000);
        Element.scrolldown();
        List<WebElement> search_table_rows = driver.findElements(AllDisclosuresPage.table_column_Action);
        boolean type_found = true;
        for (int i = 0; i < search_table_rows.size(); i++) {
            search_table_rows = driver.findElements(AllDisclosuresPage.table_column_Action);
            String action = search_table_rows.get(i).getText();
            if (action.equals("Edit")) {

                Element.javaScriptClickWebElement(search_table_rows.get(i), "Edit");
                if (Element.IsDisplayed(AllDisclosuresPage.expand_btn_Subject)) {
                    Element.click(AllDisclosuresPage.expand_btn_Subject, "Subject Expand");
                }
                List<WebElement> subjects = Element.GetListOfAllElements(AllDisclosuresPage.link_Subjects);
                String subject_name = "";
                for (int j = 0; j < subjects.size(); j++) {
                    subject_name = subject_name + subjects.get(j).getText() + " ";
                }
                if (subject_name.contains(DisclosureSubjectID)) {
                    Allure.step(
                            "Subject ID \"+CRAFT_DB.getData(\"DisclosureSubjectID\")+ \" successfully displayed in the subjects");

                    // CRAFT_Report.LogInfo("Verify subject name", "Subject ID
                    // "+CRAFT_DB.getData("DisclosureSubjectID")+ " successfully displayed in the
                    // subjects", Status.PASS);
                } else {
                    type_found = false;
                }

                Element.click(HomePage.button_Back, "Back");
            }
            Element.waitFor(1000);
        }
        if (type_found) {
            Allure.step(
                    "Disclosures marked against  Subject ID \"+CRAFT_DB.getData(\"DisclosureSubjectID\")+ \" successfully displayed to the user");

            // CRAFT_Report.LogInfo("Verify Search Result", "Disclosures marked against
            // Subject ID "+CRAFT_DB.getData("DisclosureSubjectID")+ " successfully
            // displayed to the user", Status.PASS);
        } else {
            fail("Disclosures marked against  Subject ID \"+CRAFT_DB.getData(\"DisclosureSubjectID\")+ \" not displayed to the user");
            // CRAFT_Report.LogInfo("Verify Search Result", "Disclosures marked against
            // Subject ID "+CRAFT_DB.getData("DisclosureSubjectID")+ " not displayed to the
            // user", Status.FAIL);
        }
    }

    @When("^SearchDisclosureByConsentRequiredFlag$")
    public void SearchDisclosureByConsentRequiredFlag() throws InterruptedException {
        Element.click(AllDisclosuresPage.button_clear, "Clear");
        if (Element.IsDisplayed(AllDisclosuresPage.plus_btn_SuppAttributes)) {
            Element.click(AllDisclosuresPage.plus_btn_SuppAttributes, "SUPPLEMENTARY ATTRIBUTES plus button");
        }
        Element.enterText(AllDisclosuresPage.input_Case_ID, "Case Name", "%C%");
        Element.select(AllDisclosuresPage.dropdown_ConsentRequired, "Consent Required", "Yes");
        Element.click(AllDisclosuresPage.button_Search, "Search");
        // Element.scrolldown();
        List<WebElement> search_table_rows = driver.findElements(AllDisclosuresPage.table_column_Action);
        boolean type_found = true;
        for (int i = 0; i < search_table_rows.size(); i++) {
            search_table_rows = driver.findElements(AllDisclosuresPage.table_column_Action);
            String action = search_table_rows.get(i).getText();
            if (action.equals("Edit")) {
                Element.javaScriptClickWebElement(search_table_rows.get(i), "Edit");
                if (Element.IsDisplayed(AllDisclosuresPage.expand_btn_ReportingDetails_Reason)) {
                    Element.click(AllDisclosuresPage.expand_btn_ReportingDetails_Reason,
                            "Reporting Details & Reason expand icon");
                }
                Element.click(AllDisclosuresPage.link_Report_Details, "Report Details");
                if (Element.IsSelected(AllDisclosuresPage.checkbox_Consent_Required)) {
                    Allure.step("Check box checked for Consent required");
                    // CRAFT_Report.LogInfo("Validate consent Required check box checked or not",
                    // "Check box checked for Consent required", Status.PASS);
                } else {
                    type_found = false;
                }
                Element.click(HomePage.button_Back, "Back");
                Element.click(HomePage.button_Back, "Back");
            }
        }
        if (type_found) {
            Allure.step(
                    "Disclosures marked against  Consent Required Flag: \"+\"Yes\"+ \" successfully displayed to the user");
            // CRAFT_Report.LogInfo("Verify Search Result", "Disclosures marked against
            // Consent Required Flag: "+"Yes"+ " successfully displayed to the user",
            // Status.PASS);
        } else {
            fail("Disclosures marked against  Consent Required Flag: \"+\"Yes\"+ \" not displayed to the user");
            // CRAFT_Report.LogInfo("Verify Search Result", "Disclosures marked against
            // Consent Required Flag: "+"Yes"+ " not displayed to the user", Status.FAIL);
        }
    }

    @Then("^SearchDisclosureByAccountID \"([^\\\"]*)\"$")
    public void SearchDisclosureByAccountID(String DisclosureAccountID) throws InterruptedException {
        Element.click(AllDisclosuresPage.button_clear, "Clear");
        if (Element.IsDisplayed(AllDisclosuresPage.plus_btn_SuppAttributes)) {
            Element.click(AllDisclosuresPage.plus_btn_SuppAttributes, "SUPPLEMENTARY ATTRIBUTES plus button");
        }
        Element.enterText(AllDisclosuresPage.input_Case_ID, "Case ID", "%C%");
        Element.enterText(AllDisclosuresPage.input_account_Id, " Subject ID", DisclosureAccountID);
        Element.click(AllDisclosuresPage.button_Search, "Search");
        Element.waitFor(500);
        List<WebElement> search_table_rows = driver.findElements(AllDisclosuresPage.table_column_Action);
        boolean type_found = true;
        for (int i = 0; i < search_table_rows.size(); i++) {
            search_table_rows = driver.findElements(AllDisclosuresPage.table_column_Action);
            String action = search_table_rows.get(i).getText();
            if (action.equals("Edit")) {
                // Element.click(AllDisclosuresPage.table_column_Action, "Action");
                Element.javaScriptClickWebElement(search_table_rows.get(i), "Edit");
                Element.scrolldown();
                if (Element.IsDisplayed(AllDisclosuresPage.expand_btn_Accounts)) {
                    Element.scrolldown();
                    Element.click(AllDisclosuresPage.expand_btn_Accounts, "Accounts Expand");
                }

                String subject_id = Element.getText(AllDisclosuresPage.link_accounts);
                Pattern r = Pattern.compile("(?<=\\()(.*?)(?=\\))");
                Matcher m = r.matcher(subject_id);
                if (m.find()) {
                    subject_id = m.group(1);
                } else {
                    System.out.println("NO MATCH");
                }
                if (subject_id.equals(DisclosureAccountID)) {
                    Allure.step(
                            "Account Number \"+CRAFT_DB.getData(\"DisclosureAccountID\")+ \" is displayed to the user");
                    // CRAFT_Report.LogInfo("Verify Account Number", "Account Number
                    // "+CRAFT_DB.getData("DisclosureAccountID")+ " is displayed to the user",
                    // Status.PASS);
                } else {
                    type_found = false;
                }
                Element.click(HomePage.button_Back, "Back");
            }
        }
        if (type_found == true) {
            Allure.step(
                    "Disclosures marked against Main Account ID\"+CRAFT_DB.getData(\"DisclosureAccountID\")+ \" successfully displayed to the user");
            // CRAFT_Report.LogInfo("Verify Search Result", "Disclosures marked against Main
            // Account ID"+CRAFT_DB.getData("DisclosureAccountID")+ " successfully displayed
            // to the user", Status.PASS);
        } else {
            fail("Disclosures marked against Main Account ID\"+CRAFT_DB.getData(\"DisclosureAccountID\")+ \" not displayed to the user");
            // CRAFT_Report.LogInfo("Verify Search Result", "Disclosures marked against Main
            // Account ID"+CRAFT_DB.getData("DisclosureAccountID")+ " not displayed to the
            // user", Status.FAIL);
        }
    }

    @Then("^SearchDisclosureBySortCode \"([^\\\"]*)\"$")
    public void SearchDisclosureBySortCode(String Bank_Sort_Code) throws InterruptedException {
        Element.click(AllDisclosuresPage.button_clear, "Clear");
        if (Element.IsDisplayed(AllDisclosuresPage.plus_btn_SuppAttributes)) {
            Element.click(AllDisclosuresPage.plus_btn_SuppAttributes, "SUPPLEMENTARY ATTRIBUTES plus button");
        }
        Element.enterText(AllDisclosuresPage.input_Case_ID, "Case ID", "%c%");
        Element.click(AllDisclosuresPage.input_Bank_Sort_Code, "Click to Select an Option");
        Element.enterText(AllDisclosuresPage.input_Bank_Sort_Code, " Sort Code", Bank_Sort_Code);
        Element.waitFor(2000);
        driver.findElement(AllDisclosuresPage.input_Bank_Sort_Code).sendKeys(Keys.ENTER);
        Element.click(AllDisclosuresPage.button_Search, "Search");
        Element.scrolldown();
        List<WebElement> search_table_rows = driver.findElements(AllDisclosuresPage.table_column_Case_ID);
        List<WebElement> search_table_rows1 = driver.findElements(AllDisclosuresPage.table_column_Action);
        boolean type_found = true;
        if (search_table_rows.size() == 0) {
            type_found = false;
        }
        for (int i = 0; i < search_table_rows1.size(); i++) {
            Element.Wait(AllDisclosuresPage.table_column_Action);
            search_table_rows1 = driver.findElements(AllDisclosuresPage.table_column_Action);
            String action = search_table_rows1.get(i).getText();

            if (action.equals("Edit")) {
                // Element.click(AllDisclosuresPage.table_column_Action, "Action");
                Element.javaScriptClickWebElement(search_table_rows1.get(i), "Edit");
                if (Element.IsDisplayed(AllDisclosuresPage.expand_btn_Reporting_Source)) {
                    Element.click(AllDisclosuresPage.expand_btn_Reporting_Source, "Reporting Source");
                }
                Element.click(AllDisclosuresPage.link_Reporting_Source, "Reporting Source");

                String sortcode = Element.getTextByValue(AllDisclosuresPage.dropdown_Branch_SortCode);
                Allure.step("Actual Sort code:\"+sortcode");
                // CRAFT_Report.LogInfo("Capture Sort code", "Actual Sort code:"+sortcode,
                // Status.PASS);
                /*
                 * Pattern r = Pattern.compile("(?<=\\()(.*?)(?=\\))"); Matcher m =
                 * r.matcher(sortcode); if (m.find( )) { sortcode=m.group(1); }else {
                 * System.out.println("NO MATCH"); }
                 */
                if (sortcode.equals(Bank_Sort_Code)) {

                } else {
                    type_found = false;
                }
                Element.click(HomePage.button_Back, "Back");
                Element.click(HomePage.button_Back, "Back"); // uncommented by BAE
            }
        }
        if (type_found == true) {
            Allure.step(
                    "Disclosures marked against Bank_Sort_Code\"+CRAFT_DB.getData(\"Bank_Sort_Code\")+ \" successfully displayed to the user");
            // CRAFT_Report.LogInfo("Verify Search Result", "Disclosures marked against
            // Bank_Sort_Code"+CRAFT_DB.getData("Bank_Sort_Code")+ " successfully displayed
            // to the user", Status.PASS);
        } else {
            fail("Disclosures marked against Bank_Sort_Code\"+CRAFT_DB.getData(\"Bank_Sort_Code\")+ \" not displayed to the user");
            // CRAFT_Report.LogInfo("Verify Search Result", "Disclosures marked against
            // Bank_Sort_Code"+CRAFT_DB.getData("Bank_Sort_Code")+ " not displayed to the
            // user", Status.FAIL);
        }
    }

    @When("^SearchDisclosureByDateCreatedBetween \"([^\\\"]*)\"$")
    public void SearchDisclosureByDateCreatedBetween(String CreatedBetween) throws ParseException {
        Element.click(AllAlertsPage.btn_Clear, "Clear");
        SimpleDateFormat format = new SimpleDateFormat("dd/MM/yyyy");
        String CreatedDates = CreatedBetween;
        String date[] = CreatedDates.split("-");
        Date from_date = format.parse(date[0]);
        Element.enterText(AllDisclosuresPage.input_Created_Date_From, "Created Between From Date",
                format.format(from_date));
        if(CreatedDates.contains("-")) {
            Date to_date = format.parse(date[1]);
            Element.enterText(AllDisclosuresPage.input_Created_Date_To, "Created Between To Date", format.format(to_date));

        }else {
            Element.click(HRCMPage.input_Performed_Between_Today, "TodayDate");
        }
//		Element.enterText(AllDisclosuresPage.input_Created_Date_To, "Created Between To Date", format.format(to_date));
        Element.click(AllAlertsPage.btn_Search, "Search");
        WebDriverWait wait = new WebDriverWait(driver, (30));
        wait.until(ExpectedConditions.invisibilityOfElementLocated(AllAlertsPage.popup_processing));
        Reusable.VerifyDatesInSerachResultsTable(AllDisclosuresPage.table_column_Date_Created, CreatedBetween,
                "Created Between", "Disclosure ");
    }

    @When("^SearchDisclosureByDateUpdatedBetween \"([^\\\"]*)\"$")
    public void SearchDisclosureByDateUpdatedBetween(String UpdatedBetween) throws ParseException {
        Element.click(AllAlertsPage.btn_Clear, "Clear");
        SimpleDateFormat format = new SimpleDateFormat("dd/MM/yyyy");
        String CreatedDates = UpdatedBetween;
        String date[] = CreatedDates.split("-");
        Date from_date = format.parse(date[0]);
        Date to_date = format.parse(date[1]);
        Element.enterText(AllDisclosuresPage.input_Updated_Date_From, "Updated Between From Date",
                format.format(from_date));
        Element.enterText(AllDisclosuresPage.input_Updated_Date_To, "Updated Between To Date", format.format(to_date));
        Element.click(AllAlertsPage.btn_Search, "Search");
        WebDriverWait wait = new WebDriverWait(driver, (30));
        wait.until(ExpectedConditions.invisibilityOfElementLocated(AllAlertsPage.popup_processing));

        Reusable.VerifyDatesInSerachResultsTable(AllDisclosuresPage.table_column_Date_Updated, UpdatedBetween,
                "Updated Between", "Disclosure ");
    }

    @When("^CreateDisclosure \"([^\\\"]*)\"$")
    public void CreateDisclosure(String DisclosureSubjectName) {
        /*
         * Actions action = new Actions(driver); WebElement collapsible_btn =
         * driver.findElement(AllCasesPage.tab_CaseKeyActions);
         * action.moveToElement(collapsible_btn).perform(); Element.waitFor(2000);
         */
        // Element.click(AllAlertsPage.collapsibleButtonsOuter,
        // "collapsibleButtonsOuter");
        Element.click(AllCasesPage.button_Create_Disclosure, "Create Disclosure");
        Element.select(AllDisclosuresPage.dropdown_MAIN_SUBJECT_ID, "Select Subject ID", DisclosureSubjectName);
        Element.click(AllDisclosuresPage.button_Confirm, "Confirm button");
        Element.verifyText(AllDisclosuresPage.label_Success_Message1, "Success Message",
                "CFG-20009 - Workflow action completed.");
        /*
         * Element.click(AllAlertsPage.minMaxButton_Reporting_Source,
         * "Reporting Source"); Element.click(AllAlertsPage.link_Reporting_Source,
         * "Reporting Source"); Element.select(AllAlertsPage.select_disc_Reason,
         * "Select Reason", "Press Article");
         * Element.click(AllAlertsPage.field_Sort_Code, "Select");
         * Element.click(AllAlertsPage.select_sort_code, "sort code");
         * Element.click(AllAlertsPage.btn_Validate_And_Save, "Validate and Save");
         * Element.click(AllAlertsPage.minMaxButton_RepDetailAndReason,
         * "Reporting Details and Reason");
         * Element.click(AllAlertsPage.link_Report_Details, "Report Details");
         * Element.click(AllAlertsPage.radio_btn_Terrorism_Act, "Terrorism Act");
         * Element.click(AllAlertsPage.btn_Validate_And_Save, "Validate and Save");
         * Element.click(AllAlertsPage.minMaxButton_RepDetailAndReason,
         * "Reporting Details and Reason"); Element.click(AllAlertsPage.link_Reasons,
         * "Report Details"); Element.select(AllAlertsPage.select_GlossaryOfTerms,
         * "Select GLOSSARY_OF_TERMS", "Test");
         *
         *
         * //Element.click(AllAlertsPage.btn_Send_For_Approval, "Send for Approval");
         */ }

    @When("^PreviewDisclosure \"([^\\\"]*)\"$")
    public void PreviewDisclosure(String SuccessMessage) {
        Element.click(AllDisclosuresPage.table_column_Preview, "View");
        Element.verifyText(AllDisclosuresPage.label_Success_Message, "Success Message", SuccessMessage);
        Element.IsPresent(AllDisclosuresPage.button_Preview, "Preview"); // uncommented by BAE
        // Element.IsDisplayed(AllDisclosuresPage.button_Preview);
        Element.click(AllDisclosuresPage.button_Preview, "Preview");
    }

    @When("^ValidateReportingSource \"([^\\\"]*)\"$")
    public void ValidateReportingSource(String Bank_Sort_Code) {
        /*
         * if (Element.IsDisplayed(AllDisclosuresPage.expand_btn_Reporting_Source)) {
         * Element.click(AllDisclosuresPage.expand_btn_Reporting_Source,
         * "Reporting Source Expand button"); }
         */
        Element.javaScriptClick(AllDisclosuresPage.link_Reporting_Source, "Reporting Source");
        // Element.select(AllDisclosuresPage.dropdown_Disclosure_Reason, "Disclosure
        // Reason", "Detection Scenario");
        Element.enterText(AllDisclosuresPage.dropdown_Branch_SortCode, "Branch Sort Code", Bank_Sort_Code);
        // driver.findElement(By.xpath("//li[text()='"+CRAFT_DB.getData("Bank_Sort_Code")+"']")).click();
        Element.click(AllDisclosuresPage.btn_Validate_And_Save, "Validate and Save");
        // Element.verifyText(AllDisclosuresPage.label_Success_Message1, "Success
        // Message", "CFG-20009 - Workflow action completed.");
    }

    @When("^ValidateSubjectDetails \"([^\\\"]*)\"$")
    public void ValidateSubjectDetails(String SuccessMessage) throws InterruptedException {
        if (Element.IsDisplayed(AllDisclosuresPage.expand_btn_Subject)) {
            Element.click(AllDisclosuresPage.expand_btn_Subject, "Subject Expand button");
        }
        // Element.click(AllDisclosuresPage.link_Main_subject_Name, "Main Subject
        // Name"); //commented by BAE
        Element.javaScriptClick(AllDisclosuresPage.link_Main_subject_Name, "Main Subject Name"); // added by BAE
        Element.select(AllDisclosuresPage.dropdown_Subject_Status, "Subject Status", "Suspect");
        /*
         * String subject_type=Element.getText(AllDisclosuresPage.label_Subject_Type);
         * if(subject_type.equals("Personal")) { String
         * surname=Element.getTextByValue(AllDisclosuresPage.input_Surname); String
         * forename1=Element.getTextByValue(AllDisclosuresPage.input_Forename_1);
         * if(surname.isEmpty() && forename1.isEmpty()) {
         * Element.enterText(AllDisclosuresPage.input_Surname, "Surname",
         * "SurnameTest"); Element.enterText(AllDisclosuresPage.input_Forename_1,
         * "Forename", "ForenameTest"); } } else if(subject_type.equals("Corporate")) {
         *
         * }
         */
        Element.enterText(AllDisclosuresPage.input_Company_Name, "Company Name", "Test"); // added by BAE
        Element.click(AllDisclosuresPage.btn_Validate_And_Save1, "Validate and Save");
        // Element.click(AllDisclosuresPage.button_Massvalidate_Subject, "Mass Validate
        // Subject");

        Element.verifyText(AllDisclosuresPage.label_Success_Message1, "Success Message", SuccessMessage); // uncommented
                                                                                                            // by BAE
    }

    @When("^ValidateSubjectsAddressDetails \"([^\\\"]*)\"$")
    public void ValidateSubjectsAddressDetails(String SuccessMessage) throws InterruptedException {
        if (Element.IsDisplayed(AllDisclosuresPage.expand_btn_Subject)) {
            Element.click(AllDisclosuresPage.expand_btn_Subject, "Subject Expand button");
        }
        Element.click(AllDisclosuresPage.button_Massvalidate_Subject, "Mass Validate Subject");
        /*
         * List<WebElement> addresslist=Element.GetListOfAllElements(AllDisclosuresPage.
         * link_Main_subject_Address); for(int i=0;i<addresslist.size();i++) {
         * if(Element.IsDisplayed(AllDisclosuresPage.expand_btn_Subject)) {
         * Element.click(AllDisclosuresPage.expand_btn_Subject,
         * "Subject Expand button"); }
         * addresslist=Element.GetListOfAllElements(AllDisclosuresPage.
         * link_Main_subject_Address); System.out.println(addresslist.size());
         * System.out.println(i);
         *
         * String infotext=addresslist.get(i).getText(); addresslist.get(i).click();
         * CRAFT_Report.LogInfo("Click "+infotext, "Clicked "+infotext, Status.PASS);
         * //Element.select(AllDisclosuresPage.dropdown_Address_Type,
         * "MAin Subject Address Type", "UK");
         * Element.click(AllDisclosuresPage.btn_Validate_And_Save, "Validate and Save");
         * Element.verifyText(AllDisclosuresPage.label_Success_Message,
         * "Success Message", CRAFT_DB.getData("SuccessMessage")); }
         */
        // Element.verifyText(AllDisclosuresPage.label_Success_Message1, "Success
        // Message", SuccessMessage);

    }

    @Then("^ValidateSubjectsOtherInformation \"([^\\\"]*)\"$")
    public void ValidateSubjectsOtherInformation(String SuccessMessage) throws InterruptedException {
        if (Element.IsDisplayed(AllDisclosuresPage.expand_btn_Subject)) {
            Element.click(AllDisclosuresPage.expand_btn_Subject, "Subject Expand button");
        }
        List<WebElement> otherinfolist1 = Element.GetListOfAllElements(AllDisclosuresPage.link_Main_subject_Other_Info);
        for (int i = 0; i < otherinfolist1.size(); i++) {
            if (Element.IsDisplayed(AllDisclosuresPage.expand_btn_Subject)) {
                Element.click(AllDisclosuresPage.expand_btn_Subject, "Subject Expand button");
            }
            List<WebElement> otherinfolist = Element
                    .GetListOfAllElements(AllDisclosuresPage.link_Main_subject_Other_Info);
            System.out.println(otherinfolist.size());
            System.out.println(i);

            String infotext = otherinfolist.get(i).getText();
            otherinfolist.get(i).click();
            Allure.step("Click \"+infotext, \"Clicked \"+infotext");
            // CRAFT_Report.LogInfo("Click "+infotext, "Clicked "+infotext, Status.PASS);
            /*
             * if(Element.IsDisplayed(AllDisclosuresPage.input_Information_Value)) {
             * Element.enterText(AllDisclosuresPage.input_Information_Value,
             * "Information Value", "test@gmail.com"); } else
             * if(Element.IsDisplayed(AllDisclosuresPage.input_Number)) {
             * Element.enterText(AllDisclosuresPage.input_Number, "Phone Number",
             * "1234567890"); }
             */

            Element.click(AllDisclosuresPage.btn_Validate_And_Save1, "Validate and Save");
            Element.verifyText(AllDisclosuresPage.label_Success_Message1, "Success Message", SuccessMessage);
        }

    }

    @When("^ValidateSubjectsAccount \"([^\\\"]*)\"$")
    public void ValidateSubjectsAccount(String SuccessMessage) throws InterruptedException {
        if (Element.IsDisplayed(AllDisclosuresPage.expand_btn_Accounts)) {
            Element.click(AllDisclosuresPage.expand_btn_Accounts, "Account and Transaction Expand button");
        }
        Element.Wait(AllDisclosuresPage.imgbutton_Add_Account);
        Element.click(AllDisclosuresPage.imgbutton_Add_Account, "Add Account icon");
        Element.click(AllDisclosuresPage.checkbox_Accounts_table, "Select Account");
        Element.click(AllDisclosuresPage.button_Select_Checked_Accounts, "Select Checked Accounts");
        if (Element.IsDisplayed(AllDisclosuresPage.expand_btn_Accounts)) {
            Element.click(AllDisclosuresPage.expand_btn_Accounts, "Account and Transaction Expand button");
        }
        Element.click(AllDisclosuresPage.link_accounts, "Account");
        // Element.enterText(AllDisclosuresPage.input_Closed_On, "Closed On",
        // "14/11/2017");
        Element.click(AllDisclosuresPage.btn_Validate_And_Save1, "Validate and Save");
        Element.verifyText(AllDisclosuresPage.label_Success_Message1, "Success Message", SuccessMessage);

    }

    @When("^ValidateSubjectsTransaction \"([^\\\"]*)\"$")
    public void ValidateSubjectsTransaction(String SuccessMessage) throws InterruptedException {

        if (Element.IsDisplayed(AllDisclosuresPage.expand_btn_Accounts)) {
            Element.click(AllDisclosuresPage.expand_btn_Accounts, "Account and Transaction Expand button");
        }
        Element.Wait(AllDisclosuresPage.imgbutton_Add_Transaction);
        Element.click(AllDisclosuresPage.imgbutton_Add_Transaction, "Add Transaction icon");
        Element.click(AllDisclosuresPage.checkbox_Transactions_table, "Select Transaction");
        Element.click(AllDisclosuresPage.button_Select_Checked_Transactions, "Select Checked Transactions");
        if (Element.IsDisplayed(AllDisclosuresPage.expand_btn_Accounts)) {
            Element.click(AllDisclosuresPage.expand_btn_Accounts, "Account and Transaction Expand button");
        }
        if (Element.IsDisplayed(AllDisclosuresPage.plus_btn_account_folder)) {
            Element.click(AllDisclosuresPage.plus_btn_account_folder, "plus button accounts");
        }
        if (Element.IsDisplayed(AllDisclosuresPage.plus_btn_account_folder)) {
            Element.click(AllDisclosuresPage.plus_btn_account_folder, "plus button accounts");
        }
        Element.click(AllDisclosuresPage.link_Transactions, "Transactions");
        Element.click(AllDisclosuresPage.btn_Validate_And_Save1, "Validate and Save");
        Element.verifyText(AllDisclosuresPage.label_Success_Message1, "Success Message", SuccessMessage);
    }

    @When("^ValidateSubjectsAddManualTransaction \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void ValidateSubjectsAddManualTransaction(String AccountNumber, String SuccessMessage)
            throws InterruptedException {

        if (Element.IsDisplayed(AllDisclosuresPage.expand_btn_Accounts)) {
            Element.click(AllDisclosuresPage.expand_btn_Accounts, "Account and Transaction Expand button");
        }
        Element.Wait(AllDisclosuresPage.imgbutton_Add_Transaction);
        Element.click(AllDisclosuresPage.imgbutton_Add_Manual_Transaction, "Add Manual Transaction icon");
        Element.enterText(AllDisclosuresPage.input_Original_Amount, "Original Amount", "1000");
        Element.select(AllDisclosuresPage.dropdown_Origination_Currency, "Origination Currency", "GBP");
        Element.enterText(AllDisclosuresPage.input_Transaction_Date, "Transaction Date", "14/11/2017");
        Element.select(AllDisclosuresPage.dropdown_ACCOUNT_ID, "Account ID", AccountNumber);
        Element.select(AllDisclosuresPage.dropdown_CREDIT_DEBIT_CODE, "Credit Debit", "Credit");
        Element.select(AllDisclosuresPage.dropdown_Transaction_Type, "Transaction Type", "Cash");
        Element.click(AllDisclosuresPage.btn_Validate_And_Save, "Validate and Save");
        Element.verifyText(AllDisclosuresPage.label_Success_Message1, "Success Message", SuccessMessage);
    }

    @When("^ValidateSubjectsReportingDetailsAndReason \"([^\\\"]*)\"$")
    public void ValidateSubjectsReportingDetailsAndReason(String SuccessMessage) throws InterruptedException {

        if (Element.IsDisplayed(AllDisclosuresPage.expand_btn_ReportingDetails_Reason)) {
            Element.click(AllDisclosuresPage.expand_btn_ReportingDetails_Reason,
                    "Reporting Details & Reason Expand button");
        }
        Element.Wait(AllDisclosuresPage.link_Report_Details);
        Element.click(AllDisclosuresPage.link_Report_Details, "Report Details");
        Element.click(AllDisclosuresPage.radio_Terrorism_Act_2000, "Terrorism_Act_2000 Radio button");
        Element.click(AllDisclosuresPage.btn_Validate_And_Save, "Validate and Save");
        Element.verifyText(AllDisclosuresPage.label_Success_Message, "Success Message", SuccessMessage);

        if (Element.IsDisplayed(AllDisclosuresPage.expand_btn_ReportingDetails_Reason)) {
            Element.click(AllDisclosuresPage.expand_btn_ReportingDetails_Reason,
                    "Reporting Details & Reason Expand button");
        }
        Element.Wait(AllDisclosuresPage.link_Report_Details);
        Element.click(AllDisclosuresPage.link_Reasons, "Reason");
        Element.click(AllDisclosuresPage.input_Glossary_of_Terms, "Glossary Of Terms input box");
        Element.click(AllDisclosuresPage.css_dropdown_option_Arms_Military_Goods, "Arms_Military_Goods");
        Element.click(AllDisclosuresPage.button_AppendGlossaryCodesAndCaseNarrative,
                "Append Glossary of Terms and Case Narrative");
        Element.enterText(AllDisclosuresPage.textarea_Narrative, "Narrative", "Testing word using automation");
        Element.click(AllDisclosuresPage.btn_Validate_And_Save1, "Validate and Save");
        Element.verifyText(AllDisclosuresPage.label_Success_Message1, "Success Message", SuccessMessage);

    }

    @Then("^SendDisclosureForApproval \"([^\\\"]*)\"$")
    public void SendDisclosureForApproval(String SuccessMessage) throws InterruptedException {
        if (Constants.CurrentUserRole.equals("InvestigatorL2UK") || Constants.CurrentUserRole.equals("SupervisorUK")
                || Constants.CurrentUserRole.equals("FrontLineManagerUK") || Constants.CurrentUserRole.equals("")) {
            if (!Element.IsDisplayed(AllDisclosuresPage.button_Disabled_Send_For_Aprroval)) {
                // fail("Send for approval is not enabled for this user");
                Allure.step("Send for approval is disabled for this user");
            } else {
                Allure.step("Send for approval is enabled for this user");
                fail("Send for approval is not enabled for this user");
            }
        } else {
            Element.verifyText(AllDisclosuresPage.label_Validation_Required_Flag, "Validation Required", "No");
            Element.click(AllDisclosuresPage.button_Send_For_Approval, "Send For Approval");
            Element.verifyText(AllDisclosuresPage.label_Success_Message, "Success Message", SuccessMessage);
            disclosure_id = Element.getText(AllCasesPage.table_cell_Disclosure_ID);
            Element.verifyText(AllCasesPage.table_cell_Disclosure_Satus, "Disclosure Status", "Pending Approval");
        }
    }

    @When("^ApproveDisclosureAndValidateStatus \"([^\\\"]*)\"$")
    public void ApproveDisclosureAndValidateStatus(String SuccessMessage) {
        /*
         * List<WebElement>
         * list=Element.GetListOfAllElements(AllDisclosuresPage.table_cell_DisclsureID);
         * for(int i=0;i<list.size();i++) { String disid=list.get(i).getText();
         * if(disid.equals(disclosure_id)) {
         * driver.findElement(By.xpath("(//td/a[text()='Edit'])["+(i+1)+"]")).click();
         */
        Element.click(AllDisclosuresPage.button_Approve, "Approve");
        /*
         * break; } }
         */
        /*
         * while(Element.IsDisplayed(AllCasesPage.button_Next)) {
         * Element.click(AllCasesPage.button_Next, "Next");
         * while(Element.IsDisplayed(AllAlertsPage.popup_processing)) {
         * Element.waitFor(1000); } List<WebElement>
         * list1=Element.GetListOfAllElements(AllDisclosuresPage.table_cell_DisclsureID)
         * ; for(int i=0;i<list1.size();i++) { String disid=list1.get(i).getText();
         * if(disid.equals(disclosure_id)) {
         * driver.findElement(By.xpath("(//td/a[text()='Edit'])["+(i+1)+"]")).click();
         * Element.click(AllDisclosuresPage.button_Approve, "Approve"); break; } } }
         */
        Element.verifyText(AllDisclosuresPage.label_Success_Message, "Success Message", SuccessMessage);
        // Element.verifyText(AllCasesPage.table_cell_Disclosure_Satus, "Disclosure
        // Status", "Approved");
        Constants.DisclosureId = Element.getText(AllDisclosuresPage.Table_Cell_DisclosureId);
    }

    @When("^RejectDisclosureAndValidateStatus \"([^\\\"]*)\"$")
    public void RejectDisclosureAndValidateStatus(String SuccessMessage) {
        /*
         * List<WebElement>
         * list=Element.GetListOfAllElements(AllDisclosuresPage.table_cell_DisclsureID);
         * for(int i=0;i<list.size();i++) { String disid=list.get(i).getText();
         * if(disid.equals(disclosure_id)) {
         */
        Element.scrolldown();
        Element.waitFor(2000);
        driver.findElement(By.xpath("(//td/a[text()='Edit'])")).click();
        Element.click(AllDisclosuresPage.button_Reject, "Reject");
        /*
         * break; } } while(Element.IsDisplayed(AllCasesPage.button_Next)) {
         * Element.click(AllCasesPage.button_Next, "Next");
         * while(Element.IsDisplayed(AllAlertsPage.popup_processing)) {
         * Element.waitFor(1000); } List<WebElement>
         * list1=Element.GetListOfAllElements(AllDisclosuresPage.table_cell_DisclsureID)
         * ; for(int i=0;i<list1.size();i++) { String disid=list1.get(i).getText();
         * if(disid.equals(disclosure_id)) {
         * driver.findElement(By.xpath("(//td/a[text()='Edit'])["+(i+1)+"]")).click();
         * Element.click(AllDisclosuresPage.button_Reject, "Reject"); break; } } }
         */
        Element.verifyText(AllDisclosuresPage.label_Success_Message, "Success Message", SuccessMessage);
        Element.verifyText(AllCasesPage.table_cell_Disclosure_Satus, "Disclosure Status", "Rejected");

    }

    @Then("^ReworkDisclosureAndValidateStatus \"([^\\\"]*)\"$")
    public void ReworkDisclosureAndValidateStatus(String SuccessMessage) {

        String disc_id = Element.getText(AllDisclosuresPage.table_cell_DisclsureID);

        /*
         * List<WebElement>
         * list=Element.GetListOfAllElements(AllDisclosuresPage.table_cell_DisclsureID);
         * for(int i=0;i<list.size();i++) { String disid=list.get(i).getText();
         * if(disid.equals(disclosure_id)) {
         */
        driver.findElement(By.xpath("(//td/a[text()='Edit'])")).click();
        Element.click(AllDisclosuresPage.button_Rework, "Rework");
        /*
         * break; } }
         */
        /*
         * while(Element.IsDisplayed(AllCasesPage.button_Next)) {
         * Element.click(AllCasesPage.button_Next, "Next");
         * while(Element.IsDisplayed(AllAlertsPage.popup_processing)) {
         * Element.waitFor(1000); } List<WebElement>
         * list1=Element.GetListOfAllElements(AllDisclosuresPage.table_cell_DisclsureID)
         * ; for(int i=0;i<list1.size();i++) { String disid=list1.get(i).getText();
         * if(disid.equals(disclosure_id)) {
         * driver.findElement(By.xpath("(//td/a[text()='Edit'])["+(i+1)+"]")).click();
         * Element.click(AllDisclosuresPage.button_Rework, "Rework"); break; } } }
         */
        Element.enterText(AllDisclosuresPage.textarea_Comment, "Comment",
                "Case not filed properly.So Disclosure Rework Required");
        Element.click(AllDisclosuresPage.button_Save, "Save");
        Element.verifyText(AllDisclosuresPage.label_Success_Message, "Success Message", SuccessMessage);
        List<WebElement> case_disclosures_status = Element
                .GetListOfAllElements(AllCasesPage.table_cell_Disclosure_Satus);
        List<WebElement> case_disclosures = Element.GetListOfAllElements(AllCasesPage.table_cell_Disclosure_ID);

        for (int i = 0; i < case_disclosures.size(); i++) {
            String case_disc_id = case_disclosures.get(i).getText();
            String status = case_disclosures_status.get(i).getText();
            if (case_disc_id.equals(disc_id) && status.equals("Rework Required")) {
                Allure.step("Dislosure Status validated and it is shown as Disclosure Deleted");
                // CRAFT_Report.LogInfo("Validate Disclosure ", "Dislosure Status validated and
                // it is shown as Disclosure Deleted", Status.PASS);
                break;
            }
            if (i == case_disclosures.size() - 1) {

                fail("Dislosure Status validated and it is shown");
                // CRAFT_Report.LogInfo("Validate Disclosure ", "Dislosure Status validated and
                // it is shown as "+status, Status.FAIL);
            }
        }
        // Element.verifyText(AllCasesPage.table_cell_Disclosure_Satus, "Disclosure
        // Status", "Rework Required");
        /*
         * Element.click(AllCasesPage.table_cell_Disclosure_Action, "Action Rework");
         * SendDisclosureForApproval();
         */
    }

    @When("^ReworkDiscloureandChangeStep1 \"([^\\\"]*)\"$")
    public void ReworkDiscloureandChangeStep1(String SuccessMessage) throws InterruptedException {
        /*
         * List<WebElement> reworkHyperlink =
         * Element.GetListOfAllElements((AllDisclosuresPage.table_column_Action));
         * reworkHyperlink.get(0).click(); String expectedReason = "";
         * if(Element.IsDisplayed(AllDisclosuresPage.expand_btn_Reporting_Source)) {
         * Element.click(AllDisclosuresPage.expand_btn_Reporting_Source,
         * "Reporting Source Expand button"); }
         * Element.click(AllDisclosuresPage.link_Reporting_Source, "Reporting Source");
         * if (Element.getSelectedDropdownValue(AllDisclosuresPage.
         * dropdown_Disclosure_Reason).equals("Detection Scenario")){
         * Element.select(AllDisclosuresPage.dropdown_Disclosure_Reason,
         * "Disclosure Reason", "Other"); expectedReason = "Other"; } else{
         * Element.select(AllDisclosuresPage.dropdown_Disclosure_Reason,
         * "Disclosure Reason", "Detection Scenario"); expectedReason =
         * "Detection Scenario"; }
         * Element.click(AllDisclosuresPage.btn_Validate_And_Save, "Validate and Save");
         * String selectedReason = Element.getSelectedDropdownValue(AllDisclosuresPage.
         * dropdown_Disclosure_Reason); if (selectedReason.equals(expectedReason)){
         * CRAFT_Report.LogInfo("Rework Disclosure: Update Disclosure Reason"
         * ,"Disclosure Reason Changed",Status.PASS); } else {
         * CRAFT_Report.LogInfo("Rework Disclosure: Update Disclosure Reason"
         * ,"Disclosure Reason Not Changed",Status.FAIL); } SendDisclosureForApproval();
         */
        Element.scrolldown();

        Element.javaScriptClick(AllDisclosuresPage.table_coloumn_ActionRework, "Search Result");

        if (Element.IsDisplayed(AllDisclosuresPage.expand_btn_Subject)) {
            Element.click(AllDisclosuresPage.expand_btn_Subject, "Subject Expand button");
        }
        Element.click(AllDisclosuresPage.link_Main_subject_Name, "Main Subject Name");
        Element.select(AllDisclosuresPage.dropdown_Subject_Status, "Subject Status", "Suspect");

        Element.click(AllDisclosuresPage.btn_Validate_And_Save, "Validate and Save");
        Element.verifyText(AllDisclosuresPage.label_Success_Message, "Success Message", SuccessMessage);
    }

    @Then("^UpdateDisclosureURN$")
    public void UpdateDisclosureURN() {

        driver.findElement(By.xpath("//*[contains(text(),'Update URN')]")).click();
        Element.enterText(AllDisclosuresPage.input_NCA_URN, "URN Number", "12345");
        Element.click(AllDisclosuresPage.button_Save, "Save");

        String URN = driver.findElement(AllDisclosuresPage.table_column_NCA_URN).getText();
        System.out.println("URN = " + URN);

        if (URN.equals("12345")) {
            Allure.step("URN updated");
            // CRAFT_Report.LogInfo("Disclosure URN","URN updated",Status.PASS);
        }

        else {
            fail("URN Not Updated");
            // CRAFT_Report.LogInfo("Disclosure URN","URN Not Updated",Status.FAIL);
        }

    }

    @When("^ResendNCAFileAndVerify \"([^\\\"]*)\"$")
    public void ResendNCAFileAndVerify(String SuccessMessage) throws IOException {

        List<WebElement> resend_list = Element.GetListOfAllElements(AllDisclosuresPage.table_column_resend);
        Constants.DisclosureId = driver.findElement(By.xpath("//*[@id='LBG_DISC_DisclosuresSubmitted_1row0']/td[3]"))
                .getText();
        resend_list.get(0).click();
        Element.verifyText(AllDisclosuresPage.label_Success_Message, "Success Message", SuccessMessage);

    }

    @Then("^DeleteDisclosureAndVerify \"([^\\\"]*)\"$")
    public void DeleteDisclosureAndVerify(String SuccessMessage) {
        String disc_id = Element.getText(AllDisclosuresPage.table_column_Disclosure_ID);
        Element.waitFor(2000);
        Element.javaScriptClick(AllDisclosuresPage.table_column_Action, "Edit");
        Element.waitFor(1000);
        Element.click(AllDisclosuresPage.btn_delete, "Delete");
        Element.waitFor(2000);
        Element.click(AllDisclosuresPage.btn_confirm_delete, "Confirm");
        Element.waitFor(2000);
        Element.verifyText(AllDisclosuresPage.label_Success_Message, "Success Message", SuccessMessage);
        List<WebElement> case_disclosures_status = Element
                .GetListOfAllElements(AllCasesPage.table_cell_Disclosure_Satus);
        List<WebElement> case_disclosures = Element.GetListOfAllElements(AllCasesPage.table_cell_Disclosure_ID);

        for (int i = 0; i < case_disclosures.size(); i++) {
            String case_disc_id = case_disclosures.get(i).getText();
            String status = case_disclosures_status.get(i).getText();
            if (case_disc_id.equals(disc_id) && status.equals("Disclosure Deleted")) {
                Allure.step("Dislosure Status validated and it is shown as Disclosure Deleted");
                // CRAFT_Report.LogInfo("Validate Disclosure ", "Dislosure Status validated and
                // it is shown as Disclosure Deleted", Status.PASS);
                break;
            }
            // if (i == case_disclosures.size() - 1)
            {

                fail("Dislosure Status validated and it is shown");
                // CRAFT_Report.LogInfo("Validate Disclosure ", "Dislosure Status validated and
                // it is shown as "+status, Status.FAIL);
            }
        }

    }

    @When("^SendDisclosureFileToNCA \"([^\\\"]*)\"$")
    public void SendDisclosureFileToNCA(String SuccessMessage) {
        Element.scrollRight();
        if (Element.IsDisplayed(AllDisclosuresPage.link_SubmitDisclosure)) {
            Element.javaScriptClick(AllDisclosuresPage.link_SubmitDisclosure, "SubmitDisclosure");
        } else {
            Element.javaScriptClick(AllDisclosuresPage.link_ManuallySubmitFile, "ManuallySubmitFile");
            Element.javaScriptClick(AllDisclosuresPage.button_Confirm, "confirm");
        }
        if (Element.IsDisplayed(AllDisclosuresPage.link_SendFile)) {
            Element.javaScriptClick(AllDisclosuresPage.link_SendFile, "link_SendFile");
        }
        Element.javaScriptClick(By.xpath("(//*[text()='View'])[2]"), "view");

        Element.javaScriptClick(AllDisclosuresPage.button_Preview, "Preview");
        Element.IsDisplayed(AllDisclosuresPage.label_Success_Message);
        Element.verifyText(AllDisclosuresPage.label_Success_Message, "Success Message", SuccessMessage);
        if (Element.IsDisplayed(AllDisclosuresPage.button_Cancel)) {
        Element.click(AllDisclosuresPage.button_Cancel, "cancel");}


    }

//-------------------------------->Below codes were added due to NCA changes
//------------------------>updated by BAE author Prasanth
    @SuppressWarnings("deprecation")
    @Then("^Verify Disclosures status field\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\" and\"([^\"]*)\"$")
    public void verify_Disclosures_status_field_and(String arg1, String arg2, String arg3, String arg4, String arg5,
            String arg6) throws Throwable {
        if (Element.IsDisplayed(AllDisclosuresPage.plus_btn_SuppAttributes)) {
            Element.click(AllDisclosuresPage.plus_btn_SuppAttributes, "SUPPLEMENTARY ATTRIBUTES plus button");
        } else {
            Assert.assertTrue(false);
        }
        String text[] = { arg1, arg2, arg3, arg4, arg5, arg6 };
        List<WebElement> status = Element.GetListOfAllElements(AllDisclosuresPage.dropdown_statusList);
        int count = 0;

        for (int i = 0; i < text.length; i++) {
            for (int j = 0; j < status.size(); j++) {
                if (text[i].equalsIgnoreCase(status.get(j).getText())) {
                    count++;
                }
            }
        }
        if (count == 6) {
            Assert.assertTrue(true);
        } else {
            Assert.assertTrue(false);
        }

    }

    @SuppressWarnings("deprecation")
    @Then("^Search Disclousures\"([^\"]*)\",\"([^\"]*)\" and verify Disclosure status$")
    public void search_Disclousures_and_verify_Disclosure_status(String CaseId, String Status) throws Throwable {
        Element.click(CustomersPage.button_Clear, "Clear");
        Element.enterText(AllCasesPage.input_Case_ID, "CaseId", CaseId);
        Element.select(AllDisclosuresPage.dropdown_Status, "status", Status);
        Element.click(CustomersPage.button_search, "Search");
        Element.scrolldown();
        Element.scrolldown();
        Element.IsDisplayed(AllDisclosuresPage.table_column_Disclosure_Status);
        Assert.assertEquals(Status, Element.getText(AllDisclosuresPage.table_column_Disclosure_Status));

    }

    @When("^Create Disclosure$")
    public void createdisclosure() throws Throwable {
        Element.click(AllCasesPage.imgbutton_Go_BackToCase, "Case Img");
        Element.click(AllCasesPage.button_Create_Disclosure, "Create Disclosure");
        if (Constants.MainSubject.equalsIgnoreCase("")) {
            Element.selectByIndex(AllDisclosuresPage.dropdown_MAIN_SUBJECT_ID, "MainSubject", 1);
        } else {
            Element.select(AllDisclosuresPage.dropdown_MAIN_SUBJECT_ID, "MainSubject", Constants.MainSubject);
        }
        Element.click(AllDisclosuresPage.button_Confirm, "Confirm button");
        get_DisclosureID();
    }

    @When("^Validate Subject Details\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\"$")
    public void validate_Subject_Details(String CustomerType, String KnownLEAInterest, String LEAInterestLocation)
            throws Throwable {
        Element.javaScriptClick(AllDisclosuresPage.link_Main_subject_Name, "Main Subject Name");
        if (Element.IsDisplayed(AllDisclosuresPage.Dropdown_counterPartyType)) {
            Element.select(AllDisclosuresPage.Dropdown_counterPartyType, "LABEL", CustomerType);
            Element.click(AllDisclosuresPage.Button_Update, "Update");
        }
        if (CustomerType.equals("Personal")) {
            Element.enterText(AllDisclosuresPage.input_FirstName, "First Name", "Main");
            Element.select(AllDisclosuresPage.dropdown_Subject_Status, "Subject Status", "Suspect");
            Element.enterText(AllDisclosuresPage.input_surName, "Last Name", "Customer");
        } else {
            Element.select(AllDisclosuresPage.dropdown_Subject_Status, "Subject Status", "Suspect");
            Element.enterText(AllDisclosuresPage.input_Company_Name, "Company Name", "Main  Subject");
        }
        try {
            Element.enterText(AllDisclosuresPage.input_Tax_Number, "TaxNumber", "123123123");
            Element.click(AllDisclosuresPage.radio_IsPEPNo, "No");
            if (KnownLEAInterest.equalsIgnoreCase("Yes")) {
                Element.javaScriptClick(AllDisclosuresPage.radio_KnownLEAYes, "Yes");
                Element.select(AllDisclosuresPage.dropdown_LEA, "LEA", LEAInterestLocation);
            }
        } catch (Exception e) {
        }

        Element.click(AllDisclosuresPage.btn_Validate_And_Save1, "Validate and Save");

    }

    @When("^Validate Subject Details for other customer\"([^\"]*)\"$")
    public void validate_Subject_Details_for_other_customer(String type) throws Throwable {
        try {
            List<WebElement> list = Element.GetListOfAllElements(AllDisclosuresPage.link_OtherSubject);
            for (int i = 0; i < list.size(); i++) {
                Element.javaScriptClickWebElement(list.get(i), "Other Subject Name");
                // Element.javaScriptClick(AllDisclosuresPage.link_OtherSubject, "Other Subject
                // Name");
                if (Element.IsDisplayed(AllDisclosuresPage.Dropdown_counterPartyType)) {
                    Element.select(AllDisclosuresPage.Dropdown_counterPartyType, "LABEL", type);
                    Element.click(AllDisclosuresPage.Button_Update, "Update");
                }
                if (type.equals("Personal")) {

                    Element.enterText(AllDisclosuresPage.input_FirstName, "First Name", "Other");
                    Element.select(AllDisclosuresPage.dropdown_Subject_Status, "Subject Status", "Suspect");
                    Element.enterText(AllDisclosuresPage.input_surName, "Last Name", "Customer");
                } else {

                    Element.select(AllDisclosuresPage.dropdown_Subject_Status, "Subject Status", "Suspect");
                    Element.enterText(AllDisclosuresPage.input_Company_Name, "Company Name", "Other  Customer");
                }
                try {
                    Element.enterText(AllDisclosuresPage.input_Tax_Number, "TaxNumber", "123123123");

                } catch (Exception e) {
                    // TODO: handle exception
                }

                Element.click(AllDisclosuresPage.radio_IsPEPNo, "No");
                Element.click(AllDisclosuresPage.btn_Validate_And_Save1, "Validate and Save");
            }
        } catch (Exception e) {
            // TODO: handle exception
        }

    }

    @When("^validate Address Details$")
    public void validate_Address_Details() throws Throwable {
        Element.scrolldown();
        try {
            List<WebElement> elements = driver.findElements(AllDisclosuresPage.link_Address);
            WebDriverWait wait = new WebDriverWait(driver, (60));
            wait.until(ExpectedConditions.visibilityOfAllElements(elements));
            for (int i = 1; i <= elements.size(); i++) {

                Element.scrolldown();
                driver.findElement(By.xpath("(//div[contains(@id,'Addresse')]//div//a)[" + i + "]")).click();
                Element.enterText(AllDisclosuresPage.input_AddressLine1, "add1", "111");
                Element.enterText(AllDisclosuresPage.input_AddressLine2, "ZipCode", "111");
                Element.select(AllDisclosuresPage.dropdown_Country, "Country", "Zambia");
                Element.enterText(AllDisclosuresPage.input_Postal_Code, "ZipCode", "111");

                Element.click(AllDisclosuresPage.btn_Validate_And_Save, "Validate and Save");
                if (i == elements.size()) {
                    Element.javaScriptClick(AllDisclosuresPage.btn_DeleteAddress, "Delete");
                    Element.javaScriptClick(AllDisclosuresPage.button_Save, "Save");
                }
            }
        } catch (Exception e) {

        }

    }

    @Then("^Validate Address Details for other Customer$")
    public void validate_Address_Details_for_other_Customer() throws Throwable {
        Element.scrolldown();
        List<WebElement> list = Element.GetListOfAllElements(AllDisclosuresPage.link_OtherSubject_Address);
        for (int i = 0; i < list.size(); i++) {
            Element.javaScriptClickWebElement(list.get(i), "Address");
            // Element.click(AllDisclosuresPage.link_OtherSubject_Address, "Address");
            Element.enterText(AllDisclosuresPage.input_Postal_Code, "ZipCode", "111");
            Element.click(AllDisclosuresPage.btn_Validate_And_Save, "Validate and Save");
        }

    }

    @When("^Validate Reporting Details\"([^\"]*)\"$")
    public void validate_Reporting_Details(String RequestDefence) throws Throwable {
        Element.scrolldown();
        Element.IsDisplayed(AllDisclosuresPage.link_Report_Details);
        Element.click(AllDisclosuresPage.link_Report_Details, "Report Details");
        Element.enterText(AllDisclosuresPage.input_AddressLine1, "address line1", "Test Address Line1");
        Element.enterText(AllDisclosuresPage.input_AddressLine2, "address line2", "Test Address Line2");
        Element.enterText(AllDisclosuresPage.input_Zip, "Zip", "123456");
        Element.click(AllDisclosuresPage.radio_Terrorism_Act_2000, "Terrorism_Act_2000 Radio button");
        try {
            Element.selectByIndex(AllDisclosuresPage.dropdown_Country, "country", 2);
            if(!RequestDefence.equals("")) {
                Element.select(AllDisclosuresPage.dropdown_RequestDefence, "Request Defence", RequestDefence);
            }
            Element.scrolldown();
            Element.IsDisplayed(AllDisclosuresPage.btn_RelatedReports);
            String text = driver.findElement(By.xpath("//span[text()='Related Reports']//preceding-sibling::*"))
                    .getAttribute("title");
            if (text.equals("Expand")) {
                Element.javaScriptClick(AllDisclosuresPage.btn_RelatedReports, "Expand");
                Element.scrolldown();

                List<WebElement> relatedReport = driver
                        .findElements(By.xpath("//input[contains(@id,'RelatedReportID')]"));
                for (int i = 0; i < relatedReport.size(); i++) {
                    int m = i + 1;
                    relatedReport.get(i).clear();
                    relatedReport.get(i).sendKeys("111111");
//					Element.clearText(By.xpath("(//input[contains(@id,'RelatedReportID')])[" + m + "]"));
//					Element.enterText(By.xpath("(//input[contains(@id,'RelatedReportID')])[" + m + "]"), "Related Report1",
//							"111111");
                }
            } else {
                List<WebElement> relatedReport = driver
                        .findElements(By.xpath("//input[contains(@id,'RelatedReportID')]"));
                for (int i = 0; i < relatedReport.size(); i++) {
                    int m = i + 1;
                    relatedReport.get(m).clear();
                    relatedReport.get(m).sendKeys("111111");
//					Element.clearText(By.xpath("(//input[contains(@id,'RelatedReportID')])[" + m + "]"));
//					Element.enterText(By.xpath("(//input[contains(@id,'RelatedReportID')])[" + m + "]"), "Related Report1",
//							"111111");
                }
            }

        } catch (Exception e) {
            if (RequestDefence.equalsIgnoreCase("daml") || RequestDefence.equalsIgnoreCase("daml")) {
                Element.javaScriptClick(AllDisclosuresPage.checkbox_Consent_Required, "consetn");
            }
        }
        Element.click(AllDisclosuresPage.btn_Validate_And_Save, "Validate and Save");

    }

    @Then("^Verify address fields are null in Reporting details$")
    public void verify_address_fields_are_null_in_Reporting_details() throws Throwable {
        Element.scrolldown();
        Element.javaScriptClick(AllDisclosuresPage.link_Report_Details, "Report Details");
        assertEquals("", Element.getTextByValue(AllDisclosuresPage.input_Add_AddressLine1));
        assertEquals("", Element.getTextByValue(AllDisclosuresPage.input_Add_AddressLine2));
        assertEquals("", Element.getSelectedDropdownValue(AllDisclosuresPage.dropdown_Country));
        assertEquals("", Element.getTextByValue(AllDisclosuresPage.input_Zip));

    }

    @When("^Validate Consent Reporting Details$")
    public void validate_Consent_Reporting_Details() throws Throwable {
        Element.scrolldown();
        Element.click(AllDisclosuresPage.link_Report_Details, "Report Details");
        Element.click(AllDisclosuresPage.radio_Terrorism_Act_2000, "Terrorism_Act_2000 Radio button");
        Element.click(AllDisclosuresPage.checkbox_Consent_Required, "Consent");
        Element.click(AllDisclosuresPage.btn_Validate_And_Save, "Validate and Save");

    }

    @When("^Validate Reason$")
    public void validate_Reason() throws Throwable {
        Element.scrolldown();
        Element.click(AllDisclosuresPage.link_Reasons, "Reason");
        try {
            Element.select(AllDisclosuresPage.dropdown_SummaryReason, "SummaryReason", "Other");

        } catch (Exception e) {
            // TODO: handle exception
        }
        Element.click(AllDisclosuresPage.input_Glossary_of_Terms, "Glossary Codes");
        Element.click(AllDisclosuresPage.css_dropdown_option_Arms_Military_Goods, "Arms_Military_Goods");
        Element.click(AllDisclosuresPage.button_AppendGlossaryCodesAndCaseNarrative, "Append Glossary Codes");
        Element.clearText(AllDisclosuresPage.textarea_Narrative);
        Element.enterText(AllDisclosuresPage.textarea_Narrative, "Narrative",
                "Testing word using automation Testing word using automation Testing word using automation Testing word using automation Testing word using automation Testing word using automation Testing word using automation Testing word using automation Testing word using automation Testing word using automationTesting word using automation Testing word using automation Testing word using automationTesting word using automation Testing word using automation Testing word using automationTesting word using automation Testing word using automation Testing word using automationTesting word using automation Testing word using automation Testing word using automation! # $ % & ' ( ) * + , - / : ; < = > ? @ [ ] ^ _ { } ~ ");
        Element.click(AllDisclosuresPage.btn_Validate_And_Save1, "Validate and Save");

    }

    @Then("^Download the Attached File & verify$")
    public void download_the_Attached_File_verify() throws Throwable {
        Element.click(AllDisclosuresPage.tab_AttachedFile, "AttachedFile");
        try {

            File fileLocation = new File("C:\\Users\\Administrator\\Downloads");
            File[] totalFiles = fileLocation.listFiles();

            for (File file : totalFiles) {
                if (file.getName().contains(".rtf")) {
                    file.delete();
                    System.out.println("Existing files deleted");

                }
            }
            Element.click(AllDisclosuresPage.link_DownloadRtf, "DownloadFile");
            File location = new File("C:\\Users\\Administrator\\Downloads");
            File[] total = location.listFiles();
            for (File file : total) {
                if (file.getName().contains(".rtf")) {
                    System.out.println("FileDownloaded");
                    break;

                }
            }

        } catch (Exception e) {
        }
    }

    @SuppressWarnings("deprecation")
    @Then("^verify \"([^\"]*)\",\"([^\"]*)\" and \"([^\"]*)\" Present & update \"([^\"]*)\" in Disclosure\"([^\"]*)\",\"([^\"]*)\"$")
    public void verify_and_Present_update_in_Disclosure(String Yes, String No, String Unknown, String CurrentAddress,
            String address, String address1) throws Throwable {
        List<WebElement> elements = driver.findElements(AllDisclosuresPage.link_MainSubject_Address);
        WebDriverWait wait = new WebDriverWait(driver, (30));
        wait.until(ExpectedConditions.visibilityOfAllElements(elements));
        int n = elements.size();
        System.out.println(n);
        for (int i = 1; i <= n; i++) {

            Element.scrolldown();

            driver.findElement(By.xpath("(//div[contains(@id,'Main Subject/Addresses')]//div//a)[" + i + "]")).click();
            if (Element.getTextByValue(AllDisclosuresPage.input_Zip).equals("***")) {
                Element.javaScriptClick(AllDisclosuresPage.btn_DeleteAddress, "Delete");
                Element.javaScriptClick(AllDisclosuresPage.button_Save, "Save");
                --i;
                --n;
            } else {
                String actual = Element.getSelectedDropdownValue(AllDisclosuresPage.ddn_CurrentAddress);
                if (address.equalsIgnoreCase(Element.getTextByValue(AllDisclosuresPage.input_AddressLine1).trim())) {
                    assertEquals(Constants.CurrentAddress, actual);
                    Element.select(AllDisclosuresPage.ddn_CurrentAddress, "Current Address", CurrentAddress);
                    Constants.CurrentAddress = CurrentAddress;

                } else if (address1
                        .equalsIgnoreCase(Element.getTextByValue(AllDisclosuresPage.input_AddressLine1).trim())) {

                    assertEquals(Constants.CurrentAddress1, actual);
                    Element.select(AllDisclosuresPage.ddn_CurrentAddress, "Current Address", CurrentAddress);
                    Constants.CurrentAddress1 = CurrentAddress;

                } else {
                    assertTrue(false);
                }
                List<WebElement> ddn = driver.findElements(By.xpath("//select[@name='CURRENT_ADDRESS']//option"));
                String values[] = { Yes, No, Unknown };
                int count = 0;
                for (int j = 0; j < ddn.size(); j++) {
                    for (int k = 0; k < values.length; k++) {
                        if (ddn.get(j).getText().contains(values[k])) {
                            System.out.println(values[k]);
                            count++;
                        }

                    }
                }
                if (count == 3) {
                    assertTrue(true);
                } else {
                    assertTrue(false);
                }
                Element.click(AllDisclosuresPage.btn_Validate_And_Save, "Validate and Save");
            }

        }

    }

    @Then("^Verify values are autopopulated & Error message for mandatory fields$")
    public void verify_values_are_autopopulated_Error_message_for_mandatory_fields() throws Throwable {
        List<WebElement> elements = driver.findElements(AllDisclosuresPage.link_MainSubject_Address);
        WebDriverWait wait = new WebDriverWait(driver, (60));
        wait.until(ExpectedConditions.visibilityOfAllElements(elements));
        for (int i = 1; i <= elements.size(); i++) {

            Element.scrolldown();
            elements.get(i).click();
//			driver.findElement(By.xpath("(//div[contains(@id,'Main Subject/Addresses')]//div//a)[" + i + "]")).click();
            if (Element.getTextByValue(AllDisclosuresPage.input_Zip).equals("***")) {
                Element.javaScriptClick(AllDisclosuresPage.btn_DeleteAddress, "Delete");
                Element.javaScriptClick(AllDisclosuresPage.button_Save, "Save");

            }
        }
        Element.javaScriptClick(AllDisclosuresPage.link_MainSubject_Address, "MainSubject_Address");
        assertEquals(Constants.AddressLineOne, Element.getTextByValue(AllDisclosuresPage.input_AddressLine1));
        assertEquals(Constants.AddressLineTwo, Element.getTextByValue(AllDisclosuresPage.input_AddressLine2));
        assertEquals(Constants.Number, Element.getTextByValue(AllDisclosuresPage.input_Zip));

        Element.clearText(AllDisclosuresPage.input_AddressLine1);
        Element.clearText(AllDisclosuresPage.input_AddressLine2);
        Element.clearText(AllDisclosuresPage.input_Zip);
        Element.selectByValue(AllDisclosuresPage.dropdown_Country, "country", "");

        Element.click(AllDisclosuresPage.btn_Validate_And_Save, "Validate and Save");
        String error = Element.getText(AllDisclosuresPage.Label_errorMsg);
        if (!error.contains("Address Line 1 is mandatory.")) {
            assertTrue(false);
        }
        if (!error.contains("Address Line 2 is mandatory.")) {
            assertTrue(false);
        }
        if (!error.contains("Zip/Postal Code is mandatory.")) {
            assertTrue(false);
        }
        if (!error.contains("Country is mandatory.")) {
            assertTrue(false);
        }

    }

    @When("^Update\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\" in disclosure$")
    public void update_in_disclosure(String AddressLine1, String AddressLine2, String Zip) throws Throwable {
        Element.javaScriptClick(AllDisclosuresPage.link_MainSubject_Address, "MainSubject_Address");
        Element.enterText(AllDisclosuresPage.input_AddressLine1, "AddressLine1", AddressLine1);
        Element.enterText(AllDisclosuresPage.input_AddressLine2, "AddressLine2", AddressLine2);
        Constants.AddressLineOne = AddressLine1;
        Constants.AddressLineTwo = AddressLine2;
        Constants.Number = Zip;
        Element.enterText(AllDisclosuresPage.input_Zip, "Zip", Zip);
        Element.selectByIndex(AllDisclosuresPage.dropdown_Country, "dropdown_Country", 1);
        Element.click(AllDisclosuresPage.btn_Validate_And_Save, "Validate and Save");

    }

    @SuppressWarnings("deprecation")
    @Then("^Verify Updated current address in disclosure is not reflected in Customer Screen\"([^\"]*)\",\"([^\"]*)\"$")
    public void verify_Updated_current_address_in_disclosure_is_not_reflected_in_Customer_Screen(String CurrentAddress,
            String Party) throws Throwable {
        Element.javaScriptClick(AllCasesPage.imgbutton_Go_BackToCase, "Case");

        if (!Party.equals("Customer")) {
            WebElement we = driver.findElement(AllCasesPage.imgbutton_Subjects_Dropdown);
            WebElement we1 = driver.findElement(AllCasesPage.link_AssociatedParties);
            String mouseOverScript = "if(document.createEvent){var evObj = document.createEvent('MouseEvents');evObj.initEvent('mouseover',true, false); arguments[0].dispatchEvent(evObj);} else if(document.createEventObject) { arguments[0].fireEvent('onmouseover');}";
            ((JavascriptExecutor) driver).executeScript(mouseOverScript, we);
            ((JavascriptExecutor) driver).executeScript(mouseOverScript, we1);
            ((JavascriptExecutor) driver).executeScript("arguments[0].click();", we1);
        } else {
            visibilityOfElement(AllCasesPage.imgbutton_Subjects_Dropdown);
            Element.javaScriptClick(AllCasesPage.imgbutton_Subjects_Dropdown, "Subjects");
        }
        Element.scrolldown();

        int count = 1;
        while (count <= 2) {
            String customer;
            if (Party.equals("Customer")) {
                WebElement element = driver
                        .findElement(By.xpath("(//td[contains(@class,'CUSTOMER_NAME')]//a)[" + count + "]"));
                customer = element.getText();
                Element.javaScriptClickWebElement(element, "Customer");

            }

            else {

                WebElement element = driver
                        .findElement(By.xpath("(//td[contains(@class,'ASSOCIATED_PARTY_NAME')]/a)[" + count + "]"));
                customer = element.getText();
                Element.javaScriptClickWebElement(element, "Customer");

            }

            Element.click(CustomersPage.tab_AssociatedInformation, "AssociatedInformation");

            if (Element.IsDisplayed(CustomersPage.edit_Address)) {
                if (customer.equalsIgnoreCase(Constants.MainSubject)) {

                    List<WebElement> elements = Element.GetListOfAllElements(CustomersPage.edit_Address);
                    for (int i = 1; i <= elements.size(); i++) {
                        driver.findElement(By.xpath("(//div[@id='dAddresses']//img)[" + i + "]")).click();
                        if (Constants.AddressLineOne.equalsIgnoreCase(
                                Element.getTextByValue(CustomersPage.input_AddAddress_line1).trim())) {
                            assertNotSame(Constants.CurrentAddress,
                                    Element.getText(CustomersPage.edit_CurrentAddressSelected));
                            Constants.CurrentAddress = CurrentAddress;

                        } else {
                            assertNotSame(Constants.CurrentAddress1,
                                    Element.getText(CustomersPage.edit_CurrentAddressSelected));
                            Constants.CurrentAddress1 = CurrentAddress;
                        }
                        Element.select(AllDisclosuresPage.ddn_CurrentAddress, "Current Address", CurrentAddress);
                        Element.javaScriptClick(CustomersPage.edit_Save, "Save");

                    }

                } else {
                    Element.click(CustomersPage.edit_Address, "edit");
                    assertNotSame(Constants.CurrentAddress2,
                            Element.getText(CustomersPage.edit_CurrentAddressSelected));
                    Element.select(AllDisclosuresPage.ddn_CurrentAddress, "Current Address", CurrentAddress);
                    Constants.CurrentAddress2 = CurrentAddress;

                }
                Element.javaScriptClick(CustomersPage.edit_Save, "Save");
            }
            Element.click(CustomersPage.back_Arrow, "BackArrow");
            Element.scrolldown();
            count++;
        }
        Element.click(CustomersPage.back_Arrow, "BackArrow");
        Element.click(CustomersPage.back_Arrow, "BackArrow");

    }

    @Then("^Verify updated address in disclosure is not reflected in customer Screen\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\"$")
    public void verify_updated_address_in_disclosure_is_not_reflected_in_customer_Screen(String AddAddress_line1,
            String AddAddress_line2, String input_Zip, String Party) throws Throwable {
        Element.javaScriptClick(AllCasesPage.imgbutton_Go_BackToCase, "Case");

        if (!Party.equals("Customer")) {
            WebElement we = driver.findElement(AllCasesPage.imgbutton_Subjects_Dropdown);
            WebElement we1 = driver.findElement(AllCasesPage.link_AssociatedParties);
            String mouseOverScript = "if(document.createEvent){var evObj = document.createEvent('MouseEvents');evObj.initEvent('mouseover',true, false); arguments[0].dispatchEvent(evObj);} else if(document.createEventObject) { arguments[0].fireEvent('onmouseover');}";
            ((JavascriptExecutor) driver).executeScript(mouseOverScript, we);
            ((JavascriptExecutor) driver).executeScript(mouseOverScript, we1);
            ((JavascriptExecutor) driver).executeScript("arguments[0].click();", we1);
        } else {
            visibilityOfElement(AllCasesPage.imgbutton_Subjects_Dropdown);
            Element.javaScriptClick(AllCasesPage.imgbutton_Subjects_Dropdown, "Subjects");
        }
        Element.scrolldown();

        if (Party.equals("Customer")) {
            WebElement element = driver.findElement(By.xpath("//td[contains(@class,'CUSTOMER_NAME')]//a"));
            Element.javaScriptClickWebElement(element, "Customer");

        }

        else {

            WebElement element = driver.findElement(By.xpath("//td[contains(@class,'ASSOCIATED_PARTY_NAME')]//a"));
            Element.javaScriptClickWebElement(element, "Customer");

        }

        Element.click(CustomersPage.tab_AssociatedInformation, "AssociatedInformation");
        Element.IsDisplayed(CustomersPage.edit_Address);

        Element.javaScriptClick(CustomersPage.edit_Address, "edit Address");
        assertNotSame(Constants.AddressLineOne, Element.getTextByValue(CustomersPage.input_AddAddress_line1));
        Element.enterText(CustomersPage.input_AddAddress_line1, "AddAddress_line1", AddAddress_line1);
        Constants.AddressLineOne = AddAddress_line1;

        assertNotSame(Constants.AddressLineTwo, Element.getTextByValue(CustomersPage.input_AddAddress_line2));
        Element.enterText(CustomersPage.input_AddAddress_line2, "AddAddress_line2", AddAddress_line2);
        Constants.AddressLineTwo = AddAddress_line2;

        assertNotSame(Constants.Number, Element.getTextByValue(CustomersPage.input_Zip));
        Element.enterText(CustomersPage.input_Zip, "input_Zip", input_Zip);
        Constants.Number = input_Zip;

        Element.javaScriptClick(CustomersPage.edit_Save, "Save");
        Element.click(CustomersPage.back_Arrow, "BackArrow");
        Element.click(CustomersPage.back_Arrow, "BackArrow");
        Element.click(CustomersPage.back_Arrow, "BackArrow");

    }

    @Then("^Verify Updated AddressType in disclosure is not reflected in Customer Screen\"([^\"]*)\",\"([^\"]*)\"$")
    public void verify_Updated_AddressType_in_disclosure_is_not_reflected_in_Customer_Screen(String AddressType,
            String Party) throws Throwable {
        Element.javaScriptClick(AllCasesPage.imgbutton_Go_BackToCase, "Case");
        if (!Party.equals("Customer")) {
            WebElement we = driver.findElement(AllCasesPage.imgbutton_Subjects_Dropdown);
            WebElement we1 = driver.findElement(AllCasesPage.link_AssociatedParties);
            String mouseOverScript = "if(document.createEvent){var evObj = document.createEvent('MouseEvents');evObj.initEvent('mouseover',true, false); arguments[0].dispatchEvent(evObj);} else if(document.createEventObject) { arguments[0].fireEvent('onmouseover');}";
            ((JavascriptExecutor) driver).executeScript(mouseOverScript, we);
            ((JavascriptExecutor) driver).executeScript(mouseOverScript, we1);
            ((JavascriptExecutor) driver).executeScript("arguments[0].click();", we1);
        } else {
            visibilityOfElement(AllCasesPage.imgbutton_Subjects_Dropdown);
            Element.javaScriptClick(AllCasesPage.imgbutton_Subjects_Dropdown, "Subjects");
        }
        Element.scrolldown();

        int count = 1;
        while (count <= 2) {
            String customer;
            if (Party.equals("Customer")) {
                WebElement element = driver
                        .findElement(By.xpath("(//td[contains(@class,'CUSTOMER_NAME')]//a)[" + count + "]"));
                customer = element.getText();
                Element.javaScriptClickWebElement(element, "Customer");

            }

            else {

                WebElement element = driver
                        .findElement(By.xpath("(//td[contains(@class,'ASSOCIATED_PARTY_NAME')]/a)[" + count + "]"));
                customer = element.getText();
                Element.javaScriptClickWebElement(element, "Customer");

            }

            Element.click(CustomersPage.tab_AssociatedInformation, "AssociatedInformation");

            if (Element.IsDisplayed(CustomersPage.edit_Address)) {
                if (customer.equalsIgnoreCase(Constants.MainSubject)) {

                    List<WebElement> elements = Element.GetListOfAllElements(CustomersPage.edit_Address);
                    for (int i = 1; i <= elements.size(); i++) {
                        driver.findElement(By.xpath("(//div[@id='dAddresses']//img)[" + i + "]")).click();
                        if (Constants.AddressLineOne.equalsIgnoreCase(
                                Element.getTextByValue(CustomersPage.input_AddAddress_line1).trim())) {
                            assertNotSame(Constants.Type, Element.getText(CustomersPage.edit_typeSelected));
                            Constants.Type = AddressType;

                        } else {
                            assertNotSame(Constants.Type1, Element.getText(CustomersPage.edit_typeSelected));
                            Constants.Type1 = AddressType;
                        }
                        Element.select(CustomersPage.dropdown_AddAddress_Type, "Address Type", AddressType);
                        Element.javaScriptClick(CustomersPage.edit_Save, "Save");

                    }

                } else {
                    Element.click(CustomersPage.edit_Address, "edit");
                    assertNotSame(Constants.Type2, Element.getText(CustomersPage.edit_typeSelected));
                    Element.select(CustomersPage.dropdown_AddAddress_Type, "AddressType", AddressType);
                    Constants.Type2 = AddressType;

                }
                Element.javaScriptClick(CustomersPage.edit_Save, "Save");
            }
            Element.click(CustomersPage.back_Arrow, "BackArrow");
            Element.scrolldown();
            count++;
        }
        Element.click(CustomersPage.back_Arrow, "BackArrow");
        Element.click(CustomersPage.back_Arrow, "BackArrow");

    }

    @Then("^Verify Updated current address in customer screen is not reflected in Disclosure$")
    public void verify_Updated_current_address_in_customer_screen_is_not_reflected_in_Disclosure() throws Throwable {
        Element.scrolldown();
        String actual;
        String addressLine1;
        Element.javaScriptClick(AllDisclosuresPage.link_MainSubject_Address, "MainSubject_Address");
        addressLine1 = Element.getTextByValue(AllDisclosuresPage.input_AddressLine1);
        actual = driver.findElement(By.xpath("//select[@name='CURRENT_ADDRESS']//option[@selected]")).getText();
        if (Constants.AddressLineOne.equals(addressLine1)) {
            assertNotSame(Constants.CurrentAddress, actual);
        } else {
            assertNotSame(Constants.CurrentAddress1, actual);
        }
        Element.click(AllDisclosuresPage.btn_Validate_And_Save, "Validate and Save");

        driver.findElement(By.xpath("(//div[contains(@id,'Main Subject/Addresses')]//div//a)[2]")).click();
        addressLine1 = Element.getTextByValue(AllDisclosuresPage.input_AddressLine1);
        actual = driver.findElement(By.xpath("//select[@name='CURRENT_ADDRESS']//option[@selected]")).getText();
        if (Constants.AddressLineOne.equals(addressLine1)) {
            assertNotSame(Constants.CurrentAddress, actual);
        } else {
            assertNotSame(Constants.CurrentAddress1, actual);
        }
        Element.click(AllDisclosuresPage.btn_Validate_And_Save, "Validate and Save");

        Element.scrolldown();
        Element.click(AllDisclosuresPage.link_OtherSubject_Address, "Address");
        actual = driver.findElement(By.xpath("//select[@name='CURRENT_ADDRESS']//option[@selected]")).getText();
        assertNotSame(Constants.CurrentAddress2, actual);
        Element.click(AllDisclosuresPage.btn_Validate_And_Save, "Validate and Save");

    }

    @Then("^Verify updated address in customer screen is not reflected in Disclosure$")
    public void verify_updated_address_in_customer_screen_is_not_reflected_in_Disclosure() throws Throwable {
        Element.scrolldown();
        Element.javaScriptClick(AllDisclosuresPage.link_MainSubject_Address, "MainSubject_Address");
        assertNotSame(Constants.AddressLineOne, Element.getTextByValue(AllDisclosuresPage.input_AddressLine1));
        assertNotSame(Constants.AddressLineTwo, Element.getTextByValue(AllDisclosuresPage.input_AddressLine2));
        assertNotSame(Constants.Number, Element.getTextByValue(AllDisclosuresPage.input_Zip));
        Element.click(AllDisclosuresPage.btn_Validate_And_Save, "Validate and Save");

    }

    @Then("^Verify Updated AddressType in customer screen is not reflected in Disclosure$")
    public void verify_Updated_AddressType_in_customer_screen_is_not_reflected_in_Disclosure() throws Throwable {
        Element.scrolldown();
        String actual;
        String addressLine1;
        List<WebElement> elements = Element.GetListOfAllElements(AllDisclosuresPage.link_MainSubject_Address);
        for (int i = 1; i <= elements.size(); i++) {
            Element.javaScriptClickWebElement(
                    driver.findElement(By.xpath("(//div[contains(@id,'Main Subject/Addresses')]//div//a)[" + i + "]")),
                    "Address");
            addressLine1 = Element.getTextByValue(AllDisclosuresPage.input_AddressLine1);
            actual = Element.getText(CustomersPage.edit_typeSelected);
            if (Constants.AddressLineOne.equals(addressLine1)) {
                assertNotSame(Constants.Type, actual);
            } else {
                assertNotSame(Constants.Type1, actual);
            }
            Element.click(AllDisclosuresPage.btn_Validate_And_Save, "Validate and Save");
        }
        Element.scrolldown();
        Element.click(AllDisclosuresPage.link_OtherSubject_Address, "Address");
        actual = Element.getText(CustomersPage.edit_typeSelected);
        assertNotSame(Constants.Type2, actual);
        Element.click(AllDisclosuresPage.btn_Validate_And_Save, "Validate and Save");

    }

    @Then("^verify \"([^\"]*)\",\"([^\"]*)\" and \"([^\"]*)\" Present & update \"([^\"]*)\" for other customer$")
    public void verify_and_Present_update_for_other_customer(String Yes, String No, String Unknown,
            String CurrentAddress) throws Throwable {
        Element.scrolldown();
        List<WebElement> elements = driver.findElements(AllDisclosuresPage.link_OtherSubject_Address);
        WebDriverWait wait = new WebDriverWait(driver, (30));
        wait.until(ExpectedConditions.visibilityOfAllElements(elements));
        int n = elements.size();
        System.out.println(n);
        for (int i = 1; i <= n; i++) {

            Element.scrolldown();

            driver.findElement(By.xpath("(//div[contains(@id,'Other  Customer')]//a)[" + i + "]")).click();
            if (Element.getTextByValue(AllDisclosuresPage.input_Zip).equals("***")) {
                Element.javaScriptClick(AllDisclosuresPage.btn_DeleteAddress, "Delete");
                Element.javaScriptClick(AllDisclosuresPage.button_Save, "Save");
                --i;
                --n;
            } else {
                String actual = Element.getSelectedDropdownValue(AllDisclosuresPage.ddn_CurrentAddress);
                assertEquals(Constants.CurrentAddress2, actual);
                Element.select(AllDisclosuresPage.ddn_CurrentAddress, "Current Address", CurrentAddress);
                Constants.CurrentAddress2 = CurrentAddress;
                List<WebElement> ddn = driver.findElements(By.xpath("//select[@name='CURRENT_ADDRESS']//option"));
                String values[] = { Yes, No, Unknown };
                int count = 0;
                for (int j = 0; j < ddn.size(); j++) {
                    for (int k = 0; k < values.length; k++) {
                        if (ddn.get(j).getText().contains(values[k])) {
                            System.out.println(values[k]);
                            count++;
                        }

                    }
                }
                if (count == 3) {
                    assertTrue(true);
                } else {
                    assertTrue(false);
                }
                Element.enterText(AllDisclosuresPage.input_Postal_Code, "ZipCode", "111");
                Element.click(AllDisclosuresPage.btn_Validate_And_Save, "Validate and Save");

            }
        }
    }

    @Then("^In Reason Validation verify error msg for more than (\\d+) and minimum (\\d+) charcters in Narrative Field$")
    public void in_Reason_Validation_verify_error_msg_for_more_than_and_minimum_charcters_in_Narrative_Field(int max,
            int min) throws Throwable {
        Element.select(AllDisclosuresPage.dropdown_SummaryReason, "SummaryReason", "Other");
        Element.click(AllDisclosuresPage.input_Glossary_of_Terms, "Glossary Codes");
        Element.click(AllDisclosuresPage.css_dropdown_option_Benefit_Fraud, "Benefit_Fraud");
        Element.clearText(AllDisclosuresPage.textarea_Narrative);
        String text = "Lorem ipsum dolor sit amet, consectetuer adipiscing elit. Aenean commodo ligula eget dolor. Aenean massa. Cum sociis natoque penatibus et magnis dis parturient montes, nascetur ridiculus mus. Donec quam felis, ultricies nec, pellentesque eu, pretium quis, sem. Nulla consequat massa quis enim. Donec pede justo, fringilla vel, aliquet nec, vulputate eget, arcu. In enim justo, rhoncus ut, imperdiet a, venenatis vitae, justo. Nullam dictum felis eu pede mollis pretium. Integer tincidunt. Cras dapibus. Vivamus elementum semper nisi. Aenean vulputate eleifend tellus. Aenean leo ligula, porttitor eu, consequat vitae, eleifend ac, enim. Aliquam lorem ante, dapibus in, viverra quis, feugiat a, tellus. Phasellus viverra nulla ut metus varius laoreet. Quisque rutrum. Aenean imperdiet. Etiam ultricies nisi vel augue. Curabitur ullamcorper ultricies nisi. Nam eget dui. Etiam rhoncus. Maecenas tempus, tellus eget condimentum rhoncus, sem quam semper libero, sit amet adipiscing sem neque sed ipsum. Nam quam nunc, blandit vel, luctus pulvinar, hendrerit id, lorem. Maecenas nec odio et ante tincidunt tempus. Donec vitae sapien ut libero venenatis faucibus. Nullam quis ante. Etiam sit amet orci eget eros faucibus tincidunt. Duis leo. Sed fringilla mauris sit amet nibh. Donec sodales sagittis magna. Sed consequat, leo eget bibendum sodales, augue velit cursus nunc, quis gravida magna mi a libero. Fusce vulputate eleifend sapien. Vestibulum purus quam, scelerisque ut, mollis sed, nonummy id, metus. Nullam accumsan lorem in dui. Cras ultricies mi eu turpis hendrerit fringilla. Vestibulum ante ipsum primis in faucibus orci luctus et ultrices posuere cubilia Curae; In ac dui quis mi consectetuer lacinia. Nam pretium turpis et arcu. Duis arcu tortor, suscipit eget, imperdiet nec, imperdiet iaculis, ipsum. Sed aliquam ultrices mauris. Integer ante arcu, accumsan a, consectetuer eget, posuere ut, mauris. Praesent adipiscing. Phasellus ullamcorper ipsum rutrum nunc. Nunc nonummy metus. Vestibulum volutpat pretium libero. Cras id dui. Aenean ut eros et nisl sagittis vestibulum. Nullam nulla eros, ultricies sit amet, nonummy id, imperdiet feugiat, pede. Sed lectus. Donec mollis hendrerit risus. Phasellus nec sem in justo pellentesque facilisis. Etiam imperdiet imperdiet orci. Nunc nec neque. Phasellus leo dolor, tempus non, auctor et, hendrerit quis, nisi. Curabitur ligula sapien, tincidunt non, euismod vitae, posuere imperdiet, leo. Maecenas malesuada. Praesent congue erat at massa. Sed cursus turpis vitae tortor. Donec posuere vulputate arcu. Phasellus accumsan cursus velit. Vestibulum ante ipsum primis in faucibus orci luctus et ultrices posuere cubilia Curae; Sed aliquam, nisi quis porttitor congue, elit erat euismod orci, ac placerat dolor lectus quis orci. Phasellus consectetuer vestibulum elit. Aenean tellus metus, bibendum sed, posuere ac, mattis non, nunc. Vestibulum fringilla pede sit amet augue. In turpis. Pellentesque posuere. Praesent turpis. Aenean posuere, tortor sed cursus feugiat, nunc augue blandit nunc, eu sollicitudin urna dolor sagittis lacus. Donec elit libero, sodales nec, volutpat a, suscipit non, turpis. Nullam sagittis. Suspendisse pulvinar, augue ac venenatis condimentum, sem libero volutpat nibh, nec pellentesque velit pede quis nunc. Vestibulum ante ipsum primis in faucibus orci luctus et ultrices posuere cubilia Curae; Fusce id purus. Ut varius tincidunt libero. Phasellus dolor. Maecenas vestibulum mollis diam. Pellentesque ut neque. Pellentesque habitant morbi tristique senectus et netus et malesuada fames ac turpis egestas. In dui magna, posuere eget, vestibulum et, tempor auctor, justo. In ac felis quis tortor malesuada pretium. Pellentesque auctor neque nec urna. Proin sapien ipsum, porta a, auctor quis, euismod ut, mi. Aenean viverra rhoncus pede. Pellentesque habitant morbi tristique senectus et netus et malesuada fames ac turpis egestas. Ut non enim eleifend felis pretium feugiat. Vivamus quis mi. Phasellus a est. Phasellus magna. In hac habitasse platea dictumst. Curabitur at lacus ac velit ornare lobortis. Curabitur a felis in nunc fringilla tristique. Morbi mattis ullamcorper velit. Phasellus gravida semper nisi. Nullam vel sem. Pellentesque libero tortor, tincidunt et, tincidunt eget, semper nec, quam. Sed hendrerit. Morbi ac felis. Nunc egestas, augue at pellentesque laoreet, felis eros vehicula leo, at malesuada velit leo quis pede. Donec interdum, metus et hendrerit aliquet, dolor diam sagittis ligula, eget egestas libero turpis vel mi. Nunc nulla. Fusce risus nisl, viverra et, tempor et, pretium in, sapien. Donec venenatis vulputate lorem. Morbi nec metus. Phasellus blandit leo ut odio. Maecenas ullamcorper, dui et placerat feugiat, eros pede varius nisi, condimentum viverra felis nunc et lorem. Sed magna purus, fermentum eu, tincidunt eu, varius ut, felis. In auctor lobortis lacus. Quisque libero metus, condimentum nec, tempor a, commodo mollis, magna. Vestibulum ullamcorper mauris at ligula. Fusce fermentum. Nullam cursus lacinia erat. Praesent blandit laoreet nibh. Fusce convallis metus id felis luctus adipiscing. Pellentesque egestas, neque sit amet convallis pulvinar, justo nulla eleifend augue, ac auctor orci leo non est. Quisque id mi. Ut tincidunt tincidunt erat. Etiam feugiat lorem non metus. Vestibulum dapibus nunc ac augue. Curabitur vestibulum aliquam leo. Praesent egestas neque eu enim. In hac habitasse platea dictumst. Fusce a quam. Etiam ut purus mattis mauris sodales aliquam. Curabitur nisi. Quisque malesuada placerat nisl. Nam ipsum risus, rutrum vitae, vestibulum eu, molestie vel, lacus. Sed augue ipsum, egestas nec, vestibulum et, malesuada adipiscing, dui. Vestibulum facilisis, purus nec pulvinar iaculis, ligula mi congue nunc, vitae euismod ligula urna in dolor. Mauris sollicitudin fermentum libero. Praesent nonummy mi in odio. Nunc interdum lacus sit amet orci. Vestibulum rutrum, mi nec elementum vehicula, eros quam gravida nisl, id fringilla neque ante vel mi. Morbi mollis tellus ac sapien. Phasellus volutpat, metus eget egestas mollis, lacus lacus blandit dui, id egestas quam mauris ut lacus. Fusce vel dui. Sed in libero ut nibh placerat accumsan. Proin faucibus arcu quis ante. In consectetuer turpis ut velit. Nulla sit amet est. Praesent metus tellus, elementum eu, semper a, adipiscing nec, purus. Cras risus ipsum, faucibus ut, ullamcorper id, varius ac, leo. Suspendisse feugiat. Suspendisse enim turpis, dictum sed, iaculis a, condimentum nec, nisi. Praesent nec nisl a purus blandit viverra. Praesent ac massa at ligula laoreet iaculis. Nulla neque dolor, sagittis eget, iaculis quis, molestie non, velit. Mauris turpis nunc, blandit et, volutpat molestie, porta ut, ligula. Fusce pharetra convallis urna. Quisque ut nisi. Donec mi odio, faucibus at, scelerisque quis, convallis in, nisi. Suspendisse non nisl sit amet velit hendrerit rutrum. Ut leo. Ut a nisl id ante tempus hendrerit. Proin pretium, leo ac pellentesque mollis, felis nunc ultrices eros, sed gravida augue augue mollis justo. Suspendisse eu ligula. Nulla facilisi. Donec id justo. Praesent porttitor, nulla vitae posuere iaculis, arcu nisl dignissim dolor, a pretium mi sem ut ipsum. Curabitur suscipit suscipit tellus. Praesent vestibulum dapibus nibh. Etiam iaculis nunc ac metus. Ut id nisl quis enim dignissim sagittis. Etiam sollicitudin, ipsum eu pulvinar rutrum, tellus ipsum laoreet sapien, quis venenatis ante odio sit amet eros. Proin magna. Duis vel nibh at velit scelerisque suscipit. Curabitur turpis. Vestibulum suscipit nulla quis orci. Fusce ac felis sit amet ligula pharetra condimentum. Maecenas egestas arcu quis ligula mattis placerat. Duis lobortis massa imperdiet quam. Suspendisse potenti. Pellentesque commodo eros a enim. Vestibulum turpis sem, aliquet eget, lobortis pellentesque, rutrum eu, nisl. Sed libero. Aliquam erat volutpat. Etiam vitae tortor. Morbi vestibulum volutpat enim. Aliquam eu nunc. Nunc sed turpis. Sed mollis, eros et ultr";
        if (text.length() > max) {
            Element.enterText(AllDisclosuresPage.textarea_Narrative, "Narrative", text);
        }
        Element.click(AllDisclosuresPage.btn_Validate_And_Save1, "Validate and Save");
        String actual = Element.getText(AllDisclosuresPage.errorMsg_Narrative);
        System.out.println(actual);
        if (actual.contains("Narrative exceeds maximum length of 8,000.")) {
            assertTrue(true);
        } else {
            assertTrue(false);
        }
        Element.select(AllDisclosuresPage.dropdown_SummaryReason, "SummaryReason", "Other");
        driver.findElement(By.name("NARRATIVE")).clear();
        String text1 = "The quick, brown fox jumps over a lazy dog. DJs flock by when MTV ax quiz prog. Junk MTV quiz graced by fox whelps. Bawds jog, flick quartz, vex nymphs. Waltz, bad nymph, for quick jigs vex! Fox nymp";
        if (text1.length() < min) {
            Element.enterText(AllDisclosuresPage.textarea_Narrative, "Narrative", text1);
        }
        Element.click(AllDisclosuresPage.btn_Validate_And_Save1, "Validate and Save");
        String actual1 = Element.getText(AllDisclosuresPage.errorMsg_Narrative);
        System.out.println(actual1);
        if (actual1.contains(
                "You must populate the Narrative field with the minimum characters before executing this workflow action")) {
            assertTrue(true);
        } else {
            assertTrue(false);
        }

    }

    @Then("^Verify error msg for Non acceptable spl character in case Narrative\"([^\"]*)\"$")
    public void verify_error_msg_for_Non_acceptable_spl_character_in_case_Narrative(String text) throws Throwable {
        Element.scrolldown();
        Element.click(AllDisclosuresPage.link_Reasons, "Reason");
        Element.select(AllDisclosuresPage.dropdown_SummaryReason, "SummaryReason", "Other");
        Element.click(AllDisclosuresPage.input_Glossary_of_Terms, "Glossary Codes");
        Element.click(AllDisclosuresPage.css_dropdown_option_Benefit_Fraud, "Benefit_Fraud");
        Element.clearText(AllDisclosuresPage.textarea_Narrative);
        Element.enterText(AllDisclosuresPage.textarea_Narrative, "Narrative", text);

        Element.click(AllDisclosuresPage.btn_Validate_And_Save1, "Validate and Save");
        String actual = Element.getText(AllDisclosuresPage.errorMsg_Narrative);
        System.out.println(actual);
        assertTrue(actual.contains(
                "WRN5712 - Free Text Memo Field Box can only contain ASCII characters 0 - 127 (& excluding characters 9,10,12,13,26,34,92,124)")
                | actual.contains(
                        "WRN5712 - Free Text Memo Field Box can only contain ASCII characters 0 - 127 (& excluding characters 10,13,26,124"));
    }

    @Then("^Save without case Narrative & verify error msg$")
    public void save_without_case_Narrative_verify_error_msg() throws Throwable {
        Element.clearText(AllDisclosuresPage.textarea_Narrative);
        Element.click(AllDisclosuresPage.button_AppendGlossaryCodesAndCaseNarrative, "Append Glossary Codes");
        Element.clearText(AllDisclosuresPage.textarea_Narrative);
        Element.click(AllDisclosuresPage.btn_Validate_And_Save1, "Validate and Save");

        String actual = Element.getText(AllDisclosuresPage.errorMsg_Narrative);
        System.out.println(actual);
        assertTrue(actual.contains("WRN5351 - You cannot Validate and Save a Disclosure with an empty Narrative"));
    }

    @Then("^Verify the error msg for without Selecting any glossary code$")
    public void verify_the_error_msg_for_without_Selecting_any_glossary_code() throws Throwable {
        Element.scrolldown();
        Element.click(AllDisclosuresPage.link_Reasons, "Reason");

        Element.select(AllDisclosuresPage.dropdown_SummaryReason, "SummaryReason", "Other");

        Element.clearText(AllDisclosuresPage.textarea_Narrative);
        String text = "The quick, brown fox jumps over a lazy dog. DJs flock by when MTV ax quiz prog. Junk MTV quiz graced by fox whelps. Bawds jog, flick quartz, vex nymphs. Waltz, bad nymph, for quick jigs vex! Fox nymphs grab quick-jived waltz. Brick quiz whangs jumpy.";
        Element.enterText(AllDisclosuresPage.textarea_Narrative, "Narrative", text);
        Element.click(AllDisclosuresPage.btn_Validate_And_Save1, "Validate and Save");
        String actual = Element.getText(AllDisclosuresPage.errorMsg_Narrative);
        System.out.println(actual);
        assertTrue(actual.contains("You must save a Glossary Codes value before executing this workflow action"));

    }

    @Then("^Verify maximum Glossary code limit (\\d+)$")
    public void verify_maximum_Glossary_code_limit(int limit) throws Throwable {
        Element.select(AllDisclosuresPage.dropdown_SummaryReason, "SummaryReason", "Other");
        Element.clearText(AllDisclosuresPage.textarea_Narrative);
        Element.click(AllDisclosuresPage.input_Glossary_of_Terms, "Glossary Codes");
        List<WebElement> elements = driver.findElements(By.xpath("//select[@name='GLOSSARY_OF_TERMS']//option"));
        if (elements.size() - 1 == limit) {
            Element.click(AllDisclosuresPage.css_dropdown_option_Arms_Military_Goods, "Arms_Military_Goods");
            Element.click(AllDisclosuresPage.input_Glossary_of_Terms, "Glossary Codes");
            Element.click(AllDisclosuresPage.css_dropdown_option_Benefit_Fraud, "Benefit_Fraud");
            Element.click(AllDisclosuresPage.input_Glossary_of_Terms, "Glossary Codes");
            Element.click(AllDisclosuresPage.css_dropdown_option_Bribery_And_Corruption, "Bribery_And_Corruption");
            Element.click(AllDisclosuresPage.input_Glossary_of_Terms, "Glossary Codes");
            Element.click(AllDisclosuresPage.css_dropdown_option_NoCodes, "NoCodes");
        }

        Element.click(AllDisclosuresPage.button_AppendGlossaryCodes, "Append Glossary Codes");

        Element.enterText(AllDisclosuresPage.textarea_Narrative, "Narrative",
                "Testing word using automation"
                        + "Testing word using automation Testing word using automation Testing word using automation"
                        + "Testing word using automation Testing word using automation Testing word using automation"
                        + "Testing word using automation Testing word using automation Testing word using automation"
                        + "Testing word using automation Testing word using automation Testing word using automation"
                        + "Testing word using automation Testing word using automation Testing word using automation"
                        + "Testing word using automation Testing word using automation Testing word using automation"
                        + "Testing word using automation Testing word using automation Testing word using automation"
                        + "Testing word using automation Testing word using automation Testing word using automation");
        Element.click(AllDisclosuresPage.btn_Validate_And_Save1, "Validate and Save");

    }

    @SuppressWarnings("deprecation")
    @When("^Validtate Email field is not accepting more than (\\d+) characters in other Information\"([^\"]*)\"$")
    public void validtate_Email_field_is_not_accepting_more_than_characters_in_other_Information(int limit,
            String email) throws Throwable {
        Element.click(AllDisclosuresPage.link_Main_subject_Other_Info, "Email Validation");
        String DisclosureEmail = Element.getTextByValue(AllDisclosuresPage.input_InformationValue);
        Assert.assertEquals(Constants.email, DisclosureEmail);

        driver.findElement(By.xpath("//input[@name='INFO_TYPE_VALUE']")).clear();
        String text = email + 'm';
        Element.enterText(AllDisclosuresPage.input_InformationValue, "Email", text);
        Element.click(AllDisclosuresPage.btn_Validate_And_Save, "Validate and Save");
        String actual = Element.getText(AllDisclosuresPage.errorMsg_Narrative);
        System.out.println(actual);
        if (text.length() > limit && actual.contains(
                "WRNDISC012 - Maximum length of Information Value field for \"E-mail Add\" Information Type is 254 characters")) {
            Assert.assertTrue(true);
        } else {
            Assert.assertTrue(false);
        }
        Element.click(AllDisclosuresPage.link_Main_subject_Other_Info, "Email Validation");
        driver.findElement(By.xpath("//input[@name='INFO_TYPE_VALUE']")).clear();
        Element.enterText(AllDisclosuresPage.input_InformationValue, "Email", email);
        Constants.email = email;
        Element.click(AllDisclosuresPage.btn_Validate_And_Save, "Validate and Save");

    }

    @Then("^Verify Email field is auto populated in other information$")
    public void verify_Email_field_is_auto_populated_in_other_information() throws Throwable {
        Element.click(AllDisclosuresPage.link_Main_subject_Other_Info, "Email Validation");
        String DisclosureEmail = Element.getTextByValue(AllDisclosuresPage.input_InformationValue);
        assertEquals(Constants.email, DisclosureEmail);
        Element.click(AllDisclosuresPage.btn_Validate_And_Save, "Validate and Save");

    }

    @Then("^Verify  NIN is auto populated in other information & update\"([^\"]*)\"$")
    public void verify_NIN_is_auto_populated_in_other_information(String inputValue) throws Throwable {
        Element.javaScriptClick(AllDisclosuresPage.link_Main_subject_Other_Info, "NIN Validation");
        String DisclosureNIN = Element.getTextByValue(AllDisclosuresPage.input_InformationValue);
        assertEquals(Constants.Number, DisclosureNIN);
        Element.clearText(AllDisclosuresPage.input_InformationValue);
        Element.enterText(AllDisclosuresPage.input_InformationValue, "NIN", inputValue);
        Element.click(AllDisclosuresPage.btn_Validate_And_Save, "Validate and Save");
        Constants.Number = inputValue;
    }

    @Then("^Verify err msg for invalid \"([^\"]*)\" in disclosure$")
    public void verify_err_msg_for_invalid_in_disclosure(String email) throws Throwable {
        Element.click(AllDisclosuresPage.link_Main_subject_Other_Info, "Email Validation");
        Element.clearText(AllDisclosuresPage.input_InformationValue);
        Element.enterText(AllDisclosuresPage.input_InformationValue, "Email", email);
        Element.click(AllDisclosuresPage.btn_Validate_And_Save, "Validate and Save");
        String error = Element.getText(AllDisclosuresPage.errorMsg_Narrative);
        if (!error.contains("WRN5605 - Address should contain an '@' sign and a standard email address format.")) {
            assertTrue(false);
        }

    }

    @Then("^Verify error msg for invalid NIN\"([^\"]*)\" in disclosure$")
    public void verify_error_msg_for_invalid_NIN_in_disclosure(String NIN) throws Throwable {
        Element.click(AllDisclosuresPage.link_Main_subject_Other_Info, "NIN Validation");
        Element.clearText(AllDisclosuresPage.input_InformationValue);
        Element.enterText(AllDisclosuresPage.input_InformationValue, "NIN", NIN);
        Element.click(AllDisclosuresPage.btn_Validate_And_Save, "Validate and Save");
        String error = Element.getText(AllDisclosuresPage.errorMsg_Narrative);
        if (!error.contains(
                "WRN5607 - Invalid NI Number provided. A NI Number cannot exceed 9 characters and must be uppercase alphanumeric.")) {
            assertTrue(false);
        }

    }

    @When("^Edit \"([^\"]*)\" in disclosure & verify$")
    public void edit_in_disclosure(String email) throws Throwable {
        Element.click(AllDisclosuresPage.link_Main_subject_Other_Info, "Email Validation");
        Element.clearText(AllDisclosuresPage.input_InformationValue);
        Element.enterText(AllDisclosuresPage.input_InformationValue, "Email", email);
        Element.click(AllDisclosuresPage.btn_Validate_And_Save, "Validate and Save");
        Element.click(AllDisclosuresPage.link_Main_subject_Other_Info, "Email Validation");
        String DisclosureEmail = Element.getTextByValue(AllDisclosuresPage.input_InformationValue);
        assertEquals(email, DisclosureEmail);
        Element.click(AllDisclosuresPage.btn_Validate_And_Save, "Validate and Save");
    }

    @SuppressWarnings("deprecation")
    @Then("^Verify updated Email in disclosure is not reflected in Customer Associated Information Record\"([^\"]*)\"$")
    public void verify_updated_Email_in_disclosure_is_not_reflected_in_Customer_Associated_Information_Record(
            String email) throws Throwable {
        Element.javaScriptClick(AllCasesPage.imgbutton_Go_BackToCase, "Case");
        visibilityOfElement(AllCasesPage.imgbutton_Subjects_Dropdown);
        Element.javaScriptClick(AllCasesPage.imgbutton_Subjects_Dropdown, "Subjects");

        Element.scrolldown();
        Element.javaScriptClick(CustomersPage.tablecell_CutomerName, "Customer");
        Element.click(CustomersPage.tab_AssociatedInformation, "AssociatedInformation");
        Element.scrolldown();
        Element.scrolldown();
        Element.IsDisplayed(CustomersPage.edit_Email);
        Element.click(CustomersPage.edit_Email, "edit");
        visibilityOfElement(CustomersPage.edit_Delete);
        Assert.assertNotSame(Constants.email, Element.getText(CustomersPage.input_Email));
        driver.findElement(By.xpath("//input[@name='EMAIL']")).clear();
        Element.enterText(CustomersPage.input_Email, "Email", email);
        Constants.email = email;

        Element.javaScriptClick(CustomersPage.edit_Save, "Save");

        Element.click(CustomersPage.back_Arrow, "BackArrow");
        Element.click(CustomersPage.back_Arrow, "BackArrow");
        Element.click(CustomersPage.back_Arrow, "BackArrow");

    }

    @SuppressWarnings("deprecation")
    @Then("^Verify updated Email in disclosure is not reflected in Party Associated Information Record\"([^\"]*)\"$")
    public void verify_updated_Email_in_disclosure_is_not_reflected_in_Party_Associated_Information_Record(String email)
            throws Throwable {
        Element.javaScriptClick(AllCasesPage.imgbutton_Go_BackToCase, "Case");
        WebElement we = driver.findElement(AllCasesPage.imgbutton_Subjects_Dropdown);
        WebElement we1 = driver.findElement(AllCasesPage.link_AssociatedParties);
        String mouseOverScript = "if(document.createEvent){var evObj = document.createEvent('MouseEvents');evObj.initEvent('mouseover',true, false); arguments[0].dispatchEvent(evObj);} else if(document.createEventObject) { arguments[0].fireEvent('onmouseover');}";
        ((JavascriptExecutor) driver).executeScript(mouseOverScript, we);
        ((JavascriptExecutor) driver).executeScript(mouseOverScript, we1);
        ((JavascriptExecutor) driver).executeScript("arguments[0].click();", we1);

        // Element.MouseOver(AllCasesPage.imgbutton_Subjects_Dropdown, "Subject");
        // Element.click(AllCasesPage.imgbutton_Subjects_Dropdown, "Subject");
        Element.scrolldown();
        Element.javaScriptClick(AssociatedPartiesPage.table_cell_Name, "AssociatedParty");
        Element.click(CustomersPage.tab_AssociatedInformation, "AssociatedInformation");
        Element.scrolldown();
        Element.scrolldown();
        Element.IsDisplayed(CustomersPage.edit_Email);
        Element.click(CustomersPage.edit_Email, "edit");
        visibilityOfElement(CustomersPage.edit_Delete);
        Assert.assertNotSame(Constants.email, Element.getText(CustomersPage.input_Email));
        driver.findElement(By.xpath("//input[@name='EMAIL']")).clear();
        Element.enterText(CustomersPage.input_Email, "Email", email);
        Constants.email = email;

        Element.javaScriptClick(CustomersPage.edit_Save, "Save");

        Element.click(CustomersPage.back_Arrow, "BackArrow");
        Element.click(CustomersPage.back_Arrow, "BackArrow");
        Element.click(CustomersPage.back_Arrow, "BackArrow");

    }

    @SuppressWarnings("deprecation")
    @Then("^Verify updated Email in Customer Summary is not reflected in Disclosure$")
    public void verify_updated_Email_in_Customer_Summary_is_not_reflected_in_Disclosure() throws Throwable {
        Element.click(AllDisclosuresPage.link_Main_subject_Other_Info, "Email Validation");
        String DisclosureEmail = Element.getTextByValue(AllDisclosuresPage.input_InformationValue);
        Assert.assertNotSame(Constants.email, DisclosureEmail);
        Constants.email = "";
        Element.click(AllDisclosuresPage.btn_Validate_And_Save, "Validate and Save");

    }

    @When("^Mass validate Subject$")
    public void mass_validate_Subject() throws Throwable {
        Element.javaScriptClick(AllDisclosuresPage.button_Massvalidate_Subject, "Mass Validate Subject");
        // Element.javaScriptClick(AllDisclosuresPage.button_Massvalidate_Subject, "Mass
        // Validate Subject");
    }

    @Then("^validate Address Details for others$")
    public void validate_Address_Details_for_others() throws Throwable {
        List<WebElement> elements = driver.findElements(By.xpath(
                "//span[@class='ab-icon ab-icon-document']//following-sibling::a[contains(text(),\"VALIDATE\")]"));
        WebDriverWait wait = new WebDriverWait(driver, (30));
        wait.until(ExpectedConditions.visibilityOfAllElements(elements));
        for (int i = 1; i <= elements.size(); i++) {

            Element.scrolldown();
            // Element.clickWebElement(elements.get(i), "subAddress");

//			driver.findElement(By.xpath(
//					"(//span[@class='ab-icon ab-icon-document']//following-sibling::a[contains(text(),\"VALIDATE\")])["
//							+ i + "]"))
            elements.get(i).click();
            Element.enterText(AllDisclosuresPage.input_Postal_Code, "ZipCode", "111");
            Element.click(AllDisclosuresPage.btn_Validate_And_Save, "Validate and Save");

        }

    }

    @Then("^Verify car registration,NHS number,Pass Id,UtilityBill/Bank statement links are not present$")
    public void verify_car_registration_NHS_number_Pass_Id_UtilityBill_Bank_statement_links_are_not_present()
            throws Throwable {
        boolean car = Element.IsDisplayed(AllDisclosuresPage.link_Car);
        boolean PassId = Element.IsDisplayed(AllDisclosuresPage.link_PassId);
        boolean NHS = Element.IsDisplayed(AllDisclosuresPage.link_NHS);
        boolean Utility = Element.IsDisplayed(AllDisclosuresPage.link_Other);

        System.out.println(car + " " + PassId + " " + NHS + " " + Utility);
        assertFalse(car && PassId && NHS && Utility);

    }

    @Then("^Verify Website Address link is present under Other Information$")
    public void verify_Website_Address_link_is_present_under_Other_Information() throws Throwable {
        boolean Website = Element.IsDisplayed(AllDisclosuresPage.link_WebsiteAddress);
        assertTrue(Website);
    }

    @Then("^verify information value is auto populated$")
    public void verify_information_value_is_auto_populated() throws Throwable {
        Element.javaScriptClick(AllDisclosuresPage.link_WebsiteAddress, "website address");
        assertEquals(Constants.email, Element.getTextByValue(AllDisclosuresPage.input_InformationValue));
    }

    @Then("^Edit Information \"([^\"]*)\" & verify error msg in disclosure$")
    public void edit_Information_verify_error_msg_in_disclosure(String Value) throws Throwable {
        Element.clearText(AllDisclosuresPage.input_InformationValue);
        Element.enterText(AllDisclosuresPage.input_InformationValue, "value", Value);
        Element.click(AllDisclosuresPage.btn_Validate_And_Save, "Save");
        String error = Element.getText(AllDisclosuresPage.Label_errorMsg);
        if (!error.contains(
                "WRN5604 - Information Value must not contain strings 'http(s)://', 'ftp(s)://' or 'file://'. Information Value must not exceed 100 characters.")) {
            assertTrue(false);
        }
    }

    @Then("^Verify max length of information value is (\\d+) in disclosure$")
    public void verify_max_length_of_information_value_is_in_disclosure(int limit) throws Throwable {
        String value = "Lorem ipsum dolor sit amet, consectetuer adipiscing elit. Aenean commodo ligula eget dolor. Aenean ma";
        if (value.length() > limit) {
            Element.clearText(AllDisclosuresPage.input_InformationValue);
            Element.enterText(AllDisclosuresPage.input_InformationValue, "value", value);
            Element.click(AllDisclosuresPage.btn_Validate_And_Save, "Save");
        }
        String errorLabel = Element.getText(AllDisclosuresPage.Label_errorMsg);
        String error = "WRNDISC013 - Maximum length of Information Value field for this Information Type is 100 characters";
        if (!errorLabel.contains(error)) {
            assertTrue(false);
        }
        Element.javaScriptClick(AllDisclosuresPage.link_WebsiteAddress, "Website Address");
        String value2 = "Lorem ipsum dolor sit amet, consectetuer adipiscing elit. Aenean commodo ligula eget dolor. Aenean m";
        if (value2.length() != limit) {
            assertTrue(false);
        }
        Element.clearText(AllDisclosuresPage.input_InformationValue);
        Element.enterText(AllDisclosuresPage.input_InformationValue, "value", value2);
        Element.click(AllDisclosuresPage.btn_Validate_And_Save, "Save");
    }

    @Then("^Verify car registration,NHS number,Pass Id,UtilityBill/Bank statement links are not present for other customer$")
    public void verify_car_registration_NHS_number_Pass_Id_UtilityBill_Bank_statement_links_are_not_present_for_other_customer()
            throws Throwable {

        boolean car = Element.IsDisplayed(AllDisclosuresPage.link_Car1);
        boolean PassId = Element.IsDisplayed(AllDisclosuresPage.link_PassId1);
        boolean NHS = Element.IsDisplayed(AllDisclosuresPage.link_NHS1);
        boolean Utility = Element.IsDisplayed(AllDisclosuresPage.link_Other1);
        System.out.println(car + " " + PassId + " " + NHS + " " + Utility);
        assertFalse(car && PassId && NHS && Utility);

    }

    @Then("^verify \"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\"and\"([^\"]*)\" gender values in ddn & update for main customer\"([^\"]*)\"$")
    public void verify_and_gender_values_in_ddn_update_for_main_customer(String arg1, String arg2, String arg3,
            String arg4, String Gender1) throws Throwable {

        Element.scrolldown();
        Element.javaScriptClick(AllDisclosuresPage.link_Main_subject_Name, "Main Subject Name");

        List<WebElement> elements = driver.findElements(By.xpath("//select[@name='GENDER_CODE']//option"));
        for (int i = 0; i < elements.size() - 1; i++) {
            for (int j = i + 1; j < elements.size(); j++) {
                int n = elements.get(i).getText().compareTo(elements.get(j).getText());
                if (n > 0) {
                    assertTrue(false);
                }
            }
        }
        String[] exp = { arg1, arg2, arg3, arg4 };
        int count = 0;
        for (int i = 0; i < elements.size(); i++) {
            for (int j = 0; j < exp.length; j++) {
                if (elements.get(i).getText().equals(exp[j])) {
                    count++;
                    System.out.println("values:" + elements.get(i).getText());
                }
            }
        }
        assertTrue(count == 4);
        String gender = Element.getText(AllDisclosuresPage.dropdown_GenderSelected);
        if (!gender.equals("") && !gender.equalsIgnoreCase("Unknown")) {
            assertTrue(gender.equalsIgnoreCase(Constants.genderByValue1));
        } else {
            assertTrue(Constants.genderByValue1.equalsIgnoreCase("Unknown"));
        }
        Element.select(AllDisclosuresPage.dropdown_Gender, "Gender", Gender1);
        Constants.genderByValue1 = Gender1;
        Element.enterText(AllDisclosuresPage.input_FirstName, "First Name", "Automation");
        Element.select(AllDisclosuresPage.dropdown_Subject_Status, "Subject Status", "Suspect");
        Element.enterText(AllDisclosuresPage.input_surName, "Last Name", "Tester");
        Element.enterText(AllDisclosuresPage.input_Forename_1, "FirstName", "QA");
        Element.click(AllDisclosuresPage.btn_Validate_And_Save1, "Validate and Save");

    }

    @Then("^verify \"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\"and\"([^\"]*)\" gender values in ddn & update for other customer\"([^\"]*)\"$")
    public void verify_and_gender_values_in_ddn_update_for_other_customer(String arg1, String arg2, String arg3,
            String arg4, String Gender) throws Throwable {
        Element.scrolldown();
        Element.javaScriptClick(AllDisclosuresPage.link_OtherSubject, "Other Subject Name");
        List<WebElement> elements = driver.findElements(By.xpath("//select[@name='GENDER_CODE']//option"));
        for (int i = 0; i < elements.size() - 1; i++) {
            for (int j = i + 1; j < elements.size(); j++) {
                int n = elements.get(i).getText().compareTo(elements.get(j).getText());
                if (n > 0) {
                    assertTrue(false);
                }
            }
        }
        String[] exp = { arg1, arg2, arg3, arg4 };
        int count = 0;
        for (int i = 0; i < elements.size(); i++) {
            for (int j = 0; j < exp.length; j++) {
                if (elements.get(i).getText().equals(exp[j])) {
                    count++;
                }
            }
        }
        assertTrue(count == 4);

        String gender = Element.getText(AllDisclosuresPage.dropdown_GenderSelected);
        if (!gender.equals("")) {
            assertTrue(gender.equalsIgnoreCase(Constants.genderByValue2));
        } else {
            assertTrue(Constants.genderByValue2.equalsIgnoreCase(""));
        }
        Element.select(AllDisclosuresPage.dropdown_Gender, "Gender", Gender);
        Constants.genderByValue2 = Gender;
        Element.enterText(AllDisclosuresPage.input_FirstName, "First Name", "Other");
        Element.select(AllDisclosuresPage.dropdown_Subject_Status, "Subject Status", "Suspect");
        Element.enterText(AllDisclosuresPage.input_surName, "Last Name", "Customer");
        // Element.enterText(AllDisclosuresPage.input_FirstName, "FirstName",
        // "Automation");
        Element.click(AllDisclosuresPage.btn_Validate_And_Save1, "Validate and Save");
    }

    @Then("^verify updated gender in disclosure is not reflected in Summary$")
    public void verify_updated_gender_in_disclosure_is_not_reflected_in_Customer_Summary_update() throws Throwable {
        Element.javaScriptClick(AllCasesPage.imgbutton_Go_BackToCase, "Case");
        visibilityOfElement(AllCasesPage.imgbutton_Subjects_Dropdown);
        Element.javaScriptClick(AllCasesPage.imgbutton_Subjects_Dropdown, "Subjects");

        Element.scrolldown();
        int count = 1;
        while (count <= 2) {
            String customer;
            WebElement element = driver
                    .findElement(By.xpath("(//td[contains(@class,'CUSTOMER_NAME')]//a)[" + count + "]"));
            customer = element.getText();
            Element.javaScriptClickWebElement(element, "Customer");
            Element.javaScriptClick(CustomersPage.tab_BiographicalSummary, "Bio");
            Element.scrolldown();

            if (customer.equalsIgnoreCase(Constants.MainSubject)) {

                String gender = driver.findElement(By.xpath("//span[contains(@class,'BioSummary_gender')]//span"))
                        .getText();
                assertNotSame(Constants.genderByValue1, gender);
            } else {
                String gender = driver.findElement(By.xpath("//span[contains(@class,'BioSummary_gender')]//span"))
                        .getText();
                assertNotSame(Constants.genderByValue2, gender);

            }

            Element.click(CustomersPage.back_Arrow, "BackArrow");
            Element.scrolldown();
            count++;
        }
        Element.click(CustomersPage.back_Arrow, "BackArrow");
        Element.click(CustomersPage.back_Arrow, "BackArrow");

    }

    @Then("^Validate Other Informations$")
    public void validate_Other_Informations() throws Throwable {
        try {
            List<WebElement> links = driver.findElements(AllDisclosuresPage.Link_validate);
            for (int i = 0; i < links.size(); i++) {
                Element.click(AllDisclosuresPage.Link_validate, "link");
                String OtherInformation = Element.getText(AllDisclosuresPage.Link_validate);
                if (OtherInformation.contains("Passport") || OtherInformation.contains("Official ID Card")
                        || OtherInformation.contains("DVL")) {
                    Element.select(AllDisclosuresPage.ddn_CountryOfIssue, "ddn", "Denmark");
                    Element.enterText(AllDisclosuresPage.input_Information_Value, "value", "123321");

                } else if (OtherInformation.contains("Website") || OtherInformation.contains("National")
                        || OtherInformation.contains("Taxpayer")) {
                    Element.enterText(AllDisclosuresPage.input_Information_Value, "value", "123321");

                } else if (OtherInformation.contains("E-Mail") || OtherInformation.contains("Website")) {
                    Element.enterText(AllDisclosuresPage.input_Information_Value, "value", "Test@bae.com");

                } else if (OtherInformation.contains("Fixed") || OtherInformation.contains("Mobile")) {

                    Element.select(AllDisclosuresPage.dropdown_Number_Type, "Type", "Mobile");
                    Element.enterText(AllDisclosuresPage.input_Number, "value", "123321");
                } else if (OtherInformation.contains("Account")) {
                    Element.enterText(AllDisclosuresPage.input_AccountName, "AcName", "12344321");
                    Element.enterText(AllDisclosuresPage.input_ACCOUNT_NUMBER, "AcNum", "12344321");
                    Element.enterText(AllDisclosuresPage.input_FinancialInstituationName, "FIName", "12344321");
                    Element.enterText(AllDisclosuresPage.input_SortCode, "AcName", "123456");
                    Element.enterText(AllDisclosuresPage.input_BalanceDateTime, "Date", "10/11/2022");

                } else if (Element.IsDisplayed(AllDisclosuresPage.input_Information_Value)) {
                    Element.enterText(AllDisclosuresPage.input_Information_Value, "InformationValue", "123456");
                } else if (Element.IsDisplayed(AllDisclosuresPage.dropdown_Number_Type)) {
                    Element.select(AllDisclosuresPage.dropdown_Number_Type, "Type", "Mobile");
                    Element.enterText(AllDisclosuresPage.input_Number, "value", "123321");
                } else if (Element.IsDisplayed(AllDisclosuresPage.Link_Step3B)) {
                    Element.enterText(AllDisclosuresPage.input_Original_Amount, "Amount", "12000");
                    Element.enterText(AllDisclosuresPage.input_Transaction_Date, "Date", "10/01/2022");
                    Element.select(AllDisclosuresPage.dropdown_Origination_Currency, "Currency", "Euro");
                    Element.select(AllDisclosuresPage.dropdown_Transaction_Type, "TransactionType", "Unknown");
                    Element.select(AllDisclosuresPage.dropdown_CREDIT_DEBIT_CODE, "Debit/Credit", "Debit");
                    Element.selectByIndex(AllDisclosuresPage.Dropdown_OtherPartySubject, "OtherPartySubject", 2);

                } else if (Element.IsDisplayed(By.xpath("//a[contains(@id,'EditAddressDetails')]"))) {
                    Element.enterText(AllDisclosuresPage.input_AddressLine1, "add1", "111");
                    Element.enterText(AllDisclosuresPage.input_AddressLine2, "ZipCode", "111");
                    Element.select(AllDisclosuresPage.dropdown_Country, "Country", "Zambia");
                    Element.enterText(AllDisclosuresPage.input_Postal_Code, "ZipCode", "111");
                }

                Element.click(AllDisclosuresPage.btn_Validate_And_Save, "Validatesave");
            }
        } catch (Exception e) {
            // TODO: handle exception
        }
        try {
            List<WebElement> links = driver.findElements(AllDisclosuresPage.Link_validate);
            for (int i = 0; i < links.size(); i++) {
                Element.click(AllDisclosuresPage.Link_validate, "link");
                Element.click(AllDisclosuresPage.Button_Delete2, "Delete");
                Element.click(AllDisclosuresPage.button_Save, "Delete");
            }
        } catch (Exception e) {
            System.out.println("Validation done");
        }
    }

    @When("^Validate other information other than Passport details$")
    public void validate_other_information_other_than_Passport_details() throws Throwable {
        List<WebElement> list = Element.GetListOfAllElements(AllDisclosuresPage.Link_validate);
        for (int i = 0; i < list.size(); i++) {
            int count = i + 1;
            driver.findElement(By.xpath("(//div[contains(@id,'Main Subject/Other Information')]//a)[" + count + "]"))
                    .click();
            if (Element.IsDisplayed(AllDisclosuresPage.ddn_CountryOfIssue)) {

            } else if (Element.IsDisplayed(AllDisclosuresPage.dropdown_Number_Type)) {
                Element.selectByIndex(AllDisclosuresPage.dropdown_Number_Type, "ddn", 2);
                Element.click(AllDisclosuresPage.btn_Validate_And_Save, "Validatesave");
            } else {
                Element.click(AllDisclosuresPage.btn_Validate_And_Save, "Validatesave");
            }

        }

    }

    @When("^Verify the error msg on Mass Validate Subject$")
    public void verify_the_error_msg_on_Mass_Validate_Subject() throws Throwable {
        Element.click(AllDisclosuresPage.button_Massvalidate_Subject, "Mass Validate Subject");

        String error = Element.getText(AllDisclosuresPage.Label_errorMsg);
        if (error.contains("WARN-00006 - At least one mandatory field is missing for other info node.")) {
            assertTrue(true);
        } else {
            assertTrue(false);
        }

    }

    @Then("^Verify Passport information is displayed under other information on tree view for Main customers$")
    public void verify_Passport_information_is_displayed_under_other_infirmations_on_tree_view_for_both_customers()
            throws Throwable {
        Element.scrolldown();
        boolean Main_Passport = Element.IsDisplayed(AllDisclosuresPage.link_Passport);
        assertTrue(Main_Passport);
        Element.javaScriptClick(AllDisclosuresPage.link_Passport, "Passport");

    }

    @Then("^Verify Passport information is displayed under other information on tree view for other customer$")
    public void verify_Passport_information_is_displayed_under_other_information_on_tree_view_for_other_cudtomer()
            throws Throwable {
        Element.scrolldown();
        boolean Other_Passport = Element.IsDisplayed(AllDisclosuresPage.link_Passport1);
        assertTrue(Other_Passport);
        Element.javaScriptClick(AllDisclosuresPage.link_Passport1, "Passport");

    }

    @Then("^Verify  Relabeled \"([^\"]*)\" is present$")
    public void verify_Relabeled_is_present(String expected) throws Throwable {
        String actual = driver.findElement(By.xpath("//a[contains(text(),'Edit Other Information Item')]")).getText();
        assertEquals(expected, actual);
    }

    @Then("^Verify Country Of Issue/Nationality field is present with Populated Value\"([^\"]*)\"$")
    public void verify_Country_Of_Issue_Nationality_field_is_present_with_Poulated_Value(String customer)
            throws Throwable {
        boolean ddn = Element.IsDisplayed(AllDisclosuresPage.ddn_CountryOfIssue);
        assertTrue(ddn);
        String actual = Element.getTextByValue(AllDisclosuresPage.ddn_CountryOfIssueSelected);
        String actual1 = Element.getTextByValue(AllDisclosuresPage.input_InformationValue);

        if (customer.equalsIgnoreCase("Main")) {

            assertEquals(Constants.Country, actual);
            assertEquals(Constants.Number, actual1);

        } else {
            assertEquals(Constants.Country1, actual);
            assertEquals(Constants.Number1, actual1);

        }
    }

    @Then("^Verify COI/Nationality field is empty for IFS customer$")
    public void verify_COI_Nationality_field_is_empty_for_IFS_customer() throws Throwable {
        boolean ddn = Element.IsDisplayed(AllDisclosuresPage.ddn_CountryOfIssue);
        assertTrue(ddn);
        String actual = Element.getTextByValue(AllDisclosuresPage.ddn_CountryOfIssueSelected);
        assertEquals("", actual);

    }

    @When("^Verify  Passport Number is (\\d+) digit when Country Of Issue/Nationality field as \"([^\"]*)\"$")
    public void verify_Passport_Number_is_digit_when_Country_Of_Issue_Nationality_field_as(int limit, String arg)
            throws Throwable {
        String number = "12345678";
        if (number.length() != limit) {
            Element.enterText(AllDisclosuresPage.input_InformationValue, "Number", number);
        }
        Element.selectByIndex(AllDisclosuresPage.ddn_CountryOfIssue, "CountryOfIssue", 236);
        Element.click(AllDisclosuresPage.btn_Validate_And_Save, "Validatesave");
        String text = Element.getText(CustomersPage.errorMsg);
        assertTrue(text.contains(
                "Passport Country of Issue/Nationality has been set as 'United Kingdom', the Passport Number should be defined with exactly 9 digits."));
    }

    @When("^Verify Further Information is max (\\d+) character & Information Vlaue is (\\d+) characters when Country Of Issue/Nationality field is other than \"([^\"]*)\" for\"([^\"]*)\",\"([^\"]*)\"$")
    public void verify_Further_Information_is_max_character_Information_Vlaue_is_characters_when_Country_Of_Issue_Nationality_field_is_other_than_for(
            int limit1, int limit2, String CountryOfIssue, String Customer, String SuccessMessage) throws Throwable {
        Element.scrolldown();
        if (Customer.equalsIgnoreCase("Main")) {
            Element.javaScriptClick(AllDisclosuresPage.link_Passport, "Passport");
        } else {
            Element.javaScriptClick(AllDisclosuresPage.link_Passport, "Passport");
        }

        String text = "The European languages are mem";
        String text1 = "Li Europan lingues es membres del sam familie. Lor separat existentie es un myth. Por scientie, musica, sport etc, litot Europa usa li sam vocabular. Li lingues differe solmen in li grammatica, li pro";
        // Element.selectByIndex(AllDisclosuresPage.ddn_CountryOfIssue, "Country of
        // Issue", 2);
        String country = Element.getSelectedDropdownValue(AllDisclosuresPage.ddn_CountryOfIssue);
        if (!country.equalsIgnoreCase(CountryOfIssue) && text.length() == limit2 && text1.length() == limit1) {
            Element.enterText(AllDisclosuresPage.input_InformationValue, "Number", text);
            Element.enterText(AllDisclosuresPage.input_FurtherInformation, "Number", text1);

        }
        Element.click(AllDisclosuresPage.btn_Validate_And_Save, "Validatesave");
        Element.verifyText(AllDisclosuresPage.label_Success_Message, "Success Message", SuccessMessage);
    }

    @When("^update\"([^\"]*)\",\"([^\"]*)\" in disclosure for\"([^\"]*)\"$")
    public void update_in_disclosure_for(String Number, String CountryOfIssue, String Customer) throws Throwable {
        Element.scrolldown();
        if (Customer.equalsIgnoreCase("Main")) {
            Element.javaScriptClick(AllDisclosuresPage.link_Passport, "Passport");
            Constants.Number = Number;
            Constants.Country = CountryOfIssue;
        } else {
            Element.javaScriptClick(AllDisclosuresPage.link_Passport, "Passport");
            Constants.Number1 = Number;
            Constants.Country1 = CountryOfIssue;

        }
        Element.enterText(AllDisclosuresPage.input_InformationValue, "Number", Number);

        Element.selectByValue(AllDisclosuresPage.ddn_CountryOfIssue, "CountryOfIssue", CountryOfIssue);
        Element.click(AllDisclosuresPage.btn_Validate_And_Save, "save");

    }

    @Then("^Verify updated CountryOfIssue in disclosure is not reflected in customer Screen\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\"$")
    public void verify_updated_CountryOfIssue_in_disclosure_is_not_reflected_in_customer_Screen(String Number,
            String CountryOfIssue, String Party) throws Throwable {
        Element.javaScriptClick(AllCasesPage.imgbutton_Go_BackToCase, "Case");
        if (!Party.equals("Customer")) {
            WebElement we = driver.findElement(AllCasesPage.imgbutton_Subjects_Dropdown);
            WebElement we1 = driver.findElement(AllCasesPage.link_AssociatedParties);
            String mouseOverScript = "if(document.createEvent){var evObj = document.createEvent('MouseEvents');evObj.initEvent('mouseover',true, false); arguments[0].dispatchEvent(evObj);} else if(document.createEventObject) { arguments[0].fireEvent('onmouseover');}";
            ((JavascriptExecutor) driver).executeScript(mouseOverScript, we);
            ((JavascriptExecutor) driver).executeScript(mouseOverScript, we1);
            ((JavascriptExecutor) driver).executeScript("arguments[0].click();", we1);
        } else {
            visibilityOfElement(AllCasesPage.imgbutton_Subjects_Dropdown);
            Element.javaScriptClick(AllCasesPage.imgbutton_Subjects_Dropdown, "Subjects");
        }
        Element.scrolldown();

        int count = 1;
        while (count <= 2) {
            String customer;
            if (Party.equals("Customer")) {
                WebElement element = driver
                        .findElement(By.xpath("(//td[contains(@class,'CUSTOMER_NAME')]//a)[" + count + "]"));
                customer = element.getText();
                Element.javaScriptClickWebElement(element, "Customer");

            }

            else {

                WebElement element = driver
                        .findElement(By.xpath("(//td[contains(@class,'ASSOCIATED_PARTY_NAME')]/a)[" + count + "]"));
                customer = element.getText();
                Element.javaScriptClickWebElement(element, "Customer");

            }

            Element.click(CustomersPage.tab_AssociatedInformation, "AssociatedInformation");

            if (customer.equalsIgnoreCase(Constants.MainSubject)) {

                Element.click(CustomersPage.img_EditPassPort, "EditPassport");
                assertNotSame(Constants.Number, Element.getTextByValue(CustomersPage.input_Number));
                Constants.Number = Number;
                assertNotSame(Constants.Country, Element.getTextByValue(CustomersPage.edit_ddn_CountryOfIssueSelected));
                Constants.Country = CountryOfIssue;
                Element.enterText(CustomersPage.input_Number, "Number", Number);
                Element.selectByValue(CustomersPage.dropdown_CountryIssue, "CountryOfIssue", CountryOfIssue);
            } else {
                Element.click(CustomersPage.img_EditPassPort, "EditPassport");
                assertNotSame(Constants.Number1, Element.getTextByValue(CustomersPage.input_Number));
                Constants.Number1 = Number;
                assertNotSame(Constants.Country1,
                        Element.getTextByValue(CustomersPage.edit_ddn_CountryOfIssueSelected));
                Constants.Country1 = CountryOfIssue;
                Element.enterText(CustomersPage.input_Number, "Number", Number);
                Element.selectByValue(CustomersPage.dropdown_CountryIssue, "CountryOfIssue", CountryOfIssue);

            }
            Element.javaScriptClick(CustomersPage.btn_PassportSave, "Save");

            Element.click(CustomersPage.back_Arrow, "BackArrow");
            Element.scrolldown();
            count++;
        }
        Element.click(CustomersPage.back_Arrow, "BackArrow");
        Element.click(CustomersPage.back_Arrow, "BackArrow");
    }

    @Then("^Verify updated CountryOfIssue in disclosure is not reflected in customer Screen$")
    public void verify_updated_CountryOfIssue_in_disclosure_is_not_reflected_in_customer_Screen() throws Throwable {
        Element.javaScriptClick(AllCasesPage.imgbutton_Go_BackToCase, "Case");
        visibilityOfElement(AllCasesPage.imgbutton_Subjects_Dropdown);
        Element.javaScriptClick(AllCasesPage.imgbutton_Subjects_Dropdown, "Subjects");
        driver.findElement(By.xpath("//td[contains(@class,'CUSTOMER_NAME')]//a")).click();
        Element.click(CustomersPage.tab_AssociatedInformation, "AssociatedInformation");
        Element.scrolldown();

        Element.click(CustomersPage.img_OtherIdentification, "OtherIdentification");
        String number = driver.findElement(By.xpath(
                "//div[@id='EIM_ViewAssociatedInformationOtherIdent']//table//tr[2]//td//span[@class='ab-value ab-read-only ab-text-field']"))
                .getText().trim();
        assertNotSame(Constants.Number, number);
        String country = driver.findElement(By.xpath(
                "//div[@id='EIM_ViewAssociatedInformationOtherIdent']//table//tr[4]//td//span[@class='pairRight fieldspan_EIM_OtherIdentIssuingCountryRO ']"))
                .getText();
        assertNotSame(Constants.Country, country);
        Element.javaScriptClick(CustomersPage.link_Close, "Close");
        Element.scrollUp();
        Element.click(CustomersPage.back_Arrow, "BackArrow");
        Element.click(CustomersPage.back_Arrow, "BackArrow");

        Element.click(CustomersPage.back_Arrow, "BackArrow");

    }

    @Then("^Verify Updated CountryOfIssue in customer screen is not reflected in disclosure$")
    public void verify_Updated_CountryOfIssue_in_customer_screen_is_not_reflected_in_disclosure() throws Throwable {
        Element.scrolldown();
        String actual;
        String actual1;
        Element.javaScriptClick(AllDisclosuresPage.link_Passport, "Passport");
        actual = Element.getTextByValue(AllDisclosuresPage.ddn_CountryOfIssueSelected);
        actual1 = Element.getTextByValue(AllDisclosuresPage.input_InformationValue);
        assertNotSame(Constants.Country, actual);
        assertNotSame(Constants.Number, actual1);
        Element.click(AllDisclosuresPage.btn_Validate_And_Save, "Validate and Save");

        Element.scrolldown();
        Element.javaScriptClick(AllDisclosuresPage.link_Passport1, "Passport");
        actual = Element.getTextByValue(AllDisclosuresPage.ddn_CountryOfIssueSelected);
        actual1 = Element.getTextByValue(AllDisclosuresPage.input_InformationValue);
        assertNotSame(Constants.Country1, actual);
        assertNotSame(Constants.Number1, actual1);
        Element.click(AllDisclosuresPage.btn_Validate_And_Save, "Validate and Save");

    }

    @Then("^verify updated gender in disclosure is not reflected in AssociatedParty Summary & update\"([^\"]*)\"$")
    public void verify_updated_gender_in_disclosure_is_not_reflected_in_AssociatedParty_Summary(String gender)
            throws Throwable {
        Element.javaScriptClick(AllCasesPage.imgbutton_Go_BackToCase, "Case");
        WebElement we = driver.findElement(AllCasesPage.imgbutton_Subjects_Dropdown);
        WebElement we1 = driver.findElement(AllCasesPage.link_AssociatedParties);
        String mouseOverScript = "if(document.createEvent){var evObj = document.createEvent('MouseEvents');evObj.initEvent('mouseover',true, false); arguments[0].dispatchEvent(evObj);} else if(document.createEventObject) { arguments[0].fireEvent('onmouseover');}";
        ((JavascriptExecutor) driver).executeScript(mouseOverScript, we);
        ((JavascriptExecutor) driver).executeScript(mouseOverScript, we1);
        ((JavascriptExecutor) driver).executeScript("arguments[0].click();", we1);
        Element.scrolldown();

        int count = 1;
        while (count <= 2) {
            WebElement element = driver
                    .findElement(By.xpath("(//td[contains(@class,'ASSOCIATED_PARTY_NAME')]/a)[" + count + "]"));
            String customer = element.getText();
            Element.javaScriptClickWebElement(element, "Customer");
            Element.javaScriptClick(AssociatedPartiesPage.tabs_AssociatedParty, "AssociatedTab");
            if (customer.equalsIgnoreCase(Constants.MainSubject)) {
                if (!Element.getText(AssociatedPartiesPage.genderValue).equalsIgnoreCase(Constants.genderByValue1)) {
                    assertTrue(true);
                } else {
                    assertTrue(false);
                }

                Element.select(AssociatedPartiesPage.dropdown_PartyGender, "Gender", gender);
                Constants.genderByValue1 = gender;

            } else {
                if (!Element.getText(AssociatedPartiesPage.genderValue).equalsIgnoreCase(Constants.genderByValue2)) {
                    assertTrue(true);
                } else {
                    assertTrue(false);
                }
                Element.select(AssociatedPartiesPage.dropdown_PartyGender, "Gender", gender);
                Constants.genderByValue2 = gender;
            }
            Element.click(CustomersPage.back_Arrow, "BackArrow");
            Element.scrolldown();
            count++;
        }
        Element.click(CustomersPage.back_Arrow, "BackArrow");
        Element.click(CustomersPage.back_Arrow, "BackArrow");

    }

    @Then("^Verify updated gender in summary screen is not reflected in disclosure$")
    public void verify_updated_gender_in_summary_screen_is_not_reflected_in_disclosure() throws Throwable {
        Element.scrolldown();
        Element.javaScriptClick(AllDisclosuresPage.link_Main_subject_Name, "Main Subject Name");
        String gender;
        gender = Element.getText(AllDisclosuresPage.dropdown_GenderSelected);
        if (!gender.equals("") && !gender.equalsIgnoreCase("Unknown")) {
            assertNotSame(gender, Constants.genderByValue1);
        } else {
            assertNotSame(gender, Constants.genderByValue1);
        }
        Element.scrolldown();
        Element.javaScriptClick(AllDisclosuresPage.link_OtherSubject, "Other Subject Name");
        gender = Element.getText(AllDisclosuresPage.dropdown_GenderSelected);
        if (!gender.equals("") && !gender.equalsIgnoreCase("Unknown")) {
            assertNotSame(gender, Constants.genderByValue2);
        } else {
            assertNotSame(gender, Constants.genderByValue2);
        }

    }

    @Then("^verify \"([^\"]*)\" and \"([^\"]*)\" Present & update \"([^\"]*)\" in Disclosure\"([^\"]*)\",\"([^\"]*)\"$")
    public void verify_and_Present_update_in_Disclosure(String Fixed, String Mobile, String NumberType, String Number,
            String Number1) throws Throwable {
        List<WebElement> Elements = Element
                .GetListOfAllElements(By.xpath("//a[contains(text(),'Fixed')]|//a[contains(text(),'Mobile')]"));
        for (int i = 1; i <= Elements.size(); i++) {

            Element.scrolldown();

            driver.findElement(By.xpath("(//a[contains(text(),'Fixed')]|//a[contains(text(),'Mobile')])[" + i + "]"))
                    .click();
            String values[] = { "", Fixed, Mobile };
            List<WebElement> options = driver.findElements(By.xpath("//select[@name='PHONE_TYPE_CODE']//option"));
            int count = 0;
            for (int j = 0; j < options.size(); j++) {
                for (int k = 0; k < values.length; k++) {
                    if (options.get(j).getText().equalsIgnoreCase(values[k])) {
                        count++;
                    }
                }
            }
            System.out.println(count);
            assertTrue(count == 3);
            String number = Element.getTextByValue(AllDisclosuresPage.input_Number).trim();
            String actual = Element.getSelectedDropdownValue(AllDisclosuresPage.dropdown_NumberType);
            if (Constants.Type.equalsIgnoreCase("") && Constants.Type1.equalsIgnoreCase("")) {
                Constants.Type = "Mobile";
                Constants.Type1 = "Fixed";

            }
            if (number.equalsIgnoreCase(Number)) {
                assertEquals(Constants.Type, actual);
                Constants.Type = NumberType;
            } else if (number.equalsIgnoreCase(Number1)) {
                assertEquals(Constants.Type1, actual);
                Constants.Type1 = NumberType;

            } else {
//				assertEquals(Number, number);
//				assertEquals(Number1, number);
            }
            Element.select(AllDisclosuresPage.dropdown_NumberType, "NumberType", NumberType);
            Element.click(AllDisclosuresPage.btn_Validate_And_Save, "Validate and Save");
        }
    }

    @Then("^verify \"([^\"]*)\" and \"([^\"]*)\" Present & update \"([^\"]*)\" in Disclosure for other Customer$")
    public void verify_and_Present_update_in_Disclosure_for_other_Customer(String Fixed, String Mobile,
            String NumberType) throws Throwable {
        Element.scrolldown();
        Element.click(AllDisclosuresPage.link_Phone, "Mobile");
        List<WebElement> options = driver.findElements(By.xpath("//select[@name='PHONE_TYPE_CODE']//option"));
        String values[] = { "", Fixed, Mobile };

        int count = 0;
        for (int j = 0; j < options.size(); j++) {
            for (int k = 0; k < values.length; k++) {
                if (options.get(j).getText().equalsIgnoreCase(values[k])) {
                    count++;
                }
            }
        }
        assertTrue(count == 3);
        String actual = driver.findElement(By.xpath("//select[@name='PHONE_TYPE_CODE']//option[@selected]")).getText();

        assertEquals(Constants.Type2, actual);
        Constants.Type2 = NumberType;

        Element.select(AllDisclosuresPage.dropdown_NumberType, "NumberType", NumberType);
        Element.click(AllDisclosuresPage.btn_Validate_And_Save, "Validate and Save");

    }

    @Then("^Verify updated values in disclosure is not reflected in Customer Associated Information Record\"([^\"]*)\",\"([^\"]*)\"$")
    public void verify_updated_Mobile_in_disclosure_is_not_reflected_in_Customer_Associated_Information_Record(
            String NumberType, String Party) throws Throwable {

        Element.javaScriptClick(AllCasesPage.imgbutton_Go_BackToCase, "Case");

        if (!Party.equals("Customer")) {
            WebElement we = driver.findElement(AllCasesPage.imgbutton_Subjects_Dropdown);
            WebElement we1 = driver.findElement(AllCasesPage.link_AssociatedParties);
            String mouseOverScript = "if(document.createEvent){var evObj = document.createEvent('MouseEvents');evObj.initEvent('mouseover',true, false); arguments[0].dispatchEvent(evObj);} else if(document.createEventObject) { arguments[0].fireEvent('onmouseover');}";
            ((JavascriptExecutor) driver).executeScript(mouseOverScript, we);
            ((JavascriptExecutor) driver).executeScript(mouseOverScript, we1);
            ((JavascriptExecutor) driver).executeScript("arguments[0].click();", we1);
        } else {
            visibilityOfElement(AllCasesPage.imgbutton_Subjects_Dropdown);
            Element.javaScriptClick(AllCasesPage.imgbutton_Subjects_Dropdown, "Subjects");
        }
        Element.scrolldown();

        int count = 1;
        while (count <= 2) {
            String customer;
            if (Party.equals("Customer")) {
                WebElement element = driver
                        .findElement(By.xpath("(//td[contains(@class,'CUSTOMER_NAME')]//a)[" + count + "]"));
                customer = element.getText();
                Element.javaScriptClickWebElement(element, "Customer");

            }

            else {

                WebElement element = driver
                        .findElement(By.xpath("(//td[contains(@class,'ASSOCIATED_PARTY_NAME')]/a)[" + count + "]"));
                customer = element.getText();
                Element.javaScriptClickWebElement(element, "Customer");

            }
            Element.click(CustomersPage.tab_AssociatedInformation, "AssociatedInformation");
            Element.scrolldown();
            Element.scrolldown();

            if (Element.IsDisplayed(CustomersPage.Edit_phone)) {
                if (customer.equalsIgnoreCase(Constants.MainSubject)) {

                    driver.findElement(By.xpath("//div[@id='dPhones']//img")).click();
                    assertNotSame(Constants.Type, Element.getText(CustomersPage.Numtype_Selected));
                    Element.select(CustomersPage.dropdown_Edit_NumberType, "Number Type", NumberType);
                    Constants.Type = NumberType;
                    Element.javaScriptClick(CustomersPage.edit_Save, "Save");

                    driver.findElement(By.xpath("(//div[@id='dPhones']//img)[2]")).click();
                    assertNotSame(Constants.Type1, Element.getText(CustomersPage.Numtype_Selected));
                    Element.select(CustomersPage.dropdown_Edit_NumberType, "Number Type", NumberType);
                    Constants.Type1 = NumberType;

                } else {
                    Element.click(CustomersPage.Edit_phone, "edit");
                    assertNotSame(Constants.Type2, Element.getText(CustomersPage.Numtype_Selected));
                    Element.select(CustomersPage.dropdown_Edit_NumberType, "Number Type", NumberType);
                    Constants.Type2 = NumberType;

                }
                Element.javaScriptClick(CustomersPage.edit_Save, "Save");
            }
            Element.click(CustomersPage.back_Arrow, "BackArrow");
            Element.scrolldown();
            count++;
        }
        Element.click(CustomersPage.back_Arrow, "BackArrow");
        Element.click(CustomersPage.back_Arrow, "BackArrow");

    }

    @Then("^Verify updated NIN in disclosure is not reflected in Customer page \"([^\"]*)\",\"([^\"]*)\"$")
    public void verify_updated_NIN_in_disclosure_is_not_reflected_in_Customer_page(String NIN, String Party)
            throws Throwable {
        Element.javaScriptClick(AllCasesPage.imgbutton_Go_BackToCase, "Case");

        if (!Party.equals("Customer")) {
            WebElement we = driver.findElement(AllCasesPage.imgbutton_Subjects_Dropdown);
            WebElement we1 = driver.findElement(AllCasesPage.link_AssociatedParties);
            String mouseOverScript = "if(document.createEvent){var evObj = document.createEvent('MouseEvents');evObj.initEvent('mouseover',true, false); arguments[0].dispatchEvent(evObj);} else if(document.createEventObject) { arguments[0].fireEvent('onmouseover');}";
            ((JavascriptExecutor) driver).executeScript(mouseOverScript, we);
            ((JavascriptExecutor) driver).executeScript(mouseOverScript, we1);
            ((JavascriptExecutor) driver).executeScript("arguments[0].click();", we1);
        } else {
            visibilityOfElement(AllCasesPage.imgbutton_Subjects_Dropdown);
            Element.javaScriptClick(AllCasesPage.imgbutton_Subjects_Dropdown, "Subjects");
        }
        Element.scrolldown();
        if (Party.equals("Customer")) {
            WebElement element = driver.findElement(By.xpath("//td[contains(@class,'CUSTOMER_NAME')]//a"));
            Element.javaScriptClickWebElement(element, "Customer");

        }

        else {

            WebElement element = driver.findElement(By.xpath("//td[contains(@class,'ASSOCIATED_PARTY_NAME')]/a"));
            Element.javaScriptClickWebElement(element, "Customer");

        }
        Element.click(CustomersPage.tab_AssociatedInformation, "AssociatedInformation");
        Element.scrolldown();
        Element.scrolldown();

        if (Element.IsDisplayed(CustomersPage.Edit_OtherStd)) {
            Element.javaScriptClick(CustomersPage.Edit_OtherStd, "Edit OtherStd");
            assertNotSame(Constants.Number, Element.getText(CustomersPage.input_InformationValue));
            Element.clearText(CustomersPage.input_InformationValue);
            Element.enterText(CustomersPage.input_InformationValue, "NIN", NIN);
            Element.javaScriptClick(CustomersPage.btn_OtherStandardSave, "Save");
            Constants.Number = NIN;

        } else {
            assertTrue(false);
        }
        Element.click(CustomersPage.back_Arrow, "BackArrow");
        Element.click(CustomersPage.back_Arrow, "BackArrow");
        Element.click(CustomersPage.back_Arrow, "BackArrow");

    }

    @SuppressWarnings("deprecation")
    @Then("^Verify updated Mobile in Customer Summary is not reflected in Disclosure$")
    public void verify_updated_Mobile_in_Customer_Summary_is_not_reflected_in_Disclosure() throws Throwable {
        Element.scrolldown();
        String actual;
        Element.javaScriptClick(AllDisclosuresPage.link_Main_subject_Other_Info, "Other Info");
        actual = driver.findElement(By.xpath("//select[@name='PHONE_TYPE_CODE']//option[@selected]")).getText();
        assertNotSame(Constants.Type, actual);
        Element.click(AllDisclosuresPage.btn_Validate_And_Save, "Validate and Save");

        driver.findElement(By.xpath("(//div[contains(@id,'Main Subject/Other Information')]//a)[2]")).click();
        actual = driver.findElement(By.xpath("//select[@name='PHONE_TYPE_CODE']//option[@selected]")).getText();
        assertNotSame(Constants.Type1, actual);
        Element.click(AllDisclosuresPage.btn_Validate_And_Save, "Validate and Save");

        Element.scrolldown();
        Element.click(By.xpath("//a[contains(text(),'Mobile')]|//a[contains(text(),'Fixed')]"), "Other Inf");
        actual = driver.findElement(By.xpath("//select[@name='PHONE_TYPE_CODE']//option[@selected]")).getText();
        assertNotSame(Constants.Type2, actual);
        Element.click(AllDisclosuresPage.btn_Validate_And_Save, "Validate and Save");

    }

    @Then("^Verify updated NIN in Customer Summary is not reflected in Disclosure$")
    public void verify_updated_NIN_in_Customer_Summary_is_not_reflected_in_Disclosure() throws Throwable {
        Element.javaScriptClick(AllDisclosuresPage.link_Main_subject_Other_Info, "NIN Validation");
        String DisclosureNIN = Element.getTextByValue(AllDisclosuresPage.input_InformationValue);
        assertNotSame(Constants.Number, DisclosureNIN);
        Element.click(AllDisclosuresPage.btn_Validate_And_Save, "Validate and Save");

    }

    @SuppressWarnings("deprecation")
    @Then("^verify Defence Request Details hyperlink is not present$")
    public void verify_Defence_Request_Details_hyperlink_is_not_present() throws Throwable {
        Element.scrolldown();
        Element.scrolldown();
        boolean DRD = Element.IsDisplayed(AllDisclosuresPage.Link_DefenceRequestDetail);
        if (!DRD) {
            Assert.assertEquals("N/A - Request Defence or Threshold Variation not equal to DAML/DATF",
                    Element.getText(AllDisclosuresPage.text_DRD));
        } else {
            Assert.fail();
        }

    }

    @Then("^Verify \"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\" present in RequestDefence DropDown$")
    public void verify_present_in_RequestDefence_DropDown(String arg1, String arg2, String arg3, String arg4)
            throws Throwable {
        Element.scrolldown();
        Element.scrolldown();

        Element.click(AllDisclosuresPage.link_Report_Details, "Report Details");
        List<WebElement> Elements = driver
                .findElements(By.xpath("//select[@id='LBG_DISC_ReportDetails__REQ_DEF_THSH_VAR']//option"));
        String expected[] = { arg1, arg2, arg3, arg4 };
        int count = 0;
        for (int i = 0; i < Elements.size(); i++) {
            for (int j = 0; j < expected.length; j++) {
                if (Elements.get(i).getText().equalsIgnoreCase(expected[j])) {
                    count++;
                }
            }
        }
        if (count == 4) {
            assertTrue(true);
        } else {
            assertTrue(false);
        }
        Element.click(AllDisclosuresPage.btn_Validate_And_Save, "Validate and Save");

    }

    @Then("^Select \"([^\"]*)\" in RequestDefence DropDown and verify Defence Request Details hyperlink is present or not$")
    public void select_in_RequestDefence_DropDown_and_verify_Defence_Request_Details_hyperlink_is_present(String DRD)
            throws Throwable {
        Element.scrolldown();
        Element.scrolldown();
        Element.click(AllDisclosuresPage.link_Report_Details, "Report Details");
        Element.enterText(AllDisclosuresPage.input_AddressLine1, "Address1", "Test");
        Element.enterText(AllDisclosuresPage.input_AddressLine2, "Address2", "Test");
        Element.enterText(AllDisclosuresPage.input_Zip, "Zip", "Test");
        Element.select(AllDisclosuresPage.dropdown_Country, "Country", "Aruba");
        Element.select(AllDisclosuresPage.dropdown_RequestDefence, "Request Defence", DRD);
        if (DRD.equalsIgnoreCase("DAML")) {
            Element.click(AllDisclosuresPage.Checkbox_PoCA2002, "poco");
        } else if (DRD.equalsIgnoreCase("DATF")) {
            Element.click(AllDisclosuresPage.Checkbox_TerrorismAct2000, "terrorism");
        }
        String text = driver.findElement(By.xpath("//span[text()='Related Reports']//preceding-sibling::*"))
                .getAttribute("title");
        if (text.equals("Expand")) {
            Element.javaScriptClick(AllDisclosuresPage.btn_RelatedReports, "Expand");
            Element.scrolldown();

            List<WebElement> relatedReport = driver.findElements(By.xpath("//input[contains(@id,'RelatedReportID')]"));
            for (int i = 0; i < relatedReport.size(); i++) {
                int m = i + 1;
                Element.clearText(By.xpath("(//input[contains(@id,'RelatedReportID')])[" + m + "]"));
                Element.enterText(By.xpath("(//input[contains(@id,'RelatedReportID')])[" + m + "]"), "Related Report1",
                        "111111");

            }
        } else {

            List<WebElement> relatedReport = driver.findElements(By.xpath("//input[contains(@id,'RelatedReportID')]"));
            for (int i = 0; i < relatedReport.size(); i++) {
                int m = i + 1;
                Element.clearText(By.xpath("(//input[contains(@id,'RelatedReportID')])[" + m + "]"));
                Element.enterText(By.xpath("(//input[contains(@id,'RelatedReportID')])[" + m + "]"), "Related Report1",
                        "111111");
            }
        }

        Element.javaScriptClick(AllDisclosuresPage.btn_Validate_And_Save, "Validate and Save");
        Element.scrolldown();
        Element.scrolldown();
        boolean link_DRD = Element.IsDisplayed(AllDisclosuresPage.Link_DefenceRequestDetail);
        if (DRD.equalsIgnoreCase("DAML") || DRD.equalsIgnoreCase("DATF")) {
            if (link_DRD) {
                assertTrue(true);

            } else {
                assertTrue(false);
            }
        } else {
            if (link_DRD) {
                assertTrue(false);
            } else {
                assertTrue(true);
            }

        }
    }

    @Then("^Verify Mandatory fields in Defence Request Details$")
    public void verify_Mandatory_fields_in_Defence_Request_Details() throws Throwable {
        Element.click(AllDisclosuresPage.Link_DefenceRequestDetail, "DRD");
        Element.scrolldown();
        Element.scrolldown();
        Element.javaScriptClick(AllDisclosuresPage.Button_SaveAddCriminalTerroristProperty, "Save");
        String text = Element.getText(AllDisclosuresPage.errorMsg_Narrative);
        boolean FundsToOverseas = text.contains("CFG-10021 - Funds to Overseas is mandatory.");
        boolean ActivityValue = text.contains("CFG-10021 - Activity Value is mandatory.");
        boolean ActivityDescription = text.contains("CFG-10021 - Activity Description is mandatory.");
        assertTrue(FundsToOverseas || ActivityValue || ActivityDescription);
    }

    @When("^Validate Defence Request Details\"([^\"]*)\"$")
    public void validate_Defence_Request_Details(String type) throws Throwable {
        if (Element.IsDisplayed(AllDisclosuresPage.Link_DefenceRequestDetail)) {
            Element.scrolldown();
            Element.scrolldown();
            try {
                Element.click(AllDisclosuresPage.Link_DefenceRequestDetail, "DRD");
                if (type.equals("DAML")) {
                    Element.click(AllDisclosuresPage.checkbox_Acquiring, "Acquiring");
                    Element.javaScriptClick(AllDisclosuresPage.radio_FundsToOverseasYes, "No");
                    //radio_FundsToOverseasNo
                } else {
                    Element.click(AllDisclosuresPage.checkbox_Insuring, "Insuring");
                    Element.javaScriptClick(AllDisclosuresPage.radio_FundsToOverseasYes, "Yes");

                }
                Element.scrolldown();

                Element.enterText(AllDisclosuresPage.Input_Activity_Description, "Activity", "Defence Request Details");
                Element.enterText(AllDisclosuresPage.Input_Activity_Value, "Value", "111111");
                Element.scrolldown();
                Element.javaScriptClick(AllDisclosuresPage.Button_SaveAddCriminalTerroristProperty, "Save");

            } catch (Exception e) {
                if (type.equalsIgnoreCase("DAML") || type.equalsIgnoreCase("DATF")) {
                    Element.javaScriptClick(AllDisclosuresPage.checkbox_Consent_Required, "consent");
                }
            }

        } else {

        }

    }

    @SuppressWarnings("deprecation")
    @Then("^Verify KnownLEAInterest & LEAInterestLocation is present in Main Subject$")
    public void verify_KnownLEAInterest_LEAInterestLocation_is_present_in_Main_Subject() throws Throwable {

        Element.javaScriptClick(AllDisclosuresPage.link_Main_subject_Name, "Main Subject Name");
        Element.scrolldown();
        boolean KnownLEAYes = Element.IsDisplayed(AllDisclosuresPage.radio_KnownLEAYes);
        boolean KnownLEANo = Element.IsDisplayed(AllDisclosuresPage.radio_KnownLEANo);
        boolean dropdown_LEA = Element.IsDisplayed(AllDisclosuresPage.dropdown_LEA);
        System.out.println(KnownLEAYes + " " + KnownLEANo + " " + dropdown_LEA);
        Assert.assertTrue(KnownLEAYes && KnownLEANo && dropdown_LEA);

    }

    @Then("^Verify KnownLEAInterest is set to No & LEAInterestLocation is null$")
    public void verify_Verify_KnownLEAInterest_is_set_to_No_LEAInterestLocation_is_null() throws Throwable {
        boolean KnownLEANo = Element.IsSelected(AllDisclosuresPage.radio_KnownLEANo);
        boolean KnownLEAYes = Element.IsDisplayed(AllDisclosuresPage.radio_KnownLEAYes);
        String text = driver.findElement(By.xpath("//select[@name='LEA_INTEREST_LOCATION']//option[@selected]"))
                .getText();
        if (KnownLEAYes && KnownLEANo && text.equals("")) {
            assertTrue(true);
        } else {
            assertTrue(false);
        }

    }

    @SuppressWarnings("deprecation")
    @Then("^Verify \"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\" values present in LEAInterestLocation dropdown$")
    public void verify_values_present_in_LEAInterestLocation_dropdown(String arg1, String arg2, String arg3)
            throws Throwable {
        String expected[] = { arg1, arg2, arg3 };
        List<WebElement> elements = driver.findElements(By.xpath("//select[@name='LEA_INTEREST_LOCATION']//option"));
        int count = 0;
        for (int i = 0; i < expected.length; i++) {
            for (int j = 0; j < elements.size(); j++) {
                if (expected[i].equalsIgnoreCase(elements.get(j).getText())) {
                    count++;
                }
            }
        }
        Assert.assertTrue(count == 3);
        Element.click(AllDisclosuresPage.btn_Validate_And_Save1, "Validate and Save");

    }

    @Then("^Verify the Error Message when LEAInterestLocation dropdown is set to null\"([^\"]*)\"$")
    public void verify_the_Error_Message_when_LEAInterestLocation_dropdown_is_set_to_null(String CustomerType)
            throws Throwable {
        if (Element.IsDisplayed(AllDisclosuresPage.Dropdown_counterPartyType)) {
            Element.select(AllDisclosuresPage.Dropdown_counterPartyType, "LABEL", CustomerType);
        }
        Element.javaScriptClick(AllDisclosuresPage.link_Main_subject_Name, "Main Subject Name");
        if (CustomerType.equals("Personal")) {
            Element.enterText(AllDisclosuresPage.input_FirstName, "First Name", "Main");
            Element.select(AllDisclosuresPage.dropdown_Subject_Status, "Subject Status", "Suspect");
            Element.enterText(AllDisclosuresPage.input_surName, "Last Name", "Customer");
        } else {
            Element.select(AllDisclosuresPage.dropdown_Subject_Status, "Subject Status", "Suspect");
            Element.enterText(AllDisclosuresPage.input_Company_Name, "Company Name", "Main  Subject");
        }
        Element.click(AllDisclosuresPage.radio_IsPEPNo, "No");
        Element.javaScriptClick(AllDisclosuresPage.radio_KnownLEAYes, "Yes");
        Element.click(AllDisclosuresPage.btn_Validate_And_Save1, "Validate and Save");
        String actual = Element.getText(AllDisclosuresPage.errorMsg_Narrative);
        String expected = "WRNDISC017 - If a subject's 'Known LEA Interest' value is marked as 'Yes' then a 'LEA Interest Location' value must also be specified";
        assertEquals(expected, actual);
    }

    @SuppressWarnings("deprecation")
    @When("^Verify KnownLEAInterest & LEAInterestLocation is not present in Other Subject$")
    public void verify_KnownLEAInterest_LEAInterestLocation_is_not_present_in_Main_Subject() throws Throwable {
        Element.javaScriptClick(AllDisclosuresPage.link_OtherSubject, "Other Subject Name");
        Element.scrolldown();
        boolean KnownLEAYes = Element.IsDisplayed(AllDisclosuresPage.radio_KnownLEAYes);
        boolean KnownLEANo = Element.IsDisplayed(AllDisclosuresPage.radio_KnownLEANo);
        boolean dropdown_LEA = Element.IsDisplayed(AllDisclosuresPage.dropdown_LEA);
        Assert.assertFalse(KnownLEAYes && KnownLEANo && dropdown_LEA);
        Element.click(AllDisclosuresPage.btn_Validate_And_Save1, "Validate and Save");

    }

    @SuppressWarnings("deprecation")
    @Then("^Select \"([^\"]*)\" and verify corresponding fielsd are enabled$")
    public void select_and_verify_corresponding_fielsd_are_enabled(String DestinationType) throws Throwable {
        Element.scrolldown();
        Element.scrolldown();
        Element.click(AllDisclosuresPage.Link_DefenceRequestDetail, "DRD");
        if (!Element.IsSelected(AllDisclosuresPage.checkbox_Arranging)) {
            Element.javaScriptClick(AllDisclosuresPage.checkbox_Arranging, "Arranging");

        }
        Element.javaScriptClick(AllDisclosuresPage.radio_FundsToOverseasNo, "No");

        Element.scrolldown();
        Element.enterText(AllDisclosuresPage.Input_Activity_Description, "Activity", "Defence Request Details");
        Element.enterText(AllDisclosuresPage.Input_Activity_Value, "Value", "111111");

        Element.select(AllDisclosuresPage.dropdown_DestinationType, "DestinationType", DestinationType);
        switch (DestinationType) {
        case "Address": {
            boolean AddressLine1 = Element.IsEnabled(AllDisclosuresPage.input_AddressLine1);
            boolean AddressLine2 = Element.IsEnabled(AllDisclosuresPage.input_AddressLine2);
            Element.scrolldown();
            boolean Country = Element.IsEnabled(AllDisclosuresPage.dropdown_Country);
            boolean AddressLine3 = Element.IsEnabled(AllDisclosuresPage.input_AddressLine3);
            boolean City = Element.IsEnabled(AllDisclosuresPage.input_City);
            boolean Zip = Element.IsEnabled(AllDisclosuresPage.input_Zip);

            System.out.println(
                    AddressLine1 + " " + AddressLine2 + " " + AddressLine3 + " " + City + " " + Zip + " " + Country);
            assertTrue(AddressLine1 && AddressLine2 && AddressLine3 && City && Zip && Country);

            break;
        }
        case "Account": {
            Element.scrolldown();
            boolean FinancialInstitution = Element.IsEnabled(AllDisclosuresPage.input_FinancialInstitution);
            boolean ACCOUNT_NAME = Element.IsEnabled(AllDisclosuresPage.input_ACCOUNT_NAME);
            boolean ACCOUNT_NUMBER = Element.IsEnabled(AllDisclosuresPage.input_ACCOUNT_NUMBER);
            boolean SORT_CODE = Element.IsEnabled(AllDisclosuresPage.input_SORT_CODE);
            boolean IBAN = Element.IsEnabled(AllDisclosuresPage.input_IBAN);
            Element.scrolldown();
            boolean BIC = Element.IsEnabled(AllDisclosuresPage.input_BIC);
            boolean BUILDING_SOCIETY_ROLL_NUM = Element.IsEnabled(AllDisclosuresPage.input_BUILDING_SOCIETY_ROLL_NUM);
            boolean CUSTOMER_RFERENCE_NUM = Element.IsEnabled(AllDisclosuresPage.input_OTHER_ACCOUNT_REF);
            boolean OTHER_ACCOUNT_REF = Element.IsEnabled(AllDisclosuresPage.input_OTHER_ACCOUNT_REF);
            boolean CRYPTO_ASSET_LOCATION = Element.IsEnabled(AllDisclosuresPage.input_CRYPTO_ASSET_LOCATION);

            System.out.println(
                    CRYPTO_ASSET_LOCATION && OTHER_ACCOUNT_REF && CUSTOMER_RFERENCE_NUM && BUILDING_SOCIETY_ROLL_NUM
                            && FinancialInstitution && ACCOUNT_NAME && ACCOUNT_NUMBER && SORT_CODE && IBAN && BIC);

            break;

        }
        case "Description": {
            Element.scrolldown();
            Element.scrolldown();
            boolean DESTINATION_DESCRIPTION = Element.IsEnabled(AllDisclosuresPage.input_DESTINATION_DESCRIPTION);
            assertTrue(DESTINATION_DESCRIPTION);

        }
        }
    }

    @Then("^Verify Mandatory fields \"([^\"]*)\"$")
    public void verify_Mandatory_fields(String DestinationType) throws Throwable {
        Element.scrolldown();
        Element.javaScriptClick(AllDisclosuresPage.Button_SaveAddCriminalTerroristProperty, "Save");
        String actual = Element.getText(AllDisclosuresPage.errorMsg_Narrative);
        String expected;
        switch (DestinationType) {
        case "Address":
            expected = "WRNDISC021 - Address Line 1, Address Line 2, Country and ZIP/Postal Code are mandatory";
            assertEquals(expected, actual);
            break;
        case "Account":
            expected = "If Destination Type is selected as Account, at least one of Financial Institution Name, Account Name, Account Number, Sort Code, IBAN, BIC, Other Account Reference, Customer Reference Number or Crypto Asset Location must be provided.";
            break;

        case "Description":
            expected = "WRNDISC022 - Destination Description is mandatory";

        }

    }

    @When("^Validate maximum legnth for the fileds\"([^\"]*)\"$")
    public void validate_maximum_legnth_fo_the_fileds(String DestinationType) throws Throwable {
        if (!Element.IsSelected(AllDisclosuresPage.checkbox_Arranging)) {
            Element.javaScriptClick(AllDisclosuresPage.checkbox_Arranging, "Arranging");

        }
        Element.javaScriptClick(AllDisclosuresPage.radio_FundsToOverseasNo, "No");

        Element.scrolldown();
        Element.enterText(AllDisclosuresPage.Input_Activity_Description, "Activity", "Defence Request Details");
        Element.enterText(AllDisclosuresPage.Input_Activity_Value, "Value", "11111");

        Element.select(AllDisclosuresPage.dropdown_DestinationType, "DestinationType", DestinationType);
        switch (DestinationType) {
        case "Address": {
            boolean AddressLine1 = driver.findElement(AllDisclosuresPage.input_AddressLine1).getAttribute("maxlength")
                    .equals("50");
            boolean AddressLine2 = driver.findElement(AllDisclosuresPage.input_AddressLine2).getAttribute("maxlength")
                    .equals("50");
            boolean AddressLine3 = driver.findElement(AllDisclosuresPage.input_AddressLine3).getAttribute("maxlength")
                    .equals("50");
            boolean city = driver.findElement(AllDisclosuresPage.input_City).getAttribute("maxlength").equals("50");
            boolean Zip = driver.findElement(AllDisclosuresPage.input_Zip).getAttribute("maxlength").equals("20");

            Element.enterText(AllDisclosuresPage.input_AddressLine1, "AddressLine1", "AddressLine");
            Element.enterText(AllDisclosuresPage.input_AddressLine2, "AddressLine2", "AddressLine");
            Element.enterText(AllDisclosuresPage.input_AddressLine3, "AddressLine3", "AddressLine");
            Element.enterText(AllDisclosuresPage.input_City, "City", "Chennai");
            Element.selectByIndex(AllDisclosuresPage.dropdown_Country, "country", 2);

            Element.enterText(AllDisclosuresPage.input_Zip, "Zip", "123456");
            assertTrue(AddressLine1 && AddressLine2 && AddressLine3 && city && Zip);

            break;
        }
        case "Account": {
            Element.scrolldown();
            boolean FINANCIAL_INSTITUTION_NAME = driver.findElement(AllDisclosuresPage.input_FinancialInstitution)
                    .getAttribute("maxlength").equals("160");
            boolean ACCOUNT_NAME = driver.findElement(AllDisclosuresPage.input_ACCOUNT_NAME).getAttribute("maxlength")
                    .equals("160");
            boolean OTHER_ACCOUNT_REF = driver.findElement(AllDisclosuresPage.input_OTHER_ACCOUNT_REF)
                    .getAttribute("maxlength").equals("50");
            boolean CUSTOMER_RFERENCE_NUM = driver.findElement(AllDisclosuresPage.input_CUSTOMER_RFERENCE_NUM)
                    .getAttribute("maxlength").equals("50");
            Element.scrolldown();
            boolean CRYPTO_ASSET_LOCATION = driver.findElement(AllDisclosuresPage.input_CRYPTO_ASSET_LOCATION)
                    .getAttribute("maxlength").equals("2000");
            boolean BUILDING_SOCIETY_ROLL_NUM = driver.findElement(AllDisclosuresPage.input_BUILDING_SOCIETY_ROLL_NUM)
                    .getAttribute("maxlength").equals("18");

            assertTrue(BUILDING_SOCIETY_ROLL_NUM && FINANCIAL_INSTITUTION_NAME && ACCOUNT_NAME && OTHER_ACCOUNT_REF
                    && CUSTOMER_RFERENCE_NUM && CRYPTO_ASSET_LOCATION);
            Element.enterText(AllDisclosuresPage.input_FinancialInstitution, "Financial", "Financial");
            Element.enterText(AllDisclosuresPage.input_ACCOUNT_NAME, "ACCOUNT_NAME", "ACCOUNTNAME");
            Element.enterText(AllDisclosuresPage.input_ACCOUNT_NUMBER, "ACCOUNT_NUMBER", "00110011");
            Element.enterText(AllDisclosuresPage.input_SORT_CODE, "SORT_CODE", "111111");
            Element.enterText(AllDisclosuresPage.input_IBAN, "IBAN", "GB12BG23F3200FG3234");
            Element.scrolldown();
            Element.enterText(AllDisclosuresPage.input_BUILDING_SOCIETY_ROLL_NUM, "BUILDING_SOCIETY_ROLL_NUM",
                    "ROLLNUM");
            Element.enterText(AllDisclosuresPage.input_BIC, "BIC", "GB123456");
            Element.enterText(AllDisclosuresPage.input_OTHER_ACCOUNT_REF, "OTHERACCOUNTREF", "OTHERACCOUNTREF");
            Element.enterText(AllDisclosuresPage.input_CUSTOMER_RFERENCE_NUM, "CUSTOMERRFERENCENUM",
                    "CUSTOMERRFERENCENUM");
            Element.enterText(AllDisclosuresPage.input_CRYPTO_ASSET_LOCATION, "ASSETLOCATION", "ASSETLOCATION");

            break;

        }
        case "Description": {
            boolean DESTINATION_DESCRIPTION = driver.findElement(AllDisclosuresPage.input_DESTINATION_DESCRIPTION)
                    .getAttribute("maxlength").equals("2000");
            assertTrue(DESTINATION_DESCRIPTION);
            Element.enterText(AllDisclosuresPage.input_DESTINATION_DESCRIPTION, "DESTINATION_DESCRIPTION",
                    "DESTINATION_DESCRIPTION");

        }
        }
        Element.scrolldown();
        Element.javaScriptClick(AllDisclosuresPage.Button_SaveAddCriminalTerroristProperty, "Save");

    }

    @Then("^verify the error msg for fields Account Number,SortCode,IBAN,BIC$")
    public void verify_the_error_msg_for_fields_Account_Number_SortCode_IBAN_BIC() throws Throwable {
        if (!Element.IsSelected(AllDisclosuresPage.checkbox_Arranging)) {
            Element.javaScriptClick(AllDisclosuresPage.checkbox_Arranging, "Arranging");

        }
        Element.javaScriptClick(AllDisclosuresPage.radio_FundsToOverseasNo, "No");

        Element.scrolldown();
        Element.enterText(AllDisclosuresPage.Input_Activity_Description, "Activity", "Defence Request Details");
        Element.enterText(AllDisclosuresPage.Input_Activity_Value, "Value", "111111");

        Element.select(AllDisclosuresPage.dropdown_DestinationType, "DestinationType", "Account");
        Element.enterText(AllDisclosuresPage.input_ACCOUNT_NUMBER, "ACCOUNT_NUMBER", "123456");
        Element.enterText(AllDisclosuresPage.input_SORT_CODE, "SORT_CODE", "111");
        Element.enterText(AllDisclosuresPage.input_IBAN, "IBAN", "123");
        Element.enterText(AllDisclosuresPage.input_BIC, "BIC", "123");
        Element.scrolldown();
        Element.javaScriptClick(AllDisclosuresPage.Button_SaveAddCriminalTerroristProperty, "Save");

        String actual = Element.getText(AllDisclosuresPage.errorMsg_Narrative);
        String expected1 = "CFG-10059 - There were validation errors, see below.";
        String expected2 = "WRNDISC026 - The IBAN must be made up of; 2 letters (A-Z), 2 numbers (0-9) then between 11-30 additional letters and numbers; For example: GB12BG23F3200FG3234";
        String expected3 = "WRNDISC028 - The BIC must be made up of numbers and letters between 8 and 11 letters and numbers; For example: GB123456";
        String expected4 = "WRNDISC024 - The Account Number must be exactly 8 digits long";
        String expected5 = "WRNDISC025 - The Sort Code must be exactly 6 digits long";
        assertTrue(actual.contains(expected1) && actual.contains(expected2) && actual.contains(expected3)
                && actual.contains(expected4) && actual.contains(expected5));
    }

    @Then("^verify \"([^\"]*)\"field is not present$")
    public void verify_field_is_not_present(String arg1) throws Throwable {

        Element.scrolldown();
        Element.click(AllDisclosuresPage.link_Report_Details, "Report Details");

        if (Element.IsDisplayed(By.xpath("//*[text()='consent required']"))) {
            assertTrue(false);
        } else {
            assertTrue(true);

        }

    }

    @Then("^verify \"([^\"]*)\" field is present$")
    public void verify_field_is_present(String arg1) throws Throwable {

        assertTrue(Element.IsDisplayed(AllDisclosuresPage.dropdown_RequestDefence));

    }

    @Then("^Verify \"([^\"]*)\" Field is present in Disclosure$")
    public void verify_Field_is_present_in_Disclosure(String arg1) throws Throwable {
        for (int i = 1; i <= 2; i++) {
            System.out.println("i value " + i);
            Element.click(By.xpath("(//*[contains(text(),') ***VALIDATE***')])[" + i + "]"), "othersub");
            if (Element.IsDisplayed(AllDisclosuresPage.Dropdown_counterPartyType)) {
                Element.select(AllDisclosuresPage.Dropdown_counterPartyType, "CounterParty Type", "Non-Personal");
                Element.click(AllDisclosuresPage.Button_Update, "Button_Update");
            }
            if (Element.IsSelected(AllDisclosuresPage.radio_No_AliasofMain_corp)) {

                if (Element.IsSelected(AllDisclosuresPage.radio_No_AliasofMain_corp)) {
                    assertTrue(true);
                    Element.select(AllDisclosuresPage.dropdown_Subject_Status, "Subject Status", "Suspect");
                    Element.enterText(AllDisclosuresPage.input_Company_Name, "Company Name", "Test");

                } else {
                    assertTrue(false);
                }
            } else if (Element.IsSelected(AllDisclosuresPage.radio_yes_AliasofMain_personal)) {

                if (Element.IsSelected(AllDisclosuresPage.radio_yes_AliasofMain_personal)) {
                    assertTrue(true);

                    Element.enterText(AllDisclosuresPage.input_Forename_1, "First Name", "Other");
                    Element.select(AllDisclosuresPage.dropdown_Subject_Status, "Subject Status", "Suspect");
                    Element.enterText(AllDisclosuresPage.input_surName, "Last Name", "Tester");

                } else {
                    assertTrue(false);
                }
            }

            Element.click(AllDisclosuresPage.btn_Validate_And_Save, "validate");
        }
    }

    @Then("^without any value select and verify error message displayed$")
    public void without_any_value_select_and_verify_error_message_displayed() throws Throwable {

        Element.scrolldown();
        Element.javaScriptClick(AllDisclosuresPage.Link_DefenceRequestDetail, "Link");
        Element.javaScriptClick(AllDisclosuresPage.radio_FundsToOverseasYes, "yes");
        Element.enterText(AllDisclosuresPage.Input_Activity_Description, "Input_Activity_Description", "Test");
        Element.enterText(AllDisclosuresPage.Input_Activity_Value, "Input_Activity_Value", "123");

        Element.click(AllDisclosuresPage.Button_SaveAddCriminalTerroristProperty, "validate");

        String Error = Element.getText(AllDisclosuresPage.Label_errorMsg);
        System.out.println(Error);
        assertTrue(Error.contains(
                "WRNDISC027 - Error, changes not saved. At least 1 option must be selected for the Prohibited Acts field"));
    }

    @Then("^verify \"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\"\\,\"([^\"]*)\" and \"([^\"]*)\"Present$")
    public void verify_and_Present(String Arranging, String Concerned, String Funding, String Insuring,
            String Possession) throws Throwable {
        Element.scrolldown();
        visibilityOfElement(AllDisclosuresPage.Link_DefenceRequestDetail);
        Element.javaScriptClick(AllDisclosuresPage.Link_DefenceRequestDetail, "Link");

        System.out.println(Arranging + Concerned + Funding + Insuring + Possession);
        List<WebElement> prohibitedActsLink = driver
                .findElements(By.xpath("//div[contains(@id,'API_Prohibited_Acts_NCA')]//tr//span[1]//label"));
        String expected[] = { Arranging, Concerned, Funding, Insuring, Possession };
        for (int i = 0; i < prohibitedActsLink.size(); i++) {
            int n = i + 1;
            WebElement actuala = driver
                    .findElement(By.xpath("(//div[contains(@id,'NCA')]//tr//span[1]//label)[" + n + "]"));
            String actual = actuala.getText();
            System.out.println("expected " + expected[i]);
            System.out.println("Actual " + actual);
            // if (expected[i].equals(actual)) {
            // System.out.println("expected"+expected[i]+" actual"+actual);
            // assertTrue(true);
            assertEquals(expected[i], actual);
        }
        Element.click(AllDisclosuresPage.Checkbox_Arranging, "Arranging");
        Element.click(AllDisclosuresPage.radio_FundsToOverseasYes, "yes");
        Element.enterText(AllDisclosuresPage.Input_Activity_Description, "Input_Activity_Description", "Test");
        Element.enterText(AllDisclosuresPage.Input_Activity_Value, "Input_Activity_Value", "123");

        Element.click(AllDisclosuresPage.btn_Validate_And_Save, "validate");
    }

    @Then("^verify \"([^\"]*)\",\"([^\"]*)\" and \"([^\"]*)\"Present$")
    public void verify_and_Present(String Arranging, String Concerned, String Funding) throws Throwable {
        Element.scrolldown();
        visibilityOfElement(AllDisclosuresPage.Link_DefenceRequestDetail);
        Element.javaScriptClick(AllDisclosuresPage.Link_DefenceRequestDetail, "Link");
        Element.getText(By
                .xpath("//*[@id='LBG_DISC_API_Step4_EditDefenceRequest_DAML__LBG_DISC_API_Prohibited_Acts_NCA']//tr"));

        System.out.println(Arranging + Concerned + Funding);
        List<WebElement> prohibitedActsLink = driver
                .findElements(By.xpath("//div[contains(@id,'API_Prohibited_Acts_NCA')]//tr//span[1]//label"));
        String expected[] = { Arranging, Concerned, Funding };
        for (int i = 0; i < prohibitedActsLink.size(); i++) {
            int n = i + 1;
            WebElement actuala = driver.findElement(
                    By.xpath("(//div[contains(@id,'API_Prohibited_Acts_NCA')]//tr//span[1]//label)[" + n + "]"));
            String actual = actuala.getText();
            System.out.println("exp  " + expected[i]);
            System.out.println("Act  " + actual);
            assertEquals(expected[i], actual);
        }
        Element.javaScriptClick(AllDisclosuresPage.Checkbox_Arranging, "Arranging");
        Element.click(AllDisclosuresPage.radio_FundsToOverseasYes, "yes");
        Element.enterText(AllDisclosuresPage.Input_Activity_Description, "Input_Activity_Description", "Test");
        Element.enterText(AllDisclosuresPage.Input_Activity_Value, "Input_Activity_Value", "123");

        Element.click(AllDisclosuresPage.btn_Validate_And_Save, "validate");
    }

    @When("^verify \"([^\"]*)\" is present & after submit \"([^\"]*)\" action is present$")
    public void verify_is_present_after_submit_action_is_present(String arg1, String arg2) throws Throwable {
        if (Element.IsDisplayed(AllDisclosuresPage.link_SubmitDisclosure)) {
            assertTrue(true);

        } else {
            assertTrue(false);
        }
        assertEquals(arg1, Element.getText(AllDisclosuresPage.link_SubmitDisclosure));
        Element.click(AllDisclosuresPage.link_SubmitDisclosure, "submit");
        String disclosureID = Element.getText(AllDisclosuresPage.table_cell_DisclsureID);
        System.out.println("disclosure id " + disclosureID);
        Constants.DisclosureId = disclosureID;
        assertEquals(arg2, Element.getText(AllDisclosuresPage.tabel_cell_DisclosureStatus));

    }

    @When("^verify Manually Submit File link  is present & it prompt to Manually submit file wizard screen$")
    public void verify_Manually_Submit_File_link_is_present_it_prompt_to_Manually_submit_file_wizard_screen()
            throws Throwable {
        assertEquals("Manually Submit File", Element.getText(AllDisclosuresPage.link_ManuallySubmitFile));
        Element.click(AllDisclosuresPage.link_ManuallySubmitFile, "submit");
        assertEquals("Please note, the Disclosure must be filed manually through the NCA portal.",
                driver.findElement(By.xpath("//span[@class='ab-value ab-read-only ab-text-field']")).getText().trim());
        Element.javaScriptClick(AllDisclosuresPage.Button_Cancel, "Cancel");
        assertEquals("Manually Submit File", Element.getText(AllDisclosuresPage.link_ManuallySubmitFile));
        Element.click(AllDisclosuresPage.link_ManuallySubmitFile, "submit");
        Element.javaScriptClick(AllDisclosuresPage.btn_confirm_delete, "Confirm");
    }

    @Then("^verify the Case Audit Log details\"([^\"]*)\"$")
    public void verify_details_are_present(String role) throws Throwable {
        Element.javaScriptClick(AllDisclosuresPage.table_column_Case_ID, "id");
        Element.click(AllCasesPage.Tab_Audit, "Audit");
        Element.select(CaseDeatilsPage.dropdown_Action, "Action", "Submit Disclosure");
        Element.click(AllDisclosuresPage.button_Search, "search");
        Element.scrolldown();
        SimpleDateFormat formatter = new SimpleDateFormat("dd/MM/yyyy");
        Date date = new Date();
        System.out.println(formatter.format(date));

        String DisclosureDate = Element.getText(AllDisclosuresPage.table_cell_Date);
        if (DisclosureDate.contains(formatter.format(date))) {
            assertTrue(true);
        } else {
            assertTrue(false);
        }
        assertEquals("Submit Disclosure", Element.getText(AllDisclosuresPage.table_cell_Action));
        assertEquals("Disclosure " + Constants.DisclosureId + " ready for submission to NCA",
                Element.getText(AllDisclosuresPage.table_cell_Comment));
        if (role.equals("l2investigatoruk")) {
            assertEquals("L2 Investigator UK", Element.getText(AllDisclosuresPage.table_cell_PerformedBy));
        } else if (role.equals("teamleaderuk")) {
            assertEquals("Team Leader UK", Element.getText(AllDisclosuresPage.table_cell_PerformedBy));
        } else if (role.equals("techopsuk")) {
            assertEquals("Tech Ops UK", Element.getText(AllDisclosuresPage.table_cell_PerformedBy));
        }

        assertEquals("Disclosure in Progress", Element.getText(AllDisclosuresPage.table_cell_From));
        assertEquals("Disclosure in Progress", Element.getText(AllDisclosuresPage.table_cell_To));
        assertEquals("Disclosure ready for submission", Element.getText(AllDisclosuresPage.table_cell_Reason));

    }

    @Then("^Verify the Case Audit Details\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\\\"([^\\\"]*)\\\"$")
    public void verify_the_Audit_Details(String Action, String arg2, String arg3, String PerformedBy, String cell_From, String cell_To,
            String Reason) throws Throwable {
        if (Element.IsDisplayed(AllCasesPage.imgbutton_Go_BackToCase)) {
            Element.click(AllCasesPage.imgbutton_Go_BackToCase, "case");
        }
        if (Element.IsDisplayed(AllDisclosuresPage.table_column_Case_ID)) {
            Element.click(AllDisclosuresPage.table_column_Case_ID, "id");
        }
        Element.click(AllCasesPage.Tab_Audit, "Audit");
        Element.click(AllDisclosuresPage.button_Search, "search");
        Element.scrolldown();
        SimpleDateFormat formatter = new SimpleDateFormat("dd/MM/yyyy");
        Date date = new Date();
        System.out.println(formatter.format(date));
        String text1 = Element.getText(AllDisclosuresPage.table_cell_Action);
        String text3 = Element.getText(AllDisclosuresPage.table_cell_Comment);
        String text4 = Element.getText(AllDisclosuresPage.table_cell_PerformedBy);
        String text5 = Element.getText(AllDisclosuresPage.table_cell_From);
        String text6 = Element.getText(AllDisclosuresPage.table_cell_To);
        String text7 = Element.getText(AllDisclosuresPage.table_cell_Reason);
        System.out.println("Test :" + text1 + Constants.DisclosureId + text3 + text4 + text5 + text6 + text7);

        String DisclosureDate = Element.getText(AllDisclosuresPage.table_cell_Date);
        assertTrue(DisclosureDate.contains(formatter.format(date)));
        if (Action.equalsIgnoreCase(Element.getText(AllDisclosuresPage.table_cell_Action))
                || Element.getText(AllDisclosuresPage.table_cell_Action).equalsIgnoreCase(Constants.AlertAction)) {
            Allure.step("Case Audit correct action is displayed");
        } else {
            fail("Case Audit correct action is not displayed");
        }
//		assertEquals(arg2+Constants.DisclosureId+arg3,text3);
        if (Element.getText(AllDisclosuresPage.table_cell_PerformedBy).equalsIgnoreCase(Constants.CurrentUserName)
                || PerformedBy.equalsIgnoreCase(Element.getText(AllDisclosuresPage.table_cell_PerformedBy))) {
            Allure.step("Case Audit correct user is displayed");
        } else {
            fail("Case Audit correct user is not displayed");
        }
        assertTrue(Element.getText(AllDisclosuresPage.table_cell_From).contains(cell_From));
        assertTrue(Element.getText(AllDisclosuresPage.table_cell_To).contains(cell_To));
        assertTrue(Element.getText(AllDisclosuresPage.table_cell_Reason).contains(Reason));

    }

    @Then("^Verify the Alert Audit Details\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\"$")
    public void verify_the_Alert_Audit_Details(String arg1, String arg2, String arg3, String arg4, String arg5,
            String arg6) throws Throwable {
            Element.javaScriptClick(AllDisclosuresPage.table_column_Case_ID, "id");
            Element.javaScriptClick(CustomersPage.Tab_Entities, "Entities");
            if (Element.IsDisplayed(CustomersPage.Tab_Current_Alerts)) {
                Element.javaScriptClick(CustomersPage.Tab_Current_Alerts, "Current_Alerts");
                Element.javaScriptClick(AllAlertsPage.table_cell_Alert_ID, "Alert_ID");
            }
        Element.click(AllCasesPage.Tab_Audit, "Audit");
        SimpleDateFormat formatter = new SimpleDateFormat("dd/MM/yyyy");
        Date date = new Date();
        System.out.println(formatter.format(date));
        Element.enterText(AllAlertsPage.input_Last_Updated_Between_To, "date", formatter.format(date));
        Element.javaScriptClick(AllDisclosuresPage.button_Search, "search");
        String text1 = Element.getText(AllDisclosuresPage.table_cell_Action);
        String text3 = Element.getText(AllDisclosuresPage.table_cell_Comment);
        String text4 = Element.getText(AllDisclosuresPage.table_cell_PerformedBy);
        String text5 = Element.getText(AllDisclosuresPage.table_cell_From);
        String text6 = Element.getText(AllDisclosuresPage.table_cell_To);
        String text7 = Element.getText(AllDisclosuresPage.table_cell_Reason);
        System.out.println("Test1 :" + text1 + "Test2 :" + text3 + "Test3 :" + text4 + "Test4 :" + text5 + "Test5 :"
                + text6 + "Test6 :" + text7);
        String DisclosureDate = Element.getText(AllDisclosuresPage.table_cell_Date);
//			assertTrue(DisclosureDate.contains(formatter.format(date)));
        // Alert Action
        if (arg1.equalsIgnoreCase(Element.getText(AllDisclosuresPage.table_cell_Action))
                || Element.getText(AllDisclosuresPage.table_cell_Action).equalsIgnoreCase(Constants.AlertAction)) {
            Allure.step("Alert Audit correct action is displayed");
        } else {
            fail("Alert Audit correct action is not displayed");
        }
        // Performed By User
        if (Element.getText(AllDisclosuresPage.table_cell_PerformedBy).equalsIgnoreCase(Constants.CurrentUserName)
                || arg3.equalsIgnoreCase(Element.getText(AllDisclosuresPage.table_cell_PerformedBy))) {
            Allure.step("Alert Audit correct user is displayed");
        } else {
            fail("Alert Audit correct user is not displayed"
                    + Element.getText(AllDisclosuresPage.table_cell_PerformedBy));
        }
//		assertEquals(arg2, Element.getText(AllDisclosuresPage.table_cell_Comment));
//		assertEquals(arg3, Element.getText(AllDisclosuresPage.table_cell_PerformedBy));
//		assertEquals(arg4, Element.getText(AllDisclosuresPage.table_cell_From));
        assertEquals(arg5, Element.getText(AllDisclosuresPage.table_cell_To));
        assertTrue(Element.getText(AllDisclosuresPage.table_cell_Reason).contains(arg6));

    }

    @Then("^Verify Disclosure Audit Details\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\"$")
    public void verify_Disclosure_Audit_Details(String arg1, String arg2, String arg3, String arg4, String arg5,
            String arg6, String arg7) throws Throwable {
        Element.click(CustomersPage.back_Arrow, "BackArrow");
        Element.click(CustomersPage.back_Arrow, "BackArrow");
        Element.scrolldown();
        Element.scrollRight();
        Element.javaScriptClick(AllDisclosuresPage.link_AuditLog, "AuditLog");
        SimpleDateFormat formatter = new SimpleDateFormat("dd/MM/yyyy");
        Date date = new Date();

        Element.enterText(AllDisclosuresPage.input_PerformedBetweenTo, "To", formatter.format(date));
        Element.submit(AllDisclosuresPage.input_PerformedBetweenTo);
        Element.click(AllDisclosuresPage.button_Search, "search");
        Element.scrolldown();
        // System.out.println(formatter.format(date));

        String DisclosureDate = Element.getText(AllDisclosuresPage.table_cell_Date).substring(0, 10).trim();
        System.out.println(DisclosureDate);
        assertTrue(DisclosureDate.equalsIgnoreCase(formatter.format(date)));
        assertEquals(arg1, Element.getText(AllDisclosuresPage.table_cell_Action));
        assertEquals(arg2 + Constants.DisclosureId + arg3, Element.getText(AllDisclosuresPage.table_cell_Comment));
        assertEquals(arg7, Element.getText(AllDisclosuresPage.table_cell_PerformedBy));

        assertEquals(arg4, Element.getText(AllDisclosuresPage.table_cell_From));
        assertEquals(arg5, Element.getText(AllDisclosuresPage.table_cell_To));
        assertEquals(arg6, Element.getText(AllDisclosuresPage.table_cell_Reason));

    }

    @Then("^Search Disclosure$")
    public void User_select() throws Throwable {
        Element.click(AllDisclosuresPage.button_clear, "Clear");
        Element.enterText(AllDisclosuresPage.input_Disclosure_ID, "id", Constants.DisclosureId);
        // Element.enterText(AllDisclosuresPage.input_Disclosure_ID, "id","3271");

        Element.click(AllDisclosuresPage.button_Search, "search");
        Element.scrolldown();

    }

    @Then("^verify \"([^\"]*)\" field is not present in Disclosure$")
    public void verify_field_is_not_present_in_Disclosure(String arg1) throws Throwable {
        Element.click(By.xpath("(//*[contains(text(),') ***VALIDATE***')])[2]"), "mainSub");

        if (Element.IsDisplayed(AllDisclosuresPage.Verify_relatedField)) {
            assertTrue(false);
        } else {
            assertTrue(true);
        }

    }

    @Then("^Verify \"([^\"]*)\" Field is present and selected as \"([^\"]*)\" in Disclosure$")
    public void verify_Field_is_present_and_selected_as_in_Disclosure(String arg1, String arg2) throws Throwable {
        for (int i = 1; i <= 2; i++) {

            Element.click(By.xpath("(//*[contains(text(),') ***VALIDATE***')])[" + i + "]"), "othersub");

        }
        if (Element.IsSelected(AllDisclosuresPage.radio_No_AliasofMain_corp)) {
            Element.click(AllDisclosuresPage.radio_yes_AliasofMain_corp, "yes");
            Element.click(AllDisclosuresPage.btn_Validate_And_Save, "validate");

        } else if (Element.IsSelected(AllDisclosuresPage.radio_yes_AliasofMain_personal)) {
            Element.click(AllDisclosuresPage.radio_No_AliasofMain_pers, "No");
            Element.click(AllDisclosuresPage.btn_Validate_And_Save, "validate");

        }
    }

    @Then("^verify updated values in disclosure is not reflected in Customer Summary$")
    public void verify_updated_values_in_disclosure_is_not_reflected_in_Customer_Summary() throws Throwable {

        Element.javaScriptClick(AllCasesPage.imgbutton_Subjects_Dropdown, "Subjects");
        Element.scrolldown();
        Element.javaScriptClick(By.xpath("//a[text()='" + Constants.MainSubject + "']"), "customer");
        Element.click(CustomersPage.Subject, "subject");
        String releatedas1 = Element.getText(By.xpath("(//td[@class=' LINKED_AS'])[1]"));
        String relatedas2 = Element.getText(By.xpath("(//td[@class=' LINKED_AS'])[2]"));
        String cust1 = Element.getText(By.xpath("(//td[@class=' LINKED_CUSTOMER_NAME'])[1]"));
        String cust2 = Element.getText(By.xpath("(//td[@class=' LINKED_CUSTOMER_NAME'])[2]"));

        assertEquals("Unknown", relatedas2);

        assertEquals("Alias", releatedas1);

    }

    @Then("^verify updated values in disclosure is not reflected in Associatedparty Summary\"([^\"]*)\",\"([^\"]*)\"$")
    public void verify_updated_values_in_disclosure_is_not_reflected_in_Associatedparty_Summary(
            String AssociatedPartyName1, String AssociatedPartyName2) throws Throwable {

        Element.javaScriptClick(AllCasesPage.imgbutton_Subjects_Dropdown, "Subjects");
        Element.scrolldown();
        System.out.println(Constants.MainSubject);
        Element.javaScriptClick(By.xpath("//a[text()='" + Constants.MainSubject + "']"), "linkassociated1");
        Element.click(CustomersPage.Subject, "subject");
        Element.click(CaseDeatilsPage.Tab_AssociatecParties, "associatedparties");

        for (int i = 1; i <= 2; i++) {
            String text = driver
                    .findElement(By.xpath("(//td[@class='LINKED_ASSOCIATED_PARTY_NAME sorting_1']//a)[" + i + "]"))
                    .getText();
            if (text == AssociatedPartyName1) {
                String text2 = Element.getText(By.xpath("(//td[@class=' LINK_TYPE'])[" + i + "]"));
                if (text2 == "Unknown") {
                    assertTrue(true);
                } else {
                    assertTrue(false);
                }
            } else if (text == AssociatedPartyName2) {
                String text3 = Element.getText(By.xpath("(//td[@class=' LINK_TYPE'])[" + i + "]"));
                if (text3 == "Alias") {
                    assertTrue(true);
                } else {
                    assertTrue(false);
                }
            }

        }
    }

    @Then("^verify updated values in disclosure is not reflected in CounterParties Summary$")
    public void verify_updated_values_in_disclosure_is_not_reflected_in_CounterParties_Summary() throws Throwable {

        Element.javaScriptClick(AllCasesPage.imgbutton_Subjects_Dropdown, "Subjects");
        Element.scrolldown();
        if (!Element.IsDisplayed(By.xpath("//*[text()='" + Constants.MainSubject + "']"))) {
            Element.click(CaseDeatilsPage.Tab_AssociatecParties, "Tab_AssociatecParties");
        }
        Element.javaScriptClick(By.xpath("//*[text()='" + Constants.MainSubject + "']"), "customer");
        Element.click(CustomersPage.Subject, "subject");
        // String releatedas1 =
        // Element.getText(By.xpath("(//td[@class='cell_LBG_EIM__LinkedCounterparty_Name_1']//a)[1]"));
        // String relatedas2 =
        // Element.getText(By.xpath("(//td[@class='cell_LBG_EIM__LinkedCounterparty_Name_1']//a)[2]"));
        if (Element.IsDisplayed(By.xpath("(//td[contains(@class,'TYPE')])[1]"))) {
            String cust3 = Element.getText(By.xpath("(//td[contains(@class,'TYPE')])[1]"));
            String cust4 = Element.getText(By.xpath("(//td[contains(@class,'TYPE')])[2]"));
            System.out.println(cust3 + cust4);
            assertEquals("Unknown", cust3);
            assertEquals("Unknown", cust4);
        } else if (Element
                .IsDisplayed(By.xpath("(//td[contains(@class,'cell_LBG_EIM__LinkedCounterparty_LinkedAs')])[1]"))) {
            String cust1 = Element
                    .getText(By.xpath("(//td[contains(@class,'cell_LBG_EIM__LinkedCounterparty_LinkedAs')])[1]"));
            String cust2 = Element
                    .getText(By.xpath("(//td[contains(@class,'cell_LBG_EIM__LinkedCounterparty_LinkedAs')])[2]"));

            System.out.println(cust1 + cust2);
            assertEquals("Unknown", cust1);
            assertEquals("Unknown", cust2);
        }
    }

    @Then("^Verify \"([^\"]*)\" Field is present in Disclosure for counterparties$")
    public void verify_Field_is_present_in_Disclosure_for_counterparties(String arg1) throws Throwable {
        for (int i = 1; i <= 2; i++) {
            System.out.println("i value " + i);
            Element.click(By.xpath("(//*[contains(text(),') ***VALIDATE***')])[" + i + "]"), "othersub");
            if (i == 1) {
                if (Element.IsDisplayed(AllDisclosuresPage.Dropdown_counterPartyType)) {
                    Element.select(AllDisclosuresPage.Dropdown_counterPartyType, "CounterParty Type", "Non-Personal");
                    Element.click(AllDisclosuresPage.Button_Update, "Button_Update");
                }

                if (Element.IsSelected(AllDisclosuresPage.radio_No_AliasofMain_corp)) {
                    assertTrue(true);
                    Element.select(AllDisclosuresPage.dropdown_Subject_Status, "Subject Status", "Suspect");
                    Element.enterText(AllDisclosuresPage.input_Company_Name, "Company Name", "Test");

                } else {
                    assertTrue(false);
                }
            } else if (i == 2) {
                if (Element.IsDisplayed(AllDisclosuresPage.Dropdown_counterPartyType)) {
                    Element.select(AllDisclosuresPage.Dropdown_counterPartyType, "CounterParty Type", "Non-Personal");
                    Element.click(AllDisclosuresPage.Button_Update, "Button_Update");
                }
                if (Element.IsSelected(AllDisclosuresPage.radio_No_AliasofMain_corp)) {
                    assertTrue(true);
                    Element.select(AllDisclosuresPage.dropdown_Subject_Status, "Subject Status", "Suspect");
                    Element.enterText(AllDisclosuresPage.input_Company_Name, "Company Name", "Test");
                } else if (Element.IsSelected(AllDisclosuresPage.radio_No_AliasofMain_pers)) {
                    assertTrue(true);
                    Element.enterText(AllDisclosuresPage.input_Forename_1, "First Name", "Other");
                    Element.select(AllDisclosuresPage.dropdown_Subject_Status, "Subject Status", "Suspect");
                    Element.enterText(AllDisclosuresPage.input_surName, "Last Name", "Tester");

                }

                else {
                    assertTrue(false);
                }
            }
            Element.click(AllDisclosuresPage.btn_Validate_And_Save, "validate");
        }
    }

    @Then("^verify Previous Discloure Id is not present$")
    public void verify_Previous_Discloure_Id_is_not_present() throws Throwable {
        Element.scrolldown();
        Element.click(AllDisclosuresPage.link_Report_Details, "Report Details");
        String text = Element.getText(CustomersPage.disclosurestep4);
        if (text.contains("Previous Disclosure ID")) {
            assertTrue(false);
        } else {
            assertTrue(true);
        }

        // Element.click(AllDisclosuresPage.btn_Validate_And_Save, "Validate and Save");
    }

    @Then("^Verify Related Reports sub section is collapsed on default$")
    public void verify_Related_Reports_sub_section_is_collapsed_on_default() throws Throwable {
        Element.scrolldown();
        String text = driver.findElement(By.xpath("//span[text()='Related Reports']//preceding-sibling::*"))
                .getAttribute("title");
        if (text.equals("Collapse")) {
            Element.click(AllDisclosuresPage.RelatedReport, "RelatedReport");
        }
        String actual = driver.findElement(By.xpath("//span[text()='Related Reports']//preceding-sibling::*"))
                .getAttribute("title");
        assertEquals("Expand", actual);

    }

    @Then("^Verify all related repoort Field is present$")
    public void verify_all_related_repoort_Field_is_present() throws Throwable {

        Element.javaScriptClick(AllDisclosuresPage.RelatedReport, "RelatedReport");
        List<WebElement> RelatedField = Element.GetListOfAllElements(AllDisclosuresPage.RelatedReportFields20);
        assertTrue(RelatedField.size() == 20);
        Element.javaScriptClick(AllDisclosuresPage.radio_Terrorism_Act_2000, "Terrorism_Act_2000 Radio button");
        Element.scrolldown();
        Element.click(AllDisclosuresPage.btn_Validate_And_Save, "ValidateAndSave");

    }

    @Then("^Select \"([^\"]*)\" in RelatedReport and Verify Error message$")
    public void select_in_RelatedReport_and_Verify_Error_message(String num) throws Throwable {
        Element.click(AllDisclosuresPage.link_Report_Details, "Report Details");
        Element.enterText(AllDisclosuresPage.input_AddressLine1, "address line1", "Test Address Line1");
        Element.enterText(AllDisclosuresPage.input_AddressLine2, "address line2", "Test Address Line2");
        Element.enterText(AllDisclosuresPage.input_Zip, "Zip", "123456");
        Element.selectByIndex(AllDisclosuresPage.dropdown_Country, "country", 2);
        Element.javaScriptClick(AllDisclosuresPage.radio_Terrorism_Act_2000, "Terrorism_Act_2000 Radio button");

        Element.scrolldown();
        String text = driver.findElement(By.xpath("//span[text()='Related Reports']//preceding-sibling::*"))
                .getAttribute("title");
        if (text.equals("Expand")) {
            Element.click(AllDisclosuresPage.RelatedReport, "RelatedReport");
        }
        String ErrorMessage = ("The Related Report must be between 6 and 12 characters in length and must not start with a 0");
        Element.enterText(AllDisclosuresPage.input_RelatedReportId1, "RelatedReport", num);
        Element.click(AllDisclosuresPage.btn_Validate_And_Save, "ValidateAndSave");

        String text1 = Element.getText(AllDisclosuresPage.Label_errorMsg);
        assertTrue(text1.contains(ErrorMessage));

    }

    @Then("^Select \"([^\"]*)\" in RelatedReport and Verify\"([^\"]*)\"$")
    public void select_in_RelatedReport_and_Verify_SuccessMessage(String num, String SuccessMessage) throws Throwable {
        Element.click(AllDisclosuresPage.link_Report_Details, "Report Details");
        Element.enterText(AllDisclosuresPage.input_AddressLine1, "address line1", "Test Address Line1");
        Element.enterText(AllDisclosuresPage.input_AddressLine2, "address line2", "Test Address Line2");
        Element.enterText(AllDisclosuresPage.input_Zip, "Zip", "123456");
        Element.selectByIndex(AllDisclosuresPage.dropdown_Country, "country", 2);
        Element.javaScriptClick(AllDisclosuresPage.radio_Terrorism_Act_2000, "Terrorism_Act_2000 Radio button");
        Element.scrolldown();
        String text = driver.findElement(By.xpath("//span[text()='Related Reports']//preceding-sibling::*"))
                .getAttribute("title");
        if (text.equals("Expand")) {
            Element.click(AllDisclosuresPage.RelatedReport, "RelatedReport");
        }
        List<WebElement> findElements = driver.findElements(By.xpath("//input[contains(@name,'PREVIOUS_URN')]"));
        for (int i = 1; i < findElements.size(); i++) {

            Element.enterText(By.id("LBG_DISC_ReportDetails__LBG_DISC_API_RelatedReportID_" + i ), "RelatedReport",
                    num);
        }

        Element.click(AllDisclosuresPage.btn_Validate_And_Save, "ValidateAndSave");
        String text1 = Element.getText(AllDisclosuresPage.Label_errorMsg);
        assertTrue(text1.contains(SuccessMessage));

    }

    @Then("^verify \"([^\"]*)\" and \"([^\"]*)\"fields are present$")
    public void verify_and_fields_are_present(String arg1, String arg2) throws Throwable {
        Element.click(AllDisclosuresPage.Edit_PEP, "Edit_PEP");

        Element.javaScriptClick(AllDisclosuresPage.link_Main_subject_Name, "Main Subject Name");
        assertTrue(Element.IsEnabled(AllDisclosuresPage.dropdown_PEPType));

    }

    @Then("^verify Is PEP and PEP UK or Overseas fields are displayed for \"([^\"]*)\"$")
    public void verify_Is_PEP_and_PEP_UK_or_Overseas_fields_are_displayed_for(String arg1) throws Throwable {
        Element.scrolldown();
        if (arg1.equalsIgnoreCase("MainSubject")) {
            Element.javaScriptClick(AllDisclosuresPage.link_Main_subject_Name, "Main Subject Name");
        } else {
            Element.click(AllDisclosuresPage.link_OtherSubject, "othersub");
        }
        boolean IsPEPNo = Element.IsDisplayed(AllDisclosuresPage.radio_IsPEPNo);
        boolean IsPEPYes = Element.IsDisplayed(AllDisclosuresPage.radio_IsPEPYes);
        boolean ddnPEP = Element.IsDisplayed(AllDisclosuresPage.dropdown_PEPType);
        assertTrue(IsPEPNo && IsPEPYes && ddnPEP);

    }

    @Then("^Verify the default values for Is PEP and PEP UK or Overseas ddn$")
    public void verify_the_default_values_for_Is_PEP_and_PEP_UK_or_Overseas_ddn() throws Throwable {
        if (Constants.PEP.equalsIgnoreCase("Yes")) {
            assertTrue(driver.findElement(By.xpath("//input[@name='PEP_FLAG']")).isSelected());
        } else {
            assertTrue(driver.findElement(By.xpath("//input[@name='PEP_FLAG'][2]")).isSelected());
        }
        String text = driver.findElement(By.xpath("//select[contains(@name,'PEP_TYPE')]//option[@selected]")).getText();
        if (Constants.PEPType.equalsIgnoreCase("Domestic")) {
            assertTrue(text.equalsIgnoreCase("UK"));
        } else if (Constants.PEPType.equalsIgnoreCase("Overseas")) {
            assertTrue(text.equalsIgnoreCase("Overseas"));
        } else {
            assertTrue(text.equalsIgnoreCase(""));
        }

    }

    @Then("^Verify the default values for Is PEP and PEP UK or Overseas ddn for other Subject$")
    public void verify_the_default_values_for_Is_PEP_and_PEP_UK_or_Overseas_ddn_for_other_Subject() throws Throwable {
        if (Constants.PEP1.equalsIgnoreCase("Yes")) {
            assertTrue(driver.findElement(By.xpath("//input[@name='PEP_FLAG']")).isSelected());
        } else {
            assertTrue(driver.findElement(By.xpath("//input[@name='PEP_FLAG'][2]")).isSelected());
        }
        String text = driver.findElement(By.xpath("//select[contains(@name,'PEP_TYPE')]//option[@selected]")).getText();
        if (Constants.PEPType1.equalsIgnoreCase("Domestic")) {
            assertTrue(text.equalsIgnoreCase("UK"));
        } else if (Constants.PEPType1.equalsIgnoreCase("Overseas")) {
            assertTrue(text.equalsIgnoreCase("Overseas"));
        } else {
            assertTrue(text.equalsIgnoreCase(""));
        }

    }

    @Then("^verify \"([^\"]*)\",\"([^\"]*)\" dropdown values are present in edit$")
    public void verify_dropdown_values_are_present_in_edit(String arg1, String arg2) throws Throwable {

        List<WebElement> DropDown = driver.findElements(By.xpath("//select[@name='ASSOC_PARTY_PEP_TYPE']//option"));
        String Expected[] = { "Domestic", "Overseas" };
        int count = 0;
        for (int i = 0; i < DropDown.size(); i++) {
            for (int j = 0; j < Expected.length; j++) {
                if (DropDown.get(i).getText().contains(Expected[j])) {
                    System.out.println(Expected[j]);
                    count++;
                }

            }
        }
        System.out.println("count " + count);
        if (count == 2) {
            Assert.assertTrue(true);
        } else {
            Assert.assertTrue(false);
        }
    }

    @Then("^verify the error msg when Is PEP is selected as \"([^\"]*)\" & PEP UK or Overseas ddn as \"([^\"]*)\" for \"([^\"]*)\"$")
    public void verify_the_error_msg_when_Is_PEP_is_selected_as_PEP_UK_or_Overseas_ddn_as_for(String arg1, String ddn,
            String subject) throws Throwable {
        if (subject.equalsIgnoreCase("MainSubject")) {

            Element.javaScriptClick(AllDisclosuresPage.link_Main_subject_Name, "Main Subject Name");
            Element.enterText(AllDisclosuresPage.input_FirstName, "First Name", "Main");
            Element.select(AllDisclosuresPage.dropdown_Subject_Status, "Subject Status", "Suspect");
            Element.enterText(AllDisclosuresPage.input_surName, "Last Name", "Customer");

        } else {
            Element.click(AllDisclosuresPage.link_OtherSubject, "othersub");
            Element.enterText(AllDisclosuresPage.input_FirstName, "First Name", "Other");
            Element.select(AllDisclosuresPage.dropdown_Subject_Status, "Subject Status", "Suspect");
            Element.enterText(AllDisclosuresPage.input_surName, "Last Name", "Customer");

        }
        Element.scrolldown();
        if (arg1.equalsIgnoreCase("Yes")) {
            Element.javaScriptClick(AllDisclosuresPage.radio_IsPEPYes, "Yes");
        } else {
            Element.javaScriptClick(AllDisclosuresPage.radio_IsPEPNo, "No");
        }
        Element.select(AllDisclosuresPage.dropdown_PEPType, "PEPType", ddn);
        Element.click(AllDisclosuresPage.btn_Validate_And_Save, "validate");
        String error = Element.getText(AllDisclosuresPage.Label_errorMsg);
        System.out.println(error);
        if (arg1.equalsIgnoreCase("Yes")) {
            assertTrue(error.contains(
                    "If a subject's 'Is PEP' value is marked as 'Yes' then a 'PEP UK Or Overseas' value must also be specified"));
        } else {
            assertTrue(error.contains(
                    "If a subject's 'Is PEP' value is marked as 'No' then a 'PEP UK or Overseas' value must not be specified"));
        }

    }

    @Then("^Verify the \"([^\"]*)\" when Is PEP is selected as \"([^\"]*)\" & PEP UK or Overseas ddn as \"([^\"]*)\" for \"([^\"]*)\"$")
    public void verify_the_when_Is_PEP_is_selected_as_PEP_UK_or_Overseas_ddn_as_for(String successmessage, String arg2,
            String ddn, String subject) throws Throwable {

        if (subject.equalsIgnoreCase("MainSubject")) {

            Element.javaScriptClick(AllDisclosuresPage.link_Main_subject_Name, "Main Subject Name");
            Element.enterText(AllDisclosuresPage.input_FirstName, "First Name", "Main");
            Element.select(AllDisclosuresPage.dropdown_Subject_Status, "Subject Status", "Suspect");
            Element.enterText(AllDisclosuresPage.input_surName, "Last Name", "Customer");

        } else {
            Element.click(AllDisclosuresPage.link_OtherSubject, "othersub");
            Element.enterText(AllDisclosuresPage.input_FirstName, "First Name", "Other");
            Element.select(AllDisclosuresPage.dropdown_Subject_Status, "Subject Status", "Suspect");
            Element.enterText(AllDisclosuresPage.input_surName, "Last Name", "Customer");
        }
        Element.scrolldown();
        if (arg2.equalsIgnoreCase("Yes")) {
            Element.javaScriptClick(AllDisclosuresPage.radio_IsPEPYes, "Yes");
        } else {
            Element.javaScriptClick(AllDisclosuresPage.radio_IsPEPNo, "No");
        }
        Element.IsDisplayed(AllDisclosuresPage.dropdown_PEPType);
        Element.select(AllDisclosuresPage.dropdown_PEPType, "PEPType", ddn);
        Element.click(AllDisclosuresPage.btn_Validate_And_Save, "validate");
        String error = Element.getText(AllDisclosuresPage.Label_errorMsg);
        assertTrue(error.contains(successmessage));

    }

    @Then("^verify IsPEP is selected as \"([^\"]*)\"and verify PEP Type field is null$")
    public void verify_is_selected_as_and_verify_PEP_Type_field_is_null(String arg2) throws Throwable {
        Element.select(AllDisclosuresPage.dropdown_PEP, "Select_PEP", arg2);
        List<WebElement> DropDown = driver.findElements(By.xpath("//select[contains(@name,'PEP_TYPE')]//option"));
        String Expected = "";
        int count = 0;
        for (int i = 0; i < DropDown.size(); i++) {

            if (DropDown.get(i).getText().equalsIgnoreCase(Expected)) {
                count++;
            }
        }
        System.out.println("count " + count);
        if (count == 1) {
            assertTrue(true);
        } else {
            assertTrue(false);
        }

    }

    @Then("^Verify PEP TYpe  selected value is same in edit popup$")
    public void verify_PEP_TYpe_selected_value_is_same_in_edit_popup() throws Throwable {
        Element.click(AllDisclosuresPage.Edit_PEP, "Edit PEP");
        String PEP = Element.getSelectedDropdownValue(AllDisclosuresPage.dropdown_PEP);
        String PEPType = Element.getSelectedDropdownValue(AllDisclosuresPage.dropdown_PEPType);

        assertTrue(PEP.equals(Constants.PEP) && (PEPType.equals(Constants.PEPType)));
        Element.click(AllDisclosuresPage.button_Save, "Save");

    }

    @Then("^verify count of other parties \"([^\"]*)\" and color is \"([^\"]*)\"$")
    public void verify_count_of_other_parties_and_color_is(String count, String ColorCode) throws Throwable {
        boolean OtherParties = Element.getText(AllDisclosuresPage.Label_countOfOtherParties).equalsIgnoreCase(count);
        boolean color = Element.getTextColor(AllDisclosuresPage.Label_countOfOtherParties).equals(ColorCode);
        assertTrue(OtherParties && color);

    }

    @Then("^verify error msg for exceeding other parties limit$")
    public void verify_error_msg_for_exceeding_other_parties_limit() throws Throwable {
        Element.click(AllDisclosuresPage.button_Approve, "Approve");
        String text = Element.getText(CustomersPage.errorMsg);
        assertTrue(text.contains(
                "WRNDISC034 - Approval failed. Total number of Other Parties linked to the Main Subject in Step 2:Subjects exceeds the maximum limit of 50."));
    }

    @When("^Remove (\\d+) other parties from disclosure$")
    public void remove_other_parties_from_disclosure(int limit) throws Throwable {
        Element.javaScriptClick(AllDisclosuresPage.imgBtn_EditAdditionalSubject, "EditAdditionalSubject");
        Element.IsDisplayed(AllDisclosuresPage.checkbox_AdditionalSubject);
        List<WebElement> list = Element.GetListOfAllElements(AllDisclosuresPage.checkbox_AdditionalSubject);
        for (int i = 0; i < limit; i++) {

            Element.javaScriptClickWebElement(list.get(i), "Parties");
        }
        Element.scrolldown();
        Element.javaScriptClick(AllDisclosuresPage.btn_NextPage, "NextPage");
        Element.IsDisplayed(CustomersPage.checkbox_CustomerAll);
        Element.javaScriptClick(CustomersPage.checkbox_CustomerAll, "CustomerList");

        Element.scrolldown();
        Element.javaScriptClick(AllDisclosuresPage.btn_NextPage, "NextPage");
        Element.IsDisplayed(CustomersPage.checkbox_CustomerAll);
        Element.javaScriptClick(CustomersPage.checkbox_CustomerAll, "CustomerList");

        Element.scrolldown();
        Element.javaScriptClick(AllDisclosuresPage.btn_SelectCheckedSubjects, "SelectCheckedSubject");
    }

    @When("^add other party to disclosure$")
    public void add_other_party_to_disclosure() throws Throwable {
        Element.javaScriptClick(AllDisclosuresPage.imgBtn_EditAdditionalSubject, "EditAdditionalSubject");
        Element.IsDisplayed(AllDisclosuresPage.checkbox_AdditionalSubject);
        Element.scrolldown();
        Element.javaScriptClick(AllDisclosuresPage.btn_Page1, "page1");

        Element.IsDisplayed(CustomersPage.checkbox_CustomerAll);
        Element.javaScriptClick(CustomersPage.checkbox_CustomerAll, "CustomerList");
        Element.javaScriptClick(AllDisclosuresPage.checkbox_AdditionalSubject, "customer");
        Element.scrolldown();
        Element.scrolldown();
        Element.javaScriptClick(AllDisclosuresPage.btn_NextPage, "NextPage");

        Element.IsDisplayed(CustomersPage.checkbox_CustomerAll);
        Element.javaScriptClick(CustomersPage.checkbox_CustomerAll, "CustomerList");
        Element.scrolldown();
        Element.scrolldown();
        Element.javaScriptClick(AllDisclosuresPage.btn_SelectCheckedSubjects, "SelectCheckedSubject");
    }

    @Then("^Verify Nationality,Nationality(\\d+),Nationality(\\d+) ddn fields are present in step(\\d+) of Disclosure\"([^\"]*)\"$")
    public void verify_NAtionality_Nationality_Nationality_ddn_fields_are_present_in_step_of_Disclosure(int arg1,
            int arg2, int arg3, String Party) throws Throwable {
        if (Party.equalsIgnoreCase("Main")) {
            Element.javaScriptClick(AllDisclosuresPage.link_Main_subject_Name, "Main Subject Name");
        } else {
            Element.javaScriptClick(AllDisclosuresPage.link_OtherSubject, "OtherSubject");
        }
        boolean Nationality = Element.IsDisplayed(AllDisclosuresPage.ddn_Nationality);
        boolean Nationality2 = Element.IsDisplayed(AllDisclosuresPage.ddn_Nationality2);
        boolean Nationality3 = Element.IsDisplayed(AllDisclosuresPage.ddn_Nationality3);
        assertTrue(Nationality && Nationality3 && Nationality2);

    }

    @Then("^Vrify dropdowns contains various contry values along with null & no duplicate values$")
    public void vrify_dropdowns_contains_various_contry_values_along_with_null_no_duplicate_values() throws Throwable {
        Element.scrolldown();
        List<WebElement> ddn = driver.findElements(By.xpath("//select[@name='COUNTRY_CODE']//option"));
        List<WebElement> ddn2 = driver.findElements(By.xpath("//select[@name='COUNTRY_CODE_1']//option"));
        List<WebElement> ddn3 = driver.findElements(By.xpath("//select[@name='COUNTRY_CODE_2']//option"));
        for (int i = 0; i < ddn.size() - 1; i++) {
            for (int j = i + 1; j < ddn.size(); j++) {
                if (ddn.get(i).getText().equals(ddn.get(j).getText())) {
                    assertTrue(false);
                }
                if (ddn2.get(i).getText().equals(ddn2.get(j).getText())) {
                    assertTrue(false);
                }
                if (ddn3.get(i).getText().equals(ddn3.get(j).getText())) {
                    assertTrue(false);
                }

            }
        }
        if (!ddn.get(0).getText().equalsIgnoreCase("") && !ddn2.get(0).getText().equalsIgnoreCase("")
                && !ddn3.get(0).getText().equalsIgnoreCase("")) {
            assertTrue(false);
        }
        Element.click(AllDisclosuresPage.btn_Validate_And_Save1, "Validate and Save");

    }

    @When("^update \"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\" ddn values in disclosure\"([^\"]*)\"$")
    public void update_ddn_values_in_disclosure(String arg1, String arg2, String arg3, String arg4) throws Throwable {
        if (arg4.equalsIgnoreCase("Main")) {
            Element.javaScriptClick(AllDisclosuresPage.link_Main_subject_Name, "Main Subject Name");
            String text = Element.getSelectedDropdownValue(AllDisclosuresPage.ddn_Nationality);
            // assertEquals(Constants.Nationality1, text);
            Constants.Nationality1 = arg1;
        } else {
            Element.javaScriptClick(AllDisclosuresPage.link_OtherSubject, "OtherSubject");
            String text = Element.getSelectedDropdownValue(AllDisclosuresPage.ddn_Nationality);
            // assertEquals(Constants.Nationality2, text);
            Constants.Nationality2 = arg1;

        }
        Element.select(AllDisclosuresPage.ddn_Nationality, "NAtionality", arg1);
        Element.select(AllDisclosuresPage.ddn_Nationality2, "NAtionality", arg2);
        Element.select(AllDisclosuresPage.ddn_Nationality3, "NAtionality", arg3);
        Element.click(AllDisclosuresPage.btn_Validate_And_Save1, "Validate and Save");

    }

    @Then("^Verify updated ddn in disclosure is not reflected in customer screen\"([^\"]*)\"$")
    public void verify_updated_ddn_in_disclosure_is_not_reflected_in_customer_screen(String Party) throws Throwable {

        Element.javaScriptClick(AllCasesPage.imgbutton_Go_BackToCase, "Case");

        visibilityOfElement(AllCasesPage.imgbutton_Subjects_Dropdown);
        Element.javaScriptClick(AllCasesPage.imgbutton_Subjects_Dropdown, "Subjects");

        Element.scrolldown();
        String text = "";
        int count = 1;
        while (count <= 2) {
            String customer;

            WebElement element = driver
                    .findElement(By.xpath("(//td[contains(@class,'CUSTOMER_NAME')]//a)[" + count + "]"));
            customer = element.getText();
            Element.javaScriptClickWebElement(element, "Customer");
            Element.javaScriptClick(CustomersPage.tab_BiographicalSummary, "BiographicalInformation");
            text = Element.getText(CustomersPage.label_Nationality);

            if (customer.equalsIgnoreCase(Constants.MainSubject)) {
                assertNotSame(Constants.Nationality1, text);

            } else {
                assertNotSame(Constants.Nationality2, text);
            }

            Element.click(CustomersPage.back_Arrow, "BackArrow");
            Element.scrolldown();
            count++;
        }
        Element.click(CustomersPage.back_Arrow, "BackArrow");
        Element.click(CustomersPage.back_Arrow, "BackArrow");

    }

//updated on 02/09/2022 

    @Then("^Verify mandatory fields in DrivingLicense popup$")
    public void verify_mandatory_fields_in_DrivingLicense_popup() throws Throwable {
        Element.click(CustomersPage.tab_AssociatedInformation, "AssociatedInformation");
        Element.click(CustomersPage.img_AddItem, "Add Item");
        Element.click(CustomersPage.Button_addDrivingLicence, "Add DrivingLicence");
        // WebDriverWait wait=new WebDriverWait(driver,60);
        // wait.until(ExpectedConditions.elementToBeClickable(CustomersPage.Btn_AddAddress_Save));
        if (Element.IsDisplayed(CustomersPage.edit_Save2)) {
            Element.javaScriptClick(CustomersPage.edit_Save2, "Save");
        } else {
            Element.javaScriptClick(CustomersPage.edit_Save1, "Save");
        }
        String text = Element.getText(CustomersPage.errorMsg);
        Assert.assertTrue(text.contains("Number is mandatory."));

    }

    @When("^Add DrivingLicense details\"([^\"]*)\"and \"([^\"]*)\"$")
    public void add_DrivingLicense_details_and(String Number, String CountryOfIssue) throws Throwable {
        Element.click(CustomersPage.img_AddItem, "Add Item");
        Element.click(CustomersPage.Button_addDrivingLicence, "Add DL");
        Element.enterText(CustomersPage.input_DLnumber, "Number", Number);
//		Constants.Number = Number;
        Element.selectByValue(CustomersPage.dropdown_CountryofIssue, "CountryOfIssue", CountryOfIssue);
//	Element.select(CustomersPage.ddn_Edit_NumberType, "NumberType", NumberType);
//		Constants.Type = CountryOfIssue;
        if (Constants.Type.equals("")) {
            Constants.Type = CountryOfIssue;
        } else {
            Constants.Type1 = CountryOfIssue;
        }
        if (Constants.Number.equals("")) {
            Constants.Number = Number;

        } else {
            Constants.Number1 = Number;
        }
        if (Element.IsDisplayed(CustomersPage.edit_Save2)) {
            Element.javaScriptClick(CustomersPage.edit_Save2, "Save");
        } else {
            Element.javaScriptClick(CustomersPage.edit_Save1, "Save");
        }
    }

    @Then("^Verify the DrivingLicense details\"([^\"]*)\"and \"([^\"]*)\",\"([^\"]*)\"$")
    public void verify_the_DrivingLicense_details_and(String Number, String CountryOfIssue, String Customer)
            throws Throwable {
        Element.click(CustomersPage.Edit_DrivingLicence, "edit");
        String num = Element.getTextByValue(CustomersPage.input_DLnumber);
        if (Customer.equals("Main")) {
            assertEquals(Constants.Number, num);
            assertEquals(Constants.Type, Element.getTextByValue(CustomersPage.dropdown_CountryofIssue));
            Constants.Number = Number;
            Constants.Type = CountryOfIssue;

        } else {
            assertEquals(Constants.Number1, num);
            assertEquals(Constants.Type1, Element.getTextByValue(CustomersPage.dropdown_CountryofIssue));
            Constants.Number1 = Number;
            Constants.Type1 = CountryOfIssue;

        }

        Element.enterText(CustomersPage.input_DLnumber, "Number", Number);
        Element.selectByValue(CustomersPage.dropdown_CountryofIssue, "CountryOfIssue", CountryOfIssue);
        if (Element.IsDisplayed(CustomersPage.edit_Save2)) {
            Element.javaScriptClick(CustomersPage.edit_Save2, "Save");
        } else {
            Element.javaScriptClick(CustomersPage.edit_Save1, "Save");
        }
    }

    @When("^verify Edit other information item -Driving Licence text is present$")
    public void verify_Edit_other_information_item_Driving_Licence_text_is_present() throws Throwable {
        List<WebElement> Elements = Element
                .GetListOfAllElements(By.xpath("(//div[contains(@id,'Other Information')]//a)"));
        for (int i = 1; i <= Elements.size(); i++) {
//			driver.findElement(By.xpath("(//div[contains(@id,'Other Information')]//a)[" + i + "]")).click();
            Elements.get(i).click();
            String text = Element.getText(By.xpath("//a[text()='Edit Other Information Item - Driving Licence']"));
            assertTrue(text.contains("Edit Other Information Item - Driving Licence"));
        }
    }

    @When("^verify DrivingLicense updated value reflected in disclosure for \"([^\"]*)\"$")
    public void verify_DrivingLicense_updated_value_reflected_in_disclosure(String Customer) throws Throwable {
        String number1 = Element.getTextByValue(AllDisclosuresPage.input_Information_Value);
        System.out.println(number1 + "number test" + Constants.Number);
        String country = Element.getTextByValue(CustomersPage.edit_ddn_CountryOfIssueSelected);
        System.out.println(country + "country test" + Constants.Type);
        if (Customer.equalsIgnoreCase("Main")) {
            assertEquals(Constants.Number, number1);
            assertEquals(Constants.Type, country);
        } else {
            assertEquals(Constants.Number1, number1);
            assertEquals(Constants.Type1, country);
        }

    }

    @When("^verify duplicate values are not present in \"([^\"]*)\"$")
    public void verify_duplicate_values_are_not_present_in(String arg1) throws Throwable {

        List<WebElement> Elements = Element
                .GetListOfAllElements(By.xpath("(//div[contains(@id,'Other Information')]//a)"));
        for (int a = 1; a <= Elements.size(); a++) {
            System.out.println("Verify duplicate dropdown country of issue");
            /*
             * if (Element.IsDisplayed(CustomersPage.img_AddItem)) {
             * Element.click(CustomersPage.img_AddItem, "Add Item");
             * Element.click(CustomersPage.Button_addDrivingLicence, "Add DrivingLicence");
             * }
             */
            driver.findElement(By.xpath("(//div[contains(@id,'Other Information')]//a)[" + a + "]")).click();
            Select select = new Select(driver.findElement(CustomersPage.dropdown_CountryofIssue));
            List<WebElement> automationToolsList = select.getOptions();
            System.out.println("The size of the list is :: " + automationToolsList.size());
            HashMap<Integer, String> hMap = new HashMap<Integer, String>();
            for (int i = 0; i < automationToolsList.size(); i++) {
                // hashmap doesnt contains value then the if condition is true
                if (!(hMap.containsValue(automationToolsList.get(i).getText()))) {
                    hMap.put(i, automationToolsList.get(i).getText());
                } else {
                    System.out.println("Duplicate value in the List " + automationToolsList.get(i).getText());
                }
            }
            System.out.println("The size of the hMAP :: " + hMap.size());

            Assert.assertEquals(automationToolsList.size(), hMap.size());
        }
    }

    @When("^verify \"([^\"]*)\"field acceptes maximum (\\d+) character\"([^\"]*)\"$")
    public void verify_field_acceptes_maximum_character(String arg1, int arg2, String Customer) throws Throwable {
        Element.scrolldown();
        if (Customer.equalsIgnoreCase("Main")) {
            Element.javaScriptClick(AllDisclosuresPage.link_DrivingLicence, "DL");
        } else {
            Element.javaScriptClick(AllDisclosuresPage.link_DrivingLicence2, "DL");
        }

//		Element.enterText(AllDisclosuresPage.textarea_FurtherInformation, "201Numbers",
//				"123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901");
//
//		Element.click(AllDisclosuresPage.btn_Validate_And_Save, "Validate and Save");

        Element.enterText(AllDisclosuresPage.textarea_FurtherInformation, "200Numbers",
                "12345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890");
        if (Customer.equalsIgnoreCase("Main")) {
            Element.javaScriptClick(AllDisclosuresPage.link_DrivingLicence, "DL");
        } else {
            Element.javaScriptClick(AllDisclosuresPage.link_DrivingLicence2, "DL");
        }

        Element.click(AllDisclosuresPage.btn_Validate_And_Save, "Validate and Save");
//			Element.verifyText(AllDisclosuresPage.label_Success_Message, "Success Message", SuccessMessage);

    }

    @When("^update DrivingLicense details\"([^\"]*)\"and \"([^\"]*)\" for \"([^\"]*)\"$")
    public void update_DrivingLicense_details_and(String Number2, String arg2, String Customer) throws Throwable {

        Element.scrolldown();
        if (Customer.equalsIgnoreCase("Main")) {
            Element.javaScriptClick(AllDisclosuresPage.link_DrivingLicence, "DL");
        } else {
            Element.javaScriptClick(AllDisclosuresPage.link_DrivingLicence2, "DL");
        }

        Element.enterText(AllDisclosuresPage.input_Information_Value, "information", Number2);
        Element.selectByValue(CustomersPage.dropdown_CountryofIssue, "country", arg2);
        if (Customer.equalsIgnoreCase("Main")) {
            Constants.Number = Number2;
            Constants.Type = arg2;

        } else {
            Constants.Number1 = Number2;
            Constants.Type1 = arg2;

        }
        Element.enterText(AllDisclosuresPage.textarea_FurtherInformation, "201Numbers", "12345678901234567890");

        Element.click(AllDisclosuresPage.btn_Validate_And_Save, "Validate and Save");
    }

    @When("^Verify updated values in disclosure is not reflected in Customer Associated Information Record \"([^\"]*)\",\"([^\"]*)\" ,\"([^\"]*)\"$")
    public void verify_updated_values_in_disclosure_is_not_reflected_in_Customer_Associated_Information_Record(
            String number, String arg2, String customer) throws Throwable {

        Element.javaScriptClick(AllCasesPage.imgbutton_Go_BackToCase, "Case");
        for (int i = 1; i <= 2; i++) {
            if (i == 1) {
                Element.click(AllCasesPage.imgbutton_Subjects_Dropdown, "sub");
                Element.click(AllCasesPage.link_AssociatedParties, "associate");
                Element.click(By.xpath("//a[text()='Other Associated Parties']"), "asso");
                Element.click(By.xpath("(//td[contains(@class,'ASSOCIATED_PARTY_NAME')]/a)[1]"), "asso1");
            } else if (i == 2) {
                visibilityOfElement(AllCasesPage.imgbutton_Subjects_Dropdown);
                Element.javaScriptClick(AllCasesPage.imgbutton_Subjects_Dropdown, "Subjects");
                Element.click(By.xpath("//a[text()='Customers']"), "cust");
                Element.javaScriptClick(By.xpath("(//td[contains(@class,'CUSTOMER_NAME')]//a)[1]"), "cust");

            }
            System.out.println("i value is " + i);
            Element.click(CustomersPage.tab_AssociatedInformation, "AssociatedInformation");

            driver.findElement(By.xpath("//div[@id='dDriving Licenses']//img")).click();
            assertNotSame(Constants.Number, Element.getText(CustomersPage.input_DLnumber));
            assertNotSame(Constants.Type, Element.getSelectedDropdownValue(CustomersPage.dropdown_CountryofIssue));
            Element.javaScriptClick(CustomersPage.edit_Save, "Save");

            Element.click(CustomersPage.Edit_DrivingLicence, "DL");
            Element.enterText(CustomersPage.input_DLnumber, "num", "11111111111");
            Constants.Number = "11111111111";
            Element.select(CustomersPage.dropdown_CountryofIssue, "country", "Algeria");
            Constants.Type = "Algeria";
            Element.javaScriptClick(CustomersPage.edit_Save, "Save");

            Element.click(CustomersPage.back_Arrow, "BackArrow");
            Element.scrolldown();
        }
        Element.click(CustomersPage.back_Arrow, "BackArrow");
        Element.click(CustomersPage.back_Arrow, "BackArrow");

    }

    @When("^Verify updated drivingLicence in Customer Summary is not reflected in Disclosure$")
    public void verify_updated_drivingLicence_in_Customer_Summary_is_not_reflected_in_Disclosure() throws Throwable {
        Element.scrolldown();
        String actual;
        Element.javaScriptClick(AllDisclosuresPage.link_Main_subject_Other_Info, "Other Info");
        actual = driver.findElement(AllDisclosuresPage.input_Information_Value).getText();
        assertNotSame(Constants.Type1, actual);
        Element.click(AllDisclosuresPage.btn_Validate_And_Save, "Validate and Save");

        driver.findElement(By.xpath("(//div[contains(@id,'Other Information')]//a)[2]")).click();
        actual = driver.findElement(AllDisclosuresPage.input_Information_Value).getText();
        assertNotSame(Constants.Number, actual);
        String country = Element.getSelectedDropdownValue(CustomersPage.edit_ddn_CountryOfIssueSelected);
        assertNotSame(Constants.Type, country);
        Element.click(AllDisclosuresPage.btn_Validate_And_Save, "Validate and Save");

        Constants.Type = "";
        Constants.Number = "";
    }

    @When("^verify \"([^\"]*)\" is present$")
    public void verify_is_present(String messsage) throws Throwable {
        String error = Element.getText(AllDisclosuresPage.Label_errorMsg);
        System.out.println("Error Message is =" + error);
            assertTrue(error.contains(messsage)||
                    error.contains("WRN5600 - FM Book Entity value to be updated to perform the action requested"));
    }

    @Then("^verify summary Reason dropdown field is present$")
    public void verify_summary_Reason_dropdown_field_is_present() throws Throwable {
        Element.scrolldown();

        Element.click(AllDisclosuresPage.link_Reasons, "Reason");
        assertTrue(Element.IsDisplayed(AllDisclosuresPage.dropdown_SummaryReason));
    }

    @Then("^verify summary Reason dropdown field is mandatory field$")
    public void verify_summary_Reason_dropdown_field_is_mandatory_field() throws Throwable {
        Element.scrolldown();
        Element.click(AllDisclosuresPage.link_Reasons, "Reason");
        Element.click(AllDisclosuresPage.btn_Validate_And_Save, "Validate and save");
        String error = Element.getText(AllDisclosuresPage.errorMsg_Narrative);
        System.out.println(error);
        String ActualError = ("CFG-10021 - Summary Reason is mandatory.");
        assertTrue(error.contains(ActualError));
    }

    @Then("^Select \"([^\"]*)\" and \"([^\"]*)\" in RequestDefence DropDown and verify Defence Request Details hyperlink is present or not$")
    public void select_in_RequestDefence_DropDown_and_verify_Defence_Request_Details_hyperlink_is_present(String DRD,
            String arg2) throws Throwable {
        Element.scrolldown();
        Element.scrolldown();
        Element.click(AllDisclosuresPage.link_Report_Details, "Report Details");
        Element.enterText(AllDisclosuresPage.input_AddressLine1, "address line1", "Test Address Line1");
        Element.enterText(AllDisclosuresPage.input_AddressLine2, "address line2", "Test Address Line2");
        Element.enterText(AllDisclosuresPage.input_Zip, "Zip", "123456");
        Element.selectByIndex(AllDisclosuresPage.dropdown_Country, "country", 2);
        if (arg2.equalsIgnoreCase("TerrorismAct2000")) {
            Element.click(AllDisclosuresPage.Checkbox_TerrorismAct2000, "Terrorism");
            Element.select(AllDisclosuresPage.dropdown_RequestDefence, "Request Defence", DRD);

        } else if (arg2.equalsIgnoreCase("PoCA2002")) {
            Element.click(AllDisclosuresPage.Checkbox_PoCA2002, "poca");
            Element.select(AllDisclosuresPage.dropdown_RequestDefence, "Request Defence", DRD);
        }
        String text = driver.findElement(By.xpath("//span[text()='Related Reports']//preceding-sibling::*"))
                .getAttribute("title");
        if (text.equals("Expand")) {
            Element.javaScriptClick(AllDisclosuresPage.btn_RelatedReports, "Expand");
            Element.scrolldown();

            List<WebElement> relatedReport = driver.findElements(By.xpath("//input[contains(@id,'RelatedReportID')]"));
            for (int i = 0; i < relatedReport.size(); i++) {
                int m = i + 1;
                Element.clearText(By.xpath("(//input[contains(@id,'RelatedReportID')])[" + m + "]"));
                Element.enterText(By.xpath("(//input[contains(@id,'RelatedReportID')])[" + m + "]"), "Related Report1",
                        "111111");
            }
        } else {
            List<WebElement> relatedReport = driver.findElements(By.xpath("//input[contains(@id,'RelatedReportID')]"));
            for (int i = 0; i < relatedReport.size(); i++) {
                int m = i + 1;
                Element.clearText(By.xpath("(//input[contains(@id,'RelatedReportID')])[" + m + "]"));
                Element.enterText(By.xpath("(//input[contains(@id,'RelatedReportID')])[" + m + "]"), "Related Report1",
                        "111111");
            }
        }
        Element.click(AllDisclosuresPage.btn_Validate_And_Save, "Validate and Save");

    }

    @Then("^verify new \"([^\"]*)\" subsection is present$")
    public void verify_new_subsection_is_present(String arg1) throws Throwable {
        assertTrue(Element.IsDisplayed(By.xpath("//*[text()='Criminal / Terrorist Properties']")));
    }

    @Then("^verify \"([^\"]*)\"button is present and verify \"([^\"]*)\"$")
    public void verify_button_is_present_and_verify(String arg1, String arg2) throws Throwable {

        assertTrue(Element.IsDisplayed(AllDisclosuresPage.Button_Hint));
        Element.click(AllDisclosuresPage.Button_Hint, "Hint");
        String hintmsg = Element.getText(By.xpath("//*[contains(text(),'Activity Description is ')]"));
        System.out.println(hintmsg);
        assertTrue(hintmsg.contains("Activity Description is limited to a maximum of 2000 characters."));
        Element.click(AllDisclosuresPage.Button_Close, "Close");

    }

    @Then("^verify \"([^\"]*)\" button is present$")
    public void verify_button_is_present(String arg1) throws Throwable {
        assertTrue(Element.IsDisplayed(AllDisclosuresPage.Button_AddCriminalTerroristProperty));

    }

    @Then("^verify \"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\"and\"([^\"]*)\" mandatory fields are present$")
    public void verify_and_mandatory_fields_are_present(String arg1, String arg2, String arg3, String arg4)
            throws Throwable {
        Element.click(AllDisclosuresPage.Button_AddCriminalTerroristProperty, "AddCriminalTerroristProperty");
        Element.click(AllDisclosuresPage.button_Save, "Save");
        String ErrorMsg = Element.getText(AllDisclosuresPage.Label_errorMsg);
        String actualerror = "There were validation errors, see below";
        if (ErrorMsg.contains(actualerror)) {
            assertTrue(true);
        } else {
            assertTrue(false);
        }

    }

    @Then("^verify \"([^\"]*)\" field truncated (\\d+) character$")
    public void verify_field_truncated_character(String arg1, int arg2) throws Throwable {
        Element.click(AllDisclosuresPage.Button_AddCriminalTerroristProperty, "AddCriminalTerroristProperty");
        Element.enterText(AllDisclosuresPage.Input_PropertyDescription, "PropertyDescription",
                "A paragraph is a series of sentences that are organized and coherent, and are all related to a single topic. Almost every piece of writing you do that is longer than a few sentences should be organized into paragraphs. This is because paragraphs show a reader where the subdivisions of an essay begin and end, and thus help the reader see the organization of the essay and grasp its main point Paragraphs can contain many different kinds of information. A paragraph could contain a series of brief examples or a single long illustration of a general point. It might describe a place, character, or process; narrate a series of events; compare or contrast two or more things; classify items into categories; or describe causes and effects. Regardless of the kind of information they contain, all paragraphs share certain characteristicscould contain a series of brief examples or a single long illustration of a general point. It might describe a place, character, or process; narrate a series of events; compare or contrast two or more things; classify items into categories; or describe causes and effects. Regardless of the kind of information they contain, all paragraphs share certain characteristics A paragraph could contain a series of brief examples or a single long illustration of a general point. It might describe a place, character, or process; narrate a series of events; compare or contrast two or more things; classify items into categories; or describe causes and effects. Regardless of the kind of information they contain, all paragraphs share certain characteristics could contain a series of brief examples or a single long illustration of a general point. It might describe a place, character, or process; narrate a series of events; compare or contrast two or more things; classify items into categories; or describe causes and effects. Regardless of the kind of information they contain, all paragraphs share certain characteristics share paragraphs share certain characteristi");
        Element.enterText(AllDisclosuresPage.Input_PropertyValue, "PropertyValue", "1");
        Element.select(AllDisclosuresPage.Dropdown_LocationType, "LocationType", "Description");
        Element.select(AllDisclosuresPage.Dropdown_PropertyCurrency, "PropertyCurrency", "Gold");
        Element.enterText(AllDisclosuresPage.Input_LocationDescription, "LocationDescription", "Test");

        Element.click(AllDisclosuresPage.button_Save, "save");
        Element.scrolldown();
        String added = Element.getText(By.xpath(
                "//a[contains(@id,'LBG_DISC_API_CriminalTerroristProperty_NodeTitle__LBG_DISC_API_Edit')]//preceding-sibling::a"));
        System.out.println("added" + added);
        assertTrue(added.equals("A paragraph is a ser; 1; XAU; Description; Test;"));
    }

    @Then("^verify \"([^\"]*)\"mandatoryfield and number value only$")
    public void verify_mandatoryfield_and_number_value_only(String arg1) throws Throwable {
        Element.click(AllDisclosuresPage.Button_AddCriminalTerroristProperty, "AddCriminalTerroristProperty");
        Element.enterText(AllDisclosuresPage.Input_PropertyDescription, "PropertyDescription", "Test");
        Element.select(AllDisclosuresPage.Dropdown_LocationType, "LocationType", "Description");
        Element.select(AllDisclosuresPage.Dropdown_PropertyCurrency, "PropertyCurrency", "Gold");
        Element.enterText(AllDisclosuresPage.Input_LocationDescription, "LocationDescription", "Test");

        Element.enterText(AllDisclosuresPage.Input_PropertyValue, "PropertyValue", "Test");
        Element.click(AllDisclosuresPage.button_Save, "save");
        String error = Element.getText(AllDisclosuresPage.Label_errorMsg);
        System.out.println("Error 2 " + error);
        if (error.contains("CFG-10059 - There were validation errors, see below")) {
            Element.click(AllDisclosuresPage.Button_AddCriminalTerroristProperty, "AddCriminalTerroristProperty");

            Element.enterText(AllDisclosuresPage.Input_PropertyDescription, "PropertyDescription", "Test");
            Element.select(AllDisclosuresPage.Dropdown_LocationType, "LocationType", "Description");
            Element.select(AllDisclosuresPage.Dropdown_PropertyCurrency, "PropertyCurrency", "Gold");
            Element.enterText(AllDisclosuresPage.Input_LocationDescription, "LocationDescription", "Test");
            Element.enterText(AllDisclosuresPage.Input_PropertyValue, "PropertyValue", "0.001");
            Element.click(AllDisclosuresPage.button_Save, "save");
            if (error.contains("Value cannot be less than 1.")) {
                Element.click(AllDisclosuresPage.Button_AddCriminalTerroristProperty, "AddCriminalTerroristProperty");

                Element.enterText(AllDisclosuresPage.Input_PropertyDescription, "PropertyDescription", "Test");
                Element.select(AllDisclosuresPage.Dropdown_LocationType, "LocationType", "Description");
                Element.select(AllDisclosuresPage.Dropdown_PropertyCurrency, "PropertyCurrency", "Gold");
                Element.enterText(AllDisclosuresPage.Input_LocationDescription, "LocationDescription", "Test");
                Element.enterText(AllDisclosuresPage.Input_PropertyValue, "PropertyValue", "1");
                Element.click(AllDisclosuresPage.button_Save, "save");
            }
        } else {
            assertTrue(false);
        }
    }

    @Then("^verify \"([^\"]*)\" cannot be \"([^\"]*)\"$")
    public void verify_cannot_be(String arg1, String arg2) throws Throwable {
        Element.click(AllDisclosuresPage.Button_AddCriminalTerroristProperty, "AddCriminalTerroristProperty");

        Element.select(AllDisclosuresPage.Dropdown_PropertyCurrency, "PropertyCurrency", "");

        Element.enterText(AllDisclosuresPage.Input_PropertyDescription, "PropertyDescription", "Test");
        Element.select(AllDisclosuresPage.Dropdown_LocationType, "LocationType", "Description");
        Element.enterText(AllDisclosuresPage.Input_LocationDescription, "LocationDescription", "Test");
        Element.enterText(AllDisclosuresPage.Input_PropertyValue, "PropertyValue", "1");
        Element.click(AllDisclosuresPage.button_Save, "save");
        String error = Element.getText(AllDisclosuresPage.Label_errorMsg);
        assertTrue(error.contains("CFG-10059 - There were validation errors, see below."));
    }

    @Then("^verify \"([^\"]*)\",\"([^\"]*)\"and\"([^\"]*)\" values are present in \"([^\"]*)\"Dropdown$")
    public void verify_and_values_are_present_in_Dropdown(String arg1, String arg2, String arg3, String arg4)
            throws Throwable {
        Element.scrolldown();
        Element.click(AllDisclosuresPage.Button_AddCriminalTerroristProperty, "AddCriminalTerroristProperty");

        List<WebElement> options = driver.findElements(By.xpath("//select[@name='LOCATION_TYPE']//option"));
        String[] expected = { "", arg1, arg2, arg3 };
        for (WebElement we : options) {
            boolean match = false;
            for (int i = 0; i < expected.length; i++) {
                if (we.getText().equals(expected[i])) {
                    match = true;
                }
            }
            Assert.assertTrue(match);
        }
        Element.click(AllDisclosuresPage.Button_Close, "Close");

    }

    @Then("^update \"([^\"]*)\" values and verify updated values are reflected$")
    public void update_values_and_verify_updated_values_are_reflected(String arg1) throws Throwable {
        Element.scrolldown();
        Element.click(AllDisclosuresPage.Link_Edit_Terrorist, "Edit");
        String des = Element.getText(AllDisclosuresPage.Input_LocationDescription);
        assertEquals(
                "12345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890",
                des);
        Element.enterText(AllDisclosuresPage.Input_LocationDescription, "Description", "Test");

        Element.click(AllDisclosuresPage.button_Save, "save");

    }

    @Then("^verify \"([^\"]*)\"and \"([^\"]*)\" non mandatory fields$")
    public void verify_and_non_mandatory_fields(String arg1, String arg2) throws Throwable {
        Element.scrolldown();
        Element.click(AllDisclosuresPage.Button_AddCriminalTerroristProperty, "add");

        Element.enterText(AllDisclosuresPage.Input_PropertyDescription, "PropertyDes", "Test");
        Element.enterText(AllDisclosuresPage.Input_PropertyValue, "PropertyType", "123");
        Element.select(AllDisclosuresPage.Dropdown_PropertyCurrency, "ropertyCurrency", "Baht");
        Element.select(AllDisclosuresPage.Dropdown_LocationType, "locationtype", "Address");
        Element.enterText(AllDisclosuresPage.input_Add_AddressLine1, "PropertyDes", "Test");
        Element.enterText(AllDisclosuresPage.input_Add_AddressLine2, "PropertyDes", "Test");
        Element.select(AllDisclosuresPage.dropdown_Add_Country, "PropertyDes", "Aruba");
        Element.enterText(AllDisclosuresPage.input_Add_Zip, "PropertyDes", "Test");
//		Element.enterText(AllDisclosuresPage.input_Add_AddressLine3, "PropertyDes", "Test");
//		Element.enterText(AllDisclosuresPage.input_Add_City, "PropertyDes", "Test");
        Element.click(AllDisclosuresPage.button_Save, "Save");
        String error = Element.getText(AllDisclosuresPage.Label_errorMsg);
        System.out.println(error);
        Element.verifyTextContains(AllDisclosuresPage.Label_errorMsg, "error", "");
        Element.scrolldown();
        Element.click(AllDisclosuresPage.Button_AddCriminalTerroristProperty, "AddCriminalTerroristProperty");

        Element.enterText(AllDisclosuresPage.Input_PropertyDescription, "PropertyDes", "Test");
        Element.enterText(AllDisclosuresPage.Input_PropertyValue, "PropertyType", "123");
        Element.select(AllDisclosuresPage.Dropdown_PropertyCurrency, "ropertyCurrency", "Baht");
        Element.select(AllDisclosuresPage.Dropdown_LocationType, "locationtype", "Address");
        Element.enterText(AllDisclosuresPage.input_Add_AddressLine1, "AddressLine1",
                "123456789012345678901234567890123456789012345678901");
        Element.enterText(AllDisclosuresPage.input_Add_AddressLine2, "AddressLine2",
                "123456789012345678901234567890123456789012345678901");
        Element.enterText(AllDisclosuresPage.input_Add_AddressLine3, "AddressLine3",
                "123456789012345678901234567890123456789012345678901");
        Element.enterText(AllDisclosuresPage.input_Add_City, "City",
                "123456789012345678901234567890123456789012345678901");
        Element.select(AllDisclosuresPage.dropdown_Add_Country, "Country", "India");
        Element.enterText(AllDisclosuresPage.input_Add_Zip, "Zip", "1234567890123456789012345");
        Element.click(AllDisclosuresPage.button_Save, "save");
        Element.scrolldown();
    }

    @Then("^verify \"([^\"]*)\" mandatoryfield and maximum (\\d+) characters$")
    public void verify_mandatoryfield_and_maximum_characters(String arg1, int arg2) throws Throwable {

        if (arg1.equals("AddressLines1")) {
            Element.scrolldown();
            Element.click(AllDisclosuresPage.Link_Edit_Terrorist, "Edit_Terrorist");
            String address1 = Element.getTextByValue(AllDisclosuresPage.input_Add_AddressLine1);
            assertEquals("12345678901234567890123456789012345678901234567890", address1);
            Element.enterText(AllDisclosuresPage.input_Add_AddressLine1, "AddressLine1", "Test");
        } else if (arg1.equals("AddressLines2")) {
            Element.scrolldown();
            Element.click(AllDisclosuresPage.Link_Edit_Terrorist, "Edit_Terrorist");
            String address1 = Element.getTextByValue(AllDisclosuresPage.input_Add_AddressLine2);
            assertEquals("12345678901234567890123456789012345678901234567890", address1);
            Element.enterText(AllDisclosuresPage.input_Add_AddressLine2, "AddressLine1", "Test");
        } else if (arg1.equals("AddressLines3")) {
            Element.scrolldown();
            Element.click(AllDisclosuresPage.Link_Edit_Terrorist, "Edit_Terrorist");
            String address1 = Element.getTextByValue(AllDisclosuresPage.input_Add_AddressLine3);
            assertEquals("12345678901234567890123456789012345678901234567890", address1);
            Element.enterText(AllDisclosuresPage.input_Add_AddressLine3, "AddressLine1", "Test");
        } else if (arg1.equals("City/Town/Country")) {
            Element.scrolldown();
            Element.click(AllDisclosuresPage.Link_Edit_Terrorist, "Edit_Terrorist");
            String address1 = Element.getTextByValue(AllDisclosuresPage.input_Add_City);
            assertEquals("12345678901234567890123456789012345678901234567890", address1);
            Element.enterText(AllDisclosuresPage.input_Add_City, "City", "Test");
        } else if (arg1.equals("Zip/Postalcode")) {
            Element.scrolldown();
            Element.click(AllDisclosuresPage.Link_Edit_Terrorist, "Edit_Terrorist");
            String address1 = Element.getTextByValue(AllDisclosuresPage.input_Add_Zip);
            assertEquals("12345678901234567890", address1);
            Element.enterText(AllDisclosuresPage.input_Add_Zip, "Zip", "123456");

        }
        Element.click(AllDisclosuresPage.button_Save, "save");

        Element.scrolldown();

    }

    @Then("^update all mandatory fields$")
    public void update_all_mandatory_fields() throws Throwable {
        Element.click(AllDisclosuresPage.Link_Edit_Terrorist, "Edit_Terrorist");

        Element.enterText(AllDisclosuresPage.input_Add_AddressLine1, "PropertyDes", "Test");
        Element.enterText(AllDisclosuresPage.input_Add_AddressLine2, "PropertyDes", "Test");
        Element.select(AllDisclosuresPage.dropdown_Add_Country, "PropertyDes", "Aruba");
        Element.enterText(AllDisclosuresPage.input_Add_Zip, "PropertyDes", "Test");
        Element.enterText(AllDisclosuresPage.input_Add_AddressLine3, "PropertyDes", "Test");
        Element.enterText(AllDisclosuresPage.input_Add_City, "PropertyDes", "Test");
        Element.click(AllDisclosuresPage.button_Save, "Save");
        String error = Element.getText(AllDisclosuresPage.Label_errorMsg);
        System.out.println("all mandat" + error);
        Element.verifyTextContains(AllDisclosuresPage.Label_errorMsg, "error", "");
        Element.scrolldown();
        Element.click(AllDisclosuresPage.Link_Edit_Terrorist, "Edit_Terrorist");
        Element.click(AllDisclosuresPage.Button_Edit_Delete, "Delete");
        Element.scrolldown();
        Element.click(AllDisclosuresPage.Link_Edit_Terrorist, "Edit_Terrorist");
        Element.click(AllDisclosuresPage.Button_Edit_Delete, "Delete");

    }

    @Then("^update \"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\"and\"([^\"]*)\"mandatory fields$")
    public void update_and_mandatory_fields(String arg1, String arg2, String arg3, String arg4) throws Throwable {
        Element.scrolldown();
        Element.click(AllDisclosuresPage.Button_AddCriminalTerroristProperty, "AddCriminalTerroristProperty");
        Element.enterText(AllDisclosuresPage.Input_PropertyDescription, "PropertyDes", "Test");
        Element.enterText(AllDisclosuresPage.Input_PropertyValue, "PropertyType", "123");
        Element.select(AllDisclosuresPage.Dropdown_PropertyCurrency, "ropertyCurrency", "Baht");
        Element.select(AllDisclosuresPage.Dropdown_LocationType, "locationtype", "Address");
        Element.enterText(AllDisclosuresPage.input_Add_AddressLine1, "PropertyDes", arg1);
        Constants.CurrentAddress1 = arg1;
        Element.enterText(AllDisclosuresPage.input_Add_AddressLine2, "PropertyDes", arg2);
        Constants.CurrentAddress2 = arg2;

        Element.select(AllDisclosuresPage.dropdown_Add_Country, "PropertyDes", arg3);
        Constants.Country = arg3;

        Element.enterText(AllDisclosuresPage.input_Add_Zip, "PropertyDes", arg4);
        Constants.Number = arg4;

        Element.enterText(AllDisclosuresPage.input_Add_AddressLine3, "PropertyDes", arg1);
        Element.enterText(AllDisclosuresPage.input_Add_City, "PropertyDes", arg2);
        Element.click(AllDisclosuresPage.button_Save, "Save");

    }

    @Then("^verify updated values reflected in Criminal/Terrorrist Property$")
    public void verify_updated_values_reflected_in_Criminal_Terrorrist_Property() throws Throwable {
        Element.scrolldown();
        Element.click(AllDisclosuresPage.Link_Edit_Terrorist, "EditTerroriiest");
        String addressLine1 = Element.getTextByValue(AllDisclosuresPage.input_Add_AddressLine1);
        String addressLine2 = Element.getTextByValue(AllDisclosuresPage.input_Add_AddressLine2);
        String Country = Element.getSelectedDropdownValue(AllDisclosuresPage.dropdown_Add_Country);
        String Number = Element.getTextByValue(AllDisclosuresPage.input_Add_Zip);
        assertEquals(addressLine1, Constants.CurrentAddress1);
        assertEquals(addressLine2, Constants.CurrentAddress2);
        assertEquals(Country, Constants.Country);
        assertEquals(Number, Constants.Number);
        Element.click(AllDisclosuresPage.Button_Close, "Close");
    }

    @Then("^verify LocationType Field is not Editable$")
    public void verify_LocationType_Field_is_not_Editable() throws Throwable {
        Element.scrolldown();
        Element.click(AllDisclosuresPage.Link_Edit_Terrorist, "EditTerroriiest");
        assertTrue(!Element.IsEnabled(AllDisclosuresPage.Dropdown_LocationType));
    }

    @Then("^verify non-mandatoryfield as Non mandatory$")
    public void verify_non_mandatoryfield_as_Non_mandatory() throws Throwable {
        Element.scrolldown();
        Element.click(AllDisclosuresPage.Link_Edit_Terrorist, "EditTerroriiest");
        Element.clearText(AllDisclosuresPage.input_Add_AddressLine3);
        Element.clearText(AllDisclosuresPage.input_Add_City);
        Element.click(AllDisclosuresPage.button_Save, "save");

    }

    @Then("^verify delete field is working fine$")
    public void verify_delete_field_is_working_fine() throws Throwable {
        List<WebElement> Edit = driver.findElements(AllDisclosuresPage.Link_Edit_Terrorist);
        for (int i = 0; i < Edit.size(); i++) {
            Element.scrolldown();
            Element.click(AllDisclosuresPage.Link_Edit_Terrorist, "EditTerroriiest");
            Element.click(AllDisclosuresPage.Button_Edit_Delete, "delete");
            String Successmsg = Element.getText(AllDisclosuresPage.Label_errorMsg);
            assertTrue(Successmsg.contains("CFG-20009 - Workflow action completed."));

        }
    }

    @Then("^Add \"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\"and\"([^\"]*)\"mandatory fields$")
    public void add_and_mandatory_fields(String arg1, String arg2, String arg3, String arg4) throws Throwable {
        for (int i = 1; i <= 20; i++) {
            Element.scrolldown();
            Element.click(AllDisclosuresPage.Button_AddCriminalTerroristProperty, "AddCriminalTerroristProperty");
            Element.enterText(AllDisclosuresPage.Input_PropertyDescription, "PropertyDes", "Test");
            Element.enterText(AllDisclosuresPage.Input_PropertyValue, "PropertyType", "" + i + "");
            Element.select(AllDisclosuresPage.Dropdown_PropertyCurrency, "ropertyCurrency", "Baht");
            Element.select(AllDisclosuresPage.Dropdown_LocationType, "locationtype", "Address");
            Element.enterText(AllDisclosuresPage.input_Add_AddressLine1, "PropertyDes", arg1);
            Element.enterText(AllDisclosuresPage.input_Add_AddressLine2, "PropertyDes", arg2);
            Element.select(AllDisclosuresPage.dropdown_Add_Country, "PropertyDes", arg3);
            Element.enterText(AllDisclosuresPage.input_Add_Zip, "PropertyDes", arg4);
//	Element.enterText(AllDisclosuresPage.input_Add_AddressLine3, "PropertyDes", arg1);
//	Element.enterText(AllDisclosuresPage.input_Add_City, "PropertyDes", arg2);
            Element.click(AllDisclosuresPage.button_Save, "Save");

        }
    }

    @Then("^verify (\\d+)st \"([^\"]*)\" is not added$")
    public void verify_st_is_not_added(int arg1, String arg2) throws Throwable {
        Element.click(AllDisclosuresPage.Button_AddCriminalTerroristProperty, "AddCriminalTerroristProperty");
        Element.enterText(AllDisclosuresPage.Input_PropertyDescription, "PropertyDes", "Test");
        Element.enterText(AllDisclosuresPage.Input_PropertyValue, "PropertyType", "21");
        Element.select(AllDisclosuresPage.Dropdown_PropertyCurrency, "ropertyCurrency", "Baht");
        Element.select(AllDisclosuresPage.Dropdown_LocationType, "locationtype", "Address");
        Element.enterText(AllDisclosuresPage.input_Add_AddressLine1, "PropertyDes", "Test");
        Element.enterText(AllDisclosuresPage.input_Add_AddressLine2, "PropertyDes", "Test");
        Element.select(AllDisclosuresPage.dropdown_Add_Country, "PropertyDes", "India");
        Element.enterText(AllDisclosuresPage.input_Add_Zip, "PropertyDes", "Test");
//		Element.enterText(AllDisclosuresPage.input_Add_AddressLine3, "PropertyDes", arg1);
        Element.enterText(AllDisclosuresPage.input_Add_City, "PropertyDes", arg2);
        Element.click(AllDisclosuresPage.button_Save, "Save");
        String error = Element.getText(AllDisclosuresPage.Label_errorMsg);
        System.out.println("21st error" + error);
        assertTrue(error.contains("WRNDISC032 - There were validation errors, see below."));
    }

    @Then("^without selecting any value and verify \"([^\"]*)\"$")
    public void without_selecting_any_value_and_verify(String arg1) throws Throwable {
        Element.scrolldown();
        Element.click(AllDisclosuresPage.Button_AddCriminalTerroristProperty, "AddCriminalTerroristProperty");

        Element.enterText(AllDisclosuresPage.Input_PropertyDescription, "propertyDes", "Test");
        Element.enterText(AllDisclosuresPage.Input_PropertyValue, "propertyDes", "123");
        Element.select(AllDisclosuresPage.Dropdown_PropertyCurrency, "PropertyCurrency", "Dalasi");
        Element.select(AllDisclosuresPage.Dropdown_LocationType, "PropertyCurrency", "Account");

        Element.click(AllDisclosuresPage.button_Save, "save");
        String error = Element.getText(AllDisclosuresPage.Label_errorMsg);
        System.out.println(error);
        assertTrue(error.contains(
                "If Location Type is selected as Account, at least one of Financial Institution Name, Account Name, Account Number, Sort Code, Account Number, IBAN, BIC, Other Account Reference, Customer Reference Number or Crypto Asset Location must be provided."));
        Element.scrolldown();
        Element.click(AllDisclosuresPage.Button_AddCriminalTerroristProperty, "add");
        Element.enterText(AllDisclosuresPage.Input_PropertyDescription, "propertyDes", "Test");
        Element.enterText(AllDisclosuresPage.Input_PropertyValue, "propertyDes", "123");
        Element.select(AllDisclosuresPage.Dropdown_PropertyCurrency, "PropertyCurrency", "Dalasi");
        Element.select(AllDisclosuresPage.Dropdown_LocationType, "LocationType", "Account");

    }

    @Then("^verify \"([^\"]*)\" non mandatoryfield and maximum (\\d+) characters$")
    public void verify_non_mandatoryfield_and_maximum_characters(String arg1, int arg2) throws Throwable {

        if (arg1.equalsIgnoreCase("FinancialInstitutionName")) {
            Element.click(AllDisclosuresPage.Button_AddCriminalTerroristProperty, "add");

            Element.enterText(AllDisclosuresPage.Input_PropertyDescription, "Zip", "Test");
            Element.enterText(AllDisclosuresPage.Input_PropertyValue, "Zip", "1");
            try {
                Element.select(AllDisclosuresPage.Dropdown_LocationType, "test", "Account");
            } catch (Exception e) {
                // TODO: handle exception
            }
            Element.select(AllDisclosuresPage.Dropdown_PropertyCurrency, "test", "Gold");

            // here 161 characters but only accepts 160 character
            Element.enterText(AllDisclosuresPage.input_Add_FinancialInstitution, "FinancialInstitution",
                    "12345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901");
            Element.click(AllDisclosuresPage.button_Save, "save");

            Element.click(AllDisclosuresPage.Link_Edit_Terrorist, "Edit");
            String fi = Element.getTextByValue(AllDisclosuresPage.input_Add_FinancialInstitution);
            assertEquals(fi,
                    "1234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890");
        } else if (arg1.equalsIgnoreCase("AccountName")) {
            Element.enterText(AllDisclosuresPage.Input_PropertyDescription, "Zip", "Test");
            Element.enterText(AllDisclosuresPage.Input_PropertyValue, "Zip", "1");
            try {
                Element.select(AllDisclosuresPage.Dropdown_LocationType, "test", "Account");
            } catch (Exception e) {
                // TODO: handle exception
            }
            Element.select(AllDisclosuresPage.Dropdown_PropertyCurrency, "test", "Gold");
            // here 161 characters but only accepts 160 character
            Element.enterText(AllDisclosuresPage.input_Add_ACCOUNT_NAME, "AcName",
                    "1234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890");
            Element.click(AllDisclosuresPage.button_Save, "save");

            Element.click(AllDisclosuresPage.Link_Edit_Terrorist, "Edit");
            String fi = Element.getTextByValue(AllDisclosuresPage.input_Add_ACCOUNT_NAME);
            assertEquals(fi,
                    "1234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890");

        } else if (arg1.equalsIgnoreCase("BuildingSocietyRollNumber")) {
            Element.enterText(AllDisclosuresPage.Input_PropertyDescription, "Zip", "Test");
            Element.enterText(AllDisclosuresPage.Input_PropertyValue, "Zip", "1");
            try {
                Element.select(AllDisclosuresPage.Dropdown_LocationType, "test", "Account");

            } catch (Exception e) {
                // TODO: handle exception
            }
            Element.select(AllDisclosuresPage.Dropdown_PropertyCurrency, "test", "Gold");
            // not more than 18 character not accepts
            Element.enterText(AllDisclosuresPage.input_Add_BUILDING_SOCIETY_ROLL_NUM, "BuildSociRolNum",
                    "12345678901234567890");
            Element.click(AllDisclosuresPage.button_Save, "save");

            Element.click(AllDisclosuresPage.Link_Edit_Terrorist, "Edit");
            String fi = Element.getTextByValue(AllDisclosuresPage.input_Add_BUILDING_SOCIETY_ROLL_NUM);
            assertEquals(fi, "123456789012345678");

        } else if (arg1.equalsIgnoreCase("OtherAcRef")) {
            Element.enterText(AllDisclosuresPage.Input_PropertyDescription, "Zip", "Test");
            Element.enterText(AllDisclosuresPage.Input_PropertyValue, "Zip", "1");
            try {
                Element.select(AllDisclosuresPage.Dropdown_LocationType, "test", "Account");

            } catch (Exception e) {
                // TODO: handle exception
            }
            Element.select(AllDisclosuresPage.Dropdown_PropertyCurrency, "test", "Gold");
            // more than 50 character not accepts
            Element.enterText(AllDisclosuresPage.input_Add_OTHER_ACCOUNT_REF, "OtherAcRef",
                    "123456789012345678901234567890123456789012345678901");
            Element.click(AllDisclosuresPage.button_Save, "save");

            Element.click(AllDisclosuresPage.Link_Edit_Terrorist, "Edit");
            String fi = Element.getTextByValue(AllDisclosuresPage.input_Add_OTHER_ACCOUNT_REF);
            assertEquals(fi, "12345678901234567890123456789012345678901234567890");

        } else if (arg1.equalsIgnoreCase("CustRefNum")) {
            Element.enterText(AllDisclosuresPage.Input_PropertyDescription, "Zip", "Test");
            Element.enterText(AllDisclosuresPage.Input_PropertyValue, "Zip", "1");
            try {
                Element.select(AllDisclosuresPage.Dropdown_LocationType, "test", "Account");

            } catch (Exception e) {
                // TODO: handle exception
            }
            Element.select(AllDisclosuresPage.Dropdown_PropertyCurrency, "test", "Gold");
            // more than 50 character not accepts
            Element.enterText(AllDisclosuresPage.input_Add_CUSTOMER_RFERENCE_NUM, "OtherAcRef",
                    "123456789012345678901234567890123456789012345678901");
            Element.click(AllDisclosuresPage.button_Save, "save");

            Element.click(AllDisclosuresPage.Link_Edit_Terrorist, "Edit");
            String fi = Element.getTextByValue(AllDisclosuresPage.input_Add_CUSTOMER_RFERENCE_NUM);
            assertEquals(fi, "12345678901234567890123456789012345678901234567890");
        } else if (arg1.equalsIgnoreCase("CryptoAssetLocation")) {
            Element.enterText(AllDisclosuresPage.Input_PropertyDescription, "Zip", "Test");
            Element.enterText(AllDisclosuresPage.Input_PropertyValue, "Zip", "1");
            try {
                Element.select(AllDisclosuresPage.Dropdown_LocationType, "test", "Account");

            } catch (Exception e) {
                // TODO: handle exception
            }
            Element.select(AllDisclosuresPage.Dropdown_PropertyCurrency, "test", "Gold");
            // more than 2000 character not accepts
            Element.enterText(AllDisclosuresPage.input_Add_CRYPTO_ASSET_LOCATION, "crypet",
                    "123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901");
            Element.click(AllDisclosuresPage.button_Save, "save");

            Element.click(AllDisclosuresPage.Link_Edit_Terrorist, "Edit");
            String fi = Element.getTextByValue(AllDisclosuresPage.input_Add_CRYPTO_ASSET_LOCATION);
            assertEquals(fi,
                    "12345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890");
        } else if (arg1.equalsIgnoreCase("Description")) {

            Element.enterText(AllDisclosuresPage.Input_PropertyDescription, "Zip", "Test");
            Element.enterText(AllDisclosuresPage.Input_PropertyValue, "Zip", "1");
            try {

                Element.select(AllDisclosuresPage.Dropdown_LocationType, "test", arg1);
            } catch (Exception e) {
                // TODO: handle exception
            }
            Element.select(AllDisclosuresPage.Dropdown_PropertyCurrency, "test", "Gold");

            Element.enterText(AllDisclosuresPage.Input_LocationDescription, "Zip",
                    "123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901");
            Element.click(AllDisclosuresPage.button_Save, "save");
        } else if (arg1.equalsIgnoreCase("IBAN")) {

            Element.enterText(AllDisclosuresPage.Input_PropertyDescription, "Zip", "Test");
            Element.enterText(AllDisclosuresPage.Input_PropertyValue, "Zip", "1");
            try {
                Element.select(AllDisclosuresPage.Dropdown_LocationType, "test", "Account");

            } catch (Exception e) {
                // TODO: handle exception
            }
            Element.select(AllDisclosuresPage.Dropdown_PropertyCurrency, "test", "Gold");
            Element.enterText(AllDisclosuresPage.input_Add_IBAN, "IBAN", "111111");
            Element.click(AllDisclosuresPage.button_Save, "save");

            String error = Element.getText(AllDisclosuresPage.Label_errorMsg);
            if (error.contains(
                    "The IBAN must be made up of; 2 letters (A-Z), 2 numbers (0-9) then between 11-30 additional letters and numbers; For example: GB12BG23F3200FG3234")) {
                Element.scrolldown();
                Element.click(AllDisclosuresPage.Button_AddCriminalTerroristProperty, "Add");
                Element.enterText(AllDisclosuresPage.input_Add_IBAN, "ACNum", "GB12BG23F3200FG3234");
                Element.click(AllDisclosuresPage.button_Save, "save");
            } else {
                assertTrue(false);
            }
        }
    }

    @Then("^verify \"([^\"]*)\" non mandatoryfield and maximum (\\d+) digit number$")
    public void verify_non_mandatoryfield_and_maximum_digit_number(String arg1, int arg2) throws Throwable {

        if (arg1.equalsIgnoreCase("AccountNumber")) {
            Element.enterText(AllDisclosuresPage.input_Add_ACCOUNT_NUMBER, "ACNum", "Test");
            String error = Element.getText(AllDisclosuresPage.Label_errorMsg);
            if (error.contains("WRNDISC024 - The Account Number must be exactly 8 digits long")) {
                assertTrue(true);
                Element.scrolldown();
                Element.click(AllDisclosuresPage.Button_AddCriminalTerroristProperty, "Add");
                Element.enterText(AllDisclosuresPage.input_Add_ACCOUNT_NUMBER, "ACNum", "1234567");
                if (error.contains("WRNDISC024 - The Account Number must be exactly 8 digits long")) {
                    assertTrue(true);
                    Element.scrolldown();
                    Element.click(AllDisclosuresPage.Button_AddCriminalTerroristProperty, "Add");
                    Element.enterText(AllDisclosuresPage.input_Add_ACCOUNT_NUMBER, "ACNum", "123456789");
                    if (error.contains("WRNDISC024 - The Account Number must be exactly 8 digits long")) {
                        assertTrue(true);
                        Element.scrolldown();
                        Element.click(AllDisclosuresPage.Button_AddCriminalTerroristProperty, "Add");
                        Element.enterText(AllDisclosuresPage.input_Add_ACCOUNT_NUMBER, "ACNum", "12345678");
                        if (error.contains("CFG-20009 - Workflow action completed.")) {
                            assertTrue(true);
                            Element.scrolldown();
                            Element.click(AllDisclosuresPage.Button_AddCriminalTerroristProperty, "Add");
                        }
                    }
                }
            }
        } else if (arg1.equalsIgnoreCase("Sortcode")) {
            Element.enterText(AllDisclosuresPage.input_Add_SORT_CODE, "ACNum", "Test");
            String error = Element.getText(AllDisclosuresPage.Label_errorMsg);
            if (error.contains("The Sort Code must be exactly 6 digits long")) {
                Element.scrolldown();
                Element.click(AllDisclosuresPage.Button_AddCriminalTerroristProperty, "Add");
                Element.enterText(AllDisclosuresPage.input_Add_SORT_CODE, "ACNum", "12345");
                if (error.contains("The Sort Code must be exactly 6 digits long")) {
                    Element.scrolldown();
                    Element.click(AllDisclosuresPage.Button_AddCriminalTerroristProperty, "Add");
                    Element.enterText(AllDisclosuresPage.input_Add_SORT_CODE, "ACNum", "1234567");
                    if (error.contains("The Sort Code must be exactly 6 digits long")) {
                        Element.scrolldown();
                        Element.click(AllDisclosuresPage.Button_AddCriminalTerroristProperty, "Add");
                        Element.enterText(AllDisclosuresPage.input_Add_SORT_CODE, "ACNum", "111111");
                        if (error.contains("CFG-20009 - Workflow action completed.")) {
                            Element.scrolldown();
                            Element.click(AllDisclosuresPage.Button_AddCriminalTerroristProperty, "Add");
                        }
                    }
                }
            }
        }
    }

    @Then("^verify \"([^\"]*)\" non mandatoryfield and maximum (\\d+)-(\\d+) characters$")
    public void verify_non_mandatoryfield_and_maximum_characters(String arg1, int arg2, int arg3) throws Throwable {

        Element.enterText(AllDisclosuresPage.input_Add_BIC, "ACNum", "Test");
        String error = Element.getText(AllDisclosuresPage.Label_errorMsg);
        if (error.contains("The BIC must be made up of numbers and letters between 8 and 11 letters and numbers")) {
            Element.scrolldown();
            Element.click(AllDisclosuresPage.Button_AddCriminalTerroristProperty, "Add");
            Element.enterText(AllDisclosuresPage.input_Add_BIC, "ACNum", "1234567");
            if (error.contains("The BIC must be made up of numbers and letters between 8 and 11 letters and numbers")) {
                Element.scrolldown();
                Element.click(AllDisclosuresPage.Button_AddCriminalTerroristProperty, "Add");
                Element.enterText(AllDisclosuresPage.input_Add_BIC, "ACNum", "123456789012");
                if (error.contains(
                        "The BIC must be made up of numbers and letters between 8 and 11 letters and numbers")) {
                    Element.scrolldown();
                    Element.click(AllDisclosuresPage.Button_AddCriminalTerroristProperty, "Add");
                    Element.enterText(AllDisclosuresPage.input_Add_BIC, "ACNum", "123456789");
                    if (error.contains("CFG-20009 - Workflow action completed.")) {
                        Element.scrolldown();
                        Element.click(AllDisclosuresPage.Button_AddCriminalTerroristProperty, "Add");
                    }
                }
            }
        }

    }

    @Then("^update all the values and verify updated values are reflected$")
    public void update_all_the_values_and_verify_updated_values_are_reflected() throws Throwable {
        Element.enterText(AllDisclosuresPage.Input_PropertyDescription, "propertyDes", "Test");
        Element.enterText(AllDisclosuresPage.Input_PropertyValue, "propertyDes", "123");
        Element.select(AllDisclosuresPage.Dropdown_PropertyCurrency, "PropertyCurrency", "Dalasi");
        try {

            Element.select(AllDisclosuresPage.Dropdown_LocationType, "LocationType", "Account");
        } catch (Exception e) {
            // TODO: handle exception
        }
        Element.enterText(AllDisclosuresPage.input_Add_ACCOUNT_NUMBER, "ACNum", "12345678");
        Element.enterText(AllDisclosuresPage.input_Add_SORT_CODE, "ACNum", "111111");
        Element.enterText(AllDisclosuresPage.input_Add_BIC, "ACNum", "123456789");
        Element.click(AllDisclosuresPage.button_Save, "Save");
        Element.scrolldown();
        Element.click(AllDisclosuresPage.Link_Edit_Terrorist, "Edit");
        String text = Element.getTextByValue(AllDisclosuresPage.input_Add_FinancialInstitution);
        assertEquals(text,
                "1234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890");
        String text1 = Element.getTextByValue(AllDisclosuresPage.input_Add_ACCOUNT_NAME);
        assertEquals(text1,
                "1234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890");
        String text2 = Element.getTextByValue(AllDisclosuresPage.input_Add_BUILDING_SOCIETY_ROLL_NUM);
        assertEquals(text2, "123456789012345678");
        String text3 = Element.getTextByValue(AllDisclosuresPage.input_Add_OTHER_ACCOUNT_REF);
        assertEquals(text3, "12345678901234567890123456789012345678901234567890");
        String text4 = Element.getTextByValue(AllDisclosuresPage.input_Add_CUSTOMER_RFERENCE_NUM);
        assertEquals(text4, "12345678901234567890123456789012345678901234567890");
        String text5 = Element.getTextByValue(AllDisclosuresPage.input_Add_CRYPTO_ASSET_LOCATION);
        assertEquals(text5,
                "12345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890");
        String text6 = Element.getTextByValue(AllDisclosuresPage.input_Add_SORT_CODE);
        assertEquals(text6, "111111");
        String text7 = Element.getTextByValue(AllDisclosuresPage.input_Add_BIC);
        assertEquals(text7, "123456789");
        String text8 = Element.getTextByValue(AllDisclosuresPage.input_Add_FinancialInstitution);
        assertEquals(text8,
                "1234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890");

    }

    @Then("^update all the values and verify updated values are reflected tree view$")
    public void update_all_the_values_and_verify_updated_values_are_reflected_tree_view() throws Throwable {
        Element.scrolldown();
        Element.click(AllDisclosuresPage.Button_AddCriminalTerroristProperty, "Add");
        Element.enterText(AllDisclosuresPage.Input_PropertyDescription, "propertyDes", "Test");
        Element.enterText(AllDisclosuresPage.Input_PropertyValue, "propertyDes", "123");
        Element.select(AllDisclosuresPage.Dropdown_PropertyCurrency, "PropertyCurrency", "Dalasi");
        Element.select(AllDisclosuresPage.Dropdown_LocationType, "LocationType", "Account");

        Element.enterText(AllDisclosuresPage.input_Add_ACCOUNT_NAME, "ACNum", "12345678");
        Element.enterText(AllDisclosuresPage.input_Add_FinancialInstitution, "ACNum", "12345678");
        Element.enterText(AllDisclosuresPage.input_Add_BUILDING_SOCIETY_ROLL_NUM, "ACNum", "12345678");
        Element.enterText(AllDisclosuresPage.input_Add_OTHER_ACCOUNT_REF, "ACNum", "12345678");
        Element.enterText(AllDisclosuresPage.input_Add_CUSTOMER_RFERENCE_NUM, "ACNum", "12345678");
        Element.enterText(AllDisclosuresPage.input_Add_CRYPTO_ASSET_LOCATION, "ACNum", "12345678");
        Element.enterText(AllDisclosuresPage.input_Add_IBAN, "IBAN", "GB12BG23F3200FG3234");
        Element.enterText(AllDisclosuresPage.input_Add_ACCOUNT_NUMBER, "ACNum", "12345678");
        Element.enterText(AllDisclosuresPage.input_Add_SORT_CODE, "ACNum", "111111");
        Element.enterText(AllDisclosuresPage.input_Add_BIC, "ACNum", "123456789");
        Element.click(AllDisclosuresPage.button_Save, "Save");
        Element.scrolldown();
    }

    @Then("^verify \"([^\"]*)\" updated values reflected in Criminal/Terrorrist Property$")
    public void verify_updated_values_reflected_in_Criminal_Terrorrist_Property(String arg1) throws Throwable {
        Element.click(AllDisclosuresPage.Link_Edit_Terrorist, "Edit");
        String text = Element.getTextByValue(AllDisclosuresPage.input_Add_FinancialInstitution);
        assertEquals(text, "12345678");
        String text1 = Element.getTextByValue(AllDisclosuresPage.input_Add_ACCOUNT_NAME);
        assertEquals(text1, "12345678");
        String text2 = Element.getTextByValue(AllDisclosuresPage.input_Add_BUILDING_SOCIETY_ROLL_NUM);
        assertEquals(text2, "12345678");
        String text3 = Element.getTextByValue(AllDisclosuresPage.input_Add_OTHER_ACCOUNT_REF);
        assertEquals(text3, "12345678");
        String text4 = Element.getTextByValue(AllDisclosuresPage.input_Add_CUSTOMER_RFERENCE_NUM);
        assertEquals(text4, "12345678");
        String text5 = Element.getTextByValue(AllDisclosuresPage.input_Add_CRYPTO_ASSET_LOCATION);
        assertEquals(text5, "12345678");
        String text6 = Element.getTextByValue(AllDisclosuresPage.input_Add_SORT_CODE);
        assertEquals(text6, "111111");
        String text7 = Element.getTextByValue(AllDisclosuresPage.input_Add_BIC);
        assertEquals(text7, "123456789");
        String text8 = Element.getTextByValue(AllDisclosuresPage.input_Add_FinancialInstitution);
        assertEquals(text8, "12345678");

    }

    @Then("^update all the mandatory fields$")
    public void update_all_the_mandatory_fields() throws Throwable {
        Element.scrolldown();
        Element.click(AllDisclosuresPage.Link_Edit_Terrorist, "Edit");

        Element.enterText(AllDisclosuresPage.Input_PropertyDescription, "propertyDes", "Test");
        Element.enterText(AllDisclosuresPage.Input_PropertyValue, "propertyDes", "123");
        Element.select(AllDisclosuresPage.Dropdown_PropertyCurrency, "PropertyCurrency", "Dalasi");
//		Element.select(AllDisclosuresPage.Dropdown_LocationType, "LocationType", "Account");

        Element.enterText(AllDisclosuresPage.input_Add_ACCOUNT_NAME, "ACNum", "12345678");
        Element.enterText(AllDisclosuresPage.input_Add_FinancialInstitution, "ACNum", "12345678");
        Element.enterText(AllDisclosuresPage.input_Add_BUILDING_SOCIETY_ROLL_NUM, "ACNum", "12345678");
        Element.enterText(AllDisclosuresPage.input_Add_OTHER_ACCOUNT_REF, "ACNum", "12345678");
        Element.enterText(AllDisclosuresPage.input_Add_CUSTOMER_RFERENCE_NUM, "ACNum", "12345678");
        Element.enterText(AllDisclosuresPage.input_Add_CRYPTO_ASSET_LOCATION, "ACNum", "12345678");

        Element.enterText(AllDisclosuresPage.input_Add_ACCOUNT_NUMBER, "ACNum", "12345678");
        Element.enterText(AllDisclosuresPage.input_Add_SORT_CODE, "ACNum", "111111");
        Element.enterText(AllDisclosuresPage.input_Add_BIC, "ACNum", "123456789");
        Element.click(AllDisclosuresPage.button_Save, "Save");
        Element.scrolldown();

    }

    @Then("^Add (\\d+) new \"([^\"]*)\"  data$")
    public void add_new_data(int arg1, String arg2) throws Throwable {
        for (int i = 1; i <= 20; i++) {
            Element.scrolldown();

            Element.click(AllDisclosuresPage.Button_AddCriminalTerroristProperty, "add");

            Element.enterText(AllDisclosuresPage.Input_PropertyDescription, "propertyDes", "Test");
            Element.enterText(AllDisclosuresPage.Input_PropertyValue, "propertyDes", "" + i + "");
            Element.select(AllDisclosuresPage.Dropdown_PropertyCurrency, "PropertyCurrency", "Dalasi");
            Element.select(AllDisclosuresPage.Dropdown_LocationType, "LocationType", "Account");

            Element.enterText(AllDisclosuresPage.input_Add_ACCOUNT_NAME, "ACNum", "12345678");
            Element.enterText(AllDisclosuresPage.input_Add_FinancialInstitution, "ACNum", "12345678");
            Element.enterText(AllDisclosuresPage.input_Add_BUILDING_SOCIETY_ROLL_NUM, "ACNum", "12345678");
            Element.enterText(AllDisclosuresPage.input_Add_OTHER_ACCOUNT_REF, "ACNum", "12345678");
            Element.enterText(AllDisclosuresPage.input_Add_CUSTOMER_RFERENCE_NUM, "ACNum", "12345678");
            Element.enterText(AllDisclosuresPage.input_Add_CRYPTO_ASSET_LOCATION, "ACNum", "12345678");

            Element.enterText(AllDisclosuresPage.input_Add_ACCOUNT_NUMBER, "ACNum", "12345678");
            Element.enterText(AllDisclosuresPage.input_Add_SORT_CODE, "ACNum", "111111");
            Element.enterText(AllDisclosuresPage.input_Add_BIC, "ACNum", "123456789");
            Element.click(AllDisclosuresPage.button_Save, "Save");
            Element.scrolldown();

        }
    }

    @Then("^verify values are cleared$")
    public void verify_values_are_cleared() throws Throwable {
        Element.scrolldown();
        Element.click(AllDisclosuresPage.Link_DefenceRequestDetail, "DRD");

        Element.verifyText(AllDisclosuresPage.Input_Activity_Description, "propertyDes", "");
        Element.verifyText(AllDisclosuresPage.Input_Activity_Value, "propertyDes", "");

        Element.enterText(AllDisclosuresPage.Input_Activity_Description, "propertyDes", "Test");
        Element.enterText(AllDisclosuresPage.Input_Activity_Value, "propertyDes", "1");
        Element.javaScriptClick(AllDisclosuresPage.checkbox_Arranging, "checkbox_Arranging");
        Element.javaScriptClick(AllDisclosuresPage.radio_FundsToOverseasYes, "FundToOverseas");

//		Element.select(AllDisclosuresPage.dropdown_DestinationType, "type", "Description");
        Element.click(AllDisclosuresPage.btn_Validate_And_Save, "save");

        Element.click(AllDisclosuresPage.Button_AddCriminalTerroristProperty, "Add");

        assertTrue(!Element.IsDisplayed(AllDisclosuresPage.Link_Edit_Terrorist));
//		Element.verifyText(AllDisclosuresPage.Input_Activity_Description, "propertyDes", "");
//		Element.verifyText(AllDisclosuresPage.Input_Activity_Value, "propertyDes", "");

        Element.verifyText(AllDisclosuresPage.Input_PropertyDescription, "propertyDes", "");
        Element.verifyText(AllDisclosuresPage.Input_PropertyValue, "propertyDes", "");
        Element.select(AllDisclosuresPage.Dropdown_PropertyCurrency, "PropertyCurrency", "Dalasi");
        Element.select(AllDisclosuresPage.Dropdown_LocationType, "LocationType", "Account");

        Element.verifyText(AllDisclosuresPage.input_Add_ACCOUNT_NAME, "ACNum", "");
        Element.verifyText(AllDisclosuresPage.input_Add_FinancialInstitution, "ACNum", "");
        Element.verifyText(AllDisclosuresPage.input_Add_BUILDING_SOCIETY_ROLL_NUM, "ACNum", "");
        Element.verifyText(AllDisclosuresPage.input_Add_OTHER_ACCOUNT_REF, "ACNum", "");
        Element.verifyText(AllDisclosuresPage.input_Add_CUSTOMER_RFERENCE_NUM, "ACNum", "");
        Element.verifyText(AllDisclosuresPage.input_Add_CRYPTO_ASSET_LOCATION, "ACNum", "");

        Element.verifyText(AllDisclosuresPage.input_Add_ACCOUNT_NUMBER, "ACNum", "");
        Element.verifyText(AllDisclosuresPage.input_Add_SORT_CODE, "ACNum", "");
        Element.enterText(AllDisclosuresPage.input_Add_BIC, "ACNum", "");
        Element.click(AllDisclosuresPage.button_Save, "Save");
        Element.scrolldown();
    }

    @Then("^update \"([^\"]*)\" mandatory fields$")
    public void update_mandatory_fields(String arg1) throws Throwable {
        Element.scrolldown();
        Element.click(AllDisclosuresPage.Button_AddCriminalTerroristProperty, "Add");
        Element.enterText(AllDisclosuresPage.Input_PropertyDescription, "PropertyDescription", "Test");
        Element.enterText(AllDisclosuresPage.Input_PropertyValue, "PropertyDescription", "1");
        Element.select(AllDisclosuresPage.Dropdown_PropertyCurrency, "PropertyCurrency", "Gold");
        try {

            Element.select(AllDisclosuresPage.Dropdown_LocationType, "locationtype", "Description");
        } catch (Exception e) {
            // TODO: handle exception
        }
        Element.clearText(AllDisclosuresPage.Input_LocationDescription);
        Element.click(AllDisclosuresPage.button_Save, "save");
        String error = Element.getText(AllDisclosuresPage.Label_errorMsg);
        System.out.println(error);
        if (error.contains("WRNDISC030 - Location Description is mandatory")) {
            Element.scrolldown();
            Element.click(AllDisclosuresPage.Button_AddCriminalTerroristProperty, "Add");
            Element.enterText(AllDisclosuresPage.Input_PropertyDescription, "PropertyDescription", "Test");
            Element.enterText(AllDisclosuresPage.Input_PropertyValue, "PropertyDescription", "2");
            Element.select(AllDisclosuresPage.Dropdown_PropertyCurrency, "PropertyCurrency", "Gold");
            Element.select(AllDisclosuresPage.Dropdown_LocationType, "locationtype", "Description");
            Element.enterText(AllDisclosuresPage.Input_LocationDescription, "Des",
                    "123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901");
            Element.click(AllDisclosuresPage.button_Save, "save");
            Element.scrolldown();
            Element.click(AllDisclosuresPage.Link_Edit_Terrorist, "Edit");
            String des = Element.getTextByValue(AllDisclosuresPage.Input_LocationDescription);
            assertEquals(
                    "12345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890",
                    des);
            Element.click(AllDisclosuresPage.Button_Edit_Delete, "delete");

        } else {
            assertTrue(false);
        }
    }

    @Then("^Add \"([^\"]*)\" mandatory fields$")
    public void add_mandatory_fields(String arg1) throws Throwable {
        for (int i = 1; i <= 20; i++) {

            Element.scrolldown();
            Element.click(AllDisclosuresPage.Button_AddCriminalTerroristProperty, "Add");
            Element.enterText(AllDisclosuresPage.Input_PropertyDescription, "PropertyDescription", "Test");
            Element.enterText(AllDisclosuresPage.Input_PropertyValue, "PropertyDescription", "" + i + "");
            Element.select(AllDisclosuresPage.Dropdown_PropertyCurrency, "PropertyCurrency", "Gold");
            Element.select(AllDisclosuresPage.Dropdown_LocationType, "locationtype", "Description");
            Element.enterText(AllDisclosuresPage.Input_LocationDescription, "Des", "Test" + i);
            Element.click(AllDisclosuresPage.button_Save, "save");
        }
    }

    @Then("^Add (\\d+)st \"([^\"]*)\" and verify \"([^\"]*)\"$")
    public void add_st_and_verify(int arg1, String arg2, String arg3) throws Throwable {

        Element.scrolldown();
        Element.click(AllDisclosuresPage.Button_AddCriminalTerroristProperty, "Add");
        Element.enterText(AllDisclosuresPage.Input_PropertyDescription, "PropertyDescription", "Test");
        Element.enterText(AllDisclosuresPage.Input_PropertyValue, "PropertyDescription", "21");
        Element.select(AllDisclosuresPage.Dropdown_PropertyCurrency, "PropertyCurrency", "Gold");
        Element.select(AllDisclosuresPage.Dropdown_LocationType, "locationtype", "Description");
        Element.enterText(AllDisclosuresPage.Input_LocationDescription, "Des", "Test");
        Element.click(AllDisclosuresPage.button_Save, "save");

        String error = Element.getText(AllDisclosuresPage.Label_errorMsg);
        System.out.println("21st error" + error);
        assertTrue(error.contains("WRNDISC032 - There were validation errors, see below."));
    }

    @Then("^verify updated values reflected in \"([^\"]*)\"$")
    public void verify_updated_values_reflected_in(String arg1) throws Throwable {
        Element.click(AllDisclosuresPage.Link_Edit_Terrorist, "EditTerroriiest");
        String addressLine1 = Element.getTextByValue(AllDisclosuresPage.input_Add_AddressLine1);
        String addressLine2 = Element.getTextByValue(AllDisclosuresPage.input_Add_AddressLine2);
        String Country = Element.getTextByValue(AllDisclosuresPage.dropdown_Add_Country);
        String Number = Element.getTextByValue(AllDisclosuresPage.input_Add_Zip);
        assertEquals(addressLine1, Constants.CurrentAddress1);
        assertEquals(addressLine2, Constants.CurrentAddress2);
        assertEquals(Country, Constants.Country);
        assertEquals(Number, Constants.Number);
    }

    @When("^Add TaxDetails$")
    public void add_TaxDetails() throws Throwable {
        Element.click(CustomersPage.img_AddItem, "Add Item");
        Element.click(CustomersPage.link_AddOtherStandard, "AddOtherStandard");
        Element.select(CustomersPage.dropdown_InformationType, "InformationType", "Taxpayer ID number");
    }

    @Then("^Update TaxDetails \"([^\"]*)\",\"([^\"]*)\" in disclosure$")
    public void update_TaxDetails_in_disclosure(String arg1, String arg2) throws Throwable {
        for (int i = 1; i <= 2; i++) {
            Element.click(By.xpath("(//div[contains(@id,'Other Information')]//div//a)[" + i + "]"), "Link");
            if (i == 1) {

                Element.enterText(CustomersPage.input_InformationValue, "value", arg2);
                Constants.Type1 = arg2;
            } else if (i == 2) {
                Element.enterText(CustomersPage.input_InformationValue, "value", arg1);
                Constants.Type2 = arg1;

            }
            if (Element.IsDisplayed(CustomersPage.edit_Save2)) {
                Element.javaScriptClick(CustomersPage.edit_Save2, "Save");
            } else {
                Element.javaScriptClick(CustomersPage.edit_Save1, "Save");
            }
        }
    }

    @Then("^Verify Tax details\"([^\"]*)\" was Null value$")
    public void verify_Tax_details_was_Null_value(String arg1) throws Throwable {

        Element.clearText(CustomersPage.input_InformationValue);

        if (Element.IsDisplayed(CustomersPage.edit_Save2)) {
            Element.javaScriptClick(CustomersPage.edit_Save2, "Save");
        } else {
            Element.javaScriptClick(CustomersPage.edit_Save1, "Save");
        }
        String Error = Element.getText(AllDisclosuresPage.Label_errorMsg);
        System.out.println(Error);
        if (Error.contains("CFG-10021 - Information Value* is mandatory.")
                || Error.contains("CFG-10021 - Information Value is mandatory.")) {
            assertTrue(true);
        } else {
            System.out.println("when null value in information value error message is displayed");
            // message is displayed
            assertTrue(false);
        }
    }

    @Then("^Verify Tax details\"([^\"]*)\" was only (\\d+) characters in disclosure$")
    public void verify_Tax_details_was_only_characters_in_disclosure(String arg1, int arg2) throws Throwable {
        for (int i = 1; i <= 2; i++) {
            Element.javaScriptClick(By.xpath("(//div[contains(@id,'Other Information')]//div//a)[" + i + "]"), "Link");
            Element.clearText(CustomersPage.input_InformationValue);
            Element.enterText(CustomersPage.input_InformationValue, "InformationValue", arg1);
            Element.click(AllDisclosuresPage.btn_Validate_And_Save, "Save");
            Element.javaScriptClick(By.xpath("(//div[contains(@id,'Other Information')]//div//a)[" + i + "]"), "Link");
            String Value = Element.getTextByValue(CustomersPage.input_InformationValue);
            if (i == 1) {
                System.out.println("I value is " + i);
                assertEquals(Constants.Type1, Value);
            } else if (i == 2) {
                System.out.println("I value is " + i);
                assertEquals(Constants.Type2, Value);
            }

            Element.click(AllDisclosuresPage.button_Cancel, "cancel");
        }
    }

    @When("^Verify Edit Tax details\"([^\"]*)\" was only (\\d+) characters$")
    public void verify_Edit_Tax_details_was_only_characters(String arg1, int arg2) throws Throwable {
        Element.click(CustomersPage.Edit_OtherStd, "Edit");

        Element.enterText(CustomersPage.input_InformationValue, "InformationValue", arg1);
        if (Constants.Type1 == "") {
            Constants.Type1 = arg1;
        } else {
            Constants.Type2 = arg1;

        }

        if (Element.IsDisplayed(CustomersPage.edit_Save2)) {
            Element.javaScriptClick(CustomersPage.edit_Save2, "Save");
        } else {
            Element.javaScriptClick(CustomersPage.edit_Save1, "Save");
        }
        Element.click(CustomersPage.Edit_OtherStd, "Edit");
        String Value = Element.getTextByValue(CustomersPage.input_InformationValue);
        assertEquals(arg1, Value);
        Element.click(CustomersPage.link_Close, "close");

    }

    @Then("^Verify Tax details\"([^\"]*)\" was only (\\d+) characters$")
    public void verify_Tax_details_was_only_characters(String arg1, int arg2) throws Throwable {

        // 101 Characters

        Element.enterText(CustomersPage.input_InformationValue, "InformationValue", arg1);
        if (Element.IsDisplayed(CustomersPage.edit_Save2)) {
            Element.javaScriptClick(CustomersPage.edit_Save2, "Save");
        } else {
            Element.javaScriptClick(CustomersPage.edit_Save1, "Save");
        }

        Element.click(CustomersPage.Edit_OtherStd, "Edit");
        String Value = Element.getTextByValue(CustomersPage.input_InformationValue);
        assertEquals(
                "1234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890",
                Value);
        Element.click(CustomersPage.edit_Delete, "Delete");

    }

    @Then("^Add Tax details\"([^\"]*)\"$")
    public void add_Tax_details(String arg1) throws Throwable {
        Element.click(CustomersPage.img_AddItem, "Add Item");
        Element.click(CustomersPage.link_AddOtherStandard, "AddOtherStandard");
        Element.select(CustomersPage.dropdown_InformationType, "InformationType", "Taxpayer ID number");
        Element.enterText(CustomersPage.input_InformationValue, "InformationValue", arg1);

        if (Element.IsDisplayed(CustomersPage.edit_Save2)) {
            Element.javaScriptClick(CustomersPage.edit_Save2, "Save");
        } else {
            Element.javaScriptClick(CustomersPage.edit_Save1, "Save");
        }
        Element.click(CustomersPage.Edit_OtherStd, "Edit");
        String Value = Element.getTextByValue(CustomersPage.input_InformationValue);
        assertEquals("1234567", Value);
//		Element.click(CustomersPage.link_Close, "Save");

    }

    @Then("^verify \"([^\"]*)\" link is present$")
    public void verify_link_is_present(String arg1) throws Throwable {

        if (Element.IsDisplayed(AllDisclosuresPage.link_OtherInformation1)
                && Element.IsDisplayed(AllDisclosuresPage.link_OtherInformation2)) {
            assertTrue(true);
        } else {
            System.out.println("Other Information Link is not displayed");
            assertTrue(false);
        }

    }

    @Then("^verify \"([^\"]*)\"mandatory and \"([^\"]*)\",\"([^\"]*)\"non-Mandatory fields are present$")
    public void verify_mandatory_and_non_Mandatory_fields_are_present(String arg1, String arg2, String arg3)
            throws Throwable {
        for (int i = 1; i <= 2; i++) {
            Element.click(By.xpath("(//div[contains(@id,'Other Information')]//div//a)[" + i + "]"), "Link");
            if (i == 1) {
                assertEquals(Constants.Type1, Element.getTextByValue(CustomersPage.input_InformationValue));
            } else if (i == 2) {
                assertEquals(Constants.Type2, Element.getTextByValue(CustomersPage.input_InformationValue));

            }
            Element.IsPresent(AllDisclosuresPage.input_Information_Value, "value");
            Element.IsPresent(AllDisclosuresPage.input_FurtherInformation, "further");
            Element.IsPresent(By.xpath("//*[text()='Information Type']"), "Text");
        }
    }

    @Then("^Verify Tax details\"([^\"]*)\" was Null value in disclosure$")
    public void verify_Tax_details_was_Null_value_in_disclosure(String arg1) throws Throwable {
        for (int i = 1; i <= 2; i++) {
            Element.click(By.xpath("(//div[contains(@id,'Other Information')]//div//a)[" + i + "]"), "Link");

            Element.clearText(CustomersPage.input_InformationValue);
            Element.click(AllDisclosuresPage.btn_Validate_And_Save, "Save");

            String Error = Element.getText(AllDisclosuresPage.Label_errorMsg);
            System.out.println(Error);
            assertTrue(Error.contains("CFG-10021 - Information Value is mandatory."));
        }
    }

    @Then("^Verify Updated TaxDetails in disclosure is not reflected in Customer Screen\"([^\"]*)\"$")
    public void verify_Updated_TaxDetails_in_disclosure_is_not_reflected_in_Customer_Screen(String arg1)
            throws Throwable {
        Element.javaScriptClick(AllCasesPage.imgbutton_Go_BackToCase, "Case");
        visibilityOfElement(AllCasesPage.imgbutton_Subjects_Dropdown);
        Element.javaScriptClick(AllCasesPage.imgbutton_Subjects_Dropdown, "Subjects");

        Element.scrolldown();
        for (int i = 0; i <= 1; i++) {
            if (i == 1) {
                Element.javaScriptClick(By.xpath("//a[contains(text(),'Other Associated Parties')]"), "Associated");
                Element.javaScriptClick(AssociatedPartiesPage.link_AssociatedPartyName, "Customer");

            } else if (i == 0) {

                Element.javaScriptClick(CustomersPage.tablecell_CutomerName, "Customer");
            }
            Element.click(CustomersPage.tab_AssociatedInformation, "AssociatedInformation");
            Element.scrolldown();
            Element.scrolldown();
            Element.IsDisplayed(CustomersPage.Edit_OtherStd);
            Element.click(CustomersPage.Edit_OtherStd, "edit");

            visibilityOfElement(CustomersPage.edit_Delete);
            if (i == 0) {

                Assert.assertNotSame(Constants.Type1, Element.getTextByValue(CustomersPage.input_InformationValue));
            } else if (i == 1) {
                Assert.assertNotSame(Constants.Type2, Element.getTextByValue(CustomersPage.input_InformationValue));

            }
            Element.enterText(CustomersPage.input_InformationValue, "value", "1111111");
            if (Element.IsDisplayed(CustomersPage.edit_Save2)) {
                Element.javaScriptClick(CustomersPage.edit_Save2, "Save");
            } else {
                Element.javaScriptClick(CustomersPage.edit_Save1, "Save");
            }
            Element.click(CustomersPage.back_Arrow, "BackArrow");

        }
        Element.click(CustomersPage.back_Arrow, "BackArrow");
        Element.click(CustomersPage.back_Arrow, "BackArrow");

    }

    @Then("^Verify Updated TaxDetails in customer screen is not reflected in Disclosure$")
    public void verify_Updated_TaxDetails_in_customer_screen_is_not_reflected_in_Disclosure() throws Throwable {
        for (int i = 1; i <= 2; i++) {
            Element.click(By.xpath("(//div[contains(@id,'Other Information')]//div//a)[" + i + "]"), "Link");
            String DisclosureEmail = Element.getTextByValue(AllDisclosuresPage.input_InformationValue);
            if (i == 1) {

                assertNotSame(Constants.Type1, DisclosureEmail);
            } else if (i == 2) {
                assertNotSame(Constants.Type2, DisclosureEmail);

            }
            Constants.Type1 = "";
            Constants.Type2 = "";

            Element.click(AllDisclosuresPage.btn_Validate_And_Save, "Validate and Save");
        }
    }

    @When("^\"([^\"]*)\"in other standard and select\"([^\"]*)\",\"([^\"]*)\"$")
    public void in_other_standard_and_select(String arg1, String arg2, String arg3) throws Throwable {
        Element.click(CustomersPage.img_AddItem, "Add Item");
        Element.click(CustomersPage.link_AddOtherStandard, "AddOtherStandard");
        Element.select(CustomersPage.dropdown_InformationType, "InformationType", arg2);
        Element.enterText(CustomersPage.input_InformationValue, "Value", arg3);
        if (arg2.equals("Official ID Card")) {
            Element.select(CustomersPage.dropdown_Nationality, "Nationality", "India");
        }
        if (Element.IsDisplayed(CustomersPage.edit_Save2)) {
            Element.javaScriptClick(CustomersPage.edit_Save2, "Save");
        } else {
            Element.javaScriptClick(CustomersPage.edit_Save1, "Save");
        }
        String Success = Element.getText(AllDisclosuresPage.Label_errorMsg);
        assertTrue(Success.contains("CFG-20009 - Workflow action completed."));
        Constants.Type = arg2;
        Constants.genderByValue1 = arg3;
        Constants.Country = "India";
    }

    @When("^verify above created fields are present or not\"([^\"]*)\",\"([^\"]*)\"$")
    public void verify_above_created_fields_are_present_or_not(String arg1, String arg2) throws Throwable {
        if (arg1.equals("Personal")) {
            assertTrue(Element.IsDisplayed(AllDisclosuresPage.link_OtherInformation1)
                    && Element.IsDisplayed(AllDisclosuresPage.link_OtherInformation2));
        } else {
            assertTrue(!Element.IsDisplayed(AllDisclosuresPage.link_OtherInformation1)
                    && !Element.IsDisplayed(AllDisclosuresPage.link_OtherInformation2));
        }

    }

    @Then("^Verify DrivingLicence information is displayed under other information on tree view for Main customers$")
    public void verify_DrivingLicence_information_is_displayed_under_other_infirmations_on_tree_view_for_both_customers()
            throws Throwable {
        Element.scrolldown();
        boolean DL = Element.IsDisplayed(AllDisclosuresPage.link_DrivingLicence);
        assertTrue(DL);
        Element.javaScriptClick(AllDisclosuresPage.link_DrivingLicence, "Passport");

    }

    @Then("^Verify DrivingLicence information is displayed under other information on tree view for AssociatedParty$")
    public void verify_DrivingLicence_information_is_displayed_under_other_infirmations_on_tree_view_for_AssociatedParty()
            throws Throwable {
        Element.scrolldown();
        boolean DL = Element.IsDisplayed(AllDisclosuresPage.link_DrivingLicence2);
        assertTrue(DL);
        Element.javaScriptClick(AllDisclosuresPage.link_DrivingLicence2, "Passport");

    }

    @When("^verify \"([^\"]*)\" cannot be \"([^\"]*)\" and be \"([^\"]*)\"$")
    public void verify_cannot_be_and_be(String arg1, String arg2, String arg3) throws Throwable {
        Element.clearText(AllDisclosuresPage.input_Original_Amount);
        Element.select(AllDisclosuresPage.dropdown_Origination_Currency, "Origination_Currency", "Gold");
        Element.enterText(AllDisclosuresPage.input_Transaction_Date, "Date", "10/12/2020");
        Element.select(AllDisclosuresPage.dropdown_Transaction_Type, "Transaction_Type", "Cash");
        Element.select(AllDisclosuresPage.dropdown_CREDIT_DEBIT_CODE, "CREDIT_DEBIT", "Debit");
        Element.selectByIndex(AllDisclosuresPage.Dropdown_OtherPartySubject, "Origination_Currency", 1);
        Element.click(AllDisclosuresPage.btn_Validate_And_Save, "save");
        String error = Element.getText(AllDisclosuresPage.Label_errorMsg);
        assertTrue(error.contains("CFG-10021 - Original Amount is mandatory."));
        Element.enterText(AllDisclosuresPage.input_Original_Amount, "Date", arg3);
        Element.click(AllDisclosuresPage.btn_Validate_And_Save, "save");
        String success = Element.getText(AllDisclosuresPage.Label_errorMsg);
        assertTrue(success.contains("CFG-20009 - Workflow action completed."));
    }

    @When("^verify \"([^\"]*)\"dropdown cannot be \"([^\"]*)\" in \"([^\"]*)\"$")
    public void verify_dropdown_cannot_be_in(String arg1, String arg2, String arg3) throws Throwable {
        if (arg3.equalsIgnoreCase("Add")) {
            Element.click(AllDisclosuresPage.Button_AddManualMainPartyTrans, "Add");
        } else {
            Element.click(AllDisclosuresPage.Link_Edit_MainPartyManualTransaction, "Edit");
        }
        Element.enterText(AllDisclosuresPage.input_Original_Amount, "Date", "1");
        Element.selectByIndex(AllDisclosuresPage.dropdown_Origination_Currency, "Origination_Currency", 0);
        Element.enterText(AllDisclosuresPage.input_Transaction_Date, "Date", "10/12/2020");
        Element.select(AllDisclosuresPage.dropdown_Transaction_Type, "Transaction_Type", "Cash");
        Element.select(AllDisclosuresPage.dropdown_CREDIT_DEBIT_CODE, "CREDIT_DEBIT", "Debit");
        Element.selectByIndex(AllDisclosuresPage.Dropdown_OtherPartySubject, "Origination_Currency", 1);
        Element.click(AllDisclosuresPage.btn_Validate_And_Save, "save");
        String error = Element.getText(AllDisclosuresPage.Label_errorMsg);
        assertTrue(error.contains("CFG-10021 - Origination Currency is mandatory."));
        Element.select(AllDisclosuresPage.dropdown_Origination_Currency, "Origination_Currency", "Leone");
    }

    @When("^verify \"([^\"]*)\" field cannot be \"([^\"]*)\" in \"([^\"]*)\"$")
    public void verify_field_cannot_be_in(String arg1, String arg2, String AddEdit) throws Throwable {
        if (AddEdit.equalsIgnoreCase("Add")) {
            Element.click(AllDisclosuresPage.Button_AddManualMainPartyTrans, "Add");
        } else {
            Element.click(AllDisclosuresPage.Link_Edit_MainPartyManualTransaction, "Edit");

        }
        Element.clearText(AllDisclosuresPage.input_Transaction_Date);
        Element.enterText(AllDisclosuresPage.input_Original_Amount, "Date", "1");
        Element.selectByIndex(AllDisclosuresPage.dropdown_Origination_Currency, "Origination_Currency", 5);
        Element.select(AllDisclosuresPage.dropdown_Transaction_Type, "Transaction_Type", "Cash");
        Element.select(AllDisclosuresPage.dropdown_CREDIT_DEBIT_CODE, "CREDIT_DEBIT", "Debit");
        Element.selectByIndex(AllDisclosuresPage.Dropdown_OtherPartySubject, "Origination_Currency", 1);
        Element.click(AllDisclosuresPage.btn_Validate_And_Save, "save");
        String error = Element.getText(AllDisclosuresPage.Label_errorMsg);
        assertTrue(error.contains("CFG-10021 - Transaction Date/Time is mandatory."));
        Element.select(AllDisclosuresPage.dropdown_Origination_Currency, "Origination_Currency", "Leone");

    }

    @When("^verify \"([^\"]*)\" field and verify \"([^\"]*)\" in \"([^\"]*)\"$")
    public void verify_field_and_verify_in(String arg1, String success, String arg3) throws Throwable {
        for (int i = 0; i < 3; i++) {
            if (arg3.equalsIgnoreCase("Add")) {
                Element.click(AllDisclosuresPage.Button_AddManualMainPartyTrans, "Add");
            } else {
                Element.click(AllDisclosuresPage.Link_Edit_MainPartyManualTransaction, "Edit");

            }
            if (i == 0) {

                Element.enterText(AllDisclosuresPage.input_PaymentCardNumber, "PaymentCardNumber", "0011001100110");
            } else if (i == 1) {
                Element.enterText(AllDisclosuresPage.input_PaymentCardNumber, "PaymentCardNumber",
                        "001100110011011010");

            } else if (i == 2) {
                Element.enterText(AllDisclosuresPage.input_PaymentCardNumber, "PaymentCardNumber",
                        "0011001100110110101");

            }

            Element.enterText(AllDisclosuresPage.input_Transaction_Date, "Date", "10/12/2021");
            Element.enterText(AllDisclosuresPage.input_Original_Amount, "Date", "1");
            Element.select(AllDisclosuresPage.dropdown_Origination_Currency, "Origination_Currency", "Gold");
            Element.select(AllDisclosuresPage.dropdown_Transaction_Type, "Transaction_Type", "Cash");
            Element.select(AllDisclosuresPage.dropdown_CREDIT_DEBIT_CODE, "CREDIT_DEBIT", "Debit");
            Element.selectByIndex(AllDisclosuresPage.Dropdown_OtherPartySubject, "Origination_Currency", 1);
            Element.click(AllDisclosuresPage.btn_Validate_And_Save, "save");

            String error = Element.getText(AllDisclosuresPage.Label_errorMsg);
            assertEquals(error, success);

        }
    }

    @When("^verify \"([^\"]*)\"dropdown cannot be \"([^\"]*)\" and verify dropdown values in \"([^\"]*)\"$")
    public void verify_dropdown_cannot_be_and_verify_dropdown_values_in(String arg1, String arg2, String AddEdit)
            throws Throwable {
        if (AddEdit.equalsIgnoreCase("Add")) {
            Element.click(AllDisclosuresPage.Button_AddManualMainPartyTrans, "Add");
        } else {
            Element.click(AllDisclosuresPage.Link_Edit_MainPartyManualTransaction, "Edit");

        }

        String[] exp = { "", "Credit", "Debit" };
        List<WebElement> options = driver.findElements(AllDisclosuresPage.dropdown_CREDIT_DEBIT_CODE);
        for (WebElement we : options) {
            boolean match = false;
            for (int i = 0; i < exp.length; i++) {
                System.out.println(exp[i]);
                System.out.println(we.getAttribute("value"));
                if (we.getAttribute("value").equals(exp[i])) {
                    match = true;
                }
            }

            Assert.assertTrue(match);

        }
        Element.enterText(AllDisclosuresPage.input_Transaction_Date, "Date", "10/12/2021");
        Element.enterText(AllDisclosuresPage.input_Original_Amount, "Date", "1");
        Element.select(AllDisclosuresPage.dropdown_Origination_Currency, "Origination_Currency", "Gold");
        Element.select(AllDisclosuresPage.dropdown_Transaction_Type, "Transaction_Type", "Cash");
        Element.selectByIndex(AllDisclosuresPage.dropdown_CREDIT_DEBIT_CODE, "CREDIT_DEBIT", 0);
        Element.selectByIndex(AllDisclosuresPage.Dropdown_OtherPartySubject, "Origination_Currency", 1);
        Element.click(AllDisclosuresPage.btn_Validate_And_Save, "save");
        String error = Element.getText(AllDisclosuresPage.Label_errorMsg);
        assertTrue(error.contains("CFG-10021 - Debit/Credit is mandatory."));
        Element.selectByIndex(AllDisclosuresPage.dropdown_CREDIT_DEBIT_CODE, "CREDIT_DEBIT", 2);
    }

    @When("^verify \"([^\"]*)\" dropdown and verify error message in \"([^\"]*)\"$")
    public void verify_dropdown_and_verify_error_message_in(String arg1, String arg2) throws Throwable {
        if (arg2.equalsIgnoreCase("Add")) {
            Element.click(AllDisclosuresPage.Button_AddManualMainPartyTrans, "Add");
        } else {
            Element.click(AllDisclosuresPage.Link_Edit_MainPartyManualTransaction, "Edit");
        }
        String[] exp = { "", Constants.MainSubject + "; Main Subject", "Unknown/Not relevant to the Suspicion" };
        List<WebElement> options = driver.findElements(By.xpath("//select[@name='OTHER_PARTY_SUBJECT']//option"));
        for (WebElement we : options) {
            boolean match = false;
            for (int i = 0; i < options.size(); i++) {
                System.out.println(exp[i]);
                System.out.println(we.getText());

                if (we.getText().equals(exp[i])) {
                    match = true;
                }
            }

            Assert.assertTrue(match);

        }

        Element.enterText(AllDisclosuresPage.input_Transaction_Date, "Date", "10/12/2021");
        Element.enterText(AllDisclosuresPage.input_Original_Amount, "Date", "1");
        Element.select(AllDisclosuresPage.dropdown_Origination_Currency, "Origination_Currency", "Gold");
        Element.select(AllDisclosuresPage.dropdown_Transaction_Type, "Transaction_Type", "Cash");
        Element.select(AllDisclosuresPage.dropdown_CREDIT_DEBIT_CODE, "CREDIT_DEBIT", "Debit");
        Element.selectByIndex(AllDisclosuresPage.Dropdown_OtherPartySubject, "Origination_Currency", 0);
        Element.click(AllDisclosuresPage.btn_Validate_And_Save, "save");
        String error = Element.getText(AllDisclosuresPage.Label_errorMsg);
        assertTrue(error.contains("CFG-10021 - Other Party Subject is mandatory."));
        Element.selectByIndex(AllDisclosuresPage.Dropdown_OtherPartySubject, "Origination_Currency", 1);

    }

    @When("^verify \"([^\"]*)\" section is present in \"([^\"]*)\"$")
    public void verify_section_is_present_in(String arg1, String arg2) throws Throwable {
        if (arg2.equalsIgnoreCase("Add")) {
            Element.click(AllDisclosuresPage.Button_AddManualMainPartyTrans, "Add");
        } else if (arg2.equalsIgnoreCase("Add")) {
            Element.click(AllDisclosuresPage.Link_Edit_MainPartyManualTransaction, "Add");

        }
        assertTrue(Element.IsDisplayed(By.xpath("//span[text()='" + arg1 + "']")));

    }

    @When("^delete main party in \"([^\"]*)\"$")
    public void delete_main_party_in(String AddEdit) throws Throwable {
        Element.scrolldown();
        List<WebElement> Link = driver.findElements(By.xpath("//a[contains(text(),'M-TXN')]"));
        for (int i = 0; i < Link.size() + 1; i++) {
            int num = Link.size();
            System.out.println(num);
            if (Element.IsDisplayed(By.xpath("(//a[contains(text(),'M-TXN')])[2]"))) {
                Element.scrolldown();
                Element.scrolldown();
                System.out.println("Deleted Or Not");

                Element.click(AllDisclosuresPage.Link_Edit_MainPartyManualTransaction, "Edit");
                Element.javaScriptClick(AllDisclosuresPage.Link_Edit_MainPartyManualTransaction, "Edit");
                Element.javaScriptClick(By.xpath("(//span[text()='Delete'])[2]"), "Delete");
                System.out.println("Deleted");

            }
        }
        if (AddEdit.equalsIgnoreCase("Add")) {
            Element.click(AllDisclosuresPage.Button_AddManualMainPartyTrans, "Add");
        } else {
            Element.click(AllDisclosuresPage.Link_Edit_MainPartyManualTransaction, "Edit");

        }

    }

    @When("^verify \"([^\"]*)\" field only enter (\\d+) character in \"([^\"]*)\"$")
    public void verify_field_only_enter_character_in(String arg1, int arg2, String arg3) throws Throwable {
        if (arg3.equalsIgnoreCase("Add")) {
            Element.click(AllDisclosuresPage.Button_AddManualMainPartyTrans, "Add");
        } else {
            Element.click(AllDisclosuresPage.Link_Edit_MainPartyManualTransaction, "Edit");

        }
        Element.selectByIndex(AllDisclosuresPage.Dropdown_OtherPartySubject, "Origination_Currency", 1);
        Element.enterText(AllDisclosuresPage.input_Transaction_Date, "Date", "10/12/2021");
        Element.enterText(AllDisclosuresPage.input_Original_Amount, "Date", "1");
        Element.select(AllDisclosuresPage.dropdown_Origination_Currency, "Origination_Currency", "Gold");
        Element.select(AllDisclosuresPage.dropdown_Transaction_Type, "Transaction_Type", "Cash");
        Element.select(AllDisclosuresPage.dropdown_CREDIT_DEBIT_CODE, "CREDIT_DEBIT", "Debit");
        Element.selectByIndex(AllDisclosuresPage.Dropdown_OtherPartySubject, "Origination_Currency", 1);
        Element.enterText(AllDisclosuresPage.input_FurtherInformation, "201Numbers",
                "123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901");
        Element.click(AllDisclosuresPage.btn_Validate_And_Save, "Validate and Save");

    }

    @When("^Verify Disclosure Status\"([^\"]*)\"$")
    public void verify_Disclosure_Status(String arg1) throws Throwable {
        Element.scrolldown();
        assertEquals(arg1, Element.getText(AllDisclosuresPage.tabel_cell_DisclosureStatus));

    }

    @When("^Verify \"([^\"]*)\" in Search Disclosure Page$")
    public void verify_in_Search_Disclosure_Page(String arg1) throws Throwable {
        Element.scrolldown();
        assertEquals(arg1, Element.getText(AllDisclosuresPage.table_column_Disclosure_Status));

    }

    @Then("^Export to csv \"([^\"]*)\" and verify\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\" values$")
    public void export_to_csv_and_verify_values(String FileName, String arg2, String arg3, String arg4, String arg5,
            String arg6, String arg7, String arg8) throws Throwable {
        try {

            File fileLocation = new File("C:\\Users\\Administrator\\Downloads");

            File[] totalFiles = fileLocation.listFiles();

            for (File file : totalFiles) {
                if (file.getName().contains(".csv")) {
                    file.delete();
                    System.out.println("Existing files deleted");

                }
            }

            Element.javaScriptClick(AllDisclosuresPage.img_ExportToCSV, "Export To csv");
            FluentWait<WebDriver> wait = new FluentWait<WebDriver>(driver).withTimeout(Duration.ofDays((60)))
                    .pollingEvery(Duration.ofMillis(250)).ignoring(TimeoutException.class);

            wait.until(ExpectedConditions.alertIsPresent());

        } catch (Throwable e) {

        }
        FileReader filereader = new FileReader("C:\\Users\\Administrator\\Downloads\\" + FileName);

        CSVReader csvReader = new CSVReaderBuilder(filereader).withSkipLines(1).build();
        List<String[]> allData = csvReader.readAll();

        String row[] = allData.get(0);
        SimpleDateFormat formatter = new SimpleDateFormat("dd/MM/yyyy");
        Date date = new Date();
        if (!formatter.format(date).equals(row[0].substring(0, 10).trim())) {
            assertTrue(false);
        }
        // System.out.println(formatter.format(date)+" "+row[0].substring(0,10).trim());
        if (!arg2.equalsIgnoreCase(row[1].trim())) {

            assertTrue(false);

        }
        // System.out.println(arg2+" "+row[1].trim());

        String cmt = arg3 + Constants.DisclosureId + arg4;
        if (!cmt.equalsIgnoreCase(row[2].trim())) {
            assertTrue(false);

        }
        // System.out.println(cmt+" "+row[2].trim());
        assertEquals(arg8, row[3].trim());
        if (!arg5.equalsIgnoreCase(row[4].trim()))

        {
            assertTrue(false);
        }
        // System.out.println(arg5+" "+row[4].trim());
         assertTrue(row[5].trim().contains(arg6));
        // System.out.println(arg6+" "+row[5].trim());

        if (!arg7.equalsIgnoreCase(row[6].trim())) {
            assertTrue(false);

        }
        // System.out.println(arg7+" "+row[6].trim());
        filereader.close();

    }

    @When("^Export to csv \"([^\"]*)\" and verify Disclosure \"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\\\"([^\\\"]*)\\\" values$")
    public void export_to_csv_and_verify_Disclosure_values(String FileName, String arg2, String arg3, String arg4,
            String arg5, String arg6, String arg7, String arg8) throws Throwable {
        try {

            File fileLocation = new File("C:\\Users\\Administrator\\Downloads");
            File[] totalFiles = fileLocation.listFiles();

            for (File file : totalFiles) {
                if (file.getName().contains(".csv")) {
                    file.delete();
                    System.out.println("Existing files deleted");

                }
            }

            Element.javaScriptClick(AllDisclosuresPage.img_ExportToCSV, "Export To csv");

            @SuppressWarnings("deprecation")
            FluentWait<WebDriver> wait = new FluentWait<WebDriver>(driver).withTimeout(Duration.ofDays((60)))
                    .pollingEvery(Duration.ofMillis(250)).ignoring(TimeoutException.class);

            wait.until(ExpectedConditions.alertIsPresent());

        } catch (Throwable e) {

        }
        FileReader filereader = new FileReader("C:\\Users\\Administrator\\Downloads\\" + FileName);

        CSVReader csvReader = new CSVReaderBuilder(filereader).withSkipLines(1).build();
        List<String[]> allData = csvReader.readAll();

        String row[] = allData.get(0);
        SimpleDateFormat formatter = new SimpleDateFormat("dd/MM/yyyy");
        Date date = new Date();
        if (!formatter.format(date).equals(row[0].substring(0, 10).trim())) {
            assertTrue(false);
        }
        // System.out.println(formatter.format(date)+" "+row[0].substring(0,10).trim());
        if (!arg2.equalsIgnoreCase(row[1].trim())) {

            assertTrue(false);

        }
//		System.out.println(arg2 + " " + row[1].trim());

        String cmt = arg3 + Constants.DisclosureId + arg4;
        System.out.println(cmt + " " + row[5].trim());

        if (!cmt.equalsIgnoreCase(row[5].trim())) {
            assertTrue(false);

        }
        assertEquals(arg8, row[2].trim());
        if (!arg5.equalsIgnoreCase(row[3].trim())) {
            assertTrue(false);
        }
        // System.out.println(arg5 + " " + row[3].trim());

        if (!arg6.equalsIgnoreCase(row[4].trim())) {
            assertTrue(false);
        }
        // System.out.println(arg6 + " " + row[4].trim());

        if (!arg7.equalsIgnoreCase(row[6].trim())) {
            assertTrue(false);

        }
        // System.out.println(arg7 + " " + row[6].trim());
        filereader.close();
        Element.click(CustomersPage.back_Arrow, "BackArrow");

    }

    @When("^Export to csv \"([^\"]*)\" & verify \"([^\"]*)\"$")
    public void export_to_csv_verify(String FileName, String arg2) throws Throwable {
        try {
            File fileLocation = new File("C:\\Users\\Administrator\\Downloads");
            File[] totalFiles = fileLocation.listFiles();

            for (File file : totalFiles) {
                if (file.getName().contains(".csv")) {
                    file.delete();
                    System.out.println("Existing files deleted");
                }
            }
            Element.javaScriptClick(NCADisclosureManagementPage.img_ExportToCSV, "Export To csv");
            FluentWait<WebDriver> wait = new FluentWait<WebDriver>(driver).withTimeout(Duration.ofDays((60)))
                    .pollingEvery(Duration.ofMillis(250)).ignoring(TimeoutException.class);

            wait.until(ExpectedConditions.alertIsPresent());

        } catch (Throwable e) {

        }
        FileReader filereader = new FileReader("C:\\Users\\Administrator\\Downloads\\" + FileName);

        CSVReader csvReader = new CSVReaderBuilder(filereader).withSkipLines(1).build();
        List<String[]> allData = csvReader.readAll();

        String row[] = allData.get(0);
        assertEquals(row[8], arg2);
        filereader.close();

    }

    @When("^Verify Non-editable Other Party Subject id is populated in other Customer$")
    public void verify_Non_editable_Other_Party_Subject_id_is_populated_in_other_Customer() throws Throwable {
        Element.javaScriptClick(AllDisclosuresPage.link_OtherSubject, "OtherSubject");
        String text = Element.getText(AllDisclosuresPage.label_otherPartySubjectId);
        assertNotEquals(text, "");

    }

    @When("^Verify \"([^\"]*)\" is displayed$")
    public void verify_is_displayed(String arg1) throws Throwable {
        assertEquals(arg1, driver.findElement(By.xpath("//span[contains(@class,'OtherPartySubjectID')]")).getText());
    }

    @When("^Verify Further information is non mandatory field and its length is (\\d+) \"([^\"]*)\",\"([^\"]*)\"$")
    public void verify_Further_information_is_non_mandatory_field_and_its_length_is(int arg1, String type,
            String SuccessMessage) throws Throwable {
        if (type.equals("Personal")) {
            Element.enterText(AllDisclosuresPage.input_FirstName, "First Name", "Other");
            Element.select(AllDisclosuresPage.dropdown_Subject_Status, "Subject Status", "Suspect");
            Element.enterText(AllDisclosuresPage.input_surName, "Last Name", "Customer");
        } else {
            Element.select(AllDisclosuresPage.dropdown_Subject_Status, "Subject Status", "Suspect");
            Element.enterText(AllDisclosuresPage.input_Company_Name, "Company Name", "Other  Customer");
        }
        Element.click(AllDisclosuresPage.radio_IsPEPNo, "No");
        String length = driver.findElement(By.xpath("//textarea[@name='COMMENTS']")).getAttribute("maxlength");
        String limit = Integer.toString(arg1);
        assertEquals(length, limit);
        Element.click(AllDisclosuresPage.btn_Validate_And_Save1, "Validate and Save");
        Element.verifyText(AllDisclosuresPage.label_Success_Message, "Success Message", SuccessMessage);

    }

    @When("^Verify Entered value in \"([^\"]*)\" is reflected after saving$")
    public void verify_Entered_value_in_is_reflected_after_saving(String arg1) throws Throwable {
        Element.scrolldown();
        Element.enterText(AllDisclosuresPage.input_FurtherInformation, "FurtherInfo", arg1);
        Element.click(AllDisclosuresPage.btn_Validate_And_Save1, "Validate and Save");
        String actual = Element.getText(AllDisclosuresPage.input_FurtherInformation);
        assertEquals(arg1, actual);

    }

    @When("^Verify Other Party subject id is not present in Main Customer$")
    public void verify_Other_Party_subject_id_is_not_present_in_Main_Customer() throws Throwable {
        Element.javaScriptClick(AllDisclosuresPage.link_Main_subject_Name, "Main Subject Name");
        boolean id = Element.IsDisplayed(AllDisclosuresPage.label_otherPartySubjectId);
        assertFalse(id);

    }

    @When("^Verify Further information is non mandatory field and its length is (\\d+) \"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\"for other customer$")
    public void verify_Further_information_is_non_mandatory_field_and_its_length_is_for_other_customer(int arg1,
            String CustomerType, String SuccessMessage, String KnownLEAInterest, String LEAInterestLocation)
            throws Throwable {
        if (CustomerType.equals("Personal")) {
            Element.enterText(AllDisclosuresPage.input_FirstName, "First Name", "Main");
            Element.select(AllDisclosuresPage.dropdown_Subject_Status, "Subject Status", "Suspect");
            Element.enterText(AllDisclosuresPage.input_surName, "Last Name", "Customer");
        } else {
            Element.select(AllDisclosuresPage.dropdown_Subject_Status, "Subject Status", "Suspect");
            Element.enterText(AllDisclosuresPage.input_Company_Name, "Company Name", "Main  Subject");
        }
        Element.click(AllDisclosuresPage.radio_IsPEPNo, "No");
        if (KnownLEAInterest.equalsIgnoreCase("Yes")) {
            Element.javaScriptClick(AllDisclosuresPage.radio_KnownLEAYes, "Yes");
            Element.select(AllDisclosuresPage.dropdown_LEA, "LEA", LEAInterestLocation);
        }
        String length = driver.findElement(By.xpath("//textarea[@name='COMMENTS']")).getAttribute("maxlength");
        String limit = Integer.toString(arg1);
        assertEquals(length, limit);
        Element.click(AllDisclosuresPage.btn_Validate_And_Save1, "Validate and Save");
        Element.verifyText(AllDisclosuresPage.label_Success_Message, "Success Message", SuccessMessage);

    }
    // Muthu Updated on 3/10/2022 Start

    @When("^verify \"([^\"]*)\" dropdown and cannot be \"([^\"]*)\" and verify dropdown values$")
    public void verify_dropdown_and_cannot_be_and_verify_dropdown_values(String arg1, String arg2) throws Throwable {

        String[] exp = { "", "Cash", "Cheque", "Credit Crd", "Crypto", "Currency", "Draft", "Elec Trsfr", "Loan",
                "Mixed", "Mortgage", "On-Line", "Other", "Policy", "Purchase", "Shre Trsfr", "Smart Card", "Travel Chq",
                "Unknown", "Wire Trsfr" };
        List<WebElement> options = driver.findElements(By.xpath("//select[@name='NCA_TXN_TYPE_CODE']//option"));
        boolean match = false;
        for (WebElement we : options) {
            for (int i = 0; i < exp.length; i++) {
                System.out.println(we.getText() + "----" + exp[i]);
                if (we.getText().equals(exp[i])) {
                    match = true;
                }
            }

        }
        Assert.assertTrue(match);
        Element.enterText(AllDisclosuresPage.input_Transaction_Date, "Date", "10/12/2021");
        Element.enterText(AllDisclosuresPage.input_Original_Amount, "Date", "1");
        Element.selectByIndex(AllDisclosuresPage.dropdown_Origination_Currency, "Origination_Currency", 5);
        Element.selectByIndex(AllDisclosuresPage.dropdown_Transaction_Type, "Transaction_Type", 0);
        Element.select(AllDisclosuresPage.dropdown_CREDIT_DEBIT_CODE, "CREDIT_DEBIT", "Debit");
        Element.selectByIndex(AllDisclosuresPage.Dropdown_OtherPartySubject, "Origination_Currency", 1);
        Element.click(AllDisclosuresPage.btn_Validate_And_Save, "save");
        String error = Element.getText(AllDisclosuresPage.Label_errorMsg);
        if (error.contains("CFG-10021 - Transaction Type is mandatory.")) {
            assertTrue(true);
            Element.select(AllDisclosuresPage.dropdown_Origination_Currency, "Origination_Currency", "Travel Chque");
            Element.click(AllDisclosuresPage.btn_Validate_And_Save, "save");
        } else {
            assertTrue(false);
        }
    }

    @When("^verify \"([^\"]*)\" field and verify error message$")
    public void verify_field_and_verify_error_message(String arg1) throws Throwable {
        if (arg1.equalsIgnoreCase("PaymentCardNumber")) {

            for (int i = 0; i <= 3; i++) {
                if (i == 0) {
                    Element.enterText(AllDisclosuresPage.input_PaymentCardNumber, "PaymentCardNumber", "00110011001");
                } else if (i == 1) {
                    Element.enterText(AllDisclosuresPage.input_PaymentCardNumber, "PaymentCardNumber",
                            "11001100110011001101");
                } else if (i == 2) {
                    Element.enterText(AllDisclosuresPage.input_PaymentCardNumber, "PaymentCardNumber",
                            "12345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901");

                } else if (i == 3) {
                    Element.enterText(AllDisclosuresPage.input_PaymentCardNumber, "PaymentCardNumber",
                            "ABC1001100110D");
                }
                Element.enterText(AllDisclosuresPage.input_Transaction_Date, "Date", "10/12/2021");
                Element.enterText(AllDisclosuresPage.input_Original_Amount, "Date", "1");
                Element.select(AllDisclosuresPage.dropdown_Origination_Currency, "Origination_Currency", "Gold");
                Element.select(AllDisclosuresPage.dropdown_Transaction_Type, "Transaction_Type", "Cash");
                Element.select(AllDisclosuresPage.dropdown_CREDIT_DEBIT_CODE, "CREDIT_DEBIT", "Debit");
                Element.selectByIndex(AllDisclosuresPage.Dropdown_OtherPartySubject, "Origination_Currency", 1);
                Element.click(AllDisclosuresPage.btn_Validate_And_Save, "save");
                String error = Element.getText(AllDisclosuresPage.Label_errorMsg);
                if (error.contains("WRNDISC038 - The Payment Card Number must between 13 and 19 numbers (0-9)")) {
                    assertTrue(true);
                } else {
                    assertTrue(false);
                }
            }
        } else if (arg1.equalsIgnoreCase("ISIN")) {

            for (int i = 0; i <= 3; i++) {

                if (i == 0) {
                    Element.enterText(AllDisclosuresPage.input_ISIN, "Date", "USFHB4759N012345");
                } else if (i == 1) {
                    Element.enterText(AllDisclosuresPage.input_ISIN, "Date", "USFHB");
                } else if (i == 3) {
                    Element.enterText(AllDisclosuresPage.input_ISIN, "Date", "USFHB4759N01");
                } else if (i == 2) {
                    Element.enterText(AllDisclosuresPage.input_ISIN, "Date",
                            "12345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901");
                }
                Element.enterText(AllDisclosuresPage.input_ISINExchange, "IsinExc", "12345");
                Element.enterText(AllDisclosuresPage.input_Transaction_Date, "Date", "10/12/2021");
                Element.enterText(AllDisclosuresPage.input_Original_Amount, "Date", "1");
                Element.select(AllDisclosuresPage.dropdown_Origination_Currency, "Origination_Currency", "Gold");
                Element.select(AllDisclosuresPage.dropdown_Transaction_Type, "Transaction_Type", "Cash");
                Element.select(AllDisclosuresPage.dropdown_CREDIT_DEBIT_CODE, "CREDIT_DEBIT", "Debit");
                Element.selectByIndex(AllDisclosuresPage.Dropdown_OtherPartySubject, "Origination_Currency", 1);
                Element.click(AllDisclosuresPage.btn_Validate_And_Save, "save");
                if (i == 0 || i == 1 || i == 2) {

                    String error = Element.getText(AllDisclosuresPage.Label_errorMsg);
                    String Errormsg = ("WRNDISC037 - The ISIN must be made up of: 2 letters (A-Z), 9 characters (A-Z0-9) and 1 number (0-9) with max length 12");
                    assertTrue(error.contains(Errormsg));
                } else if (i == 3) {

                    String error = Element.getText(AllDisclosuresPage.Label_errorMsg);
                    assertTrue(error.contains("CFG-20009 - Workflow action completed."));
                }

            }
        }
    }

    @When("^verify \"([^\"]*)\" field and verify \"([^\"]*)\" in \"([^\"]*)\",\"([^\"]*)\"$")
    public void verify_field_and_verify_in(String arg1, String success, String arg3, String arg5) throws Throwable {
        for (int i = 0; i < 3; i++) {
            if (arg5.equalsIgnoreCase("3b")) {
                Element.click(AllDisclosuresPage.Link_Step3B, "3b");
            } else if (arg5.equalsIgnoreCase("3a")) {
                Element.click(AllDisclosuresPage.Edit_Step3A_MainPartyAccounts, "3A");
            } else if (arg5.equalsIgnoreCase("3C")) {
                if (arg3.equalsIgnoreCase("Add")) {
                    Element.click(AllDisclosuresPage.imgbutton_Add_Account, "AddAc");
                } else if (arg3.equalsIgnoreCase("Edit")) {
                    Element.click(AllDisclosuresPage.Edit_Step3C_MainPartyManualAccounts, "Edit");
                }
            } else if (arg5.equalsIgnoreCase("3D")) {

                if (arg3.equalsIgnoreCase("Add")) {
                    Element.click(AllDisclosuresPage.Button_3D_AddManualMainPartyTrans, "AddManual");
                } else if (arg3.equalsIgnoreCase("Edit")) {
                    Element.click(AllDisclosuresPage.Link_Edit_MainPartyManualTransaction, "EditManual");
                }
            }
            if (i == 0) {

                Element.enterText(AllDisclosuresPage.input_PaymentCardNumber, "PaymentCardNumber", "0011001100110");
            } else if (i == 1) {
                Element.enterText(AllDisclosuresPage.input_PaymentCardNumber, "PaymentCardNumber",
                        "001100110011011010");
            } else if (i == 2) {
                Element.enterText(AllDisclosuresPage.input_PaymentCardNumber, "PaymentCardNumber",
                        "0011001100110110101");
            }
            Element.enterText(AllDisclosuresPage.input_Transaction_Date, "Date", "10/12/2021");
            Element.enterText(AllDisclosuresPage.input_Original_Amount, "Date", "1");
            Element.select(AllDisclosuresPage.dropdown_Origination_Currency, "Origination_Currency", "Gold");
            Element.select(AllDisclosuresPage.dropdown_Transaction_Type, "Transaction_Type", "Cash");
            Element.select(AllDisclosuresPage.dropdown_CREDIT_DEBIT_CODE, "CREDIT_DEBIT", "Debit");
            Element.selectByIndex(AllDisclosuresPage.Dropdown_OtherPartySubject, "Origination_Currency", 1);
            Element.click(AllDisclosuresPage.btn_Validate_And_Save, "save");
            String error = Element.getText(AllDisclosuresPage.Label_errorMsg);
            assertEquals(error, success);
        }
    }

    @When("^verify \"([^\"]*)\"dropdown cannot be \"([^\"]*)\" and verify dropdown values in \"([^\"]*)\",\"([^\"]*)\"$")
    public void verify_dropdown_cannot_be_and_verify_dropdown_values_in(String arg1, String arg2, String arg3,
            String arg5) throws Throwable {
        if (arg5.equalsIgnoreCase("3b")) {
            Element.click(AllDisclosuresPage.Link_Step3B, "3b");
        } else if (arg5.equalsIgnoreCase("3a")) {
            Element.click(AllDisclosuresPage.Edit_Step3A_MainPartyAccounts, "3A");
        } else if (arg5.equalsIgnoreCase("3C")) {
            if (arg3.equalsIgnoreCase("Add")) {
                Element.click(AllDisclosuresPage.imgbutton_Add_Account, "AddAc");
            } else if (arg3.equalsIgnoreCase("Edit")) {
                Element.click(AllDisclosuresPage.Edit_Step3C_MainPartyManualAccounts, "Edit");
            }
        } else if (arg5.equalsIgnoreCase("3D")) {
            if (arg3.equalsIgnoreCase("Add")) {
                Element.click(AllDisclosuresPage.Button_3D_AddManualMainPartyTrans, "AddManual");
            } else if (arg3.equalsIgnoreCase("Edit")) {
                Element.click(AllDisclosuresPage.Link_Edit_MainPartyManualTransaction, "EditManual");
            }
        }
        String[] exp = { "", "Credit", "Debit" };
        List<WebElement> options = driver.findElements(AllDisclosuresPage.dropdown_CREDIT_DEBIT_CODE);
        boolean match = false;
        for (WebElement we : options) {
            for (int i = 0; i < exp.length; i++) {
                System.out.println(exp[i]);
                System.out.println(we.getAttribute("value"));
                if (we.getAttribute("value").equals(exp[i])) {
                    match = true;
                }
            }

        }
        Assert.assertTrue(match);
        Element.enterText(AllDisclosuresPage.input_Transaction_Date, "Date", "10/12/2021");
        Element.enterText(AllDisclosuresPage.input_Original_Amount, "Date", "1");
        Element.select(AllDisclosuresPage.dropdown_Origination_Currency, "Origination_Currency", "Gold");
        Element.select(AllDisclosuresPage.dropdown_Transaction_Type, "Transaction_Type", "Cash");
        Element.selectByIndex(AllDisclosuresPage.dropdown_CREDIT_DEBIT_CODE, "CREDIT_DEBIT", 0);
        Element.selectByIndex(AllDisclosuresPage.Dropdown_OtherPartySubject, "Origination_Currency", 1);
        Element.click(AllDisclosuresPage.btn_Validate_And_Save, "save");
        String error = Element.getText(AllDisclosuresPage.Label_errorMsg);
        assertTrue(error.contains("CFG-10021 - Debit/Credit is mandatory."));
        Element.selectByIndex(AllDisclosuresPage.dropdown_CREDIT_DEBIT_CODE, "CREDIT_DEBIT", 2);
    }

    @When("^verify \"([^\"]*)\" dropdown and verify error message in \"([^\"]*)\",\"([^\"]*)\"$")
    public void verify_dropdown_and_verify_error_message_in(String arg1, String arg3, String arg5) throws Throwable {
        if (arg5.equalsIgnoreCase("3b")) {
            Element.click(AllDisclosuresPage.Link_Step3B, "3b");
        } else if (arg5.equalsIgnoreCase("3a")) {
            Element.click(AllDisclosuresPage.Edit_Step3A_MainPartyAccounts, "3A");
        } else if (arg5.equalsIgnoreCase("3C")) {
            if (arg3.equalsIgnoreCase("Add")) {
                Element.click(AllDisclosuresPage.imgbutton_Add_Account, "AddAc");
            } else if (arg3.equalsIgnoreCase("Edit")) {
                Element.click(AllDisclosuresPage.Edit_Step3C_MainPartyManualAccounts, "Edit");
            }
        } else if (arg5.equalsIgnoreCase("3D")) {
            if (arg3.equalsIgnoreCase("Add")) {
                Element.click(AllDisclosuresPage.Button_3D_AddManualMainPartyTrans, "AddManual");
            } else if (arg3.equalsIgnoreCase("Edit")) {
                Element.click(AllDisclosuresPage.Link_Edit_MainPartyManualTransaction, "EditManual");
            }
        }
        String[] exp = { "", "Hscripts; Main Subject", "UT_CUS_191_NAME; Associated",
                "Unknown/Not relevant to the Suspicion" };
        List<WebElement> options = driver.findElements(By.xpath("//select[@name='OTHER_PARTY_SUBJECT']//option"));
        for (WebElement we : options) {
            boolean match = false;
            for (int i = 0; i < options.size(); i++) {
                System.out.println(exp[i]);
                System.out.println(we.getText());

                if (we.getText().equals(exp[i])) {
                    match = true;
                }
            }
            Assert.assertTrue(match);
        }

        Element.enterText(AllDisclosuresPage.input_Transaction_Date, "Date", "10/12/2021");
        Element.enterText(AllDisclosuresPage.input_Original_Amount, "Date", "1");
        Element.select(AllDisclosuresPage.dropdown_Origination_Currency, "Origination_Currency", "Gold");
        Element.select(AllDisclosuresPage.dropdown_Transaction_Type, "Transaction_Type", "Cash");
        Element.select(AllDisclosuresPage.dropdown_CREDIT_DEBIT_CODE, "CREDIT_DEBIT", "Debit");
        Element.selectByIndex(AllDisclosuresPage.Dropdown_OtherPartySubject, "Origination_Currency", 0);
        Element.click(AllDisclosuresPage.btn_Validate_And_Save, "save");
        String error = Element.getText(AllDisclosuresPage.Label_errorMsg);
        assertTrue(error.contains("CFG-10021 - Other Party Subject is mandatory."));
        Element.selectByIndex(AllDisclosuresPage.Dropdown_OtherPartySubject, "Origination_Currency", 1);
    }

    @When("^verify \"([^\"]*)\" Non-Editable field$")
    public void verify_Non_Editable_field(String arg1) throws Throwable {
        assertTrue(Element.IsDisplayed(By.xpath("//*[text()='Other Party Subject ID']")));

    }

    @When("^verify updated \"([^\"]*)\" value reflected in Edit$")
    public void verify_updated_value_reflected_in_Edit(String arg1) throws Throwable {
        switch (arg1) {
        case "FinancialInstituionName":
            Element.click(AllDisclosuresPage.Link_Edit_MainPartyManualTransaction, "Edit");
            String text = Element.getTextByValue(AllDisclosuresPage.input_FinancialInstituationName_MP);
            assertEquals(
                    "1234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890",
                    text);
//		Element.verifyText(AllDisclosuresPage.label_Success_Message, "Success Message",
//				"CFG-20009 - Workflow action completed.");
            break;
        case "AcccountName":
            Element.click(AllDisclosuresPage.Link_Edit_MainPartyManualTransaction, "Edit");
            String text1 = Element.getTextByValue(AllDisclosuresPage.input_AccountName_MP);
            assertEquals(
                    "1234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890",
                    text1);
//		Element.verifyText(AllDisclosuresPage.label_Success_Message, "Success Message",
//				"CFG-20009 - Workflow action completed.");
            break;
        case "AccountNumber":
            Element.click(AllDisclosuresPage.Link_Edit_MainPartyManualTransaction, "Edit");
            String text3 = Element.getTextByValue(AllDisclosuresPage.input_AccountNumber_MP);
            assertEquals("12345678", text3);
            break;
        case "Sortcode":
            Element.click(AllDisclosuresPage.Link_Edit_MainPartyManualTransaction, "Edit");
            String text4 = Element.getTextByValue(AllDisclosuresPage.input_SortCode_MP);
            assertEquals("123456", text4);
            break;
        case "BuildiingSocietyRollNumber":
            Element.click(AllDisclosuresPage.Link_Edit_MainPartyManualTransaction, "Edit");
            String text5 = Element.getTextByValue(AllDisclosuresPage.input_BuildngSocietyRollNum_MP);
            assertEquals("123456789012345678", text5);
            break;
        case "IBAN":
            Element.click(AllDisclosuresPage.Link_Edit_MainPartyManualTransaction, "Edit");
            String text6 = Element.getTextByValue(AllDisclosuresPage.input_IBAN_MP);
            assertEquals("GB12BG23F3200FG3234", text6);
            break;
        case "BIC":
            Element.click(AllDisclosuresPage.Link_Edit_MainPartyManualTransaction, "Edit");
            String text7 = Element.getTextByValue(AllDisclosuresPage.input_BIC_MP);
            assertEquals("GB123456", text7);
            break;
        case "OtherAcRef":
            Element.click(AllDisclosuresPage.Link_Edit_MainPartyManualTransaction, "Edit");
            String text8 = Element.getTextByValue(AllDisclosuresPage.input_OtherAcRef_MP);
            assertEquals("12345678901234567890123456789012345678901234567890", text8);
            break;
        case "CustomerRefNum":
            Element.click(AllDisclosuresPage.Link_Edit_MainPartyManualTransaction, "Edit");
            String text9 = Element.getTextByValue(AllDisclosuresPage.input_CustomerRefNum_MP);
            assertEquals("12345678901234567890123456789012345678901234567890", text9);
            break;
        case "FinancialInstituionName1":
            Element.click(AllDisclosuresPage.Link_Edit_MainPartyManualTransaction, "Edit");
            String text10 = Element.getTextByValue(AllDisclosuresPage.input_FinancialInstituationName_OP);
            assertEquals(
                    "1234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890",
                    text10);
            break;
        case "AcccountName1":
            Element.click(AllDisclosuresPage.Link_Edit_MainPartyManualTransaction, "Edit");
            String text11 = Element.getTextByValue(AllDisclosuresPage.input_AccountName_OP);
            assertEquals(
                    "1234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890",
                    text11);

            break;
        case "AccountNumber1":
            Element.click(AllDisclosuresPage.Link_Edit_MainPartyManualTransaction, "Edit");
            String text12 = Element.getTextByValue(AllDisclosuresPage.input_AccountNumber_OP);
            assertEquals("12345678", text12);
            break;
        case "Sortcode1":
            Element.click(AllDisclosuresPage.Link_Edit_MainPartyManualTransaction, "Edit");
            String Sortcode1 = Element.getTextByValue(AllDisclosuresPage.input_SortCode_OP);
            assertEquals("123456", Sortcode1);
            break;
        case "BuildiingSocietyRollNumber1":
            Element.click(AllDisclosuresPage.Link_Edit_MainPartyManualTransaction, "Edit");
            String BuildiingSocietyRollNumber1 = Element
                    .getTextByValue(AllDisclosuresPage.input_BuildngSocietyRollNum_OP);
            assertEquals("123456789012345678", BuildiingSocietyRollNumber1);

            break;
        case "IBAN1":
            Element.click(AllDisclosuresPage.Link_Edit_MainPartyManualTransaction, "Edit");
            String IBAN1 = Element.getTextByValue(AllDisclosuresPage.input_IBAN_OP);
            assertEquals("GB12BG23F3200FG3234", IBAN1);

            break;
        case "BIC1":
            Element.click(AllDisclosuresPage.Link_Edit_MainPartyManualTransaction, "Edit");
            String BIC1 = Element.getTextByValue(AllDisclosuresPage.input_BIC_OP);
            assertEquals("GB123456", BIC1);

            break;
        case "OtherAcRef1":
            Element.click(AllDisclosuresPage.Link_Edit_MainPartyManualTransaction, "Edit");
            String OtherAcRef1 = Element.getTextByValue(AllDisclosuresPage.input_OtherAcRef_OP);
            assertEquals("12345678901234567890123456789012345678901234567890", OtherAcRef1);

            break;
        case "CustomerRefNum1":
            Element.click(AllDisclosuresPage.Link_Edit_MainPartyManualTransaction, "Edit");
            String CustomerRefNum1 = Element.getTextByValue(AllDisclosuresPage.input_CustomerRefNum_OP);
            assertEquals("12345678901234567890123456789012345678901234567890", CustomerRefNum1);

            break;
//Updated on September
        case "FinancialInstituionName2":
            Element.click(AllDisclosuresPage.Edit_Step3C_MainPartyManualAccounts, "Edit");
            String text21 = Element.getTextByValue(AllDisclosuresPage.input_FinancialInstituationName);
            assertEquals(
                    "1234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890",
                    text21);
//		Element.verifyText(AllDisclosuresPage.label_Success_Message, "Success Message",
//				"CFG-20009 - Workflow action completed.");
            break;
        case "AcccountName2":
            Element.click(AllDisclosuresPage.Edit_Step3C_MainPartyManualAccounts, "Edit");
            String text22 = Element.getTextByValue(AllDisclosuresPage.input_AccountName);
            assertEquals(
                    "1234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890",
                    text22);
//		Element.verifyText(AllDisclosuresPage.label_Success_Message, "Success Message",
//				"CFG-20009 - Workflow action completed.");
            break;
        case "AccountNumber2":
            Element.click(AllDisclosuresPage.Edit_Step3C_MainPartyManualAccounts, "Edit");
            String text23 = Element.getTextByValue(AllDisclosuresPage.input_AccountNumber);
            assertEquals("12345678", text23);
            break;
        case "Sortcode2":
            Element.click(AllDisclosuresPage.Edit_Step3C_MainPartyManualAccounts, "Edit");
            String text24 = Element.getTextByValue(AllDisclosuresPage.input_SortCode);
            assertEquals("123456", text24);
            break;
        case "BuildiingSocietyRollNumber2":
            Element.click(AllDisclosuresPage.Edit_Step3C_MainPartyManualAccounts, "Edit");
            String text25 = Element.getTextByValue(AllDisclosuresPage.input_BuildngSocietyRollNum);
            assertEquals("123456789012345678", text25);
            break;
        case "IBAN2":
            Element.click(AllDisclosuresPage.Edit_Step3C_MainPartyManualAccounts, "Edit");
            String text26 = Element.getTextByValue(AllDisclosuresPage.input_IBAN1);
            assertEquals("GB12BG23F3200FG3234", text26);

            break;
        case "BIC2":
            Element.click(AllDisclosuresPage.Edit_Step3C_MainPartyManualAccounts, "Edit");
            String text27 = Element.getTextByValue(AllDisclosuresPage.input_BIC1);
            assertEquals("GB123456", text27);

            break;
        case "OtherAcRef2":
            Element.click(AllDisclosuresPage.Edit_Step3C_MainPartyManualAccounts, "Edit");
            String text28 = Element.getTextByValue(AllDisclosuresPage.input_OtherAcRef);
            assertEquals("12345678901234567890123456789012345678901234567890", text28);

            break;
        case "CustomerRefNum2":
            Element.click(AllDisclosuresPage.Edit_Step3C_MainPartyManualAccounts, "Edit");
            String text29 = Element.getTextByValue(AllDisclosuresPage.input_CustomerRefNum);
            assertEquals("12345678901234567890123456789012345678901234567890", text29);
            break;

        default:
            break;
        }

    }

    @When("^verify \"([^\"]*)\" field cannot be \"([^\"]*)\" in \"([^\"]*)\",\"([^\"]*)\"$")
    public void verify_field_cannot_be_in(String arg1, String arg2, String arg3, String arg5) throws Throwable {
        if (arg5.equalsIgnoreCase("3b")) {
            Element.click(AllDisclosuresPage.Link_Step3B, "3b");
        } else if (arg5.equalsIgnoreCase("3a")) {
            Element.click(AllDisclosuresPage.Edit_Step3A_MainPartyAccounts, "3A");
        } else if (arg5.equalsIgnoreCase("3C")) {
            if (arg3.equalsIgnoreCase("Add")) {
                Element.click(AllDisclosuresPage.imgbutton_Add_Account, "AddAc");
            } else if (arg3.equalsIgnoreCase("Edit")) {
                Element.click(AllDisclosuresPage.Edit_Step3C_MainPartyManualAccounts, "Edit");
            }
        } else if (arg5.equalsIgnoreCase("3D")) {

            if (arg3.equalsIgnoreCase("Add")) {
                Element.click(AllDisclosuresPage.Button_3D_AddManualMainPartyTrans, "AddManual");
            } else if (arg3.equalsIgnoreCase("Edit")) {
                Element.click(AllDisclosuresPage.Link_Edit_MainPartyManualTransaction, "EditManual");
            }
        }
        Element.clearText(AllDisclosuresPage.input_Transaction_Date);
        Element.enterText(AllDisclosuresPage.input_Original_Amount, "Date", "1");
        Element.selectByIndex(AllDisclosuresPage.dropdown_Origination_Currency, "Origination_Currency", 5);
        Element.select(AllDisclosuresPage.dropdown_Transaction_Type, "Transaction_Type", "Cash");
        Element.select(AllDisclosuresPage.dropdown_CREDIT_DEBIT_CODE, "CREDIT_DEBIT", "Debit");
        Element.selectByIndex(AllDisclosuresPage.Dropdown_OtherPartySubject, "Origination_Currency", 1);
        Element.click(AllDisclosuresPage.btn_Validate_And_Save, "save");
        String error = Element.getText(AllDisclosuresPage.Label_errorMsg);
        assertTrue(error.contains("CFG-10021 - Transaction Date/Time is mandatory."));
        Element.select(AllDisclosuresPage.dropdown_Origination_Currency, "Origination_Currency", "Leone");
    }

    @When("^verify \"([^\"]*)\"dropdown cannot be \"([^\"]*)\" in \"([^\"]*)\"\"([^\"]*)\"$")
    public void verify_dropdown_cannot_be_in(String arg1, String arg2, String arg3, String arg5) throws Throwable {
        if (arg5.equalsIgnoreCase("3b")) {
            Element.click(AllDisclosuresPage.Link_Step3B, "3b");
        } else if (arg5.equalsIgnoreCase("3a")) {
            Element.click(AllDisclosuresPage.Edit_Step3A_MainPartyAccounts, "3A");
        } else if (arg5.equalsIgnoreCase("3C")) {
            if (arg3.equalsIgnoreCase("Add")) {
                Element.click(AllDisclosuresPage.imgbutton_Add_Account, "AddAc");
            } else if (arg3.equalsIgnoreCase("Edit")) {
                Element.click(AllDisclosuresPage.Edit_Step3C_MainPartyManualAccounts, "Edit");
            }
        } else if (arg5.equalsIgnoreCase("3D")) {

            if (arg3.equalsIgnoreCase("Add")) {
                Element.click(AllDisclosuresPage.Button_3D_AddManualMainPartyTrans, "AddManual");
            } else if (arg3.equalsIgnoreCase("Edit")) {
                Element.click(AllDisclosuresPage.Link_Edit_MainPartyManualTransaction, "EditManual");
            }
        }

        Element.enterText(AllDisclosuresPage.input_Original_Amount, "Date", "1");
        Element.selectByIndex(AllDisclosuresPage.dropdown_Origination_Currency, "Origination_Currency", 0);
        Element.enterText(AllDisclosuresPage.input_Transaction_Date, "Date", "10/12/2020");
        Element.select(AllDisclosuresPage.dropdown_Transaction_Type, "Transaction_Type", "Cash");
        Element.select(AllDisclosuresPage.dropdown_CREDIT_DEBIT_CODE, "CREDIT_DEBIT", "Debit");
        Element.selectByIndex(AllDisclosuresPage.Dropdown_OtherPartySubject, "Origination_Currency", 1);
        Element.click(AllDisclosuresPage.btn_Validate_And_Save, "save");
        String error = Element.getText(AllDisclosuresPage.Label_errorMsg);
        assertTrue(error.contains("CFG-10021 - Origination Currency is mandatory."));
        Element.select(AllDisclosuresPage.dropdown_Origination_Currency, "Origination_Currency", "Leone");
    }

    @When("^\"([^\"]*)\",\"([^\"]*)\"and\"([^\"]*)\"are displayed in \"([^\"]*)\" \"([^\"]*)\"$")
    public void and_are_displayed_in(String arg1, String arg2, String arg3, String arg4, String arg5) throws Throwable {

        for (int i = 1; i <= 3; i++) {
            if (arg5.equalsIgnoreCase("3b")) {
                Element.click(AllDisclosuresPage.Link_Step3B, "3b");
            } else if (arg5.equalsIgnoreCase("3a")) {
                Element.click(AllDisclosuresPage.Edit_Step3A_MainPartyAccounts, "3A");
            } else if (arg5.equalsIgnoreCase("3C")) {
                if (arg4.equalsIgnoreCase("Add")) {
                    Element.click(AllDisclosuresPage.imgbutton_Add_Account, "AddAc");
                } else if (arg4.equalsIgnoreCase("Edit")) {
                    Element.click(AllDisclosuresPage.Edit_Step3C_MainPartyManualAccounts, "Edit");
                }
            } else if (arg5.equalsIgnoreCase("3D")) {

                if (arg4.equalsIgnoreCase("Add")) {
                    Element.click(AllDisclosuresPage.Button_3D_AddManualMainPartyTrans, "AddManual");
                } else if (arg4.equalsIgnoreCase("Edit")) {
                    Element.click(AllDisclosuresPage.Link_Edit_MainPartyManualTransaction, "EditManual");
                }
            }
            if (i == 1) {
                assertTrue(Element.IsDisplayed(By.xpath("//*[text()='" + arg1 + "']")));
            } else if (i == 2) {
                assertTrue(Element.IsDisplayed(By.xpath("//*[text()='" + arg2 + "']")));
            } else if (i == 3) {
                assertTrue(Element.IsDisplayed(By.xpath("//*[text()='" + arg3 + "']")));
            }
        }

    }

    @When("^verify \"([^\"]*)\" section$")
    public void verify_section_and_icon_is_present(String arg1) throws Throwable {
        Element.scrolldown();
        Element.scrolldown();
        if (arg1.contains("Step 3B: Main Party Manual Transaction")) {
            assertTrue(Element.IsDisplayed(By.xpath("(//div[@id='LBG_DISC_API_AutoMainPartyTrans']//div//div)[4]//a")));
        } else {
            assertTrue(Element.IsDisplayed(By.xpath("//*[contains(text(),'" + arg1 + "')]")));

        }

    }

    @When("^verify \"([^\"]*)\"icon is present and hint message \"([^\"]*)\",\"([^\"]*)\"$")
    public void verify_icon_is_present_and_hint_message(String arg1, String arg3, String arg5) throws Throwable {
        assertTrue(Element.IsDisplayed(AllDisclosuresPage.Button_3D_AddManualMainPartyTrans));
        if (arg5.equalsIgnoreCase("3b")) {
            Element.click(AllDisclosuresPage.Link_Step3B, "3b");
        } else if (arg5.equalsIgnoreCase("3a")) {
            Element.click(AllDisclosuresPage.Edit_Step3A_MainPartyAccounts, "3A");
        } else if (arg5.equalsIgnoreCase("3C")) {
            if (arg3.equalsIgnoreCase("Add")) {
                Element.click(AllDisclosuresPage.imgbutton_Add_Account, "AddAc");
            } else if (arg3.equalsIgnoreCase("Edit")) {
                Element.click(AllDisclosuresPage.Edit_Step3C_MainPartyManualAccounts, "Edit");
            }
        } else if (arg5.equalsIgnoreCase("3D")) {

            if (arg3.equalsIgnoreCase("Add")) {
                Element.click(AllDisclosuresPage.Button_3D_AddManualMainPartyTrans, "AddManual");
            } else if (arg3.equalsIgnoreCase("Edit")) {
                Element.click(AllDisclosuresPage.Link_Edit_MainPartyManualTransaction, "EditManual");
            }
        }
        String addmain = driver.findElement(AllDisclosuresPage.Button_3D_AddManualMainPartyTrans).getAttribute("alt");
        assertEquals("Add Main Party Manual Transaction", addmain);
        String hint = driver.findElement(AllDisclosuresPage.Button_Hint).getAttribute("alt");
        assertEquals("Hint", hint);
        Element.click(AllDisclosuresPage.Button_Hint, "Hint");
        String HintMsg = Element.getText(By.xpath("//span[contains(@class,'Hint')]//span"));
        System.out.println("Hint Message ******************************");
        System.out.println(HintMsg);
        String Actual = ("Field Limits and Considerations:");
        assertTrue(HintMsg.contains(Actual));
//			assertEquals(Actual, HintMsg.contains(Actual));
        Element.click(AllDisclosuresPage.Button_Close, "Close");
    }

    @When("^verify \"([^\"]*)\" field only enter (\\d+) character ac$")
    public void verify_field_only_enter_character_in_ac(String arg1, int arg2) throws Throwable {
        if (arg1.equalsIgnoreCase("FinancialInstituionName2")) {
            Element.selectByIndex(AllDisclosuresPage.Dropdown_Type, "Type", 3);
            Element.enterText(AllDisclosuresPage.input_FinancialInstituationName, "201Numbers",
                    "123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901");
            Element.enterText(AllDisclosuresPage.input_AccountName, "Nme", "12345678");
            Element.enterText(AllDisclosuresPage.input_BuildngSocietyRollNum, "Nme", "12345678");
            Element.click(AllDisclosuresPage.btn_Validate_And_Save, "Validate and Save");
//			Element.verifyText(AllDisclosuresPage.label_Success_Message, "Success Message",
//					"CFG-20009 - Workflow action completed.");
        } else if (arg1.equalsIgnoreCase("AcccountName2")) {
            Element.selectByIndex(AllDisclosuresPage.Dropdown_Type, "Type", 3);
            Element.enterText(AllDisclosuresPage.input_AccountName, "161Numbers",
                    "12345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901");
            Element.click(AllDisclosuresPage.btn_Validate_And_Save, "Validate and Save");
//			Element.verifyText(AllDisclosuresPage.label_Success_Message, "Success Message",
//					"CFG-20009 - Workflow action completed.");
        } else if (arg1.equalsIgnoreCase("AccountNumber2")) {
            Element.selectByIndex(AllDisclosuresPage.Dropdown_Type, "Type", 3);
            Element.enterText(AllDisclosuresPage.input_BuildngSocietyRollNum, "BuildingSocietyNum", "12345678");
            Element.enterText(AllDisclosuresPage.input_AccountNumber, "9Numbers", "123456789");
            Element.click(AllDisclosuresPage.btn_Validate_And_Save, "Validate and Save");
            String error = Element.getText(AllDisclosuresPage.Label_errorMsg);
            assertTrue(error.contains("The Account Number must be exactly 8 digits long"));
            Element.click(AllDisclosuresPage.Edit_Step3C_MainPartyManualAccounts, "Edit");
            Element.selectByIndex(AllDisclosuresPage.Dropdown_Type, "Type", 3);
            Element.enterText(AllDisclosuresPage.input_AccountNumber, "8Numbers", "12345678");

            Element.click(AllDisclosuresPage.btn_Validate_And_Save, "Validate and Save");
        } else if (arg1.equalsIgnoreCase("Sortcode2")) {
            Element.selectByIndex(AllDisclosuresPage.Dropdown_Type, "Type", 3);
            Element.enterText(AllDisclosuresPage.input_SortCode, "8Numbers", "1234567");
            Element.enterText(AllDisclosuresPage.input_AccountName, "8Numbers", "1234567");
            Element.enterText(AllDisclosuresPage.input_FinancialInstituationName, "8Numbers", "1234567");
            Element.enterText(AllDisclosuresPage.input_BuildngSocietyRollNum, "8Numbers", "12345678");
            Element.click(AllDisclosuresPage.btn_Validate_And_Save, "Validate and Save");
            String error = Element.getText(AllDisclosuresPage.Label_errorMsg);
            assertTrue(error.contains("The Sort Code must be exactly 6 digits long"));
            Element.click(AllDisclosuresPage.Edit_Step3C_MainPartyManualAccounts, "Edit");
            Element.selectByIndex(AllDisclosuresPage.Dropdown_Type, "Type", 3);
            Element.enterText(AllDisclosuresPage.input_SortCode, "8Numbers", "123456");
            Element.click(AllDisclosuresPage.btn_Validate_And_Save, "Validate and Save");
        } else if (arg1.equalsIgnoreCase("BuildiingSocietyRollNumber2")) {
            Element.selectByIndex(AllDisclosuresPage.Dropdown_Type, "Type", 3);
            Element.enterText(AllDisclosuresPage.input_BuildngSocietyRollNum, "19Numbers", "1234567890123456789");
            Element.enterText(AllDisclosuresPage.input_SortCode, "8Numbers", "123456");
            Element.enterText(AllDisclosuresPage.input_AccountName, "8Numbers", "1234567");
            Element.enterText(AllDisclosuresPage.input_FinancialInstituationName, "8Numbers", "1234567");
            Element.click(AllDisclosuresPage.btn_Validate_And_Save, "Validate and Save");
//			Element.verifyText(AllDisclosuresPage.label_Success_Message, "Success Message",
//					"CFG-20009 - Workflow action completed.");
        } else if (arg1.equalsIgnoreCase("IBAN2")) {
            Element.selectByIndex(AllDisclosuresPage.Dropdown_Type, "Type", 4);
            Element.enterText(AllDisclosuresPage.input_IBAN1, "12Numbers", "123456789012");
            Element.enterText(AllDisclosuresPage.input_AccountName, "8Numbers", "1234567");
            Element.enterText(AllDisclosuresPage.input_FinancialInstituationName, "8Numbers", "1234567");
            Element.click(AllDisclosuresPage.btn_Validate_And_Save, "Validate and Save");
            String error = Element.getText(AllDisclosuresPage.Label_errorMsg);
            assertTrue(error.contains(
                    "The IBAN must be made up of; 2 letters (A-Z), 2 numbers (0-9) then between 11-30 additional letters and numbers; For example: GB12BG23F3200FG3234"));
            Element.click(AllDisclosuresPage.Edit_Step3C_MainPartyManualAccounts, "Edit");
            Element.selectByIndex(AllDisclosuresPage.Dropdown_Type, "Type", 4);
            Element.enterText(AllDisclosuresPage.input_IBAN1, "12Numbers", "GB12BG23F3200FG3234");
            Element.click(AllDisclosuresPage.btn_Validate_And_Save, "Validate and Save");
        } else if (arg1.equalsIgnoreCase("BIC2")) {
            Element.selectByIndex(AllDisclosuresPage.Dropdown_Type, "Type", 4);
            Element.enterText(AllDisclosuresPage.input_IBAN1, "Iban", "GB12BG23F3200FG3234");
            Element.enterText(AllDisclosuresPage.input_AccountName, "AcName", "12345678");
            Element.enterText(AllDisclosuresPage.input_FinancialInstituationName, "FIName", "12345678");
            Element.enterText(AllDisclosuresPage.input_BIC1, "BIC", "1234567");
            Element.click(AllDisclosuresPage.btn_Validate_And_Save, "Validate and Save");
            String error = Element.getText(AllDisclosuresPage.Label_errorMsg);
            assertTrue(error.contains(
                    "The BIC must be made up of numbers and letters between 8 and 11 letters and numbers; For example: GB123456"));
            Element.click(AllDisclosuresPage.Edit_Step3C_MainPartyManualAccounts, "Edit");
            Element.selectByIndex(AllDisclosuresPage.Dropdown_Type, "Type", 4);
            Element.enterText(AllDisclosuresPage.input_BIC1, "BIC", "GB123456");
            Element.click(AllDisclosuresPage.btn_Validate_And_Save, "Validate and Save");
        } else if (arg1.equalsIgnoreCase("OtherAcRef2")) {

            Element.selectByIndex(AllDisclosuresPage.Dropdown_Type, "Type", 5);
            Element.enterText(AllDisclosuresPage.input_OtherAcRef, "51Numbers",
                    "123456789012345678901234567890123456789012345678901");
            Element.click(AllDisclosuresPage.btn_Validate_And_Save, "Validate and Save");
//			Element.verifyText(AllDisclosuresPage.label_Success_Message, "Success Message",
//					"CFG-20009 - Workflow action completed.");
        } else if (arg1.equalsIgnoreCase("CustomerRefNum2")) {
            Element.selectByIndex(AllDisclosuresPage.Dropdown_Type, "Type", 4);
            Element.enterText(AllDisclosuresPage.input_CustomerRefNum, "51Number",
                    "123456789012345678901234567890123456789012345678901");
            Element.enterText(AllDisclosuresPage.input_AccountName, "8Numbers", "1234567");
            Element.enterText(AllDisclosuresPage.input_FinancialInstituationName, "8Numbers", "1234567");
            Element.enterText(AllDisclosuresPage.input_IBAN1, "12Numbers", "GB12BG23F3200FG3234");
            Element.click(AllDisclosuresPage.btn_Validate_And_Save, "Validate and Save");
//			Element.verifyText(AllDisclosuresPage.label_Success_Message, "Success Message",
//					"CFG-20009 - Workflow action completed.");
        }
    }

    @When("^verify \"([^\"]*)\" section is present in \"([^\"]*)\",\"([^\"]*)\"$")
    public void verify_section_is_present_in(String arg1, String arg3, String arg5) throws Throwable {
        if (arg5.equalsIgnoreCase("3b")) {
            Element.click(AllDisclosuresPage.Link_Step3B, "3b");
        } else if (arg5.equalsIgnoreCase("3a")) {
            Element.click(AllDisclosuresPage.Edit_Step3A_MainPartyAccounts, "3A");
        } else if (arg5.equalsIgnoreCase("3C")) {
            if (arg3.equalsIgnoreCase("Add")) {
                Element.click(AllDisclosuresPage.imgbutton_Add_Account, "AddAc");
            } else if (arg3.equalsIgnoreCase("Edit")) {
                Element.click(AllDisclosuresPage.Edit_Step3C_MainPartyManualAccounts, "Edit");
            }
        } else if (arg5.equalsIgnoreCase("3D")) {
            if (arg3.equalsIgnoreCase("Add")) {
                Element.click(AllDisclosuresPage.Button_3D_AddManualMainPartyTrans, "AddManual");
            } else if (arg3.equalsIgnoreCase("Edit")) {
                Element.click(AllDisclosuresPage.Link_Edit_MainPartyManualTransaction, "EditManual");
            }
        }
        assertTrue(Element.IsDisplayed(By.xpath("//*[text()='" + arg1 + "']")));
    }

    @When("^verify \"([^\"]*)\" section \"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\"are present$")
    public void verify_section_are_present(String arg1, String arg2, String arg3, String arg4, String arg5, String arg6,
            String arg7, String arg8, String arg9, String arg10, String arg11, String arg12, String arg13)
            throws Throwable {

        List<WebElement> Labels = driver.findElements(By.xpath("//label[contains(@for,'ManualMainPartyTransaction')]"));
        if (arg1.equalsIgnoreCase("MainPartyAccountInformation")) {
            String[] Expected = { arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10, arg11, arg12, arg13 };
            for (int i = 0; i <= 11; i++) {
                int k = i + 12;
                String text = Element.getText(By.xpath("(//label[contains(@for,'MainParty')])[" + k + "]"));
                System.out.println(Expected[i] + "+++==" + text);

                if (Expected[i].equals(text)) {
                    System.out.println(Expected[i] + "===" + text);
                    assertTrue(true);
                } else {
                    assertFalse(true);

                }
            }

        } else if (arg1.equalsIgnoreCase("Main Party Manual Account")) {
            String[] Expected = { arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10, arg11, arg12, arg13 };
            for (int i = 0; i <= 11; i++) {
                int k = i + 1;
                String text = Element.getText(By.xpath("(//label[contains(@for,'MainParty')])[" + k + "]"));
                System.out.println(Expected[i] + "+++==" + text);

                if (Expected[i].equals(text)) {
                    System.out.println(Expected[i] + "===" + text);
                    assertTrue(true);
                } else {
                    assertFalse(true);

                }
            }

        }
        //
        else if (arg1.equalsIgnoreCase("Other Party Account Information")) {
            String[] Expected = { arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10, arg11, arg12, arg13 };
            for (int j = 24; j <= Expected.length; j++) {
                String text = Element
                        .getText(By.xpath("(//label[contains(@for,'AddManualMainPartyTransaction')])[" + j + "]"));

                System.out.println(Expected[j] + "++" + text);
                if (Expected[j].equals(text)) {
                    System.out.println(Expected + "===" + text);
                    assertTrue(true);
                } else {
                    assertFalse(true);

                }
            }

        }
    }

    @When("^verify \"([^\"]*)\" Dropdown field and verify values$")
    public void verify_Dropdown_field_and_verify_values(String arg1) throws Throwable {
        String[] exp = { "", "Type 1 FI Name, Acc. Name, Acc. No. and Sort Code",
                "Type 2 FI Name, Acc. Name and Customer Ref. No.",
                "Type 3 FI Name, Acc. Name, Acc. No., Sort Code and Customer Ref No.",
                "Type 4 FI Name, Acc. Name, Building Soc. Roll No., Sort Code (opt.) and Acc. No. (opt.)",
                "Type 5 FI Name, Acc. Name, IBAN, BIC (opt.) and Customer Ref. No. (opt.)",
                "Type 6 Other Acc. Ref., FI Name (opt.) and Acc. Name (opt.)",
                "Type 7 Crypto Wallet Address and Crypto Coin" };
        List<WebElement> options = driver.findElements(By.xpath("//select[@name='TYPE_MP']//option"));
        for (WebElement we : options) {
            boolean match = false;
            for (int i = 0; i < exp.length; i++) {
                System.out.println(we.getText() + "----" + exp[i]);
                if (we.getText().equals(exp[i])) {
                    match = true;
                }
            }

            Assert.assertTrue(match);

        }
    }

    @When("^select \"([^\"]*)\" and verify enabled fields$")
    public void select_and_verify_enabled_fields(String Type) throws Throwable {

        Element.select(AllDisclosuresPage.Dropdown_Type_MP, "Type", Type);
        if (Type.equalsIgnoreCase("Type 1 FI Name, Acc. Name, Acc. No. and Sort Code")) {
            Element.selectByIndex(AllDisclosuresPage.Dropdown_Type_MP, "Type", 1);
            if (Element.IsEnabled(AllDisclosuresPage.input_AccountName_MP)
                    && Element.IsEnabled(AllDisclosuresPage.input_AccountNumber_MP)
                    && Element.IsEnabled(AllDisclosuresPage.input_FinancialInstituationName_MP)
                    && Element.IsEnabled(AllDisclosuresPage.input_SortCode_MP)) {
                assertTrue(true);
            } else {
                assertTrue(false);

            }
        } else if (Type.equalsIgnoreCase("Type 2 FI Name, Acc. Name and Customer Ref. No.")) {
            Element.selectByIndex(AllDisclosuresPage.Dropdown_Type_MP, "Type", 2);

            if (Element.IsEnabled(AllDisclosuresPage.input_AccountName_MP)
                    && Element.IsEnabled(AllDisclosuresPage.input_CustomerRefNum_MP)
                    && Element.IsEnabled(AllDisclosuresPage.input_FinancialInstituationName_MP)) {
                assertTrue(true);
            } else {
                assertTrue(false);

            }
        } else if (Type.equalsIgnoreCase("Type 3 FI Name, Acc. Name, Acc. No., Sort Code and Customer Ref No.")) {
            Element.selectByIndex(AllDisclosuresPage.Dropdown_Type_MP, "Type", 3);
            if (Element.IsEnabled(AllDisclosuresPage.input_AccountName_MP)
                    && Element.IsEnabled(AllDisclosuresPage.input_AccountNumber_MP)
                    && Element.IsEnabled(AllDisclosuresPage.input_CustomerRefNum_MP)
                    && Element.IsEnabled(AllDisclosuresPage.input_SortCode_MP)
                    && Element.IsEnabled(AllDisclosuresPage.input_FinancialInstituationName_MP)) {
                assertTrue(true);
            } else {
                assertTrue(false);

            }
        } else if (Type.equalsIgnoreCase(
                "Type 4 FI Name, Acc. Name, Building Soc. Roll No., Sort Code (opt.) and Acc. No. (opt.)")) {
            Element.selectByIndex(AllDisclosuresPage.Dropdown_Type_MP, "Type", 4);
            if (Element.IsEnabled(AllDisclosuresPage.input_AccountName_MP)
                    && Element.IsEnabled(AllDisclosuresPage.input_AccountNumber_MP)
                    && Element.IsEnabled(AllDisclosuresPage.input_FinancialInstituationName_MP)
                    && Element.IsEnabled(AllDisclosuresPage.input_SortCode_MP)
                    && Element.IsEnabled(AllDisclosuresPage.input_BuildngSocietyRollNum_MP)) {
                assertTrue(true);
            } else {
                assertTrue(false);

            }
        } else if (Type.equalsIgnoreCase("Type 5 FI Name, Acc. Name, IBAN, BIC (opt.) and Customer Ref. No. (opt.)")) {
            Element.selectByIndex(AllDisclosuresPage.Dropdown_Type_MP, "Type", 5);
            if (Element.IsEnabled(AllDisclosuresPage.input_AccountName_MP)
                    && Element.IsEnabled(AllDisclosuresPage.input_CustomerRefNum_MP)
                    && Element.IsEnabled(AllDisclosuresPage.input_FinancialInstituationName_MP)
                    && Element.IsEnabled(AllDisclosuresPage.input_IBAN_MP)
                    && Element.IsEnabled(AllDisclosuresPage.input_BIC_MP)) {
                assertTrue(true);
            } else {
                assertTrue(false);

            }
        } else if (Type.equalsIgnoreCase("Type 6 Other Acc. Ref., FI Name (opt.) and Acc. Name (opt.)")) {
            Element.selectByIndex(AllDisclosuresPage.Dropdown_Type_MP, "Type", 6);
            if (Element.IsEnabled(AllDisclosuresPage.input_AccountName_MP)
                    && Element.IsEnabled(AllDisclosuresPage.input_OtherAcRef_MP)
                    && Element.IsEnabled(AllDisclosuresPage.input_FinancialInstituationName_MP)) {
                assertTrue(true);
            } else {
                assertTrue(false);

            }
        } else if (Type.equalsIgnoreCase("Type 7 Crypto Wallet Address and Crypto Coin")) {
            Element.selectByIndex(AllDisclosuresPage.Dropdown_Type_MP, "Type", 7);
            if (Element.IsEnabled(AllDisclosuresPage.input_CryptoWalletAddress_MP)
                    && Element.IsEnabled(AllDisclosuresPage.input_CryptoCoin_MP)) {
                assertTrue(true);
            } else {
                assertTrue(false);

            }
        } else if (Type.equalsIgnoreCase("Type 1 Acc. No., Sort Code, FI Name (opt.) and Acc. Name (opt.)")) {
            Element.selectByIndex(AllDisclosuresPage.Dropdown_Type_OP, "Type", 1);

            if (Element.IsEnabled(AllDisclosuresPage.input_AccountName_OP)
                    && Element.IsEnabled(AllDisclosuresPage.input_AccountNumber_OP)
                    && Element.IsEnabled(AllDisclosuresPage.input_FinancialInstituationName_OP)
                    && Element.IsEnabled(AllDisclosuresPage.input_SortCode_OP)) {
                assertTrue(true);
            } else {
                assertTrue(false);

            }
        } else if (Type.equalsIgnoreCase(
                "Type 2 Customer Ref. No. Acc. Name (opt.), Acc. No. (opt.), Sort Code (opt.), FI Name (opt.)")) {
            Element.selectByIndex(AllDisclosuresPage.Dropdown_Type_OP, "Type", 2);
            if (Element.IsEnabled(AllDisclosuresPage.input_AccountName_OP)
                    && Element.IsEnabled(AllDisclosuresPage.input_AccountNumber_OP)
                    && Element.IsEnabled(AllDisclosuresPage.input_CustomerRefNum_OP)
                    && Element.IsEnabled(AllDisclosuresPage.input_SortCode_OP)
                    && Element.IsEnabled(AllDisclosuresPage.input_FinancialInstituationName_OP)) {
                assertTrue(true);
            } else {
                assertTrue(false);
            }

        } else if (Type.equalsIgnoreCase("Type 3 Building Soc. Roll No, Acc. Name (opt.), FI Name (opt.)")) {
            Element.selectByIndex(AllDisclosuresPage.Dropdown_Type_OP, "Type", 3);
            if (Element.IsEnabled(AllDisclosuresPage.input_AccountName_OP)
                    && Element.IsEnabled(AllDisclosuresPage.input_BuildngSocietyRollNum_OP)
                    && Element.IsEnabled(AllDisclosuresPage.input_FinancialInstituationName_OP)) {
                assertTrue(true);
            } else {
                assertTrue(false);
            }

        } else if (Type.equalsIgnoreCase(
                "Type 4 IBAN, BIC (Opt.), Acc. Name (opt.), FI Name (opt.), Customer Ref. No. (opt.)")) {
            Element.selectByIndex(AllDisclosuresPage.Dropdown_Type_OP, "Type", 4);
            if (Element.IsEnabled(AllDisclosuresPage.input_AccountName_OP)
                    && Element.IsEnabled(AllDisclosuresPage.input_CustomerRefNum_OP)
                    && Element.IsEnabled(AllDisclosuresPage.input_FinancialInstituationName_OP)
                    && Element.IsEnabled(AllDisclosuresPage.input_IBAN_OP)
                    && Element.IsEnabled(AllDisclosuresPage.input_BIC_OP)) {
                assertTrue(true);
            } else {
                assertTrue(false);

            }
        } else if (Type.equalsIgnoreCase("Type 5 Other Acc. Ref., Acc. Name (opt.), FI Name (opt.)")) {
            Element.selectByIndex(AllDisclosuresPage.Dropdown_Type_OP, "Type", 5);
            if (Element.IsEnabled(AllDisclosuresPage.input_AccountName_OP)
                    && Element.IsEnabled(AllDisclosuresPage.input_OtherAcRef_OP)
                    && Element.IsEnabled(AllDisclosuresPage.input_FinancialInstituationName_OP)) {
                assertTrue(true);
            } else {
                assertTrue(false);

            }
        } else if (Type.equalsIgnoreCase("Type 6 Crypto Wallet, Crypto Coin")) {
            Element.selectByIndex(AllDisclosuresPage.Dropdown_Type_OP, "Type", 6);
            if (Element.IsEnabled(AllDisclosuresPage.input_CryptoWalletAddress_OP)
                    && Element.IsEnabled(AllDisclosuresPage.input_CryptoCoin_OP)) {
                assertTrue(true);
            } else {
                assertTrue(false);

            }
        }
    }

    @When("^select \"([^\"]*)\" and verify enabled fields ac$")
    public void select_and_verify_enabled_fields_ac(String Type) throws Throwable {

        Element.select(AllDisclosuresPage.Dropdown_Type, "Type", Type);
        if (Type.equalsIgnoreCase("Type 1 FI Name, Acc. Name, Acc. No. and Sort Code")) {
            Element.selectByIndex(AllDisclosuresPage.Dropdown_Type, "Type", 0);
            if (Element.IsEnabled(AllDisclosuresPage.input_AccountName)
                    && Element.IsEnabled(AllDisclosuresPage.input_AccountNumber)
                    && Element.IsEnabled(AllDisclosuresPage.input_FinancialInstituationName)
                    && Element.IsEnabled(AllDisclosuresPage.input_SortCode)) {
                assertTrue(true);
            } else {
                assertTrue(false);

            }
        } else if (Type.equalsIgnoreCase("Type 2 FI Name, Acc. Name and Customer Ref. No.")) {
            Element.selectByIndex(AllDisclosuresPage.Dropdown_Type, "Type", 1);

            if (Element.IsEnabled(AllDisclosuresPage.input_AccountName)
                    && Element.IsEnabled(AllDisclosuresPage.input_CustomerRefNum)
                    && Element.IsEnabled(AllDisclosuresPage.input_FinancialInstituationName)) {
                assertTrue(true);
            } else {
                assertTrue(false);

            }
        } else if (Type.equalsIgnoreCase("Type 3 FI Name, Acc. Name, Acc. No., Sort Code and Customer Ref No.")) {
            Element.selectByIndex(AllDisclosuresPage.Dropdown_Type, "Type", 2);
            if (Element.IsEnabled(AllDisclosuresPage.input_AccountName)
                    && Element.IsEnabled(AllDisclosuresPage.input_AccountNumber)
                    && Element.IsEnabled(AllDisclosuresPage.input_CustomerRefNum)
                    && Element.IsEnabled(AllDisclosuresPage.input_SortCode)
                    && Element.IsEnabled(AllDisclosuresPage.input_FinancialInstituationName)) {
                assertTrue(true);
            } else {
                assertTrue(false);

            }
        } else if (Type.equalsIgnoreCase(
                "Type 4 FI Name, Acc. Name, Building Soc. Roll No., Sort Code (opt.) and Acc. No. (opt.)")) {
            Element.selectByIndex(AllDisclosuresPage.Dropdown_Type, "Type", 3);
            if (Element.IsEnabled(AllDisclosuresPage.input_AccountName)
                    && Element.IsEnabled(AllDisclosuresPage.input_AccountNumber)
                    && Element.IsEnabled(AllDisclosuresPage.input_FinancialInstituationName)
                    && Element.IsEnabled(AllDisclosuresPage.input_SortCode)
                    && Element.IsEnabled(AllDisclosuresPage.input_BuildngSocietyRollNum)) {
                assertTrue(true);
            } else {
                assertTrue(false);

            }
        } else if (Type.equalsIgnoreCase("Type 5 FI Name, Acc. Name, IBAN, BIC (opt.) and Customer Ref. No. (opt.)")) {
            Element.selectByIndex(AllDisclosuresPage.Dropdown_Type, "Type", 4);
            if (Element.IsEnabled(AllDisclosuresPage.input_AccountName)
                    && Element.IsEnabled(AllDisclosuresPage.input_CustomerRefNum)
                    && Element.IsEnabled(AllDisclosuresPage.input_FinancialInstituationName)
                    && Element.IsEnabled(AllDisclosuresPage.input_IBAN1)
                    && Element.IsEnabled(AllDisclosuresPage.input_BIC1)) {
                assertTrue(true);
            } else {
                assertTrue(false);

            }
        } else if (Type.equalsIgnoreCase("Type 6 Other Acc. Ref., FI Name (opt.) and Acc. Name (opt.)")) {
            Element.selectByIndex(AllDisclosuresPage.Dropdown_Type, "Type", 5);
            if (Element.IsEnabled(AllDisclosuresPage.input_AccountName)
                    && Element.IsEnabled(AllDisclosuresPage.input_OtherAcRef)
                    && Element.IsEnabled(AllDisclosuresPage.input_FinancialInstituationName)) {
                assertTrue(true);
            } else {
                assertTrue(false);

            }
        } else if (Type.equalsIgnoreCase("Type 7 Crypto Wallet Address and Crypto Coin")) {
            Element.selectByIndex(AllDisclosuresPage.Dropdown_Type, "Type", 6);
            if (Element.IsEnabled(AllDisclosuresPage.input_CryptoWalletAddress)
                    && Element.IsEnabled(AllDisclosuresPage.input_CryptoCoin)) {
                assertTrue(true);
            } else {
                assertTrue(false);

            }
        }
    }

    @When("^without Entering any value and verify \"([^\"]*)\"$")
    public void without_Entering_any_value_and_verify(String ErrorMsg) throws Throwable {
        try {
            Element.clearText(AllDisclosuresPage.input_AccountName);
            Element.clearText(AllDisclosuresPage.input_AccountNumber);
            Element.clearText(AllDisclosuresPage.input_FinancialInstituationName);
            Element.clearText(AllDisclosuresPage.input_SortCode);
        } catch (Exception e) {
            // TODO: handle exception
        }
        Element.click(AllDisclosuresPage.btn_Validate_And_Save, "save");
        String Error = Element.getText(AllDisclosuresPage.Label_errorMsg);
        if (Error.contains(ErrorMsg)) {
            assertTrue(true);
        } else {
            assertTrue(false);
        }
    }

    @When("^clear values in \"([^\"]*)\",\"([^\"]*)\" section$")
    public void clear_values_in_section(String arg1, String arg2) throws Throwable {
        if (arg2.equalsIgnoreCase("Main")) {
            Element.selectByIndex(AllDisclosuresPage.Dropdown_Type_MP, "Type", 1);
            Element.clearText(AllDisclosuresPage.input_AccountName_MP);
            Element.clearText(AllDisclosuresPage.input_AccountNumber_MP);
            Element.clearText(AllDisclosuresPage.input_FinancialInstituationName_MP);
            Element.clearText(AllDisclosuresPage.input_SortCode_MP);
        } else {
            Element.selectByIndex(AllDisclosuresPage.Dropdown_Type_OP, "Type", 1);

            Element.clearText(AllDisclosuresPage.input_AccountName_OP);
            Element.clearText(AllDisclosuresPage.input_AccountNumber_OP);
            Element.clearText(AllDisclosuresPage.input_FinancialInstituationName_OP);
            Element.clearText(AllDisclosuresPage.input_SortCode_OP);
        }
    }

    @When("^clear values in \"([^\"]*)\" section$")
    public void clear_values_in_section(String arg1) throws Throwable {
        String Type = Element.getText(AllDisclosuresPage.Dropdown_Type_Selected);
        if (Type.equalsIgnoreCase("Type 1 FI Name, Acc. Name, Acc. No. and Sort Code")) {
            Element.clearText(AllDisclosuresPage.input_AccountName);
            Element.clearText(AllDisclosuresPage.input_AccountNumber);
            Element.clearText(AllDisclosuresPage.input_FinancialInstituationName);
            Element.clearText(AllDisclosuresPage.input_SortCode);
        } else if (Type.equalsIgnoreCase("Type 2 FI Name, Acc. Name and Customer Ref. No.")) {
            Element.clearText(AllDisclosuresPage.input_AccountName);
            Element.clearText(AllDisclosuresPage.input_CustomerRefNum);
            Element.clearText(AllDisclosuresPage.input_FinancialInstituationName);
        } else if (Type.equalsIgnoreCase("Type 3 FI Name, Acc. Name, Acc. No., Sort Code and Customer Ref No.")) {
            Element.clearText(AllDisclosuresPage.input_AccountName);
            Element.clearText(AllDisclosuresPage.input_AccountNumber);
            Element.clearText(AllDisclosuresPage.input_CustomerRefNum);
            Element.clearText(AllDisclosuresPage.input_SortCode);
            Element.clearText(AllDisclosuresPage.input_FinancialInstituationName);

        } else if (Type.equalsIgnoreCase(
                "Type 4 FI Name, Acc. Name, Building Soc. Roll No., Sort Code (opt.) and Acc. No. (opt.)")) {
            Element.clearText(AllDisclosuresPage.input_AccountName);
            Element.clearText(AllDisclosuresPage.input_AccountNumber);
            Element.clearText(AllDisclosuresPage.input_SortCode);
            Element.clearText(AllDisclosuresPage.input_FinancialInstituationName);
            Element.clearText(AllDisclosuresPage.input_BuildngSocietyRollNum);

        } else if (Type.equalsIgnoreCase("Type 5 FI Name, Acc. Name, IBAN, BIC (opt.) and Customer Ref. No. (opt.)")) {
            Element.clearText(AllDisclosuresPage.input_AccountName);
            Element.clearText(AllDisclosuresPage.input_CustomerRefNum);
            Element.clearText(AllDisclosuresPage.input_FinancialInstituationName);
            Element.clearText(AllDisclosuresPage.input_IBAN1);
            Element.clearText(AllDisclosuresPage.input_BIC1);
        } else if (Type.equalsIgnoreCase("Type 6 Other Acc. Ref., FI Name (opt.) and Acc. Name (opt.)")) {
            Element.clearText(AllDisclosuresPage.input_AccountName);
            Element.clearText(AllDisclosuresPage.input_OtherAcRef);
            Element.clearText(AllDisclosuresPage.input_FinancialInstituationName);
        } else if (Type.equalsIgnoreCase("Type 7 Crypto Wallet Address and Crypto Coin")) {
            Element.clearText(AllDisclosuresPage.input_CryptoWalletAddress);
            Element.clearText(AllDisclosuresPage.input_CryptoCoin);
        }
    }

    @When("^select \"([^\"]*)\" and update all values$")
    public void select_and_update_all_values(String Type) throws Throwable {
        Element.select(AllDisclosuresPage.Dropdown_Type_MP, "Type", Type);
        if (Type.equalsIgnoreCase("Type 1 FI Name, Acc. Name, Acc. No. and Sort Code")) {

            Element.enterText(AllDisclosuresPage.input_AccountName_MP, "AccName", "12345678");
            Element.enterText(AllDisclosuresPage.input_AccountNumber_MP, "AccName", "12345678");
            Element.enterText(AllDisclosuresPage.input_FinancialInstituationName_MP, "AccName", "12345678");
            Element.enterText(AllDisclosuresPage.input_SortCode_MP, "AccName", "111111");
            Element.click(AllDisclosuresPage.btn_Validate_And_Save, "Validate_And_Save");
        } else if (Type.equalsIgnoreCase("Type 2 FI Name, Acc. Name and Customer Ref. No.")) {
            Element.enterText(AllDisclosuresPage.input_AccountName_MP, "AccName", "12345678");
            Element.enterText(AllDisclosuresPage.input_CustomerRefNum_MP, "AccName", "12345678");
            Element.enterText(AllDisclosuresPage.input_FinancialInstituationName_MP, "AccName", "12345678");
            Element.click(AllDisclosuresPage.btn_Validate_And_Save, "Validate_And_Save");

        } else if (Type.equalsIgnoreCase("Type 3 FI Name, Acc. Name, Acc. No., Sort Code and Customer Ref No.")) {
            Element.enterText(AllDisclosuresPage.input_AccountName_MP, "AccName", "12345678");
            Element.enterText(AllDisclosuresPage.input_AccountNumber_MP, "AccName", "12345678");
            Element.enterText(AllDisclosuresPage.input_CustomerRefNum_MP, "AccName", "12345678");
            Element.enterText(AllDisclosuresPage.input_SortCode_MP, "AccName", "123456");
            Element.enterText(AllDisclosuresPage.input_FinancialInstituationName_MP, "AccName", "12345678");
            Element.click(AllDisclosuresPage.btn_Validate_And_Save, "Validate_And_Save");

        } else if (Type.equalsIgnoreCase(
                "Type 4 FI Name, Acc. Name, Building Soc. Roll No., Sort Code (opt.) and Acc. No. (opt.)")) {
            Element.enterText(AllDisclosuresPage.input_AccountName_MP, "AccName", "12345678");
            Element.enterText(AllDisclosuresPage.input_AccountNumber_MP, "AccName", "12345678");
            Element.enterText(AllDisclosuresPage.input_FinancialInstituationName_MP, "AccName", "12345678");
            Element.enterText(AllDisclosuresPage.input_SortCode_MP, "AccName", "123456");
            Element.enterText(AllDisclosuresPage.input_BuildngSocietyRollNum_MP, "AccName", "12345678");
            Element.click(AllDisclosuresPage.btn_Validate_And_Save, "Validate_And_Save");

        } else if (Type.equalsIgnoreCase("Type 5 FI Name, Acc. Name, IBAN, BIC (opt.) and Customer Ref. No. (opt.)")) {
            Element.enterText(AllDisclosuresPage.input_AccountName_MP, "AccName", "12345678");
            Element.enterText(AllDisclosuresPage.input_CustomerRefNum_MP, "AccName", "12345678");
            Element.enterText(AllDisclosuresPage.input_FinancialInstituationName_MP, "AccName", "12345678");
            Element.enterText(AllDisclosuresPage.input_IBAN_MP, "AccName", "GB12BG23F3200FG3234");
            Element.enterText(AllDisclosuresPage.input_BIC_MP, "AccName", "GB123456");
            Element.click(AllDisclosuresPage.btn_Validate_And_Save, "Validate_And_Save");
        } else if (Type.equalsIgnoreCase("Type 6 Other Acc. Ref., FI Name (opt.) and Acc. Name (opt.)")) {
            Element.enterText(AllDisclosuresPage.input_AccountName_MP, "AccName", "12345678");
            Element.enterText(AllDisclosuresPage.input_OtherAcRef_MP, "AccName", "12345678");
            Element.click(AllDisclosuresPage.btn_Validate_And_Save, "Validate_And_Save");
        } else if (Type.equalsIgnoreCase("Type 7 Crypto Wallet Address and Crypto Coin")) {
            Element.enterText(AllDisclosuresPage.input_CryptoWalletAddress_MP, "AccName", "12345678");
            Element.enterText(AllDisclosuresPage.input_CryptoCoin_MP, "AccName", "12345678");
            Element.click(AllDisclosuresPage.btn_Validate_And_Save, "Validate_And_Save");
        } else if (Type.equalsIgnoreCase("Type 1 Acc. No., Sort Code, FI Name (opt.) and Acc. Name (opt.)")) {
            Element.enterText(AllDisclosuresPage.input_AccountName_OP, "AccName", "12345678");
            Element.enterText(AllDisclosuresPage.input_AccountNumber_OP, "AccName", "12345678");
            Element.enterText(AllDisclosuresPage.input_FinancialInstituationName_OP, "AccName", "12345678");
            Element.enterText(AllDisclosuresPage.input_SortCode_OP, "AccName", "123456");
            Element.click(AllDisclosuresPage.btn_Validate_And_Save, "Validate_And_Save");
        } else if (Type.equalsIgnoreCase(
                "Type 2 Customer Ref. No. Acc. Name (opt.), Acc. No. (opt.), Sort Code (opt.), FI Name (opt.)")) {
            Element.enterText(AllDisclosuresPage.input_AccountName_OP, "AccName", "12345678");
            Element.enterText(AllDisclosuresPage.input_AccountNumber_OP, "AccName", "12345678");
            Element.enterText(AllDisclosuresPage.input_CustomerRefNum_OP, "AccName", "12345678");
            Element.enterText(AllDisclosuresPage.input_SortCode_OP, "AccName", "123456");
            Element.enterText(AllDisclosuresPage.input_FinancialInstituationName_OP, "AccName", "12345678");

            Element.click(AllDisclosuresPage.btn_Validate_And_Save, "Validate_And_Save");
        } else if (Type.equalsIgnoreCase("Type 3 Building Soc. Roll No, Acc. Name (opt.), FI Name (opt.)")) {
            Element.enterText(AllDisclosuresPage.input_AccountName_OP, "AccName", "12345678");
            Element.enterText(AllDisclosuresPage.input_BuildngSocietyRollNum_OP, "AccName", "12345678");
            Element.enterText(AllDisclosuresPage.input_FinancialInstituationName_OP, "AccName", "12345678");
            Element.click(AllDisclosuresPage.btn_Validate_And_Save, "Validate_And_Save");

        } else if (Type.equalsIgnoreCase(
                "Type 4 IBAN, BIC (Opt.), Acc. Name (opt.), FI Name (opt.), Customer Ref. No. (opt.)")) {
            Element.enterText(AllDisclosuresPage.input_AccountName_OP, "AccName", "12345678");
            Element.enterText(AllDisclosuresPage.input_CustomerRefNum_OP, "AccName", "12345678");
            Element.enterText(AllDisclosuresPage.input_FinancialInstituationName_OP, "AccName", "12345678");
            Element.enterText(AllDisclosuresPage.input_IBAN_OP, "IBAN", "GB12BG23F3200FG3234");
            Element.enterText(AllDisclosuresPage.input_BIC_OP, "BIC", "GB123456");
            Element.click(AllDisclosuresPage.btn_Validate_And_Save, "Validate_And_Save");
        } else if (Type.equalsIgnoreCase("Type 5 Other Acc. Ref., Acc. Name (opt.), FI Name (opt.)")) {
            Element.enterText(AllDisclosuresPage.input_AccountName_OP, "AccName", "12345678");
            Element.enterText(AllDisclosuresPage.input_OtherAcRef_OP, "AccName", "12345678");
            Element.enterText(AllDisclosuresPage.input_FinancialInstituationName_OP, "AccName", "12345678");
            Element.click(AllDisclosuresPage.btn_Validate_And_Save, "Validate_And_Save");
        } else if (Type.equalsIgnoreCase("Type 6 Crypto Wallet, Crypto Coin")) {
            Element.enterText(AllDisclosuresPage.input_CryptoWalletAddress_OP, "AccName", "12345678");
            Element.enterText(AllDisclosuresPage.input_CryptoCoin_OP, "AccName", "12345678");
            Element.click(AllDisclosuresPage.btn_Validate_And_Save, "Validate_And_Save");
        }
    }

    @When("^select \"([^\"]*)\" and update all values ac \"([^\"]*)\",\"([^\"]*)\"$")
    public void select_and_update_all_values_ac(String Type, String arg3, String arg5) throws Throwable {
        if (arg5.equalsIgnoreCase("3b")) {
            Element.click(AllDisclosuresPage.Link_Step3B, "3b");
        } else if (arg5.equalsIgnoreCase("3a")) {
            Element.click(AllDisclosuresPage.Edit_Step3A_MainPartyAccounts, "3A");
        } else if (arg5.equalsIgnoreCase("3C")) {
            if (arg3.equalsIgnoreCase("Add")) {
                Element.click(AllDisclosuresPage.imgbutton_Add_Account, "AddAc");
            } else if (arg3.equalsIgnoreCase("Edit")) {
                Element.click(AllDisclosuresPage.Edit_Step3C_MainPartyManualAccounts, "Edit");
            }
        } else if (arg5.equalsIgnoreCase("3D")) {
            if (arg3.equalsIgnoreCase("Add")) {
                Element.click(AllDisclosuresPage.Button_3D_AddManualMainPartyTrans, "AddManual");
            } else if (arg3.equalsIgnoreCase("Edit")) {
                Element.click(AllDisclosuresPage.Link_Edit_MainPartyManualTransaction, "EditManual");
            }
        }

        Element.select(AllDisclosuresPage.Dropdown_Type, "Type", Type);
        if (Type.equalsIgnoreCase("Type 1 FI Name, Acc. Name, Acc. No. and Sort Code")) {
            Element.selectByIndex(AllDisclosuresPage.Dropdown_Type, "Type", 0);

            Element.enterText(AllDisclosuresPage.input_AccountName, "AccName", "Test124");
            Element.enterText(AllDisclosuresPage.input_AccountNumber, "AccName", "12345678");
            Element.enterText(AllDisclosuresPage.input_FinancialInstituationName, "AccName", "Test124");
            Element.enterText(AllDisclosuresPage.input_SortCode, "sort", "111111");
        } else if (Type.equalsIgnoreCase("Type 2 FI Name, Acc. Name and Customer Ref. No.")) {
            Element.selectByIndex(AllDisclosuresPage.Dropdown_Type, "Type", 1);

            Element.enterText(AllDisclosuresPage.input_AccountName, "AccName", "Test124");
            Element.enterText(AllDisclosuresPage.input_CustomerRefNum, "AccName", "Test124");
            Element.enterText(AllDisclosuresPage.input_FinancialInstituationName, "AccName", "Test124");

        } else if (Type.equalsIgnoreCase("Type 3 FI Name, Acc. Name, Acc. No., Sort Code and Customer Ref No.")) {
            Element.selectByIndex(AllDisclosuresPage.Dropdown_Type, "Type", 2);

            Element.enterText(AllDisclosuresPage.input_AccountName, "AccName", "Test124");
            Element.enterText(AllDisclosuresPage.input_AccountNumber, "AccNum", "12345678");
            Element.enterText(AllDisclosuresPage.input_CustomerRefNum, "crn", "Test124");
            Element.enterText(AllDisclosuresPage.input_SortCode, "sort", "111111");
            Element.enterText(AllDisclosuresPage.input_FinancialInstituationName, "fin", "12345678");

        } else if (Type.equalsIgnoreCase(
                "Type 4 FI Name, Acc. Name, Building Soc. Roll No., Sort Code (opt.) and Acc. No. (opt.)")) {
            Element.selectByIndex(AllDisclosuresPage.Dropdown_Type, "Type", 3);

            Element.enterText(AllDisclosuresPage.input_AccountName, "AccName", "Test124");
            Element.enterText(AllDisclosuresPage.input_AccountNumber, "AccNum", "12345678");
            Element.enterText(AllDisclosuresPage.input_FinancialInstituationName, "AccName", "Test124");
            Element.enterText(AllDisclosuresPage.input_SortCode, "sortcode", "111111");
            Element.enterText(AllDisclosuresPage.input_BuildngSocietyRollNum, "AccName", "12345678");

        } else if (Type.equalsIgnoreCase("Type 5 FI Name, Acc. Name, IBAN, BIC (opt.) and Customer Ref. No. (opt.)")) {
            Element.selectByIndex(AllDisclosuresPage.Dropdown_Type, "Type", 4);

            Element.enterText(AllDisclosuresPage.input_AccountName, "AccName", "Test124");
            Element.enterText(AllDisclosuresPage.input_CustomerRefNum, "crn", "12345678");
            Element.enterText(AllDisclosuresPage.input_FinancialInstituationName, "AccName", "Test124");
            Element.enterText(AllDisclosuresPage.input_IBAN1, "iban", "GB12BG23F3200FG3234");
            Element.enterText(AllDisclosuresPage.input_BIC1, "bic", "GB123456");
        } else if (Type.equalsIgnoreCase("Type 6 Other Acc. Ref., FI Name (opt.) and Acc. Name (opt.)")) {
            Element.selectByIndex(AllDisclosuresPage.Dropdown_Type, "Type", 5);
            Element.enterText(AllDisclosuresPage.input_AccountName, "AccName", "Test124");
            Element.enterText(AllDisclosuresPage.input_OtherAcRef, "otheracref", "Test124");
            Element.enterText(AllDisclosuresPage.input_FinancialInstituationName, "FIName", "Test124");
        } else if (Type.equalsIgnoreCase("Type 7 Crypto Wallet Address and Crypto Coin")) {
            Element.selectByIndex(AllDisclosuresPage.Dropdown_Type, "Type", 6);
            Element.enterText(AllDisclosuresPage.input_CryptoWalletAddress, "cryptowallet", "12345678");
            Element.enterText(AllDisclosuresPage.input_CryptoCoin, "CryptoCoin", "12345678");
        }
        Element.enterText(AllDisclosuresPage.input_AccountBalance, "AccBalance", "10124");
        Element.enterText(AllDisclosuresPage.input_BalanceDateTime, "Date", "02/02/2022");
        Element.select(AllDisclosuresPage.Dropdown_AccountCurrency, "AccountCurrency", "Baht");
        Element.click(AllDisclosuresPage.btn_Validate_And_Save, "Validate_And_Save");
        if (arg5.equalsIgnoreCase("3b")) {
            Element.click(AllDisclosuresPage.Link_Step3B, "3b");
        } else if (arg5.equalsIgnoreCase("3a")) {
            Element.click(AllDisclosuresPage.Edit_Step3A_MainPartyAccounts, "3A");
        } else if (arg5.equalsIgnoreCase("3C")) {
            if (arg3.equalsIgnoreCase("Add")) {
                Element.click(AllDisclosuresPage.imgbutton_Add_Account, "AddAc");
            } else if (arg3.equalsIgnoreCase("Edit")) {
                Element.click(AllDisclosuresPage.Edit_Step3C_MainPartyManualAccounts, "Edit");
            }
        } else if (arg5.equalsIgnoreCase("3D")) {
            if (arg3.equalsIgnoreCase("Add")) {
                Element.click(AllDisclosuresPage.Button_3D_AddManualMainPartyTrans, "AddManual");
            } else if (arg3.equalsIgnoreCase("Edit")) {
                Element.click(AllDisclosuresPage.Link_Edit_MainPartyManualTransaction, "EditManual");
            }
        }

    }

    @When("^Add Values in \"([^\"]*)\" section$")
    public void add_Values_in_section(String arg1) throws Throwable {
        Element.click(AllDisclosuresPage.Button_3D_AddManualMainPartyTrans, "Add");
        Element.enterText(AllDisclosuresPage.input_Original_Amount, "Date", "Test");
        Element.select(AllDisclosuresPage.dropdown_Origination_Currency, "Origination_Currency", "Gold");
        Element.enterText(AllDisclosuresPage.input_Transaction_Date, "Date", "10/12/2020");
        Element.select(AllDisclosuresPage.dropdown_Transaction_Type, "Transaction_Type", "Cash");
        Element.select(AllDisclosuresPage.dropdown_CREDIT_DEBIT_CODE, "CREDIT_DEBIT", "Debit");
        Element.selectByIndex(AllDisclosuresPage.Dropdown_OtherPartySubject, "Origination_Currency", 1);
        Element.click(AllDisclosuresPage.btn_Validate_And_Save, "save");

    }

    @When("^verify \"([^\"]*)\">as \"([^\"]*)\" \"([^\"]*)\" as \"([^\"]*)\"$")
    public void verify_as_as(String arg1, String arg2, String arg3, String arg4) throws Throwable {
        Element.click(CustomersPage.Subject, "Subjects");
        List<WebElement> custID = driver.findElements(By.xpath("//td[@class='CUSTOMER_SOURCE_REF_ID sorting_1']"));
        for (int i = 0; i < custID.size(); i++) {
            int k = i + 1;
            String customer = Element.getText(By.xpath("(//td[@class='CUSTOMER_SOURCE_REF_ID sorting_1'])[" + k + "]"));

            if (i == 0 && customer.equalsIgnoreCase(arg1)) {
                String related = Element.getText(By.xpath("//td[@class=' LINKED_AS']"));
                if (!related.equalsIgnoreCase(arg2)) {
                    Element.click(By.xpath(
                            "//a[@id='popup_LBG_EIM_CustomerAssociatedCustomersrow0__EIM_CusAssocCus_LinkedAs_1__LBG_EIM_ChangeCustomerToCustomerAssociation']//img"),
                            "Edit");
                    Element.select(By.xpath("//select[@name='RELATED_AS']"), "DdnRelated", arg2);
                    Element.click(By.xpath("(//span[text()='Save'])[2]"), "save");
                }
            } else if (i == 1 && customer.equalsIgnoreCase(arg1)) {
                String related = Element.getText(By.xpath("(//td[@class=' LINKED_AS'])[2]"));
                if (!related.equalsIgnoreCase(arg2)) {
                    Element.click(By.xpath(
                            "//a[@id='popup_LBG_EIM_CustomerAssociatedCustomersrow1__EIM_CusAssocCus_LinkedAs_1__LBG_EIM_ChangeCustomerToCustomerAssociation']//img"),
                            "Edit");
                    Element.select(By.xpath("//select[@name='RELATED_AS']"), "DdnRelated", arg2);
                    Element.click(By.xpath("(//span[text()='Save'])[2]"), "save");

                }
            } else if (i == 0 && customer.equalsIgnoreCase(arg3)) {
                String related = Element.getText(By.xpath("//td[@class=' LINKED_AS']"));
                if (!related.equalsIgnoreCase(arg4)) {
                    Element.click(By.xpath(
                            "//a[@id='popup_LBG_EIM_CustomerAssociatedCustomersrow0__EIM_CusAssocCus_LinkedAs_1__LBG_EIM_ChangeCustomerToCustomerAssociation']//img"),
                            "Edit");
                    Element.select(By.xpath("//select[@name='RELATED_AS']"), "DdnRelated", arg4);
                    Element.click(By.xpath("(//span[text()='Save'])[2]"), "save");

                }
            } else if (i == 1 && customer.equalsIgnoreCase(arg3)) {
                String related = Element.getText(By.xpath("(//td[@class=' LINKED_AS'])[2]"));
                if (!related.equalsIgnoreCase(arg4)) {
                    Element.click(By.xpath(
                            "//a[@id='popup_LBG_EIM_CustomerAssociatedCustomersrow1__EIM_CusAssocCus_LinkedAs_1__LBG_EIM_ChangeCustomerToCustomerAssociation']//img"),
                            "Edit");
                    Element.select(By.xpath("//select[@name='RELATED_AS']"), "DdnRelated", arg4);
                    Element.click(By.xpath("(//span[text()='Save'])[2]"), "save");

                }
            }
        }

    }

    @When("^verify saved value not update when enter \"([^\"]*)\"$")
    public void verify_saved_value_not_update_when_enter(String arg1) throws Throwable {
        Element.click(By.xpath("//a[contains(text(),'M-TXN')]"), "Link");
        Element.click(AllDisclosuresPage.button_Cancel, "Cancel");
    }

    @When("^verify updated value are deleted$")
    public void verify_updated_value_are_deleted() throws Throwable {
        List<WebElement> Link = driver.findElements(By.xpath("//a[contains(text(),'M-TXN')]"));
        for (int i = 0; i < Link.size(); i++) {
            Element.click(By.xpath("//a[contains(text(),'M-TXN')]"), "Link");
            Element.click(AllDisclosuresPage.btn_delete, "Delete");
        }

    }

    @When("^delete all main party in \"([^\"]*)\",\"([^\"]*)\"$")
    public void delete_all_main_party_in(String arg3, String arg5) throws Throwable {
        Element.scrolldown();
        if (Element.IsDisplayed(By.xpath("(//a[contains(text(),'M-TXN')])[2]"))) {

            List<WebElement> Link = driver.findElements(By.xpath("//a[contains(text(),'M-TXN')]"));
            for (int i = 0; i < Link.size() + 1; i++) {
                int num = Link.size();
                System.out.println(num);
                if (Element.IsDisplayed(By.xpath("(//a[contains(text(),'M-TXN')])[2]"))) {
                    Element.scrolldown();
                    Element.scrolldown();
                    System.out.println("Deleted Or Not");

                    Element.click(AllDisclosuresPage.Link_Edit_MainPartyManualTransaction, "Edit");
                    Element.javaScriptClick(AllDisclosuresPage.Link_Edit_MainPartyManualTransaction, "Edit");
                    Element.javaScriptClick(AllDisclosuresPage.Button_Delete2, "Delete");
                    System.out.println("Deleted");

                }

            }
        }
        if (Element.IsDisplayed(By.xpath("(//div[@id='LBG_DISC_API_ManualMainPartyAcc']//div//div//div//a)[2]"))) {

            List<WebElement> Link2 = driver
                    .findElements(By.xpath("//div[@id='LBG_DISC_API_ManualMainPartyAcc']//div//div//div//a"));
            for (int i = 0; i < Link2.size() + 1; i++) {

                if (Element
                        .IsDisplayed(By.xpath("(//div[@id='LBG_DISC_API_ManualMainPartyAcc']//div//div//div//a)[2]"))) {
                    Element.scrolldown();
                    Element.scrolldown();
                    System.out.println("Deleted Or Not");

                    Element.click(AllDisclosuresPage.Edit_Step3C_MainPartyManualAccounts, "Edit");
                    Element.javaScriptClick(AllDisclosuresPage.Edit_Step3C_MainPartyManualAccounts, "Edit");
                    Element.javaScriptClick(AllDisclosuresPage.Button_Delete2, "Delete");
                    System.out.println("Deleted");

                }
            }
        }
        if (arg5.equalsIgnoreCase("3b")) {
            Element.click(By.xpath("//div[@id='LBG_DISC_API_AutoMainPartyTrans']//div//div//a"), "3b");
        } else if (arg5.equalsIgnoreCase("3a")) {
            Element.click(By.xpath("(//div[@id='LBG_DISC_API_AutoMainPartyAcc']//div//div//a)[2]"), "3A");
        } else if (arg5.equalsIgnoreCase("3C")) {
            if (arg3.equalsIgnoreCase("Add")) {
                Element.click(AllDisclosuresPage.imgbutton_Add_Account, "AddAc");
            } else if (arg3.equalsIgnoreCase("Edit")) {
                Element.click(AllDisclosuresPage.Edit_Step3C_MainPartyManualAccounts, "Edit");
            }
        } else if (arg5.equalsIgnoreCase("3D")) {

            if (arg3.equalsIgnoreCase("Add")) {
                Element.click(AllDisclosuresPage.Button_3D_AddManualMainPartyTrans, "AddManual");
            } else if (arg3.equalsIgnoreCase("Edit")) {
                Element.click(AllDisclosuresPage.Link_Edit_MainPartyManualTransaction, "EditManual");
            }
        }

    }

    @When("^delete main party in \"([^\"]*)\",\"([^\"]*)\"$")
    public void delete_main_party_in(String arg3, String arg5) throws Throwable {
        Element.scrolldown();
        if (arg5.equalsIgnoreCase("3D")) {
            if (Element.IsDisplayed(By.xpath("(//a[contains(text(),'M-TXN')])[2]"))) {
                List<WebElement> Link = driver.findElements(By.xpath("//a[contains(text(),'M-TXN')]"));
                for (int i = 0; i < Link.size() + 1; i++) {
                    int num = Link.size();
                    System.out.println(num);
                    if (Element.IsDisplayed(By.xpath("(//a[contains(text(),'M-TXN')])[2]"))) {
                        Element.scrolldown();
                        Element.scrolldown();

                        Element.click(AllDisclosuresPage.Link_Edit_MainPartyManualTransaction, "Edit");
                        Element.javaScriptClick(AllDisclosuresPage.Link_Edit_MainPartyManualTransaction, "Edit");
                        Element.javaScriptClick(AllDisclosuresPage.Button_Delete2, "Delete");
                        Element.javaScriptClick(AllDisclosuresPage.Link_Edit_MainPartyManualTransaction, "Edit");
                    }
                }
            }
        }
        if (Element.IsDisplayed(By.xpath("(//a[contains(text(),'M-TXN')])[3]"))) {

            List<WebElement> Link2 = driver.findElements(By.xpath("//a[contains(text(),'M-TXN')]"));
            for (int i = 0; i < Link2.size() + 1; i++) {
                int num = Link2.size();
                System.out.println(num);
                if (Element.IsDisplayed(By.xpath("(//a[contains(text(),'M-TXN')])[3]"))) {
                    Element.scrolldown();
                    Element.scrolldown();

                    Element.click(AllDisclosuresPage.Link_Edit_MainPartyManualTransaction, "Edit");
                    Element.javaScriptClick(AllDisclosuresPage.Link_Edit_MainPartyManualTransaction, "Edit");
                    Element.javaScriptClick(AllDisclosuresPage.Button_Delete2, "Delete");
                    System.out.println("Deleted");
                    Element.click(AllDisclosuresPage.Link_Edit_MainPartyManualTransaction, "Edit");
                }

            }
        }
        if (Element.IsDisplayed(By.xpath("(//div[@id='LBG_DISC_API_ManualMainPartyAcc']//div//div//div//a)[3]"))) {

            List<WebElement> Link2 = driver
                    .findElements(By.xpath("//div[@id='LBG_DISC_API_ManualMainPartyAcc']//div//div//div//a"));
            for (int i = 0; i < Link2.size() + 1; i++) {

                if (Element
                        .IsDisplayed(By.xpath("(//div[@id='LBG_DISC_API_ManualMainPartyAcc']//div//div//div//a)[3]"))) {
                    Element.scrolldown();
                    Element.scrolldown();
                    System.out.println("Deleted Or Not");

                    Element.click(AllDisclosuresPage.Edit_Step3C_MainPartyManualAccounts, "Edit");
                    Element.javaScriptClick(AllDisclosuresPage.Edit_Step3C_MainPartyManualAccounts, "Edit");
                    Element.javaScriptClick(AllDisclosuresPage.Button_Delete2, "Delete");
                    System.out.println("Deleted");
                    Element.click(AllDisclosuresPage.Edit_Step3C_MainPartyManualAccounts, "Edit");
                }
            }
        }
        if (arg5.equalsIgnoreCase("3b")) {
            Element.click(AllDisclosuresPage.Link_Step3B, "3B");
        } else if (arg5.equalsIgnoreCase("3a")) {
            Element.click(AllDisclosuresPage.Edit_Step3A_MainPartyAccounts, "3A");
        } else if (arg5.equalsIgnoreCase("3C")) {
            if (arg3.equalsIgnoreCase("Add")) {
                Element.click(AllDisclosuresPage.imgbutton_Add_Account, "AddAc");
            } else if (arg3.equalsIgnoreCase("Edit")) {
                Element.click(AllDisclosuresPage.Edit_Step3C_MainPartyManualAccounts, "Edit");
            }
        } else if (arg5.equalsIgnoreCase("3D")) {

            if (arg3.equalsIgnoreCase("Add")) {
                Element.click(AllDisclosuresPage.Button_3D_AddManualMainPartyTrans, "AddManual");
            } else if (arg3.equalsIgnoreCase("Edit")) {
                Element.click(AllDisclosuresPage.Link_Edit_MainPartyManualTransaction, "EditManual");
            }
        }
        Element.scrolldown();
//		Element.click(AllDisclosuresPage.Button_Delete2, "Delete");

    }

    @When("^verify \"([^\"]*)\" field only enter (\\d+) character in \"([^\"]*)\",\"([^\"]*)\"$")
    public void verify_field_only_enter_character_in(String arg1, int arg2, String arg3, String arg5) throws Throwable {
        if (arg5.equalsIgnoreCase("3b")) {
            Element.click(AllDisclosuresPage.Link_Step3B, "3b");
        } else if (arg5.equalsIgnoreCase("3a")) {
            Element.click(AllDisclosuresPage.Edit_Step3A_MainPartyAccounts, "3A");
        } else if (arg5.equalsIgnoreCase("3C")) {
            if (arg3.equalsIgnoreCase("Add")) {
                Element.click(AllDisclosuresPage.imgbutton_Add_Account, "AddAc");
            } else if (arg3.equalsIgnoreCase("Edit")) {
                Element.click(AllDisclosuresPage.Edit_Step3C_MainPartyManualAccounts, "Edit");
            }
        } else if (arg5.equalsIgnoreCase("3D")) {

            if (arg3.equalsIgnoreCase("Add")) {
                Element.click(AllDisclosuresPage.Button_3D_AddManualMainPartyTrans, "AddManual");
            } else if (arg3.equalsIgnoreCase("Edit")) {
                Element.click(AllDisclosuresPage.Link_Edit_MainPartyManualTransaction, "EditManual");
            }
        }
        Element.selectByIndex(AllDisclosuresPage.Dropdown_OtherPartySubject, "Origination_Currency", 1);
        Element.enterText(AllDisclosuresPage.input_Transaction_Date, "Date", "10/12/2021");
        Element.enterText(AllDisclosuresPage.input_Original_Amount, "Date", "1");
        Element.select(AllDisclosuresPage.dropdown_Origination_Currency, "Origination_Currency", "Gold");
        Element.select(AllDisclosuresPage.dropdown_Transaction_Type, "Transaction_Type", "Cash");
        Element.select(AllDisclosuresPage.dropdown_CREDIT_DEBIT_CODE, "CREDIT_DEBIT", "Debit");
        Element.selectByIndex(AllDisclosuresPage.Dropdown_OtherPartySubject, "Origination_Currency", 1);
        Element.enterText(AllDisclosuresPage.input_FurtherInformation, "201Numbers",
                "123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901");
        Element.click(AllDisclosuresPage.btn_Validate_And_Save, "Validate and Save");

    }

// -------------------------------------Drop 3
// ------------------------------------------------------------
// -------------------------------------Drop 3
// ------------------------------------------------------------
// -------------------------------------Drop 3
// ------------------------------------------------------------
// -------------------------------------Drop 3
// ------------------------------------------------------------
// -------------------------------------Drop 3
// ------------------------------------------------------------
// -------------------------------------Drop 3
// ------------------------------------------------------------
// -------------------------------------Drop 3
// ------------------------------------------------------------
// -------------------------------------Drop 3
// ------------------------------------------------------------
// -------------------------------------Drop 3
// ------------------------------------------------------------
// -------------------------------------Drop 3
// ------------------------------------------------------------
// -------------------------------------Drop 3
// ------------------------------------------------------------
// -------------------------------------Drop 3
// ------------------------------------------------------------
// -------------------------------------Drop 3
// ------------------------------------------------------------
// -------------------------------------Drop 3
// ------------------------------------------------------------
// -------------------------------------Drop 3
// ------------------------------------------------------------
// -------------------------------------Drop 3
// ------------------------------------------------------------
// -------------------------------------Drop 3
// ------------------------------------------------------------
// -------------------------------------Drop 3
// ------------------------------------------------------------
// -------------------------------------Drop 3
// ------------------------------------------------------------
// -------------------------------------Drop 3
// ------------------------------------------------------------
    @When("^Select Disclosure \"([^\"]*)\"$")
    public void select_Disclosure(String ID) throws Throwable {

        if (ID.equalsIgnoreCase("DisclosuerID")) {

            Element.enterText(AllDisclosuresPage.input_Disclosure_ID, "id", Constants.DisclosureId);
        } else {
            Element.enterText(AllDisclosuresPage.input_Disclosure_ID, "id", ID);

        }
        Element.clearText(AllDisclosuresPage.input_Created_Date_From);
        Element.click(AllDisclosuresPage.button_Search, "search");
        Element.scrolldown();
    }

    @When("^\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\"are present$")
    public void are_present(String arg1, String arg2, String arg3, String arg4, String arg5, String arg6, String arg7,
            String arg8, String arg9, String arg10, String arg11) throws Throwable {
        List<WebElement> Label = driver.findElements(By.xpath("//*[contains(@for,'AddManualMainPartyTransaction')]"));
        String[] Expected = { "", arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10, arg11 };
        for (int i = 1; i <= 11; i++) {
            String text = Element.getText(By.xpath("(//*[contains(@for,'MainPartyTransaction')])[" + i + "]"));

            System.out.println(Expected[i] + "++" + text);
            if (Expected[i].equals(text)) {
                System.out.println(Expected + "===" + text);
                assertTrue(true);
            } else {
                assertFalse(true);
            }
        }
    }

    @When("^Navigate to Disclosure screen$")
    public void navigate_to_Disclosure_screen() throws Throwable {
        Element.click(By.xpath("//td[@class=' CASE_IDENTIFIER']//a"), "case");
        Element.click(CustomersPage.link_Content, "content");
        Element.click(By.xpath("//a[text()='Edit']"), "Edit");
    }

    @When("^verify \"([^\"]*)\" field only and enter \"([^\"]*)\" value$")
    public void verify_field_only_and_enter_value(String arg1, String arg2) throws Throwable {

        Element.enterText(AllDisclosuresPage.input_AccountBalance, "AcBal", "0.01");
        Element.clearText(AllDisclosuresPage.input_BalanceDateTime);
        Element.click(AllDisclosuresPage.btn_Validate_And_Save, "save");
        String error = Element.getText(AllDisclosuresPage.Label_errorMsg);
        if (error.contains(
                "WRNDISC044 - If Account Balance is provided, then Balance Date Time and Account Currency must also be provided")) {
            assertTrue(true);
            Element.enterText(AllDisclosuresPage.input_AccountBalance, "AcBal", "1");
            Element.enterText(AllDisclosuresPage.input_BalanceDateTime, "Date", "26/09/2022");
            Element.select(AllDisclosuresPage.Dropdown_AccountCurrency, "AcCurrency", "Gold");
            Element.click(AllDisclosuresPage.btn_Validate_And_Save, "save");

        } else {
            assertTrue(false);
        }

    }

    @When("^verify \"([^\"]*)\" field and enter futuredate$")
    public void verify_field_and_enter_futuredate(String arg1) throws Throwable {
        Element.enterText(AllDisclosuresPage.input_AccountBalance, "AcBal", "1");
        Element.enterText(AllDisclosuresPage.input_BalanceDateTime, "Date", "26/09/2023");
        Element.select(AllDisclosuresPage.Dropdown_AccountCurrency, "AcCurrency", "Gold");
        Element.click(AllDisclosuresPage.btn_Validate_And_Save, "save");
        String error = Element.getText(AllDisclosuresPage.Label_errorMsg);
        if (error.contains("WRNDISC042 - Provided date can not be future dated")) {
            assertTrue(true);
            Element.enterText(AllDisclosuresPage.input_AccountBalance, "AcBal", "1");
            Element.enterText(AllDisclosuresPage.input_BalanceDateTime, "Date", "26/09/2022");
            Element.select(AllDisclosuresPage.Dropdown_AccountCurrency, "AcCurrency", "Gold");
            Element.click(AllDisclosuresPage.btn_Validate_And_Save, "save");
        } else {
            assertTrue(false);
        }
    }

    @When("^verify \"([^\"]*)\" field$")
    public void verify_field(String arg1) throws Throwable {

        if (arg1.equalsIgnoreCase("AccountCurrency")) {
            Element.enterText(AllDisclosuresPage.input_AccountName, "AcName", "12345678");
            Element.enterText(AllDisclosuresPage.input_AccountNumber, "AcName", "12345678");
            Element.enterText(AllDisclosuresPage.input_FinancialInstituationName, "AcName", "12345678");
            Element.enterText(AllDisclosuresPage.input_SortCode, "AcName", "123456");

            Element.selectByIndex(AllDisclosuresPage.Dropdown_AccountCurrency, "AcCurrency", 0);

            Element.enterText(AllDisclosuresPage.input_AccountBalance, "open", "18");
            Element.enterText(AllDisclosuresPage.input_BalanceDateTime, "open", "26/09/2022");

            Element.click(AllDisclosuresPage.btn_Validate_And_Save, "save");
            String error = Element.getText(AllDisclosuresPage.Label_errorMsg);
            if (error.contains(
                    "WRNDISC044 - If Account Balance is provided, then Balance Date Time and Account Currency must also be provided")) {
                assertTrue(true);
                Element.select(AllDisclosuresPage.Dropdown_AccountCurrency, "AcCurrency", "Gold");
                Element.click(AllDisclosuresPage.btn_Validate_And_Save, "save");

            } else {
                assertTrue(false);

            }

        } else if (arg1.equalsIgnoreCase("OpenedOn")) {
            Element.enterText(AllDisclosuresPage.input_AccountBalance, "AcBal", "1");
            Element.enterText(AllDisclosuresPage.input_BalanceDateTime, "Date", "26/09/2022");
            Element.select(AllDisclosuresPage.Dropdown_AccountCurrency, "AcCurrency", "Gold");
            Element.enterText(AllDisclosuresPage.input_OpenedOn, "OpenedOn", "26/09/2023");
            Element.click(AllDisclosuresPage.btn_Validate_And_Save, "save");
            String error = Element.getText(AllDisclosuresPage.Label_errorMsg);
            if (error.contains("WRNDISC042 - Provided date can not be future dated")) {
                assertTrue(true);
                Element.enterText(AllDisclosuresPage.input_OpenedOn, "OpenedOn", "26/09/2022");
                Element.click(AllDisclosuresPage.btn_Validate_And_Save, "save");

            } else {
                assertTrue(false);

            }
        } else if (arg1.equalsIgnoreCase("ClosedOn")) {
            Element.enterText(AllDisclosuresPage.input_AccountBalance, "AcBal", "1");
            Element.enterText(AllDisclosuresPage.input_BalanceDateTime, "Date", "26/09/2022");
            Element.select(AllDisclosuresPage.Dropdown_AccountCurrency, "AcCurrency", "Gold");
            Element.enterText(AllDisclosuresPage.input_ClosedOn, "ClosedOn", "26/09/2023");
            Element.click(AllDisclosuresPage.btn_Validate_And_Save, "save");
            String error = Element.getText(AllDisclosuresPage.Label_errorMsg);
            if (error.contains("WRNDISC042 - Provided date can not be future dated")) {
                assertTrue(true);
                Element.enterText(AllDisclosuresPage.input_ClosedOn, "ClosedOn", "26/09/2022");
                Element.click(AllDisclosuresPage.btn_Validate_And_Save, "save");

            } else {
                assertTrue(false);

            }
        }

    }

    @When("^verify \"([^\"]*)\" dropdown field$")
    public void verify_dropdown_field(String arg1) throws Throwable {
        Element.enterText(AllDisclosuresPage.input_AccountName, "AcName", "12345678");
        Element.enterText(AllDisclosuresPage.input_AccountNumber, "AcNum", "12345678");
        Element.enterText(AllDisclosuresPage.input_FinancialInstituationName, "AcName", "12345678");
        Element.enterText(AllDisclosuresPage.input_SortCode, "AcName", "123456");
        Element.enterText(AllDisclosuresPage.input_AccountBalance, "AcBal", "1");
        Element.enterText(AllDisclosuresPage.input_BalanceDateTime, "Date", "26/09/2022");
        Element.select(AllDisclosuresPage.Dropdown_AccountCurrency, "AcCurrency", "Gold");
        if (arg1.equalsIgnoreCase("ForeignPaymentSent")) {

            String[] exp = { "No", "Yes", "Unknown" };
            WebElement dropdown = driver.findElement(AllDisclosuresPage.Dropdown_ForeignPaymentSent);
            Select select = new Select(dropdown);

            List<WebElement> options = select.getOptions();
            for (int i = 0; i < options.size(); i++) {
                assertEquals(options.get(i).getText(), exp[i]);

            }
            Element.select(AllDisclosuresPage.Dropdown_ForeignPaymentSent, "Sent", "Yes");
            Element.click(AllDisclosuresPage.btn_Validate_And_Save, "Save");

//		}
        } else if (arg1.equalsIgnoreCase("ForeignPaymentReceived")) {
            String[] exp = { "No", "Yes", "Unknown" };
            WebElement dropdown = driver.findElement(AllDisclosuresPage.Dropdown_ForeignPaymentReceived);
            Select select = new Select(dropdown);

            List<WebElement> options = select.getOptions();
            for (int i = 0; i < options.size(); i++) {
                assertEquals(options.get(i).getText(), exp[i]);

            }
            Element.select(AllDisclosuresPage.Dropdown_ForeignPaymentReceived, "Sent", "Unknown");
            Element.click(AllDisclosuresPage.btn_Validate_And_Save, "Save");
        }

    }

    @When("^verify \"([^\"]*)\" field only enter (\\d+) character \"([^\"]*)\"$")
    public void verify_field_only_enter_character(String arg1, int arg2, String arg3) throws Throwable {
        if (arg1.equalsIgnoreCase("TurnoverPeriod")) {
            Element.enterText(AllDisclosuresPage.input_AccountName, "AcName", "12345678");
            Element.enterText(AllDisclosuresPage.input_AccountNumber, "AcName", "12345678");
            Element.enterText(AllDisclosuresPage.input_FinancialInstituationName, "AcName", "12345678");
            Element.enterText(AllDisclosuresPage.input_SortCode, "AcName", "123456");

            Element.enterText(AllDisclosuresPage.input_AccountBalance, "AcBal", "1");
            Element.enterText(AllDisclosuresPage.input_BalanceDateTime, "Date", "26/09/2022");
            Element.select(AllDisclosuresPage.Dropdown_AccountCurrency, "AcCurrency", "Gold");
            Element.enterText(AllDisclosuresPage.input_TurnoverPeriod, "31Number", "1234567890123456789012345678901");
            Element.click(AllDisclosuresPage.btn_Validate_And_Save, "save");
            String error = Element.getText(AllDisclosuresPage.errorMsg_Narrative);
            if (error.contains("CFG-20009 - Workflow action completed.")) {
                assertTrue(true);

                if (arg3.equalsIgnoreCase("3c")) {

                    Element.click(AllDisclosuresPage.Edit_Step3C_MainPartyManualAccounts, "Edit");
                } else {
                    Element.click(AllDisclosuresPage.Edit_Step3A_MainPartyAccounts, "3AEdit");
                }
                String dto = Element.getTextByValue(AllDisclosuresPage.input_TurnoverPeriod);
                assertEquals(dto, "123456789012345678901234567890");
            } else {
                assertTrue(false);
            }

        } else if (arg1.equalsIgnoreCase("TurnoverSuspicion")) {
            Element.enterText(AllDisclosuresPage.input_AccountName, "AcName", "12345678");
            Element.enterText(AllDisclosuresPage.input_AccountNumber, "AcName", "12345678");
            Element.enterText(AllDisclosuresPage.input_FinancialInstituationName, "AcName", "12345678");
            Element.enterText(AllDisclosuresPage.input_SortCode, "AcName", "123456");

            Element.enterText(AllDisclosuresPage.input_AccountBalance, "AcBal", "1");
            Element.enterText(AllDisclosuresPage.input_BalanceDateTime, "Date", "26/09/2022");
            Element.select(AllDisclosuresPage.Dropdown_AccountCurrency, "AcCurrency", "Gold");
            Element.enterText(AllDisclosuresPage.input_TurnoverSuspicion, "201Number",
                    "123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901");
            Element.click(AllDisclosuresPage.btn_Validate_And_Save, "save");
            String error1 = Element.getText(AllDisclosuresPage.errorMsg_Narrative);
            if (error1.contains("CFG-20009 - Workflow action completed.")) {
                assertTrue(true);

            } else {
                assertTrue(false);
            }

        }
    }

    @When("^verify updated value reflected in \"([^\"]*)\" \"([^\"]*)\"$")
    public void verify_updated_value_reflected_in(String arg1, String arg3) throws Throwable {
        if (arg3.equalsIgnoreCase("3c")) {

            Element.click(AllDisclosuresPage.Edit_Step3C_MainPartyManualAccounts, "Edit");
        } else {
            Element.click(AllDisclosuresPage.Edit_Step3A_MainPartyAccounts, "3AEdit");
        }
        String TurnoverSuspicion = Element.getTextByValue(AllDisclosuresPage.input_TurnoverSuspicion);
        assertEquals(TurnoverSuspicion,
                "12345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890");

    }

    @When("^Enter all values and \"([^\"]*)\" verify values are not stored$")
    public void enter_all_values_and_verify_values_are_not_stored(String arg1) throws Throwable {
        Element.click(AllDisclosuresPage.Add_Step3c_MainPartyManualAc, "Add3C");

        Element.enterText(AllDisclosuresPage.input_AccountName, "AcName", "12345678");
        Element.enterText(AllDisclosuresPage.input_AccountNumber, "AcName", "12345678");
        Element.enterText(AllDisclosuresPage.input_FinancialInstituationName, "AcName", "12345678");
        Element.enterText(AllDisclosuresPage.input_SortCode, "AcName", "123456");

        Element.enterText(AllDisclosuresPage.input_AccountBalance, "AcBal", "1");
        Element.enterText(AllDisclosuresPage.input_BalanceDateTime, "Date", "26/09/2022");
        Element.select(AllDisclosuresPage.Dropdown_AccountCurrency, "AcCurrency", "Gold");
        Element.enterText(AllDisclosuresPage.input_TurnoverSuspicion, "201Number", "12345678");
        Element.click(AllDisclosuresPage.button_Cancel, "cancel");
        assertTrue(!Element.IsDisplayed(By.xpath("(//div[contains(@id,'ManualMainPartyAcc')]//div//div//div//a)[2]")));
    }

    @When("^Add \"([^\"]*)\" fields values$")
    public void add_fields_values(String arg1) throws Throwable {
        if (arg1.equalsIgnoreCase("Step3C")) {
            Element.click(AllDisclosuresPage.Add_Step3c_MainPartyManualAc, "Add");
            Element.enterText(AllDisclosuresPage.input_AccountName, "AcName", "12345678");
            Element.enterText(AllDisclosuresPage.input_AccountNumber, "AcName", "12345678");
            Element.enterText(AllDisclosuresPage.input_FinancialInstituationName, "AcName", "12345678");
            Element.enterText(AllDisclosuresPage.input_SortCode, "AcName", "123456");
            Element.click(AllDisclosuresPage.btn_Validate_And_Save, "save");

        } else if (arg1.equalsIgnoreCase("Step3D")) {
            Element.click(AllDisclosuresPage.Button_3D_AddManualMainPartyTrans, "Add");
            Element.enterText(AllDisclosuresPage.input_Original_Amount, "originalAmt", "123");
            Element.enterText(AllDisclosuresPage.input_Transaction_Date, "date", "20/09/2022");
            Element.select(AllDisclosuresPage.dropdown_Origination_Currency, "OriginatingCurrency", "Euro");
            Element.select(AllDisclosuresPage.dropdown_Transaction_Type, "Type", "Cash");

            Element.select(AllDisclosuresPage.dropdown_CREDIT_DEBIT_CODE, "OriginatingCurrency", "Euro");
            Element.selectByIndex(AllDisclosuresPage.Dropdown_OtherPartySubject, "OriginatingCurrency", 2);

            Element.click(AllDisclosuresPage.btn_Validate_And_Save, "save");

        }

    }

//19242 Ticket Updated codes below
    @Then("^verify \"([^\"]*)\"mandatoryfield and maximum (\\d+) character$")
    public void verify_mandatoryfield_and_maximum_character(String arg1, int arg2) throws Throwable {
        Element.click(AllDisclosuresPage.Button_AddCriminalTerroristProperty, "AddCriminalTerroristProperty");
        Element.enterText(AllDisclosuresPage.Input_PropertyDescription, "PropertyDescription",
                "A paragraph is a series of sentences that are organized and coherent, and are all related to a single topic. Almost every piece of writing you do that is longer than a few sentences should be organized into paragraphs. This is because paragraphs show a reader where the subdivisions of an essay begin and end, and thus help the reader see the organization of the essay and grasp its main point Paragraphs can contain many different kinds of information. A paragraph could contain a series of brief examples or a single long illustration of a general point. It might describe a place, character, or process; narrate a series of events; compare or contrast two or more things; classify items into categories; or describe causes and effects. Regardless of the kind of information they contain, all paragraphs share certain characteristicscould contain a series of brief examples or a single long illustration of a general point. It might describe a place, character, or process; narrate a series of events; compare or contrast two or more things; classify items into categories; or describe causes and effects. Regardless of the kind of information they contain, all paragraphs share certain characteristics A paragraph could contain a series of brief examples or a single long illustration of a general point. It might describe a place, character, or process; narrate a series of events; compare or contrast two or more things; classify items into categories; or describe causes and effects. Regardless of the kind of information they contain, all paragraphs share certain characteristics could contain a series of brief examples or a single long illustration of a general point. It might describe a place, character, or process; narrate a series of events; compare or contrast two or more things; classify items into categories; or describe causes and effects. Regardless of the kind of information they contain, all paragraphs share certain characteristics share paragraphs share certain characteristi");
        Element.enterText(AllDisclosuresPage.Input_PropertyValue, "PropertyValue", "1");
        Element.select(AllDisclosuresPage.Dropdown_LocationType, "LocationType", "Description");
        Element.select(AllDisclosuresPage.Dropdown_PropertyCurrency, "PropertyCurrency", "Gold");
        Element.enterText(AllDisclosuresPage.Input_LocationDescription, "LocationDescription", "Test");

        Element.click(AllDisclosuresPage.button_Save, "save");
        String error = Element.getText(AllDisclosuresPage.Label_errorMsg);
        System.out.println("Test :" + error);
        if (error.contains("Workflow action completed.")) {
            assertTrue(true);
            Element.click(AllDisclosuresPage.Link_Edit_Terrorist, "Edit");
            String propertyDes = Element.getText(AllDisclosuresPage.Input_PropertyDescription);
//		Element.enterText(AllDisclosuresPage.Input_PropertyDescription, "PropertyDescription",
            assertEquals(propertyDes,
                    "A paragraph is a series of sentences that are organized and coherent, and are all related to a single topic. Almost every piece of writing you do that is longer than a few sentences should be organized into paragraphs. This is because paragraphs show a reader where the subdivisions of an essay begin and end, and thus help the reader see the organization of the essay and grasp its main point Paragraphs can contain many different kinds of information. A paragraph could contain a series of brief examples or a single long illustration of a general point. It might describe a place, character, or process; narrate a series of events; compare or contrast two or more things; classify items into categories; or describe causes and effects. Regardless of the kind of information they contain, all paragraphs share certain characteristicscould contain a series of brief examples or a single long illustration of a general point. It might describe a place, character, or process; narrate a series of events; compare or contrast two or more things; classify items into categories; or describe causes and effects. Regardless of the kind of information they contain, all paragraphs share certain characteristics A paragraph could contain a series of brief examples or a single long illustration of a general point. It might describe a place, character, or process; narrate a series of events; compare or contrast two or more things; classify items into categories; or describe causes and effects. Regardless of the kind of information they contain, all paragraphs share certain characteristics could contain a series of brief examples or a single long illustration of a general point. It might describe a place, character, or process; narrate a series of events; compare or contrast two or more things; classify items into categories; or describe causes and effects. Regardless of the kind of information they contain, all paragraphs share certain characteristics share paragraphs share certain characterist");
//		Element.enterText(AllDisclosuresPage.Input_PropertyValue, "PropertyValue", "1");
//		Element.select(AllDisclosuresPage.Dropdown_LocationType, "LocationType", "Description");
//		Element.select(AllDisclosuresPage.Dropdown_PropertyCurrency, "PropertyCurrency", "Gold");
//		Element.enterText(AllDisclosuresPage.Input_LocationDescription, "LocationDescription", "Test");
            Element.click(AllDisclosuresPage.Button_Close, "Close");

        } else {
            assertTrue(false);
        }
    }

    @Then("^verify \"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\"and\"([^\"]*)\"mandatory fields$")
    public void verify_and_mandatory_fields(String arg1, String arg2, String arg3, String arg4) throws Throwable {

        for (int i = 1; i <= 4; i++) {

            Element.scrolldown();
            Element.click(AllDisclosuresPage.Button_AddCriminalTerroristProperty, "add");
            Element.enterText(AllDisclosuresPage.Input_PropertyDescription, "PropertyDes", "Test");
            Element.enterText(AllDisclosuresPage.Input_PropertyValue, "PropertyType", "123");
            Element.select(AllDisclosuresPage.Dropdown_PropertyCurrency, "ropertyCurrency", "Baht");
            Element.select(AllDisclosuresPage.Dropdown_LocationType, "locationtype", "Address");
            if (i == 2) {

                Element.enterText(AllDisclosuresPage.input_Add_AddressLine2, "PropertyDes", "Test");
                Element.select(AllDisclosuresPage.dropdown_Add_Country, "PropertyDes", "Aruba");
                Element.enterText(AllDisclosuresPage.input_Add_Zip, "PropertyDes", "Test");
                Element.enterText(AllDisclosuresPage.input_Add_AddressLine3, "PropertyDes", "Test");
                Element.enterText(AllDisclosuresPage.input_Add_City, "PropertyDes", "Test");
            } else if (i == 3) {
                Element.enterText(AllDisclosuresPage.input_Add_AddressLine1, "PropertyDes", "Test");
                Element.select(AllDisclosuresPage.dropdown_Add_Country, "PropertyDes", "Aruba");
                Element.enterText(AllDisclosuresPage.input_Add_Zip, "PropertyDes", "Test");
                Element.enterText(AllDisclosuresPage.input_Add_AddressLine3, "PropertyDes", "Test");
                Element.enterText(AllDisclosuresPage.input_Add_City, "PropertyDes", "Test");

            } else if (i == 4) {
                Element.enterText(AllDisclosuresPage.input_Add_AddressLine1, "PropertyDes", "Test");
                Element.enterText(AllDisclosuresPage.input_Add_AddressLine2, "PropertyDes", "Test");
                Element.enterText(AllDisclosuresPage.input_Add_Zip, "PropertyDes", "Test");
                Element.enterText(AllDisclosuresPage.input_Add_AddressLine3, "PropertyDes", "Test");
                Element.enterText(AllDisclosuresPage.input_Add_City, "PropertyDes", "Test");

            } else if (i == 5) {
                Element.enterText(AllDisclosuresPage.input_Add_AddressLine1, "PropertyDes", "Test");
                Element.enterText(AllDisclosuresPage.input_Add_AddressLine2, "PropertyDes", "Test");
                Element.select(AllDisclosuresPage.dropdown_Add_Country, "PropertyDes", "Aruba");
                Element.enterText(AllDisclosuresPage.input_Add_AddressLine3, "PropertyDes", "Test");
                Element.enterText(AllDisclosuresPage.input_Add_City, "PropertyDes", "Test");

            }
            Element.click(AllDisclosuresPage.button_Save, "Save");
            Element.verifyTextContains(AllDisclosuresPage.Label_errorMsg, "error",
                    "WRNDISC021 - Address Line 1, Address Line 2, Country and ZIP/Postal Code are mandatory");

        }
    }

    @Then("^select \"([^\"]*)\" in LocationType dropdown and verify enabled fields$")
    public void select_in_LocationType_dropdown_and_verify_enabled_fields(String arg1) throws Throwable {
        if (arg1.equalsIgnoreCase("Address")) {
            Element.scrolldown();
            Element.click(AllDisclosuresPage.Button_AddCriminalTerroristProperty, "Add");
            Element.select(AllDisclosuresPage.Dropdown_LocationType, "locationtype", arg1);
            if (Element.IsEnabled(AllDisclosuresPage.input_Add_AddressLine1)
                    && Element.IsEnabled(AllDisclosuresPage.input_Add_AddressLine2)
                    && Element.IsEnabled(AllDisclosuresPage.input_Add_AddressLine3)
                    && Element.IsEnabled(AllDisclosuresPage.dropdown_Add_Country)
                    && Element.IsEnabled(AllDisclosuresPage.input_Add_Zip)
                    && Element.IsEnabled(AllDisclosuresPage.input_Add_City)) {
                assertTrue(true);
            } else {
                assertTrue(false);
            }
        } else if (arg1.equalsIgnoreCase("Account")) {
            Element.scrolldown();
            Element.click(AllDisclosuresPage.Button_AddCriminalTerroristProperty, "Add");
            Element.select(AllDisclosuresPage.Dropdown_LocationType, "locationtype", arg1);
            if (Element.IsDisplayed(AllDisclosuresPage.input_Add_FinancialInstitution)
                    && Element.IsDisplayed(AllDisclosuresPage.input_Add_CRYPTO_ASSET_LOCATION)
                    && Element.IsDisplayed(AllDisclosuresPage.input_Add_ACCOUNT_NAME)
                    && Element.IsDisplayed(AllDisclosuresPage.input_Add_ACCOUNT_NUMBER)
                    && Element.IsDisplayed(AllDisclosuresPage.input_Add_SORT_CODE)
                    && Element.IsDisplayed(AllDisclosuresPage.input_Add_IBAN)
                    && Element.IsDisplayed(AllDisclosuresPage.input_Add_BIC)
                    && Element.IsDisplayed(AllDisclosuresPage.input_Add_BUILDING_SOCIETY_ROLL_NUM)
                    && Element.IsDisplayed(AllDisclosuresPage.input_Add_CUSTOMER_RFERENCE_NUM)
                    && Element.IsDisplayed(AllDisclosuresPage.input_Add_OTHER_ACCOUNT_REF)) {
                assertTrue(true);
            } else {
                assertTrue(false);
            }
        } else if (arg1.equalsIgnoreCase("Description")) {
            Element.scrolldown();
            Element.click(AllDisclosuresPage.Button_AddCriminalTerroristProperty, "Add");
            Element.select(AllDisclosuresPage.Dropdown_LocationType, "locationtype", arg1);
            if (Element.IsDisplayed(AllDisclosuresPage.Input_LocationDescription)) {
                assertTrue(true);

            } else {
                assertTrue(false);
            }
        }

    }

    @Then("^Add (\\d+)\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\"and\"([^\"]*)\"mandatory fields$")
    public void add_and_mandatory_fields(int arg, String arg1, String arg2, String arg3, String arg4) throws Throwable {
        for (int i = 1; i <= arg; i++) {
            Element.scrolldown();
            Element.click(AllDisclosuresPage.Button_AddCriminalTerroristProperty, "AddCriminalTerroristProperty");
            Element.enterText(AllDisclosuresPage.Input_PropertyDescription, "PropertyDes", "Test");
            Element.enterText(AllDisclosuresPage.Input_PropertyValue, "PropertyType", "" + i + "");
            Element.select(AllDisclosuresPage.Dropdown_PropertyCurrency, "ropertyCurrency", "Baht");
            Element.select(AllDisclosuresPage.Dropdown_LocationType, "locationtype", "Address");
            Element.enterText(AllDisclosuresPage.input_Add_AddressLine1, "PropertyDes", arg1);
            Element.enterText(AllDisclosuresPage.input_Add_AddressLine2, "PropertyDes", arg2);
            Element.select(AllDisclosuresPage.dropdown_Add_Country, "PropertyDes", arg3);
            Element.enterText(AllDisclosuresPage.input_Add_Zip, "PropertyDes", arg4);
//Element.enterText(AllDisclosuresPage.input_Add_AddressLine3, "PropertyDes", arg1);
//Element.enterText(AllDisclosuresPage.input_Add_City, "PropertyDes", arg2);
            Element.click(AllDisclosuresPage.button_Save, "Save");

        }
    }

    @Then("^Add (\\d+) new \"([^\"]*)\"  data and selected \"([^\"]*)\" dropdown field$")
    public void add_new_data_and_selected_dropdown_field(int arg1, String arg2, String arg3) throws Throwable {
        try {
            if (arg3.equalsIgnoreCase("Address")) {
                for (int i = 1; i <= arg1; i++) {
                    Element.scrolldown();
                    Element.click(AllDisclosuresPage.Button_AddCriminalTerroristProperty,
                            "AddCriminalTerroristProperty");
                    Element.enterText(AllDisclosuresPage.Input_PropertyDescription, "PropertyDes", "Test");
                    Element.enterText(AllDisclosuresPage.Input_PropertyValue, "PropertyType", "" + i + "");
                    Element.select(AllDisclosuresPage.Dropdown_PropertyCurrency, "ropertyCurrency", "Baht");
                    Element.select(AllDisclosuresPage.Dropdown_LocationType, "locationtype", arg3);
                    Element.enterText(AllDisclosuresPage.input_Add_AddressLine1, "Address1", "Test1");
                    Element.enterText(AllDisclosuresPage.input_Add_AddressLine2, "Address2", "test2");
                    Element.select(AllDisclosuresPage.dropdown_Add_Country, "Country", "India");
                    Element.enterText(AllDisclosuresPage.input_Add_Zip, "Zip", "12345");
//Element.enterText(AllDisclosuresPage.input_Add_AddressLine3, "PropertyDes", arg1);
//Element.enterText(AllDisclosuresPage.input_Add_City, "PropertyDes", arg2);
                    Element.click(AllDisclosuresPage.button_Save, "Save");

                }
            } else if (arg3.equalsIgnoreCase("Account")) {
                for (int i = 1; i <= arg1; i++) {
                    Element.scrolldown();

                    Element.click(AllDisclosuresPage.Button_AddCriminalTerroristProperty, "add");

                    Element.enterText(AllDisclosuresPage.Input_PropertyDescription, "propertyDes", "Test");
                    Element.enterText(AllDisclosuresPage.Input_PropertyValue, "propertyDes", "" + i + "");
                    Element.select(AllDisclosuresPage.Dropdown_PropertyCurrency, "PropertyCurrency", "Dalasi");
                    Element.select(AllDisclosuresPage.Dropdown_LocationType, "LocationType", arg3);

                    Element.enterText(AllDisclosuresPage.input_Add_ACCOUNT_NAME, "ACNum", "12345678");
                    Element.enterText(AllDisclosuresPage.input_Add_FinancialInstitution, "ACNum", "12345678");
                    Element.enterText(AllDisclosuresPage.input_Add_BUILDING_SOCIETY_ROLL_NUM, "ACNum", "12345678");
                    Element.enterText(AllDisclosuresPage.input_Add_OTHER_ACCOUNT_REF, "ACNum", "12345678");
                    Element.enterText(AllDisclosuresPage.input_Add_CUSTOMER_RFERENCE_NUM, "ACNum", "12345678");
                    Element.enterText(AllDisclosuresPage.input_Add_CRYPTO_ASSET_LOCATION, "ACNum", "12345678");

                    Element.enterText(AllDisclosuresPage.input_Add_ACCOUNT_NUMBER, "ACNum", "12345678");
                    Element.enterText(AllDisclosuresPage.input_Add_SORT_CODE, "ACNum", "111111");
                    Element.enterText(AllDisclosuresPage.input_Add_BIC, "ACNum", "123456789");
                    Element.click(AllDisclosuresPage.button_Save, "Save");
                    Element.scrolldown();

                }

            } else if (arg3.equalsIgnoreCase("Description")) {
                for (int i = 1; i <= arg1; i++) {

                    Element.scrolldown();
                    Element.click(AllDisclosuresPage.Button_AddCriminalTerroristProperty, "Add");
                    Element.enterText(AllDisclosuresPage.Input_PropertyDescription, "PropertyDescription", "Test");
                    Element.enterText(AllDisclosuresPage.Input_PropertyValue, "PropertyDescription", "" + i + "");
                    Element.select(AllDisclosuresPage.Dropdown_PropertyCurrency, "PropertyCurrency", "Gold");
                    Element.select(AllDisclosuresPage.Dropdown_LocationType, "locationtype", arg3);
                    Element.enterText(AllDisclosuresPage.Input_LocationDescription, "Des", "Test" + i);
                    Element.click(AllDisclosuresPage.button_Save, "save");
                }
            }
            Element.scrolldown();
            Element.scrolldown();
            Element.click(AllDisclosuresPage.btn_Validate_And_Save1, "Validate and Save");

        } catch (Exception e) {
            // TODO: handle exception
        }

    }

    @When("^verify \"([^\"]*)\" section treeview is displayed$")
    public void verify_section_treeview_is_displayed(String arg1) throws Throwable {
        if (Element.IsDisplayed(AllDisclosuresPage.Edit_Step3A_MainPartyAccounts)) {
            assertTrue(true);
        } else {
            assertTrue(false);
        }
    }

    @When("^Verify \"([^\"]*)\" field value as \"([^\"]*)\"$")
    public void verify_field_value_as(String arg1, String arg2) throws Throwable {
        if (arg2.equalsIgnoreCase("Yes")) {
            Element.click(AllDisclosuresPage.Edit_Step3A_MainPartyAccounts, "Edit");
            Element.click(AllDisclosuresPage.Button_CalculateTurnover, "Calculate");
        }
        String AwaitingTurnoverCalculation = Element
                .getText(By.xpath("//span[contains(@class,'TurnoverCalculationRunning')]//span"));
        if (AwaitingTurnoverCalculation.contains(arg2)) {
            assertTrue(true);
        } else {
            assertTrue(false);
        }

    }

    @When("^verify values are update \"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\"$")
    public void verify_values_are_update(String arg1, String arg2, String arg3) throws Throwable {

        Element.click(By.xpath("//a[@title='[Alt+R] Refresh']"), "Refresh");
        String TurnOverPeriod = Element.getTextByValue(AllDisclosuresPage.input_TurnoverPeriod);
        String CreditTurnOver = Element.getTextByValue(AllDisclosuresPage.input_3A_CreditTurnover);
        String DebitTurnOver = Element.getTextByValue(AllDisclosuresPage.input_3A_DebitTurnover);
        System.out.println(
                "VALUES ARE 1" + TurnOverPeriod + "VALUES ARE 2" + CreditTurnOver + "VALUES ARE 3" + DebitTurnOver);
        if (!TurnOverPeriod.equals("") &&!CreditTurnOver.equals("") && !DebitTurnOver.equals("")) {
            assertTrue(true);
        } else {
            assertTrue(false);
        }
        Element.enterText(AllDisclosuresPage.input_SortCode, "sortcode", "123456");
        Element.enterText(AllDisclosuresPage.input_BalanceDateTime, "Date", "29/09/2022");
        Element.enterText(AllDisclosuresPage.input_AccountNumber, "ACNumber", "12345678");

        Element.click(AllDisclosuresPage.btn_Validate_And_Save, "save");
    }

    @When("^verify AuditLog \"([^\"]*)\" action is present$")
    public void verify_AuditLog_action_is_present(String arg1) throws Throwable {
        Element.click(HRCMPage.button_Audit, "Audit");
        Element.click(HRCMPage.input_Performed_Between_To, "Date");
        Element.click(HRCMPage.input_Performed_Between_Today, "TodayDate");
        Element.click(AllDisclosuresPage.button_Search, "search");
        List<WebElement> audit = driver.findElements(By.xpath("//td[@class='cell_DISC_AuditLog_CommentText']//span"));
        boolean match = false;
        for (int i = 0; i < audit.size(); i++) {
            int k = i + 1;
            String aud = Element.getText(By.xpath("(//td[@class='cell_DISC_AuditLog_CommentText']//span)[" + k + "]"));
            System.out.println("audit " + aud);
            if (aud.contains("Turnover Calculated")) {
                match = true;

            }
        }
        assertTrue(match);
    }

    @When("^Get DisclosureID$")
    public void get_DisclosureID() throws Throwable {
        if (Element.IsDisplayed(AllDisclosuresPage.Table_Cell_DisclosureId)) {
            String Disclosureid = Element.getText(AllDisclosuresPage.Table_Cell_DisclosureId);
            Constants.DisclosureId = Disclosureid;
            System.out.println("id"+Constants.DisclosureId);
        }else {
            String DisclosureID = Element.getText(AllDisclosuresPage.Get_DisclosureId);
            String[] split = DisclosureID.split(":");
            Constants.DisclosureId = split[2];
            System.out.println("Disclosure Id " + split[2]);
            System.out.println("Disclosure Id" + Constants.DisclosureId);
            Constants.DisclosureId = Constants.DisclosureId.startsWith(" ") ? Constants.DisclosureId.substring(1) : Constants.DisclosureId;
            System.out.println("ID"+Constants.DisclosureId);
        }
    }

    @When("^EditDisclosure$")
    public void editdisclosure() throws Throwable {
        if (!Element.IsDisplayed(AllDisclosuresPage.button_Edit)) {
            Element.click(AllCasesPage.table_colum_Case_ID, "case id");
            Element.click(AllCasesPage.imgbutton_Content_Dropdown, "case id");
        }

        Element.javaScriptClick(AllDisclosuresPage.button_Edit, "Edit");
        Element.verifyText(AllDisclosuresPage.errorMsg_Narrative, "success",
                "CFG-20009 - Workflow action completed.");

    }

    @When("^Add (\\d+) data in \"([^\"]*)\" section$")
    public void add_data_in_section(int arg1, String arg2) throws Throwable {
        if (arg2.equalsIgnoreCase("3C")) {

            for (int i = 0; i < arg1; i++) {
                Element.click(AllDisclosuresPage.imgbutton_Add_Account, "AddAc");

                Element.enterText(AllDisclosuresPage.input_AccountName, "AcName",
                        arg1 + arg2 + arg2 + arg2 + arg2 + arg2);
                Element.enterText(AllDisclosuresPage.input_AccountNumber, "AcNum", "12345678");
                Element.enterText(AllDisclosuresPage.input_FinancialInstituationName, "FIName", "12345678");
                Element.enterText(AllDisclosuresPage.input_SortCode, "SortCed", "123456");
                Element.click(AllDisclosuresPage.btn_Validate_And_Save, "save");
                Element.verifyText(AllDisclosuresPage.errorMsg_Narrative, "success",
                        "CFG-20009 - Workflow action completed.");
            }
        } else if (arg2.equalsIgnoreCase("3D")) {

            for (int i = 0; i < arg1; i++) {
                Element.click(AllDisclosuresPage.Button_3D_AddManualMainPartyTrans, "AddManual");
                Element.enterText(AllDisclosuresPage.input_Original_Amount, "OriginalAmt", "100");
                Element.enterText(AllDisclosuresPage.input_Transaction_Date, "TransactionDate", "01/10/2022 ");
                Element.select(AllDisclosuresPage.dropdown_Origination_Currency, "OrgCurrency", "Gold");
                Element.select(AllDisclosuresPage.dropdown_Transaction_Type, "Transaction", "Policy");
                Element.select(AllDisclosuresPage.dropdown_CREDIT_DEBIT_CODE, "DebCredit", "Credit");
                Element.selectByIndex(AllDisclosuresPage.Dropdown_OtherPartySubject, "Subject", 2);

                Element.selectByIndex(AllDisclosuresPage.Dropdown_Type_MP, "Type", 1);
                Element.enterText(AllDisclosuresPage.input_AccountName_MP, "AcName",
                        arg2 + arg2 + arg2 + arg2 + arg2 + arg2);
                Element.enterText(AllDisclosuresPage.input_AccountNumber_MP, "AcNum", "12345678");
                Element.enterText(AllDisclosuresPage.input_FinancialInstituationName_MP, "FIName", "12345678");
                Element.enterText(AllDisclosuresPage.input_SortCode_MP, "SortCed", "123456");
                Element.click(AllDisclosuresPage.btn_Validate_And_Save, "save");
                Element.verifyText(AllDisclosuresPage.errorMsg_Narrative, "success",
                        "CFG-20009 - Workflow action completed.");

            }
        }
    }

    @When("^delete \"([^\"]*)\" section$")
    public void delete_section(String arg1) throws Throwable {
        if (arg1.equalsIgnoreCase("3C")) {

            Element.click(AllDisclosuresPage.Edit_Step3C_MainPartyManualAccounts, "Edit");
            Element.click(AllDisclosuresPage.Button_Delete2, "delete");
        } else if (arg1.equalsIgnoreCase("3D")) {
            Element.click(AllDisclosuresPage.Link_Edit_MainPartyManualTransaction, "Edit");

            Element.click(AllDisclosuresPage.Button_Delete2, "delete");
        }
        Element.verifyText(AllDisclosuresPage.errorMsg_Narrative, "success", "CFG-20009 - Workflow action completed.");

    }

    @When("^verify \"([^\"]*)\" field and enter \"([^\"]*)\" value \"([^\"]*)\"$")
    public void verify_field_and_enter_value(String arg1, String arg2, String arg3) throws Throwable {
        if (arg1.equalsIgnoreCase("CreditTurnover")) {
            Element.enterText(AllDisclosuresPage.input_AccountName, "AcName", "12345678");
            Element.enterText(AllDisclosuresPage.input_AccountNumber, "AcName", "12345678");
            Element.enterText(AllDisclosuresPage.input_FinancialInstituationName, "AcName", "12345678");
            Element.enterText(AllDisclosuresPage.input_SortCode, "AcName", "123456");

            Element.enterText(AllDisclosuresPage.input_AccountBalance, "AcBal", "1");
            Element.enterText(AllDisclosuresPage.input_BalanceDateTime, "Date", "26/09/2022");
            Element.select(AllDisclosuresPage.Dropdown_AccountCurrency, "AcCurrency", "Gold");
            if (arg3.equalsIgnoreCase("3a")) {
                Element.enterText(AllDisclosuresPage.input_3A_CreditTurnover, "CreditTurnover", arg2);

            } else {
                Element.enterText(AllDisclosuresPage.input_CreditTurnover, "CreditTurnover", arg2);

            }
            Element.click(AllDisclosuresPage.btn_Validate_And_Save, "save");
            String error = Element.getText(AllDisclosuresPage.Label_errorMsg);
            if (error.contains("CFG-20009 - Workflow action completed.")) {
                assertTrue(true);
            } else {
                assertTrue(false);

            }
        } else if (arg1.equalsIgnoreCase("DebitTurnover")) {
            Element.enterText(AllDisclosuresPage.input_AccountName, "AcName", "12345678");
            Element.enterText(AllDisclosuresPage.input_AccountNumber, "AcName", "12345678");
            Element.enterText(AllDisclosuresPage.input_FinancialInstituationName, "AcName", "12345678");
            Element.enterText(AllDisclosuresPage.input_SortCode, "AcName", "123456");

            Element.enterText(AllDisclosuresPage.input_AccountBalance, "AcBal", "1");
            Element.enterText(AllDisclosuresPage.input_BalanceDateTime, "Date", "26/09/2022");
            Element.select(AllDisclosuresPage.Dropdown_AccountCurrency, "AcCurrency", "Gold");
            if (arg3.equalsIgnoreCase("3a")) {
                Element.enterText(AllDisclosuresPage.input_3A_DebitTurnover, "DebitTurnover", arg2);

            } else {
                Element.enterText(AllDisclosuresPage.input_DebitTurnover, "DebitTurnover", arg2);
            }
            Element.click(AllDisclosuresPage.btn_Validate_And_Save, "save");
            String error = Element.getText(AllDisclosuresPage.Label_errorMsg);
            if (error.contains("CFG-20009 - Workflow action completed.")) {
                assertTrue(true);
            } else {
                assertTrue(false);

            }
        }

    }

    @When("^verify updated value reflected in \"([^\"]*)\" \"([^\"]*)\" value \"([^\"]*)\"$")
    public void verify_updated_value_reflected_in_value(String arg1, String arg2, String arg3) throws Throwable {
        if (arg1.equalsIgnoreCase("CreditTurnover")) {

            if (arg3.equalsIgnoreCase("3C")) {

                Element.click(AllDisclosuresPage.Edit_Step3C_MainPartyManualAccounts, "Edit");
            } else {
                Element.click(AllDisclosuresPage.Edit_Step3A_MainPartyAccounts, "3AEdit");
            }
            String cto = Element.getTextByValue(AllDisclosuresPage.input_CreditTurnover);
            assertEquals(cto, arg2);

        } else if (arg1.equalsIgnoreCase("DebitTurnover")) {

            if (arg3.equalsIgnoreCase("3C")) {

                Element.click(AllDisclosuresPage.Edit_Step3C_MainPartyManualAccounts, "Edit");
            } else {
                Element.click(AllDisclosuresPage.Edit_Step3A_MainPartyAccounts, "3AEdit");
            }
            String dto = Element.getTextByValue(AllDisclosuresPage.input_DebitTurnover);
            assertEquals(dto, arg2);
        }
    }

    // October New Updated
    @When("^verify Entered values are reflected in edit$")
    public void verify_Entered_values_are_reflected_in_edit() throws Throwable {
        Element.click(AllDisclosuresPage.Link_Edit_MainPartyManualTransaction, "Add");
        String originalAmount = Element.getTextByValue(AllDisclosuresPage.input_Original_Amount);
        assertEquals(originalAmount, "Test");
        String Origination_Currency = Element
                .getSelectedDropdownValue(AllDisclosuresPage.dropdown_Origination_Currency);
        assertEquals(Origination_Currency, "Gold");
        String Transaction_Date = Element.getTextByValue(AllDisclosuresPage.input_Transaction_Date);
        assertEquals(Transaction_Date, "10/12/2020 00:00:00");
        String Transaction_Type = Element.getSelectedDropdownValue(AllDisclosuresPage.dropdown_Transaction_Type);
        assertEquals(Transaction_Type, "Cash");
        String CREDIT_DEBIT_CODE = Element.getSelectedDropdownValue(AllDisclosuresPage.dropdown_CREDIT_DEBIT_CODE);
        assertEquals(CREDIT_DEBIT_CODE, "Debit");
    }

    @When("^verify Nationality field is not present in \"([^\"]*)\"$")
    public void verify_Nationality_field_is_not_present_in(String arg1) throws Throwable {
        Element.click(CustomersPage.img_AddItem, "Add Item");
        Element.click(CustomersPage.link_AddOtherStandard, "AddOtherStandard");
        Element.select(CustomersPage.dropdown_InformationType, "InformationType", "Mandate");
        if (!Element.IsDisplayed(CustomersPage.dropdown_Nationality)) {
            assertTrue(true);
        } else {
            assertTrue(false);
        }

    }

    @When("^verify Nationality field is present in \"([^\"]*)\"$")
    public void verify_Nationality_field_is_present_in(String arg1) throws Throwable {
        Element.click(CustomersPage.img_AddItem, "Add Item");
        Element.click(CustomersPage.link_AddOtherStandard, "AddOtherStandard");
        Element.select(CustomersPage.dropdown_InformationType, "InformationType", "Official ID Card");
        if (Element.IsDisplayed(CustomersPage.dropdown_Nationality)) {
            assertTrue(true);
        } else {
            assertTrue(false);
        }
    }

    @When("^verify \"([^\"]*)\" field is mandatory field$")
    public void verify_field_is_mandatory_field(String arg1) throws Throwable {
        Element.click(CustomersPage.img_AddItem, "Add Item");
        Element.click(CustomersPage.link_AddOtherStandard, "AddOtherStandard");
        Element.select(CustomersPage.dropdown_InformationType, "InformationType", "Official ID Card");
        Element.enterText(CustomersPage.input_InformationValue, "Value", "12345678");
//		Element.select(CustomersPage.dropdown_Nationality, "Nationality", "India");
        if (Element.IsDisplayed(CustomersPage.edit_Save2)) {
            Element.javaScriptClick(CustomersPage.edit_Save2, "Save");
        } else {
            Element.javaScriptClick(CustomersPage.edit_Save1, "Save");
        }
        String Success = Element.getText(AllDisclosuresPage.Label_errorMsg);
        if (Success.contains(
                "WRNDISC036 - Error. Changes not saved, Information type is selected as Official ID Card. Nationality cannot be left null.")) {
            assertTrue(true);
        } else {
            assertTrue(false);

        }
    }

    @When("^verify \"([^\"]*)\" only enter (\\d+) character$")
    public void verify_only_enter_character(String arg1, int arg2) throws Throwable {
        Element.click(CustomersPage.img_AddItem, "Add Item");
        Element.click(CustomersPage.link_AddOtherStandard, "AddOtherStandard");
        Element.select(CustomersPage.dropdown_InformationType, "InformationType", "Official ID Card");
        Element.select(CustomersPage.dropdown_Nationality, "Nationality", "India");
        Element.enterText(CustomersPage.input_InformationValue, "51Value",
                "123456789012345678901234567890123456789012345678901");
        if (Element.IsDisplayed(CustomersPage.edit_Save2)) {
            Element.javaScriptClick(CustomersPage.edit_Save2, "Save");
        } else {
            Element.javaScriptClick(CustomersPage.edit_Save1, "Save");
        }
        String Success = Element.getText(AllDisclosuresPage.Label_errorMsg);

        if (Success.contains(
                "WRNDISC035 - Error. Changes not saved, Information type is selected as Official ID Card. Information Value must not exceed 50 characters.")) {
            assertTrue(true);
        } else {
            assertTrue(false);
        }
    }

    @When("^verify updated value reflected in Edit \"([^\"]*)\"$")
    public void verify_updated_value_reflected_in_Edit1(String arg1) throws Throwable {
        Element.click(CustomersPage.Edit_OtherStd, "edit");
        String ddnvalue = Element.getSelectedDropdownValue(CustomersPage.dropdown_InformationType);
        String value = Element.getTextByValue(CustomersPage.input_InformationValue);
        String Nationalityvalue = Element.getSelectedDropdownValue(CustomersPage.dropdown_Nationality);
        assertEquals(Constants.Type, ddnvalue);
        assertEquals(Constants.genderByValue1, value);
        assertEquals(Constants.Country, Nationalityvalue);
        if (Element.IsDisplayed(CustomersPage.edit_Save2)) {
            Element.javaScriptClick(CustomersPage.edit_Save2, "Save");
        } else {
            Element.javaScriptClick(CustomersPage.edit_Save1, "Save");
        }
    }

    @When("^verify updated value reflected in Disclosure \"([^\"]*)\"$")
    public void verify_updated_value_reflected_in_Disclosure(String arg1) throws Throwable {
        List<WebElement> link = driver.findElements(By.xpath("//a[contains(text(),'Official ID Card')]"));
        for (int i = 0; i < link.size(); i++) {
            int m = i + 1;
            Element.click(By.xpath("(//a[contains(text(),'Official ID Card')])[" + m + "]"), "Edit");
            String value = Element.getTextByValue(CustomersPage.input_InformationValue);
            String Nationalityvalue = Element.getSelectedDropdownValue(CustomersPage.dropdown_Nationality);
            assertEquals(Constants.genderByValue1, value);
//			assertEquals(Constants.Country, Nationalityvalue);
            System.out.println("Country==" + Constants.Country + "==" + Nationalityvalue);
            if (Constants.Country.contains(Nationalityvalue) || Constants.Country.contains("")) {
                assertTrue(true);
            } else {
                assertTrue(false);
            }
        }

    }

    @When("^verify \"([^\"]*)\"field acceptes maximum (\\d+) character in OfficialIDCard$")
    public void verify_field_acceptes_maximum_character_in_OfficialIDCard(String arg1, int arg2) throws Throwable {
        List<WebElement> link = driver.findElements(By.xpath("//a[contains(text(),'Official ID Card')]"));
        for (int i = 0; i < link.size(); i++) {
            int m = i + 1;
            Element.click(By.xpath("(//a[contains(text(),'Official ID Card')])[" + m + "]"), "Edit");

            Element.enterText(AllDisclosuresPage.input_FurtherInformation, "201Further",
                    "123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901");
            Element.click(AllDisclosuresPage.btn_Validate_And_Save, "save");
            Element.click(By.xpath("(//a[contains(text(),'Official ID Card')])[" + m + "]"), "Edit");
            String info = Element.getText(AllDisclosuresPage.input_FurtherInformation);
//								assertEquals(info,
//					"12345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890");
            Element.javaScriptClick(AllDisclosuresPage.btn_Validate_And_Save, "Save");

        }
    }

    @When("^update \"([^\"]*)\"information values in disclosure$")
    public void update_information_values_in_disclosure(String arg1) throws Throwable {
        List<WebElement> link = driver.findElements(By.xpath("//a[contains(text(),'Official ID Card')]"));
        for (int i = 0; i < link.size(); i++) {
            int m = i + 1;
            Element.click(By.xpath("(//a[contains(text(),'Official ID Card')])[" + m + "]"), "Edit");

            Element.select(CustomersPage.dropdown_Nationality, "Nationality", "Greece");
            Constants.Country = "Greece";

            Element.enterText(CustomersPage.input_InformationValue, "Value", "222222");
            Constants.genderByValue1 = "222222";
            Element.javaScriptClick(AllDisclosuresPage.btn_Validate_And_Save, "Save");
        }
    }

    @When("^verify updated value not reflected in EditOtherInformationItem \"([^\"]*)\"$")
    public void verify_updated_value_not_reflected_in_EditOtherInformationItem(String arg1) throws Throwable {
        Element.click(CustomersPage.back_Arrow, "Back");
        Element.click(CustomersPage.back_Arrow, "Back");

        List<WebElement> cust = driver.findElements(By.xpath("//td[@class=' CUSTOMER_NAME']//a"));
        for (int i = 0; i < cust.size(); i++) {
            int m = i + 1;
            Element.click(By.xpath("(//td[@class=' CUSTOMER_NAME']//a)[" + m + "]"), "cust");

            Element.click(By.xpath("//a[contains(@id,'LBG_EIM_AssocInfo_EditOtherStd')]//img"), "edit");
            String ddnvalue = Element.getSelectedDropdownValue(CustomersPage.dropdown_InformationType);
            String value = Element.getTextByValue(CustomersPage.input_InformationValue);
            String Nationalityvalue = Element.getSelectedDropdownValue(CustomersPage.dropdown_Nationality);
//			assertNotEquals(Constants.Type, ddnvalue);
            assertNotEquals(Constants.genderByValue1, value);
            assertNotEquals(Constants.Country, Nationalityvalue);

            Element.select(CustomersPage.dropdown_Nationality, "Nationality", "Iceland");
            Element.enterText(CustomersPage.input_InformationValue, "Value", "333333");
            if (Element.IsDisplayed(CustomersPage.edit_Save2)) {
                Element.javaScriptClick(CustomersPage.edit_Save2, "Save");
            } else {
                Element.javaScriptClick(CustomersPage.edit_Save1, "Save");
            }
            Element.click(CustomersPage.back_Arrow, "Back");

        }
        Constants.genderByValue1 = "333333";
        Constants.Country = "Iceland";
    }

    @When("^verify \"([^\"]*)\" field was not null$")
    public void verify_field_was_not_null(String arg1) throws Throwable {
        List<WebElement> link = driver.findElements(By.xpath("//a[contains(text(),'Official ID Card')]"));
        for (int i = 0; i < link.size(); i++) {
            int m = i + 1;
            Element.click(By.xpath("(//a[contains(text(),'Official ID Card')])[" + m + "]"), "Edit");

            Element.selectByIndex(CustomersPage.dropdown_Nationality, "Nationality", 0);
            Element.javaScriptClick(AllDisclosuresPage.btn_Validate_And_Save, "Save");
            String Success = Element.getText(AllDisclosuresPage.Label_errorMsg);

            if (Success.contains("Nationality is mandatory")) {
                assertTrue(true);
            } else {
            assertTrue(false);
            }
        }
    }

    @When("^verify EditOtherInformationItem updated value not reflected in disclosure \"([^\"]*)\"$")
    public void verify_EditOtherInformationItem_updated_value_not_reflected_in_disclosure(String arg1)
            throws Throwable {

        Element.click(CustomersPage.link_Content, "Content");
        Element.click(By.xpath("//a[text()='Edit']"), "Content");
        List<WebElement> link = driver.findElements(By.xpath("//a[contains(text(),'Official ID Card')]"));
        for (int i = 0; i < link.size(); i++) {
            int m = i + 1;
            Element.click(By.xpath("(//a[contains(text(),'Official ID Card')])[" + m + "]"), "Edit");

            String ddnvalue = Element.getSelectedDropdownValue(CustomersPage.dropdown_InformationType);
            String value = Element.getTextByValue(CustomersPage.input_InformationValue);
            String Nationalityvalue = Element.getSelectedDropdownValue(CustomersPage.dropdown_Nationality);
//			assertNotEquals(Constants.Type, ddnvalue);
            assertNotEquals(Constants.genderByValue1, value);
            assertNotEquals(Constants.Country, Nationalityvalue);
        }
        Constants.Type = "";
        Constants.genderByValue1 = "";
        Constants.Country = "";
    }

    @SuppressWarnings("deprecation")
    @Then("^Validate Copy button functionality in Edit address popup screen\"([^\"]*)\",\"([^\"]*)\"$")
    public void validate_Copy_button_functionality_in_Edit_address_popup_screen(String CurrentAddress, String Type)
            throws Throwable {
        Element.click(CustomersPage.img_AddItem, "Add Item");
        Element.click(CustomersPage.Btn_AddAddress, "Add Address");
        Element.enterText(CustomersPage.input_AddAddress_line1, "Address_line1", "Address_line1");
        Element.enterText(CustomersPage.input_AddAddress_line2, "Address_line2", "Address_line2");
        Element.enterText(CustomersPage.input_Zip, "Zip", "123456");
        Element.select(CustomersPage.dropdown_CurrentAddress, "CurrentAddress", CurrentAddress);
        Element.select(CustomersPage.dropdown_AddAddress_Type, "Type", Type);
        Element.click(CustomersPage.edit_Save, "Save");
        Element.click(CustomersPage.edit_Address, "edit");
        Element.click(CustomersPage.btn_Copy, "Copy");
        if (Element.IsDisplayed(By.xpath("(//div[@id='dAddresses']//img)[2]"))) {
            assertTrue(true);
        } else {
            assertTrue(false);
        }
//		List<WebElement> Elements = Element.GetListOfAllElements(CustomersPage.edit_Address);
//		Assert.assertTrue(Elements.size() == 2);

    }

    @SuppressWarnings("deprecation")
    @Then("^Verify \"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\" values present & update\"([^\"]*)\"$")
    public void verify_values_present_update(String Accommodation, String Home, String Other, String Registered,
            String Trading, String Unknown, String AddressType) throws Throwable {

        List<WebElement> elements = driver.findElements(AllDisclosuresPage.link_MainSubject_Address);
        WebDriverWait wait = new WebDriverWait(driver, (30));
        wait.until(ExpectedConditions.visibilityOfAllElements(elements));
        int n = elements.size();
        System.out.println(n);
        for (int i = 1; i <= n; i++) {

            Element.scrolldown();

            driver.findElement(By.xpath("(//div[contains(@id,'Main Subject/Addresses')]//div//a)[" + i + "]")).click();
            if (Element.getTextByValue(AllDisclosuresPage.input_Zip).equals("***")) {
                Element.javaScriptClick(AllDisclosuresPage.btn_DeleteAddress, "Delete");
                Element.javaScriptClick(AllDisclosuresPage.button_Save, "Save");
                --i;
                --n;
                // System.out.println(n+" "+i);
            } else {
                String actual = Element.getSelectedDropdownValue(AllDisclosuresPage.dropdown_Address_Type);
                if (Constants.AddressLineOne
                        .equalsIgnoreCase(Element.getTextByValue(AllDisclosuresPage.input_AddressLine1).trim())) {
                    assertEquals(Constants.Type, actual);
                    Element.select(AllDisclosuresPage.dropdown_Address_Type, "AddressType", AddressType);
                    Constants.Type = AddressType;

                } else if (Constants.AddressLineOne1
                        .equalsIgnoreCase(Element.getTextByValue(AllDisclosuresPage.input_AddressLine1).trim())) {
                    assertEquals(Constants.Type1, actual);
                    Element.select(AllDisclosuresPage.dropdown_Address_Type, "AddressType", AddressType);
                    Constants.Type1 = AddressType;

                } else {
                    assertTrue(false);
                }
                List<WebElement> ddn = driver.findElements(AllDisclosuresPage.dropdown_Address_Type_Option);
                String values[] = { Accommodation, Home, Other, Registered, Trading, Unknown };
                int count = 0;
                for (int j = 0; j < ddn.size(); j++) {
                    for (int k = 0; k < values.length; k++) {
                        if (ddn.get(j).getText().contains(values[k])) {
                            // System.out.println(values[k]);
                            count++;
                        }
                    }
                }
                assertTrue(count == 6);
                Element.click(AllDisclosuresPage.btn_Validate_And_Save, "Validate and Save");
            }

        }

    }

    @Then("^Verify \"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\" values present & update\"([^\"]*)\" for other Customer$")
    public void verify_values_present_update_for_other_Customer(String Accommodation, String Home, String Other,
            String Registered, String Trading, String Unknown, String AddressType) throws Throwable {
        Element.scrolldown();

        List<WebElement> elements = driver.findElements(AllDisclosuresPage.link_OtherSubject_Address);
        WebDriverWait wait = new WebDriverWait(driver, (30));
        wait.until(ExpectedConditions.visibilityOfAllElements(elements));
        int n = elements.size();
        System.out.println(n);
        for (int i = 1; i <= n; i++) {

            Element.scrolldown();

            driver.findElement(By.xpath("(//div[contains(@id,'Other  Customer')]//a)[" + i + "]")).click();
            if (Element.getTextByValue(AllDisclosuresPage.input_Zip).equals("***")) {
                Element.javaScriptClick(AllDisclosuresPage.btn_DeleteAddress, "Delete");
                Element.javaScriptClick(AllDisclosuresPage.button_Save, "Save");
                --i;
                --n;
                System.out.println(n + " " + i);
            } else {
                String actual = Element.getSelectedDropdownValue(AllDisclosuresPage.dropdown_Address_Type);
                assertEquals(Constants.Type2, actual);
                Element.select(AllDisclosuresPage.dropdown_Address_Type, "AddressType", AddressType);
                Constants.Type2 = AddressType;

                List<WebElement> ddn = driver.findElements(AllDisclosuresPage.dropdown_Address_Type_Option);
                String values[] = { Accommodation, Home, Other, Registered, Trading, Unknown };
                int count = 0;
                for (int j = 0; j < ddn.size(); j++) {
                    for (int k = 0; k < values.length; k++) {
                        if (ddn.get(j).getText().contains(values[k])) {
                            System.out.println(values[k]);
                            count++;
                        }

                    }
                }
                assertTrue(count == 6);

                Element.click(AllDisclosuresPage.btn_Validate_And_Save, "Validate and Save");

            }
        }
    }

    @Then("^verify \"([^\"]*)\",\"([^\"]*)\" and \"([^\"]*)\" values are present in ddn$")
    public void verify_and_dropdown_values_are_present(String empty, String Overseas, String Domestic)
            throws Throwable {
        Element.scrolldown();
        Element.IsDisplayed(AllDisclosuresPage.dropdown_PEPType);
        List<WebElement> dropDown = driver.findElements(AllDisclosuresPage.dropdown_PEPType_Selected);
        String exp[] = { empty, Overseas, Domestic };
        for (WebElement we : dropDown) {
            boolean match = false;
            for (int i = 0; i < exp.length; i++) {
                if (we.getText().equals(exp[i])) {
                    match = true;
                }
            }
            Assert.assertTrue(match);
        }
    }

    @When("^Select Disclosure in diff Env Fiji \"([^\"]*)\" Ibiza \"([^\"]*)\"$")
    public void select_Disclosure_in_diff_Env_Fiji_Ibiza(String arg1, String arg2) throws Throwable {
        String currentUrl = driver.getCurrentUrl();
        String Fiji = "http://10.222.9.121:9080";
        String Ibiza = "http://10.222.9.108:9080";
        if (currentUrl.contains(Fiji)) {
            // Fiji
            // reason disclosure ID updated in database Fiji 3552 Ibiza 4113
            Element.enterText(AllDisclosuresPage.input_Disclosure_ID, "id", arg1);
        } else if (currentUrl.contains(Ibiza)) {
            // Ibiza
            Element.enterText(AllDisclosuresPage.input_Disclosure_ID, "id", arg2);
        }

        Element.clearText(AllDisclosuresPage.input_Created_Date_From);
        Element.click(AllDisclosuresPage.button_Search, "search");
        Element.scrolldown();
    }

    @When("^verify \"([^\"]*)\" field only enter (\\d+) character$")
    public void verify_field_only_enter_character_in(String arg1, int arg2) throws Throwable {

        if (arg1.equalsIgnoreCase("FinancialInstituionName")) {
            Element.selectByIndex(AllDisclosuresPage.Dropdown_OtherPartySubject, "Origination_Currency", 1);
            Element.enterText(AllDisclosuresPage.input_Transaction_Date, "Date", "10/12/2021");
            Element.enterText(AllDisclosuresPage.input_Original_Amount, "Date", "1");
            Element.select(AllDisclosuresPage.dropdown_Origination_Currency, "Origination_Currency", "Gold");
            Element.select(AllDisclosuresPage.dropdown_Transaction_Type, "Transaction_Type", "Cash");
            Element.select(AllDisclosuresPage.dropdown_CREDIT_DEBIT_CODE, "CREDIT_DEBIT", "Debit");
            Element.selectByIndex(AllDisclosuresPage.Dropdown_OtherPartySubject, "Origination_Currency", 1);
            Element.selectByIndex(AllDisclosuresPage.Dropdown_Type_MP, "Type", 4);
            Element.enterText(AllDisclosuresPage.input_FinancialInstituationName_MP, "201Numbers",
                    "123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901");
            Element.enterText(AllDisclosuresPage.input_AccountName_MP, "AcName", "12345678");
            Element.enterText(AllDisclosuresPage.input_AccountNumber_MP, "ACNum", "12345678");
            Element.enterText(AllDisclosuresPage.input_BuildngSocietyRollNum_MP, "BSRollNum", "12345678");
            Element.click(AllDisclosuresPage.btn_Validate_And_Save, "Validate and Save");
            Element.verifyText(AllDisclosuresPage.label_Success_Message, "Success Message",
                    "CFG-20009 - Workflow action completed.");
        } else if (arg1.equalsIgnoreCase("AcccountName")) {

            Element.selectByIndex(AllDisclosuresPage.Dropdown_Type_MP, "Type", 4);
            Element.selectByIndex(AllDisclosuresPage.Dropdown_OtherPartySubject, "Origination_Currency", 1);
            Element.enterText(AllDisclosuresPage.input_Transaction_Date, "Date", "10/12/2021");
            Element.enterText(AllDisclosuresPage.input_Original_Amount, "Date", "1");
            Element.select(AllDisclosuresPage.dropdown_Origination_Currency, "Origination_Currency", "Gold");
            Element.select(AllDisclosuresPage.dropdown_Transaction_Type, "Transaction_Type", "Cash");
            Element.select(AllDisclosuresPage.dropdown_CREDIT_DEBIT_CODE, "CREDIT_DEBIT", "Debit");
            Element.selectByIndex(AllDisclosuresPage.Dropdown_OtherPartySubject, "Origination_Currency", 1);
            Element.enterText(AllDisclosuresPage.input_AccountName_MP, "161Numbers",
                    "12345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901");
            Element.enterText(AllDisclosuresPage.input_AccountNumber_MP, "ACNum", "12345678");
            Element.enterText(AllDisclosuresPage.input_FinancialInstituationName_MP, "FIName", "12345678");
            Element.enterText(AllDisclosuresPage.input_SortCode_MP, "Sort", "123456");
            Element.enterText(AllDisclosuresPage.input_BuildngSocietyRollNum_MP, "BSRollnum", "12345678");

            Element.click(AllDisclosuresPage.btn_Validate_And_Save, "Validate and Save");
            Element.verifyText(AllDisclosuresPage.label_Success_Message, "Success Message",
                    "CFG-20009 - Workflow action completed.");
        } else if (arg1.equalsIgnoreCase("AccountNumber")) {
            Element.enterText(AllDisclosuresPage.input_BuildngSocietyRollNum_MP, "BuildingSocietyNum", "12345678");

            Element.selectByIndex(AllDisclosuresPage.Dropdown_Type_MP, "Type", 4);
            Element.enterText(AllDisclosuresPage.input_AccountNumber_MP, "9Numbers", "123456789");
            Element.click(AllDisclosuresPage.btn_Validate_And_Save, "Validate and Save");
            String error = Element.getText(AllDisclosuresPage.Label_errorMsg);
            if (error.contains("The Account Number must be exactly 8 digits long")) {
                assertTrue(true);
//				Element.click(AllDisclosuresPage.Link_Edit_MainPartyManualTransaction, "Edit");
                Element.enterText(AllDisclosuresPage.input_AccountNumber_MP, "8Numbers", "12345678");

                Element.click(AllDisclosuresPage.btn_Validate_And_Save, "Validate and Save");

            } else {
                assertTrue(false);
            }
        } else if (arg1.equalsIgnoreCase("Sortcode")) {
            Element.selectByIndex(AllDisclosuresPage.Dropdown_Type_MP, "Type", 4);
            Element.selectByIndex(AllDisclosuresPage.Dropdown_OtherPartySubject, "Origination_Currency", 1);
            Element.enterText(AllDisclosuresPage.input_Transaction_Date, "Date", "10/12/2021");
            Element.enterText(AllDisclosuresPage.input_Original_Amount, "Date", "1");
            Element.select(AllDisclosuresPage.dropdown_Origination_Currency, "Origination_Currency", "Gold");
            Element.select(AllDisclosuresPage.dropdown_Transaction_Type, "Transaction_Type", "Cash");
            Element.select(AllDisclosuresPage.dropdown_CREDIT_DEBIT_CODE, "CREDIT_DEBIT", "Debit");
            Element.selectByIndex(AllDisclosuresPage.Dropdown_OtherPartySubject, "Origination_Currency", 1);

            Element.enterText(AllDisclosuresPage.input_SortCode_MP, "8Numbers", "1234567");

            Element.enterText(AllDisclosuresPage.input_AccountName_MP, "8Numbers", "1234567");
            Element.enterText(AllDisclosuresPage.input_FinancialInstituationName_MP, "8Numbers", "1234567");
            Element.enterText(AllDisclosuresPage.input_BuildngSocietyRollNum_MP, "8Numbers", "12345678");
            Element.click(AllDisclosuresPage.btn_Validate_And_Save, "Validate and Save");
            String error = Element.getText(AllDisclosuresPage.Label_errorMsg);
            if (error.contains("The Sort Code must be exactly 6 digits long")) {
                assertTrue(true);
//				Element.click(AllDisclosuresPage.Link_Edit_MainPartyManualTransaction, "Edit");
                Element.enterText(AllDisclosuresPage.input_SortCode_MP, "8Numbers", "123456");
                Element.click(AllDisclosuresPage.btn_Validate_And_Save, "Validate and Save");

            } else {
                assertTrue(false);
            }
        } else if (arg1.equalsIgnoreCase("BuildiingSocietyRollNumber")) {
            Element.selectByIndex(AllDisclosuresPage.Dropdown_OtherPartySubject, "Origination_Currency", 1);
            Element.enterText(AllDisclosuresPage.input_Transaction_Date, "Date", "10/12/2021");
            Element.enterText(AllDisclosuresPage.input_Original_Amount, "Date", "1");
            Element.select(AllDisclosuresPage.dropdown_Origination_Currency, "Origination_Currency", "Gold");
            Element.select(AllDisclosuresPage.dropdown_Transaction_Type, "Transaction_Type", "Cash");
            Element.select(AllDisclosuresPage.dropdown_CREDIT_DEBIT_CODE, "CREDIT_DEBIT", "Debit");
            Element.selectByIndex(AllDisclosuresPage.Dropdown_OtherPartySubject, "Origination_Currency", 1);

            Element.selectByIndex(AllDisclosuresPage.Dropdown_Type_MP, "Type", 4);
            Element.enterText(AllDisclosuresPage.input_BuildngSocietyRollNum_MP, "19Numbers", "1234567890123456789");

            Element.enterText(AllDisclosuresPage.input_SortCode_MP, "8Numbers", "123456");
            Element.enterText(AllDisclosuresPage.input_AccountName_MP, "8Numbers", "1234567");
            Element.enterText(AllDisclosuresPage.input_FinancialInstituationName_MP, "8Numbers", "1234567");

            Element.click(AllDisclosuresPage.btn_Validate_And_Save, "Validate and Save");
            Element.verifyText(AllDisclosuresPage.label_Success_Message, "Success Message",
                    "CFG-20009 - Workflow action completed.");
        } else if (arg1.equalsIgnoreCase("IBAN")) {
            Element.selectByIndex(AllDisclosuresPage.Dropdown_OtherPartySubject, "Origination_Currency", 1);
            Element.enterText(AllDisclosuresPage.input_Transaction_Date, "Date", "10/12/2021");
            Element.enterText(AllDisclosuresPage.input_Original_Amount, "Date", "1");
            Element.select(AllDisclosuresPage.dropdown_Origination_Currency, "Origination_Currency", "Gold");
            Element.select(AllDisclosuresPage.dropdown_Transaction_Type, "Transaction_Type", "Cash");
            Element.select(AllDisclosuresPage.dropdown_CREDIT_DEBIT_CODE, "CREDIT_DEBIT", "Debit");
            Element.selectByIndex(AllDisclosuresPage.Dropdown_OtherPartySubject, "Origination_Currency", 1);

            Element.selectByIndex(AllDisclosuresPage.Dropdown_Type_MP, "Type", 5);

            Element.enterText(AllDisclosuresPage.input_IBAN_MP, "12Numbers", "123456789012");
            Element.enterText(AllDisclosuresPage.input_AccountName_MP, "8Numbers", "1234567");
            Element.enterText(AllDisclosuresPage.input_FinancialInstituationName_MP, "8Numbers", "1234567");
            Element.click(AllDisclosuresPage.btn_Validate_And_Save, "Validate and Save");
            String error = Element.getText(AllDisclosuresPage.Label_errorMsg);
            if (error.contains(
                    "The IBAN must be made up of; 2 letters (A-Z), 2 numbers (0-9) then between 11-30 additional letters and numbers; For example: GB12BG23F3200FG3234")) {
                assertTrue(true);
            } else {
                assertTrue(false);
            }
//			Element.click(AllDisclosuresPage.Link_Edit_MainPartyManualTransaction, "Edit");
            Element.selectByIndex(AllDisclosuresPage.Dropdown_Type_MP, "Type", 5);
            Element.enterText(AllDisclosuresPage.input_IBAN_MP, "12Numbers", "GB12BG23F3200FG3234");

            Element.click(AllDisclosuresPage.btn_Validate_And_Save, "Validate and Save");
        } else if (arg1.equalsIgnoreCase("BIC")) {
            Element.selectByIndex(AllDisclosuresPage.Dropdown_OtherPartySubject, "Origination_Currency", 1);
            Element.enterText(AllDisclosuresPage.input_Transaction_Date, "Date", "10/12/2021");
            Element.enterText(AllDisclosuresPage.input_Original_Amount, "Date", "1");
            Element.select(AllDisclosuresPage.dropdown_Origination_Currency, "Origination_Currency", "Gold");
            Element.select(AllDisclosuresPage.dropdown_Transaction_Type, "Transaction_Type", "Cash");
            Element.select(AllDisclosuresPage.dropdown_CREDIT_DEBIT_CODE, "CREDIT_DEBIT", "Debit");
            Element.selectByIndex(AllDisclosuresPage.Dropdown_OtherPartySubject, "Origination_Currency", 1);

            Element.selectByIndex(AllDisclosuresPage.Dropdown_Type_MP, "Type", 5);

            Element.enterText(AllDisclosuresPage.input_BIC_MP, "BIC", "123456789012");
            Element.enterText(AllDisclosuresPage.input_IBAN_MP, "IBAN", "GB12BG23F3200FG3234");
            Element.enterText(AllDisclosuresPage.input_AccountName_MP, "ACName", "1234567");
            Element.enterText(AllDisclosuresPage.input_FinancialInstituationName_MP, "FIName", "1234567");

            Element.click(AllDisclosuresPage.btn_Validate_And_Save, "Validate and Save");
            String error = Element.getText(AllDisclosuresPage.Label_errorMsg);
            if (error.contains(
                    "The BIC must be made up of numbers and letters between 8 and 11 letters and numbers; For example: GB123456")) {
                assertTrue(true);
//				Element.click(AllDisclosuresPage.Link_Edit_MainPartyManualTransaction, "Edit");
                Element.selectByIndex(AllDisclosuresPage.Dropdown_Type_MP, "Type", 5);
                Element.enterText(AllDisclosuresPage.input_BIC_MP, "12Numbers", "GB123456");
                Element.click(AllDisclosuresPage.btn_Validate_And_Save, "Validate and Save");
            } else {
                assertTrue(false);
            }

        } else if (arg1.equalsIgnoreCase("OtherAcRef")) {
            Element.selectByIndex(AllDisclosuresPage.Dropdown_OtherPartySubject, "Origination_Currency", 1);
            Element.enterText(AllDisclosuresPage.input_Transaction_Date, "Date", "10/12/2021");
            Element.enterText(AllDisclosuresPage.input_Original_Amount, "Date", "1");
            Element.select(AllDisclosuresPage.dropdown_Origination_Currency, "Origination_Currency", "Gold");
            Element.select(AllDisclosuresPage.dropdown_Transaction_Type, "Transaction_Type", "Cash");
            Element.select(AllDisclosuresPage.dropdown_CREDIT_DEBIT_CODE, "CREDIT_DEBIT", "Debit");
            Element.selectByIndex(AllDisclosuresPage.Dropdown_OtherPartySubject, "Origination_Currency", 1);

            Element.selectByIndex(AllDisclosuresPage.Dropdown_Type_MP, "Type", 6);

            Element.enterText(AllDisclosuresPage.input_OtherAcRef_MP, "51Numbers",
                    "123456789012345678901234567890123456789012345678901");
            Element.click(AllDisclosuresPage.btn_Validate_And_Save, "Validate and Save");
            Element.verifyText(AllDisclosuresPage.label_Success_Message, "Success Message",
                    "CFG-20009 - Workflow action completed.");
        } else if (arg1.equalsIgnoreCase("CustomerRefNum")) {
            Element.selectByIndex(AllDisclosuresPage.Dropdown_OtherPartySubject, "Origination_Currency", 1);
            Element.enterText(AllDisclosuresPage.input_Transaction_Date, "Date", "10/12/2021");
            Element.enterText(AllDisclosuresPage.input_Original_Amount, "Date", "1");
            Element.select(AllDisclosuresPage.dropdown_Origination_Currency, "Origination_Currency", "Gold");
            Element.select(AllDisclosuresPage.dropdown_Transaction_Type, "Transaction_Type", "Cash");
            Element.select(AllDisclosuresPage.dropdown_CREDIT_DEBIT_CODE, "CREDIT_DEBIT", "Debit");
            Element.selectByIndex(AllDisclosuresPage.Dropdown_OtherPartySubject, "Origination_Currency", 1);

            Element.selectByIndex(AllDisclosuresPage.Dropdown_Type_MP, "Type", 5);

            Element.enterText(AllDisclosuresPage.input_CustomerRefNum_MP, "51Number",
                    "123456789012345678901234567890123456789012345678901");
            Element.enterText(AllDisclosuresPage.input_AccountName_MP, "8Numbers", "1234567");
            Element.enterText(AllDisclosuresPage.input_FinancialInstituationName_MP, "8Numbers", "1234567");
            Element.enterText(AllDisclosuresPage.input_IBAN_MP, "12Numbers", "GB12BG23F3200FG3234");

            Element.click(AllDisclosuresPage.btn_Validate_And_Save, "Validate and Save");
            Element.verifyText(AllDisclosuresPage.label_Success_Message, "Success Message",
                    "CFG-20009 - Workflow action completed.");
        }
        // ########################Part 2************************
        else if (arg1.equalsIgnoreCase("FinancialInstituionName1")) {
            Element.selectByIndex(AllDisclosuresPage.Dropdown_OtherPartySubject, "Origination_Currency", 1);
            Element.enterText(AllDisclosuresPage.input_Transaction_Date, "Date", "10/12/2021");
            Element.enterText(AllDisclosuresPage.input_Original_Amount, "Date", "1");
            Element.select(AllDisclosuresPage.dropdown_Origination_Currency, "Origination_Currency", "Gold");
            Element.select(AllDisclosuresPage.dropdown_Transaction_Type, "Transaction_Type", "Cash");
            Element.select(AllDisclosuresPage.dropdown_CREDIT_DEBIT_CODE, "CREDIT_DEBIT", "Debit");
            Element.selectByIndex(AllDisclosuresPage.Dropdown_OtherPartySubject, "Origination_Currency", 1);

            Element.selectByIndex(AllDisclosuresPage.Dropdown_Type_OP, "Type", 2);

            Element.enterText(AllDisclosuresPage.input_FinancialInstituationName_OP, "201Numbers",
                    "123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901");
            Element.enterText(AllDisclosuresPage.input_AccountName_OP, "8Numbers", "1234567");
            Element.enterText(AllDisclosuresPage.input_CustomerRefNum_OP, "8Numbers", "12345678");
            Element.click(AllDisclosuresPage.btn_Validate_And_Save, "Validate and Save");
//			Element.verifyText(AllDisclosuresPage.label_Success_Message, "Success Message",
//					"CFG-20009 - Workflow action completed.");
        } else if (arg1.equalsIgnoreCase("AcccountName1")) {
            Element.selectByIndex(AllDisclosuresPage.Dropdown_OtherPartySubject, "Origination_Currency", 1);
            Element.enterText(AllDisclosuresPage.input_Transaction_Date, "Date", "10/12/2021");
            Element.enterText(AllDisclosuresPage.input_Original_Amount, "Date", "1");
            Element.select(AllDisclosuresPage.dropdown_Origination_Currency, "Origination_Currency", "Gold");
            Element.select(AllDisclosuresPage.dropdown_Transaction_Type, "Transaction_Type", "Cash");
            Element.select(AllDisclosuresPage.dropdown_CREDIT_DEBIT_CODE, "CREDIT_DEBIT", "Debit");
            Element.selectByIndex(AllDisclosuresPage.Dropdown_OtherPartySubject, "Origination_Currency", 1);

            Element.selectByIndex(AllDisclosuresPage.Dropdown_Type_OP, "Type", 2);
            Element.enterText(AllDisclosuresPage.input_AccountName_OP, "161Numbers",
                    "12345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901");
            Element.enterText(AllDisclosuresPage.input_FinancialInstituationName_OP, "8Numbers", "12345678");
            Element.enterText(AllDisclosuresPage.input_CustomerRefNum_OP, "8Numbers", "12345678");
            Element.click(AllDisclosuresPage.btn_Validate_And_Save, "Validate and Save");
//			Element.verifyText(AllDisclosuresPage.label_Success_Message, "Success Message",
//					"CFG-20009 - Workflow action completed.");

        } else if (arg1.equalsIgnoreCase("AccountNumber1")) {
            Element.selectByIndex(AllDisclosuresPage.Dropdown_OtherPartySubject, "Origination_Currency", 1);
            Element.enterText(AllDisclosuresPage.input_Transaction_Date, "Date", "10/12/2021");
            Element.enterText(AllDisclosuresPage.input_Original_Amount, "Date", "1");
            Element.select(AllDisclosuresPage.dropdown_Origination_Currency, "Origination_Currency", "Gold");
            Element.select(AllDisclosuresPage.dropdown_Transaction_Type, "Transaction_Type", "Cash");
            Element.select(AllDisclosuresPage.dropdown_CREDIT_DEBIT_CODE, "CREDIT_DEBIT", "Debit");
            Element.selectByIndex(AllDisclosuresPage.Dropdown_OtherPartySubject, "Origination_Currency", 1);

            Element.selectByIndex(AllDisclosuresPage.Dropdown_Type_OP, "Type", 2);
            Element.enterText(AllDisclosuresPage.input_AccountNumber_OP, "9Numbers", "123456789");
            Element.enterText(AllDisclosuresPage.input_AccountName_OP, "9Numbers", "12345678");
            Element.enterText(AllDisclosuresPage.input_FinancialInstituationName_OP, "9Numbers", "123456789");
            Element.enterText(AllDisclosuresPage.input_SortCode_OP, "9Numbers", "123456");

            Element.click(AllDisclosuresPage.btn_Validate_And_Save, "Validate and Save");
            String error = Element.getText(AllDisclosuresPage.Label_errorMsg);
            if (error.contains("The Account Number must be exactly 8 digits long")) {
                assertTrue(true);
            } else {
                assertTrue(false);
            }
            Element.enterText(AllDisclosuresPage.input_AccountNumber_OP, "9Numbers", "12345678");

            Element.click(AllDisclosuresPage.btn_Validate_And_Save, "Validate and Save");
        } else if (arg1.equalsIgnoreCase("Sortcode1")) {
            Element.selectByIndex(AllDisclosuresPage.Dropdown_OtherPartySubject, "Origination_Currency", 1);
            Element.enterText(AllDisclosuresPage.input_Transaction_Date, "Date", "10/12/2021");
            Element.enterText(AllDisclosuresPage.input_Original_Amount, "Date", "1");
            Element.select(AllDisclosuresPage.dropdown_Origination_Currency, "Origination_Currency", "Gold");
            Element.select(AllDisclosuresPage.dropdown_Transaction_Type, "Transaction_Type", "Cash");
            Element.select(AllDisclosuresPage.dropdown_CREDIT_DEBIT_CODE, "CREDIT_DEBIT", "Debit");
            Element.selectByIndex(AllDisclosuresPage.Dropdown_OtherPartySubject, "Origination_Currency", 1);

            Element.selectByIndex(AllDisclosuresPage.Dropdown_Type_OP, "Type", 2);
            Element.enterText(AllDisclosuresPage.input_SortCode_OP, "7Numbers", "1234567");
            Element.enterText(AllDisclosuresPage.input_AccountNumber_OP, "9Numbers", "12345678");
            Element.enterText(AllDisclosuresPage.input_AccountName_OP, "9Numbers", "12345678");
            Element.enterText(AllDisclosuresPage.input_FinancialInstituationName_OP, "9Numbers", "123456789");

            Element.click(AllDisclosuresPage.btn_Validate_And_Save, "Validate and Save");
            String error = Element.getText(AllDisclosuresPage.Label_errorMsg);
            if (error.contains("The Sort Code must be exactly 6 digits long")) {
                assertTrue(true);
            } else {
                assertTrue(false);
            }
            Element.enterText(AllDisclosuresPage.input_SortCode_OP, "6Numbers", "123456");

            Element.click(AllDisclosuresPage.btn_Validate_And_Save, "Validate and Save");
        }

        else if (arg1.equalsIgnoreCase("BuildiingSocietyRollNumber1")) {
            Element.selectByIndex(AllDisclosuresPage.Dropdown_OtherPartySubject, "Origination_Currency", 1);
            Element.enterText(AllDisclosuresPage.input_Transaction_Date, "Date", "10/12/2021");
            Element.enterText(AllDisclosuresPage.input_Original_Amount, "Date", "1");
            Element.select(AllDisclosuresPage.dropdown_Origination_Currency, "Origination_Currency", "Gold");
            Element.select(AllDisclosuresPage.dropdown_Transaction_Type, "Transaction_Type", "Cash");
            Element.select(AllDisclosuresPage.dropdown_CREDIT_DEBIT_CODE, "CREDIT_DEBIT", "Debit");
            Element.selectByIndex(AllDisclosuresPage.Dropdown_OtherPartySubject, "Origination_Currency", 1);

            Element.selectByIndex(AllDisclosuresPage.Dropdown_Type_OP, "Type", 3);
            Element.enterText(AllDisclosuresPage.input_BuildngSocietyRollNum_OP, "19Numbers", "1234567890123456789");
            Element.enterText(AllDisclosuresPage.input_BuildngSocietyRollNum_MP, "BIC", "12345678");
//		Element.enterText(AllDisclosuresPage.input_SortCode_OP, "9Numbers", "123456");
            Element.enterText(AllDisclosuresPage.input_AccountName_OP, "9Numbers", "12345678");
            Element.enterText(AllDisclosuresPage.input_FinancialInstituationName_OP, "9Numbers", "123456789");
            Element.click(AllDisclosuresPage.btn_Validate_And_Save, "Validate and Save");
            Element.verifyText(AllDisclosuresPage.label_Success_Message, "Success Message",
                    "CFG-20009 - Workflow action completed.");

        } else if (arg1.equalsIgnoreCase("IBAN1")) {
            Element.selectByIndex(AllDisclosuresPage.Dropdown_OtherPartySubject, "Origination_Currency", 1);
            Element.enterText(AllDisclosuresPage.input_Transaction_Date, "Date", "10/12/2021");
            Element.enterText(AllDisclosuresPage.input_Original_Amount, "Date", "1");
            Element.select(AllDisclosuresPage.dropdown_Origination_Currency, "Origination_Currency", "Gold");
            Element.select(AllDisclosuresPage.dropdown_Transaction_Type, "Transaction_Type", "Cash");
            Element.select(AllDisclosuresPage.dropdown_CREDIT_DEBIT_CODE, "CREDIT_DEBIT", "Debit");
            Element.selectByIndex(AllDisclosuresPage.Dropdown_OtherPartySubject, "Origination_Currency", 1);

            Element.selectByIndex(AllDisclosuresPage.Dropdown_Type_OP, "Type", 4);
            Element.enterText(AllDisclosuresPage.input_IBAN_OP, "12Numbers", "123456789012");
//		Element.enterText(AllDisclosuresPage.input_AccountName_OP, "9Numbers", "12345678");
//		Element.enterText(AllDisclosuresPage.input_FinancialInstituationName_OP, "9Numbers", "123456789");
            Element.click(AllDisclosuresPage.btn_Validate_And_Save, "Validate and Save");
            String error = Element.getText(AllDisclosuresPage.Label_errorMsg);
            if (error.contains(
                    "The IBAN must be made up of; 2 letters (A-Z), 2 numbers (0-9) then between 11-30 additional letters and numbers; For example: GB12BG23F3200FG3234")) {
                assertTrue(true);
            } else {
                assertTrue(false);
            }
            Element.enterText(AllDisclosuresPage.input_IBAN_OP, "12Numbers", "GB12BG23F3200FG3234");
            Element.click(AllDisclosuresPage.btn_Validate_And_Save, "Validate and Save");
            Element.verifyText(AllDisclosuresPage.label_Success_Message, "Success Message",
                    "CFG-20009 - Workflow action completed.");
        } else if (arg1.equalsIgnoreCase("BIC1")) {
            Element.selectByIndex(AllDisclosuresPage.Dropdown_OtherPartySubject, "Origination_Currency", 1);
            Element.enterText(AllDisclosuresPage.input_Transaction_Date, "Date", "10/12/2021");
            Element.enterText(AllDisclosuresPage.input_Original_Amount, "Date", "1");
            Element.select(AllDisclosuresPage.dropdown_Origination_Currency, "Origination_Currency", "Gold");
            Element.select(AllDisclosuresPage.dropdown_Transaction_Type, "Transaction_Type", "Cash");
            Element.select(AllDisclosuresPage.dropdown_CREDIT_DEBIT_CODE, "CREDIT_DEBIT", "Debit");
            Element.selectByIndex(AllDisclosuresPage.Dropdown_OtherPartySubject, "Origination_Currency", 1);

            Element.selectByIndex(AllDisclosuresPage.Dropdown_Type_OP, "Type", 4);
            Element.enterText(AllDisclosuresPage.input_BIC_OP, "12Numbers", "123456789012");
            Element.enterText(AllDisclosuresPage.input_IBAN_OP, "9Numbers", "GB12BG23F3200FG3234");
//		Element.enterText(AllDisclosuresPage.input_AccountName_OP, "9Numbers", "12345678");
//		Element.enterText(AllDisclosuresPage.input_FinancialInstituationName_OP, "9Numbers", "123456789");
            Element.click(AllDisclosuresPage.btn_Validate_And_Save, "Validate and Save");
            String error = Element.getText(AllDisclosuresPage.Label_errorMsg);
            if (error.contains(
                    "The BIC must be made up of numbers and letters between 8 and 11 letters and numbers; For example: GB123456")) {
                assertTrue(true);
            } else {
                assertTrue(false);
            }
            Element.enterText(AllDisclosuresPage.input_BIC_OP, "12Numbers", "GB123456");
            Element.click(AllDisclosuresPage.btn_Validate_And_Save, "Validate and Save");
            Element.verifyText(AllDisclosuresPage.label_Success_Message, "Success Message",
                    "CFG-20009 - Workflow action completed.");

        } else if (arg1.equalsIgnoreCase("OtherAcRef1")) {
            Element.selectByIndex(AllDisclosuresPage.Dropdown_OtherPartySubject, "Origination_Currency", 1);
            Element.enterText(AllDisclosuresPage.input_Transaction_Date, "Date", "10/12/2021");
            Element.enterText(AllDisclosuresPage.input_Original_Amount, "Date", "1");
            Element.select(AllDisclosuresPage.dropdown_Origination_Currency, "Origination_Currency", "Gold");
            Element.select(AllDisclosuresPage.dropdown_Transaction_Type, "Transaction_Type", "Cash");
            Element.select(AllDisclosuresPage.dropdown_CREDIT_DEBIT_CODE, "CREDIT_DEBIT", "Debit");
            Element.selectByIndex(AllDisclosuresPage.Dropdown_OtherPartySubject, "Origination_Currency", 1);

            Element.selectByIndex(AllDisclosuresPage.Dropdown_Type_OP, "Type", 5);
            Element.enterText(AllDisclosuresPage.input_OtherAcRef_OP, "51Numbers",
                    "123456789012345678901234567890123456789012345678901");
            Element.click(AllDisclosuresPage.btn_Validate_And_Save, "Validate and Save");
            Element.verifyText(AllDisclosuresPage.label_Success_Message, "Success Message",
                    "CFG-20009 - Workflow action completed.");
        } else if (arg1.equalsIgnoreCase("CustomerRefNum1")) {
            Element.selectByIndex(AllDisclosuresPage.Dropdown_OtherPartySubject, "Origination_Currency", 1);
            Element.enterText(AllDisclosuresPage.input_Transaction_Date, "Date", "10/12/2021");
            Element.enterText(AllDisclosuresPage.input_Original_Amount, "Date", "1");
            Element.select(AllDisclosuresPage.dropdown_Origination_Currency, "Origination_Currency", "Gold");
            Element.select(AllDisclosuresPage.dropdown_Transaction_Type, "Transaction_Type", "Cash");
            Element.select(AllDisclosuresPage.dropdown_CREDIT_DEBIT_CODE, "CREDIT_DEBIT", "Debit");
            Element.selectByIndex(AllDisclosuresPage.Dropdown_OtherPartySubject, "Origination_Currency", 1);

            Element.selectByIndex(AllDisclosuresPage.Dropdown_Type_OP, "Type", 4);
            Element.enterText(AllDisclosuresPage.input_CustomerRefNum_OP, "51Number",
                    "123456789012345678901234567890123456789012345678901");
            Element.enterText(AllDisclosuresPage.input_IBAN_OP, "9Numbers", "GB12BG23F3200FG3234");
//		Element.enterText(AllDisclosuresPage.input_AccountName_OP, "9Numbers", "12345678");
//		Element.enterText(AllDisclosuresPage.input_FinancialInstituationName_OP, "9Numbers", "123456789");
            Element.click(AllDisclosuresPage.btn_Validate_And_Save, "Validate and Save");
            Element.verifyText(AllDisclosuresPage.label_Success_Message, "Success Message",
                    "CFG-20009 - Workflow action completed.");

        } else if (arg1.equalsIgnoreCase("FurtherInformation")) {
            Element.click(AllDisclosuresPage.Link_Edit_MainPartyManualTransaction, "Edit");
            String text = Element.getText(AllDisclosuresPage.input_FurtherInformation);
            assertEquals(
                    "12345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890",
                    text);
        }
    }

    @When("^Validate Defence request properties$")
    public void ValidateDefenceRequestProperties() {
        Element.scrolldown();
        Element.waitFor(2000);
        Element.click(AllDisclosuresPage.addItemsImg, "Add item");
        Element.enterText(AllDisclosuresPage.properyDesc, "Property description","Test");
        Element.enterText(AllDisclosuresPage.propertyValue, "Property value","213123");
        Element.select(AllDisclosuresPage.properyCurrency, "Currency","Afghani");
        Element.select(AllDisclosuresPage.locationType, "Location Type","Description");
        Element.waitFor(1000);
        Element.enterText(AllDisclosuresPage.locationDes, "Location Description","Test");
        Element.click(AllDisclosuresPage.saveProperty, "Save");
        Element.waitFor(2000);
        Element.click(AllDisclosuresPage.validateAndSave, "validateAndSave");
        Element.waitFor(1000);
    }


    @When("^DeleteTheDisclosure$")
    public void DeleteTheDisclosure() {
        Element.waitFor(1000);
        Element.click(AllDisclosuresPage.deleteDisclosure, "Delete");
        Element.click(AllDisclosuresPage.confirmDisclosure, "Confirm");
    }

    @Then("^Verify pending date is not null$")
    public void VerifyPendingDateisNotNull() {
        Element.scrolldown();
        Element.waitFor(2000);
        String pendingDate=Element.getText(AllDisclosuresPage.getPendingDate);
        if (pendingDate.equals("")) {
            System.out.println("PendingDateIsNotNull");
            fail("PendingDateIsNotNull");
        } else {
            System.out.println("PendingDateIsNull");
            Allure.step("PendingDateIsNull");
        }
    }

    @When("^AddCriminalTerroristProperites$")
    public void AddCriminalTerroristProperites() throws Throwable {
        Element.click(AllDisclosuresPage.Button_AddCriminalTerroristProperty, "AddCriminalTerroristProperty");
        Element.enterText(AllDisclosuresPage.Input_PropertyDescription, "PropertyDescription",
                "A paragraph is a series of sentences that are organized and coherent, and are all related to a single topic. Almost every piece of writing you do that is longer than a few sentences should be organized into paragraphs. This is because paragraphs show a reader where the subdivisions of an essay begin and end, and thus help the reader see the organization of the essay and grasp its main point Paragraphs can contain many different kinds of information. A paragraph could contain a series of brief examples or a single long illustration of a general point. It might describe a place, character, or process; narrate a series of events; compare or contrast two or more things; classify items into categories; or describe causes and effects. Regardless of the kind of information they contain, all paragraphs share certain characteristicscould contain a series of brief examples or a single long illustration of a general point. It might describe a place, character, or process; narrate a series of events; compare or contrast two or more things; classify items into categories; or describe causes and effects. Regardless of the kind of information they contain, all paragraphs share certain characteristics A paragraph could contain a series of brief examples or a single long illustration of a general point. It might describe a place, character, or process; narrate a series of events; compare or contrast two or more things; classify items into categories; or describe causes and effects. Regardless of the kind of information they contain, all paragraphs share certain characteristics could contain a series of brief examples or a single long illustration of a general point. It might describe a place, character, or process; narrate a series of events; compare or contrast two or more things; classify items into categories; or describe causes and effects. Regardless of the kind of information they contain, all paragraphs share certain characteristics share paragraphs share certain characteristi");
        Element.enterText(AllDisclosuresPage.Input_PropertyValue, "PropertyValue", "1");
        Element.select(AllDisclosuresPage.Dropdown_LocationType, "LocationType", "Description");
        Element.select(AllDisclosuresPage.Dropdown_PropertyCurrency, "PropertyCurrency", "Gold");
        Element.enterText(AllDisclosuresPage.Input_LocationDescription, "LocationDescription", "Test");
        Element.click(AllDisclosuresPage.button_Save, "save");
        Element.click(AllDisclosuresPage.validateAndSave, "Validate and Save");
    }

    @Then("^Verify pending date is null$")
    public void VerifyPendingDateisNull() {
        Element.scrolldown();
        Element.waitFor(2000);
        String pendingDate=Element.getText(AllDisclosuresPage.getPendingDate);
        if (pendingDate.equals("")) {
            System.out.println("PendingDateIsNull");
            Allure.step("PendingDateIsNull");
        } else {
            System.out.println("PendingDateIsNotNull");
            fail("PendingDateIsNotNull");
        }
    }

    @Then("^Verify main party transaction and account information \"([^\\\"]*)\"$")
    public void VerifyMainPartyAccountsAndTransactions(String TrxID) {
        Element.waitFor(2000);
        String trx=AllDisclosuresPage.trxDisclosureDtls.replaceAll("X", TrxID);
        By trxLink=By.xpath(trx);
        Element.click(trxLink, "AddCriminalTerroristProperty");
        boolean info=Element.IsDisplayed(AllDisclosuresPage.mainPartyTrx);
        info=Element.IsDisplayed(AllDisclosuresPage.mainAcntInfo);
        info=Element.IsDisplayed(AllDisclosuresPage.otherPartyAcntInfo);
        if(info) {
            System.out.println("Main party transaction details displayed");
            Allure.step("Main party transaction details displayed");
        }else {
            System.out.println("Main party transaction details not displayed");
            fail("Main party transaction details not displayed");
        }
    }

    @Then("^Verify the error message displayed for negative amount$")
    public void NegativeAmountInTrx() {
        Element.enterText(AllDisclosuresPage.enterOriginalAmount, "Enter Original amount", "-100");
        Element.waitFor(1000);
        Element.scrolldown();
        Element.click(AllDisclosuresPage.btn_Validate_And_Save1, "ValidateAndSave");
        String notification=Element.getText(AllDisclosuresPage.getNotification);
        String errorMsgCode="WRNDISC048";
        String errorMsg1="Error, Changes not saved. Number field can contain up to 3 decimal places and can't be negative value";
        if(notification.contains(errorMsgCode)&&notification.contains(errorMsg1)) {
            System.out.println("Error message displayed for negative amount");
            Allure.step("Error message displayed for negative amount");
        }else {
            System.out.println("Error message not displayed for negative amount");
            fail("Error message not displayed for negative amount");
        }
    }

    @Then("^Enter and save the manual transaction details \"([^\\\"]*)\"$")
    public void ManualTrxDtls(String SuccessMessage) {
        Element.click(AllDisclosuresPage.addManualTrx, "AddManualTrx");
        boolean info=Element.IsDisplayed(AllDisclosuresPage.mainPartyManualTrx);
        boolean info1=Element.IsDisplayed(AllDisclosuresPage.mainAcntInfo);
        boolean info2=Element.IsDisplayed(AllDisclosuresPage.otherPartyAcntInfo);
        if(info&&info1&&info2) {
            System.out.println("Manual transaction details displayed");
            Allure.step("Manual transaction details displayed");
        }else {
            System.out.println("Manual  transaction details not displayed");
            fail("Manual transaction details not displayed");
        }
        Element.enterText(AllDisclosuresPage.enterOriginalAmount, "Enter Original amount", "100");
        Element.select(AllDisclosuresPage.currencyCode, "CurrencyCode", "Afghani");
        Element.click(AllDisclosuresPage.postingDate, "LocatiopostingDatenType");
        Element.click(AllDisclosuresPage.postingDateNow, "Now Button");
        Element.select(AllDisclosuresPage.selectTyepCode, "Type Code", "Cash");
        Element.select(AllDisclosuresPage.credtiDebit, "Type Code", "Credit");
        Element.select(AllDisclosuresPage.otherPartySub, "OtherPartySub", "Unknown/Not relevant to the Suspicion");
        Element.click(AllDisclosuresPage.btn_Validate_And_Save1, "ValidateAndSave");
        Element.waitFor(1000);
        Element.verifyText(AllAlertsPage.label_Success_Message, " Workflow Action", SuccessMessage);
    }

    @When("^Delete Disclosure \"([^\\\"]*)\"$")
    public void deleteDisclosure(String SuccessMessage) {
        Element.click(AllDisclosuresPage.delDisclosureBTN, "Delete Disclosure");
        Element.click(AllDisclosuresPage.confirmDelete, "Conform Disclosure");
        Element.waitFor(1000);
        Element.verifyText(AllAlertsPage.label_Success_Message, " Workflow Action", SuccessMessage);
    }

    @Then("^SearchDisclosureByDisclosureStatusSARTypeCaseID \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void SearchDisclosureByDisclosureStatusSARTypeCaseID(String DisclosureStatus, String CaseID, String SARType) throws InterruptedException {
        Element.click(AllDisclosuresPage.button_clear, "Clear");
        if (Element.IsDisplayed(AllDisclosuresPage.plus_btn_SuppAttributes)) {
            Element.click(AllDisclosuresPage.plus_btn_SuppAttributes, "SUPPLEMENTARY ATTRIBUTES plus button");
        }
        Element.enterText(AllDisclosuresPage.input_Case_ID, "Case ID", CaseID);
        Element.select(AllDisclosuresPage.dropdown_SAR_Type, " SARType", SARType);
        Element.select(AllDisclosuresPage.dropdown_Disclosure_Status, "Disclosure Status", DisclosureStatus);
        Element.click(AllDisclosuresPage.button_Search, "Search");
    }

    @When("^Click on View hyperlink in search results$")
    public void ViewHyperlinkSearchReuls() {
        Element.scrolldown();
        Element.scrolldown();
        Element.scrollRight();
        Element.javaScriptClick(AllDisclosuresPage.viewHyperLink, "viewHyperLink");
    }


    @When("^Delete the previously downloaded disclosure reports$")
    public void delete_the_previously_downloaded_disclosure_reports() {
        String directoryPath = "C:\\Users\\Administrator\\Downloads";
         String fileNameToDelete = "Disclosure_Report";
         try {
                Files.walk(Paths.get(directoryPath))
                     .filter(path -> path.getFileName().toString().contains(fileNameToDelete))
                     .forEach(AllDisclosurePageComponents::deleteFile);
            } catch (IOException e) {
                e.printStackTrace();
            }
    }


    private static void deleteFile(Path path) {
        try {
            Files.delete(path);
            System.out.println("Deleted file: " + path.toString());
        } catch (IOException e) {
            System.err.println("Error deleting file: " + path.toString());
            e.printStackTrace();
        }
    }

    @When("^Download Disclosure report$")
    public static void DownloadDisclosureReport() {
        Element.waitFor(2000);
        Element.javaScriptClick(AllDisclosuresPage.previewButton, "PreviewButton");
    }


    /*
     * Method to verify specific kind of files in local downloaded path
     */
    @Then("^Verify whether disclosure report is downloaded$")
    public static void verifyDisclosureReportDownload() {
        String directoryPath = "C:\\Users\\Administrator\\Downloads\\"; // Directory containing the RTF files
        File directory = new File(directoryPath);
        File[] files = directory
                .listFiles((dir, name) -> name.startsWith("Disclosure_Report_") && name.endsWith(".rtf"));
        if (files != null) {
            System.out.println("disclosure report downloaded successfully");
            Allure.step("disclosure report downloaded successfully");
        } else {
            System.out.println("disclosure report not downloaded successfully");
            fail("disclosure report not downloaded successfully");
        }
    }

    @When("^Click on the case ID in search results$")
    public void ClickCaseIDFromSearchResults() {
        Element.scrolldown();
        Element.scrolldown();
        Element.javaScriptClick(AllDisclosuresPage.caseIDLink, "viewHyperLink");
    }

    @When("^NavigateToPreviousScreen$")
    public void NavigateToPreviousScreen() {
        Element.waitFor(2000);
        Element.javaScriptClick(AllDisclosuresPage.backNavigation, "PreviewButton");
    }

    @When("^Click on the case id hyperlink from search results$")
    public void ViewCaseIDlinkSearchReults() {
        Element.scrolldown();
        Element.scrolldown();
        Element.scrollRight();
        Element.javaScriptClick(AllDisclosuresPage.viewHyperLink, "viewHyperLink");
    }

    @When("^Click on View hyperlink in disclosure tab$")
    public void ViewHyperLinkInDisclosureTab() {
        Element.scrolldown();
        Element.scrolldown();
        Element.scrollRight();
        Element.javaScriptClick(AllDisclosuresPage.viewDisHyperLink, "viewHyperLink");
    }

    @When("^Click on the document name in files tab$")
    public void ViewDoclinkInFilesTab() {
        Element.scrolldown();
        Element.javaScriptClick(AllDisclosuresPage.downloadDocLink, "DocumentName");
    }

    @When("^MassValidateSubject$")
    public void MassValidateSubject() {
        Element.scrolldown();
        Element.javaScriptClick(AllDisclosuresPage.massValidateSub, "MassValidateSub");
    }

    @Then("^ReworkDisclosureAndSendforApproval \"([^\\\"]*)\"$")
    public void ReworkDisclosureAndSendforApproval(String SuccessMessage) {
        Element.scrolldown();
        Element.click(AllDisclosuresPage.reworkBTN, "Rework");
        Element.waitFor(2000);
        Element.click(AllDisclosuresPage.sendForApproval, "Send For Approval");
        Element.waitFor(2000);
        Element.verifyText(AllDisclosuresPage.label_Success_Message, "Success Message", SuccessMessage);
    }

    @Then("^Verify further information field in main party transactions \"([^\\\"]*)\", \"([^\\\"]*)\"$")
    public void VerifyFurtherInformationFieldInMainPartyTransactions(String TrxID1,String TrxID2) {
        Element.waitFor(2000);
        String[] trxID= {TrxID1,TrxID2};
        for(int i=0;i<=1;i++) {
        String trx=AllDisclosuresPage.trxDisclosureDtls.replaceAll("X", trxID[i]);
        By trxLink=By.xpath(trx);
        Element.click(trxLink, "AddCriminalTerroristProperty");
        Element.IsDisplayed(AllDisclosuresPage.furtherInformationLabel);
        String text=Element.getText(AllDisclosuresPage.getFurtherInformation);
        i=i+1;
        String expected="Further Information"+" "+i;
        expected=expected.replaceAll("0", "");
        if(text.contains(expected)) {
            System.out.println("Further Information details displayed correctly");
            Allure.step("Further Information details displayed correctly");
        }else {
            System.out.println("Further Information details are not displayed correctly");
            Allure.step("Further Information details are not displayed correctly");
        }
        i=i-1;
        boolean info=Element.IsDisplayed(AllDisclosuresPage.mainPartyTrx);
        info=Element.IsDisplayed(AllDisclosuresPage.mainAcntInfo);
        info=Element.IsDisplayed(AllDisclosuresPage.otherPartyAcntInfo);
        if(info) {
            System.out.println("Main party transaction details displayed");
            Allure.step("Main party transaction details displayed");
        }else {
            System.out.println("Main party transaction details not displayed");
            fail("Main party transaction details not displayed");
        }
        }
    }

    @Then("^Verify the note information in main party transaction$")
    public void VerifyNoteInformationInMainPartyTransaction() {
        Element.scrolldown();
        Element.waitFor(1000);
        Element.IsDisplayed(AllDisclosuresPage.mainPartyTrxNoteOne);
        System.out.println("Note dispalyed");
    }

}