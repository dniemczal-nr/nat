package com.netreveal.glue.projectSpecific.lbgProject;

import static org.junit.Assert.assertEquals;
import static org.junit.Assert.assertFalse;
import static org.junit.Assert.assertTrue;
import static org.junit.Assert.fail;

import java.awt.AWTException;
import java.awt.Robot;
import java.awt.Toolkit;
import java.awt.datatransfer.Clipboard;
import java.awt.datatransfer.StringSelection;
import java.awt.event.KeyEvent;
import java.io.BufferedWriter;
import java.io.File;
import java.io.FileReader; //added by BAE
import java.io.FileWriter;
import java.io.IOException;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.text.DateFormat; //added by BAE
import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.time.Duration;
import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Date;
import java.util.Iterator;
import java.util.List;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import com.fasterxml.jackson.databind.JsonNode;
import com.netreveal.support.testData.*;
import gherkin.deps.com.google.gson.Gson;
import io.cucumber.messages.internal.com.google.gson.GsonBuilder;
import org.apache.http.HttpResponse;
import org.apache.http.client.ClientProtocolException;
import org.apache.http.client.HttpClient;
import org.apache.http.client.methods.HttpHead;
import org.apache.http.impl.client.HttpClientBuilder;
import org.json.simple.JSONObject; //added by BAE
import org.json.simple.parser.JSONParser; //added by BAE
import org.junit.Assert;
import org.openqa.selenium.By;
import org.openqa.selenium.JavascriptExecutor;
import org.openqa.selenium.Keys;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.interactions.Actions;
import org.openqa.selenium.support.ui.ExpectedConditions;
import org.openqa.selenium.support.ui.WebDriverWait;
import com.beust.jcommander.internal.Console;
import com.netreveal.glue.projectSpecific.lbgProject.commonFunctions.Common;
import com.netreveal.pages.projectSpecific.lbgProject.*;
import com.netreveal.glue.projectSpecific.lbgProject.reusable.*;
import io.cucumber.java.en.Given;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;
import io.qameta.allure.Allure;


public class AllCasesPageComponents extends Common {

    // Repeated code.Please check one more time in keywords
    public static String customers = "";
    public static String accounts = "";
    public static String transactions = "";

    // Below method is modified by BAE for testdata
    @When("^SeachByCaseIDandVerify \"([^\\\"]*)\"$")
    public void SeachByCaseIDandVerify(String CaseID)
            throws InterruptedException, IOException, ParseException, Throwable {
        Element.click(AllCasesPage.Clear_btn, "Clear ");
        if (CaseID.startsWith("CaseID")) {
            Constants.case_ID = CaseID;
            System.out.println(Constants.case_ID);
            Constants.Case_Details = true;
            JsonHandling.readJSON();
            Thread.sleep(2000);
            Element.enterText(AllCasesPage.input_Case_ID, "Case ID", Constants.getCase_ID());
            CaseID = Constants.getCase_ID();

        } else if (!CaseID.equals("")) {
            Element.enterText(AllCasesPage.input_Case_ID, "Case ID", CaseID);
            Constants.case_ID = CaseID;
        } else if (!Constants.case_ID.equals("")) {
            Element.enterText(AllCasesPage.input_Case_ID, "Case ID", Constants.case_ID);
        }

        Element.click(AllCasesPage.Serach_btn, "Search");
//		VerifySerachResultsInTable(AllCasesPage.table_colum_Case_ID, CaseID, "Case ID");

    }

    @When("^VerifyPriviousStatus \"([^\\\"]*)\"$")
    public void VerifyPriviousStatus(String PreviousStatus) {
        Reusable.VerifySerachResultsInTable(AllCasesPage.table_column_Privious_Status, PreviousStatus,
                "Previous Status", "Cases");
    }

    @When("^SeachCaseByAlternateIDandVerify \"([^\\\"]*)\"$")
    public void SeachCaseByAlternateIDandVerify(String AlternateID) throws InterruptedException {
        Element.click(AllCasesPage.Clear_btn, "Crear button");
        Element.enterText(AllCasesPage.input_Alternative_Identifier, "Alternate Case ID", AlternateID);
        Element.click(AllCasesPage.Serach_btn, "Search");
        if (!Element.IsDisplayed(AllCasesPage.table_column_Alternate_ID)) {
            Element.click(AllCasesPage.button_Add_Remove_columns, "+/- Columns");
            Element.click(AllCasesPage.button_AlternateID, "Alternate ID");

        }
        VerifySerachResultsInTable(AllCasesPage.table_column_Alternate_ID, AlternateID, "Alternate ID");
    }

//Below method is modified by BAE for testdata
    @When("^SeachCaseByCaseIDandVerify \"([^\\\"]*)\"$")
    public void SeachCaseByCaseIDandVerify(String CaseID)
            throws InterruptedException, IOException, ParseException, Throwable {
        Element.click(AllCasesPage.Clear_btn, "Clear button");

        if (CaseID.contains("CaseID")) {
            Constants.case_ID = CaseID;
            System.out.println(Constants.case_ID);
            Constants.Case_Details = true;
            JsonHandling.readJSON();
            Thread.sleep(2000);
            Element.enterText(AllCasesPage.input_Case_ID, "Case ID", Constants.getCase_ID());
            CaseID = Constants.getCase_ID();

        } else if (!CaseID.equals("")) {
            Element.enterText(AllCasesPage.input_Case_ID, "Case ID", CaseID);
            Constants.case_ID = CaseID;
        } else if (!Constants.case_ID.equals("")) {
            Element.enterText(AllCasesPage.input_Case_ID, "Case ID", Constants.case_ID);
        }

        Element.click(AllCasesPage.Serach_btn, "Search");
//		VerifySerachResultsInTable(AllCasesPage.table_colum_Case_ID, Constants.case_ID, "Case ID");

    }

    @When("^SeachCaseByCaseNameandVerify \"([^\\\"]*)\"$")
    public void SeachCaseByCaseNameandVerify(String CaseName) {
        Element.click(AllCasesPage.Clear_btn, "Clear");
        Element.enterText(AllCasesPage.input_Case_Name, "Case Name", CaseName);
        Element.click(AllCasesPage.Serach_btn, "Search");
//		VerifySerachResultsInTable(AllCasesPage.table_Colum_Case_Name, CaseName, "Case Name");

    }

    @Then("^SeachCaseByCustomerNameandVerify \"([^\\\"]*)\"$")
    public void SeachCaseByCustomerNameandVerify(String CUSTOMER_NAME) throws InterruptedException {
        Element.click(AllCasesPage.Clear_btn, "Clear");
        if (Element.IsDisplayed(AllCasesPage.expandbutton_Linked_To)) {
            Element.click(AllCasesPage.expandbutton_Linked_To, "Linked to expand icon");
        }
        Element.enterText(AllCasesPage.input_Customer_Name, "Customer Name", CUSTOMER_NAME);
        Element.click(AllCasesPage.Serach_btn, "Search");
        Element.waitFor(2000);
        Element.scrolldown();
        List<WebElement> search_table_rows = driver.findElements(AllCasesPage.table_colum_Case_ID);
        boolean customer_found = false;
        // System.out.println(search_table_rows.size());
        for (int i = 0; i < search_table_rows.size(); i++) {
            System.out.println("I : " + i);
            List<WebElement> search_table_rows1 = driver.findElements(AllCasesPage.table_colum_Case_ID);
            Element.waitFor(3000);
            String cus_id = search_table_rows1.get(i).getText();
            Element.javaScriptClickWebElement(search_table_rows1.get(i), "search result");
            Allure.step("Clicked Case ID " + cus_id);

            Element.click(AllCasesPage.link_subjects, "Subjects");
            List<WebElement> search_customer = driver.findElements(AllCasesPage.link_Customers);

            int j;
            for (j = 0; j < search_customer.size(); j++) {
                System.out.println("J : " + j);
                String customer = search_customer.get(j).getText();
                if (customer.contains(CUSTOMER_NAME)) {
                    customer_found = true;
                    break;
                }
            }
            if (search_customer.size() - 1 == j && customer_found == false) {
                Element.click(AllCasesPage.button_Back, "Back");
                break;
            }

            Element.click(AllCasesPage.button_Back, "Back");
            break;

        }
        if (customer_found == true) {
            Allure.step(
                    "Cases linked against customer name : '" + CUSTOMER_NAME + "' successfully displayed to the user");
            // CRAFT_Report.LogInfo("Verify Search Result", "Cases linked against customer
            // Name:"+CRAFT_DB.getData("CUSTOMER_NAME")+ " successfully displayed to the
            // user", Status.PASS);
            // Customers marked against chosen Tax Number successfully displayed to the user
        } else {
            fail("Cases linked against customer name : " + CUSTOMER_NAME + " not displayed to the user");
            // CRAFT_Report.LogInfo("Verify Search Result", "Cases linked against customer
            // Name:"+CRAFT_DB.getData("CUSTOMER_NAME")+ " not displayed to the user",
            // Status.FAIL);
        }
    }

    @Then("^SeachCaseByCustomerIdandVerify \"([^\\\"]*)\"$")
    public void SeachCaseByCustomerIdandVerify(String CustomerID) throws InterruptedException {
        Element.click(AllCasesPage.Clear_btn, "Clear");
        if (Element.IsDisplayed(AllCasesPage.expandbutton_Linked_To)) {
            Element.click(AllCasesPage.expandbutton_Linked_To, "Linked to expand icon");
        }
        Element.enterText(AllCasesPage.input_Customer_Id, "Customer Id", CustomerID);
        Element.click(AllCasesPage.Serach_btn, "Search");
        Element.waitFor(2000);
        Element.scrolldown();
        List<WebElement> search_table_rows = driver.findElements(AllCasesPage.table_colum_Case_ID);
        boolean customer_found = false;
        // System.out.println(search_table_rows.size());
        for (int i = 0; i < search_table_rows.size(); i++) {
            System.out.println("I : " + i);
            List<WebElement> search_table_rows1 = driver.findElements(AllCasesPage.table_colum_Case_ID);
            Element.waitFor(3000);
            String cus_id = search_table_rows1.get(i).getText();
            Element.javaScriptClickWebElement(search_table_rows1.get(i), "search result");
            Allure.step("Clicked Case ID " + cus_id);

            Element.click(AllCasesPage.link_subjects, "Subjects");
            List<WebElement> search_customer = driver.findElements(AllCasesPage.link_Customers);

            int j;
            for (j = 0; j < search_customer.size(); j++) {
                System.out.println("J : " + j);
                String customer = search_customer.get(j).getText();
                if (customer.contains(CustomerID)) {
                    customer_found = true;
                    break;
                }
            }
            if (search_customer.size() - 1 == j && customer_found == false) {
                Element.click(AllCasesPage.button_Back, "Back");
                break;
            }

            Element.click(AllCasesPage.button_Back, "Back");
            break;

        }
        if (customer_found == true) {
            Allure.step(
                    "Cases linked against customer name : '" + CustomerID + "' successfully displayed to the user");
        } else {
            fail("Cases linked against customer name : " + CustomerID + " not displayed to the user");
        }
    }

    @Then("^SeachCaseByAccountNameandVerify \"([^\\\"]*)\"$")
    public void SeachCaseByAccountNameandVerify(String AccountName) throws InterruptedException {
        Element.click(AllCasesPage.Clear_btn, "Clear");
        if (Element.IsDisplayed(AllCasesPage.expandbutton_Linked_To)) {
            Element.click(AllCasesPage.expandbutton_Linked_To, "Linked to expand icon");
        }
        Element.enterText(AllCasesPage.input_Account_Name, "Account Name", AccountName);
        Element.click(AllCasesPage.Serach_btn, "Search");
        Element.waitFor(2000);
        List<WebElement> search_table_rows = driver.findElements(AllCasesPage.table_colum_Case_ID);

        boolean customer_found = false;
        for (int i = 0; i < search_table_rows.size(); i++) {
            List<WebElement> search_table_rows1 = driver.findElements(AllCasesPage.table_colum_Case_ID);
            Element.waitFor(3000);
            String cus_id = search_table_rows1.get(i).getText();
            search_table_rows1.get(i).click();
            Allure.step("Clicked Case ID : " + cus_id);
            // CRAFT_Report.LogInfo("Customer ID","Clicked Case ID:"+cus_id,Status.PASS);
            Element.click(AllCasesPage.link_subjects, "Subjects");
            List<WebElement> search_customer = driver.findElements(AllCasesPage.link_Customers);
            int j;
            for (j = 0; j < search_customer.size(); j++) {
                /*
                 * List<WebElement> search_customer1 =
                 * driver.findElements(AllCasesPage.link_Accounts);
                 * search_customer1.get(j).click(); String account_name =
                 * Element.getText(AllCasesPage.label_Account_Name); if
                 * (account_name.equals(AccountName)) { customer_found = true;
                 * Element.click(AllCasesPage.button_Back, "Back"); break; }
                 * Element.click(AllCasesPage.button_Back, "Back"); }
                 */

                String customer = search_customer.get(j).getText();
                if (customer.contains(AccountName)) {
                    // customer_found = true;
                    break;
                }
            }
            System.out.println("J:" + j);
            if (search_customer.size() - 1 == j && customer_found == false) {
                Element.click(AllCasesPage.button_Back, "Back");

            }
            // Element.click(AllCasesPage.button_Back, "Back");
            break;
        }

        if (customer_found == true) {
            Allure.step(
                    "Cases linked against Account Name : '" + AccountName + "' successfully displayed to the user");
            // CRAFT_Report.LogInfo("Verify Search Result", "Cases linked against Account
            // Name:"+CRAFT_DB.getData("AccountName")+ " successfully displayed to the
            // user", Status.PASS);
            // Customers marked against chosen Tax Number successfully displayed to the user
        } else {
            fail("Cases linked against Account Name : '" + AccountName + "' not displayed to the user");
            // CRAFT_Report.LogInfo("Verify Search Result", "Cases linked against Account
            // Name:"+CRAFT_DB.getData("AccountName")+ " not displayed to the user",
            // Status.FAIL);
        }
    }

    @Then("^SeachCaseByAccountIdandVerify \"([^\\\"]*)\"$")
    public void SeachCaseByAccountIdandVerify(String AccountNumber) throws InterruptedException {
        Element.click(AllCasesPage.Clear_btn, "Clear");
        if (Element.IsDisplayed(AllCasesPage.expandbutton_Linked_To)) {
            Element.click(AllCasesPage.expandbutton_Linked_To, "Linked to expand icon");
        }
        Element.enterText(AllCasesPage.input_Account_Id, "Account Id", AccountNumber);
        Element.click(AllCasesPage.Serach_btn, "Search");
        Element.waitFor(2000);
        List<WebElement> search_table_rows = driver.findElements(AllCasesPage.table_colum_Case_ID);

        boolean customer_found = true;
        for (int i = 0; i < search_table_rows.size(); i++) {
            List<WebElement> search_table_rows1 = driver.findElements(AllCasesPage.table_colum_Case_ID);
            String cus_id = search_table_rows1.get(i).getText();
            search_table_rows1.get(i).click();
            Allure.step("Clicked Customer ID");
            // CRAFT_Report.LogInfo("Customer ID","Clicked Customer
            // ID:"+cus_id,Status.PASS);
            Element.click(AllCasesPage.link_subjects, "Subjects");
            List<WebElement> search_customer = driver.findElements(AllCasesPage.link_Accounts);
            int j;
            for (j = 0; j < search_customer.size(); j++) {
                String customer = search_customer.get(j).getText();
                if (customer.contains(AccountNumber)) {
                    customer_found = true;
                    break;
                }

            }
            System.out.println("J:" + j);
            if (search_customer.size() - 1 == j && customer_found == false) {
                Element.click(AllCasesPage.button_Back, "Back");
                break;
            }
            Element.click(AllCasesPage.button_Back, "Back");
        }

        if (customer_found == true) {
            Allure.step("Cases linked against Account ID");
            // CRAFT_Report.LogInfo("Verify Search Result", "Cases linked against Account
            // ID:"+CRAFT_DB.getData("AccountNumber")+ " successfully displayed to the
            // user", Status.PASS);
            // Customers marked against chosen Tax Number successfully displayed to the user
        } else {

            fail("Cases linked against Account ID:" + AccountNumber + " not displayed to the user"); // modified by BAE
            // CRAFT_Report.LogInfo("Verify Search Result", "Cases linked against Account
            // ID:"+CRAFT_DB.getData("AccountNumber")+ " not displayed to the user",
            // Status.FAIL);
        }
    }

    @Then("^SeachCaseByEmployeeNameandVerify \"([^\\\"]*)\"$")
    public void SeachCaseByEmployeeNameandVerify(String EmployeeName) throws InterruptedException {
        Element.click(AllCasesPage.Clear_btn, "Clear");
        if (Element.IsDisplayed(AllCasesPage.expandbutton_Linked_To)) {
            Element.click(AllCasesPage.expandbutton_Linked_To, "Linked to expand icon");
        }
        Element.enterText(AllCasesPage.input_Employee_Name, "Employee Name", EmployeeName);
        Element.click(AllCasesPage.Serach_btn, "Search");
        Element.waitFor(2000);
        List<WebElement> search_table_rows = driver.findElements(AllCasesPage.table_colum_Case_ID);

        boolean customer_found = false;
        for (int i = 0; i < search_table_rows.size(); i++) {
            List<WebElement> search_table_rows1 = driver.findElements(AllCasesPage.table_colum_Case_ID);
            String cus_id = search_table_rows1.get(i).getText();
            search_table_rows1.get(i).click();
            Allure.step("Clicked Customer ID:\"+cus_id");
            // CRAFT_Report.LogInfo("Customer ID","Clicked Customer
            // ID:"+cus_id,Status.PASS);
            Element.click(AllCasesPage.link_subjects, "Subjects");
            List<WebElement> search_customer = driver.findElements(AllCasesPage.link_Employee);
            int j;
            for (j = 0; j < search_customer.size(); j++) {
                String customer = search_customer.get(j).getText();
                if (customer.contains(EmployeeName)) {
                    customer_found = true;
                    break;
                }

            }
            System.out.println("J:" + j);
            if (search_customer.size() - 1 == j && customer_found == false) {
                Element.click(AllCasesPage.button_Back, "Back");
                break;
            }
            Element.click(AllCasesPage.button_Back, "Back");
            Element.waitForProcessingPopup();
        }

        if (customer_found == true) {
            Allure.step("Cases linked against Employee Name successfully displayed to the user");
            // CRAFT_Report.LogInfo("Verify Search Result", "Cases linked against Employee
            // Name:"+CRAFT_DB.getData("EmployeeName")+ " successfully displayed to the
            // user", Status.PASS);
            // Customers marked against chosen Tax Number successfully displayed to the user
        } else {

            fail("Cases linked against Employee Name not displayed to the user");
            // CRAFT_Report.LogInfo("Verify Search Result", "Cases linked against Employee
            // Name:"+CRAFT_DB.getData("EmployeeName")+ " not displayed to the user",
            // Status.FAIL);
        }
    }

    @Then("^SeachCaseByEmployeeIDandVerify \"([^\\\"]*)\"$")
    public void SeachCaseByEmployeeIDandVerify(String EmployeeID) throws InterruptedException {
        Element.click(AllCasesPage.Clear_btn, "Clear");
        if (Element.IsDisplayed(AllCasesPage.expandbutton_Linked_To)) {
            Element.click(AllCasesPage.expandbutton_Linked_To, "Linked to expand icon");
        }
        Element.enterText(AllCasesPage.input_Employee_Id, "Employee ID", EmployeeID);
        Element.click(AllCasesPage.Serach_btn, "Search");
        Element.waitFor(2000);
        List<WebElement> search_table_rows = driver.findElements(AllCasesPage.table_colum_Case_ID);

        boolean customer_found = true;
        for (int i = 0; i < search_table_rows.size(); i++) {
            List<WebElement> search_table_rows1 = driver.findElements(AllCasesPage.table_colum_Case_ID);
            String cus_id = search_table_rows1.get(i).getText();
            search_table_rows1.get(i).click();
            Allure.step("Clicked Customer ID");
            // CRAFT_Report.LogInfo("Customer ID","Clicked Customer
            // ID:"+cus_id,Status.PASS);
            Element.click(AllCasesPage.link_subjects, "Subjects");
            List<WebElement> search_customer = driver.findElements(AllCasesPage.link_Employee);
            int j;
            for (j = 0; j < search_customer.size(); j++) {
                String customer = search_customer.get(j).getText();
                Pattern r = Pattern.compile("\\(([^)]+)\\)");

                // Now create matcher object.
                String empid = "";
                Matcher m = r.matcher(customer);
                if (m.find()) {
                    empid = m.group(1);
                } else {
                    System.out.println("NO MATCH");
                }
                if (empid.equals(EmployeeID)) {
                    customer_found = true;
                    break;
                }

            }
            System.out.println("J:" + j);
            if (search_customer.size() - 1 == j && customer_found == false) {
                Element.click(AllCasesPage.button_Back, "Back");
                break;
            }
            Element.click(AllCasesPage.button_Back, "Back");
        }

        if (customer_found == true) {
            Allure.step("Cases linked against Employee successfully displayed to the user");
            // CRAFT_Report.LogInfo("Verify Search Result", "Cases linked against Employee
            // ID:"+CRAFT_DB.getData("EmployeeID")+ " successfully displayed to the user",
            // Status.PASS);
            // Customers marked against chosen Tax Number successfully displayed to the user
        } else {
            fail("Cases linked against Employee ID  not displayed to the user");
            // CRAFT_Report.LogInfo("Verify Search Result", "Cases linked against Employee
            // ID:"+CRAFT_DB.getData("EmployeeID")+ " not displayed to the user",
            // Status.FAIL);
        }
    }
    /*
     * public static void ValidateDisclosureSuject() {
     * Element.click(AllCasesPage.link_subjects, "Subjects"); List<WebElement>
     * employee=driver.findElements(AllCasesPage.link_Employee); int j; Boolean
     * subject_found=false; for( j=0;j<employee.size();j++) { String
     * customer=employee.get(j).getText(); Pattern r =
     * Pattern.compile("\\(([^)]+)\\)");
     *
     * // Now create matcher object. String empid=""; Matcher m =
     * r.matcher(customer); if (m.find( )) { empid=m.group(1); }else {
     * System.out.println("NO MATCH"); }
     * if(empid.equals(CRAFT_DB.getData("DisclosureSubjectName"))) {
     * subject_found=true; break; }
     *
     * } List<WebElement> customer=driver.findElements(AllCasesPage.link_Customers);
     *
     * for( int j1=0;j1<customer.size();j1++) { String
     * customername=customer.get(j1).getText();
     * if(customername.contains(CRAFT_DB.getData("DisclosureSubjectName"))) {
     * subject_found=true; break; }
     *
     * } List<WebElement>
     * associated_Parties=driver.findElements(AllCasesPage.link_Assoc_Party);
     *
     * for( int j1=0;j1<associated_Parties.size();j1++) { String
     * associated_party=associated_Parties.get(j1).getText();
     * if(associated_party.contains(CRAFT_DB.getData("DisclosureSubjectName"))) {
     * subject_found=true; break; }
     *
     * }
     *
     * if(subject_found) { CRAFT_Report.LogInfo("Verify Search Result",
     * "Discloasure Marked against  subject name: "+CRAFT_DB.getData(
     * "DisclosureSubjectName")+ " successfully displayed to the user",
     * Status.PASS); //Customers marked against chosen Tax Number successfully
     * displayed to the user } else { CRAFT_Report.LogInfo("Verify Search Result",
     * "Disclosure Marked against subject name: "+CRAFT_DB.getData(
     * "DisclosureSubjectName")+ " not displayed to the user", Status.FAIL); } }
     */

    @When("^SeachCaseByTypeOrSubTypeAndVerify \"([^\\\"]*)\"$")
    public void SeachCaseByTypeOrSubTypeAndVerify(String TypeSubType) throws InterruptedException {
        Element.click(AllCasesPage.Clear_btn, "Clear");
        /*
         * if (Element.IsDisplayed(AllCasesPage.expandbutton_OtherAttributes)) {
         * Element.click(AllCasesPage.expandbutton_OtherAttributes,
         * "Other Attributes expand icon"); }
         */
        Element.enterText(AllCasesPage.input_Case_ID, "Case ID", "%C%");
        // Element.enterText(AllCasesPage.input_Assigned_To, "Assigned To",
        // CRAFT_DB.getData("AssignedTo"));
        if (Element.IsDisplayed(AllCasesPage.plusbutton_SupplementaryAttributes)) {
            Element.click(AllCasesPage.plusbutton_SupplementaryAttributes, "Other Attributes expand icon");
        }
        Element.select(AllCasesPage.dropdown_Type_Sub_Type, "Type_Sub_Type", TypeSubType);
        Element.click(AllCasesPage.Serach_btn, "Search");
        VerifySerachResultsInTable(AllCasesPage.table_column_Type_OR_Sub_Type, TypeSubType, "Type/Sub Type");
    }

    @When("^SeachCaseByOrgUnitAndVerify \"([^\\\"]*)\"$")
    public void SeachCaseByOrgUnitAndVerify(String ORGANIZATION_UNIT) throws InterruptedException {
        Element.click(AllCasesPage.Clear_btn, "Clear");

        Element.enterText(AllCasesPage.input_Case_ID, "Case ID", "%C%");
        // Element.enterText(AllCasesPage.input_Assigned_To, "Assigned To",
        // CRAFT_DB.getData("AssignedTo"));
        if (Element.IsDisplayed(AllCasesPage.plusbutton_SupplementaryAttributes)) {
            Element.click(AllCasesPage.plusbutton_SupplementaryAttributes, "Other Attributes expand icon");
        }
        Element.select(AllCasesPage.dropdown_Org_unit, "Organization unit", ORGANIZATION_UNIT);
        Element.click(AllCasesPage.Serach_btn, "Search");
        Element.waitFor(2000);
        if (!Element.IsDisplayed(AllCasesPage.table_column_Org_Unit)) {
            Element.click(AllCasesPage.button_Add_Remove_columns, "+/- Columns");
            Element.click(AllCasesPage.button_Organization_Unit, "Org Unit");

        }
        VerifySerachResultsInTable(AllCasesPage.table_column_Org_Unit, ORGANIZATION_UNIT, "ORGANIZATION UNIT");
    }

//Below method is modified by BAE for testdata
    @When("^SeachCaseByStatusAndVerify \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void SeachCaseByStatusAndVerify(String CreatedBetween, String CaseStatus)
            throws InterruptedException, IOException, ParseException, Throwable {
        Element.click(AllCasesPage.Clear_btn, "Clear");
        /*
         * if (Element.IsDisplayed(AllCasesPage.expandbutton_OtherAttributes)) {
         * Element.click(AllCasesPage.expandbutton_OtherAttributes,
         * "Other Attributes expand icon"); }
         */
        if (!CreatedBetween.equals("")) {
            String CreatedDates = CreatedBetween;
            String date[] = CreatedDates.split("-");

            Element.enterText(AllCasesPage.input_Created_Between_From, "Created Between From Date", date[0]);
            Element.submit(AllCasesPage.input_Created_Between_From);
            // Element.enterText(AllCasesPage.input_Created_Between_To, "Created Between To
            // Date", date[1]);

        } else {
            Constants.CreatedDates_Details = true;
//			System.out.println(Constants.CreatedDates_Details);
            JsonHandling.readJSON();
            Thread.sleep(2000);
            Element.enterText(AllCasesPage.input_Created_Between_From, "Created Between From Date",
                    Constants.getCreatedFrom());
            Element.enterText(AllCasesPage.input_Created_Between_To, "Created Between To Date",
                    Constants.getCreatedTo());
        }
        String flag = Element.getAttributeValue(AllDisclosuresPage.plus_btn_SuppAttributes1, "title");
        if (flag.equals("Expand")) {
            Element.javaScriptClick(AllDisclosuresPage.plus_btn_SuppAttributes1,
                    "SUPPLEMENTARY ATTRIBUTES plus button");
        }
        Element.select(AllCasesPage.dropdown_Status, "Case Status", CaseStatus);
        Element.click(AllCasesPage.Serach_btn, "Search");
        /*
         * WebDriverWait wait = new WebDriverWait(driver, 30);
         * wait.until(ExpectedConditions.elementToBeClickable(AllCasesPage.
         * table_column_Staus));
         * VerifySerachResultsInTable(AllCasesPage.table_column_Staus, CaseStatus,
         * "Case Status");
         */
    }

    @Then("^SeachCaseByPriorityAndVerify$")
    public void SeachCaseByPriorityAndVerify() throws InterruptedException {
        Element.click(AllCasesPage.Clear_btn, "Clear");
        if (Element.IsDisplayed(AllCasesPage.expandbutton_OtherAttributes)) {
            Element.click(AllCasesPage.expandbutton_OtherAttributes, "Other Attributes expand icon");
        }
        Element.enterText(AllCasesPage.input_Case_ID, "Case ID", "%C%");
        if (!Element.IsDisplayed(AllAlertsPage.dropdown_Priority)) {
            Allure.step("Priority Dropdown field is not shown to the user");
            // CRAFT_Report.LogInfo("Verify Priority Dropdown field", "Priority Dropdown
            // field is not shown to the user", Status.PASS);
        } else {
            fail("Priority Dropdown field is  shown to the user");
            // CRAFT_Report.LogInfo("Verify Priority Dropdown field", "Priority Dropdown
            // field is shown to the user", Status.FAIL);
        }
        if (!Element.IsDisplayed(AllCasesPage.table_column_Priority)) {
            Allure.step("Priority column is not shown to the user");
            // CRAFT_Report.LogInfo("Verify Priority Column ", "Priority column is not shown
            // to the user", Status.PASS);
        } else {
            fail("Priority column is  shown to the user");
            // CRAFT_Report.LogInfo("Verify Priority Column ", "Priority column is shown to
            // the user", Status.FAIL);
        }
        /*
         * Element.select(AllCasesPage.dropdown_Priority, "Case Priority",
         * CRAFT_DB.getData("CasePriority")); Element.click(AllCasesPage.Serach_btn,
         * "Search");
         * VerifySerachResultsInTable(AllCasesPage.table_column_Priority,CRAFT_DB.
         * getData("CasePriority"),"Case Priority");
         */
    }

    @Then("^SeachCaseByRiskAndVerify$")
    public void SeachCaseByRiskAndVerify() throws InterruptedException {
        Element.click(AllCasesPage.Clear_btn, "Clear");
        if (Element.IsDisplayed(AllCasesPage.expandbutton_OtherAttributes)) {
            Element.click(AllCasesPage.expandbutton_OtherAttributes, "Other Attributes expand icon");
        }
        Element.enterText(AllCasesPage.input_Case_ID, "Case ID", "%C%");
        if (!Element.IsDisplayed(AllCasesPage.dropdown_Risk)) {
            Allure.step("Risk Dropdown field is not shown to the user");

            // CRAFT_Report.LogInfo("Verify Risk Dropdown field", "Risk Dropdown field is
            // not shown to the user", Status.PASS);
        } else {
            fail("Risk Dropdown field is  shown to the user");
            // CRAFT_Report.LogInfo("Verify Risk Dropdown field", "Risk Dropdown field is
            // shown to the user", Status.FAIL);
        }
        if (!Element.IsDisplayed(AllCasesPage.table_column_Risk)) {
            Allure.step("Risk column is not shown to the user");
            // CRAFT_Report.LogInfo("Verify Risk Column ", "Risk column is not shown to the
            // user", Status.PASS);
        } else {

            fail("Risk column is  shown to the user");
            // CRAFT_Report.LogInfo("Verify Risk Column ", "Risk column is shown to the
            // user", Status.FAIL);
        }
        /*
         * Element.select(AllCasesPage.dropdown_Risk, "Case Priority",
         * CRAFT_DB.getData("CaseRisk")); Element.click(AllCasesPage.Serach_btn,
         * "Search");
         * VerifySerachResultsInTable(AllCasesPage.table_column_Risk,CRAFT_DB.getData(
         * "CaseRisk"),"Case Risk");
         */ }

    @When("^SeachCaseByDescriptionAndVerify \"([^\\\"]*)\"$")
    public void SeachCaseByDescriptionAndVerify(String CASE_DESCRIPTION) throws InterruptedException {
        Element.click(AllCasesPage.Clear_btn, "Clear");

        Element.enterText(AllCasesPage.input_Case_ID, "Case ID", "%C%");
        if (Element.IsDisplayed(AllCasesPage.plusbutton_SupplementaryAttributes)) {
            Element.click(AllCasesPage.plusbutton_SupplementaryAttributes, "Other Attributes expand icon");
        }
        Element.enterText(AllCasesPage.input_Description, "CASE DESCRIPTION", CASE_DESCRIPTION);
        Element.click(AllCasesPage.Serach_btn, "Search");
        if (!Element.IsDisplayed(AllCasesPage.table_column_Description)) {
            Element.click(AllCasesPage.button_Add_Remove_columns, "+/- Columns");
            Element.check(AllCasesPage.checkbox_Discription, "Discription");
            Element.waitFor(2000);
        }
        VerifySerachResultsInTable(AllCasesPage.table_column_Description, CASE_DESCRIPTION, "CASE DESCRIPTION");
    }

    @When("^SeachCaseByAssignedToAndVerify \"([^\\\"]*)\"$")
    public void SeachCaseByAssignedToAndVerify(String AssignedTo) {
        Element.click(AllCasesPage.Clear_btn, "Clear");
        Element.enterText(AllCasesPage.input_Assigned_To, "Assigned To", AssignedTo);
        Element.click(AllCasesPage.Serach_btn, "Search");
        Element.scrolldown();
        VerifySerachResultsInTable(AllCasesPage.table_column_Assigned_To, AssignedTo, "Assigned To");
    }

    // Below method is modified by BAE to fetch data from Json file
    @Then("^SeachCaseByCreatedBetweenAndVerify \"([^\\\"]*)\"$")
    public void SeachCaseByCreatedBetweenAndVerify(String CreatedBetween)
            throws InterruptedException, IOException, Throwable {
        Element.click(AllCasesPage.Clear_btn, "Clear");
        SimpleDateFormat format = new SimpleDateFormat("dd/MM/yyyy");
        Date from_date;
        Date to_date;
        String CreatedDates;
        if (!CreatedBetween.equals("")) {
            CreatedDates = CreatedBetween;
            String date[] = CreatedDates.split("-");
            from_date = format.parse(date[0]);
            to_date = format.parse(date[1]);
            Element.enterText(AllCasesPage.input_Created_Between_From, "Created Between From Date",
                    format.format(from_date));
            Element.enterText(AllCasesPage.input_Created_Between_To, "Created Between To Date", format.format(to_date));
        } else {
            Constants.CreatedDates_Details = true;
//			System.out.println(Constants.CreatedDates_Details);
            JsonHandling.readJSON();
            Thread.sleep(2000);
            Element.enterText(AllCasesPage.input_Created_Between_From, "Created Between From Date",
                    Constants.getCreatedFrom());
            Element.enterText(AllCasesPage.input_Created_Between_To, "Created Between To Date",
                    Constants.getCreatedTo());
            from_date = format.parse(Constants.getCreatedFrom());
            to_date = format.parse(Constants.getCreatedTo());
            CreatedDates = Constants.getCreatedFrom();
        }
        Thread.sleep(2000);

        Element.javaScriptClick(AllCasesPage.Serach_btn, "Search");
        if (!Element.IsDisplayed(AllCasesPage.table_column_Created_On)) {
            Element.click(AllCasesPage.button_Add_Remove_columns, "+/- Columns");
            Element.check(AllCasesPage.checkbox_Created_On, "Created On");

        }
        while (Element.IsDisplayed(AllAlertsPage.popup_processing)) {
            Element.waitFor(1000);
        }
        JavascriptExecutor jse = (JavascriptExecutor) driver;
        jse.executeScript("window.scrollTo(0, document.body.scrollHeight)", "");
        List<WebElement> search_table_rows = driver.findElements(AllCasesPage.table_column_Created_On);

        boolean date_found = false;
        for (int i = 0; i < search_table_rows.size(); i++) {
            String tabledate = search_table_rows.get(i).getText();
            Date created_date = format.parse(tabledate);

            if (created_date.compareTo(from_date) >= 0 && created_date.compareTo(to_date) <= 0) {
                date_found = true;
            } else {
                date_found = false;
                break;
            }

        }

        if (date_found == true) {
            Allure.step(
                    "Cases Marked against Created Between:" + CreatedDates + " successfully displayed to the user"); // modified
                                                                                                                        // by
                                                                                                                        // BAE
            // CRAFT_Report.LogInfo("Verify Search Result", "Cases Marked against Created
            // Between:"+CreatedDates+ " successfully displayed to the user", Status.PASS);
            // Customers marked against chosen Tax Number successfully displayed to the user
        } else {

            fail("Cases Marked against Created Between:" + CreatedDates + " not displayed to the user"); // modified by
                                                                                                            // BAE
            // CRAFT_Report.LogInfo("Verify Search Result", "Cases Marked againstCreated
            // Between:"+CreatedDates+ " not displayed to the user", Status.FAIL);
        }
    }

    // Below method is modified by BAE to fetch data from Json file
    @Then("^SeachCaseByClosedBetweenAndVerify \"([^\\\"]*)\"$")
    public void SeachCaseByClosedBetweenAndVerify(String ClosedBetween)
            throws InterruptedException, IOException, Throwable {
        Element.click(AllCasesPage.Clear_btn, "Clear");
        SimpleDateFormat format = new SimpleDateFormat("dd/MM/yyyy");
        Date from_date;
        Date to_date;
        String closed_dates;
        if (!ClosedBetween.equals("")) {
            closed_dates = ClosedBetween;
            String date[] = closed_dates.split("-");
            from_date = format.parse(date[0]);
            to_date = format.parse(date[1]);
            Element.enterText(AllCasesPage.input_Closed_Between_From, "Closed Between From Date",
                    format.format(from_date));
            Element.enterText(AllCasesPage.input_Closed_Between_To, "Closed Between To Date", format.format(to_date));
        } else {
            Constants.CreatedDates_Details = true;
//			System.out.println(Constants.CreatedDates_Details);
            JsonHandling.readJSON();
            Thread.sleep(2000);
            Element.enterText(AllCasesPage.input_Closed_Between_From, "Closed Between From Date",
                    Constants.getCreatedFrom());
            Element.enterText(AllCasesPage.input_Closed_Between_To, "Closed Between To Date", Constants.getCreatedTo());
            from_date = format.parse(Constants.getCreatedFrom());
            to_date = format.parse(Constants.getCreatedTo());
            closed_dates = Constants.getCreatedFrom();
        }
        Thread.sleep(2000);

        Element.javaScriptClick(AllCasesPage.Serach_btn, "Search");
        if (!Element.IsDisplayed(AllCasesPage.table_column_Closed_On)) {
            Element.click(AllCasesPage.button_Add_Remove_columns, "+/- Columns");
            Element.check(AllCasesPage.checkbox_Closed_On, "Closed On");
        }
        while (Element.IsDisplayed(AllAlertsPage.popup_processing)) {
            Element.waitFor(1000);
        }
        JavascriptExecutor jse = (JavascriptExecutor) driver;
        jse.executeScript("window.scrollTo(0, document.body.scrollHeight)", "");
        List<WebElement> search_table_rows = driver.findElements(AllCasesPage.table_column_Closed_On);

        boolean date_found = false;
        for (int i = 0; i < search_table_rows.size(); i++) {
            String tabledate = search_table_rows.get(i).getText();
            Date created_date = format.parse(tabledate);

            if (created_date.compareTo(from_date) >= 0 && created_date.compareTo(to_date) <= 0) {
                date_found = true;
            } else {
                date_found = false;
                break;
            }

        }

        if (date_found == true) {
            Allure.step(
                    "Cases marked against Closed Between : " + closed_dates + " successfully displayed to the user");
            // CRAFT_Report.LogInfo("Verify Search Result", "Cases Marked against Closed
            // Between:"+closed_dates+ " successfully displayed to the user", Status.PASS);
            // Customers marked against chosen Tax Number successfully displayed to the user
        } else {

            fail("Cases marked against Closed Between : " + closed_dates + " not displayed to the user");
            // CRAFT_Report.LogInfo("Verify Search Result", "Cases Marked against Closed
            // Between:"+closed_dates+ " not displayed to the user", Status.FAIL);
        }
    }

    @Then("^VerifySerachResultsInTable \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void VerifySerachResultsInTable(By table_column, String expectedData, String label) {
        JavascriptExecutor jse = (JavascriptExecutor) driver;
        jse.executeScript("window.scrollBy(0,350)", "");
        By table_column1 = table_column;
        List<WebElement> search_table_rows = driver.findElements(table_column1);
        Element.waitFor(5000);
        boolean type_found = true;
        for (int i = 0; i < search_table_rows.size(); i++) {
            System.out.println(search_table_rows.size());
            String type = search_table_rows.get(i).getText();

            if (type.equals(expectedData)) {
                System.out.println("type:" + i + type);
                type_found = true;
            } else {
                System.out.println("type:" + type);
                type_found = false;
                break;
            }

        }

        if (type_found == true) {
            Allure.step(
                    "Cases marked against " + label + " : " + expectedData + " successfully displayed to the user");
            // CRAFT_Report.LogInfo("Verify Search Result", "Cases Marked against"
            // +label+":"+expectedData+ " successfully displayed to the user", Status.PASS);
            // Customers marked against chosen Tax Number successfully displayed to the user
        } else {

            fail("Cases marked against " + label + " : " + expectedData + " not displayed to the user");
            // CRAFT_Report.LogInfo("Verify Search Result", "Cases Marked against"
            // +label+":"+expectedData+ " not displayed to the user", Status.FAIL);
        }
    }

    @When("^SeachCaseByMultipleNameandVerify \"([^\\\"]*)\"$")
    public void SeachCaseByMultipleNameandVerify(String CaseName) {
        Element.click(AllCasesPage.Clear_btn, "Clear");
        Element.enterText(AllCasesPage.input_Case_Name, "Case Name", CaseName);
        Element.enterText(AllCasesPage.input_Case_ID, "Case ID", "%C%");
        // Element.enterText(AllCasesPage.input_Assigned_To, "Assigned To",
        // CRAFT_DB.getData("CaseName"));
        Element.click(AllCasesPage.Serach_btn, "Search");
        Element.verifyText(AllCasesPage.table_Colum_Case_Name, "Verify Case ID", CaseName);

    }

    @When("^SearchCaseByAssignedTo \"([^\\\"]*)\"$")
    public void SearchCaseByAssignedTo(String CaseName) {
        Element.click(AllCasesPage.Clear_btn, "Clear");
        Element.enterText(AllCasesPage.input_Case_Name, "Case Name", CaseName);
        Element.enterText(AllCasesPage.input_Assigned_To, "Assigned To", CaseName);
        Element.click(AllCasesPage.Serach_btn, "Search");
        Element.verifyText(AllCasesPage.table_Colum_Case_Name, "Verify Case ID", CaseName);
    }

    @When("^SearchFiveYearOldCasesData$")
    public void SearchFiveYearOldCasesData() {
        Element.click(AllCasesPage.Clear_btn, "Clear");
        Element.enterText(AllCasesPage.input_Created_Between_From, "Creation From Date", Get.GetFiveYearOldDate());
        Element.click(AllCasesPage.Serach_btn, "Search");
    }

    @When("^SearchCaseByStatusAndDescription \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void SearchCaseByStatusAndDescription(String CreatedBetween, String CaseStatus) {

        Element.click(AllCasesPage.Clear_btn, "Clear");
        String CreatedDates = CreatedBetween;
        String date[] = CreatedDates.split("-");
        Element.enterText(AllCasesPage.input_Created_Between_From, "Created Between From Date", date[0]);
        Element.click(AllDisclosuresPage.plus_btn_SuppAttributes1, "SUPPLEMENTARY ATTRIBUTES plus button");
        Element.select(AllCasesPage.dropdown_Status, "Case Status", CaseStatus);
        Element.click(AllCasesPage.Serach_btn, "Search");

        // Element.click(AllCasesPage.Clear_btn, "Clear");
        /*
         * if (!Element.IsDisplayed(AllCasesPage.table_column_Description)) {
         * Element.click(AllCasesPage.button_Add_Remove_columns, "+/- Columns");
         * Element.click(AllCasesPage.button_Description, "Description");
         *
         * }
         */
        /*
         * String CreatedDates = CreatedBetween; String date[] =
         * CreatedDates.split("-");
         *
         * Element.enterText(AllCasesPage.input_Created_Between_From,
         * "Created Between From Date", date[0]);
         *
         *
         * if (Element.IsDisplayed(AllCasesPage.plusbutton_SupplementaryAttributes)) {
         * Element.click(AllCasesPage.plusbutton_SupplementaryAttributes,
         * "Supp Attributes expand icon"); }
         */

        // Element.enterText(AllCasesPage.input_Created_Between_To, "Created Between To
        // Date", date[1]);
        /* Element.select(AllCasesPage.dropdown_Status, "Case Status", CaseStatus); */
        // Element.enterText(AllCasesPage.input_Filter_Description,
        // "Description",CRAFT_DB.getData("Alert_Description"));
        /*
         * Element.click(AllCasesPage.Serach_btn, "Search");
         * Element.waitForProcessingPopup();
         * VerifySerachResultsInTable(AllCasesPage.table_column_Staus, CaseStatus,
         * "Case Status");
         */
    }
    /*
     * public void FilterCaseByStatusAndVerify() { List<WebElement>
     * alertTable=driver.findElements(By.xpath(
     * "//table[@id='EIM_ListCaseSearchResults_1_interactiveListTable']//tbody//tr")
     * ); int closedCount=0; System.out.println(alertTable.size()); for(int
     * i=1;i<=alertTable.size();i++) { String status=driver.findElement(By.xpath(
     * "//table[@id='EIM_ListCaseSearchResults_1_interactiveListTable']//tbody//tr["
     * +i+"]/td[contains(@class,'STATUS_RESOURCE_KEY')]")).getText();
     * System.out.println(status); if(status.contains("Closed")) {
     * closedCount=closedCount+1; } }
     *
     * JavascriptExecutor jse = (JavascriptExecutor)driver;
     * jse.executeScript("window.scrollBy(0,250)", ""); Element.click(By.xpath(
     * "//table[@id='EIM_ListCaseSearchResults_1_interactiveListTable']//thead/tr[1]/td[@id='EIM_ListCaseSearchResults_1_interactiveListTable_EIM_CaseStatusResourceKey_filterCell']//button"
     * ), "Cases Status Filter Box"); Actions actions = new Actions(driver);
     * WebElement closed=driver.findElement(By.
     * xpath("//table[@id='EIM_ListCaseSearchResults_1_interactiveListTable']//thead/tr[1]/td[@id='EIM_ListCaseSearchResults_1_interactiveListTable_EIM_CaseStatusResourceKey_filterCell']//ul//li[@class='ui-menu-item' and a='Closed']/a[text()='Closed']"
     * )); actions.moveToElement(closed).build().perform(); closed.click(); int
     * actual_closedCount=0; for(int i=1;i<=closedCount;i++) { String
     * status=driver.findElement(By.xpath(
     * "//table[@id='EIM_ListCaseSearchResults_1_interactiveListTable']//tbody//tr["
     * +i+"]/td[contains(@class,'STATUS_RESOURCE_KEY')]")).getText();
     * if(status.contains("Closed")) { actual_closedCount=actual_closedCount+1; } }
     * if(closedCount==actual_closedCount) { CRAFT_Report.LogInfo("Verify Filter",
     * "Filter verified for status column and it is correct.Expected Count is:"
     * +closedCount +" Actual Count after filter:"+actual_closedCount, Status.PASS);
     *
     * } else { CRAFT_Report.LogInfo("Verify Filter",
     * "Filter verified for status column and it is not correct.Expected Count is:"
     * +closedCount +" Actual Count after filter:"+actual_closedCount, Status.FAIL);
     *
     * }
     *
     *
     * }
     */

    @When("^FilterCaseByCaseStatus \"([^\\\"]*)\"$")
    public void FilterCaseByCaseStatus(String CaseStatus) {
        Element.enterText(AllCasesPage.input_Filter_CaseStatus, "Case Status in Filter Box", CaseStatus);
        driver.findElement(AllCasesPage.input_Filter_CaseStatus).sendKeys(Keys.ENTER);
        Element.waitFor(2000);
        VerifySerachResultsInTable(AllCasesPage.table_column_Staus, CaseStatus, "Case Staus");
    }

    @When("^AddNoteAndVerify \"([^\\\"]*)\"$")
    public void AddNoteAndVerify(String AddNoteText) throws InterruptedException {

        Element.scrolldown();
        Element.click(AllCasesPage.table_colum_Case_ID, "Case ID");

        Element.click(AllCasesPage.link_addNote, "Add Note");
        long currTime = System.currentTimeMillis();
        Element.enterText(AllCasesPage.textarea_Comment_Text, "notes", AddNoteText + " " + currTime);
        Element.click(AllCasesPage.btn_addNote_Save_button, "Save Button");
        Element.scrolldown();
        Element.verifyText(AllCasesPage.label_first_row_Note, "Verify Added Note", AddNoteText + " " + currTime);
    }

    @When("^AddNoteAndVerifySpellChecker$")
    public void AddNoteAndVerifySpellChecker() throws InterruptedException {
        Element.click(AllCasesPage.table_colum_Case_ID, "Case Name");

        Element.click(AllCasesPage.link_addNote, "Add Note");

        Element.enterText(AllCasesPage.textarea_Comment_Text, "notes", "testt");
        String winHandleBefore = driver.getWindowHandle();
        Element.click(AllCasesPage.btn_addNote_Spell_Check, "Spell Check Button");
        Thread.sleep(5000);
        // Store the current window handle

        // Perform the operation that opens new window
        System.out.println(winHandleBefore);
        // Switch to new window opened
        for (String winHandle : driver.getWindowHandles()) {
            driver.switchTo().window(winHandle);
            System.out.println(winHandle);
        }

        // Perform the actions on new window
        Element.click(AllCasesPage.btn_addNote_ChangeAll, "Change All Button");
        // Close the new window, if that window no more required
        // driver.close();
        driver.switchTo().alert().accept();
        // Switch back to original browser (first window)
        driver.switchTo().window(winHandleBefore);
        // System.out.println(driver.findElement(By.name("COMMENT_TEXT")).getAttribute("value"));
        Element.verifyTextareaText(AllCasesPage.textarea_Comment_Text, "Verify Added Note", "test");
        Element.click(AllCasesPage.btn_addNote_Save_button, "Save Button");
        // Element.click(AllCasesPage.btn_addNote_Close, "Close");
    }

    @When("^TestUpload$")
    public void TestUpload() throws AWTException, InterruptedException, ClientProtocolException, IOException {
        Element.click(By.linkText("C170901008"), "Link");
        Actions a = new Actions(driver);
        WebElement content = driver
                .findElement(By.id("EIM_ViewAssembleCaseInformationCaseDetailsEIM_btnContent4_dd_icon"));
        a.moveToElement(content)
                .moveToElement(driver.findElement(
                        By.id("EIM_ViewAssembleCaseInformationCaseDetailsEIM_btnContent_AttachedFilesEIM_btnContent1")))
                .click().build().perform();
        // Element.click(By.linkText("TestFile"), "file name");
        String link = driver.findElement(By.linkText("TestFile")).getAttribute("href");
        System.out.println(link);
        HttpClient httpclient = HttpClientBuilder.create().build();
        HttpHead request = new HttpHead(link);
        HttpResponse response = httpclient.execute(request);
        System.out.println("Request:" + request);
        System.out.println("response:" + response);
        String Contenttype = response.getFirstHeader("Content-Type").getValue();
        int contentlenth = Integer.parseInt(response.getFirstHeader("Content-Length").getValue());
        System.out.println("Contenttype" + Contenttype);
        System.out.println("contentlenth" + contentlenth);
        // Thread.sleep(5000);
        Robot object = new Robot();

        object.keyRelease(KeyEvent.VK_ENTER);
    }

    @Then("^LinkCustomerToCase \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void LinkCustomerToCase(String CustomerID, String SuccessMessage) throws InterruptedException {
        Element.verifyText(AllCasesPage.link_Assemble_and_Case_Info, "Assemble and View Case Information",
                "Assemble and View Case Information");
        Element.javaScriptClick(AllCasesPage.imgbutton_Subjects_Dropdown, "Subjects"); // added by BAE
        Element.click(AllCasesPage.listdropdown_Customers, "Customers");
        if (Constants.CurrentUserRole.equals("InvestigatorL1UK") || Constants.CurrentUserRole.equals("InvestigatorL2UK")
                || Constants.CurrentUserRole.equals("SupervisorUK")
                || Constants.CurrentUserRole.equals("FrontLineManagerUK") || Constants.CurrentUserRole.equals("")
                || Constants.CurrentUserRole.equals("ConsentL2") || Constants.CurrentUserRole.equals("CBL1")
                || Constants.CurrentUserRole.equals("CBL2")) {
            Element.click(AllCasesPage.imgbutton_Link_Customer_To_Case, "Link Customer To Case");
            Element.enterText(CustomersPage.input_Customer_ID, "Customer ID", CustomerID);
            Element.click(CustomersPage.button_search, "Search");

            String text = Element.getText(CustomersPage.tablecell_select_Customer);
            Element.click(CustomersPage.tablecell_select_Customer, "Customer Name");
            if (Constants.MainSubject.equals("")) {

                if (text.contains("Select")) {
                    Constants.MainSubject = text.split(":")[1].trim();

                } else {
                    Constants.MainSubject = text.trim();
                }
            }
            System.out.print(Constants.MainSubject);
            Element.verifyTextContains(AllCasesPage.label_Success_Message, "Success Message", SuccessMessage);
        } else {
            if (!Element.IsDisplayed(AllCasesPage.imgbutton_Link_Customer_To_Case)) {
                Allure.step("link icon is not shown");
                // CRAFT_Report.LogInfo("Verify the link icon", "link icon is not shown
                // for"+Constants.CurrentUserRole, Status.PASS);
            } else {

                fail("link icon is shown");
                // CRAFT_Report.LogInfo("Verify the link icon", "link icon is shown for
                // "+Constants.CurrentUserRole, Status.FAIL);
            }
        }
    }

    @Then("^LinkCustomerToCase Other User$")
    public void LinkCustomerToCase_Other_User() throws InterruptedException {
        Element.verifyText(AllCasesPage.link_Assemble_and_Case_Info, "Assemble and View Case Information",
                "Assemble and View Case Information");
        // Element.click(AllCasesPage.imgbutton_Subjects_Dropdown , "Subjects");
        Element.click(AllCasesPage.imgbutton_Subjects_Dropdown, "Subjects");
        Element.click(AllCasesPage.listdropdown_Customers, "Customers");

        {
            if (!Element.IsDisplayed(AllCasesPage.imgbutton_Link_Customer_To_Case)) {
                Allure.step("link icon is not shown");
                // CRAFT_Report.LogInfo("Verify the link icon", "link icon is not shown
                // for"+Constants.CurrentUserRole, Status.PASS);
            } else {

                fail("link icon is shown");
                // CRAFT_Report.LogInfo("Verify the link icon", "link icon is shown for
                // "+Constants.CurrentUserRole, Status.FAIL);
            }
        }
    }

    @Then("^UnLinkCustomerFromCase$")
    public void UnLinkCustomerFromCase() throws InterruptedException {
        Element.verifyText(AllCasesPage.link_Assemble_and_Case_Info, "Assemble and View Case Information",
                "Assemble and View Case Information");
        Element.click(AllCasesPage.imgbutton_Subjects_Dropdown, "Subjects");
        // Element.click(AllCasesPage.listdropdown_Customers, "Customers");

        if (Element.IsDisplayed(AllAlertsPage.table_row_Record_NotFound)) {
            LinkCustomerToCase("CUST-CT-10101001", "CFG-20009 - Workflow action completed."); // parameter modified by
                                                                                                // BAE
        }

        List<WebElement> customerlist = Element.GetListOfAllElements(AllAlertsPage.tabel_cell_customer_ID);
        for (int i = 0; i < customerlist.size(); i++) {
            List<WebElement> customerlists = Element.GetListOfAllElements(AllCasesPage.table_cell_customer_Unlink);
            Element.javaScriptClickWebElement(customerlists.get(0), "Unlink customer from the case");
            Element.waitFor(6000);
        }

        if (Element.IsDisplayed(AllAlertsPage.table_row_Record_NotFound)) {
            Allure.step("All  customer unlinked from the case");

        } else {
            fail("All  customer not unlinked from the case");

        }
    }

    @Then("^LinkEmployeeToCase \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void LinkEmployeeToCase(String EmployeeID, String SuccessMessage) throws InterruptedException {
        Element.verifyText(AllCasesPage.link_Assemble_and_Case_Info, "Assemble and View Case Information",
                "Assemble and View Case Information");
        // Element.click(AllCasesPage.imgbutton_Subjects_Dropdown, "Subjects");
        // //commented by BAE
        Element.javaScriptClick(AllCasesPage.imgbutton_Subjects_Dropdown, "Subjects"); // added by BAE
        Element.click(AllCasesPage.listdropdown_Employess, "Employees");
        if (Constants.CurrentUserRole.equals("InvestigatorL1UK") || Constants.CurrentUserRole.equals("InvestigatorL2UK")
                || Constants.CurrentUserRole.equals("SupervisorUK")
                || Constants.CurrentUserRole.equals("FrontLineManagerUK") || Constants.CurrentUserRole.equals("")) {
            Element.click(AllCasesPage.imgbutton_Link_Employees_To_Case, "Employees");
            Element.click(EmployeesPage.button_Clear, "Clear");
            Element.enterText(EmployeesPage.input_Employee_Id, "Employee ID", EmployeeID);
            Element.click(EmployeesPage.button_search, "Search");
            Element.click(EmployeesPage.table_Select_Employee, "Employee Name");
            Element.verifyTextContains(AllCasesPage.label_Success_Message, "Suucess Message", SuccessMessage); // uncommented
                                                                                                                // by
                                                                                                                // BAE
        } else {
            if (!Element.IsDisplayed(AllCasesPage.imgbutton_Link_Employees_To_Case)) {
                Allure.step("Link icon is disabled/not shown");
                // CRAFT_Report.LogInfo("Verify the Link icon", "Link icon is disabled/not shown
                // for "+Constants.CurrentUserRole, Status.PASS);
            } else {

                fail("Link icon is shown");
                // CRAFT_Report.LogInfo("Verify the Link icon", "Link icon is shown for
                // "+Constants.CurrentUserRole, Status.FAIL);
            }
        }
    }

    @Then("^LinkEmployeeToCase Other User$")
    public void LinkEmployeeToCase_Other_User() throws InterruptedException {

        {
            if (!Element.IsDisplayed(AllCasesPage.imgbutton_Link_Employees_To_Case)) {
                Allure.step("Link icon is disabled/not shown");
                // CRAFT_Report.LogInfo("Verify the Link icon", "Link icon is disabled/not shown
                // for "+Constants.CurrentUserRole, Status.PASS);
            } else {

                fail("Link icon is shown");
                // CRAFT_Report.LogInfo("Verify the Link icon", "Link icon is shown for
                // "+Constants.CurrentUserRole, Status.FAIL);
            }
        }
    }

    @Then("^UnLinkEmployeeFromCase$")
    public void UnLinkEmployeeFromCase() throws InterruptedException {
        Element.verifyText(AllCasesPage.link_Assemble_and_Case_Info, "Assemble and View Case Information",
                "Assemble and View Case Information");
        // Element.click(AllCasesPage.imgbutton_Subjects_Dropdown , "Subjects");
        // Element.click(AllCasesPage.imgbutton_Subjects_Dropdown, "Subjects");
        // //commented by BAE
        Element.javaScriptClick(AllCasesPage.imgbutton_Subjects_Dropdown, "Subjects"); // added by BAE
        Element.click(AllCasesPage.listdropdown_Employess, "Employees");
        Element.waitForProcessingPopup();
        if (Constants.CurrentUserRole.equals("InvestigatorL1UK") || Constants.CurrentUserRole.equals("InvestigatorL2UK")
                || Constants.CurrentUserRole.equals("SupervisorUK")
                || Constants.CurrentUserRole.equals("FrontLineManagerUK") || Constants.CurrentUserRole.equals("")) {

            List<WebElement> customerlist = Element.GetListOfAllElements(AllAlertsPage.tabel_cell_employee_ID);
            for (int i = 0; i < customerlist.size(); i++) {
                List<WebElement> customerlists = Element.GetListOfAllElements(AllCasesPage.table_cell_Employee_Unlink);
                Element.javaScriptClickWebElement(customerlists.get(0), "Unlink employee from the case");
                Element.waitFor(6000);
            }

            if (Element.IsDisplayed(AllAlertsPage.table_row_Record_NotFound)) {
                Allure.step("All  employee unlinked from the case");
                // CRAFT_Report.LogInfo("Validate Unlinking employee from the case", "All
                // employee unlinked from the case", Status.PASS);
            } else {

                fail("All  employee not unlinked from the case");
                // CRAFT_Report.LogInfo("Validate Unlinking employee from the case", "All
                // employee not unlinked from the case", Status.FAIL);
            }
        } else {
            if (Element.IsDisplayed(AllCasesPage.table_cell_Employee_Unlink_disabled)) {
                Allure.step("UnLink icon is disabled/not shown");
                // CRAFT_Report.LogInfo("Verify the UnLink icon", "UnLink icon is disabled/not
                // shown for "+Constants.CurrentUserRole, Status.PASS);
            } else {
                fail("UnLink icon is not disabled");
                // CRAFT_Report.LogInfo("Verify the UnLink icon", "UnLink icon is not disabled
                // for "+Constants.CurrentUserRole, Status.FAIL);
            }
        }
    }

    @Then("^UnLinkEmployeeFromCase Other User$")
    public void UnLinkEmployeeFromCase_Other_User() throws InterruptedException {

        Element.verifyText(AllCasesPage.link_Assemble_and_Case_Info, "Assemble and View Case Information",
                "Assemble and View Case Information");
        // Element.click(AllCasesPage.imgbutton_Subjects_Dropdown , "Subjects");
        // below lines commented by BAE
        /*
         * Element.click(AllCasesPage.imgbutton_Subjects_Dropdown, "Subjects");
         * Element.click(AllCasesPage.listdropdown_Employess, "Employees");
         */
        Element.javaScriptClick(AllCasesPage.imgbutton_Subjects_Dropdown, "Subjects"); // added by BAE
        Element.javaScriptClick(AllCasesPage.listdropdown_Employess, "Employees"); // added by BAE
        Element.waitForProcessingPopup();

        {
            if (!Element.IsDisplayed(AllCasesPage.table_cell_Employee_Unlink_disabled)) {
                Allure.step("UnLink icon is disabled/not shown");
                // CRAFT_Report.LogInfo("Verify the UnLink icon", "UnLink icon is disabled/not
                // shown for "+Constants.CurrentUserRole, Status.PASS);
            } else {
                fail("UnLink icon is not disabled");
                // CRAFT_Report.LogInfo("Verify the UnLink icon", "UnLink icon is not disabled
                // for "+Constants.CurrentUserRole, Status.FAIL);
            }
        }
    }

    @Then("^AddAssociatedPartyToCase \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void AddAssociatedPartyToCase(String AssociatedPartyFirstName, String AssociatedPartyLastName)
            throws InterruptedException {
        if (Constants.CurrentUserRole.equals("InvestigatorL1UK") || Constants.CurrentUserRole.equals("InvestigatorL2UK")
                || Constants.CurrentUserRole.equals("SupervisorUK")
                || Constants.CurrentUserRole.equals("FrontLineManagerUK") || Constants.CurrentUserRole.equals("")) {
            Element.verifyText(AllCasesPage.link_Assemble_and_Case_Info, "Assemble and View Case Information",
                    "Assemble and View Case Information");
            // Element.click(AllCasesPage.imgbutton_Subjects_Dropdown , "Subjects");
            // Element.click(AllCasesPage.imgbutton_Subjects_Dropdown, "Subjects");
            // //commented by BAE
            Element.javaScriptClick(AllCasesPage.imgbutton_Subjects_Dropdown, "Subjects"); // added by BAE
            Element.click(AllCasesPage.listdropdown_AssociatedParties, "Other Associated Parties");

            WebElement we = driver.findElement(AssociatedPartiesPage.button_Create_New_AssociatedPArty1);
            String mouseOverScript = "if(document.createEvent){var evObj = document.createEvent('MouseEvents');evObj.initEvent('mouseover',true, false); arguments[0].dispatchEvent(evObj);} else if(document.createEventObject) { arguments[0].fireEvent('onmouseover');}";
            ((JavascriptExecutor) driver).executeScript(mouseOverScript, we);

            WebElement we1 = driver.findElement(AssociatedPartiesPage.option_Personal_Associated_Party);
            ((JavascriptExecutor) driver).executeScript(mouseOverScript, we1);
            ((JavascriptExecutor) driver).executeScript("arguments[0].click();", we1);

            AssociatedPartiesComponents a = new AssociatedPartiesComponents();
            a.CreatePersonalAssociatedParty("Mr", "Yosuva", "", "Arulanthu", "", "Male", "Other", "SW Developer",
                    "India", "United Kingdom", "", "07/03/1993");
            if (!AssociatedPartyFirstName.equals("")) {
                Constants.AssociatedPartyName = AssociatedPartyFirstName + " " + AssociatedPartyLastName;
            }
            Element.enterText(AllAlertsPage.input_AssociatedPartyName_filterBox, "Associated Party Name",
                    Constants.AssociatedPartyName); // added by BAE
            while (Element.IsDisplayed(AllAlertsPage.popup_processing)) { // added by BAE
                Element.waitFor(1000); // added by BAE
            }
            Element.verifyText(AllCasesPage.table_cell_AssociatedPartyName, "Name", Constants.AssociatedPartyName);
        } else {
            if (!Element.IsDisplayed(AssociatedPartiesPage.button_Create_New_AssociatedPArty)) {
                Allure.step("Add Associated party button is not shown or disabled");
                // CRAFT_Report.LogInfo("Verify the Add Associated party button", "Add
                // Associated party button is not shown or disabled for
                // "+Constants.CurrentUserRole, Status.PASS);
            } else {

                fail("Add Associated party button is shown or enabled");
                // CRAFT_Report.LogInfo("Verify the Add Associated party button", "Add
                // Associated party button is shown or enabled for "+Constants.CurrentUserRole,
                // Status.FAIL);
            }
        }
    }

    @Then("^AddAssociatedPartyToCase Other User$")
    public void AddAssociatedPartyToCase_other_User() throws InterruptedException {

        {
            if (!Element.IsDisplayed(AssociatedPartiesPage.button_Create_New_AssociatedPArty)) {
                Allure.step("Add Associated party button is not shown or disabled");
                // CRAFT_Report.LogInfo("Verify the Add Associated party button", "Add
                // Associated party button is not shown or disabled for
                // "+Constants.CurrentUserRole, Status.PASS);
            } else {

                fail("Add Associated party button is shown or enabled");
                // CRAFT_Report.LogInfo("Verify the Add Associated party button", "Add
                // Associated party button is shown or enabled for "+Constants.CurrentUserRole,
                // Status.FAIL);
            }
        }
    }

//Below method is modified by BAE for testdata
    @When("^LinkAssociatedPartyToCase \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void LinkAssociatedPartyToCase(String AssociatedPartyFirstName, String AssociatedPartyLastName,
            String SuccessMessage) throws InterruptedException, IOException, ParseException, Throwable {
        // String associatedPartyName = AssociatedPartyFirstName + " " +
        // AssociatedPartyLastName;
        Element.verifyText(AllCasesPage.link_Assemble_and_Case_Info, "Assemble and View Case Information",
                "Assemble and View Case Information");
        // Element.click(AllCasesPage.imgbutton_Subjects_Dropdown , "Subjects");
        // Element.click(AllCasesPage.imgbutton_Subjects_Dropdown, "Subjects");
        Element.javaScriptClick(AllCasesPage.imgbutton_Subjects_Dropdown, "Subjects");
        Element.click(AllCasesPage.listdropdown_AssociatedParties, "Other Associated Parties");
        Element.click(AllCasesPage.imgbutton_Link_AssociatedParty_To_Case, "Link Associated Party");
        Element.click(AssociatedPartiesPage.button_Clear, "Clear");
        if (!AssociatedPartyFirstName.equals("") && !AssociatedPartyLastName.equals("")) {
            String associatedPartyName = AssociatedPartyFirstName + " " + AssociatedPartyLastName;
            Element.enterText(AssociatedPartiesPage.input_Associated_PartyName, "Associated Party Name",
                    associatedPartyName);
        } else {
            Constants.AP_Details = true;
            JsonHandling.readJSON();
            String associatedPartyName = Constants.getAssociatedPartyFirstName() + " "
                    + Constants.getAssociatedPartyLastName();
            Element.enterText(AssociatedPartiesPage.input_Associated_PartyName, "Associated Party Name",
                    associatedPartyName);
        }
        Element.click(AssociatedPartiesPage.button_Search, "Search");
        Element.click(AssociatedPartiesPage.table_cell_Name, "Associated_PartyName");
        Element.verifyText(AllCasesPage.label_Success_Message, "Success Message", SuccessMessage);
    }

    @Then("^UnLinkAssociatedPartyFromCase$")
    public void UnLinkAssociatedPartyFromCase() throws InterruptedException, IOException, ParseException, Throwable {
        Element.verifyText(AllCasesPage.link_Assemble_and_Case_Info, "Assemble and View Case Information",
                "Assemble and View Case Information");
        // Element.click(AllCasesPage.imgbutton_Subjects_Dropdown , "Subjects");
        Element.click(AllCasesPage.imgbutton_Subjects_Dropdown, "Subjects");
        Element.click(AllCasesPage.listdropdown_AssociatedParties, "Other Associated Parties");
        Element.waitForProcessingPopup();
        if (!Element.IsDisplayed(AllAlertsPage.tabel_cell_AssociatedParty_Name)) {
            LinkAssociatedPartyToCase("TestAuto", "AP4", "CFG-20009 - Workflow action completed."); // parameter
                                                                                                    // modified by BAE

        }

        List<WebElement> customerlist = Element.GetListOfAllElements(AllAlertsPage.tabel_cell_AssociatedParty_Name);
        for (int i = 0; i < customerlist.size(); i++) {
            List<WebElement> customerlists = Element
                    .GetListOfAllElements(AllCasesPage.table_cell_AssociatedParty_Unlink);
            Element.waitFor(5000);
            Element.javaScriptClickWebElement(customerlists.get(0), "Unlink Associated Party from Case");

            Element.waitFor(11000);

        }
        Element.waitForProcessingPopup();
        if (Element.IsDisplayed(AllAlertsPage.table_row_Record_NotFound)) {
            Allure.step("All  Associated Party unlinked from the case");
            // CRAFT_Report.LogInfo("Validate Unlinking Associated Party from the case",
            // "All Associated Party unlinked from the case", Status.PASS);
        } else {

            fail("All  Associated Party not unlinked from the case");
            // CRAFT_Report.LogInfo("Validate Unlinking Associated Party from the case",
            // "All Associated Party not unlinked from the case", Status.FAIL);
        }
    }

    @Then("^LinkAccountsToCase \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void LinkAccountsToCase(String AccountNumber, String SuccessMessage) throws InterruptedException {
        // Element.click(AllCasesPage.imgbutton_Entities_Dropdown, "Entities");
        // //commented by BAE
        Element.javaScriptClick(AllCasesPage.imgbutton_Entities_Dropdown, "Entities"); // added by BAE
        Element.click(AllCasesPage.listdropdown_Accounts, "Accounts form Entities list");
        Element.verifyText(AllCasesPage.link_Assemble_and_Case_Info, "Assemble and View Case Information",
                "Assemble and View Case Information");

        if (Constants.CurrentUserRole.equals("InvestigatorL1UK") || Constants.CurrentUserRole.equals("InvestigatorL2UK")
                || Constants.CurrentUserRole.equals("SupervisorUK")
                || Constants.CurrentUserRole.equals("FrontLineManagerUK") || Constants.CurrentUserRole.equals("")) {
            Element.click(AllCasesPage.imgbutton_Link_AccountToCase, "Link Account to the case");
            Element.enterText(AccountsPage.input_Account_Number, "Account Number", AccountNumber);
            Element.click(AccountsPage.button_Search, "Search");
            Element.click(AccountsPage.table_cell_AccountID, "Account Number");
            Element.verifyText(AllCasesPage.label_Success_Message, "Success Message", SuccessMessage);
        } else {
            if (!Element.IsDisplayed(AllCasesPage.imgbutton_Link_AccountToCase)) {
                Allure.step("Link icon is not shown");
                // CRAFT_Report.LogInfo("Verify the Link icon", "Link icon is not shown for
                // "+Constants.CurrentUserRole, Status.PASS);
            } else {
                fail("Link icon is shown");
                // CRAFT_Report.LogInfo("Verify the Link icon", "Link icon is shown for
                // "+Constants.CurrentUserRole, Status.FAIL);
            }
        } // updated by Muthu Bae
        String text = Element.getText(By.xpath("//td[@class=' CUSTOMER_NAME']//a"));
        if (Constants.MainSubject.equals("")) {
            System.out.println(text);
            if (text.contains("Select")) {
                Constants.MainSubject = text.split(":")[1];
                System.out.println(Constants.MainSubject);

            } else {
                Constants.MainSubject = text;
            }
        }
    }

    @Then("^LinkAccountsToCase Other User$")
    public void LinkAccountsToCase_Other_User() throws InterruptedException {
        Element.click(AllCasesPage.imgbutton_Entities_Dropdown, "Entities");
        Element.click(AllCasesPage.listdropdown_Accounts, "Accounts form Entities list");
        Element.verifyText(AllCasesPage.link_Assemble_and_Case_Info, "Assemble and View Case Information",
                "Assemble and View Case Information");

        {
            if (!Element.IsDisplayed(AllCasesPage.imgbutton_Link_AccountToCase)) {
                Allure.step("Link icon is not shown");
                // CRAFT_Report.LogInfo("Verify the Link icon", "Link icon is not shown for
                // "+Constants.CurrentUserRole, Status.PASS);
            } else {
                fail("Link icon is shown");
                // CRAFT_Report.LogInfo("Verify the Link icon", "Link icon is shown for
                // "+Constants.CurrentUserRole, Status.FAIL);
            }
        }
    }

    @Then("^ChangeRelationshipTypeOfCustomer$")
    public void ChangeRelationshipTypeOfCustomer() throws InterruptedException {
        // Element.click(AllCasesPage.imgbutton_Subjects_Dropdown, "Subject Tab");
        // //commented by BAE
        Element.javaScriptClick(AllCasesPage.imgbutton_Subjects_Dropdown, "Subject Tab"); // added by BAE
        // Element.click(AllCasesPage.listdropdown_Customers, "Customers");
        Element.click(AllCasesPage.table_cell_LinkedAs, "Linked As Column bubble");
        if (Constants.CurrentUserRole.equals("InvestigatorL1UK") || Constants.CurrentUserRole.equals("InvestigatorL2UK")
                || Constants.CurrentUserRole.equals("SupervisorUK")
                || Constants.CurrentUserRole.equals("FrontLineManagerUK") || Constants.CurrentUserRole.equals("")) {
            Element.select(AllCasesPage.dropdown_Linked_As, "Linked As", "Main Subject");
            Element.click(AllCasesPage.btn_LinkedAs_Save_button, "Save");
            String status = Element.getText(AllCasesPage.table_cell_LinkedAs_Value);
            if (status.equals("Main Subject")) {
                Allure.step("Status value matches with the expected value Witness");
                // CRAFT_Report.LogInfo("Verify the status", "Status value matches with the
                // expected value Witness", Status.PASS);
            } else {
                fail("Status value is not same as  expected value Witness");
                // CRAFT_Report.LogInfo("Verify the status", "Status value is not same as
                // expected value Witness", Status.FAIL);
            }
        } else {
            if (!Element.IsDisplayed(AllCasesPage.btn_LinkedAs_Save_button)) {
                Allure.step("Save button is not shown or disabled");
                // CRAFT_Report.LogInfo("Verify the Save button", "Save button is not shown or
                // disabled for "+Constants.CurrentUserRole, Status.PASS);
            } else {
                fail("Save button is shown or enabled");
                // CRAFT_Report.LogInfo("Verify the Save button", "Save button is shown or
                // enabled for "+Constants.CurrentUserRole, Status.FAIL);
            }
        }

    }

    @Then("^ChangeRelationshipTypeOfCustomer Other User$")
    public void ChangeRelationshipTypeOfCustomer_Other_User() throws InterruptedException {
        Element.click(AllCasesPage.imgbutton_Subjects_Dropdown, "Subject Tab");
        Element.click(AllCasesPage.listdropdown_Customers, "Customers");
        Element.click(AllCasesPage.table_cell_LinkedAs, "Linked As Column bubble");

        {
            if (!Element.IsDisplayed(AllCasesPage.btn_LinkedAs_Save_button)) {
                Allure.step("Save button is not shown or disabled");
                // CRAFT_Report.LogInfo("Verify the Save button", "Save button is not shown or
                // disabled for "+Constants.CurrentUserRole, Status.PASS);
            } else {
                fail("Save button is shown or enabled");
                // CRAFT_Report.LogInfo("Verify the Save button", "Save button is shown or
                // enabled for "+Constants.CurrentUserRole, Status.FAIL);
            }
        }

    }

    @Then("^ChangeRelationshipTypeOfAssociatedParty$")
    public void ChangeRelationshipTypeOfAssociatedParty() throws InterruptedException {
        Element.click(AllCasesPage.imgbutton_Subjects_Dropdown, "Subjects");
        Element.click(AllCasesPage.listdropdown_AssociatedParties, "Other Associated Parties");

        Element.click(AllCasesPage.table_cell_LinkedAs, "Linked As Column bubble");
        if (Constants.CurrentUserRole.equals("InvestigatorL1UK") || Constants.CurrentUserRole.equals("InvestigatorL2UK")
                || Constants.CurrentUserRole.equals("SupervisorUK")
                || Constants.CurrentUserRole.equals("FrontLineManagerUK") || Constants.CurrentUserRole.equals("")) {
            Element.select(AllCasesPage.dropdown_Linked_As, "Linked As", "Main Subject");
            Element.click(AllCasesPage.btn_LinkedAs_Save_button, "Save");
            String status = Element.getText(AllCasesPage.table_cell_LinkedAs_Value);
            if (status.contains("Main Subject")) {
                Allure.step("Status value matches with the expected value Witness");
                // CRAFT_Report.LogInfo("Verify the status", "Status value matches with the
                // expected value Witness", Status.PASS);
            } else {
                fail("Status value is not same as  expected value Witness");
                // CRAFT_Report.LogInfo("Verify the status", "Status value is not same as
                // expected value Witness", Status.FAIL);
            }
        } else {
            if (Element.IsDisplayed(AllCasesPage.btn_LinkedAs_Save_button_Disabled)) {
                Allure.step("Save button is not shown or disabled");
                // CRAFT_Report.LogInfo("Verify the Save button", "Save button is not shown or
                // disabled for "+Constants.CurrentUserRole, Status.PASS);
            } else {
                fail("Save button is shown or enabled");
                // CRAFT_Report.LogInfo("Verify the Save button", "Save button is shown or
                // enabled for "+Constants.CurrentUserRole, Status.FAIL);
            }
        }

    }

    @Then("^ChangeRelationshipTypeOfAssociatedParty Other User$")
    public void ChangeRelationshipTypeOfAssociatedParty_Other_User() throws InterruptedException {
        Element.click(AllCasesPage.imgbutton_Subjects_Dropdown, "Subjects");
        Element.click(AllCasesPage.listdropdown_AssociatedParties, "Other Associated Parties");

        Element.click(AllCasesPage.table_cell_LinkedAs, "Linked As Column bubble");

        {
            if (!Element.IsDisplayed(AllCasesPage.btn_LinkedAs_Save_button_Disabled)) {
                Allure.step("Save button is not shown or disabled");
                // CRAFT_Report.LogInfo("Verify the Save button", "Save button is not shown or
                // disabled for "+Constants.CurrentUserRole, Status.PASS);
            } else {
                fail("Save button is shown or enabled");
                // CRAFT_Report.LogInfo("Verify the Save button", "Save button is shown or
                // enabled for "+Constants.CurrentUserRole, Status.FAIL);
            }
        }

    }

    @Then("^ChangeRelationshipTypeOfEmployee$")
    public void ChangeRelationshipTypeOfEmployee() throws InterruptedException {
        // Element.click(AllCasesPage.imgbutton_Subjects_Dropdown, "Subjects");
        // //commented by BAE
        Element.javaScriptClick(AllCasesPage.imgbutton_Subjects_Dropdown, "Subjects"); // added by BAE
        Element.click(AllCasesPage.listdropdown_Employess, "Employees");
        Element.click(AllCasesPage.table_cell_LinkedAs, "Linked As Column bubble");
        if (Constants.CurrentUserRole.equals("InvestigatorL1UK") || Constants.CurrentUserRole.equals("InvestigatorL2UK")
                || Constants.CurrentUserRole.equals("SupervisorUK")
                || Constants.CurrentUserRole.equals("FrontLineManagerUK") || Constants.CurrentUserRole.equals("")) {
            Element.select(AllCasesPage.dropdown_Linked_As, "Linked As", "Main Subject");
            Element.click(AllCasesPage.btn_LinkedAs_Save_button, "Save");
            String status = Element.getText(AllCasesPage.table_cell_LinkedAs_Value);
            if (status.equals("Main Subject")) {
                Allure.step("Status value matches with the expected value Witness");
                // CRAFT_Report.LogInfo("Verify the status", "Status value matches with the
                // expected value Witness", Status.PASS);
            } else {
                fail("Status value is not same as  expected value Witness");
                // CRAFT_Report.LogInfo("Verify the status", "Status value is not same as
                // expected value Witness", Status.FAIL);
            }
        } else {
            if (!Element.IsDisplayed(AllCasesPage.btn_LinkedAs_Save_button)) {
                Allure.step("Save button is not shown or disabled");
                // CRAFT_Report.LogInfo("Verify the Save button", "Save button is not shown or
                // disabled for "+Constants.CurrentUserRole, Status.PASS);
            } else {
                fail("Save button is shown or enabled");
                // CRAFT_Report.LogInfo("Verify the Save button", "Save button is shown or
                // enabled for "+Constants.CurrentUserRole, Status.FAIL);
            }
        }

    }

    @Then("^ChangeRelationshipTypeOfEmployee Other User$")
    public void ChangeRelationshipTypeOfEmployee_Other_User() throws InterruptedException {
        Element.click(AllCasesPage.imgbutton_Subjects_Dropdown, "Subjects");
        Element.click(AllCasesPage.listdropdown_Employess, "Employees");
        Element.click(AllCasesPage.table_cell_LinkedAs, "Linked As Column bubble");

        {
            if (!Element.IsDisplayed(AllCasesPage.btn_LinkedAs_Save_button)) {
                Allure.step("Save button is not shown or disabled");
                // CRAFT_Report.LogInfo("Verify the Save button", "Save button is not shown or
                // disabled for "+Constants.CurrentUserRole, Status.PASS);
            } else {
                fail("Save button is shown or enabled");
                // CRAFT_Report.LogInfo("Verify the Save button", "Save button is shown or
                // enabled for "+Constants.CurrentUserRole, Status.FAIL);
            }
        }

    }

    @Then("^UnLinkAccountsFromCase$")
    public void UnLinkAccountsFromCase() throws InterruptedException {
        Element.verifyText(AllCasesPage.link_Assemble_and_Case_Info, "Assemble and View Case Information",
                "Assemble and View Case Information");
//		Element.click(AllCasesPage.imgbutton_Entities_Dropdown, "Entities"); //commented by BAE
        Element.javaScriptClick(AllCasesPage.imgbutton_Entities_Dropdown, "Entities"); // added by BAE
        Element.click(AllCasesPage.listdropdown_Accounts, "Accounts");

        if (Element.IsDisplayed(AllAlertsPage.table_row_Record_NotFound)) {
            LinkAccountsToCase("ACC-AT-10101005", "CFG-20009 - Workflow action completed."); // parameter modified by
                                                                                                // BAE
        }

        List<WebElement> customerlist = Element.GetListOfAllElements(AllCasesPage.table_cell_account_Unlink);
        for (int i = 0; i < customerlist.size(); i++) {
            Element.javaScriptClickWebElement(driver.findElement(By.xpath("//img[@alt='Unlink Account from Case']")),
                    "Unlink account from the case");
            Element.waitFor(6000);

        }

        if (Element.IsDisplayed(AllAlertsPage.table_row_Record_NotFound)) {
            Allure.step("All  accounts unlinked from the case");
            // CRAFT_Report.LogInfo("Validate Unlinking account from the case", "All
            // accounts unlinked from the case", Status.PASS);
        } else

        {
            fail("All  accounts not unlinked from the case");
            // CRAFT_Report.LogInfo("Validate Unlinking account from the case", "All
            // accounts not unlinked from the case", Status.FAIL);
        }

    }

    @When("^LinkTransactionsToCase \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void LinkTransactionsToCase(String TransactionID, String SuccessMessage) {
        // Element.click(AllCasesPage.imgbutton_Entities_Dropdown, "Entities");
        // //commented by BAE
        Element.javaScriptClick(AllCasesPage.imgbutton_Entities_Dropdown, "Entities"); // added by BAE
        Element.click(AllCasesPage.listdropdown_Transactions, "Transactions form Entities list");
        Element.verifyText(AllCasesPage.link_Assemble_and_Case_Info, "Assemble and View Case Information",
                "Assemble and View Case Information");
        Element.click(AllCasesPage.imgbutton_Link_TransactionToCase, "Link Transaction to the case");
        // updated to select transaction dropdown
        if (Element.IsDisplayed(TransactionsPage.ViewCBTransaction_DD)) {
            Element.click(TransactionsPage.ViewCBTransaction_DD, "TransactionID Dropdown");
            Element.waitFor(1000);
            Element.click(TransactionsPage.selectTrx, "TransactionID");
        }
        if (Element.IsDisplayed(TransactionsPage.Transaction_DD)) {
            Element.click(TransactionsPage.Transaction_DD, "TransactionID Dropdown");
            Element.waitFor(1000);
            Element.click(TransactionsPage.selectTrx, "TransactionID");
        }
        Element.click(TransactionsPage.button_Clear, "Clear");
        Element.enterText(TransactionsPage.input_Transaction_Id, "Transaction ID", TransactionID);
        Element.click(TransactionsPage.button_Search, "Search");
        // Element.click(TransactionsPage.checkbox_transaction, "Select Transaction");
        // //commented by BAE
        Element.javaScriptClick(TransactionsPage.checkbox_transaction, "Select Transaction"); // added by BAE
        Element.click(TransactionsPage.imgbutton_Link_to_currentcase, "Link to current case");
        Element.verifyText(AllCasesPage.label_Success_Message, "Suucess Message", SuccessMessage);
    }

    @Then("^UnLinkTransactionFromCase \"([^\\\"]*)\"$")
    public void UnLinkTransactionFromCase(String TransactionID) throws InterruptedException {
        Element.verifyText(AllCasesPage.link_Assemble_and_Case_Info, "Assemble and View Case Information",
                "Assemble and View Case Information");
        Element.click(AllCasesPage.imgbutton_Entities_Dropdown, "Entities");
        Element.click(AllCasesPage.listdropdown_Transactions, "Transactions form Entities list");
        Element.enterText(AllAlertsPage.input_Transaction_filterBox, "Transaction ID", TransactionID);
        Element.waitFor(4000);
        Element.verifyText(TransactionsPage.table_cell_Transaction_Id, "Transaction ID", TransactionID);
        Element.click(AllAlertsPage.imgbutton_UnLink, "Unlink");
        if (!Element.IsDisplayed(TransactionsPage.table_cell_Transaction_Id)) {
            Allure.step("Transaction " + TransactionID + "successfully unlinked from the case"); // modified by
                                                                                                            // BAE
            // CRAFT_Report.LogInfo("Unlink Transaction from the case", "Transaction
            // "+TransactionID+"successfully unlinked from the case", Status.PASS);
        } else {
            fail("Transaction " + TransactionID + "not successfully unlinked from the case"); // modified by BAE
            // CRAFT_Report.LogInfo("Unlink Transaction from the case", "Transaction
            // "+TransactionID+"not successfully unlinked from the case", Status.FAIL);
        }
    }

    @When("^VerifyLinkedTransactionFromCase$")
    public void VerifyLinkedTransactionFromCase() {
        Element.verifyText(AllCasesPage.link_Assemble_and_Case_Info, "Assemble and View Case Information",
                "Assemble and View Case Information");
        Element.click(AllCasesPage.imgbutton_Entities_Dropdown, "Entities");
        Element.click(AllCasesPage.listdropdown_Transactions, "Transactions form Entities list");

        String[] transactions = Constants.Transactions.split("\\|");

        for (int i = 0; i < transactions.length; i++) {
            Element.enterText(AllAlertsPage.input_Transaction_filterBox, "Transaction ID", transactions[i]);
            Element.waitFor(4000);
            Element.verifyText(TransactionsPage.table_cell_Transaction_Id, "Transaction ID", transactions[i]);
        }
    }

    @When("^AddDocumentToCase$")
    public void AddDocumentToCase() throws InterruptedException {

        String status = Element.getText(AllCasesPage.label_KeyAction_Case_Status).split(":")[0];
        if (status.contains("Closed")) {
            ReopenCase("Additional Information Received From Business", "CFG-20009 - Workflow action completed.");
            CreateCasePageComponents.NavigateToContentsAttachedFiles();
        }
        Element.click(AllAlertsPage.imgbutton_Content_Dropdown, "Contents");
        // Element.click(AllAlertsPage.listdropdown_Attached_Files, "Attached Files");
        Element.click(AllAlertsPage.link_Attached_Files, "Attached Files");

        AttachFile("CFG-20009 - Workflow action completed.");
    }

    @Then("^AttachFile \"([^\\\"]*)\"$")
    public void AttachFile(String SuccessMessage) throws InterruptedException {
        if (Constants.CurrentUserRole.equals("InvestigatorL1UK") || Constants.CurrentUserRole.equals("InvestigatorL2UK")
                || Constants.CurrentUserRole.equals("SupervisorUK")
                || Constants.CurrentUserRole.equals("FrontLineManagerUK")
                || Constants.CurrentUserRole.equals("TeamManagerUK") || Constants.CurrentUserRole.equals("")
                || Constants.CurrentUserRole.equals("ConsentTL") || Constants.CurrentUserRole.equals("ConsentL2")) {
            File file = new File("./Test.txt");

            // Reusable.CreateFileIfNotFound();
            String filename = "Test File" + System.currentTimeMillis();
            Element.click(AllCasesPage.imgbutton_Attach_Files, "Attach File image");
            // Element.enterText(AllCasesPage.input_Document_Name, "Document Name",
            // filename);
            Element.enterText(AllCasesPage.input_Document_URL, "Document URL", file.getAbsolutePath());
            Element.enterText(AllCasesPage.textarea_Attachfile_Comment, "Comment",
                    "Test file for testing add documet feature");
            Element.click(AllCasesPage.button_Save, "Save");
            Element.verifyText(AllCasesPage.label_Success_Message, "Suucess Message", SuccessMessage);
            Element.verifyText(AllCasesPage.link_Document_Name, "Document Name", "Test.txt");
        } else {
            if (!Element.IsDisplayed(AllCasesPage.imgbutton_Attach_Files)) {
                Allure.step("Attach file icon not shown to the user");
                // CRAFT_Report.LogInfo("Validate attach file", "Attach file icon not shown to
                // the user "+Constants.CurrentUserRole, Status.PASS);
            } else {
                fail("Attach file icon  shown to the user");
                // CRAFT_Report.LogInfo("Validate attach file", "Attach file icon shown to the
                // user "+Constants.CurrentUserRole, Status.FAIL);
            }
        }
    }

    @When("^RemoveDocumentFromCase$")
    public void RemoveDocumentFromCase() throws InterruptedException {

        /*
         * String
         * status=Element.getText(AllCasesPage.label_KeyAction_Case_Status).split(":")[0
         * ]; if(status.contains("Closed")) { ReopenCase(); }
         */
        if (Constants.CurrentUserRole.equals("SupervisorUK") || Constants.CurrentUserRole.equals("FrontLineManagerUK")
                || Constants.CurrentUserRole.equals("")) {
            if (Element.IsDisplayed(AllCasesPage.table_cell_AttachedFile_Date) == false) {
                AddDocumentToCase();
            }
        }
        RemoveAttachment();

    }

    @Then("^RemoveAttachment$")
    public void RemoveAttachment() throws InterruptedException {
        if (Constants.CurrentUserRole.equals("InvestigatorL1UK") || Constants.CurrentUserRole.equals("InvestigatorL2UK")
                || Constants.CurrentUserRole.equals("SupervisorUK") || Constants.CurrentUserRole.equals("")) {
            System.out.println("Current USer:" + Constants.CurrentUserRole);
            if (Element.IsDisplayed(AllCasesPage.imgbutton_Delete1)) {
                fail("Delete icon displayed");
                // CRAFT_Report.LogInfo("Validate Reopen", "Delete icon displayed for
                // "+Constants.CurrentUserRole, Status.FAIL);
            } else {
                Allure.step("Delete icon not displayed");
                // CRAFT_Report.LogInfo("Validate Reopen", "Delete icon not displayed for
                // "+Constants.CurrentUserRole, Status.PASS);
            }
            Constants.CurrentUserRole = "";
            return;

        } else {
            String date = Element.getText(AllCasesPage.table_cell_AttachedFile_Date);
            String file_name = Element.getText(AllCasesPage.table_cell_Attached_File_Name);
            boolean attachmentnotfound = false;
            Element.click(AllCasesPage.imgbutton_Delete1, "Delete");

            if (Element.IsDisplayed(AllCasesPage.table_cell_AttachedFile_Date) == false) {
                Allure.step("Document " + file_name + "successfully deleted from the list"); // modified by BAE
                // CRAFT_Report.LogInfo("Verfiy Remove Attachment", "Document
                // "+fine_name+"successfully deleted from the list", Status.PASS);
            } else {
                List<WebElement> attachedfilesnewcount = Element
                        .GetListOfAllElements(AllCasesPage.table_cell_AttachedFile_Date);
                for (int i = 0; i < attachedfilesnewcount.size(); i++) {
                    if (!date.equals(attachedfilesnewcount.get(i).getText())) {
                        attachmentnotfound = true;
                    } else {
                        fail("Document " + file_name + " not deleted from the list"); // modified by BAE
                        // CRAFT_Report.LogInfo("Verfiy Remove Attachment", "Document "+fine_name+" not
                        // deleted from the list", Status.FAIL);
                        break;
                    }
                }

            }
            if (attachmentnotfound) {
                Allure.step("successfully deleted from the list");
                // CRAFT_Report.LogInfo("Verfiy Remove Attachment", " "+fine_name+" successfully
                // deleted from the list", Status.PASS);

            }
        }

    }

    @When("^AddTaskToCase$")
    public void AddTaskToCase() throws InterruptedException {

        Element.click(AllCasesPage.imgbutton_Tasks, "Tasks");
        AddTask("CFG-20009 - Workflow action completed.");
    }

    @Then("^AddTask \"([^\\\"]*)\"$")
    public static void AddTask(String SuccessMessage) throws InterruptedException {
        if (Constants.CurrentUserRole.equals("InvestigatorL1UK") || Constants.CurrentUserRole.equals("InvestigatorL2UK")
                || Constants.CurrentUserRole.equals("SupervisorUK")
                || Constants.CurrentUserRole.equals("FrontLineManagerUK")) {
            Element.click(AllCasesPage.imgbutton_New_Task, "New Task");
            String description = "Complete this case by EOD" + System.currentTimeMillis();
            Element.enterText(TaskPage.textarea_Description, "Description", description);
            Element.enterText(TaskPage.input_Due_Date, "Due Date", Get.GetFutureDate());
            Element.click(TaskPage.button_Save, "Save");
            Element.verifyText(AllCasesPage.label_Success_Message, "Work Flow Action Completed Text", SuccessMessage);

            if (!Element.IsDisplayed(By.xpath("//img[@alt='Descending']"))) {
                Element.click(By.xpath("//a[text()='Due Date']"), "Click Date Filter");
                if (!Element.IsDisplayed(By.xpath("//img[@alt='Descending']"))) {
                    Element.click(By.xpath("//a[text()='Due Date']"), "Click Date Filter");
                }
            }

            List<WebElement> tasks = Element.GetListOfAllElements(TaskPage.table_cell_Description);
            boolean found = false;
            String actualdescription = null;
            for (int i = 0; i < tasks.size(); i++) {
                actualdescription = tasks.get(i).getText();
                if (actualdescription.equals(description)) {
                    found = true;
                    break;
                }
            }
            if (found) {
                Allure.step("Task added successfully");
                // CRAFT_Report.LogInfo("Verfiy Add Task To Alert/Case", "Task added
                // successfully.Task Description is "+actualdescription, Status.PASS);

            } else {

                fail("Task not added successfully.");
                // CRAFT_Report.LogInfo("Verfiy Add Task To Alert/Case", "Task not added
                // successfully.", Status.FAIL);

            }
        } else {
            if (!Element.IsDisplayed(AllCasesPage.imgbutton_New_Task)) {
                Allure.step("Add Task button is not shown");
                // CRAFT_Report.LogInfo("Verfiy Add Task To Alert/Case", "Add Task button is not
                // shown to "+Constants.CurrentUserRole, Status.PASS);
            } else {
                fail("Add Task button is shown");
                // CRAFT_Report.LogInfo("Verfiy Add Task To Alert/Case", "Add Task button is
                // shown to "+Constants.CurrentUserRole, Status.FAIL);
            }
        }
    }

    @Then("^CreateTask \"([^\\\"]*)\"$")
    public String CreateTask(String SuccessMessage) {
        Element.click(AllCasesPage.imgbutton_New_Task, "Task");
        String description = "Complete this case by EOD" + System.currentTimeMillis();
        Element.enterText(TaskPage.textarea_Description, "Description", description);
        Element.enterText(TaskPage.input_Due_Date, "Due Date", Get.GetFutureDate());
        Element.click(TaskPage.button_Save, "Save");
        Element.verifyText(AllCasesPage.label_Success_Message, "Work Flow Action Completed Text", SuccessMessage);
        if (HomePageComponents.MethodName.equals("MyTask")) {
            Element.enterText(TaskPage.input_TaskFor, "Task For Date field", Get.GetFutureDate());
            Element.click(TaskPage.button_Show_Selected_Day, "Show Selected Day");
        }
        List<WebElement> tasks = Element.GetListOfAllElements(TaskPage.table_cell_Description);
        boolean found = false;
        String actualdescription = null;
        for (int i = 0; i < tasks.size(); i++) {
            actualdescription = tasks.get(i).getText();
            if (actualdescription.equals(description)) {
                found = true;
                break;
            }
        }
        if (found) {
            Allure.step("Task added successfully");
            // CRAFT_Report.LogInfo("Verfiy Create Task", "Task added successfully.Task
            // Description is "+actualdescription, Status.PASS);

        } else {
            fail("Task not added successfully.");
            // CRAFT_Report.LogInfo("Verfiy Create Task", "Task not added successfully.",
            // Status.FAIL);

        }
        return description;
    }

    @Then("^CreateTaskAndDelegate \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void CreateTaskAndDelegate(String Name, String SuccessMessage) throws InterruptedException

    {
        if (Constants.CurrentUserRole.equals("SupervisorUK")
                || Constants.CurrentUserRole.equals("FrontLineManagerUK")) {

            Element.click(AllCasesPage.imgbutton_New_Task, "Task");
            String description = "Complete this case by EOD" + System.currentTimeMillis();
            Element.enterText(TaskPage.textarea_Description, "Description", description);
            Element.enterText(TaskPage.input_Due_Date, "Due Date", Get.GetFutureDate());
            Element.click(TaskPage.button_Save, "Save");
            Element.enterText(AllAlertsPage.input_UserName, "User Name", Name);
            Element.click(AllAlertsPage.btn_Search, "Search");
            Element.click(AllAlertsPage.link_UserName_SearchResult, "User name:" + Name);
            Element.verifyText(AllCasesPage.label_Success_Message, "Work Flow Action Completed Text", SuccessMessage);

            Element.enterText(TaskPage.input_TaskFor, "Task For Date field", Get.GetFutureDate());
            Element.click(TaskPage.button_Show_Selected_Day, "Show Selected Day");

            List<WebElement> tasks = Element.GetListOfAllElements(TaskPage.table_cell_Description);
            boolean found = false;
            String actualdescription = null;
            for (int i = 0; i < tasks.size(); i++) {
                actualdescription = tasks.get(i).getText();
                if (actualdescription.equals(description)) {
                    found = true;
                    break;
                }
            }
            if (found) {
                Allure.step("Task added successfully");
                // CRAFT_Report.LogInfo("Verfiy Create Task", "Task added successfully.Task
                // Description is "+actualdescription, Status.PASS);

            } else {
                fail("Task not added successfully.");
                // CRAFT_Report.LogInfo("Verfiy Create Task", "Task not added successfully.",
                // Status.FAIL);

            }
        } else {
            if (!Element.IsDisplayed(AllCasesPage.imgbutton_New_Task)) {
                Allure.step("New Task Icon not shown to the user");
                // CRAFT_Report.LogInfo("Verfiy Create Task", "New Task Icon not shown to the
                // user", Status.PASS);
            } else {
                fail("New Task Icon  shown to the user");
                // CRAFT_Report.LogInfo("Verfiy Create Task", "New Task Icon shown to the user",
                // Status.FAIL);
            }
        }
    }

    @Then("^MarkTaskAsDone \"([^\\\"]*)\"$")
    public void MarkTaskAsDone(String SuccessMessage) {

        Element.click(TaskPage.table_cell_Description, "Task Name/Description");
        Element.select(TaskPage.dropdown_Status, "Task Status", "Done");
        Element.click(TaskPage.button_Save, "Save");
        Element.verifyText(AllCasesPage.label_Success_Message, "Work Flow Action Completed Text", SuccessMessage);
        /* Element.click(TaskPage.table_cell_Description, "Task Name/Description"); */
        String status = Element.getSelectedDropdownValue(TaskPage.dropdown_Status);
        if (status.equals("Done")) {
            Allure.step("Task Marked As Done");
            // CRAFT_Report.LogInfo("Verify Task status", "Task Marked As Done",
            // Status.PASS);
        } else {
            fail("Task not Marked As Done");
            // CRAFT_Report.LogInfo("Verify Task status", "Task not Marked As Done",
            // Status.FAIL);
        }
    }

    @Then("^MarkTaskAsToDo \"([^\\\"]*)\"$")
    public void MarkTaskAsToDo(String SuccessMessage) {

        Element.click(TaskPage.table_cell_Description, "Task Name/Description");
        Element.select(TaskPage.dropdown_Status, "Task Status", "To Do");
        Element.click(TaskPage.button_Save, "Save");
        Element.verifyText(AllCasesPage.label_Success_Message, "Work Flow Action Completed Text", SuccessMessage);
        String status = Element.getSelectedDropdownValue(TaskPage.dropdown_Status);
        if (status.equals("To Do")) {
            Allure.step("Task Marked As To Do");
            // CRAFT_Report.LogInfo("Verify Task status", "Task Marked As To Do",
            // Status.PASS);
        } else {
            fail("Task not Marked As To Do");
            // CRAFT_Report.LogInfo("Verify Task status", "Task not Marked As To Do",
            // Status.FAIL);
        }
    }

    @Then("^UpdateTask \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void UpdateTask(String Name, String SuccessMessage) {
        String description = null;
        String date = null;
        List<WebElement> tasks = Element.GetListOfAllElements(TaskPage.table_cell_Description);
        List<WebElement> username = Element.GetListOfAllElements(TaskPage.table_cell_Source);

        for (int i = 0; i < tasks.size(); i++) {
            String taskusername = username.get(i).getText();
            description = "Complete this case by tomorrow EOD" + System.currentTimeMillis();
            date = Get.GetFutureDate();
            if (taskusername.equals(Name)) {
                tasks.get(i).click();
                Allure.step("Task Description:  \"+description+\" clicked successfully");
                // CRAFT_Report.LogInfo("Click Task Discription", "Task Description:
                // "+description+" clicked successfully", Status.PASS);
                Element.enterText(TaskPage.textarea_Description, "Desctiption", description);
                Element.enterText(TaskPage.input_Due_Date, "Due Date", date);
                Element.click(TaskPage.button_Save, "Save");
                Element.verifyText(AllCasesPage.label_Success_Message, "Work Flow Action Completed Text",
                        SuccessMessage);
                break;
            }
        }

        String updatedDesc = Element.getText(TaskPage.textarea_Description);
        String updatedDate = Element.getTextByValue(TaskPage.input_Due_Date);
        System.out.println(updatedDesc + ":" + updatedDate);
        System.out.println(description + ":" + date);
        if (description.equals(updatedDesc) && date.equals(updatedDate)) {
            Allure.step("Task Updated successfully with description");
            // CRAFT_Report.LogInfo("Verify Task Updated or not", "Task Updated successfully
            // with description:"+updatedDesc+"Date "+updatedDate, Status.PASS);
        } else {
            fail("Task not Updated successfully");
            // CRAFT_Report.LogInfo("Verify Task Updated or not", "Task not Updated
            // successfully", Status.FAIL);
        }
    }

    @Then("^DelegateTask \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void DelegateTask(String Name, String SuccessMessage) throws InterruptedException {
        Constants.TaskDescription = "";
        Constants.TaskDescription = Element.getText(TaskPage.table_cell_Description);

        Element.click(TaskPage.table_cell_Description, "Task Name/Description " + Constants.TaskDescription);
        if (Constants.CurrentUserRole.equals("SupervisorUK")
                || Constants.CurrentUserRole.equals("FrontLineManagerUK")) {
            Element.click(TaskPage.button_Delegate, "Delegate To");
            Element.enterText(AllAlertsPage.input_UserName, "User Name", Name);
            Element.click(AllAlertsPage.btn_Search, "Search");
            Element.click(AllAlertsPage.link_UserName_SearchResult, "User name:" + Name);
            Element.verifyText(AllCasesPage.label_Success_Message, "Work Flow Action Completed Text", SuccessMessage);
        } else {
            if (!Element.IsDisplayed(TaskPage.button_Delegate)) {
                Allure.step("Delegate Task button not shown to the user");
                // CRAFT_Report.LogInfo("Verfiy Delegate Task", "Delegate Task button not shown
                // to the user", Status.PASS);
            } else {
                fail("Delegate Task button  shown to the user");
                // CRAFT_Report.LogInfo("Verfiy Delegate Task", "Delegate Task button shown to
                // the user", Status.FAIL);
            }
        }
    }

    @When("^SetReminder15mins \"([^\\\"]*)\"$")
    public void SetReminder15mins(String SuccessMessage) {
        Element.click(AllCasesPage.imgbutton_New_Task, "New Task");
        Constants.NotificationMessage = "";
        Constants.NotificationMessage = "Testing Task Reminder" + System.currentTimeMillis();
        Element.enterText(TaskPage.textarea_Description, "Desctiption", Constants.NotificationMessage);
        Element.enterText(TaskPage.input_Due_Date, "Due Date", Get.Get15minsReminderTime());
        Element.select(TaskPage.dropdown_Reminder, "Reminder", "15 minutes");
        Element.click(TaskPage.button_Save, "Save");
        Element.verifyText(AllCasesPage.label_Success_Message, "Work Flow Action Completed Text", SuccessMessage);
        Element.click(NotificationPage.imgbutton_My_Notification, "My Notifications ");
    }

    @Then("^ValidateTaskSent$")
    public void ValidateTaskSent() {
        Element.enterText(TaskPage.input_TaskFor, "Task For Date", Get.GetFutureDate());
        Element.click(TaskPage.button_Show_Selected_Day, "Show Selected Day");
        List<WebElement> tasks = Element.GetListOfAllElements(TaskPage.table_cell_Description);
        boolean found = false;
        String actualdescription = null;
        for (int i = 0; i < tasks.size(); i++) {
            actualdescription = tasks.get(i).getText();
            if (actualdescription.equals(Constants.TaskDescription)) {
                found = true;
                break;
            }
        }
        if (found) {
            Allure.step("Task Assigned successfully");
            // CRAFT_Report.LogInfo("Verfiy Task Assigned/Received By the user or not",
            // "Task Assigned successfully.Task Description is "+actualdescription,
            // Status.PASS);

        } else {
            fail("Task not Assigned successfully.");
            // CRAFT_Report.LogInfo("Verfiy Task Assigned/Received By the user or not",
            // "Task not Assigned successfully.", Status.FAIL);
        }
    }

    @Then("^DeleteTask \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void DeleteTask(String Name, String SuccessMessage) throws InterruptedException {
        String description = null;
        Element.waitFor(2000);
        List<WebElement> tasks = Element.GetListOfAllElements(TaskPage.table_cell_Description);
        List<WebElement> username = Element.GetListOfAllElements(TaskPage.table_cell_Source);

        System.out.println("Size:" + tasks.size());
        for (int i = 0; i < tasks.size(); i++) {
            String taskusername = username.get(i).getText();
            description = tasks.get(i).getText();
            if (taskusername.equals(Name)) {
                tasks.get(i).click();
                Allure.step("Task Description:  \"+description+\" clicked successfully");
                // CRAFT_Report.LogInfo("Click Task Discription", "Task Description:
                // "+description+" clicked successfully", Status.PASS);
                Element.click(TaskPage.button_Delete, "Delete");
                Element.verifyText(AllCasesPage.label_Success_Message, "Work Flow Action Completed Text",
                        SuccessMessage);
                break;
            }
        }

        List<WebElement> task = Element.GetListOfAllElements(TaskPage.table_cell_Description);
        boolean found = false;
        String actualdescription = null;
        if (!Element.IsDisplayed(TaskPage.label_no_row)) {
            for (int i = 0; i < task.size(); i++) {
                actualdescription = task.get(i).getText();
                if (actualdescription.equals(description)) {
                    found = true;
                    break;
                }
            }
        } else {
            Allure.step("Task Deleted successfully");
            // CRAFT_Report.LogInfo("Verfiy Create Deletion", "Task Deleted
            // successfully.Task Description is "+description, Status.PASS);
        }
        if (!found) {
            Allure.step("Task Deleted successfully.");
            // CRAFT_Report.LogInfo("Verfiy Create Deletion", "Task Deleted
            // successfully.Task Description is "+description, Status.PASS);

        } else {

            fail("Task not Deleted successfully.");
            // CRAFT_Report.LogInfo("Verfiy Create Deletion", "Task not Deleted
            // successfully."+description, Status.FAIL);

        }
    }

    @Then("^LinkTaskToCase$")
    public void LinkTaskToCase() throws ParseException, InterruptedException {
        Element.click(AllCasesPage.imgbutton_Tasks, "Tasks");
        if (Constants.CurrentUserRole.equals("InvestigatorL1UK") || Constants.CurrentUserRole.equals("InvestigatorL2UK")
                || Constants.CurrentUserRole.equals("SupervisorUK")
                || Constants.CurrentUserRole.equals("FrontLineManagerUK") || Constants.CurrentUserRole.equals("")) {
            /*
             * Element.click(AllCasesPage.imgbutton_MyTask, "My Tasks");
             * Element.click(AllCasesPage.imgbutton_Calendar_Icon, "Calender Icon");
             * Element.click(AllCasesPage.button_Today, "Today");
             * Element.click(AllCasesPage.button_show_selected_Day, "Show Selected Day");
             */
            if (Element.IsDisplayed(AllCasesPage.label_No_Rows_Found)) {
                CreateTask("CFG-20009 - Workflow action completed.");
            }
            String discription = Element.getText(TaskPage.table_cell_Description);
            Element.click(TaskPage.table_cell_Description, "Task's Description");
            Element.click(AllCasesPage.link_LinkedToCses, "Linked To Cases");
            Element.click(AllCasesPage.imgbutton_Link_AnotherCaseToTask, "Link Another Case To this Task");
            Element.enterText(AllCasesPage.input_Case_ID, "Case ID", "%C%");
            Element.click(AllCasesPage.Serach_btn, "Search");
            while (Element.IsDisplayed(AllAlertsPage.popup_processing)) {
                Element.waitFor(1000);
            }
            String caseid = "";
            List<WebElement> cases = Element.GetListOfAllElements(AllCasesPage.table_column_Select_Case);
            for (int i = 0; i < cases.size(); i++) {
                caseid = cases.get(i).getText().split(":")[1];
                if (!Constants.case_ID.equals(caseid)) {
                    Element.javaScriptClickWebElement(cases.get(i), "Case ID " + caseid);
                    break;
                }
            }
            Element.enterText(AllCasesPage.input_Filter_CaseId, "Case Id Filter box", caseid);
            Element.waitFor(2000);
            OpenCase();
            Element.click(AllCasesPage.imgbutton_Tasks, "Tasks");
            String date = Element.getText(AllCasesPage.table_column_task_due_date);
            SimpleDateFormat format = new SimpleDateFormat("dd/MM/yyyy");

            Date due_date = format.parse(date);
            Date today = format.parse(format.format(new Date()));
            if (due_date.compareTo(today) < 0) {
                Element.click(AllCasesPage.table_header_task_duedate, "Due Date Column Header");
            }
            List<WebElement> tasks = Element.GetListOfAllElements(TaskPage.table_cell_Description);
            boolean found = false;
            String actualdescription = null;
            for (int i = 0; i < tasks.size(); i++) {
                actualdescription = tasks.get(i).getText();
                if (actualdescription.equals(discription)) {
                    found = true;
                    break;
                }
            }
            if (found) {
                Allure.step("Task added successfully.");
                // CRAFT_Report.LogInfo("Verfiy Link Task", "Task added successfully.Task
                // Description is "+discription, Status.PASS);

            } else {
                fail("Task not added successfully.");
                // CRAFT_Report.LogInfo("Verfiy Link Task", "Task not added successfully.",
                // Status.FAIL);

            }
        } else {
            Element.click(TaskPage.table_cell_Description, "Task's Description");
            Element.click(AllCasesPage.link_LinkedToCses, "Linked To Cases");

            if (!Element.IsDisplayed(AllCasesPage.imgbutton_Link_AnotherCaseToTask)) {
                Allure.step("Link Case button not shown");
                // CRAFT_Report.LogInfo("Verfiy Link Task To Case", "Link Case button not shown
                // to "+Constants.CurrentUserRole, Status.PASS);
            } else {
                fail("Link Case button is shown");
                // CRAFT_Report.LogInfo("Verfiy Link Task To Alert", "Link Case button is shown
                // to "+Constants.CurrentUserRole, Status.FAIL);
            }
        }

    }

    @Then("^MoveCaseToPendingState$")
    public void MoveCaseToPendingState() throws InterruptedException {
        if (Constants.CurrentUserRole.equals("InvestigatorL1UK") || Constants.CurrentUserRole.equals("InvestigatorL2UK")
                || Constants.CurrentUserRole.equals("SupervisorUK")
                || Constants.CurrentUserRole.equals("FrontLineManagerUK") || Constants.CurrentUserRole.equals("")) {
            Actions action = new Actions(driver);
            JavascriptExecutor je = (JavascriptExecutor) driver;
            WebElement element = driver.findElement(AllCasesPage.tab_CaseKeyActions);
            je.executeScript("arguments[0].scrollIntoView(true);", element);
            WebElement collapsible_btn = driver.findElement(AllCasesPage.tab_CaseKeyActions);
            action.moveToElement(collapsible_btn).build().perform();
            Element.click(AllCasesPage.button_MoveToPending, "Move To Pending");
            Element.enterText(AllCasesPage.textarea_Comment_Close_case, "Comment", "Test Comments");
            // Element.enterText(AllCasesPage.input_Pending_Date, "Pendi ng Date",
            // Get.GetFutureDate());
            Element.select(AllCasesPage.dropdown_Pending_Days, "Pending Days", "1 Day (24 hours)");
            Element.click(AllCasesPage.button_Save, "Save");
            String status = Element.getText(AllCasesPage.label_KeyAction_Case_Status).split(":")[0];
            if (status.equals("Pending")) {
                Allure.step("Status Validated sucessfully and it is Pending");
                // CRAFT_Report.LogInfo("Validate case Status", "Status Validated sucessfully
                // and it is Pending", Status.PASS);
            } else {
                fail("Status Validated not changed to pending.");
                // CRAFT_Report.LogInfo("Validate case Status", "Status Validated not changed to
                // pending.Current Status is "+status, Status.FAIL);
            }
        } else {

            if (!Element.IsDisplayed(AllCasesPage.button_MoveToPending)) {
                Allure.step("Move To Pending Button is not shown");
                // CRAFT_Report.LogInfo("Validate Move To Pending Button", "Move To Pending
                // Button is not shown for "+Constants.CurrentUserRole, Status.PASS);
            } else {
                fail("Move To Pending Button is  shown");
                // CRAFT_Report.LogInfo("Validate Move To Pending Button", "Move To Pending
                // Button is shown for "+Constants.CurrentUserRole, Status.FAIL);
            }
        }
    }

    @Then("^MoveCaseToPendingState Other User$")
    public void MoveCaseToPendingState_Other_User() throws InterruptedException {

        {

            if (!Element.IsDisplayed(AllCasesPage.button_MoveToPending)) {
                Allure.step("Move To Pending Button is not shown");
                // CRAFT_Report.LogInfo("Validate Move To Pending Button", "Move To Pending
                // Button is not shown for "+Constants.CurrentUserRole, Status.PASS);
            } else {
                fail("Move To Pending Button is  shown");
                // CRAFT_Report.LogInfo("Validate Move To Pending Button", "Move To Pending
                // Button is shown for "+Constants.CurrentUserRole, Status.FAIL);
            }
        }
    }

    @Then("^MoveCaseToPendingToUnderInvestigationStateUsingInfoReceived$")
    public void MoveCaseToPendingToUnderInvestigationStateUsingInfoReceived() throws InterruptedException {
        if (Constants.CurrentUserRole.equals("InvestigatorL1UK") || Constants.CurrentUserRole.equals("InvestigatorL2UK")
                || Constants.CurrentUserRole.equals("SupervisorUK")
                || Constants.CurrentUserRole.equals("FrontLineManagerUK") || Constants.CurrentUserRole.equals("")) {
            Element.click(AllCasesPage.button_Info_Received, "Info Received");
            Element.enterText(AllCasesPage.textarea_Comment_Close_case, "Comment", "Test Comments");
            Element.click(AllCasesPage.button_Save, "Save");
            String status = Element.getText(AllCasesPage.label_KeyAction_Case_Status).split(":")[0];
            if (status.equals("Under Investigation")) {
                Allure.step("Status Validated sucessfully and it is Under Investigation");
                // CRAFT_Report.LogInfo("Validate case Status", "Status Validated sucessfully
                // and it is Under Investigation", Status.PASS);
            } else {
                fail("Status Validated not changed to Under Investigation");
                // CRAFT_Report.LogInfo("Validate case Status", "Status Validated not changed to
                // Under Investigation.Current Status is "+status, Status.FAIL);
            }
        } else {
            if (!Element.IsDisplayed(AllCasesPage.button_Info_Received)) {
                Allure.step("Information Received Button is not shown");
                // CRAFT_Report.LogInfo("Validate Information Received Button", "Information
                // Received Button is not shown for "+Constants.CurrentUserRole, Status.PASS);
            } else {

                fail("Information Received Button is  shown");
                // CRAFT_Report.LogInfo("Validate Information Received Button", "Information
                // Received Button is shown for "+Constants.CurrentUserRole, Status.FAIL);
            }
        }
    }

    @Then("^MoveCaseToPendingToUnderInvestigationStateUsingInfoReceived Other User$")
    public void MoveCaseToPendingToUnderInvestigationStateUsingInfoReceived_Other_User() throws InterruptedException {

        {
            if (!Element.IsDisplayed(AllCasesPage.button_Info_Received)) {
                Allure.step("Information Received Button is not shown");
                // CRAFT_Report.LogInfo("Validate Information Received Button", "Information
                // Received Button is not shown for "+Constants.CurrentUserRole, Status.PASS);
            } else {

                fail("Information Received Button is  shown");
                // CRAFT_Report.LogInfo("Validate Information Received Button", "Information
                // Received Button is shown for "+Constants.CurrentUserRole, Status.FAIL);
            }
        }
    }

    @Then("^RemoveTaskFromCase$")
    public void RemoveTaskFromCase() throws InterruptedException {
        String description = "Complete this cases tomorrow EOD" + System.currentTimeMillis();
        Element.click(AllCasesPage.table_colum_Case_ID, "Case ID");
        Element.click(AllCasesPage.imgbutton_Tasks, "Tasks");
        if (Element.IsDisplayed(TaskPage.table_cell_Description) == false) {
            Element.click(AllCasesPage.imgbutton_New_Task, "New Task");
            Element.enterText(TaskPage.textarea_Description, "Description", description);
            Element.enterText(TaskPage.input_Due_Date, "Due Date", Get.GetFutureDate());
            Element.click(TaskPage.button_Save, "Save");
        }

        if (Constants.CurrentUserRole.equals("FrontLineManagerUK")) {
            description = Element.getText(TaskPage.table_cell_Description);
            Element.click(AllCasesPage.table_cell_Unlink, "Unink Icon of  " + description);
            boolean found = false;
            if (Element.IsDisplayed(TaskPage.table_cell_Description)) {
                List<WebElement> tasks = Element.GetListOfAllElements(TaskPage.table_cell_Description);

                String actualdescription = null;
                for (int i = 0; i < tasks.size(); i++) {
                    actualdescription = tasks.get(i).getText();
                    if (actualdescription.equals(description)) {
                        found = true;
                        break;
                    }
                }
            }
            if (!found) {
                Allure.step("Task Unlinked successfully");
                // CRAFT_Report.LogInfo("Verfiy Unlink Task", "Task Unlinked successfully.Task
                // Description is "+description, Status.PASS);

            } else {
                fail("Task not unlinked successfully.");
                // CRAFT_Report.LogInfo("Verfiy Unlink Task", "Task not unlinked successfully.",
                // Status.FAIL);

            }

        } else {
            String value = driver.findElement(AllCasesPage.table_cell_Unlink).getAttribute("class");
            System.out.println(value);
            if (value.contains("disable")) {
                Allure.step("Unlink icon disable");
                // CRAFT_Report.LogInfo("Verfiy Unlink Task", "Unlink icon disable for
                // "+Constants.CurrentUserRole, Status.PASS);
            } else {
                fail("Unlink icon enabled");
                // CRAFT_Report.LogInfo("Verfiy Unlink Task", "Unlink icon enabled for
                // "+Constants.CurrentUserRole, Status.FAIL);
            }
        }

    }

    @Then("^CloseCase \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void CloseCase(String CaseClosing_Reason, String SuccessMessage) throws InterruptedException {
        String casestatus = Element.getText(AllCasesPage.label_KeyAction_Case_Status).split(":")[0];
        if (casestatus.equals("Under Investigation") || (casestatus.equals("Close Requested"))) {
            if (Constants.CurrentUserRole.equals("InvestigatorL1UK")
                    || Constants.CurrentUserRole.equals("QualityCheckingUK")
                    || Constants.CurrentUserRole.equals("TeamManagerUK")
                    || Constants.CurrentUserRole.equals("ReadOnlyUK")) {
                System.out.println("Current USer:" + Constants.CurrentUserRole);
                if (Element.IsDisplayed(AllCasesPage.button_Close)) {
                    fail("Close button displayed");
                    // CRAFT_Report.LogInfo("Validate CloseCase", "Close button displayed for
                    // "+Constants.CurrentUserRole, Status.FAIL);
                } else {
                    Allure.step("Close button not displayed");
                    // CRAFT_Report.LogInfo("Validate CloseCase", "Close button not displayed for
                    // "+Constants.CurrentUserRole, Status.PASS);
                }
                Constants.CurrentUserRole = "";
                return;

            }
        } else if (casestatus.equals("Case QA")) {
            if (Constants.CurrentUserRole.equals("InvestigatorL2UK") || Constants.CurrentUserRole.equals("SupervisorUK")
                    || Constants.CurrentUserRole.equals("FrontLineManagerUK")
                    || Constants.CurrentUserRole.equals("TeamManagerUK")) {
                System.out.println("Current USer:" + Constants.CurrentUserRole);
                if (Element.IsDisplayed(AllCasesPage.button_Close)) {
                    fail("Close button displayed ");
                    // CRAFT_Report.LogInfo("Validate CloseCase", "Close button displayed for
                    // "+Constants.CurrentUserRole, Status.FAIL);
                } else {
                    Allure.step("Close button not displayed");
                    // CRAFT_Report.LogInfo("Validate CloseCase", "Close button not displayed for
                    // "+Constants.CurrentUserRole, Status.PASS);
                }
                Constants.CurrentUserRole = "";
                return;

            }
        } else {
            System.out.println("casestatus" + casestatus);
        }
        System.out.println("casestatus" + casestatus);
        if (casestatus.equals("Pending")) {
            MoveCaseToPendingToUnderInvestigationStateUsingInfoReceived();
        } else if (casestatus.equals("Closed")) {
            ReopenCase("Additional Information Received From Business", "CFG-20009 - Workflow action completed.");
        }
        /*
         * Element.click(AllCasesPage.table_colum_Case_ID, "Case ID");
         */
        Actions action = new Actions(driver);
        WebElement collapsible_btn = driver.findElement(AllCasesPage.tab_CaseKeyActions);
        action.moveToElement(collapsible_btn).perform();
        Element.click(AllCasesPage.button_Close, "Close");
        Element.select(AllCasesPage.dropdown_Reason, "Reason", CaseClosing_Reason);//Investigation Complete
        Element.enterText(AllCasesPage.textarea_Comment_Close_case, "Comment",
                "Closing this case becaue" + CaseClosing_Reason);
        Element.click(AllCasesPage.button_Save, "Save");
        Element.verifyText(AllCasesPage.label_Success_Message, "Work Flow Action Completed Text", SuccessMessage);
        String status = Element.getText(AllCasesPage.label_KeyAction_Case_Status).split(":")[0];
        if (status.contains("Closed")) {
            Allure.step("Status Validated sucessfully and it is Closed");
            // CRAFT_Report.LogInfo("Validate case Status", "Status Validated sucessfully
            // and it is Closed", Status.PASS);
        } else {
            fail("Status Validated and not changed to Closed");
            // CRAFT_Report.LogInfo("Validate case Status", "Status Validated and not
            // changed to Closed.Current Status is "+status, Status.FAIL);
        }
    }

    @Then("^CloseCase Team Manager \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void CloseCase_Team_Manager(String CaseClosing_Reason, String SuccessMessage) throws InterruptedException {
        String casestatus = Element.getText(AllCasesPage.label_KeyAction_Case_Status).split(":")[0];
        if (casestatus.equals("Under Investigation") || (casestatus.equals("Close Requested"))) {
            // if(Constants.CurrentUserRole.equals("InvestigatorL1UK")||Constants.CurrentUserRole.equals("QualityCheckingUK")||Constants.CurrentUserRole.equals("TeamManagerUK")||Constants.CurrentUserRole.equals("Readonly"))
            {
                System.out.println("Current USer:" + Constants.CurrentUserRole);
                if (Element.IsDisplayed(AllCasesPage.button_Close)) {
                    fail("Close button displayed");
                    // CRAFT_Report.LogInfo("Validate CloseCase", "Close button displayed for
                    // "+Constants.CurrentUserRole, Status.FAIL);
                } else {
                    Allure.step("Close button not displayed");
                    // CRAFT_Report.LogInfo("Validate CloseCase", "Close button not displayed for
                    // "+Constants.CurrentUserRole, Status.PASS);
                }
                Constants.CurrentUserRole = "";
                return;

            }
        }
        if (casestatus.equals("Case QA")) {
            // if(Constants.CurrentUserRole.equals("InvestigatorL2UK")||Constants.CurrentUserRole.equals("SupervisorUK")||Constants.CurrentUserRole.equals("FrontLineManagerUK")||Constants.CurrentUserRole.equals("TeamManagerUK"))
            {
                System.out.println("Current USer:" + Constants.CurrentUserRole);
                if (Element.IsDisplayed(AllCasesPage.button_Close)) {
                    fail("Close button displayed ");
                    // CRAFT_Report.LogInfo("Validate CloseCase", "Close button displayed for
                    // "+Constants.CurrentUserRole, Status.FAIL);
                } else {
                    Allure.step("Close button not displayed");
                    // CRAFT_Report.LogInfo("Validate CloseCase", "Close button not displayed for
                    // "+Constants.CurrentUserRole, Status.PASS);
                }
                Constants.CurrentUserRole = "";
                return;

            }
        }
        // else
        {

        }
        System.out.println("casestatus" + casestatus);
        if (casestatus.equals("Pending")) {
            MoveCaseToPendingToUnderInvestigationStateUsingInfoReceived();
        } else if (casestatus.equals("Closed")) {
            ReopenCase("Additional Information Received From Business", "CFG-20009 - Workflow action completed.");
        }
        /*
         * Element.click(AllCasesPage.table_colum_Case_ID, "Case ID");
         */
        Actions action = new Actions(driver);
        WebElement collapsible_btn = driver.findElement(AllCasesPage.tab_CaseKeyActions);
        action.moveToElement(collapsible_btn).perform();
        Element.click(AllCasesPage.button_Close, "Close");
        Element.select(AllCasesPage.dropdown_Reason, "Reason", CaseClosing_Reason);
        Element.enterText(AllCasesPage.textarea_Comment_Close_case, "Comment",
                "Closing this case becaue" + CaseClosing_Reason);
        Element.click(AllCasesPage.button_Save, "Save");
        Element.verifyText(AllCasesPage.label_Success_Message, "Work Flow Action Completed Text", SuccessMessage);
        String status = Element.getText(AllCasesPage.label_KeyAction_Case_Status).split(":")[0];
        if (status.equals("Closed")) {
            Allure.step("Status Validated sucessfully and it is Closed");
            // CRAFT_Report.LogInfo("Validate case Status", "Status Validated sucessfully
            // and it is Closed", Status.PASS);
        } else {
            fail("Status Validated and not changed to Closed");
            // CRAFT_Report.LogInfo("Validate case Status", "Status Validated and not
            // changed to Closed.Current Status is "+status, Status.FAIL);
        }
    }

    @Then("^CloseCase Other User \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void CloseCase_Other_User(String CaseClosing_Reason, String SuccessMessage) throws InterruptedException {
        // below lines uncommented by BAE
        String casestatus = Element.getText(AllCasesPage.label_KeyAction_Case_Status).split(":")[0];
        Thread.sleep(2000);
        Actions action = new Actions(driver);
        WebElement collapsible_btn = driver.findElement(AllCasesPage.tab_CaseKeyActions);
        action.moveToElement(collapsible_btn).perform();
        Element.click(AllCasesPage.button_Close, "Close");
        Element.select(AllCasesPage.dropdown_Reason, "Reason", CaseClosing_Reason);
        Element.enterText(AllCasesPage.textarea_Comment_Close_case, "Comment",
                "Closing this case because" + CaseClosing_Reason);
        Element.click(AllCasesPage.button_Save, "Save");
        Element.verifyText(AllCasesPage.label_Success_Message, "Work Flow Action Completed Text", SuccessMessage);

        String status = Element.getText(AllCasesPage.label_KeyAction_Case_Status).split(":")[0];
        if (status.equals("Closed")) {
            Allure.step("Status Validated sucessfully and it is Closed");
        } else {
            fail("Status Validated and not changed to Closed");
        }

    }

    @Then("^RequestCloseCase \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void RequestCloseCase(String Name, String Groups) throws InterruptedException {
        String casestatus = Element.getText(AllCasesPage.label_KeyAction_Case_Status).split(":")[0];
        System.out.println("casestatus" + casestatus);
        if (casestatus.equals("Pending")) {
            MoveCaseToPendingToUnderInvestigationStateUsingInfoReceived();
        } else if (casestatus.equals("Closed")) {
            ReopenCase("Additional Information Received From Business", "CFG-20009 - Workflow action completed.");
        }
        /*
         * Element.click(AllCasesPage.table_colum_Case_ID, "Case ID");
         */
        Actions action = new Actions(driver);
        WebElement collapsible_btn = driver.findElement(AllCasesPage.tab_CaseKeyActions);
        action.moveToElement(collapsible_btn).perform();
        Element.click(AllCasesPage.button_Request_Close, "Request Close");
        Element.enterText(AllAlertsPage.input_UserName, "User Name", Name);
        Element.select(CreateAlertPage.dropdown_group_ID, "Group", Groups);
        Element.click(CreateAlertPage.button_Search, "Search");
        Element.click(AllAlertsPage.table_cell_UserName, "UserName");
        Element.enterText(AllAlertsPage.text_area_Comment, "Comment",
                "Alert Already Investigated.So I am closing this Alert");
        Element.click(CreateAlertPage.btn_Save, "Save");
        String actual_status = Element.getText(AllCasesPage.label_KeyAction_Case_Status).split(":")[0];
        if (actual_status.equals("Close Requested")) {
            Allure.step("Case status mached with expected value Close Requested");
            // CRAFT_Report.LogInfo("Verify Case Status", "Case status mached with expected
            // value Close Requested", Status.PASS);
        } else {
            fail("Case status not mached with expected value Close Requested");
            // CRAFT_Report.LogInfo("Verify Case Status", "Case status not mached with
            // expected value Close Requested", Status.FAIL);
        }
    }

    @Then("^ReopenCase \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void ReopenCase(String CaseReopenReason, String SuccessMessage) throws InterruptedException {

        String status = Element.getText(AllCasesPage.label_KeyAction_Case_Status).split(":")[0];
        System.out.println(status);
        if (!status.contains("Closed") && !status.contains("Case QA")) {
            CloseCase("Investigation Complete", "CFG-20009 - Workflow action completed.");
        }
        status = Element.getText(AllCasesPage.label_KeyAction_Case_Status).split(":")[0];

        Actions action = new Actions(driver);
        WebElement collapsible_btn = driver.findElement(AllCasesPage.tab_CaseKeyActions);
        action.moveToElement(collapsible_btn).build().perform();
        Element.click(AllCasesPage.button_Reopen, "Re-Open");
        Element.select(AllCasesPage.dropdown_Reason, "Reason", CaseReopenReason);
        Element.enterText(AllCasesPage.textarea_Comment_Close_case, "Automation Test",
                "Additional Information Received From Business");
        Element.click(AllCasesPage.button_Save, "Save");
        Element.verifyText(AllCasesPage.label_Success_Message, "Work Flow Action Completed Text", SuccessMessage);

        String newstatus = Element.getText(AllCasesPage.label_KeyAction_Case_Status).split(":")[0];
        if (newstatus.equals("Under Investigation")) {
            Allure.step("Status Validated sucessfully and it is Under Investigation");
            // CRAFT_Report.LogInfo("Validate case Status", "Status Validated sucessfully
            // and it is Under Investigation", Status.PASS);
        } else {
            fail("Status Validated and not changed to Under Investigation");
            // CRAFT_Report.LogInfo("Validate case Status", "Status Validated and not
            // changed to Under Investigation.Current Status is "+status, Status.FAIL);
        }

    }

    @Then("^ReopenCase Other User$")
    public void ReopenCase_Other_User() throws InterruptedException {
        System.out.println("Current User:" + Constants.CurrentUserRole);
        if (Constants.CurrentUserRole.equals("InvestigatorL1UK") || Constants.CurrentUserRole.equals("InvestigatorL2UK")
                || Constants.CurrentUserRole.equals("SupervisorUK")) {
            System.out.println("Current User:" + Constants.CurrentUserRole);
            if (Element.IsDisplayed(AllCasesPage.button_Reopen)) {
                fail("Re-Open Button displayed for " + Constants.CurrentUserRole);
            } else {
                Allure.step("Re-Open Button not displayed for " + Constants.CurrentUserRole);
            }
        }
        String status = Element.getText(AllCasesPage.label_KeyAction_Case_Status).split(":")[0];
        System.out.println(status);
        if (!status.equals("Closed") && !status.equals("Case QA") && !status.equals("AML Decision Complete - Closed")) {
            CloseCase("Investigation Complete", "CFG-20009 - Workflow action completed.");
        }
        status = Element.getText(AllCasesPage.label_KeyAction_Case_Status).split(":")[0];
        ;

        {
            if (Element.IsDisplayed(AllCasesPage.button_Reopen)) {
                fail("Re-Open Button displayed for " + Constants.CurrentUserRole);
                // CRAFT_Report.LogInfo("Validate Reopen", "Re-Open Button displayed for
                // "+Constants.CurrentUserRole, Status.FAIL);
            } else {
                Allure.step("Re-Open Button not displayed for " + Constants.CurrentUserRole);
                // CRAFT_Report.LogInfo("Validate Reopen", "Re-Open Button not displayed for
                // "+Constants.CurrentUserRole, Status.PASS);
            }
            Constants.CurrentUserRole = "";
        }
    }

    @When("^OpenCase$")
    public void OpenCase() {
        /*
         * String case_ID = Element.getText(AllCasesPage.table_colum_Case_ID);
         * Element.click(AllCasesPage.table_colum_Case_ID, "Case ID " + case_ID);
         * Constants.case_ID = case_ID;
         */

        List<WebElement> consentStatus = Element.GetListOfAllElements(AllCasesPage.table_cell_Case_Consent_Status);
        List<WebElement> case_ID = Element.GetListOfAllElements(AllCasesPage.table_colum_Case_ID);
        Constants.case_ID = Element.getText(AllCasesPage.table_colum_Case_ID);
        try {
            List<WebElement> Lock = Element.GetListOfAllElements(AllAlertsPage.lockSymbol);
            int locksize = Lock.size();
            System.out.println(locksize);
        } catch (Exception e) {
            // TODO: handle exception
        }
        JavascriptExecutor je = (JavascriptExecutor) driver;
        boolean val = false;
        WebElement newEle;
        int x;
        for (int i = 0; i < consentStatus.size(); i++) {
            x = i + 1;
            je.executeScript("arguments[0].scrollIntoView(true);", consentStatus.get(i));
            String status = consentStatus.get(i).getText();
            try {
                try {
                    newEle = driver.findElement(By.xpath("(//*[@class=' ROW_LOCK'])[" + x + "]//img"));
                    val = newEle.isDisplayed();
                } catch (Exception e) {
                    val = false;
                    System.out.println("Not Present " + i);
                    // e.printStackTrace();
                }

                if (val) {
                    System.out.println("present " + i);
                }

            } catch (Exception e) {
                System.out.println("inside exec " + i);
                // e.printStackTrace();
            }

            System.out.println("Stat:" + status);
            if ((!status.contains("Consent")) && (!val)) {
                Constants.case_ID = case_ID.get(i).getText();
                Element.click((By.xpath("//*[@role='row'][" + x + " ]//a")), "Case ID " + Constants.case_ID); // added
                                                                                                                // by
                                                                                                                // BAE
                System.out.println("Case ID is: " + Constants.case_ID); // added by BAE
                break;
            }
        }

    }

    @When("^OpenCaseReadOnly$")
    public void OpenCaseReadOnly() {
        String case_ID = Element.getText(AllCasesPage.table_colum_Case_ID);
        Element.click(AllCasesPage.table_colum_Case_ID, "Case ID " + case_ID);
        Constants.case_ID = case_ID;

    }

    @Then("^LinkCaseToNewMinorGroup$")
    public void LinkCaseToNewMinorGroup() throws InterruptedException {

        String status = Element.getText(AllCasesPage.label_KeyAction_Case_Status).split(":")[0];
        if (status.contains("Closed")) {
            ReopenCase("Additional Information Received", "CFG-20009 - Workflow action completed.");
        }
        if (Constants.CurrentUserRole.equals("InvestigatorL1UK") || Constants.CurrentUserRole.equals("InvestigatorL2UK")
                || Constants.CurrentUserRole.equals("SupervisorUK")
                || Constants.CurrentUserRole.equals("FrontLineManagerUK") || Constants.CurrentUserRole.equals("")) {
            if (!Element.IsDisplayed(AllCasesPage.button_LinkTo_New_Minor_Group)) {
                Allure.step("Link To New Minor group not shown");
                // CRAFT_Report.LogInfo("Validate LinkTo_New_Minor_Group button", "Link To New
                // Minor group not shown to"+Constants.CurrentUserRole, Status.PASS);
            } else {
                fail("Link To New Minor group  shown");
                // CRAFT_Report.LogInfo("Validate LinkTo_New_Minor_Group button", "Link To New
                // Minor group shown to"+Constants.CurrentUserRole, Status.FAIL);

            }
            return;
        } else {
            Actions action = new Actions(driver);
            WebElement collapsible_btn = driver.findElement(AllCasesPage.tab_CaseKeyActions);
            action.moveToElement(collapsible_btn).build().perform();
            Element.click(AllCasesPage.button_LinkTo_New_Minor_Group, "Link to a New Minor Group");
            String groupname = MinorGroupComponents.CreateMinorGroupAndVerify("CFG-20009 - Workflow action completed.");
            Element.click(AllCasesPage.imgbutton_Entities_Dropdown, "Entities Tab");
            Element.click(AllCasesPage.listdropdown_Minor_Groups, "Minor Groups");
            List<WebElement> minorgroup_name = Element.GetListOfAllElements(AllCasesPage.table_cell_MinorGroup_Name);
            boolean found = false;
            for (int i = 0; i < minorgroup_name.size(); i++) {
                String actualminorgroupname = minorgroup_name.get(i).getText();
                System.out.println(actualminorgroupname);
                if (actualminorgroupname.equals(groupname)) {
                    Allure.step("Minor group Validated.");
                    // CRAFT_Report.LogInfo("Validate Minor group creation", "Minor group
                    // Validated.The captured Minor group name is "+actualminorgroupname,
                    // Status.PASS);
                    found = true;
                    break;
                }

            }
            while (Element.IsDisplayed(AllCasesPage.button_Next)) {
                Element.click(AllCasesPage.button_Next, "Next");
                minorgroup_name = Element.GetListOfAllElements(AllCasesPage.table_cell_MinorGroup_Name);
                for (int i = 0; i < minorgroup_name.size(); i++) {
                    String actualminorgroupname = minorgroup_name.get(i).getText();
                    System.out.println(actualminorgroupname);
                    if (actualminorgroupname.equals(groupname)) {
                        Allure.step("Minor group Validated.");
                        // CRAFT_Report.LogInfo("Validate Minor group creation", "Minor group
                        // Validated.The captured Minor group name is "+actualminorgroupname,
                        // Status.PASS);
                        found = true;
                        break;
                    }

                }
            }
            if (found == false) {
                fail("Minor group not created");
                // CRAFT_Report.LogInfo("Validate Minor group creation", "Minor group not
                // created.", Status.FAIL);
            }
        }
    }

    @Then("^LinkCaseFromRelatedCasesTab$")
    public void LinkCaseFromRelatedCasesTab() throws InterruptedException {
        Element.click(AllCasesPage.imgbutton_Entities_Dropdown, "Entities Tab");
        Element.click(AllCasesPage.label_RelatedCases, "Related Cases");
        //CBL2 added by muthu on 30/08/2023
        if (Constants.CurrentUserRole.equals("InvestigatorL1UK") || Constants.CurrentUserRole.equals("InvestigatorL2UK")
                || Constants.CurrentUserRole.equals("SupervisorUK")|| Constants.CurrentUserRole.equals("FrontLineManagerUK")||
                Constants.CurrentUserRole.equals("CBL2")) {
            // Below two lines added by BAE
            String caseID = Element.getText(AllCasesPage.table_colum_Case_ID);
            assertEquals(Constants.case_ID, caseID);
        } else {
            if (!Element.IsDisplayed(AllCasesPage.imgbutton_Link_Case_To_Another_Case)) {
                Allure.step("Link button is not shown or disabled");
                // CRAFT_Report.LogInfo("Verify the Link button", "Link button is not shown or
                // disabled for "+Constants.CurrentUserRole, Status.PASS);
            } else {
                fail("Link button is shown or enabled");
                // CRAFT_Report.LogInfo("Verify the Link button", "Link button is shown or
                // enabled for "+Constants.CurrentUserRole, Status.FAIL);
            }
        }
    }

    @Then("^LinkCaseFromRelatedCasesTab Other User$")
    public void LinkCaseFromRelatedCasesTab_Other_User() throws InterruptedException {
        Element.click(AllCasesPage.imgbutton_Entities_Dropdown, "Entities Tab");
        Element.click(AllCasesPage.label_RelatedCases, "Related Cases");

        {
            if (!Element.IsDisplayed(AllCasesPage.imgbutton_Link_Case_To_Another_Case)) {
                Allure.step("Link button is not shown or disabled");
                // CRAFT_Report.LogInfo("Verify the Link button", "Link button is not shown or
                // disabled for "+Constants.CurrentUserRole, Status.PASS);
            } else {
                fail("Link button is shown or enabled");
                // CRAFT_Report.LogInfo("Verify the Link button", "Link button is shown or
                // enabled for "+Constants.CurrentUserRole, Status.FAIL);
            }
        }
    }

    @Then("^LinkSelectedCaseToCurrentCase$")
    public void LinkSelectedCaseToCurrentCase() throws InterruptedException {
        if (Constants.CurrentUserRole.equals("InvestigatorL1UK") || Constants.CurrentUserRole.equals("InvestigatorL2UK")
                || Constants.CurrentUserRole.equals("SupervisorUK")
                || Constants.CurrentUserRole.equals("FrontLineManagerUK") || Constants.CurrentUserRole.equals("")) {
            Element.javaScriptClick(AllCasesPage.imgbutton_Link_SelectedCaseTo_CurrentCase,
                    "Link selected cases to current case");
            Element.click(AllCasesPage.imgbutton_Go_BackToCase, "Current Case");
            Element.click(AllCasesPage.imgbutton_Entities_Dropdown, "Entities Tab");
//			Element.click(AllCasesPage.label_RelatedCases, "Related Cases"); //commented by BAE
            Element.javaScriptClick(AllCasesPage.label_RelatedCases, "Related Cases"); // added by BAE
            while (Element.IsDisplayed(AllAlertsPage.popup_processing)) {
                Element.waitFor(1000);
            }
            if (Element.IsDisplayed(AllCasesPage.table_RelatedCases_CaseID)) {
                Element.click(AllCasesPage.button_Load_View, "Load View");
                Element.click(AllCasesPage.button_Reset_To_Default_View, "Reset To View");
                String[] cases = Constants.case_ID.split(",");
                for (int i = 0; i < cases.length - 1; i++) {
                    Element.enterText(AllCasesPage.input_Filter_CaseId, "Case Id Filter box", cases[i]);
                    Element.waitForProcessingPopup();
                    String linkedcase_id = Element.getText(AllCasesPage.table_colum_Case_ID);

                    if (cases[i].equals(linkedcase_id)) {
                        Allure.step("Case " + linkedcase_id + " is linked  to the current case");
                        // CRAFT_Report.LogInfo("Validate linked case ", "Case "+linkedcase_id+" is
                        // linked to the current case", Status.PASS);
                    } else {
                        fail("Case " + linkedcase_id + " is not linked  to the current case");
                        // CRAFT_Report.LogInfo("Validate linked case ", "Case "+linkedcase_id+" is not
                        // linked to the current case", Status.FAIL);

                    }
                }
            } else {
                fail("Related/Linked cases not shown to the user");
                // CRAFT_Report.LogInfo("Validate linked case ", "Related/Linked cases not
                // shown to the user", Status.FAIL);
            }
        } else {
            if (!Element.IsDisplayed(AllCasesPage.imgbutton_Link_SelectedCaseTo_CurrentCase)) {
                Allure.step("Link to current case icon is not shown");
                // CRAFT_Report.LogInfo("Verify the Link to current case icon", "Link to current
                // case icon is not shown for "+Constants.CurrentUserRole, Status.PASS);
            } else {
                fail("Link to current case icon is shown");
                // CRAFT_Report.LogInfo("Verify the Link to current case icon", "Link to current
                // case icon is shown for "+Constants.CurrentUserRole, Status.FAIL);
            }
        }
    }

    @Then("^LinkSelectedCaseToCurrentCase Other User$")
    public void LinkSelectedCaseToCurrentCase_Other_User() throws InterruptedException {

        {
            if (!Element.IsDisplayed(AllCasesPage.imgbutton_Link_SelectedCaseTo_CurrentCase)) {
                Allure.step("Link to current case icon is not shown");
                // CRAFT_Report.LogInfo("Verify the Link to current case icon", "Link to current
                // case icon is not shown for "+Constants.CurrentUserRole, Status.PASS);
            } else {
                fail("Link to current case icon is shown");
                // CRAFT_Report.LogInfo("Verify the Link to current case icon", "Link to current
                // case icon is shown for "+Constants.CurrentUserRole, Status.FAIL);
            }
        }
    }

    @Then("^UnlinkCaseFromCurrentCase$")
    public void UnlinkCaseFromCurrentCase() throws InterruptedException {
        Element.click(AllCasesPage.imgbutton_Entities_Dropdown, "Entities Tab");
//		Element.click(AllCasesPage.label_RelatedCases, "Related Cases"); //commented by BAE
        Element.javaScriptClick(AllCasesPage.label_RelatedCases, "Related Cases"); // added by BAE
        Element.waitForProcessingPopup();
        if (Element.IsDisplayed(AllCasesPage.table_RelatedCases_CaseID)) {
            Element.click(AllCasesPage.button_Load_View, "Load View");
            Element.click(AllCasesPage.button_Reset_To_Default_View, "Reset To View");
            Element.waitForProcessingPopup();
            Actions actions = new Actions(driver);
            actions.sendKeys(Keys.ESCAPE);
            actions.build().perform();

            Element.waitFor(2000);
            String[] cases = Constants.case_ID.split(",");
            for (int i = 0; i < cases.length; i++) {
                Element.enterText(AllCasesPage.input_Filter_CaseId, "Case Id Filter box", cases[i]);
                Element.waitForProcessingPopup();
                String unlinkedcase_id = Element.getText(AllCasesPage.table_colum_Case_ID);
                // Element.click(AllCasesPage.imgbutton_Unlink_Case, "Unlink icon");

                WebElement element = driver.findElement(By.xpath("//td[contains(@class,'SOURCE_URL')]//img"));
                JavascriptExecutor executor = (JavascriptExecutor) driver;
                executor.executeScript("arguments[0].click();", element);

                Element.waitFor(8000);
                if (!Element.IsDisplayed(AllCasesPage.imgbutton_Unlink_Case)) {

                    if (cases[i].equals(unlinkedcase_id)) {
                        Allure.step("Case " + unlinkedcase_id + " is unlinked  from the current case");
                        // CRAFT_Report.LogInfo("Validate Unlinking case from current case", "Case
                        // "+unlinkedcase_id+" is unlinked from the current case", Status.PASS);
                    }
                } else {
                    fail("Case " + unlinkedcase_id + " is not unlinked  from the current case");
                    // CRAFT_Report.LogInfo("Validate Unlinking case from current case", "Case
                    // "+unlinkedcase_id+" is not unlinked from the current case", Status.FAIL);
                }
            }
        } else {
            fail("Related cases not shown to the user");
            // CRAFT_Report.LogInfo("Validate Unlinking case from current case", "Relelated
            // cases not shown to the user", Status.FAIL);
        }

    }

    @Then("^UnLinkMinorGroupFromCase$")
    public void UnLinkMinorGroupFromCase() throws InterruptedException {

        Element.click(AllCasesPage.imgbutton_Entities_Dropdown, "Entities Tab");
        Element.click(AllCasesPage.listdropdown_Minor_Groups, "Minor Groups");
        if (Constants.CurrentUserRole.equals("InvestigatorL1UK") || Constants.CurrentUserRole.equals("InvestigatorL2UK")
                || Constants.CurrentUserRole.equals("SupervisorUK")
                || Constants.CurrentUserRole.equals("FrontLineManagerUK")) {
            if (!Element.IsDisplayed(AllMinorGroupPage.imgbutton_LinkCaseToMinorGroup)) {
                Allure.step("Link To New Minor group not shown");
                // CRAFT_Report.LogInfo("Validate Link case to MinorGroup button", "Link To New
                // Minor group not shown to"+Constants.CurrentUserRole, Status.PASS);
            } else {
                fail("Link To New Minor group  shown");
                // CRAFT_Report.LogInfo("Validate Link case to MinorGroup button", "Link To New
                // Minor group shown to"+Constants.CurrentUserRole, Status.FAIL);

            }
            return;
        } else {
            String minor_group = "";
            if (Element.IsDisplayed(AllCasesPage.table_cell_MinorGroup_Name)) {
                minor_group = Element.getText(AllCasesPage.table_cell_MinorGroup_Name);
                Element.click(AllCasesPage.table_cell_MinorGroup_Unlink_icon, "Unlink icon");
            } else {
                LinkCaseToNewMinorGroup();
                minor_group = Element.getText(AllCasesPage.table_cell_MinorGroup_Name);
                Element.click(AllCasesPage.table_cell_MinorGroup_Unlink_icon, "Unlink icon");
            }
            List<WebElement> minorgroup_names = Element.GetListOfAllElements(AllCasesPage.table_cell_MinorGroup_Name);
            boolean found = false;
            if (Element.IsDisplayed(AllCasesPage.table_cell_MinorGroup_Name)) {

                for (int i = 0; i < minorgroup_names.size(); i++) {
                    String actualminorgroupname = minorgroup_names.get(i).getText();
                    System.out.println(actualminorgroupname);
                    if (actualminorgroupname.equals(minor_group)) {
                        fail("Minor group not unlinked");
                        // CRAFT_Report.LogInfo("Validate Minor group Unlinking", "Minor group not
                        // unlinked", Status.FAIL);
                        found = true;
                        break;
                    }
                }
            }
            if (found == false) {
                Allure.step("Minor group " + minor_group + " Unlinked from the case"); // modified by BAE
                // CRAFT_Report.LogInfo("Validate Minor group Unlinking", "Minor group
                // "+minor_group+" Unlinked from the case", Status.PASS);
            }
        }
    }

    @Then("^LinkCaseToNewMinorGroupMassAction \"([^\\\"]*)\"$")
    public void LinkCaseToNewMinorGroupMassAction(String CaseID) throws InterruptedException {
        if (Constants.CurrentUserRole.equals("InvestigatorL1UK") || Constants.CurrentUserRole.equals("InvestigatorL2UK")
                || Constants.CurrentUserRole.equals("SupervisorUK")
                || Constants.CurrentUserRole.equals("FrontLineManagerUK") || Constants.CurrentUserRole.equals("")) {
            if (!Element.IsDisplayed(AllCasesPage.button_LinkTo_New_Minor_Group)) {
                Allure.step("Link To New Minor group not shown");
                // CRAFT_Report.LogInfo("Validate LinkTo_New_Minor_Group button", "Link To New
                // Minor group not shown to"+Constants.CurrentUserRole, Status.PASS);
            } else {

                fail("Link To New Minor group  shown");
                // CRAFT_Report.LogInfo("Validate LinkTo_New_Minor_Group button", "Link To New
                // Minor group shown to"+Constants.CurrentUserRole, Status.FAIL);

            }
        } else {
            Element.click(AllCasesPage.imgbutton_LinkTo_New_MinorGroup, "Link to New Minor Group");
            Constants.MinorGroupName = MinorGroupComponents
                    .CreateMinorGroupAndVerify("CFG-20009 - Workflow action completed.");
            HomePageComponents.NavigateToGroupWorkAndAllMinorGroups();
            AllMinorGroupComponents.SearchMinorGroupsByMinorGroupName("Automation Minor Group");
            Element.click(AllMinorGroupPage.table_column_Name, "Minor Group Name");
            Element.click(AllMinorGroupPage.imgbutton_Cases, "Cases");
            List<WebElement> caseid_list = Element.GetListOfAllElements(AllMinorGroupPage.table_column_Case_ID);
            String caseids = "";
            for (int i = 0; i < caseid_list.size(); i++) {
                caseids = caseids + caseid_list.get(i).getText() + ",";
            }
            if (caseids.contains(CaseID)) {
                Allure.step("Minor group linked to the case.");
                // CRAFT_Report.LogInfo("Validate Minor Group Linking", "Minor group linked to
                // the case.", Status.PASS);
            }
        }

    }

    @Then("^LinkCaseToExistingMinorGroupMassAction \"([^\\\"]*)\"$")
    public void LinkCaseToExistingMinorGroupMassAction(String MinorGroupID) throws InterruptedException {
        /*
         * String
         * status=Element.getText(AllCasesPage.label_KeyAction_Case_Status).split(":")[0
         * ]; if(status.contains("Closed")) { ReopenCase();
         *
         * }
         */
        if (Constants.CurrentUserRole.equals("InvestigatorL1UK") || Constants.CurrentUserRole.equals("InvestigatorL2UK")
                || Constants.CurrentUserRole.equals("SupervisorUK")
                || Constants.CurrentUserRole.equals("FrontLineManagerUK")) {
            if (!Element.IsDisplayed(AllCasesPage.imgbutton_LinkToExisting_MinorGroup)) {
                Allure.step("Link To Existing Minor group not shown");
                // CRAFT_Report.LogInfo("Validate LinkTo_Existing_Minor_Group button", "Link To
                // Existing Minor group not shown to"+Constants.CurrentUserRole, Status.PASS);
            } else {
                fail("Link To Existing Minor group  shown");
                // CRAFT_Report.LogInfo("Validate LinkTo_Existing_Minor_Group button", "Link To
                // Existing Minor group shown to"+Constants.CurrentUserRole, Status.FAIL);

            }
        } else {
            Element.click(AllCasesPage.imgbutton_LinkToExisting_MinorGroup, "Link to Existing Minor Group");
            Element.click(AllMinorGroupPage.button_Clear, "Clear");
            Element.enterText(AllMinorGroupPage.input_Minor_Group_ID, "Minor Group ID", MinorGroupID);
            Element.click(AllMinorGroupPage.button_Search, "Search");
            Constants.MinorGroupName = Element.getText(AllCasesPage.table_cell_MinorGroup_Select).split(": ")[1];
            Element.click(AllCasesPage.table_cell_MinorGroup_Select, "Minor Group Link");
            HomePageComponents.NavigateToGroupWorkAndAllMinorGroups();
            AllMinorGroupComponents.SearchMinorGroupsByMinorGroupName("Automation Minor Group");
            Element.click(AllMinorGroupPage.table_column_Name, "Minor Group Name");
            Element.click(AllMinorGroupPage.imgbutton_Cases, "Cases");
            String case_id[] = Constants.case_ID.split(",");
            for (int i = 0; i < case_id.length; i++) {
                Element.enterText(AllCasesPage.input_Filter_CaseId, "Case ID", case_id[i]);
                while (Element.IsDisplayed(AllAlertsPage.popup_processing)) {
                    Element.waitFor(1000);
                }
                Element.verifyText(AllCasesPage.table_colum_Case_ID, "Case ID", case_id[i]);

            }
        } /*
             * List<WebElement> caseid_list=Element.GetListOfAllElements(AllMinorGroupPage.
             * table_column_Case_ID); String caseids=""; for(int
             * i=0;i<caseid_list.size();i++) {
             * caseids=caseids+caseid_list.get(i).getText()+","; }
             * if(caseids.contains(CRAFT_DB.getData("CaseID"))) {
             * CRAFT_Report.LogInfo("Validate Minor Group Linking",
             * "Minor group linked to the case.", Status.PASS); }
             */

    }

    @Then("^LinkCaseToExistingMinorGroup \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void LinkCaseToExistingMinorGroup(String MinorGroupID, String SuccessMessage) throws Exception {
        if (Constants.CurrentUserRole.equals("InvestigatorL1UK") || Constants.CurrentUserRole.equals("InvestigatorL2UK")
                || Constants.CurrentUserRole.equals("SupervisorUK")
                || Constants.CurrentUserRole.equals("FrontLineManagerUK") || Constants.CurrentUserRole.equals("")) {
            if (!Element.IsDisplayed(AllCasesPage.button_LinkTo_Existing_Minor_Group)) {
                Allure.step("Link To Existing Minor group not shown");
                // CRAFT_Report.LogInfo("Validate LinkTo_Existing_Minor_Group button", "Link To
                // Existing Minor group not shown to"+Constants.CurrentUserRole, Status.PASS);
            } else {
                fail("Link To Existing Minor group  shown");
                // CRAFT_Report.LogInfo("Validate LinkTo_Existing_Minor_Group button", "Link To
                // Existing Minor group shown to"+Constants.CurrentUserRole, Status.FAIL);

            }
        } else {

            Element.click(AllCasesPage.button_LinkTo_Existing_Minor_Group, "Link to an Existing Minor Group");
            Element.click(AllMinorGroupPage.button_Clear, "Clear");
            Element.enterText(AllMinorGroupPage.input_Minor_Group_ID, "Minor Group ID", MinorGroupID);
            Element.click(AllMinorGroupPage.button_Search, "Search");
            String minor_group_name = Element.getText(AllCasesPage.table_cell_MinorGroup_Select).split(": ")[1];
            Element.click(AllCasesPage.table_cell_MinorGroup_Select, "Minor Group Link");
            Element.verifyText(AllCasesPage.label_Success_Message, "Work Flow Action Completed Text", SuccessMessage);
            Element.click(AllCasesPage.imgbutton_Entities_Dropdown, "Entities Tab");
            Element.click(AllCasesPage.listdropdown_Minor_Groups, "Minor Groups");
            List<WebElement> minorgroup_name = Element.GetListOfAllElements(AllCasesPage.table_cell_MinorGroup_Name);
            boolean found = false;
            for (int i = 0; i < minorgroup_name.size(); i++) {
                String actualminorgroupname = minorgroup_name.get(i).getText();
                System.out.println(actualminorgroupname);
                if (actualminorgroupname.equals(minor_group_name)) {
                    Allure.step("Minor group Linked successfully.");
                    // CRAFT_Report.LogInfo("Validate Minor group linking", "Minor group Linked
                    // successfully.The captured Minor group name is "+actualminorgroupname,
                    // Status.PASS);
                    found = true;
                    break;
                }
            }
            if (found == false) {
                fail("Minor group not created.");
                // CRAFT_Report.LogInfo("Validate Minor group creation", "Minor group not
                // created.", Status.FAIL);
            }
        }
        // Element.click(AllCasesPage.table_cell_MinorGroup_Unlink_icon, "Unlink");
    }
    /*
     * public void SelectCaseFromSearchList() {
     * Element.click(AllCasesPage.table_column_Select_Case, "Select Case");
     * Element.verifyText(AllCasesPage.label_Success_Message,
     * "Work Flow Action Completed Text", CRAFT_DB.getData("SuccessMessage"));
     *
     * }
     */

//Below method modified by BAE to exclude Consent cases
    @When("^SelectThreeCase$")
    public void SelectThreeCase() {
        List<WebElement> checkbox_list = Element.GetListOfAllElements(AllCasesPage.table_column_checkBox);
        List<WebElement> caseId_list = Element.GetListOfAllElements(AllCasesPage.table_colum_Case_ID);
        List<WebElement> consentStatus = Element.GetListOfAllElements(AllCasesPage.table_cell_Case_Consent_Status);

        String caseid = Constants.case_ID;
        Constants.case_ID = "";
        int count = 0;
        boolean val = false;
        WebElement newEle;
        int x;
        Element.scrolldown();

        for (int i = 0; i < caseId_list.size(); i++) {
            String status = consentStatus.get(i).getText();
            String case_id = caseId_list.get(i).getText();
            x = i + 1;

            try {
                try {
                    newEle = driver.findElement(By.xpath("(//*[@class=' ROW_LOCK'])[" + x + "]/img"));
                    val = newEle.isDisplayed();

                } catch (Exception e) {
                    val = false;
                    System.out.println("in val exec " + i);
                    // e.printStackTrace();
                }

                if (val) {
                    System.out.println("Ispresent");
                }

            } catch (Exception e) {
                System.out.println("inside exec " + i);
                // e.printStackTrace();
            }

            if ((!case_id.equals(caseid)) && (!status.equals("Consent - Pre Event")) && (!status.equals("Consent"))
                    && (!val)) {

                Element.javaScriptClickWebElement(checkbox_list.get(i), "Check Box of " + case_id); // modified by BAE

                Constants.case_ID = Constants.case_ID + case_id + ",";
                count++;
            }
            if (count == 3) {
                break;
            }

        }

    }

    @When("^SelectOneCase$")
    public void SelectOneCase() {
        Element.waitFor(5000);

        List<WebElement> checkbox_list = Element.GetListOfAllElements(AllCasesPage.table_column_checkBox);
        List<WebElement> caseId_list = Element.GetListOfAllElements(AllCasesPage.table_colum_Case_ID);
        List<WebElement> consentStatus = Element.GetListOfAllElements(AllCasesPage.table_cell_Case_Consent_Status);
        Element.scrolldown();
        boolean val = false;
        WebElement newEle;
        int x;
        for (int i = 0; i < consentStatus.size(); i++) {
            x = i + 1;
            String status = consentStatus.get(i).getText();
            String case_id = caseId_list.get(i).getText();
            try {
                try {
                    newEle = driver.findElement(By.xpath("(//*[@class=' ROW_LOCK'])[" + x + "]/img"));
                    val = newEle.isDisplayed();
                } catch (Exception e) {
                    val = false;
                    System.out.println("in val exec " + i);
                    // e.printStackTrace();
                }

                if (val) {
                    System.out.println("Ispresent");
                }

            } catch (Exception e) {
                System.out.println("inside exec " + i);
                // e.printStackTrace();
            }

            System.out.println("Stat:" + status);
            if ((!status.equals("Consent - Pre Event")) && (!status.equals("Consent")) && (!val)
                    && (!case_id.equals(Constants.case_ID))) {

                Element.javaScriptClickWebElement(checkbox_list.get(i), "Check Box of " + case_id);
                Constants.case_ID = "";
                Constants.case_ID = case_id;
                break;
            }
        }

        /*
         * List<WebElement> checkbox_list =
         * Element.GetListOfAllElements(AllCasesPage.table_column_checkBox);
         * List<WebElement> caseId_list =
         * Element.GetListOfAllElements(AllCasesPage.table_colum_Case_ID);
         *
         * for (int i = 0; i < 2; i++) { String case_id = caseId_list.get(i).getText();
         * if (!case_id.equals(Constants.case_ID)) { // checkbox_list.get(i).click();
         * Element.clickWebElement(checkbox_list.get(i), "Check Box of " + case_id);
         * Constants.case_ID = ""; Constants.case_ID = case_id; break; } }
         */
    }

    @When("^ValidateCustomerDetailsInCase$")
    public void ValidateCustomerDetailsInCase() throws InterruptedException {
        // Element.click(AllCasesPage.imgbutton_Subjects_Dropdown, "Subject Tab");
        // //commented by BAE
        Element.javaScriptClick(AllCasesPage.imgbutton_Subjects_Dropdown, "Subject Tab"); // added by BAE
        Element.click(AllCasesPage.listdropdown_Customers, "Customers");

        String[] customers = Constants.Customers.split(",");
        System.out.println("Customers:" + customers);
        for (int i = 0; i < customers.length; i++) {
            Element.enterText(AllCasesPage.input_Customer_id_filterBox, "Customer ID", customers[i]);
            while (Element.IsDisplayed(AllAlertsPage.popup_processing)) {
                Element.waitFor(1000);
            }
            Element.verifyText(CustomersPage.tablecell_CutomerID, "Customer ID", customers[i]);
        }
        Constants.Customers = "";

    }

    @When("^ValidateAccountDetailsInCase$")
    public void ValidateAccountDetailsInCase() throws InterruptedException {
        // Element.click(AllCasesPage.imgbutton_Entities_Dropdown, "Entities Tab");
        // //commented by BAE
        Element.javaScriptClick(AllCasesPage.imgbutton_Entities_Dropdown, "Entities Tab"); // added by BAE
        Element.click(AllCasesPage.listdropdown_Accounts, "Accounts");

        String[] accounts = Constants.Accounts.split("\\|");
        System.out.println("Accounts:" + accounts);
        for (int i = 0; i < accounts.length; i++) {
            Element.enterText(AllCasesPage.input_Account_filterBox, "Account ID", accounts[i]);
            while (Element.IsDisplayed(AllAlertsPage.popup_processing)) {
                Element.waitFor(500);
            }
            Element.verifyText(AccountsPage.table_cell_AccountID, "Account ID", accounts[i]);
        }

    }

    @When("^ValidateAssociatedPartyInCase$")
    public void ValidateAssociatedPartyInCase() throws InterruptedException {

        Element.javaScriptClick(AllCasesPage.imgbutton_Subjects_Dropdown, "Subjects Tab"); // added by BAE
        Element.click(AllCasesPage.listdropdown_AssociatedParties, "Other Associated Parties");

        String[] associatedparties = Constants.AssociatedPartyName.split(",");
        System.out.println("Parties:" + associatedparties);
        for (int i = 0; i < associatedparties.length; i++) {
            Element.enterText(AllCasesPage.input_AssociatedPartyName_filterBox, "Associated Party Name",
                    associatedparties[i]);
            while (Element.IsDisplayed(AllAlertsPage.popup_processing)) {
                Element.waitFor(1000);
            }
            Element.verifyText(AssociatedPartiesPage.table_cell_Name, "Associated Party Name", associatedparties[i]);
        }

        Constants.AssociatedPartyName = "";
    }

    @Then("^AssignCase \"([^\\\"]*)\"$")
    public void AssignCase(String Name) throws InterruptedException {

        if (Constants.CurrentUserRole.equals("InvestigatorL1UK") || Constants.CurrentUserRole.equals("InvestigatorL2UK")
                || Constants.CurrentUserRole.equals("SupervisorUK")
                || Constants.CurrentUserRole.equals("FrontLineManagerUK")
                || Constants.CurrentUserRole.equals("TeamManagerUK")) {
            System.out.println("Current User = " + Constants.CurrentUserRole);
            if (Element.IsDisplayed(AllAlertsPage.button_Assign)) {
                Element.click(AllAlertsPage.button_Assign, "Assign Button");
                Element.enterText(AllAlertsPage.input_UserName, "User Name", Name);
                Element.click(AllAlertsPage.btn_Search, "Search");
                String username = Name;
                Element.click(AllAlertsPage.link_UserName_SearchResult, "User name:" + username);
                // Element.select(AllAlertsPage.dropdown_Reason, "Reason", "Other");
                Element.enterText(AllAlertsPage.text_area_Comment, "Comment", "Assigning this case to another user");
                Element.click(AllAlertsPage.btn_Save, "Save");
            } else {
                fail("Assign button button not shown in KeyAction section");
                // CRAFT_Report.LogInfo("Validate Assign case Key Action", "Assign button button
                // not shown in KeyAction section", Status.FAIL);
            }
        } else {
            if (Element.IsDisplayed(AllAlertsPage.button_Assign)) {
                fail(Constants.CurrentUserRole + " have permission to  assign case"); // modified by BAE
                // CRAFT_Report.LogInfo("Validate Assign case KeyAction",
                // ""+Constants.CurrentUserRole+" have permission to assign case", Status.FAIL);
            } else {
                Allure.step(Constants.CurrentUserRole + " have permission to  assign case"); // modified by BAE
                // CRAFT_Report.LogInfo("Validate Assign case KeyAction",
                // ""+Constants.CurrentUserRole+" have permission to assign case", Status.PASS);
            }
        }
    }

    @Then("^AssignCaseMassAction \"([^\\\"]*)\"$")
    public void AssignCaseMassAction(String Name) throws InterruptedException {

        if (Constants.CurrentUserRole.equals("SupervisorUK") || Constants.CurrentUserRole.equals("FrontLineManagerUK")
                || Constants.CurrentUserRole.equals("TeamManagerUK")) {
            Element.click(AllAlertsPage.button_Assign, "Assign Button");
            Element.enterText(AllAlertsPage.input_UserName, "User Name", Name);
            Element.click(AllAlertsPage.btn_Search, "Search");
            String username = Name;
            Element.click(AllAlertsPage.link_UserName_SearchResult, "User name:" + username);
            // Element.select(AllAlertsPage.dropdown_Reason, "Reason", "Other");
            Element.enterText(AllAlertsPage.text_area_Comment, "Comment", "Assigning this case to another user");
            Element.click(AllAlertsPage.btn_Save, "Save");
        } else if (Constants.CurrentUserRole.equals("InvestigatorL1UK")
                || Constants.CurrentUserRole.equals("InvestigatorL2UK")) {
            if (!Element.IsDisplayed(AllAlertsPage.button_Assign)) {
                Allure.step(Constants.CurrentUserRole + " doesn't have permission to mass assign"); // modified
                                                                                                            // by BAE
                // CRAFT_Report.LogInfo("Validate Mass Assign case",
                // ""+Constants.CurrentUserRole+" doesn't have permission to mass assign",
                // Status.PASS);
            } else {
                fail(Constants.CurrentUserRole + "  have permission to mass assign"); // modified by BAE
                // CRAFT_Report.LogInfo("Validate Mass Assign case",
                // ""+Constants.CurrentUserRole+" have permission to mass assign", Status.FAIL);

            }
        }

    }

    @When("^VerifyAssignCase \"([^\\\"]*)\"$")
    public void VerifyAssignCase(String Name) {

        String cases[] = Constants.case_ID.split(",");
        for (int i = 0; i < cases.length; i++) {
            Element.click(AllCasesPage.Clear_btn, "Clear button");
            Element.enterText(AllCasesPage.input_Case_ID, "Case ID", cases[i]);
            System.out.println(cases[i]);
            Element.click(AllCasesPage.Serach_btn, "Search");
            Element.verifyText(AllCasesPage.table_column_Assigned_To, "Assigned To", Name);
        }
        Constants.case_ID = "";
    }

    @Then("^ValidateTransactionDetailsInCase$")
    public void ValidateTransactionDetailsInCase() {

        Element.click(AllCasesPage.imgbutton_Entities_Dropdown, "Entities Tab");
        Element.click(AllCasesPage.listdropdown_Transactions, "Transactions");
        List<WebElement> transaction_list = Element.GetListOfAllElements(AllAlertsPage.table_cell_Transaction_ID);
        System.out.println(transaction_list.size());
        for (int i = 0; i < transaction_list.size(); i++) {
            if (transaction_list.size() == 1) {
                transactions = transaction_list.get(i).getText();
            } else {
                transactions = transaction_list.get(i).getText() + "|";
            }
        }
        if (Constants.Transactions.equals(transactions)) {
            Allure.step("Transaction IDs Validated.The captured");
            // CRAFT_Report.LogInfo("Validate Transaction IDs", "Transaction IDs
            // Validated.The captured Transaction IDs are "+customers, Status.PASS);
        } else {
            fail("All Transaction details not displayed in case");
            // CRAFT_Report.LogInfo("Validate Transaction IDs", "All Transaction details not
            // displayed in case .The captured Transaction IDs are "+customers,
            // Status.FAIL);
        }
    }

    @Then("^CaseQAReview$")
    public void CaseQAReview() throws InterruptedException {

        System.out.println("Current User = " + Constants.CurrentUserRole);
        if (Constants.CurrentUserRole.equals("QualityCheckingUK")) {
            if (Element.IsDisplayed(AllCasesPage.button_CaseQAReview)) {
                Element.click(AllCasesPage.button_CaseQAReview, "QA Review ");
                Element.verifyTextContains(AllCasesPage.label_KeyAction_Case_Status, "Case Status", "Case QA");
                Allure.step("QA Review action is performed for the case ");
            } else {
                fail("QA Review button not shown to the user (" + Constants.CurrentUserRole + ") as expected");
            }
        }
    }

    @Then("^CaseQAReview Other User$")
    public void CaseQAReview_Other_User() throws InterruptedException {
        if (!Constants.CurrentUserRole.equals("QualityCheckingUK")) {
            System.out.println("Current User = " + Constants.CurrentUserRole);
            System.out.println(Element.IsDisplayed(AllCasesPage.button_CaseQAReview));
            if (Element.IsDisplayed(AllCasesPage.button_CaseQAReview) == false) {
                Allure.step(
                        "QA Review button not shown to the user (" + Constants.CurrentUserRole + ") as expected");
            } else {
                fail("QA Review button is shown to the user");
            }
        }
    }

    @Then("^ChangeCaseTypeAndSubType$")
    public void ChangeCaseTypeAndSubType() throws InterruptedException {
        if (Constants.CurrentUserRole.equals("InvestigatorL1UK") || Constants.CurrentUserRole.equals("InvestigatorL2UK")
                || Constants.CurrentUserRole.equals("SupervisorUK")
                || Constants.CurrentUserRole.equals("FrontLineManagerUK") || Constants.CurrentUserRole.equals("")) {
            Element.enterText(CreateCasePage.input_Due_Date, "Due Date", Get.GetFutureDate());
            Element.click(CreateCasePage.button_Update_Case_Details, "Update Case Details");
            String caseType = Element.getText(CreateCasePage.label_type_subType);
            Element.click(AllCasesPage.btn_change_case_type, "Change Case Type");
            Element.click(CreateCasePage.dropdown_type_subType, "Select Type dropdown menu");
            String type = "";
            if (caseType.equals("AML - Suspicious Activity")) {
                Element.select(CreateCasePage.dropdown_type_subType, "Select Domain Id", "AML - Manual SAR");
                type = "AML - Manual SAR";
            } else {
                Element.select(CreateCasePage.dropdown_type_subType, "Select Domain Id", "AML - Suspicious Activity");
                type = "AML - Suspicious Activity";
            }
            Element.click(CreateCasePage.button_Continue, "Click Continue");
            Element.click(CreateCasePage.button_Save, "Save");
            String newCaseType = Element.getText(CreateCasePage.label_type_subType);
            if (type.equals(newCaseType)) {
                Allure.step("The Case Type/Subtype has  been changed");
                // CRAFT_Report.LogInfo("Change Case Type", "The Case Type/Subtype has been
                // changed", Status.PASS);
            }

            else {
                fail("The Case Type/Subtype has not been changed");
                // CRAFT_Report.LogInfo("Change Case Type", "The Case Type/Subtype has not been
                // changed", Status.FAIL);
            }
        }

        else {
            if (!Element.IsDisplayed(AllCasesPage.btn_change_case_type)) {
                Allure.step("Change Case Type button is not shown or disabled");
                // CRAFT_Report.LogInfo("Verify the Change Case Type button", "Change Case Type
                // button is not shown or disabled for "+Constants.CurrentUserRole,
                // Status.PASS);
            } else {

                fail("Change Case Type button is shown");
                // CRAFT_Report.LogInfo("Verify the Change Case Type button", "Change Case Type
                // button is shown or enabled for "+Constants.CurrentUserRole, Status.FAIL);
            }
        }

    }

    @Then("^ChangeCaseTypeAndSubType Other User$")
    public void ChangeCaseTypeAndSubType_Other_User() throws InterruptedException {

        {
            if (!Element.IsDisplayed(AllCasesPage.btn_change_case_type)) {
                Allure.step("Change Case Type button is not shown or disabled");
                // CRAFT_Report.LogInfo("Verify the Change Case Type button", "Change Case Type
                // button is not shown or disabled for "+Constants.CurrentUserRole,
                // Status.PASS);
            } else {

                fail("Change Case Type button is shown");
                // CRAFT_Report.LogInfo("Verify the Change Case Type button", "Change Case Type
                // button is shown or enabled for "+Constants.CurrentUserRole, Status.FAIL);
            }
        }

    }

//Below method is modified by BAE for testdata
    @When("^LinkAssociatedPartyToCaseViaTreeView \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void LinkAssociatedPartyToCaseViaTreeView(String AssociatedPartyFirstName, String AssociatedPartyLastName,
            String SuccessMessage) throws InterruptedException, IOException, ParseException, Throwable {
        // String associatedPartyName = AssociatedPartyFirstName + " " +
        // AssociatedPartyLastName;
        // Constants.AssociatedPartyName = associatedPartyName;
        Element.verifyText(AllCasesPage.link_Assemble_and_Case_Info, "Assemble and View Case Information",
                "Assemble and View Case Information");
        // Element.click(AllCasesPage.imgbutton_Subjects_Dropdown , "Subjects");
        Element.click(AllCasesPage.imgbutton_Subjects_Dropdown, "Subjects");
        Element.click(AllCasesPage.listdropdown_AssociatedParties, "Other Associated Parties");
        Element.click(AllCasesPage.btn_treeview_LinkAssociatedPartyToCase, "Link Associated Party");
        Element.click(AssociatedPartiesPage.button_Clear, "Clear");
        Constants.AP_Details = true;
        JsonHandling.readJSON();
        String associatedPartyName=null;
        if(AssociatedPartyFirstName.equals("")) {
             associatedPartyName = Constants.getAssociatedPartyFirstName() + " "
                    + Constants.getAssociatedPartyLastName();
        }else {
         associatedPartyName = AssociatedPartyFirstName + " "
                + AssociatedPartyLastName;
        }
        Element.enterText(AssociatedPartiesPage.input_Associated_PartyName, "Associated_PartyName",
                associatedPartyName);
        Constants.AssociatedPartyName = associatedPartyName;
        Element.click(AssociatedPartiesPage.button_Search, "Search");
        Element.click(AssociatedPartiesPage.table_cell_Name, "Associated_PartyName");
        Element.verifyText(AllCasesPage.label_Success_Message, "Success Message", SuccessMessage);

    }

    @When("^LinkAssociatedPartyToCaseViaTreeView To Other User$")
    public void LinkAssociatedPartyToCaseViaTreeView_To_Other_User() throws InterruptedException {

        if (!Element.IsDisplayed(AllCasesPage.imgbutton_LinkAssociatedParty)) {
            Allure.step("LinkAssociatedParty is NOT shown");

        } else {
            fail("LinkAssociatedParty is shown");
        }

    }

    @When("^LinkCustomerToCaseViaTreeView \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void LinkCustomerToCaseViaTreeView(String CustomerID, String SuccessMessage) {
        Element.verifyText(AllCasesPage.link_Assemble_and_Case_Info, "Assemble and View Case Information",
                "Assemble and View Case Information");
        // Element.click(AllCasesPage.imgbutton_Subjects_Dropdown , "Subjects");
        Element.click(AllCasesPage.imgbutton_Subjects_Dropdown, "Subjects");
        // Element.click(AllCasesPage.listdropdown_Customers, "Customers");
        Element.click(AllCasesPage.btn_treeview_LinkCustomerToCase, "Link Customer To Case");
        Element.enterText(CustomersPage.input_Customer_ID, "Customer ID", CustomerID);
        Constants.Customers = CustomerID;
        Element.click(CustomersPage.button_search, "Search");
        Element.click(CustomersPage.tablecell_select_Customer, "Customer Name");
        Element.verifyTextContains(AllCasesPage.label_Success_Message, "Success Message", SuccessMessage);
    }

    @Then("^SendEmail$")
    public void SendEmail() throws InterruptedException {
        if (Constants.CurrentUserRole.equals("InvestigatorL1UK") || Constants.CurrentUserRole.equals("InvestigatorL2UK")
                || Constants.CurrentUserRole.equals("SupervisorUK")
                || Constants.CurrentUserRole.equals("FrontLineManagerUK") || Constants.CurrentUserRole.equals("")) {
            if (!Element.IsDisplayed(AllCasesPage.imgbutton_SendEmail)
                    && Element.IsDisplayed(AllCasesPage.link_Email_Application)) {
                Allure.step("Email Application hyperlink is  shown");
                // CRAFT_Report.LogInfo("Validate Send Email Permission", "Email Application
                // hyperlink is shown for "+Constants.CurrentUserRole, Status.PASS);

            }
            /*
             * Element.click(AllCasesPage.imgbutton_SendEmail, "Send Email"); if
             * (Element.IsDisplayed(AllAlertsPage.hyperlink_ActionComment)) {
             * Element.enterText(AllAlertsPage.text_area_Comment, "Comment",
             * CRAFT_DB.getData("CASE_DESCRIPTION")); Element.click(AllAlertsPage.btn_Save,
             * "Save");
             *
             * } Element.enterText(AllCasesPage.input_Email_To, "Email To",
             * CRAFT_DB.getData("CASE_DESCRIPTION"));
             * Element.enterText(AllCasesPage.input_Email_Body, "Email Body",
             * CRAFT_DB.getData("CASE_DESCRIPTION")); String input =
             * Element.getTextByValue(AllCasesPage.input_Email_Subject).split(" ")[1];
             * System.out.println(input); Constants.case_ID = input;
             * Constants.alert_ID=input; Element.click(NotificationPage.button_Send,
             * "Send"); Element.verifyText(CreateCasePage.label_sucess_message,
             * "Verify Success Message", CRAFT_DB.getData("SuccessMessage"));
             */
        } else {
            if (!Element.IsDisplayed(AllCasesPage.imgbutton_SendEmail)
                    && !Element.IsDisplayed(AllCasesPage.link_Email_Application)) {
                Allure.step("Email Application hyperlink is not shown");
                // CRAFT_Report.LogInfo("Validate Send Email Permission", "Email Application
                // hyperlink is not shown for "+Constants.CurrentUserRole, Status.PASS);
            } else {
                fail("Email Application hyperlink/icon is shown");
                // CRAFT_Report.LogInfo("Validate Send Email Permission", "Email Application
                // hyperlink/icon is shown for "+Constants.CurrentUserRole, Status.FAIL);
            }
        }

    }

    @Then("^SendEmailOther User$")
    public void SendEmail_Other_User() throws InterruptedException {

        {
            if (!Element.IsDisplayed(AllCasesPage.imgbutton_SendEmail)
                    && !Element.IsDisplayed(AllCasesPage.link_Email_Application)) {
                Allure.step("Email Application hyperlink is not shown");
                // CRAFT_Report.LogInfo("Validate Send Email Permission", "Email Application
                // hyperlink is not shown for "+Constants.CurrentUserRole, Status.PASS);
            } else {
                fail("Email Application hyperlink/icon is shown");
                // CRAFT_Report.LogInfo("Validate Send Email Permission", "Email Application
                // hyperlink/icon is shown for "+Constants.CurrentUserRole, Status.FAIL);
            }
        }

    }

    @Then("^SendEmailMassAction$")
    public void SendEmailMassAction() throws InterruptedException {
        /*
         * //if(Constants.CurrentUserRole.equals("InvestigatorL1UK")||Constants.
         * CurrentUserRole.equals("InvestigatorL2UK")||Constants.CurrentUserRole.equals(
         * "SupervisorUK")) if(Constants.CurrentUserRole.equals("FrontLineManagerUK")) {
         * Element.click(AllCasesPage.imgbutton_SendEmail, "Send Email"); if
         * (Element.IsDisplayed(AllAlertsPage.hyperlink_ActionComment)) {
         * Element.enterText(AllAlertsPage.text_area_Comment, "Comment",
         * CRAFT_DB.getData("CASE_DESCRIPTION")); Element.click(AllAlertsPage.btn_Save,
         * "Save");
         *
         * }
         *
         * Element.enterText(AllCasesPage.input_Email_To, "Email To",
         * CRAFT_DB.getData("CASE_DESCRIPTION"));
         * Element.enterText(AllCasesPage.input_Email_Body, "Email Body",
         * CRAFT_DB.getData("CASE_DESCRIPTION")); String input =
         * Element.getTextByValue(AllCasesPage.input_Email_Subject).split(" ")[1];
         * System.out.println(input); Constants.case_ID = input;
         * Constants.alert_ID=input; Element.click(NotificationPage.button_Send,
         * "Send"); Element.verifyText(CreateCasePage.label_sucess_message,
         * "Verify Success Message", CRAFT_DB.getData("SuccessMessage")); } else {
         */
        if (!Element.IsDisplayed(AllCasesPage.imgbutton_SendEmail)) {

            Allure.step(Constants.CurrentUserRole + " doesn't have access for send email mass action "); // modified
                                                                                                                    // by
                                                                                                                    // BAE
            // CRAFT_Report.LogInfo("Validate Send Email Mass Action",
            // Constants.CurrentUserRole+" doesn't have access for send email mass action ",
            // Status.PASS);
        } else {

            fail(Constants.CurrentUserRole + " has access for send email mass action"); // modified by BAE
            // CRAFT_Report.LogInfo("Validate Send Email Mass Action",
            // Constants.CurrentUserRole+" has access for send email mass action ",
            // Status.FAIL);

        }

        // }

    }

    @Then("^SendEmailMassActionCase$")
    public void SendEmailMassActionCase() throws InterruptedException {
        /*
         * if(Constants.CurrentUserRole.equals("InvestigatorL1UK")||Constants.
         * CurrentUserRole.equals("InvestigatorL2UK")||Constants.CurrentUserRole.equals(
         * "SupervisorUK")||Constants.CurrentUserRole.equals("FrontLineManagerUK")) {
         * Element.click(AllCasesPage.imgbutton_SendEmail, "Send Email"); if
         * (Element.IsDisplayed(AllAlertsPage.hyperlink_ActionComment)) {
         * Element.enterText(AllAlertsPage.text_area_Comment, "Comment",
         * CRAFT_DB.getData("CASE_DESCRIPTION")); Element.click(AllAlertsPage.btn_Save,
         * "Save");
         *
         * }
         *
         * Element.enterText(AllCasesPage.input_Email_To, "Email To",
         * CRAFT_DB.getData("CASE_DESCRIPTION"));
         * Element.enterText(AllCasesPage.input_Email_Body, "Email Body",
         * CRAFT_DB.getData("CASE_DESCRIPTION")); String input =
         * Element.getTextByValue(AllCasesPage.input_Email_Subject).split(" ")[1];
         * System.out.println(input); Constants.case_ID = input;
         * Constants.alert_ID=input; Element.click(NotificationPage.button_Send,
         * "Send"); Element.verifyText(CreateCasePage.label_sucess_message,
         * "Verify Success Message", CRAFT_DB.getData("SuccessMessage")); } else {
         */
        if (!Element.IsDisplayed(AllCasesPage.imgbutton_SendEmail)) {

            Allure.step(Constants.CurrentUserRole + " doesn't have access for send email mass action"); // modified
                                                                                                                // by
                                                                                                                // BAE
            // CRAFT_Report.LogInfo("Validate Send Email Mass Action",
            // Constants.CurrentUserRole+" doesn't have access for send email mass action ",
            // Status.PASS);
        } else {

            fail(Constants.CurrentUserRole + " has access for send email mass action"); // modified by BAE
            // CRAFT_Report.LogInfo("Validate Send Email Mass Action",
            // Constants.CurrentUserRole+" has access for send email mass action ",
            // Status.FAIL);

        }

        // }

    }

    @Then("^VerifyEmail \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void VerifyEmail(String Name, String CUSTOMER_NAME) {
        List<WebElement> emailtable = driver.findElements(AllCasesPage.table_cell_Email_Author);
        boolean outboundauthorfound = false;
        for (int j = 0; j < 2; j++) {
            String author = emailtable.get(j).getText();
            if (author.contains(Name)) {
                outboundauthorfound = true;
                break;
            }

        }
        if (outboundauthorfound) {
            Allure.step("Outbound email validated");
            // CRAFT_Report.LogInfo("Validate Outbound email", "Outbound email validated",
            // Status.PASS);
        } else {

            fail("Outbound email not validated");
            // CRAFT_Report.LogInfo("Validate Outbound email", "Outbound email not
            // validated", Status.FAIL);

        }
        Element.waitFor(60000);
        Element.click(AllCasesPage.imgbutton_Refresh, "Refresh");

        List<WebElement> emailtable1 = driver.findElements(AllCasesPage.table_cell_Email_Author);
        boolean inboundauthorfound = false;
        for (int j = 0; j < 2; j++) {
            String author = emailtable1.get(j).getText();
            if (author.contains(CUSTOMER_NAME)) {
                inboundauthorfound = true;
                break;
            }

        }
        if (inboundauthorfound) {
            Allure.step("Inbound email validated");
            // CRAFT_Report.LogInfo("Validate Inbound email", "Inbound email validated",
            // Status.PASS);
        } else {

            fail("Inbound email not validated");
            // CRAFT_Report.LogInfo("Validate Inbound email", "Inbound email not validated",
            // Status.FAIL);

        }
    }

//New function added by BAE to save Cases created by TestData FF
    @Then("^SaveCaseIDToJSON$")
    public void SaveCaseIDToJSON() throws InterruptedException, IOException, ParseException, Throwable {
        Element.click(AllCasesPage.Clear_btn, "Clear");
        Element.click(AllCasesPage.input_Created_Between_From, "Created From Date");
        Element.click(AllCasesPage.btn_Calendar_Today, "Today");
//		Constants.CreatedFrom = Element.getTextByValue(AllCasesPage.input_Created_Between_From);
//		System.out.println(Constants.CreatedFrom);
        Element.click(AllCasesPage.input_Created_Between_To, "Created To Date");
        Element.click(AllCasesPage.btn_Calendar_Today, "Today");
        Constants.CreatedTo = Element.getTextByValue(AllCasesPage.input_Created_Between_To);
        System.out.println(Constants.CreatedTo);
        Element.enterText(AllCasesPage.input_Alternative_Identifier, "Alternate Identifier", "%Auto Case%");
        Element.click(AllCasesPage.Serach_btn, "Search");
        while (Element.IsDisplayed(AllCasesPage.popup_processing)) {
            Element.waitFor(1000);
        }
        if (!Element.IsDisplayed(AllCasesPage.table_column_Alternate_ID)) {
            Element.click(AllCasesPage.button_plus_minus_columns, "+/- Columns");
            Element.javaScriptClick(AllCasesPage.checkbox_AlternateID, "Alternate Identifier");
        }
        List<WebElement> alternate_identifier = driver.findElements(AllCasesPage.table_column_Alternate_ID);
        List<WebElement> case_id = driver.findElements(AllCasesPage.table_colum_Case_ID);
        List<WebElement> case_name = driver.findElements(AllCasesPage.table_Colum_Case_Name);
        System.out.println(alternate_identifier.size());
//		boolean type_found = false;
        Constants.case_ID = "";
        for (int i = 0; i < alternate_identifier.size(); i++) {
            String case_altid = alternate_identifier.get(i).getText();
            String caseName = case_name.get(i).getText();
//			if (caseName.startsWith("Automation Case") && case_altid.startsWith("Auto Case")) {
            if (case_altid.startsWith("Auto Case")) {
//				type_found = true;
                String CaseID = case_id.get(i).getText();
                Constants.case_ID = Constants.case_ID + CaseID + ",";
//				if (Element.IsEnabled(AllCasesPage.btn_NextPage))
//					Element.click(AllCasesPage.btn_NextPage, "Next Page");
            } else {
                System.out.println("Automation Cases not found");

            }
        }
        System.out.println("CaseID"+Constants.case_ID);
        JsonHandling.writeJSON();

    }

    // New function added by BAE to set status of Cases created by TestData FF to
    // Closed
    @When("^SetCaseToClosedState \"([^\"]*)\"$")
    public void SetCaseToClosedState(String SuccessMessage)
            throws InterruptedException, IOException, ParseException, Throwable {
        Element.waitFor(5000);
        Element.click(AllCasesPage.Clear_btn, "Clear");
        boolean details_found = false;
        try {

            for (int i = 6; i < 9; i++) {
                Constants.case_ID = "CaseID " + i;
                Constants.Case_Details = true;
                JsonHandling.readJSON();
                String Case_ID = Constants.getCase_ID();
                System.out.println(Case_ID);
                details_found = true;
                Element.enterText(AllCasesPage.input_Case_ID, "Case ID", Case_ID);
                Element.click(AllCasesPage.Serach_btn, "Search");
                if (!Element.getText(AllCasesPage.table_column_Staus).equalsIgnoreCase("Closed")) {
                    Element.click(AllCasesPage.table_colum_Case_ID, "Case ID");
                    Actions action = new Actions(driver);
                    WebElement collapsible_btn = driver.findElement(AllCasesPage.tab_CaseKeyActions);
                    action.moveToElement(collapsible_btn).perform();
                    Element.click(AllCasesPage.button_Close, "Close");
                    Element.select(AllCasesPage.dropdown_Reason, "Reason", "Investigation Complete");
                    Element.enterText(AllCasesPage.textarea_Comment_Close_case, "Comment",
                            "Closing this automation case");
                    Element.click(AllCasesPage.button_Save, "Save");
                    Element.verifyText(AllCasesPage.label_Success_Message, "Work Flow Action Completed Text",
                            SuccessMessage);
                    String status = Element.getText(AllCasesPage.label_KeyAction_Case_Status).split(":")[0];
                    if (status.contains("Closed")) {
                        Allure.step("Status Validated successfully and it is Closed");

                    } else {
                        fail("Status Validated and not changed to Closed");

                    }
                    Element.click(AllAlertsPage.button_Back1, "Back Button");
                }
            }
        } catch (IOException e) {
            e.printStackTrace();

        }
        if (details_found == true) {
            Allure.step("Cases found in JSON file");
        } else {
            fail("Cases NOT found in JSON file");
        }
    }

    // New function added by BAE to set status of Cases created by TestData FF to
    // Case QA
    @When("^SetCaseToCaseQAState \"([^\"]*)\"$")
    public void SetCaseToCaseQAState(String SuccessMessage)
            throws InterruptedException, IOException, ParseException, Throwable {
        Element.click(AllCasesPage.Clear_btn, "Clear");
        boolean details_found = false;
        try {

            for (int i = 7; i < 9; i++) {
                Constants.case_ID = "CaseID " + i;
                Constants.Case_Details = true;
                JsonHandling.readJSON();
                String Case_ID = Constants.getCase_ID();
                System.out.println(Case_ID);
                details_found = true;
                Element.enterText(AllCasesPage.input_Case_ID, "Case ID", Case_ID);
                Element.click(AllCasesPage.Serach_btn, "Search");
                if (!Element.getText(AllCasesPage.table_column_Staus).equalsIgnoreCase("Case QA")) {
                    Element.click(AllCasesPage.table_colum_Case_ID, "Case ID");
                    CaseQAReview();
                    Element.verifyText(AllCasesPage.label_Success_Message, "Work Flow Action Completed Text",
                            SuccessMessage);
                    String status = Element.getText(AllCasesPage.label_KeyAction_Case_Status).split(":")[0];
                    if (status.equals("Case QA")) {
                        Allure.step("Status Validated successfully and it is Case QA");
                        // CRAFT_Report.LogInfo("Validate case Status", "Status Validated sucessfully
                        // and it is Closed", Status.PASS);
                    } else {
                        fail("Status Validated and not changed to Case QA");
                        // CRAFT_Report.LogInfo("Validate case Status", "Status Validated and not
                        // changed to Closed.Current Status is "+status, Status.FAIL);
                    }
                    Element.click(AllAlertsPage.button_Back1, "Back Button");
                }
            }
        } catch (IOException e) {
            e.printStackTrace();

        }
        if (details_found == true) {
            Allure.step("Cases found in JSON file");
        } else {
            fail("Cases NOT found in JSON file");
        }
    }

    // ----->17thMay2022 Author-------------->Prasanth
    @When("^SearchCaseByTypeOrSubTypeAndStatus \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void SearchCaseByTypeOrSubTypeAndStatus(String CreatedBetween, String TypeSubType, String CaseStatus,
            String Active) {
        Element.click(AllCasesPage.Clear_btn, "Clear");
        Element.enterText(AllCasesPage.input_Created_Between_From, "Created Between From Date", CreatedBetween);
        if (Element.IsDisplayed(AllDisclosuresPage.plus_btn_SuppAttributes1)) {
            Element.click(AllDisclosuresPage.plus_btn_SuppAttributes1, "Supplementary Attributes expan button");
        } else {
            Assert.fail("Supplementary Attributes  button not found");
        }

        /*
         * if (Element.IsDisplayed(AllCasesPage.expandbutton_OtherAttributes)) {
         * Element.click(AllCasesPage.expandbutton_OtherAttributes,
         * "Other Attributes expand icon"); }
         */
        // Command by BAE
        /*
         * String CreatedDates = CreatedBetween; String date[] =
         * CreatedDates.split("-");
         *
         * Element.enterText(AllCasesPage.input_Created_Between_From,
         * "Created Between From Date", date[0]);
         * Element.enterText(AllCasesPage.input_Created_Between_To,
         * "Created Between To Date", date[1]);
         * Element.click(AllDisclosuresPage.plus_btn_SuppAttributes1,
         * "SUPPLEMENTARY ATTRIBUTES plus button");
         */
        WebDriverWait wait = new WebDriverWait(driver, (30));
        Element.select(AllCasesPage.dropdown_Type_Sub_Type, "Type_Sub_Type", TypeSubType);
        if (!Element.IsDisplayed(AllCasesPage.dropdown_Status)) {
            Element.click(AllCasesPage.plusbutton_SupplementaryAttributes, "SupplementaryAttributes");
        }
        wait.until(ExpectedConditions.elementToBeClickable(AllCasesPage.dropdown_Status));
        Element.select(AllCasesPage.dropdown_Status, "Case Status", CaseStatus);
        Element.select(AllCasesPage.dropdown_Active_Status, "Active/Inactive Status", Active);
        Element.click(AllCasesPage.Serach_btn, "Search");
        // Command by BAE
        // wait.until(ExpectedConditions.elementToBeClickable(AllCasesPage.table_column_Staus));
        // VerifySerachResultsInTable(AllCasesPage.table_column_Staus, CaseStatus, "Case
        // Status");
        wait.until(ExpectedConditions.elementToBeClickable(AllCasesPage.table_colum_Case_ID));
    }

    @When("^OpenCaseConsent$")
    public void OpenCaseConsent() {

        Element.click(AllCasesPage.table_cell_Customer_Type, "Customer Type");

        List<WebElement> consentStatus = Element.GetListOfAllElements(AllCasesPage.table_cell_Case_Consent_Status);
        List<WebElement> case_ID = Element.GetListOfAllElements(AllCasesPage.table_colum_Case_ID);

        Constants.case_ID = Element.getText(AllCasesPage.table_colum_Case_ID);

        boolean val = false;
        JavascriptExecutor je = (JavascriptExecutor) driver;
        WebElement newEle;
        int x;
        for (int i = 0; i < consentStatus.size(); i++) {
            x = i + 1;
            je.executeScript("arguments[0].scrollIntoView(true);", consentStatus.get(i));
            String status = consentStatus.get(i).getText();
            try {
                try {
                    newEle = driver.findElement(By.xpath("(//*[@class=' ROW_LOCK'])[" + x + "]/img"));
                    val = newEle.isDisplayed();
                } catch (Exception e) {
                    val = false;
                    System.out.println("Not Presesnt " + i);
                    // e.printStackTrace();
                }

                if (val) {
                    System.out.println("present " + i);
                }

            } catch (Exception e) {
                System.out.println("inside exec " + i);
                // e.printStackTrace();
            }

            System.out.println("Stat:" + status);
            if ((status.equals("Consent")) && (!val)) {
                Constants.case_ID = case_ID.get(i).getText();
                // Added by BAE
                Element.javaScriptClick((By.xpath("//*[@role='row'][" + (i + 1) + " ]//a")),
                        "Case ID " + Constants.case_ID);
                // Element.click((By.xpath("//*[@role='row'][" +(i+1)+" ]//a")), "Alert ID " +
                // Constants.case_ID);
                break;
            }
        }
    }

    @When("^OpenCaseConsentPreEvent$")
    public void OpenCaseConsentPreEvent() {

        Element.click(AllCasesPage.table_cell_Customer_Type, "Customer Type");

        List<WebElement> consentStatus = Element.GetListOfAllElements(AllCasesPage.table_cell_Case_Consent_Status);
        List<WebElement> case_ID = Element.GetListOfAllElements(AllCasesPage.table_colum_Case_ID);

        Constants.case_ID = Element.getText(AllCasesPage.table_colum_Case_ID);

        boolean val = false;
        JavascriptExecutor je = (JavascriptExecutor) driver;
        WebElement newEle;
        int x;
        for (int i = 0; i < consentStatus.size(); i++) {
            x = i + 1;
            je.executeScript("arguments[0].scrollIntoView(true);", consentStatus.get(i));
            String status = consentStatus.get(i).getText();
            try {
                try {
                    newEle = driver.findElement(By.xpath("(//*[@class=' ROW_LOCK'])[" + x + "]/img"));
                    val = newEle.isDisplayed();
                } catch (Exception e) {
                    val = false;
                    System.out.println("Not Present " + i);
                    // e.printStackTrace();
                }

                if (val) {
                    System.out.println("present " + i);
                }

            } catch (Exception e) {
                System.out.println("inside exec " + i);
                // e.printStackTrace();
            }

            System.out.println("Stat:" + status);
            if ((!status.equals("Consent")) && (!status.equals("")) && (!val)) {
                Constants.case_ID = case_ID.get(i).getText();

//              Added by BAE				
//				Element.click((By.xpath("//*[@role='row'][" +(i+1)+" ]//a")), "Alert ID " + Constants.case_ID);
                Element.javaScriptClick((By.xpath("//*[@role='row'][" + (i + 1) + " ]//a")),
                        "Case ID " + Constants.case_ID);
                break;
            }
        }
    }

    @When("^OpenCaseConsents$")
    public void OpenCaseConsents() {

        Element.click(AllCasesPage.table_cell_Customer_Type, "Customer Type");

        List<WebElement> consentStatus = Element.GetListOfAllElements(AllCasesPage.table_cell_Case_Consent_Status);
        List<WebElement> case_ID = Element.GetListOfAllElements(AllCasesPage.table_colum_Case_ID);

        Constants.case_ID = Element.getText(AllCasesPage.table_colum_Case_ID);

        boolean val = false;
        WebElement newEle;
        int x;
        for (int i = 0; i < consentStatus.size(); i++) {
            x = i + 1;
            String status = consentStatus.get(i).getText();
            try {
                try {
                    newEle = driver.findElement(By.xpath("(//*[@class=' ROW_LOCK'])[" + x + "]/img"));
                    val = newEle.isDisplayed();
                } catch (Exception e) {
                    val = false;
                    System.out.println("Not Present" + i);
                    // e.printStackTrace();
                }

                if (val) {
                    System.out.println("present " + i);
                }

            } catch (Exception e) {
                System.out.println("inside exec " + i);
                // e.printStackTrace();
            }

            System.out.println("Stat:" + status);
            if ((!val) && (status.equals("Consent"))) {
                Constants.case_ID = case_ID.get(i).getText();
//			    Element.click((By.xpath("//*[@role='row'][" +(i+1)+" ]//a")), "Alert ID " + Constants.case_ID);
                Element.javaScriptClick((By.xpath("//*[@role='row'][" + (i + 1) + " ]//a")),
                        "Case ID " + Constants.case_ID);

                break;
            }
        }

    }

    @When("^SeachCaseByCaseIDandVerifyConsentStatus \"([^\\\"]*)\"$")
    public void SeachCaseByCaseIDandVerifyConsentStatus(String Status) {

        Element.click(HomePage.main_menu_icon, "Menu");
        Element.waitFor(1000);
        // Element.click(HomePage.main_menu_Group_Work, "Group Work");
        Element.click(HomePage.main_menu_Group_Work, "Group Work");
        Element.click(HomePage.main_menu_All_Cases, "All Cases");
        Element.waitFor(2000);
        Element.click(AllCasesPage.Clear_btn, "Clear button");

        Element.enterText(AllCasesPage.input_Case_ID, "Case ID", Constants.case_ID);

        Element.click(AllCasesPage.Serach_btn, "Search");
        VerifySerachResultsInTable(AllCasesPage.table_colum_Case_ID, Constants.case_ID, "Case ID");
        List<WebElement> consentStatus = Element.GetListOfAllElements(AllCasesPage.table_cell_Case_Consent_Status);
        for (int i = 0; i < consentStatus.size(); i++) {
            String status = consentStatus.get(i).getText();

            if (status.equals(Status)) {
                System.out.println("Test Passed");
            }

            else {
                System.out.println("Test Failed");
            }
        }
    }
//------------------------------->Below codes were added due to NCA changes
//------------------------------->updated by BAE	

    @When("^LinkAssociatedPartyToCase \"([^\"]*)\",\"([^\"]*)\"$")
    public void linkassociatedpartytocase(String associatedPartyName, String AssociatedPartyType) throws Throwable {
        Element.javaScriptClick(AllCasesPage.imgbutton_Subjects_Dropdown, "Subjects");
        Element.click(AllCasesPage.listdropdown_AssociatedParties, "Other Associated Parties");
        Element.click(AllCasesPage.imgbutton_Link_AssociatedParty_To_Case, "Link Associated Party");
        Element.click(AssociatedPartiesPage.button_Clear, "Clear");
        Element.enterText(AssociatedPartiesPage.input_Associated_PartyName, "Associated Party Name",
                associatedPartyName);
        visibilityOfElement(AssociatedPartiesPage.plusbutton_SupplementaryAttributes);
        Element.click(AssociatedPartiesPage.plusbutton_SupplementaryAttributes, "Supplementary Attributes Plus");
        Element.select(AssociatedPartiesPage.dropdown_Associated_Party_Type, "Associated Party Type",
                AssociatedPartyType);

        Element.click(AssociatedPartiesPage.button_Search, "Search");
        String text = Element.getText(AssociatedPartiesPage.table_cell_Name);
        if (Constants.MainSubject.equals("")) {

            if (text.contains("Select")) {
                Constants.MainSubject = text.split(":")[1].trim();

            } else {
                Constants.MainSubject = text.trim();
            }
        }

        Element.click(AssociatedPartiesPage.table_cell_Name, "Associated_PartyName");
    }

    @Then("^Verify Narrative limit is not changed in case detail Screen\"([^\"]*)\"$")
    public void verify_Narrative_limit_is_not_changed_in_case_detail_Screen(String SuccessMessage) throws Throwable {
        Element.click(AllCasesPage.tab_Narrative, "Narrative");
        String text = "Lorem ipsum dolor sit amet, consectetuer adipiscing elit. Aenean commodo ligula eget dolor. Aenean massa. Cum sociis natoque penatibus et magnis dis parturient montes, nascetur ridiculus mus. Donec quam felis, ultricies nec, pellentesque eu, pretium quis, sem. Nulla consequat massa quis enim. Donec pede justo, fringilla vel, aliquet nec, vulputate eget, arcu. In enim justo, rhoncus ut, imperdiet a, venenatis vitae, justo. Nullam dictum felis eu pede mollis pretium. Integer tincidunt. Cras dapibus. Vivamus elementum semper nisi. Aenean vulputate eleifend tellus. Aenean leo ligula, porttitor eu, consequat vitae, eleifend ac, enim. Aliquam lorem ante, dapibus in, viverra quis, feugiat a, tellus. Phasellus viverra nulla ut metus varius laoreet. Quisque rutrum. Aenean imperdiet. Etiam ultricies nisi vel augue. Curabitur ullamcorper ultricies nisi. Nam eget dui. Etiam rhoncus. Maecenas tempus, tellus eget condimentum rhoncus, sem quam semper libero, sit amet adipiscing sem neque sed ipsum. Nam quam nunc, blandit vel, luctus pulvinar, hendrerit id, lorem. Maecenas nec odio et ante tincidunt tempus. Donec vitae sapien ut libero venenatis faucibus. Nullam quis ante. Etiam sit amet orci eget eros faucibus tincidunt. Duis leo. Sed fringilla mauris sit amet nibh. Donec sodales sagittis magna. Sed consequat, leo eget bibendum sodales, augue velit cursus nunc, quis gravida magna mi a libero. Fusce vulputate eleifend sapien. Vestibulum purus quam, scelerisque ut, mollis sed, nonummy id, metus. Nullam accumsan lorem in dui. Cras ultricies mi eu turpis hendrerit fringilla. Vestibulum ante ipsum primis in faucibus orci luctus et ultrices posuere cubilia Curae; In ac dui quis mi consectetuer lacinia. Nam pretium turpis et arcu. Duis arcu tortor, suscipit eget, imperdiet nec, imperdiet iaculis, ipsum. Sed aliquam ultrices mauris. Integer ante arcu, accumsan a, consectetuer eget, posuere ut, mauris. Praesent adipiscing. Phasellus ullamcorper ipsum rutrum nunc. Nunc nonummy metus. Vestibulum volutpat pretium libero. Cras id dui. Aenean ut eros et nisl sagittis vestibulum. Nullam nulla eros, ultricies sit amet, nonummy id, imperdiet feugiat, pede. Sed lectus. Donec mollis hendrerit risus. Phasellus nec sem in justo pellentesque facilisis. Etiam imperdiet imperdiet orci. Nunc nec neque. Phasellus leo dolor, tempus non, auctor et, hendrerit quis, nisi. Curabitur ligula sapien, tincidunt non, euismod vitae, posuere imperdiet, leo. Maecenas malesuada. Praesent congue erat at massa. Sed cursus turpis vitae tortor. Donec posuere vulputate arcu. Phasellus accumsan cursus velit. Vestibulum ante ipsum primis in faucibus orci luctus et ultrices posuere cubilia Curae; Sed aliquam, nisi quis porttitor congue, elit erat euismod orci, ac placerat dolor lectus quis orci. Phasellus consectetuer vestibulum elit. Aenean tellus metus, bibendum sed, posuere ac, mattis non, nunc. Vestibulum fringilla pede sit amet augue. In turpis. Pellentesque posuere. Praesent turpis. Aenean posuere, tortor sed cursus feugiat, nunc augue blandit nunc, eu sollicitudin urna dolor sagittis lacus. Donec elit libero, sodales nec, volutpat a, suscipit non, turpis. Nullam sagittis. Suspendisse pulvinar, augue ac venenatis condimentum, sem libero volutpat nibh, nec pellentesque velit pede quis nunc. Vestibulum ante ipsum primis in faucibus orci luctus et ultrices posuere cubilia Curae; Fusce id purus. Ut varius tincidunt libero. Phasellus dolor. Maecenas vestibulum mollis diam. Pellentesque ut neque. Pellentesque habitant morbi tristique senectus et netus et malesuada fames ac turpis egestas. In dui magna, posuere eget, vestibulum et, tempor auctor, justo. In ac felis quis tortor malesuada pretium. Pellentesque auctor neque nec urna. Proin sapien ipsum, porta a, auctor quis, euismod ut, mi. Aenean viverra rhoncus pede. Pellentesque habitant morbi tristique senectus et netus et malesuada fames ac turpis egestas. Ut non enim eleifend felis pretium feugiat. Vivamus quis mi. Phasellus a est. Phasellus magna. In hac habitasse platea dictumst. Curabitur at lacus ac velit ornare lobortis. Curabitur a felis in nunc fringilla tristique. Morbi mattis ullamcorper velit. Phasellus gravida semper nisi. Nullam vel sem. Pellentesque libero tortor, tincidunt et, tincidunt eget, semper nec, quam. Sed hendrerit. Morbi ac felis. Nunc egestas, augue at pellentesque laoreet, felis eros vehicula leo, at malesuada velit leo quis pede. Donec interdum, metus et hendrerit aliquet, dolor diam sagittis ligula, eget egestas libero turpis vel mi. Nunc nulla. Fusce risus nisl, viverra et, tempor et, pretium in, sapien. Donec venenatis vulputate lorem. Morbi nec metus. Phasellus blandit leo ut odio. Maecenas ullamcorper, dui et placerat feugiat, eros pede varius nisi, condimentum viverra felis nunc et lorem. Sed magna purus, fermentum eu, tincidunt eu, varius ut, felis. In auctor lobortis lacus. Quisque libero metus, condimentum nec, tempor a, commodo mollis, magna. Vestibulum ullamcorper mauris at ligula. Fusce fermentum. Nullam cursus lacinia erat. Praesent blandit laoreet nibh. Fusce convallis metus id felis luctus adipiscing. Pellentesque egestas, neque sit amet convallis pulvinar, justo nulla eleifend augue, ac auctor orci leo non est. Quisque id mi. Ut tincidunt tincidunt erat. Etiam feugiat lorem non metus. Vestibulum dapibus nunc ac augue. Curabitur vestibulum aliquam leo. Praesent egestas neque eu enim. In hac habitasse platea dictumst. Fusce a quam. Etiam ut purus mattis mauris sodales aliquam. Curabitur nisi. Quisque malesuada placerat nisl. Nam ipsum risus, rutrum vitae, vestibulum eu, molestie vel, lacus. Sed augue ipsum, egestas nec, vestibulum et, malesuada adipiscing, dui. Vestibulum facilisis, purus nec pulvinar iaculis, ligula mi congue nunc, vitae euismod ligula urna in dolor. Mauris sollicitudin fermentum libero. Praesent nonummy mi in odio. Nunc interdum lacus sit amet orci. Vestibulum rutrum, mi nec elementum vehicula, eros quam gravida nisl, id fringilla neque ante vel mi. Morbi mollis tellus ac sapien. Phasellus volutpat, metus eget egestas mollis, lacus lacus blandit dui, id egestas quam mauris ut lacus. Fusce vel dui. Sed in libero ut nibh placerat accumsan. Proin faucibus arcu quis ante. In consectetuer turpis ut velit. Nulla sit amet est. Praesent metus tellus, elementum eu, semper a, adipiscing nec, purus. Cras risus ipsum, faucibus ut, ullamcorper id, varius ac, leo. Suspendisse feugiat. Suspendisse enim turpis, dictum sed, iaculis a, condimentum nec, nisi. Praesent nec nisl a purus blandit viverra. Praesent ac massa at ligula laoreet iaculis. Nulla neque dolor, sagittis eget, iaculis quis, molestie non, velit. Mauris turpis nunc, blandit et, volutpat molestie, porta ut, ligula. Fusce pharetra convallis urna. Quisque ut nisi. Donec mi odio, faucibus at, scelerisque quis, convallis in, nisi. Suspendisse non nisl sit amet velit hendrerit rutrum. Ut leo. Ut a nisl id ante tempus hendrerit. Proin pretium, leo ac pellentesque mollis, felis nunc ultrices eros, sed gravida augue augue mollis justo. Suspendisse eu ligula. Nulla facilisi. Donec id justo. Praesent porttitor, nulla vitae posuere iaculis, arcu nisl dignissim dolor, a pretium mi sem ut ipsum. Curabitur suscipit suscipit tellus. Praesent vestibulum dapibus nibh. Etiam iaculis nunc ac metus. Ut id nisl quis enim dignissim sagittis. Etiam sollicitudin, ipsum eu pulvinar rutrum, tellus ipsum laoreet sapien, quis venenatis ante odio sit amet eros. Proin magna. Duis vel nibh at velit scelerisque suscipit. Curabitur turpis. Vestibulum suscipit nulla quis orci. Fusce ac felis sit amet ligula pharetra condimentum. Maecenas egestas arcu quis ligula mattis placerat. Duis lobortis massa imperdiet quam. Suspendisse potenti. Pellentesque commodo eros a enim. Vestibulum turpis sem, aliquet eget, lobortis pellentesque, rutrum eu, nisl. Sed libero. Aliquam erat volutpat. Etiam vitae tortor. Morbi vestibulum volutpat enim. Aliquam eu nunc. Nunc sed turpis. Sed mollis, eros et ultr";
        if (text.length() > 8000) {
            Element.enterText(AllCasesPage.input_Narrative, "text", text);
            Element.click(AllCasesPage.btn_Save, "Save");
            System.out.println(Element.getText(AllDisclosuresPage.label_Success_Message));
            Assert.assertEquals(SuccessMessage, Element.getText(AllDisclosuresPage.label_Success_Message));
        }
    }

    @Then("^Note PEP,PEP Type values$")
    public void verify_PEP_PEP_Type_values() throws Throwable {

        List<WebElement> customer = driver.findElements(By.xpath("//td[contains(@class,'NAME')]//a"));
        for (int i = 1; i <= customer.size(); i++) {
            Element.scrolldown();
            String name = driver.findElement(By.xpath("(//td[contains(@class,'NAME')]//a)[" + i + "]")).getText();
            Element.click(By.xpath("(//td[contains(@class,'NAME')]//a)[" + i + "]"), "customer");
            Element.scrolldown();
            Element.scrolldown();
            String PEP_Value = Element.getText(By.xpath("//span[contains(@class,'CustomerIsPEP')]//span"));
            String PEPType_Value = Element.getText(By.xpath("//span[contains(@class,'CustomerPepType')]//span"));
            System.out.println(i + "Customer" + PEP_Value + " " + PEPType_Value);
            if (name.equalsIgnoreCase(Constants.MainSubject)) {
                Constants.PEP = PEP_Value;
                Constants.PEPType = PEPType_Value;
            } else {
                Constants.PEP1 = PEP_Value;
                Constants.PEPType1 = PEPType_Value;

            }

            Element.click(CustomersPage.button_Back, "backbutton");

        }

    }

    @When("^User update PEP,PEPType details to Associated party$")
    public void user_update_details_to_Associated_party() throws Throwable {

        for (int i = 1; i <= 2; i++) {
            Element.scrolldown();
            Element.click(By.xpath("(//td[@class='ASSOCIATED_PARTY_NAME sorting_1']//a)[" + i + "]"), "customer");
            Element.click(AllDisclosuresPage.Edit_PEP, "Edit");
            Element.scrolldown();
            if (i == 1) {
                Element.select(By.xpath("//select[@name='ASSOC_PARTY_PEP_FLAG']"), "PEP", "Yes");
                Element.select(By.xpath("//select[@name='ASSOC_PARTY_PEP_TYPE']"), "PEPType", "Domestic");
                Element.click(By.xpath("(//span[contains(text(),'Save')])[2]"), "Save");
                Element.click(AllDisclosuresPage.Edit_PEP, "Edit");
                String arg1 = driver.findElement(By.xpath("//select[@name='ASSOC_PARTY_PEP_FLAG']//option[@selected]"))
                        .getText();
                Constants.PEP = arg1;
                System.out.println(arg1);
                // String
                // arg2=driver.findElement(By.xpath("//select[@name='ASSOC_PARTY_PEP_TYPE']//option[@selected]")).getText();
                Constants.PEPType = "Domestic";
                // System.out.println(arg2);
                Element.click(AllCasesPage.btn_Cancel, "Cancel");
                Element.click(AllCasesPage.button_Back, "back");
            } else if (i == 2) {
                Element.select(By.xpath("//select[@name='ASSOC_PARTY_PEP_FLAG']"), "PEP", "Yes");
                Element.select(By.xpath("//select[@name='ASSOC_PARTY_PEP_TYPE']"), "PEPType", "Overseas");
                Element.click(By.xpath("(//span[contains(text(),'Save')])[2]"), "Save");
                Element.click(AllDisclosuresPage.Edit_PEP, "Edit");
                String arg3 = driver.findElement(By.xpath("//select[@name='ASSOC_PARTY_PEP_FLAG']//option[@selected]"))
                        .getText();
                Constants.PEP1 = arg3;
                System.out.println(arg3);
                // String
                // arg4=driver.findElement(By.xpath("//select[@name='ASSOC_PARTY_PEP_TYPE']//option[@selected]")).getText();
                Constants.PEPType1 = "Overseas";
                // System.out.println(arg4);
                Element.click(AllCasesPage.btn_Cancel, "Cancel");
                Element.click(AllCasesPage.button_Back, "back");

            } else {
                break;
            }

        }

    }

    @Then("^select \"([^\"]*)\" as PEP and \"([^\"]*)\" as PEP Type and verify error message$")
    public void select_as_PEP_and_as_PEP_Type_and_verify_error_message(String arg1, String arg2) throws Throwable {
        Element.select(AllDisclosuresPage.dropdown_PEP, "Select_PEP", arg1);
        Element.select(AllDisclosuresPage.dropdown_PEPType, "PEPType", arg2);
        Element.click(AllDisclosuresPage.Button_Close, "Close");
//			String error = Element.getText(AllDisclosuresPage.Label_errorMsg);
//			if (error.contains(
//					"If a subject's 'Is PEP' value is marked as 'Yes' then a 'PEP UK Or Overseas' value must also be specified")) {
        //
//				assertTrue(true);
//			} else {
//				assertTrue(false);
//			}

    }

    @When("^MyOpenCases Status \"([^\"]*)\"$")
    public void myopencases_Status(String value) throws Throwable {
        if (Element.IsDisplayed(AllCasesPage.input_Case_ID)) {
            Element.enterText(AllCasesPage.input_Case_ID, "CaseID", "c%");
            Element.click(AllDisclosuresPage.button_Search, "search");
        }
        if (Element.IsDisplayed(CustomersPage.tab_AssociatedInformation)) {
            Element.scrolldown();
            Element.click(CustomersPage.Tab_Cases, "Cases");
        }
        Element.click(HomePage.Tab_My_Open_Cases, "Cases");
        Element.enterText(AllCasesPage.input_Status_dropdown, "status", value);
        Element.clickEnter(AllCasesPage.input_Status_dropdown);
        Thread.sleep(2500);
        try {

            String text = Element.getText(AllAlertsPage.table_cell_Status);
            System.out.println(text);
//		Element.verifyTextContains(AllAlertsPage.table_cell_Status, "status value", value);
            assertTrue(text.equals(value));
        } catch (Exception e) {
            // TODO: handle exception
        }

    }

    @Then("^verify MyOpenCases Status dropdown values$")
    public void verify_MyOpenCases_Status_dropdown_values() throws Throwable {
        if (!Element.IsDisplayed(AllCasesPage.dropdown_Status)) {
            Element.click(AllCasesPage.plusbutton_SupplementaryAttributes, "Supplementary");
        }
        String[] expectedValues = { "", "AML Decision Complete - Closed",
                "AML Decision Complete - DAML Granted - Reported and Closed",
                "AML Decision Complete - Reported and Closed", "Case QA", "Close Requested", "Closed",
                "Closed - AML Referral", "Closed - Exits", "Closed - No Exits", "Closed - Referred to Offshore",
                "Customer Management Decisioning - DAML Granted",
                "Customer Management Decisioning - DAML Granted Pending Exit",
                "Customer Management Decisioning - Not Reported",
                "Customer Management Decisioning - Not Reported Pending Exit",
                "Customer Management Decisioning - Reported", "Customer Management Decisioning - Reported Pending Exit",
                "DAML Awaiting Decision", "DAML Granted - Reported And Closed",
                "DAML Granted - Reported and Closed - Exits", "DAML Granted - Reported and Closed - No Exits",
                "DAML Requested", "DAML in Moratorium", "Disclosure in Progress",
                "Order Received - Reported and Closed", "Pending", "Pending Exit", "Pending Sign Off",
                "Reported and Closed", "Reported and Closed - Exits", "Reported and Closed - No Exits",
                "Terminate Review", "Under Investigation" };
        List<WebElement> option = driver.findElements(By.xpath("//Select[@name='STATUS_ID']//option"));
        for (WebElement x : option) {
            String optionText = x.getText();
            boolean isOptionExpected = false;
            for (String y : expectedValues) {
                if (optionText.equals(y)) {
                    isOptionExpected = true;
                    break;
                }
            }
            if (!isOptionExpected) {
                System.out.println("Dropdown value not as expected: " + optionText);
                assertTrue(false);
            }
        }
    }

    @Then("^select \"([^\"]*)\" as PEP and \"([^\"]*)\"$")
    public void select_as_PEP_and(String arg1, String arg2) throws Throwable {
        Element.click(AllDisclosuresPage.Edit_PEP, "Edit PEP");
        Element.select(AllDisclosuresPage.dropdown_PEP, "Select_PEP", arg1);
        Constants.PEP = arg1;
        Element.select(AllDisclosuresPage.dropdown_PEPType, "PEPType", arg2);
        Constants.PEPType = arg2;
        Element.click(AllDisclosuresPage.button_Save, "Save");

    }

    @Then("^VerifyAssignedTo \"([^\"]*)\"$")
    public void verifyassignedto(String arg1) throws Throwable {
        Element.scrolldown();
        Element.click(CaseDeatilsPage.Expand_CaseManagement, "Case Management");
        String text = Element.getText(CaseDeatilsPage.AssignedTo);
        Assert.assertEquals(arg1, text);

    }

    @Then("^verify \"([^\"]*)\",\"([^\"]*)\" is present in Consent ddn$")
    public void verify_is_present_in_Consent_ddn(String arg1, String arg2) throws Throwable {
        Element.scrolldown();
        Element.scrolldown();
        boolean consent = Element.IsDisplayed(AllCasesPage.table_header_Consent);
        Assert.assertTrue(consent);
        Element.click(AllCasesPage.ddnBtn_consent, "ddn_btn");
        List<WebElement> list = Element.GetListOfAllElements(AllCasesPage.ddn_Consent_values);
        String values[] = { arg1, arg2 };
        for (int i = 0; i < list.size(); i++) {
            if (!list.get(i).getText().equals(values[i])) {
                System.out.println("1->" + list.get(i).getText() + "2->" + values[i] + "******");
                Assert.assertTrue(false);
            }
        }
    }

    @When("^Navigate To Alert Tab on Customer Page$")
    public void navigate_To_Alert_Tab() throws Throwable {
        Element.click(AllCasesPage.tab_Alerts, "Alert tab");
        Element.scrollUp();
        Element.scrollUp();
    }

    @When("^Navigate to Current Alerts tab$")
    public void navigate_to_Current_Alerts_tab() throws Throwable {
        Element.scrolldown();
        Element.click(AllCasesPage.tab_CurrentAlert, "Tab Current Alert");
    }

    @Then("^Verify the Case Audit\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\"$")
    public void verify_the_Case_Audit(String arg1, String arg2, String arg3, String arg4, String arg5, String arg6,
            String arg7) throws Throwable {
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
        System.out.println("Test1 :" + text1 + "Test2 :" + text3 + "Test3 :" + text4 + "Test4 :" + text5 + "Test5 :"
                + text6 + "Test6 :" + text7);
        String CaseDate = Element.getText(AllDisclosuresPage.table_cell_Date);
        assertTrue(CaseDate.contains(formatter.format(date)));

        if (arg1.equalsIgnoreCase(Element.getText(AllDisclosuresPage.table_cell_Action))
                || Element.getText(AllDisclosuresPage.table_cell_Action).equalsIgnoreCase(Constants.AlertAction)) {
            Allure.step("Case Audit correct action is displayed");
        } else {
            fail("Case Audit correct action is not displayed");
        }

        if (arg2.equals("Close Case ")) {
            arg2 = arg2 + Constants.case_ID + ".";
        }
        // Performed By User
        if (Element.getText(AllDisclosuresPage.table_cell_PerformedBy).equalsIgnoreCase(Constants.CurrentUserName)
                || arg4.equalsIgnoreCase(Element.getText(AllDisclosuresPage.table_cell_PerformedBy))) {
            Allure.step("Case Audit correct user is displayed");
        } else {
            fail("Case Audit correct user is not displayed");
        }

//		assertEquals(arg2 + arg3, Element.getText(AllDisclosuresPage.table_cell_Comment));
        assertEquals(arg5, Element.getText(AllDisclosuresPage.table_cell_From));
        assertEquals(arg6, Element.getText(AllDisclosuresPage.table_cell_To));
        assertEquals(arg7,Element.getText(AllDisclosuresPage.table_cell_Reason));
        Element.click(CustomersPage.back_Arrow, "Back");

    }

    @When("^verify Case status \"([^\"]*)\"$")
    public void verify_Case_status(String arg1) throws Throwable {
        try {
            Element.click(AllCasesPage.imgbutton_Go_BackToCase, "caseid");
        } catch (Exception e) {
        }
        String status = Element.getText(AllCasesPage.label_KeyAction_Case_Status).split(":")[0];

        Assert.assertTrue(status.contains(arg1));

    }

    @When("^ConsentAssumed$")
    public void consentassumed() throws Throwable {
        if (!Element.IsDisplayed(AllCasesPage.Button_Consent_Assumed)) {
            try {
                Element.click(AllCasesPage.table_colum_Case_ID, "caseID");
            } catch (Exception e) {
                // TODO: handle exception
                Element.click(HomePage.button_Back, "Back");
            }
        }
        Element.click(AllCasesPage.Button_Consent_Assumed, "Consent_Assumed");
        Element.enterText(NCADisclosureManagementPage.text_comment, "Comment", "Automation Test");
        Element.javaScriptClick(NCADisclosureManagementPage.btn_Save, "Save");
        Element.verifyTextContains(AllCasesPage.label_Success_Message, "Success Message",
                "CFG-20009 - Workflow action completed.");
        //AML Decision Complete - DAML Granted - Reported and Closed:
    }

    @When("^ConsentGranted$")
    public void consentgranted() throws Throwable {
        if (!Element.IsDisplayed(AllCasesPage.Button_Consent_Granted)) {
            try {
                Element.click(AllCasesPage.table_colum_Case_ID, "caseID");
            } catch (Exception e) {
                // TODO: handle exception
                Element.click(HomePage.button_Back, "Back");
            }
        }
        Element.click(AllCasesPage.Button_Consent_Granted, "Consent_Granted");
        Element.enterText(NCADisclosureManagementPage.text_comment, "Comment", "Automation Test");
        Element.javaScriptClick(NCADisclosureManagementPage.btn_Save, "Save");
    }

    @When("^ConsentRefused$")
    public void consentrefused() throws Throwable {
        if (!Element.IsDisplayed(AllCasesPage.Button_Consent_Refused)) {
            try {
                Element.click(AllCasesPage.table_colum_Case_ID, "caseID");
            } catch (Exception e) {
                // TODO: handle exception
                Element.click(HomePage.button_Back, "Back");
            }
        }
        Element.click(AllCasesPage.Button_Consent_Refused, "Consent_Refused");
        Element.enterText(NCADisclosureManagementPage.text_comment, "Comment", "Automation Test");
        Element.javaScriptClick(NCADisclosureManagementPage.btn_Save, "Save");
    }

    @When("^OrderReceived$")
    public void orderreceived() throws Throwable {
        if (!Element.IsDisplayed(AllCasesPage.Button_Order_Received)) {
            try {
                Element.click(AllCasesPage.table_colum_Case_ID, "caseID");
            } catch (Exception e) {
                // TODO: handle exception
                Element.click(HomePage.button_Back, "Back");
            }
        }
        Element.click(AllCasesPage.Button_Order_Received, "Order_Received");
        Element.enterText(NCADisclosureManagementPage.text_comment, "Comment", "Automation Test");
        Element.javaScriptClick(NCADisclosureManagementPage.btn_Save, "Save");
    }

    @When("^ManageCustomers$")
    public void managecustomers() throws Throwable {
        if (!Element.IsDisplayed(AllCasesPage.Button_Manage_Customer)) {
            Element.scrolldown();
            Element.javaScriptClick(AllAlertsPage.table_cell_Case_ID, "case");
        }
        Constants.AlertAction = "Manage Customer(s)";
        Element.click(AllCasesPage.Button_Manage_Customer, "Manage Customer");
        Element.selectByIndex(NCADisclosureManagementPage.ddn_Reason, "Reason", 1);
        Element.enterText(NCADisclosureManagementPage.text_comment, "Comment", "Testing Practice");
        Element.selectByIndex(AllCasesPage.Dropdown_CUSTOMER_MANAGEMENT_CATEGORY, "Comment", 1);
//		Element.click(By.xpath("//*[text()='Assign to me and progress to Case']//."), "checkbox");
        Element.javaScriptClick(NCADisclosureManagementPage.btn_Save, "Save");
    }

    @Then("^ManageCustomer\\(s\\)\"([^\"]*)\",\"([^\"]*)\"$")
    public void managecustomer_s(String Dropdown_CUSTOMER_MANAGEMENT_CATEGORY, String comment) throws Throwable {
        if (!Element.IsDisplayed(AllCasesPage.Button_Manage_Customer)) {
            Element.scrolldown();
            Element.javaScriptClick(AllAlertsPage.table_cell_Case_ID, "case");
        }
            Constants.AlertAction = "Manage Customer(s)";
            Element.click(AllCasesPage.Button_Manage_Customer, "Manage Customer");
            Element.selectByIndex(NCADisclosureManagementPage.ddn_Reason, "Reason", 1);
            Element.enterText(NCADisclosureManagementPage.text_comment, "Comment", comment);
            Element.select(AllCasesPage.Dropdown_CUSTOMER_MANAGEMENT_CATEGORY, "Comment",
                    Dropdown_CUSTOMER_MANAGEMENT_CATEGORY);
//			Element.click(By.xpath("//*[text()='Assign to me and progress to Case']//."), "checkbox");
            Element.javaScriptClick(NCADisclosureManagementPage.btn_Save, "Save");
    }

    @When("^QACompleted$")
    public void qacompleted() throws Throwable {
        if (Constants.CurrentUserRole.equals("QualityCheckingUK") || Constants.CurrentUserRole.equals("QAUK")) {
            if (Element.IsDisplayed(AllAlertsPage.btn_QACompleted)) {
                try {
                    Element.click(AllAlertsPage.btn_QACompleted, "QA Completed");
                    Element.enterText(AllAlertsPage.text_area_Comment, "Comments", "Automation Test");
                    Element.click(AllAlertsPage.btn_Save, "Save Button");
                } catch (Exception e) {
                }
            } else {
                fail("QA Review button not shown to the user");
            }
        }

        else {
            if (!Element.IsDisplayed(AllAlertsPage.button_QAReview)) {
                Allure.step("QA Review button not shown to the user " + Constants.CurrentUserRole);
            } else {
                fail("QA Review button shown to the user");
            }
        }

    }

    @Then("^Verify error msg for QA Review$")
    public void verify_error_msg_for_QA_Review() throws Throwable {
        Element.click(AllAlertsPage.button_QAReview, "QA Review ");
        String text = Element.getText(HistoricAlertsPage.Error);
        if (!text.contains(Constants.QAReview)) {
            Assert.assertTrue(false);
        }

    }

    @Then("^Verify case status \"([^\"]*)\"$")
    public void verify_case_status(String status) throws Throwable {
        if (!Element.IsDisplayed(AllCasesPage.label_KeyAction_Case_Status)) {
            Element.click(AllCasesPage.imgbutton_Go_BackToCase, "Case");
        }
        String text = Element.getText(AllCasesPage.label_KeyAction_Case_Status);
        System.out.println(text);
        String[] split = text.split(":");
        //assertEquals(text,status+": Key Actions");
        if (text.contains(status) || text.equalsIgnoreCase(status)) {
            Allure.step("Case Status is displayed with Expected value");
        } else {
            fail(text + "Case Status is not displayed with Expected value" + status);
        }
    }

    @Then("^verify cancel in CustomerDecisionComplete\\(AllMaintained\\)$")
    public void verify_cancel_in_CustomerDecisionComplete_AllMaintained() throws Throwable {
        Element.click(AllCasesPage.Button_Customer_Decision_Complete_All_Maintained,
                "Button_Customer_Decision_Complete_All_Maintained");
        Element.enterText(AllAlertsPage.text_area_Comment, "Comments", "Test");
        Element.click(AllCasesPage.btn_Cancel, "Canxel Button");
    }

    @Then("^verify reason \"([^\"]*)\"$")
    public void verify_reason(String actual) throws Throwable {
        Element.click(AllCasesPage.Button_Customer_Decision_Complete_All_Maintained,
                "Button_Customer_Decision_Complete_All_Maintained");
        String expected = Element.getSelectedDropdownValue(AllCasesPage.dropdown_Reason);
        assertTrue(expected.contains(actual));
        Element.click(AllCasesPage.btn_Cancel, "Canxel Button");

    }

    @When("^CustomerDecisionComplete\\(AllMaintained\\)$")
    public void customerdecisioncomplete_AllMaintained() throws Throwable {
        Element.click(AllCasesPage.Button_Customer_Decision_Complete_All_Maintained,
                "Button_Customer_Decision_Complete_All_Maintained");
        Element.enterText(AllAlertsPage.text_area_Comment, "Comments", "Test");
        Element.click(AllAlertsPage.btn_Save, "Save Button");

    }

    @Then("^verify CustomerManagementNotReviewed button$")
    public void verify_CustomerManagementNotReviewed_button() throws Throwable {
        assertTrue(Element.IsDisplayed(AllCasesPage.Button_Customer_Management_not_Reviewed));
    }

    @Then("^verify CustomerManagementNotReviewed dropdown values and cancel$")
    public void verify_CustomerManagementNotReviewed_dropdown_values_and_cancel() throws Throwable {
        Element.click(AllCasesPage.Button_Customer_Management_not_Reviewed, "Button_Customer_Management_not_Retrieved");
        List<String> Expected = Arrays.asList("Customer review not completed - referred to other Business Unit"
        ,"Customer review not completed - not within current risk appetite or guidelines",
        "Customer review not completed - review or exit already underway"
        ,"Other");
        List<WebElement> DdnReason = driver.findElements(By.xpath("//select[@name='REASON_CODE']//option"));
        for (WebElement text : DdnReason) {
            String actual = text.getText();
            if (Expected.contains(actual)) {
                System.out.println("Option Found " + actual);
            } else {
                assertFalse("Option not found ="+actual, true);
            }
        }
        Element.click(AllCasesPage.Button_Customer_Management_not_Reviewed, "Button_Customer_Management_not_Retrieved");
        Element.enterText(AllAlertsPage.text_area_Comment, "Comments", "Automation Test");
        Element.click(AllCasesPage.btn_Cancel, "cancel Button");
    }

    @When("^CustomerManagementNotReviewed$")
    public void customermanagementnotreviewed() throws Throwable {
        if (Element.IsDisplayed(AllCasesPage.Button_Customer_Management_not_Reviewed)) {
            Element.click(AllCasesPage.Button_Customer_Management_not_Reviewed, "Button_Customer_Management_not_Retrieved");
            Element.enterText(AllAlertsPage.text_area_Comment, "Comments", "Automation Test");
            Element.click(AllAlertsPage.btn_Save, "Save Button");
        }else {
            fail("CustomerManagementNotReviewed is not displayed");
        }
    }

    @Then("^verify \"([^\"]*)\" Reason is present$")
    public void verify_Reason_is_present(String actual) throws Throwable {
        if (actual.contains("Pending Sign Off")) {
            Element.click(AllCasesPage.Button_PendingSignOff, "Button_PendingSignOff");
        } else if (actual.contains("Sign Off Completed")) {
            Element.click(AllCasesPage.Button_SignOffCompleted, "Button_SignOffCompleted");
        }
        String Reason = Element.getSelectedDropdownValue(AllCasesPage.dropdown_Reason);
        assertEquals(Reason, actual);
    }

    @Then("^verify PendingSignOff Cancel Button$")
    public void verify_PendingSignOff_Cancel_Button() throws Throwable {
        Element.click(AllCasesPage.Button_PendingSignOff, "Button_PendingSignOff");
        Element.enterText(AllAlertsPage.text_area_Comment, "Comments", "Automation Test");
        Element.click(AllCasesPage.btn_Cancel, "Cancel Button");
    }

    @When("^PendingSignOff$")
    public void pendingsignoff() throws Throwable {
        Element.click(AllCasesPage.Button_PendingSignOff, "Button_PendingSignOff");
        Element.enterText(AllAlertsPage.text_area_Comment, "Comments", "Automation Test");
        Element.click(AllCasesPage.btn_Save, "Save Button");
    }

    @Then("^verify SignOffCompleted Cancel Button$")
    public void verify_SignOffCompleted_Cancel_Button() throws Throwable {
        Element.click(AllCasesPage.Button_SignOffCompleted, "Button_SignOffCompleted");
        Element.enterText(AllAlertsPage.text_area_Comment, "Comments", "Automation Test");
        Element.click(AllCasesPage.btn_Cancel, "Cancel Button");
    }

    @When("^SignOffCompleted$")
    public void signoffcompleted() throws Throwable {
        Element.click(AllCasesPage.Button_SignOffCompleted, "Button_SignOffCompleted");
        Element.enterText(AllAlertsPage.text_area_Comment, "Comments", "Automation Test");
        Element.click(AllCasesPage.btn_Save, "Save Button");
    }

    @Then("^verify CreateHRCMCase button is not present$")
    public void verify_CreateHRCMCase_button_is_not_present() throws Throwable {
        try {
            if (!Element.IsDisplayed(By.xpath("//*[text()='Create HRCM']"))) {
                assertTrue(true);
            } else {
                assertTrue(false);

            }
        } catch (Exception e) {
            // TODO: handle exception
        }

    }

    @Then("^verify CreateCase-ManageCustomers button is present$")
    public void verify_CreateCase_ManageCustomers_button_is_present() throws Throwable {
        assertTrue(Element.IsDisplayed(AllAlertsPage.Button_CreateCase_ManageCustomer));
    }

    @Then("^verify ManageCustomer\\(s\\) dropdown values in CustomerManagementCategory$")
    public void verify_ManageCustomer_s_dropdown_values_in_CustomerManagementCategory() throws Throwable {

        Element.click(AllCasesPage.Button_Manage_Customer, "Button_Customer_Management_not_Retrieved");

        List<String> Expected = Arrays.asList("", "Ad-hoc referral", "Adverse Media", "Business Banking referral",
                "Business Through Personal", "CPO referral", "Commercial Referral", "GFIU referral",
                "Multiple Instances of Concern (MIOC)", "Sanctions", "Single Instance of Concern");
        List<WebElement> DdnReason = driver
                .findElements(By.xpath("//select[@name='CUSTOMER_MANAGEMENT_CATEGORY']//option"));
        for (WebElement text : DdnReason) {
            String actual = text.getText();
            if (Expected.contains(actual)) {
                System.out.println("Option Found " + actual);
            } else {
                assertFalse("Option not found ", true);
            }
        }
        Element.click(AllCasesPage.Button_Manage_Customer, "CreateCase_ManageCustomer");
        Element.enterText(AllAlertsPage.text_area_Comment, "Comments", "Automation Test");
        Element.selectByIndex(AllCasesPage.Dropdown_CUSTOMER_MANAGEMENT_CATEGORY, "ddn", 1);
        Element.click(AllCasesPage.btn_Cancel, "cancel Button");
    }

    @When("^ExitConfirmed$")
    public void exitconfirmed() throws Throwable {
        Element.click(AllCasesPage.Button_ExitConfirmed, "Button_ExitConfirmed");
        Element.select(AllCasesPage.dropdown_Reason, "ddn", "Other");
        Element.enterText(AllAlertsPage.text_area_Comment, "Comments", "Test");
        Element.click(AllCasesPage.btn_Save, "save Button");

    }

    @When("^ExitNotConfirmed$")
    public void exitnotconfirmed() throws Throwable {
        Element.click(AllCasesPage.Button_ExitNotConfirmed, "Button_ExitNotConfirmed");
        Element.select(AllCasesPage.dropdown_Reason, "ddn", "");
        Element.enterText(AllAlertsPage.text_area_Comment, "Comments", "Test");
        Element.click(AllCasesPage.btn_Save, "save Button");

    }

    @Then("^verify ExitConfirmed dropdown values and cancel$")
    public void verify_ExitConfirmed_dropdown_values_and_cancel() throws Throwable {

        Element.click(AllCasesPage.Button_ExitConfirmed, "ExitConfirmed");
        List<String> Expected = Arrays.asList("Exit confirmed - Closing the Case", "Other");
        List<WebElement> DdnReason = driver.findElements(By.xpath("//select[@name='REASON_CODE']//option"));
        for (WebElement text : DdnReason) {
            String actual = text.getText();
            if (Expected.contains(actual)) {
                System.out.println("Option Found " + actual);
            } else {
                assertFalse("Option not found ", true);
            }
        }
        Element.click(AllCasesPage.Button_ExitConfirmed, "ExitConfirmed");
        Element.enterText(AllAlertsPage.text_area_Comment, "Comments", "Automation Test");
        Element.click(AllCasesPage.btn_Cancel, "cancel Button");
    }

    @Then("^verify ExitNotConfirmed dropdown values and cancel$")
    public void verify_ExitNotConfirmed_dropdown_values_and_cancel() throws Throwable {

        Element.click(AllCasesPage.Button_ExitNotConfirmed, "ExitNotConfirmed");
        List<String> Expected = Arrays
                .asList("Exit Not Confirmed - Returning to the Customer Management Decisioning status", "Other");
        List<WebElement> DdnReason = driver.findElements(By.xpath("//select[@name='REASON_CODE']//option"));
        for (WebElement text : DdnReason) {
            String actual = text.getText();
            if (Expected.contains(actual)) {
                System.out.println("Option Found " + actual);
            } else {
                assertFalse("Option not found ", true);
            }
        }
        Element.click(AllCasesPage.Button_ExitNotConfirmed, "ExitNotConfirmed");
        Element.enterText(AllAlertsPage.text_area_Comment, "Comments", "Automation Test");
        Element.click(AllCasesPage.btn_Cancel, "cancel Button");
    }

    @Then("^InformationReceived$")
    public void informationreceived() throws Throwable {
        Element.click(AllAlertsPage.Button_InfoReceived, "Info Received");
        Element.enterText(AllAlertsPage.text_area_Comment, "Comments", "Automation Test");
        Element.click(AllCasesPage.btn_Save, "save Button");
    }

    @Then("^verifyMessageIsDisplayedWhileLink FM Alert \"([^\"]*)\"$")
    public void verifymessageisdisplayedwhilelink_FM_Alert(String message) throws Throwable {
        Element.click(AllCasesPage.label_Entities, "Entites");
        Element.click(AllCasesPage.tab_CurrentAlert, "CurrentAlert");
        Element.click(AllCasesPage.link_Current_Alerts, "Link CurrentAlert");
        if (message.contains("Workflow action completed")) {
            Element.enterText(AllAlertsPage.input_Alert_ID, "AlertID", Constants.alert_ID);
        } else {
            Element.enterText(AllAlertsPage.input_Alert_ID, "AlertID", Constants.alert_ID1);
        }
        Element.click(AllAlertsPage.btn_Search, "Search Button");
        Element.click(AllAlertsPage.table_cell_Alert_ID, "AlertID");

        Element.enterText(AllAlertsPage.text_area_Comment, "Comments", "Automation Test");
        Element.click(AllCasesPage.btn_Save, "save Button");
        String Message = Element.getText(AllDisclosuresPage.Label_errorMsg);
        if (message.equalsIgnoreCase(Message) || message.equalsIgnoreCase(Message)) {
            assertTrue(true);
        } else {
            assertTrue(false);
        }
    }

    @Then("^VerifyCaseIDHyperlinkAndLeadsToRespectiveCaseDetailsScreen\\.?$")
    public void verifycaseidhyperlinkandleadstorespectivecasedetailsscreen() throws Throwable {
        Element.click(AllCasesPage.label_Entities, "Entites");
        Element.click(AllCasesPage.tab_CurrentAlert, "CurrentAlert");
        Element.click(AllAlertsPage.table_cell_Alert_ID, "AlertID");
        if (Element.IsDisplayed(AllAlertsPage.link_Alert_Management)) {
            Element.click(AllAlertsPage.link_Alert_Management, "Alert Management");
            Element.click(By.xpath("//a[@class='ab-collapse collapsed']"), "Expand People");
        }
        String caseID = Element.getText(AllAlertsPage.Value_Case_ID);
        assertEquals(Constants.case_ID, caseID);
        Element.click(AllAlertsPage.Value_Case_ID, "Value_Case_ID");
        assertTrue(Element.IsDisplayed(AllAlertsPage.link_toolbar_AlertID));
        Element.click(AllAlertsPage.link_toolbar_AlertID, "link_toolbar_AlertID");
        assertTrue(Element.IsDisplayed(AllAlertsPage.link_toolbar_CaseID));
        Element.click(AllAlertsPage.link_toolbar_CaseID, "link_toolbar_CaseID");

    }

    @Then("^LinkToExistingCase\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\"$")
    public void linktoexistingcase(String caseID,String Type_Sub_Type,String SucessMessage) throws Throwable {
        Element.click(AllAlertsPage.btn_Link_To_Existing_Case, "Link To Existing Case");
        Element.Wait(AllCasesPage.input_Case_ID);
        Element.enterText(AllCasesPage.input_Case_ID, "case id", caseID);
        Element.select(AllCasesPage.dropdown_Type_Sub_Type, "Type_Sub_Type", Type_Sub_Type);
          Element.click(AllAlertsPage.btn_Search, "search");
          Element.click(AllCasesPage.table_colum_Case_ID, "case id");
          Element.enterText(AllCasesPage.textarea_Comment_Text, "comment", "Test");
          Element.click(AllCasesPage.button_Save, "save Button"); String case_ID =
          Element.getText(AllCasesPage.Head_CaseId); String[] split =
          case_ID.split(":"); Constants.case_ID = split[2]; Constants.case_ID =
          Constants.case_ID.startsWith(" ") ? Constants.case_ID.substring(1) :
          Constants.case_ID;

        Element.verifyText(AllCasesPage.label_Success_Message, "Sucess Message",
                SucessMessage);

    }

    @Then("^LinkToCurrentCase\"([^\"]*)\"$")
    public void linktocurrentcase(String SucessMessage) throws Throwable {
        Element.click(AllAlertsPage.btn_Link_To_Current_Case, "Link To Current Case");
        Element.enterText(AllAlertsPage.text_area_Comment, "Comments", "Automation Test");
        Element.click(AllCasesPage.btn_Save, "save Button");
        Element.verifyText(AllCasesPage.label_Success_Message, "Sucess Message",SucessMessage);
    }

    @When("^LinkToNewCase\\\"([^\\\"]*)\\\"$")
    public void linktonewcase(String SucessMessage) throws Throwable {
        if((Constants.AlertTypeOrSubType).equalsIgnoreCase("AML - Financial Markets")) {
            Element.click(AllAlertsPage.FMBookentityAction, "New Case");
            Element.enterText(AllAlertsPage.text_area_Comment, "Comment", "Test");
            Element.click(AllDisclosuresPage.btn_Validate_And_Save, "Save");
        }
        Element.click(AllAlertsPage.btn_Link_To_New_Case, "New Case");
        String case_ID = Element.getText(AllCasesPage.Head_CaseId);
        String[] split = case_ID.split(":");
        Constants.case_ID = split[2];
        Constants.case_ID = Constants.case_ID.startsWith(" ") ? Constants.case_ID.substring(1) : Constants.case_ID;
        Element.verifyText(AllCasesPage.label_Success_Message, "Sucess Message",SucessMessage);
    }
    @When("^CountSearchCaseResults$")
    public void countsearchcaseresults() throws Throwable {

        for (int i = 1; i < 50; i++) {
            if (Element.IsDisplayed(By.xpath("//a[@class='fg-button ui-button ui-state-default next']"))) {
                System.out.println("Working");
                Element.click(By.xpath("//span[@title='Go To Next Page']"), "NextPage");
}else if (Element.IsDisplayed(By.xpath("//a[@class='fg-button ui-button ui-state-default next ui-state-disabled']"))) {
    break;
            }
        }
        String result = Element.getText(By.xpath("//div[@class='dataTables_info']"));
        System.out.println("result"+result);
        String[] split = result.split(" ");
        System.out.println(split[3]);
    }
    @When("^LinkRelatedCases\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\"$")
    public void linkrelatedcases(String CaseID, String Type_Sub_Type,String SucessMessage) throws Throwable {
        Element.click(AllCasesPage.imgbutton_Entities_Dropdown, "Entities Tab");
        Element.click(AllCasesPage.label_RelatedCases, "Related Cases");
        Element.click(AllCasesPage.imgbutton_Link_AnotherCaseToCase, "Link");
        Element.enterText(AllCasesPage.input_Case_ID, "CaseID", CaseID);
        Element.select(AllCasesPage.dropdown_Type_Sub_Type, "Type", Type_Sub_Type);
        Element.click(AllAlertsPage.btn_Search, "Search");
        Element.click(AllCasesPage.table_colum_Case_ID, "Case Id");
        Element.verifyText(AllCasesPage.label_Success_Message, "Sucess Message",
                SucessMessage);

    }
    @When("^LinkCurrentAlert\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\"$")
    public void linkcurrentalert(String AlertID, String Type_Sub_Type, String SucessMessage) throws Throwable {
        Element.click(AllCasesPage.imgbutton_Entities_Dropdown, "Entities Tab");
        Element.click(AllCasesPage.tab_CurrentAlert, "Current ALert");
        Element.click(AllAlertsPage.imgbutton_Link_CurrentAlert, "Link");
        if (AlertID.equals("")) {
            Element.enterText(AllAlertsPage.input_Alert_ID, "AlertID", Constants.alert_ID);
        }else {
            Element.enterText(AllAlertsPage.input_Alert_ID, "AlertID", AlertID);
        }
        Element.select(AllAlertsPage.dropdown_Type_Or_Sub_Type, "Type", Type_Sub_Type);
        Element.click(AllAlertsPage.btn_Search, "Search");
        Element.click(AllAlertsPage.table_cell_Alert_ID,"Alert Id");
        Element.enterText(AllAlertsPage.text_area_Comment, "Comment", "Test");
        Element.click(AllAlertsPage.btn_Save, "save");
        Element.verifyTextContains(AllCasesPage.label_Success_Message, "Sucess Message",
                SucessMessage);
    }

    @When("^LinkTheCreatedAssociatedPartyToCase$")
    public void LinkTheCreatedAssociatedPartyToCase() throws Throwable {
        Element.javaScriptClick(AssociatedPartiesPage.currentAlert_dropdown, "Current Alert dropdown");
        Element.waitFor(2000);
        Element.javaScriptClick(AllCasesPage.imgbutton_Subjects_Dropdown, "Subjects");
        Element.click(AllCasesPage.listdropdown_AssociatedParties, "Other Associated Parties");
        Element.click(AllCasesPage.imgbutton_Link_AssociatedParty_To_Case, "Link Associated Party");
        Element.click(AssociatedPartiesPage.button_Clear, "Clear");
        Element.waitFor(2000);
        Element.enterText(CustomersPage.searchByTaxNumber, "TaxNumber", Constants.TaxNo);
        Element.click(AssociatedPartiesPage.button_Search, "Search");
        String text = Element.getText(AssociatedPartiesPage.table_cell_Name);
        if (Constants.MainSubject.equals("")) {
            if (text.contains("Select")) {
                Constants.MainSubject = text.split(":")[1].trim();
            } else {
                Constants.MainSubject = text.trim();
            }
        }
        Element.click(AssociatedPartiesPage.table_cell_Name, "Associated_PartyName");
        //Element.javaScriptClick(AllCasesPage.imgbutton_Subjects_Dropdown, "Subjects");
        String selectCase = AllCasesPage.select_case.replaceAll("X", Constants.getCase_ID());
        System.out.println(selectCase);
        Element.click(By.xpath(selectCase), "selectCase");
        Element.waitFor(2000);
        Element.javaScriptClick(AllCasesPage.imgbutton_Subjects_Dropdown, "Subjects");
        Element.click(AllCasesPage.listdropdown_AssociatedParties, "Other Associated Parties");
        Element.click(AllCasesPage.imgbutton_Link_AssociatedParty_To_Case, "Link Associated Party");
        Element.click(AssociatedPartiesPage.button_Clear, "Clear");
        Element.waitFor(2000);
        Element.enterText(CustomersPage.searchByTaxNumber, "TaxNumber", Constants.TaxNo);
        Element.click(AssociatedPartiesPage.button_Search, "Search");
        if (Constants.MainSubject.equals("")) {
            if (text.contains("Select")) {
                Constants.MainSubject = text.split(":")[1].trim();
            } else {
                Constants.MainSubject = text.trim();
            }
        }
        Element.click(AssociatedPartiesPage.table_cell_Name, "Associated_PartyName");
    }

    @Then("^Verify whether \"([^\\\"]*)\" is present$")
    public void VerifyWhetherKeyActionIsPresent(String KeyAction) {
        Element.waitFor(2000);
        String keyAction = AllDisclosuresPage.keyActionStatus.replaceAll("X", KeyAction);
        By expectedKeyAction = By.xpath(keyAction);
        if(!Element.IsDisplayed(expectedKeyAction)) {
            Element.click(AllDisclosuresPage.applicationBack_Link, "Application back");
        }
        Element.waitFor(2000);
        if (Element.IsDisplayed(expectedKeyAction)) {
            System.out.println(KeyAction + " key action is displayed");
            Allure.step(KeyAction + " key action is displayed");
        } else {
            fail(KeyAction + " key action not displayed");
        }

    }

    @Then("^Verify the action comment fields \"([^\\\"]*)\"$")
    public void Action_comment_fields(String KeyAction) {
        String keyAction = AllDisclosuresPage.keyActionStatus.replaceAll("X", KeyAction);
        By expectedKeyAction = By.xpath(keyAction);
        Element.click(expectedKeyAction, "Key action");
        Element.waitFor(1000);
        if (Element.IsDisplayed(AllDisclosuresPage.actionCommentSection)) {
            Allure.step("Action comment section is displayed");
            Element.IsDisplayed(AllDisclosuresPage.actionLabel);
            Element.IsDisplayed(AllDisclosuresPage.reasonLabel);
            Element.IsDisplayed(AllDisclosuresPage.commentLabel);
            Element.IsDisplayed(AllDisclosuresPage.cancelLabel);
            Element.IsDisplayed(AllDisclosuresPage.saveLabel);
        } else {
            fail("Action comment section is not displayed");
        }
        Element.IsDisplayed(AllDisclosuresPage.cutomerManKeyActionLabel);
        Element.IsDisplayed(AllDisclosuresPage.customerReviewNotComplete);
        Element.IsDisplayed(AllDisclosuresPage.customerReviewNotCompleteNotWithInCurrent);
        Element.IsDisplayed(AllDisclosuresPage.customerReviewNotCompleteREviewOrExist);
        Element.IsDisplayed(AllDisclosuresPage.customerReviewOther);
    }

    @Then("^Verify the cancel funtionality of action comment \"([^\\\"]*)\"$")
    public void cancel_funtionality_action_Comment(String KeyAction) {
        Element.enterText(AllDisclosuresPage.enterComment, "enter action comment", "Test");
        Element.click(AllDisclosuresPage.cancelLabel, "Cancel");
        String keyActionToCheck = AllDisclosuresPage.keyActionStatus.replaceAll("X", KeyAction);
        By expectedKeyActionToCheck = By.xpath(keyActionToCheck);
        Element.IsDisplayed(expectedKeyActionToCheck);
        Element.click(expectedKeyActionToCheck, "KeyAction");
    }

    @When("^Fill the mandatory action comment fields and click on save \"([^\\\"]*)\", \"([^\\\"]*)\", \"([^\\\"]*)\"$")
    public void fillMandtoryActionCommentFields(String Reason, String KeyAction, String Category) {
        String keyAction = AllDisclosuresPage.keyActionStatus.replaceAll("X", KeyAction);
        By expectedKeyAction = By.xpath(keyAction);
        if(Element.IsDisplayed(expectedKeyAction)) {
            Element.click(expectedKeyAction, "Key action");
            Element.waitFor(1000);
        }


        Element.enterText(AllDisclosuresPage.enterComment, "enter action comment", "Test");
        if(!Category.equals("")) {
            if(Category.contains("Day")) {
                Element.select(AllDisclosuresPage.pendingPeriod, "Pending Period", Category);
            }
            else {
                Element.select(AllDisclosuresPage.customerManCategory, "Customer Category", Category);
            }
        }
        Element.click(AllDisclosuresPage.button_Save, "Save");
    }

    @Then("^Verify the case audit log details \"([^\\\"]*)\", \"([^\\\"]*)\", \"([^\\\"]*)\", \"([^\\\"]*)\"$")
    public void verifyCaseAuditLogDetails(String Reason, String KeyAction,String FromStatus, String ToStatus) {
        Element.click(AllCasesPage.Tab_Audit, "Audit");
        Element.waitFor(2000);
        Element.click(AllDisclosuresPage.actionToDate, "Action To date");
        Element.click(AllDisclosuresPage.todayBTN, "Today Button");
        String column = "Date,Action,Comment,PerformedBy,FromStatus,ToStatus,Reason";
        Element.click(AllDisclosuresPage.button_Search, "search");
        Element.waitFor(1000);
        Element.scrolldown();
        String[] columnArray = column.split(",");
        List<String> columnHeader = new ArrayList<>(Arrays.asList(columnArray));
        List<WebElement> getColumnHeader = driver.findElements(By.xpath(AllDisclosuresPage.getAuditLogColumnHeader));
        List<String> getColumnHeaderText = new ArrayList<String>();
        for (WebElement getName : getColumnHeader) {
            String name = getName.getText().split("&")[0];
            if(name.contains("Date")) {
                name=name.split(" ")[0];
            }
            getColumnHeaderText.add(name.replaceAll("\\s", ""));
        }
        boolean columnCompare = getColumnHeaderText.equals(columnHeader);
        if(columnCompare) {
            System.out.println("column headers are like expected");
            Allure.step("column headers are like expected");
        }else {
            fail("column headers are not like expected");
        }

        LocalDate currentDate = LocalDate.now();
        DateTimeFormatter formatter = DateTimeFormatter.ofPattern("dd/MM/yyyy");
        String date = currentDate.format(formatter);
        Constants.ActionDate=date;
        if (Element.getText(AllDisclosuresPage.table_cell_Date).contains(date)) {
            System.out.println(Element.getText(AllDisclosuresPage.table_cell_Date));
            Allure.step(
                    Element.getText(AllDisclosuresPage.table_cell_Date) + " Date coulmn in audit log verified");
        } else {
            fail("Date coulmn in audit log is not same as expected");
        }
        if (Element.getText(AllDisclosuresPage.table_cell_Action).equalsIgnoreCase(KeyAction)) {
            System.out.println(Element.getText(AllDisclosuresPage.table_cell_Action));
            Allure.step(
                    Element.getText(AllDisclosuresPage.table_cell_Action) + " Key action in audit log verified");
        } else {
            fail("Key action in audit log is not same as expected");
        }
        String comment = KeyAction + ". User Comment: "+ "Test";
        if ((Element.getText(AllDisclosuresPage.table_cell_Comment)).equalsIgnoreCase(comment)) {
            System.out.println(Element.getText(AllDisclosuresPage.table_cell_Comment));
            Allure.step(
                    Element.getText(AllDisclosuresPage.table_cell_Comment) + " Review comment in audit log verified");
        } else {
            fail("Review comment in audit log is not same as expected");
        }
        if ((Element.getText(AllDisclosuresPage.table_cell_PerformedBy)).equalsIgnoreCase(Constants.CurrentUserName)) {
            System.out.println(Element.getText(AllDisclosuresPage.table_cell_PerformedBy));
            Allure.step(Element.getText(AllDisclosuresPage.table_cell_PerformedBy)
                    + " Performent by in audit log verified");
        } else {
            fail("Performed by column in audit log is not same as expected");
        }
        if ((Element.getText(AllDisclosuresPage.table_cell_From)).equalsIgnoreCase(FromStatus)
                & ((Element.getText(AllDisclosuresPage.table_cell_To)).equalsIgnoreCase(ToStatus))) {
            System.out.println("From status and To status verified: " + FromStatus +" "+ ToStatus);
            Allure.step("From status and To status verified: " + FromStatus +" "+ ToStatus);
        } else {
            fail("From status and To status in audit log is not same as expected");
        }
        String reasonUI=Element.getText(AllDisclosuresPage.table_cell_Reason);
        String resonExpected=Reason;
        reasonUI=reasonUI.replaceAll("[^a-zA-Z0-9\\s]", "");
        resonExpected=resonExpected.replaceAll("[^a-zA-Z0-9\\s]", "");
        if (reasonUI.equalsIgnoreCase(resonExpected)){
            System.out.println(Element.getText(AllDisclosuresPage.table_cell_Reason));
            Allure.step(Element.getText(AllDisclosuresPage.table_cell_Reason) + "Reason in audit log verified");
        } else {
            fail("Reason column in audit log is not same as expected");
        }
    }

    @Then("^Verify whether alert status is displayed as linked$")
    public void verifyAlertStatus() {
        Element.click(AllDisclosuresPage.goToAlertDetails, "Go to alert");
        if (Element.IsDisplayed(AllDisclosuresPage.alertLinkedStatus)) {
            Allure.step("Alert status is displayed as Linked as expected");
        } else {
            fail("Alert status is not displayed as Linked as expected");
        }
    }

    @When("^Naviagte to disclosure details from alert details screen$")
    public void naviagteToDisclosureDetailsFromAlertDtls() {
        Element.click(AllDisclosuresPage.goToCaseDetails, "Case details");
        Element.waitFor(1000);
        Element.click(AllDisclosuresPage.contentDropDown, "Content Dropdown");
        Element.click(AllDisclosuresPage.disclosureLink, "Go to disclosure");
        Element.waitFor(1000);
        Element.click(AllDisclosuresPage.editDisclosure, "Edit Disclosure");
        Element.click(AllDisclosuresPage.viewDisclosure, "View Disclosure");
        Element.waitFor(1000);
    }

    @When("^Manually submit the disclosure \"([^\\\"]*)\"$")
    public void manually_submit_the_disclosure(String SuccessMessage) {
        Element.waitFor(1000);
        Element.click(AllDisclosuresPage.sumbitDisclosure, "Manually Submit Disclosure");
        Element.click(AllDisclosuresPage.manuallySubmitFile, "Manually Submit Disclosure");
        Element.click(AllDisclosuresPage.btn_confirm_delete, "Confirm");
        Element.verifyText(AllDisclosuresPage.label_Success_Message, "Success Message", SuccessMessage);
    }

    @When("^Save the AlertID, CaseID, DisclosureID, ActionDate in json inside the folder \"([^\\\"]*)\"$")
    public void saveAlertID_CaseID_DisclosureID_inTo_Json(String FolderName) throws IOException{
        String projectPath = System.getProperty("user.dir");
        String relativePath = "\\src\\test\\resources\\testDataResources";
        String fullPath = projectPath + relativePath + "\\" + FolderName + "\\data.json";
        JSONObject jsonObject = new JSONObject();
        jsonObject.put("AlertID", Constants.alert_ID);
        jsonObject.put("CaseID", Constants.case_ID);
        jsonObject.put("DisclosureID", Constants.DisclosureId);
        jsonObject.put("TaxNo", Constants.TaxNo);
        jsonObject.put("ActionDate", Constants.ActionDate);
        Path path = Paths.get(fullPath);
        FileWriter fileWriter = new FileWriter(path.toFile());
        try {
                 BufferedWriter bufferedWriter = new BufferedWriter(fileWriter);
//	             Gson gson = new GsonBuilder().setPrettyPrinting().create();
//	             String jsonContent = gson.toJson(jsonObject);
//	    	bufferedWriter.write(jsonContent);
//	    	bufferedWriter.close();
          } catch (Exception e) {
            e.printStackTrace();
        }

    }

    @When("^SelectContentDisclosuresFromCaseDetails$")
    public void SelectContentDisclosuresFromCaseDetails() {
        Element.click(AllDisclosuresPage.contentDropDown, "Content Dropdown");
        Element.click(AllDisclosuresPage.disclosureLink, "Go to disclosure");
        Element.waitFor(1000);
    }

    @Then("^Click on Update SAR ID and complete the workflow \"([^\\\"]*)\", \"([^\\\"]*)\"$")
    public void UpdateSARIDAndWorkflow(String SARID, String SuccessMessage) {
        Element.click(AllDisclosuresPage.updateSARID, "SAR Id");
        //Element.javaScriptClick(AllDisclosuresPage.table_cell_UpdateSARID, "SAR Id");
        Element.enterText(NCADisclosureManagementPage.input_URN, "URN", SARID);
        Element.javaScriptClick(NCADisclosureManagementPage.btn_Save, "Save");
        Element.waitFor(1000);
//		Element.verifyText(AllDisclosuresPage.label_Success_Message, "Success Message", SuccessMessage);
    }

    @Then("^Verify the case audit log details post update \"([^\\\"]*)\", \"([^\\\"]*)\", \"([^\\\"]*)\", \"([^\\\"]*)\", \"([^\\\"]*)\", \"([^\\\"]*)\"$")
    public void verifyCaseAuditLogDetailsPostUpdate(String Reason, String KeyAction, String FolderName, String FromStatus, String ToStatus, String Comment) throws IOException {
        Element.click(AllCasesPage.Tab_Audit, "Audit");
        Element.waitFor(2000);
        Element.click(AllDisclosuresPage.actionToDate, "Action To date");
        Element.click(AllDisclosuresPage.todayBTN, "Today Button");
        String column = "Date,Action,Comment,PerformedBy,FromStatus,ToStatus,Reason";
        Element.click(AllDisclosuresPage.button_Search, "search");
        Element.waitFor(1000);
        Element.scrolldown();
        String[] columnArray = column.split(",");
        List<String> columnHeader = new ArrayList<>(Arrays.asList(columnArray));
        List<WebElement> getColumnHeader = driver.findElements(By.xpath(AllDisclosuresPage.getAuditLogColumnHeader));
        List<String> getColumnHeaderText = new ArrayList<String>();
        for (WebElement getName : getColumnHeader) {
            String name = getName.getText().split("&")[0];
            if(name.contains("Date")) {
                name=name.split(" ")[0];
            }
            getColumnHeaderText.add(name.replaceAll("\\s", ""));
        }
        boolean columnCompare = getColumnHeaderText.equals(columnHeader);
        if(columnCompare) {
            System.out.println("column headers are like expected");
            Allure.step("column headers are like expected");
        }else {
            fail("column headers are not like expected");
        }

        String filePath=getTestDataJsonPath(FolderName);

        JsonNode jsonNode = readJsonFile(filePath);

        if (Element.getText(AllDisclosuresPage.table_cell_Action).equalsIgnoreCase(KeyAction)) {
            System.out.println(Element.getText(AllDisclosuresPage.table_cell_Action));
            Allure.step(
                    Element.getText(AllDisclosuresPage.table_cell_Action) + " Key action in audit log verified");
        } else {
            fail("Key action in audit log is not same as expected");
        }
        System.out.println(Element.getText(AllDisclosuresPage.table_cell_Comment));
        if ((Element.getText(AllDisclosuresPage.table_cell_Comment)).equalsIgnoreCase(Comment)) {
            System.out.println(Element.getText(AllDisclosuresPage.table_cell_Comment));
            Allure.step(
                    Element.getText(AllDisclosuresPage.table_cell_Comment) + " Review comment in audit log verified");
        } else {
            fail("Review comment in audit log is not same as expected");
        }
        if ((Element.getText(AllDisclosuresPage.table_cell_From)).equalsIgnoreCase(FromStatus)
                & ((Element.getText(AllDisclosuresPage.table_cell_To)).equalsIgnoreCase(ToStatus))) {
            System.out.println("From status and To status verified: " + FromStatus +" "+ ToStatus);
            Allure.step("From status and To status verified: " + FromStatus +" "+ ToStatus);
        } else {
            fail("From status and To status in audit log is not same as expected");
        }
        String reasonUI=Element.getText(AllDisclosuresPage.table_cell_Reason);
        String resonExpected=Reason;
        reasonUI=reasonUI.replaceAll("[^a-zA-Z0-9\\s]", "");
        resonExpected=resonExpected.replaceAll("[^a-zA-Z0-9\\s]", "");
        if (reasonUI.equalsIgnoreCase(resonExpected)) {
            System.out.println(Element.getText(AllDisclosuresPage.table_cell_Reason));
            Allure.step(Element.getText(AllDisclosuresPage.table_cell_Reason) + "Reason in audit log verified");
        } else {
            fail("Reason column in audit log is not same as expected");
        }
    }

    @Then("^Verify the previous,previous previous status from Cases table$")
    public void previous_PreviousPrevious_Status_from_Cases_table() throws ClassNotFoundException, IOException, SQLException {
        String sqlQuery = "Select PREV_STATUS_CODE, PREV_PREV_STATUS_CODE From CASES Where Case_Identifier='X'";
        sqlQuery = sqlQuery.replaceAll("X", Constants.getCase_ID());
        Connection connection=ConnectToDB();
        Statement statement = connection.createStatement();
                ResultSet resultSet = statement.executeQuery(sqlQuery) ;
            while (resultSet.next()) {
                String previousStatus = resultSet.getString("PREV_STATUS_CODE");
                String previousPreviousStatus = resultSet.getString("PREV_PREV_STATUS_CODE");
                System.out.println("PreviousStatusCode: " + previousStatus);
                System.out.println("PreviousPreviousStatusCode: " + previousPreviousStatus);
            }

    }

    @Then("^Click on the Edit button and click Rework button to complete the workflow \"([^\\\"]*)\"$")
    public void reworkDisclosure(String SuccessMessage) {
        Element.click(AllDisclosuresPage.editButton, "Edit");
        Element.click(AllDisclosuresPage.reworkButton, "Rework");
        Element.enterText(AllDisclosuresPage.disclosureComment, "ReworkComment", "Test");
        Element.javaScriptClick(NCADisclosureManagementPage.btn_Save, "Save");
        Element.waitFor(1000);
//		Element.verifyText(AllDisclosuresPage.label_Success_Message, "Success Message", SuccessMessage);
    }

    @Then("^Click on the Rework button$")
    public void clickReworkButton() {
        Element.waitFor(1000);
        Element.click(AllDisclosuresPage.reworkButton, "Rework");
    }

    @Then("^Verify whether \"([^\\\"]*)\" is not displayed$")
    public void VerifyWhetherKeyActionIsNotPresent(String KeyAction) {
        Element.waitFor(2000);
        String keyAction = AllDisclosuresPage.keyActionStatus.replaceAll("X", KeyAction);
        By expectedKeyAction = By.xpath(keyAction);
        if(!Element.IsDisplayed(expectedKeyAction)) {
            Element.click(AllDisclosuresPage.applicationBack_Link, "Application back");
        }
        Element.waitFor(2000);
        if (Element.IsDisplayed(expectedKeyAction)) {
            fail(KeyAction + " key action is displayed");

        } else {
            System.out.println(KeyAction + " key action is not displayed as expected");
            Allure.step(KeyAction + " key action is not displayed as expected");
        }

    }

    @Then("^LinkCardToCase$")
    public void LinkCardToCase() {
        Element.waitFor(2000);
        Element.javaScriptClick(AllAlertsPage.imgbutton_Entities_Dropdown, "Entities"); // added by BAE
        Element.click(AllAlertsPage.case_Entites_Cards, "Cards");
        Element.click(AllAlertsPage.img_button_linkCardToCase, "Link Transaction to the Alert");
        Element.click(TransactionsPage.button_Clear, "Clear");
        Element.click(AllAlertsPage.input_issuedDate_Card, "IssuedDate");
        Element.click(AllAlertsPage.todayButton, "TodayButton");
        Element.click(TransactionsPage.button_Search, "Search");
        Element.click(AllAlertsPage.selectCard, "Link to current Alert");
    }

    @Then("^UnLinkCardFromCase$")
    public void UnLinkCardFromCase() throws InterruptedException {
        Element.waitFor(2000);
        Element.javaScriptClick(AllAlertsPage.imgbutton_Entities_Dropdown, "Entities"); // added by BAE
        Element.click(AllAlertsPage.case_Entites_Cards, "Cards");
        Element.waitForProcessingPopup();
        List<WebElement> cardCount= driver.findElements(By.xpath(AllCasesPage.getCardListCount));
        int intialCount= cardCount.size();
        Element.click(AllCasesPage.selctCheckBox, "Checbox");
        Element.click(AllCasesPage.unLinkCard, "Unlink");
        List<WebElement> cardCountNew= driver.findElements(By.xpath(AllCasesPage.getCardListCount));
        int finalCount= cardCount.size();
        if(intialCount==finalCount) {
            System.out.println("Added card unlinked");
            Allure.step("Added card unlinked");
        }else {
            fail("Added card not unlinked");
        }
    }

    @Then("^LinkCustomerToNewCase \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void LinkCustomerToNewCase(String CustomerID, String SuccessMessage,String CASE_NAME, String CASE_DESCRIPTION,
            String ORGANIZATION_UNIT, String TypeSubType) throws InterruptedException {
        Element.javaScriptClick(AllCasesPage.imgbutton_Subjects_Dropdown, "Subjects"); // added by BAE
        Element.click(AllCasesPage.listdropdown_Customers, "Customers");
        Element.click(AllCasesPage.selectCheckkBox, "Select Checkbox");
        Element.click(AllCasesPage.newCaseFromCustomer, "Create New Case");
        CreateCasePageComponents createCasePageComponents=new CreateCasePageComponents();
        createCasePageComponents.VerifyMandatoryFieldsAndCreateCase(CASE_NAME,CASE_DESCRIPTION,ORGANIZATION_UNIT,TypeSubType,SuccessMessage);
        LinkCustomerToCase(CustomerID,SuccessMessage);
    }

    @Then("^LinkAccountsToNewCase \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void LinkAccountsToNewCase(String AccountNumber, String SuccessMessage,String CASE_NAME, String CASE_DESCRIPTION,
            String ORGANIZATION_UNIT, String TypeSubType) throws InterruptedException {
        Element.javaScriptClick(AllCasesPage.imgbutton_Entities_Dropdown, "Entities"); // added by BAE
        Element.click(AllCasesPage.listdropdown_Accounts, "Accounts form Entities list");
        Element.click(AllCasesPage.selectCheckkBox, "Select Checkbox");
        Element.click(AllCasesPage.newCaseFromAccount, "Create New Case");
        CreateCasePageComponents createCasePageComponents=new CreateCasePageComponents();
        createCasePageComponents.VerifyMandatoryFieldsAndCreateCase(CASE_NAME,CASE_DESCRIPTION,ORGANIZATION_UNIT,TypeSubType,SuccessMessage);
        LinkAccountsToCase(AccountNumber,SuccessMessage);
    }

    @Then("^LinkTransactionsToNewCase \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void LinkTransactionsToNewCase(String TransactionID, String SuccessMessage,String CASE_NAME, String CASE_DESCRIPTION,
            String ORGANIZATION_UNIT, String TypeSubType) throws InterruptedException {
        Element.javaScriptClick(AllCasesPage.imgbutton_Entities_Dropdown, "Entities"); // added by BAE
        Element.click(AllCasesPage.listdropdown_Transactions, "Transactions form Entities list");
        Element.click(AllCasesPage.selectCheckkBox, "Select Checkbox");
        Element.click(AllCasesPage.newCaseFromTRx, "Create New Case");
        CreateCasePageComponents createCasePageComponents=new CreateCasePageComponents();
        createCasePageComponents.VerifyMandatoryFieldsAndCreateCase(CASE_NAME,CASE_DESCRIPTION,ORGANIZATION_UNIT,TypeSubType,SuccessMessage);
        LinkTransactionsToCase(TransactionID,SuccessMessage);
    }

    @Then("^LinkCardToNewCase \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void LinkCardToNewCase(String SuccessMessage,String CASE_NAME, String CASE_DESCRIPTION,
            String ORGANIZATION_UNIT, String TypeSubType) throws InterruptedException {
        Element.javaScriptClick(AllAlertsPage.imgbutton_Entities_Dropdown, "Entities"); // added by BAE
        Element.click(AllAlertsPage.case_Entites_Cards, "Cards");
        Element.click(AllCasesPage.selectCheckkBox, "Select Checkbox");
        Element.click(AllCasesPage.newCaseFromCard, "Create New Case");
        CreateCasePageComponents createCasePageComponents=new CreateCasePageComponents();
        createCasePageComponents.VerifyMandatoryFieldsAndCreateCase(CASE_NAME,CASE_DESCRIPTION,ORGANIZATION_UNIT,TypeSubType,SuccessMessage);
        LinkCardToCase();
    }

    @Then("^Verify whether \"([^\\\"]*)\" action is not not present$")
    public void VerifyKeyActionIsNotPresent(String KeyAction) {
        Element.waitFor(2000);
        String keyAction = AllDisclosuresPage.keyActionStatus.replaceAll("X", KeyAction);
        By expectedKeyAction = By.xpath(keyAction);
        Element.waitFor(2000);
        if (Element.IsDisplayed(expectedKeyAction)) {
            fail(KeyAction + " key action not displayed");
        } else {
            System.out.println(KeyAction + " key action is not displayed as expected");
            Allure.step(KeyAction + " key action is not displayed as expected");
        }

    }

    @Then("^Verify the reason dropdown for \"([^\\\"]*)\" action$")
    public void verifyReasonDropDown(String KeyActoin) {
        if(KeyActoin.equalsIgnoreCase("Pending")) {
            String expected="5 Days - Core Investigations ACU Chaser,10 Days - Pending Sign Off,10 Days - Core Investigations Pending Further Info,15 Days - Core Investigations Pending KYC/KYB,3 Months - Quarterly Review,6 Months - Half Yearly Review";
            List<WebElement> actual = driver.findElements(By.xpath(AllDisclosuresPage.getPendingActionDD));
            List<String> actualList=new ArrayList<String>();
            for(WebElement element:actual) {
                actualList.add(Element.getText(element).replaceAll("\\s", ""));
            }
            expected=expected.replaceAll("\\s", "");
            String[]expectedArray=expected.split(",");
            List<String> expectedList=new ArrayList<>(Arrays.asList(expectedArray));
            boolean isEqual = expectedList.equals(actualList);
            if (isEqual) {
                System.out.println("Dropdown values are same");

            } else {
                fail("Dropdown values are notsame");
            }
        }
    }

    @Then("^Verify the category dropdown for \"([^\\\"]*)\" action$")
    public void verifyCategoryDropDown(String KeyActoin) {
        if(KeyActoin.equalsIgnoreCase("Pending")) {
            String expected="Ad-hoc referral,Adverse Media,Business Banking referral,Business Through Personal,CPO referral,Commercial Referral,GFIU referral,Multiple Instances of Concern (MIOC),Sanctions,Single Instance of Concern";
            List<WebElement> actual = driver.findElements(By.xpath(AllDisclosuresPage.getPendingActionDD));
            List<String> actualList=new ArrayList<String>();
            for(WebElement element:actual) {
                actualList.add(Element.getText(element).replaceAll("\\s", ""));
            }
            expected=expected.replaceAll("\\s", "");
            String[]expectedArray=expected.split(",");
            List<String> expectedList=new ArrayList<>(Arrays.asList(expectedArray));
            boolean isEqual = expectedList.equals(actualList);
            if (isEqual) {
                System.out.println("Dropdown values are same");

            } else {
                fail("Dropdown values are notsame");
            }
        }
    }

    @When("^Naviagte to disclosure details from case details screen$")
    public void naviagteToDisclosureDetailsFromCaseDtls() {
        Element.click(AllDisclosuresPage.goToCaseDetails, "Case details");
        Element.waitFor(1000);
        Element.click(AllDisclosuresPage.contentDropDown, "Content Dropdown");
        Element.click(AllDisclosuresPage.disclosureLink, "Go to disclosure");
        Element.waitFor(1000);
    }

    @When("^OpenCaseDetails$")
    public void OpenCaseDetails() {
        Element.click((By.xpath("//*[@role='row'][1]//a")), "Case ID " + Constants.case_ID);
        System.out.println("Case ID is: " + Constants.case_ID);
    }

    @When("^LinkToNewCaseIfAvailable\"([^\"]*)\"$")
    public void linktonewcaseIfAvailable(String SucessMessage) throws Throwable {
        String keyActionElement=AllAlertsPage.actionButton.replaceAll("X", "Link to New Case");
        By keyAction=By.xpath(keyActionElement);
        Element.waitFor(2000);
        if(Element.IsDisplayed(keyAction)) {
        if((Constants.AlertTypeOrSubType).equalsIgnoreCase("AML - Financial Markets")) {
            Element.click(AllAlertsPage.FMBookentityAction, "New Case");
            Element.enterText(AllAlertsPage.text_area_Comment, "Comment", "Test");
            Element.click(AllDisclosuresPage.btn_Validate_And_Save, "Save");
        }
        Element.click(AllAlertsPage.btn_Link_To_New_Case, "New Case");
        String case_ID = Element.getText(AllCasesPage.Head_CaseId);
        String[] split = case_ID.split(":");
        Constants.case_ID = split[2];
        Constants.case_ID = Constants.case_ID.startsWith(" ") ? Constants.case_ID.substring(1) : Constants.case_ID;
        Element.verifyText(AllCasesPage.label_Success_Message, "Sucess Message",SucessMessage);
        }
    }

    @Then("^Verify case management section header$")
    public static void CaseManagementHeader() {
        Element.waitFor(2000);
        Element.IsDisplayed(AllCasesPage.customerManSec);
        Element.click(AllCasesPage.customerManSecExpand, "customerManSecExpand");
        Element.IsDisplayed(AllCasesPage.customerManSec);
    }

    @Then("^Verify whether disclosure status is displayed as \"([^\"]*)\"$")
    public void disclosureStatus(String status) {
        String DisclosureStatus=Element.getText(AllCasesPage.disclosureStatus);
        if(status.equalsIgnoreCase(DisclosureStatus)) {
            System.out.println("Disclosure status matched");
            Allure.step("Disclosure status matched");
        }else {
            System.out.println("Disclosure status not matched");
            fail("Disclosure status not matched");
        }

    }

    @When("^NavigateToCaseDetials$")
    public void navigateToCaseDetials() {
        Element.click(AllCasesPage.caseDeatails, "caseDeatails");
        Element.waitFor(2000);
    }

    @When("^NavigateToCaseTabAndCreateCase$")
    public void NavigateToCaseTabAndCreateCase() {
        Element.click(AllCasesPage.caseTab, "caseTab");
        Element.click(AllCasesPage.createNewCaseOnCustomer, "createNewCaseOnCustomer");
    }

    @When("^OpenExistingCaseToLink$")
    public void OpenExistingCaseToLink() {
        String case_ID = Element.getText(AllCasesPage.table_colum_Case_ID);
        Element.click(AllCasesPage.table_colum_Case_ID, "Case ID " + case_ID);

    }
}