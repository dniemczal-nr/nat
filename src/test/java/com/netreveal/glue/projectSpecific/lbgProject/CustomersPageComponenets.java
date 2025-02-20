package com.netreveal.glue.projectSpecific.lbgProject;

import static org.junit.Assert.assertEquals;
import static org.junit.Assert.assertFalse;
import static org.junit.Assert.assertTrue;
import static org.junit.Assert.fail;

import java.io.BufferedReader;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileNotFoundException;
import java.io.FileReader;
import java.io.IOException;
import java.nio.file.FileSystems;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.PathMatcher;
import java.nio.file.Paths;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.time.Duration;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Calendar;
import java.util.Date;
import java.util.GregorianCalendar;
import java.util.List;
import java.util.Properties;
import java.util.Random;
import java.util.concurrent.TimeUnit;
import com.netreveal.glue.projectSpecific.lbgProject.commonFunctions.Common;
import com.netreveal.pages.projectSpecific.lbgProject.*;
import com.netreveal.glue.projectSpecific.lbgProject.reusable.*;
import io.cucumber.java.en.Given;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;
import io.qameta.allure.Allure;
import org.apache.commons.io.FileUtils;
import org.openqa.selenium.By;
import org.openqa.selenium.JavascriptExecutor;
import org.openqa.selenium.NoSuchElementException;
import org.openqa.selenium.OutputType;
import org.openqa.selenium.TakesScreenshot;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.interactions.Actions;
import org.openqa.selenium.support.ui.ExpectedConditions;
import org.openqa.selenium.support.ui.WebDriverWait;
import junit.framework.Assert;
import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;

public class CustomersPageComponenets extends Common {
       
    @When("^SearchCustomerByCustomerID \"([^\\\"]*)\"$")
    public void SearchCustomerByCustomerID(String CustomerID) {
        Element.click(CustomersPage.button_Clear, "Clear");
        Element.enterText(CustomersPage.input_Customer_ID, "Customer Id", CustomerID);
        Element.click(CustomersPage.button_search, "Search");
        Element.waitForProcessingPopup();
        // Element.hitEnterButton(CustomersPage.input_Customer_ID);
        VerifySerachResultsInTable(CustomersPage.tablecell_CutomerID, CustomerID, "Customer ID");
    }

    @When("^SearchCustomerByCustomerName \"([^\\\"]*)\"$")
    public void SearchCustomerByCustomerName(String CUSTOMER_NAME) throws InterruptedException {
        Element.click(CustomersPage.button_Clear, "Clear");
        Element.enterText(CustomersPage.input_Customer_Name, "Customer Name", CUSTOMER_NAME);
        Element.click(CustomersPage.button_search, "Search");
        /*
         * while (Element.IsDisplayed(AllAlertsPage.popup_processing)) {
         * Element.waitFor(5000);}
         * //VerifySerachResultsInTable(CustomersPage.tablecell_CutomerName,
         * CUSTOMER_NAME, "CUSTOMER NAME");
         */
    }

    @When("^SearchCustomerByTaxNumber \"([^\\\"]*)\"$")
    public void SearchCustomerByTaxNumber(String TaxNumber) throws InterruptedException {
        Element.click(CustomersPage.button_Clear, "Clear");
        Element.enterText(CustomersPage.input_Tax_Number, "Tax Number", TaxNumber);
        Element.click(CustomersPage.button_search, "Search");
        while (Element.IsDisplayed(AllAlertsPage.popup_processing)) {
            Element.waitFor(1000);
        }
        VerifySerachResultsInTable(CustomersPage.tablecell_TaxNumber, TaxNumber, "Tax Number");
    }

    @When("^SearchCustomerByNationality \"([^\\\"]*)\"$")
    public void SearchCustomerByNationality(String CustomerNationality) throws InterruptedException {
        Element.click(CustomersPage.button_Clear, "Clear");
        Element.enterText(CustomersPage.input_Customer_ID, "Customer ID", "%E%");
        if (Element.IsDisplayed(CustomersPage.plusbutton_Supplementary_Attributes)) {
            Element.click(CustomersPage.plusbutton_Supplementary_Attributes, "Supplementary Attributes plusbutton");
        }
        Element.enterText(CustomersPage.input_NATIONALITIY, "Nationality", "%" + CustomerNationality + "%");
        Element.click(CustomersPage.button_search, "Search");
        VerifySerachResultsInTable(CustomersPage.tablecell_Nationality_1, CustomerNationality, "Nationality");
    }

    @When("^SearchCustomerByDateOfBirth \"([^\\\"]*)\"$")
    public void SearchCustomerByDateOfBirth(String CustomerDOB) throws InterruptedException {
        Element.click(CustomersPage.button_Clear, "Clear");
        Element.enterText(CustomersPage.input_Customer_ID, "Customer ID", "%E%");
        if (Element.IsDisplayed(CustomersPage.plusbutton_Supplementary_Attributes)) {
            Element.click(CustomersPage.plusbutton_Supplementary_Attributes, "Supplementary Attributes plusbutton");
        }
        Element.enterText(CustomersPage.input_DATE_OF_BIRTH_FROM, "Date Of Birth From:", CustomerDOB);
        Element.enterText(CustomersPage.input_DATE_OF_BIRTH_TO, "Date Of Birth To:", CustomerDOB);
        Element.click(CustomersPage.button_search, "Search");
        VerifySerachResultsInTable(CustomersPage.tablecell_Date_Of_Birth, CustomerDOB, "Date Of Birth");
    }

    @When("^SearchCustomerByOccupation \"([^\\\"]*)\"$")
    public void SearchCustomerByOccupation(String CustomerOccupation) throws InterruptedException {
        Element.click(CustomersPage.button_Clear, "Clear");
        Element.enterText(CustomersPage.input_Customer_ID, "Customer ID", "%E%");
        if (Element.IsDisplayed(CustomersPage.plusbutton_Supplementary_Attributes)) {
            Element.click(CustomersPage.plusbutton_Supplementary_Attributes, "Supplementary Attributes plusbutton");
        }
        Element.enterText(CustomersPage.input_OCCUPATION, "Occupation", CustomerOccupation);
        Element.click(CustomersPage.button_search, "Search");
        VerifySerachResultsInTable(CustomersPage.tablecell_Occupation, CustomerOccupation, "Occupation");
    }

    @When("^SearchCustomerByBranchName \"([^\\\"]*)\"$")
    public void SearchCustomerByBranchName(String Branch_Name) throws InterruptedException {
        Element.click(CustomersPage.button_Clear, "Clear");
        Element.enterText(CustomersPage.input_Branch_Name, "Branch Name", Branch_Name);
        Element.click(CustomersPage.button_search, "Search");
        Element.scrolldown();
        // Element.click(CustomersPage.tablecell_CutomerName, "Customer Name");
        List<WebElement> search_table_rows = driver.findElements(CustomersPage.tablecell_CutomerName);
        boolean tax = true;
        for (int i = 0; i < search_table_rows.size(); i++) {
            List<WebElement> search_table_rowss = driver.findElements(CustomersPage.tablecell_CutomerName);
            Element.javaScriptClickWebElement(search_table_rowss.get(i), "search result");
            Element.click(CustomersPage.button_View_Full_Details, "View Full Details");
            String branch_name = Element.getText(CustomersPage.link_Branch_Name);
            System.out.println("branch_name:" + branch_name);
            System.out.println("Branch NAme:" + Branch_Name);
            if (branch_name.equals(Branch_Name)) {
                // Do Nothing
            } else {
                tax = false;
            }
            Element.click(CustomersPage.button_Back, "Back");
            // Element.click(CustomersPage.button_Back, "Back");
            Element.waitFor(2000);
            break;
        }
        if (tax == true) {

            Allure.step("Branch Name successfully displayed to the user");
            // CRAFT_Report.LogInfo("Verify Search Result", "Customers marked against
            // "+CRAFT_DB.getData("Branch_Name")+ "Branch Name successfully displayed to the
            // user", Status.PASS);
            // Customers marked against chosen Tax Number successfully displayed to the user
        } else {

            fail("Branch Name not displayed to the user");
            // CRAFT_Report.LogInfo("Verify Search Result", "Customers marked against
            // "+CRAFT_DB.getData("Branch_Name")+ "Branch Name not displayed to the user",
            // Status.FAIL);
        }
    }

    @When("^SearchCustomerByRelationshipManager \"([^\\\"]*)\"$")
    public void SearchCustomerByRelationshipManager(String Relationship_Manager) throws InterruptedException {
        Element.click(CustomersPage.button_Clear, "Clear");
        Element.enterText(CustomersPage.input_Relationship_Manager, "Relationship Manager", Relationship_Manager);
        Element.click(CustomersPage.button_search, "Search");
        // Element.click(CustomersPage.tablecell_CutomerName, "Customer Name");
        List<WebElement> search_table_rows = driver.findElements(CustomersPage.tablecell_CutomerName);
        boolean tax = true;
        for (int i = 0; i < search_table_rows.size(); i++) {
            List<WebElement> search_table_rowss = driver.findElements(CustomersPage.tablecell_CutomerName);
            search_table_rowss.get(i).click();
            Element.click(CustomersPage.button_View_Full_Details, "View Full Details");
            String rel_manager_name = Element.getText(CustomersPage.link_RelationshipManagerName);

            if (rel_manager_name.equals(Relationship_Manager)) {
                // Do Nothing
            } else {
                tax = false;
            }
            Element.click(CustomersPage.button_Back, "Back");
            Element.click(CustomersPage.button_Back, "Back"); // uncommented by BAE
            break;
        }
        if (tax == true) {

            Allure.step(
                    "Customers marked against \"+Relationship_Manager+ \" Relationship Manager successfully displayed to the user");
            // CRAFT_Report.LogInfo("Verify Search Result", "Customers marked against
            // "+Relationship_Manager+ " Relationship Manager successfully displayed to the
            // user", Status.PASS);
            // Customers marked against chosen Tax Number successfully displayed to the user
        } else {

            fail("+Relationship_Manager+ \" Relationship Manager not displayed to the user");
            // CRAFT_Report.LogInfo("Verify Search Result", "Customers marked against
            // "+Relationship_Manager+ " Relationship Manager not displayed to the user",
            // Status.FAIL);
        }
    }

    @When("^SearchCustomerBySortCode \"([^\\\"]*)\"$")
    public void SearchCustomerBySortCode(String Bank_Sort_Code) throws InterruptedException {
        Element.click(CustomersPage.button_Clear, "Clear");
        Element.enterText(CustomersPage.input_Sort_Code, "Relationship Manager", Bank_Sort_Code);
        Element.click(CustomersPage.button_search, "Search");
        Element.waitForProcessingPopup();
        // Element.click(CustomersPage.tablecell_CutomerName, "Customer Name");
        Element.scrolldown();
        List<WebElement> search_table_rows = driver.findElements(CustomersPage.tablecell_CutomerName);
        boolean tax = false;
        for (int i = 0; i < search_table_rows.size(); i++) {
            List<WebElement> search_table_rowss = driver.findElements(CustomersPage.tablecell_CutomerName);
            Element.javaScriptClickWebElement(search_table_rowss.get(i), "search result");
            Element.waitForProcessingPopup();
            if(!Element.IsDisplayed(CustomersPage.lockedNotification)) {
            Element.click(CustomersPage.button_View_Full_Details, "View Full Details");
            String rel_manager_name = Element.getText(CustomersPage.label_Sort_Code);

            if (rel_manager_name.contains(Bank_Sort_Code.replaceAll("%", ""))) {
                tax = true;
            } else {
                tax = false;
            }
            }
            Element.click(CustomersPage.button_Back, "Back");
            // Element.click(CustomersPage.button_Back, "Back");
            Element.waitForProcessingPopup();
            break;
        }
        if (tax == true) {

            Allure.step(" Sort Code successfully displayed to the user");
            // CRAFT_Report.LogInfo("Verify Search Result", "Customers marked against this
            // "+Bank_Sort_Code+ " Sort Code successfully displayed to the user",
            // Status.PASS);
            // Customers marked against chosen Tax Number successfully displayed to the user
        } else {

            fail("Sort Code not displayed to the user");
            // CRAFT_Report.LogInfo("Verify Search Result", "Customers marked against this
            // "+Bank_Sort_Code+ " Sort Code not displayed to the user", Status.FAIL);
        }
    }

    @When("^SearchCustomerByCustomerType \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void SearchCustomerByCustomerType(String CustomerID, String CustomerType) throws InterruptedException {
        Element.click(CustomersPage.button_Clear, "Clear");
        Element.enterText(CustomersPage.input_Customer_ID, "Customer Id", CustomerID);
        if (Element.IsDisplayed(CustomersPage.plusbutton_Supplementary_Attributes)) {
            Element.click(CustomersPage.plusbutton_Supplementary_Attributes, "Supplementary Attributes plusbutton_");
        }
        Element.select(CustomersPage.dropdown_CUSTOMER_TYPE, "Customer Type", CustomerType);
        Element.click(CustomersPage.button_search, "Search");
        Element.waitFor(2000);
        // Element.click(CustomersPage.tablecell_CutomerName, "Customer Name");
        List<WebElement> search_table_rows = driver.findElements(CustomersPage.tablecell_CutomerName);
        boolean tax = true;
        for (int i = 0; i < search_table_rows.size(); i++) {
            List<WebElement> search_table_rowss = driver.findElements(CustomersPage.tablecell_CutomerName);
            search_table_rowss.get(i).click();
            String[] summary = Element.getText(CustomersPage.label_Customer_Summary).split(" ");
            String cus_type = summary[0];
            if (cus_type.equals(CustomerType)) {
                // Do Nothing
            } else {
                tax = false;
            }
            Element.click(CustomersPage.button_Back, "Back");
        }
        if (tax == true) {

            Allure.step("successfully displayed to the user");
            // CRAFT_Report.LogInfo("Verify Search Result", "Customers marked against
            // Customer Type "+CRAFT_DB.getData("CustomerType")+ " successfully displayed to
            // the user", Status.PASS);
            // Customers marked against chosen Tax Number successfully displayed to the user
        } else {

            fail("Code not displayed to the user");
            // CRAFT_Report.LogInfo("Verify Search Result", "Customers marked against
            // Customer Type "+CRAFT_DB.getData("CustomerType")+ " Code not displayed to the
            // user", Status.FAIL);
        }
    }

    @When("^SearchCustomerByOrgUnit \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void SearchCustomerByOrgUnit(String CustomerID, String ORGANIZATION_UNIT) throws InterruptedException {
        Element.click(CustomersPage.button_Clear, "Clear");
        Element.enterText(CustomersPage.input_Customer_ID, "Customer Id", CustomerID);
        if (Element.IsDisplayed(CustomersPage.plusbutton_Supplementary_Attributes)) {
            Element.click(CustomersPage.plusbutton_Supplementary_Attributes, "Supplementary Attributes plusbutton_");
        }
        Element.select(CustomersPage.dropdown_ORGUNIT, "Organization Unit", ORGANIZATION_UNIT);
        Element.click(CustomersPage.button_search, "Search");
        Element.waitFor(2000);
        // Element.click(CustomersPage.tablecell_CutomerName, "Customer Name");
        Element.scrolldown();
        List<WebElement> search_table_rows = driver.findElements(CustomersPage.tablecell_CutomerName);
        boolean tax = true;
        for (int i = 0; i < search_table_rows.size(); i++) {
            List<WebElement> search_table_rowss = driver.findElements(CustomersPage.tablecell_CutomerName);
            Element.javaScriptClickWebElement(search_table_rowss.get(i), "search result");
            String org_unit = Element.getText(CustomersPage.label_Org_Unit);

            if (org_unit.equals(ORGANIZATION_UNIT)) {
                // Do Nothing
            } else {
                tax = false;
            }
            Element.click(CustomersPage.button_Back, "Back");

        }
        if (tax == true) {

            Allure.step(
                    "Customers marked against Orgnanization Unit \"+ORGANIZATION_UNIT+ \" successfully displayed to the user");
            // CRAFT_Report.LogInfo("Verify Search Result", "Customers marked against
            // Orgnanization Unit "+ORGANIZATION_UNIT+ " successfully displayed to the
            // user", Status.PASS);
            // Customers marked against chosen Tax Number successfully displayed to the user
        } else {
            fail("Customers marked against Orgnanization Unit \"+ORGANIZATION_UNIT+ \"  not displayed to the user");

            // CRAFT_Report.LogInfo("Verify Search Result", "Customers marked against
            // Orgnanization Unit "+ORGANIZATION_UNIT+ " not displayed to the user",
            // Status.FAIL);
        }
    }

    @When("^SearchCustomerByCDDRisk \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void SearchCustomerByCDDRisk(String CustomerID, String CDDRisk) throws InterruptedException {
        Element.click(CustomersPage.button_Clear, "Clear");
        Element.enterText(CustomersPage.input_Customer_ID, "Customer Id", CustomerID);
        if (Element.IsDisplayed(CustomersPage.plusbutton_Supplementary_Attributes)) {
            Element.click(CustomersPage.plusbutton_Supplementary_Attributes, "Supplementary Attributes plusbutton_");
        }
        Element.select(CustomersPage.dropdown_CDD_Risk, "CDD Risk", CDDRisk);
        Element.click(CustomersPage.button_search, "Search");
        if (!Element.IsDisplayed(CustomersPage.tablecell_CDD_Risk)) {
            Element.click(CustomersPage.button_addRemoveColumns, "+/- columns");
            Element.click(CustomersPage.button_CDDRisk, "CDD Risk");
            // Element.click(CustomersPage.button_addRemoveColumns, "+/- columns");
        }
        VerifySerachResultsInTable(CustomersPage.tablecell_CDD_Risk, CDDRisk, "CDD Risk");
    }

    @When("^SearchCustomerByCustomerCategory \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void SearchCustomerByCustomerCategory(String CustomerID, String CustomerCategory)
            throws InterruptedException {
        Element.click(CustomersPage.button_Clear, "Clear");
        Element.enterText(CustomersPage.input_Customer_ID, "Customer Id", CustomerID);
        if (Element.IsDisplayed(CustomersPage.plusbutton_Supplementary_Attributes)) {
            Element.click(CustomersPage.plusbutton_Supplementary_Attributes, "Supplementary Attributes plusbutton_");
        }
        Element.select(CustomersPage.dropdown_CUSTOMER_CATEGORY, "Customer Category", CustomerCategory);
        Element.click(CustomersPage.button_search, "Search");
        while (Element.IsDisplayed(AllAlertsPage.popup_processing)) {
            Element.waitFor(1000);
        }
        if (!Element.IsDisplayed(CustomersPage.tablecell_Customer_category)) {
            Element.click(CustomersPage.button_addRemoveColumns, "+/- columns");
            Element.click(CustomersPage.button_Customer_category, "Cusomer Categoryt");
        }
        VerifySerachResultsInTable(CustomersPage.tablecell_Customer_category, CustomerCategory, "Customer Category");
    }

    @When("^SearchCustomerByPEPStatus \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void SearchCustomerByPEPStatus(String CustomerID, String CustomerCategory, String PEPStatus)
            throws InterruptedException {
        Element.click(CustomersPage.button_Clear, "Clear");
        Element.enterText(CustomersPage.input_Customer_ID, "Customer Id", CustomerID);
        // work around for CDD KEYC
        if (Element.IsDisplayed(CustomersPage.plusbutton_Supplementary_Attributes)) {
            Element.click(CustomersPage.plusbutton_Supplementary_Attributes, "Supplementary Attributes plusbutton_");
        }
        Element.select(CustomersPage.dropdown_CUSTOMER_CATEGORY, "Customer Category", CustomerCategory);
        if (Element.IsDisplayed(CustomersPage.plusbutton_CDDRisk_Attributes)) {
            Element.click(CustomersPage.plusbutton_CDDRisk_Attributes, "Supplementary Attributes plusbutton");
        }
        Element.select(CustomersPage.dropdown_PEP, "PEP status", PEPStatus);
        Element.click(CustomersPage.button_search, "Search");
        while (Element.IsDisplayed(AllAlertsPage.popup_processing)) {
            Element.waitFor(1000);
        }
        Element.scrolldown();
        List<WebElement> search_table_rows = driver.findElements(CustomersPage.tablecell_CutomerName);
        boolean tax = false;
        for (int i = 0; i < search_table_rows.size(); i++) {
            List<WebElement> search_table_rowss = driver.findElements(CustomersPage.tablecell_CutomerName);
            Element.javaScriptClickWebElement(search_table_rowss.get(i), "search result");
            Element.click(CustomersPage.link_CDD_KYC_Tab, "CDD/KYC Risk Factors Tab");
            // Element.click(CustomersPage.button_View_Full_Details, "View Full Details");
            String pep_status = Element.getText(CustomersPage.label_PEP).replace(" ", "");
            System.out.println("pep_status:" + pep_status);
            System.out.println("pep_status len:" + pep_status.length());
            if (pep_status.equals(PEPStatus)) {
                tax = true;
            } else {
                tax = false;
            }
            Element.click(CustomersPage.button_Back, "Back");
            break;
            /*
             * WebDriverWait wait = new WebDriverWait(driver, 10);
             * wait.until(ExpectedConditions.elementToBeClickable(CustomersPage.
             * tablecell_CutomerName));
             */
        }
        if (tax == true) {

            Allure.step(
                    "Customers marked against PEP Status \"+CRAFT_DB.getData(\"PEPStatus\")+ \" successfully displayed to the user");
            // CRAFT_Report.LogInfo("Verify Search Result", "Customers marked against PEP
            // Status "+CRAFT_DB.getData("PEPStatus")+ " successfully displayed to the
            // user", Status.PASS);
            // Customers marked against chosen Tax Number successfully displayed to the user
        } else {

            fail("Customers marked against PEP Status \"+CRAFT_DB.getData(\"PEPStatus\")+ \"  not displayed to the user");
            // CRAFT_Report.LogInfo("Verify Search Result", "Customers marked against PEP
            // Status "+CRAFT_DB.getData("PEPStatus")+ " not displayed to the user",
            // Status.FAIL);
        }
    }

    @Then("^SearchCustomerBySanctionedStatus \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void SearchCustomerBySanctionedStatus(String CustomerID, String SanctionedStatus)
            throws InterruptedException {
        Element.click(CustomersPage.button_Clear, "Clear");
        Element.enterText(CustomersPage.input_Customer_ID, "Customer Id", CustomerID);
        if (Element.IsDisplayed(CustomersPage.plusbutton_CDDRisk_Attributes)) {
            Element.click(CustomersPage.plusbutton_CDDRisk_Attributes, "Supplementary Attributes plusbutton");
        }
        Element.select(CustomersPage.dropdown_SANCTIONED, "Sanctioned status", SanctionedStatus);
        Element.click(CustomersPage.button_search, "Search");
        Element.scrolldown();
        List<WebElement> search_table_rows = driver.findElements(CustomersPage.tablecell_CutomerName);
        boolean tax = true;
        for (int i = 0; i < search_table_rows.size(); i++) {
            List<WebElement> search_table_rowss = driver.findElements(CustomersPage.tablecell_CutomerName);
            Element.javaScriptClickWebElement(search_table_rowss.get(i), "Search result");
            Element.click(CustomersPage.link_CDD_KYC_Tab, "CDD/KYC Risk Factors Tab");
            // Element.click(CustomersPage.button_View_Full_Details, "View Full Details");
            String pep_status = Element.getText(CustomersPage.label_Sanctioned_status).replace(" ", "");
            System.out.println("pep_status:" + pep_status);
            System.out.println("pep_status len:" + pep_status.length());
            if (pep_status.equals(SanctionedStatus)) {
                // Do Nothing
            } else {
                tax = false;
                fail("Sanctioned Status not shown as expected");
                // CRAFT_Report.LogInfo("Validate Sanctioned Status", "Sanctioned Status not
                // shown as expected", Status.FAIL);
            }
            Element.click(CustomersPage.button_Back, "Back");
            break;
        }
        if (tax) {

            Allure.step("SanctionedStatus\")+ \" successfully displayed to the user");
            // CRAFT_Report.LogInfo("Verify Search Result", "Customers marked against
            // Sanctioned Status "+CRAFT_DB.getData("SanctionedStatus")+ " successfully
            // displayed to the user", Status.PASS);
            // Customers marked against chosen Tax Number successfully displayed to the user
        } else {

            fail("SanctionedStatus\")+ \"  not displayed to the user");
            // CRAFT_Report.LogInfo("Verify Search Result", "Customers marked against
            // Sanctioned Status "+CRAFT_DB.getData("SanctionedStatus")+ " not displayed to
            // the user", Status.FAIL);
        }
    }

    @Then("^SearchCustomerByOnOtherWatchlist \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void SearchCustomerByOnOtherWatchlist(String CustomerID, String OnOtherWatchlist)
            throws InterruptedException {
        Element.click(CustomersPage.button_Clear, "Clear");
        Element.enterText(CustomersPage.input_Customer_ID, "Customer Id", CustomerID);
        if (Element.IsDisplayed(CustomersPage.plusbutton_CDDRisk_Attributes)) {
            Element.click(CustomersPage.plusbutton_CDDRisk_Attributes, "Supplementary Attributes plusbutton");
        }
        Element.select(CustomersPage.dropdown_ON_OTHER_WATCH_LIST, "On Other Watchlist", OnOtherWatchlist);
        Element.click(CustomersPage.button_search, "Search");
        Element.scrolldown();
        List<WebElement> search_table_rows = driver.findElements(CustomersPage.tablecell_CutomerName);
        boolean tax = true;
        for (int i = 0; i < search_table_rows.size(); i++) {
            List<WebElement> search_table_rowss = driver.findElements(CustomersPage.tablecell_CutomerName);
            Element.javaScriptClickWebElement(search_table_rowss.get(i), "Search result");
            Element.click(CustomersPage.link_CDD_KYC_Tab, "CDD/KYC Risk Factors Tab");
            // Element.click(CustomersPage.button_View_Full_Details, "View Full Details");
            String pep_status = Element.getText(CustomersPage.label_On_Other_Watch_List).replace(" ", "");
            System.out.println("pep_status:" + pep_status);
            System.out.println("pep_status len:" + pep_status.length());
            if (pep_status.equals(OnOtherWatchlist)) {
                // Do Nothing
            } else {
                tax = false;
            }
            Element.click(CustomersPage.button_Back, "Back");
            break;

        }
        if (tax == true) {

            Allure.step("OnOtherWatchlist\")+ \" successfully displayed to the user");
            // CRAFT_Report.LogInfo("Verify Search Result", "Customers marked against On
            // Other Watchlist "+CRAFT_DB.getData("OnOtherWatchlist")+ " successfully
            // displayed to the user", Status.PASS);
            // Customers marked against chosen Tax Number successfully displayed to the user
        } else {

            fail("OnOtherWatchlist\")+ \"  not displayed to the user");
            // CRAFT_Report.LogInfo("Verify Search Result", "Customers marked against On
            // Other Watchlist "+CRAFT_DB.getData("OnOtherWatchlist")+ " not displayed to
            // the user", Status.FAIL);
        }
    }

    @Then("^SearchCustomerByBankruptStatus \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void SearchCustomerByBankruptStatus(String CustomerID, String Bankrupt) throws InterruptedException {
        Element.click(CustomersPage.button_Clear, "Clear");
        Element.enterText(CustomersPage.input_Customer_ID, "Customer Id", CustomerID);
        if (Element.IsDisplayed(CustomersPage.plusbutton_CDDRisk_Attributes)) {
            Element.click(CustomersPage.plusbutton_CDDRisk_Attributes, "CDDRisk Attributes plusbutton");
        }
        System.out.println("Bank:" + Bankrupt);
        Element.select(CustomersPage.dropdown_BANKRUPT, "Bankrupt", Bankrupt);
        Element.click(CustomersPage.button_search, "Search");
        Element.scrolldown();
        List<WebElement> search_table_rows = driver.findElements(CustomersPage.tablecell_CutomerName);
        boolean tax = true;
        for (int i = 0; i < search_table_rows.size(); i++) {
            List<WebElement> search_table_rowss = driver.findElements(CustomersPage.tablecell_CutomerName);
            Element.javaScriptClickWebElement(search_table_rowss.get(i), "Search result");

            Element.click(CustomersPage.link_CDD_KYC_Tab, "CDD/KYC Risk Factors Tab");
            // Element.click(CustomersPage.button_View_Full_Details, "View Full Details");
            String pep_status = Element.getText(CustomersPage.label_Bankrupt).replace(" ", "");
            System.out.println("pep_status:" + pep_status);
            System.out.println("pep_status len:" + pep_status.length());
            if (pep_status.equals(Bankrupt)) {
                // Do Nothing
            } else {
                tax = false;
            }
            Element.click(CustomersPage.button_Back, "Back");
            break;
        }
        if (tax == true) {

            Allure.step("Bankrupt\")+ \" successfully displayed to the user");
            // CRAFT_Report.LogInfo("Verify Search Result", "Customers marked against
            // Bankrupt Status:"+CRAFT_DB.getData("Bankrupt")+ " successfully displayed to
            // the user", Status.PASS);
            // Customers marked against chosen Tax Number successfully displayed to the user
        } else {

            fail("Bankrupt\")+ \"  not displayed to the user");
            // CRAFT_Report.LogInfo("Verify Search Result", "Customers marked against
            // Bankrupt Status:"+CRAFT_DB.getData("Bankrupt")+ " not displayed to the user",
            // Status.FAIL);
        }
    }

    @When("^SearchCustomerByCustomerSegment \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void SearchCustomerByCustomerSegment(String CustomerID, String CustomerSegment) throws InterruptedException {
        Element.click(CustomersPage.button_Clear, "Clear");
        Element.enterText(CustomersPage.input_Customer_ID, "Customer Id", CustomerID);
        if (Element.IsDisplayed(CustomersPage.plusbutton_Supplementary_Attributes)) {
            Element.click(CustomersPage.plusbutton_Supplementary_Attributes, "Supplementary Attributes plusbutton_");
        }

        Element.enterText(CustomersPage.input_Customer_Segment, "CustomerSegment", CustomerSegment);
        Element.click(CustomersPage.button_search, "Search");
        while (Element.IsDisplayed(AllAlertsPage.popup_processing)) {
            Element.waitFor(1000);
        }
        VerifySerachResultsInTable(CustomersPage.tablecell_Customer_Segment, CustomerSegment, "Customer Segment");

    }

    @When("^SearchCustomerByOnlyIncludeEmployeesFlag \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void SearchCustomerByOnlyIncludeEmployeesFlag(String CustomerID, String OnlyIncludeEmployees)
            throws InterruptedException {
        Element.click(CustomersPage.button_Clear, "Clear");
        Element.enterText(CustomersPage.input_Customer_ID, "Customer Id", CustomerID);
        if (Element.IsDisplayed(CustomersPage.plusbutton_Supplementary_Attributes)) {
            Element.click(CustomersPage.plusbutton_Supplementary_Attributes, "Supplementary Attributes plusbutton_");
        }

        Element.javaScriptClick(CustomersPage.checkbox_Only_Include_Employees, "Only Include Employess check box");
        Element.click(CustomersPage.button_search, "Search");
        Element.scrolldown();
        List<WebElement> search_table_rows = driver.findElements(CustomersPage.tablecell_CutomerName);
        boolean tax = true;
        for (int i = 0; i < search_table_rows.size(); i++) {
            List<WebElement> search_table_rowss = driver.findElements(CustomersPage.tablecell_CutomerName);
            Element.javaScriptClickWebElement(search_table_rowss.get(i), "results");

            // Element.click(CustomersPage.button_View_Full_Details, "View Full Details");
            String pep_status = Element.getText(CustomersPage.link_EmployeeFlag).replace(" ", "");
            System.out.println("pep_status:" + pep_status);
            System.out.println("pep_status len:" + pep_status.length());
            if (pep_status.equals(OnlyIncludeEmployees)) {
                // Do Nothing
            } else {
                tax = false;
            }
            Element.click(CustomersPage.button_Back, "Back");
            break;
        }
        if (tax == true) {
            Allure.step("OnlyIncludeEmployees\")+ \" successfully displayed to the user");
            // CRAFT_Report.LogInfo("Verify Search Result", "Customers marked against Only
            // Include Employees Flag:"+CRAFT_DB.getData("OnlyIncludeEmployees")+ "
            // successfully displayed to the user", Status.PASS);
            // Customers marked against chosen Tax Number successfully displayed to the user
        } else {

            fail("OnlyIncludeEmployees\")+ \"  not displayed to the user");
            // CRAFT_Report.LogInfo("Verify Search Result", "Customers marked against Only
            // Include Employees Flag:"+CRAFT_DB.getData("OnlyIncludeEmployees")+ " not
            // displayed to the user", Status.FAIL);
        }
    }

    @When("^SearchCustomerByCustomerFor \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void SearchCustomerByCustomerFor(String CustomerID, String CustomerFor)
            throws ParseException, InterruptedException {
        Element.click(CustomersPage.button_Clear, "Clear");
        Element.enterText(CustomersPage.input_Customer_ID, "Customer Id", CustomerID);
        if (Element.IsDisplayed(CustomersPage.plusbutton_Supplementary_Attributes)) {
            Element.click(CustomersPage.plusbutton_Supplementary_Attributes, "Supplementary Attributes plusbutton_");
        }
        Element.select(CustomersPage.dropdown_Customer_For, "Customer For ", CustomerFor);
        Element.click(CustomersPage.button_search, "Search");
        List<WebElement> search_table_rows = driver.findElements(CustomersPage.tablecell_CutomerName);
        boolean customer_associated = true;
        for (int i = 0; i < search_table_rows.size(); i++) {
            search_table_rows = driver.findElements(CustomersPage.tablecell_CutomerName);
            search_table_rows.get(i).click();

            String association_date = Element.getText(CustomersPage.label_Customer_Association_Date).replace(" ", "");
            SimpleDateFormat myFormat = new SimpleDateFormat("dd/MM/yyyy");
            String inputString2 = association_date;
            System.out.println("Date:" + association_date);
            Calendar cal = null;
            try {
                cal = Calendar.getInstance();
                Date date1 = myFormat.parse(inputString2);
                Date date2 = cal.getTime();
                long diff = date2.getTime() - date1.getTime();
                System.out.println("Days: " + TimeUnit.DAYS.convert(diff, TimeUnit.MILLISECONDS));
            } catch (ParseException e) {
                e.printStackTrace();
            }
            Calendar startCalendar = new GregorianCalendar();
            startCalendar.setTime(myFormat.parse(inputString2));
            Calendar endCalendar = new GregorianCalendar();
            endCalendar.setTime(cal.getTime());

            int diffYear = endCalendar.get(Calendar.YEAR) - startCalendar.get(Calendar.YEAR);
            int diffMonth = diffYear * 12 + endCalendar.get(Calendar.MONTH) - startCalendar.get(Calendar.MONTH);
            System.out.println("Month:" + diffMonth);
            System.out.println("Year:" + diffYear);
            String customer_for = CustomerFor;
            if (customer_for.equals("0 - 6 months")) {
                if (diffMonth >= 0 && diffMonth <= 6) {

                } else {
                    customer_associated = false;
                }
            } else if (customer_for.equals("6 months - 1 year")) {
                if (diffMonth >= 6 && diffMonth <= 12) {

                } else {
                    customer_associated = false;
                }
            } else if (customer_for.equals("1 - 2 years")) {
                if (diffMonth >= 12 && diffMonth <= 24) {

                } else {
                    customer_associated = false;
                }
            } else if (customer_for.equals("2 - 4 years")) {
                if (diffMonth >= 24 && diffMonth <= 48) {

                } else {
                    customer_associated = false;
                }
            } else if (customer_for.equals("4 - 7 years")) {
                if (diffMonth >= 48 && diffMonth <= 84) {

                } else {
                    customer_associated = false;
                }
            } else if (customer_for.equals("7 - 10 years")) {
                if (diffMonth >= 84 && diffMonth <= 120) {

                } else {
                    customer_associated = false;
                }
            } else if (customer_for.equals("> 10 years")) {
                if (diffMonth > 120) {

                } else {
                    customer_associated = false;
                }
            }
            Element.click(CustomersPage.button_Back, "Back");
            break;
        }
        if (customer_associated == true) {

            Allure.step("CustomerFor\")+ \" successfully displayed to the user");
            // CRAFT_Report.LogInfo("Verify Search Result", "Customers marked
            // againstCustomer for:"+CRAFT_DB.getData("CustomerFor")+ " successfully
            // displayed to the user", Status.PASS);
            // Customers marked against chosen Tax Number successfully displayed to the user
        } else {

            fail("CustomerFor\")+ \"  not displayed to the user");
            // CRAFT_Report.LogInfo("Verify Search Result", "Customers marked against
            // Customer for:"+CRAFT_DB.getData("CustomerFor")+ " not displayed to the user",
            // Status.FAIL);
        }
    }

    @When("^ValidateDisclosureTableHeaders$")
    public void ValidateDisclosureTableHeaders() {
        Element.click(CustomersPage.tablecell_CutomerName, "Customer Name");
        Element.click(CustomersPage.link_Content, "Content");
        Element.click(CustomersPage.link_Disclosures, "disclosures");
        Element.verifyText(AllCasesPage.table_header_Disclosure_ID, "Disclosure ID", "Disclosure ID");
        Element.verifyText(AllCasesPage.table_header_Disclosure_DateCreated, "Date Created", "Date Created");
        Element.verifyText(AllCasesPage.table_header_Disclosure_CreatedBy, "Created By", "Created By");
        Element.verifyText(AllCasesPage.table_header_Disclosure_DateLastUpdated, "Date Last Updated",
                "Date Last Updated");
        Element.verifyText(AllCasesPage.table_header_Disclosure_LastUpdatedBy, "Last Updated By", "Last Updated By");
        Element.verifyText(AllCasesPage.table_header_Disclosure_Status, "Disclosure Status", "Disclosure Status");
        Element.verifyText(CustomersPage.table_header_Disclosure_NCA_URN, "NCA URN", "NCA URN");
        Element.verifyText(AllCasesPage.table_header_Disclosure_AssignedTo, "Assigned To", "Assigned To");
        Element.verifyText(AllCasesPage.table_header_Disclosure_SAR_Type, "SAR Type", "SAR Type");

    }

    @When("^SelectThreeCustomerFromSearchResult$")
    public void SelectThreeCustomerFromSearchResult() {
        List<WebElement> customer_checkbox_list = Element.GetListOfAllElements(CustomersPage.table_column_checkBox);
        List<WebElement> customer_id_list = Element.GetListOfAllElements(CustomersPage.tablecell_CutomerID);
        Constants.Customers = "";
        for (int i = 0; i < 3; i++) {
            String customer_id = customer_id_list.get(i).getText();
            /*
             * if(CRAFT_DB.getData("CustomerID").contains(customer_id)) {
             */
            // checkbox_list.get(i).click();
            Element.javaScriptClickWebElement(customer_checkbox_list.get(i), "Check Box of " + customer_id);
            Constants.Customers = Constants.Customers + customer_id + ",";
            /* } */
        }
    }

    @When("^LinkCustomersToNewCase \"([^\\\"]*)\"$")
    public void LinkCustomersToNewCase(String SuccessMessage) throws InterruptedException {
        if (Constants.CurrentUserRole.equals("InvestigatorL1UK") || Constants.CurrentUserRole.equals("InvestigatorL2UK")
                || Constants.CurrentUserRole.equals("SupervisorUK")
                || Constants.CurrentUserRole.equals("FrontLineManagerUK") || Constants.CurrentUserRole.equals("")) {
            // Element.MouseOver(CustomersPage.imgbuttoon_CreateCaseOnSelectedCustomers,
            // "Create case on selected customer(s)");
            // Element.click(CustomersPage.listdropdown_AML_Suspicious_Activity, "Create
            // case on selected customer(s)");

            WebElement we = driver.findElement(CustomersPage.imgbuttoon_CreateCaseOnSelectedCustomers);
            String mouseOverScript = "if(document.createEvent){var evObj = document.createEvent('MouseEvents');evObj.initEvent('mouseover',true, false); arguments[0].dispatchEvent(evObj);} else if(document.createEventObject) { arguments[0].fireEvent('onmouseover');}";
            ((JavascriptExecutor) driver).executeScript(mouseOverScript, we);

            WebElement we1 = driver.findElement(CustomersPage.listdropdown_AML_Suspicious_Activity);
            ((JavascriptExecutor) driver).executeScript(mouseOverScript, we1);
            ((JavascriptExecutor) driver).executeScript("arguments[0].click();", we1);

            Element.verifyText(AllCasesPage.label_Success_Message, "Work Flow Action Completed Text", SuccessMessage);
        } else {
            if (!Element.IsDisplayed(CustomersPage.imgbuttoon_CreateCaseOnSelectedCustomers)) {
                Allure.step("Create Case icon is not shown");
                // CRAFT_Report.LogInfo("Verify the Create Case icon", "Create Case icon is not
                // shown for "+Constants.CurrentUserRole, Status.PASS);
            } else {
                fail("Create Case icon is shown");
                // CRAFT_Report.LogInfo("Verify the Create Case icon", "Create Case icon is
                // shown for "+Constants.CurrentUserRole, Status.FAIL);
            }
        }
    }

    @When("^LinkCustomersToNewCase Other User \"([^\\\"]*)\"$")
    public void LinkCustomersToNewCase_Other_User(String SuccessMessage) throws InterruptedException {
        {
            if (!Element.IsDisplayed(CustomersPage.imgbuttoon_CreateCaseOnSelectedCustomers)) {
                Allure.step("Create Case icon is not shown");
                // CRAFT_Report.LogInfo("Verify the Create Case icon", "Create Case icon is not
                // shown for "+Constants.CurrentUserRole, Status.PASS);
            } else {
                fail("Create Case icon is shown");
                // CRAFT_Report.LogInfo("Verify the Create Case icon", "Create Case icon is
                // shown for "+Constants.CurrentUserRole, Status.FAIL);
            }
        }
    }

    @When("^LinkCustomersToNewCase Other User Summary Screen$")
    public void LinkCustomersToNewCase_Other_User_Summary_Screen() throws InterruptedException {

        WebElement we = driver.findElement(AccountsPage.mousehoverLinkingSingleCaseorAlert);
        WebElement we1 = driver.findElement(AccountsPage.Disable_LinkToNewCase);

        String mouseOverScript = "if(document.createEvent){var evObj = document.createEvent('MouseEvents');evObj.initEvent('mouseover',true, false); arguments[0].dispatchEvent(evObj);} else if(document.createEventObject) { arguments[0].fireEvent('onmouseover');}";
        ((JavascriptExecutor) driver).executeScript(mouseOverScript, we);
        Thread.sleep(5000);
        ((JavascriptExecutor) driver).executeScript(mouseOverScript, we1);
        Thread.sleep(5000);

        if (Constants.CurrentUserRole.equals("SupervisorUK")) {
            ((JavascriptExecutor) driver).executeScript("arguments[0].click();", we1);
            Thread.sleep(5000);

            Element.enterText(CreateCasePage.text_area_case_description1, "Enter Case Description", "CASE_DESCRIPTION");
            Element.click(CreateCasePage.button_Continue, "Click Continue");
            Element.click(CreateCasePage.button_Save, "Click Save");
            Element.verifyText(CreateCasePage.label_sucess_message, "Verify Success Message",
                    "CFG-20009 - Workflow action completed.");
        } else {

            if (Element.IsEnabled(AccountsPage.Disable_LinkToNewCase)) {
                Allure.step("Link icon is disabled shown for \"+Constants.CurrentUserRole");

            } else {
                fail("Link icon is not disabled for  \"+Constants.CurrentUserRole");
            }
        }
    }

    @Then("^LinkCustomersToCurrentCase \"([^\\\"]*)\"$")
    public void LinkCustomersToCurrentCase(String SuccessMessage) throws InterruptedException {
        if (Constants.CurrentUserRole.equals("InvestigatorL1UK") || Constants.CurrentUserRole.equals("InvestigatorL2UK")
                || Constants.CurrentUserRole.equals("SupervisorUK")
                || Constants.CurrentUserRole.equals("FrontLineManagerUK") || Constants.CurrentUserRole.equals("")) {
            Element.click(CustomersPage.imgbuttoon_LinkSelectedCustomersToCurrentCase,
                    "Link selected customer(s) to the current case");

            Element.verifyText(AllCasesPage.label_Success_Message, "Work Flow Action Completed Text", SuccessMessage);
        } else {
            if (!Element.IsDisplayed(CustomersPage.imgbuttoon_LinkSelectedCustomersToCurrentCase)) {

                Allure.step("Link to currenct case icon is not shown");
                // CRAFT_Report.LogInfo("Verify the Link icon", "Link to currenct case icon is
                // not shown for "+Constants.CurrentUserRole, Status.PASS);
            } else {

                fail("Link to currenct case icon is shown");
                // CRAFT_Report.LogInfo("Verify the Link icon", "Link to currenct case icon is
                // shown for "+Constants.CurrentUserRole, Status.FAIL);
            }
        }
    }

    @Then("^LinkCustomersToCurrentCase Other User \"([^\\\"]*)\"$")
    public void LinkCustomersToCurrentCase_Other_User(String SuccessMessage) throws InterruptedException {

        {
            if (!Element.IsDisplayed(CustomersPage.imgbuttoon_LinkSelectedCustomersToCurrentCase)) {

                Allure.step("Link to currenct case icon is not shown");
                // CRAFT_Report.LogInfo("Verify the Link icon", "Link to currenct case icon is
                // not shown for "+Constants.CurrentUserRole, Status.PASS);
            } else {

                fail("Link to currenct case icon is shown");
                // CRAFT_Report.LogInfo("Verify the Link icon", "Link to currenct case icon is
                // shown for "+Constants.CurrentUserRole, Status.FAIL);
            }
        }
    }

    @When("^LinkCustomersToCurrentAlert \"([^\\\"]*)\"$")
    public void LinkCustomersToCurrentAlert(String SuccessMessage) {
        Element.click(CustomersPage.imgbuttoon_LinkSelectedCustomersToCurrentAlert,
                "Link selected customer(s) to the current alert");
        Element.verifyText(AllCasesPage.label_Success_Message, "Work Flow Action Completed Message", SuccessMessage);
    }

    @When("^LinkCustomersToExistingCase \"([^\\\"]*)\"$")
    public void LinkCustomersToExistingCase(String SuccessMessage) {
        Element.click(CustomersPage.imgbuttoon_LinkSelectedCustomersToExistingCase,
                "Link customer(s) to an existing case");
        Element.enterText(AllCasesPage.input_Case_ID, "Case ID", "%C%");
        Element.click(AllCasesPage.Serach_btn, "Search");
        Element.click(AllCasesPage.table_column_Select_Case, "Select Case");
        // Element.verifyText(AllAlertsPage.label_Success_Message, " Workflow Action",
        // SuccessMessage);
    }

    @Then("^VerifySerachResultsInTable \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void VerifySerachResultsInTable(By table_column, String expectedData, String label) {
        JavascriptExecutor jse = (JavascriptExecutor) driver;
        jse.executeScript("window.scrollBy(0,350)", "");
        List<WebElement> search_table_rows = driver.findElements(table_column);

        boolean type_found = false;
        for (int i = 0; i < search_table_rows.size(); i++) {
            String type = search_table_rows.get(i).getText();

            if (type.equalsIgnoreCase(expectedData)) {
                type_found = true;
            } else {
                type_found = false;
                break;
            }

        }

        if (type_found == true) {

            Allure.step(
                    "Customers Marked against" + label + ":" + expectedData + " successfully displayed to the user"); // modified
                                                                                                                        // by
                                                                                                                        // BAE
        } else {

            fail("Customers Marked against not displayed to the user");
            // CRAFT_Report.LogInfo("Verify Search Result", "Customers Marked against"
            // +label+":"+expectedData+ " not displayed to the user", Status.FAIL);
        }
    }

    @When("^CreateAlertOnCustomer$")
    public void CreateAlertOnCustomer() throws InterruptedException {
        Element.click(CustomersPage.table_column_checkBox, "Check Box of Customer");
        Element.click(CustomersPage.imgbutton_CreateAlertOnSelectCustomers,
                "Image icon:Create Alert on Selected Customers");
        CreateAlertPageComponents.CreateAlertAndVerify("002_FLM_Alert_Link Account to New Alert",
                "AML - Suspicious Activity", "United Kingdom", "111111", "", "Cash", "", "", "",
                "Large cash withdrawal amount(s)", "", "No",""); // parameter modified by BAE

    }

    @When("^LinkCustomersToNewAlert$")
    public void LinkCustomersToNewAlert() throws InterruptedException {
        Element.scrolldown();
        Element.javaScriptClick(CustomersPage.selectAll, "Check Box");
        Element.click(CustomersPage.imgbutton_CreateAlertOnSelectCustomers,
                "Image icon:Create Alert on Selected Customers");
        CreateAlertPageComponents.CreateAlertAndVerify("002_FLM_Alert_Link Account to New Alert",
                "AML - Suspicious Activity", "United Kingdom", "111111", "", "Cash", "", "", "",
                "Large cash withdrawal amount(s)", "", "No","");

    }

    @When("^LinkCustomersToNewAlert Other User Summary Screen$")
    public void LinkCustomersToNewAlert_Other_User_Summary_Screen() throws InterruptedException {
        WebElement we = driver.findElement(AccountsPage.mousehoverLinkingSingleCaseorAlert);
        WebElement we1 = driver.findElement(AccountsPage.Disable_LinkToCurrentAlert);

        String mouseOverScript = "if(document.createEvent){var evObj = document.createEvent('MouseEvents');evObj.initEvent('mouseover',true, false); arguments[0].dispatchEvent(evObj);} else if(document.createEventObject) { arguments[0].fireEvent('onmouseover');}";
        ((JavascriptExecutor) driver).executeScript(mouseOverScript, we);
        Thread.sleep(5000);
        ((JavascriptExecutor) driver).executeScript(mouseOverScript, we1);
        Thread.sleep(5000);

        if (Constants.CurrentUserRole.equals("SupervisorUK")) {
            ((JavascriptExecutor) driver).executeScript("arguments[0].click();", we1);
            Thread.sleep(5000);

            Element.enterText(CreateAlertPage.textarea_Alert_Description, "Type Alert Description",
                    "Alert_Description");
            Element.click(CreateAlertPage.btn_continue, "Click Continue Button");
            Element.enterText(CreateAlertPage.input_Reporting_Sort_Code2, "Enter Reporting Sort code", "111111");
            Element.click(CreateAlertPage.btn_Save, "Click Save");
            Element.verifyText(CreateAlertPage.label_success, "Verify Alert creation",
                    "CFG-20009 - Workflow action completed.");
        }

        else {

            if (Element.IsEnabled(AccountsPage.Disable_LinkToCurrentAlert)) {
                Allure.step("Link icon is disabled shown for \"+Constants.CurrentUserRole");

            } else {
                fail("Link icon is not disabled for  \"+Constants.CurrentUserRole");
            }

        }

    }

    @When("^ClickThroughCustomer$")
    public void ClickThroughCustomer() {
        Element.scrolldown();
        Constants.Customers = Element.getText(CustomersPage.tablecell_CutomerID);
        Element.click(CustomersPage.tablecell_CutomerName, "CustomerName " + Constants.Customers);
    }

    @When("^CreateNewCaseOnCustomerViaCustomerDetails$")
    public void CreateNewCaseOnCustomerViaCustomerDetails() throws InterruptedException {
        if (Constants.CurrentUserRole.equals("InvestigatorL1UK") || Constants.CurrentUserRole.equals("InvestigatorL2UK")
                || Constants.CurrentUserRole.equals("SupervisorUK")
                || Constants.CurrentUserRole.equals("FrontLineManagerUK") || Constants.CurrentUserRole.equals("")) {
            Element.click(CustomersPage.btn_create_New_Case_On_Customer, "Create New Case On Customer");
            CreateCasePageComponents.VerifyMandatoryFieldsAndCreateCase("Automation Case Name",
                    "Automation Case Discription", "United Kingdom", "AML - Suspicious Activity",
                    "CFG-20009 - Workflow action completed.");
        } else {
            if (!Element.IsDisplayed(CustomersPage.btn_create_New_Case_On_Customer)) {

                Allure.step("Create Case icon is not shown for CurrentUserRole");
                // CRAFT_Report.LogInfo("Verify the Create Case icon", "Create Case icon is not
                // shown for "+Constants.CurrentUserRole, Status.PASS);
            } else {

                fail("Create Case icon is shown for CurrentUserRole");
                // CRAFT_Report.LogInfo("Verify the Create Case icon", "Create Case icon is
                // shown for "+Constants.CurrentUserRole, Status.FAIL);
            }
        }
    }

    @When("^CreateNewCaseOnCustomerViaCustomerDetails Other User$")
    public void CreateNewCaseOnCustomerViaCustomerDetails_Other_User() throws InterruptedException {

        {
            if (!Element.IsDisplayed(CustomersPage.btn_create_New_Case_On_Customer)) {

                Allure.step("Create Case icon is not shown for CurrentUserRole");
                // CRAFT_Report.LogInfo("Verify the Create Case icon", "Create Case icon is not
                // shown for "+Constants.CurrentUserRole, Status.PASS);
            } else {

                fail("Create Case icon is shown for CurrentUserRole");
                // CRAFT_Report.LogInfo("Verify the Create Case icon", "Create Case icon is
                // shown for "+Constants.CurrentUserRole, Status.FAIL);
            }
        }
    }

    @When("^CreateNewAlertOnCustomerViaCustomerDetails$")
    public void CreateNewAlertOnCustomerViaCustomerDetails() throws InterruptedException {
        Element.click(TransactionsPage.link_Alerts, "Alert Tab");
        Element.click(CustomersPage.btn_create_New_Alert_On_Customer, "Create New Case On Customer");
        CreateAlertPageComponents.CreateAlertAndVerify("002_FLM_Alert_Link Account to New Alert",
                "AML - Suspicious Activity", "United Kingdom", "223046", "", "Cash", "", "", "",
                "Large cash withdrawal amount(s)", "", "No","");
    }

    @When("^OpenCustomer$")
    public void OpenCustomer() {
            String name = Element.getText(CustomersPage.tablecell_CutomerName);
            try {
                String customerid = Element.getText(CustomersPage.tablecell_CutomerID);
                Constants.Customers = customerid;
            } catch (Exception e) {
                // TODO: handle exception
            }
            Element.click(CustomersPage.tablecell_CutomerName, "Customer Name " + name);

    }

    @When("^SelectOneCustomerFromSearchResult$")
    public void SelectOneCustomerFromSearchResult() {
        WebDriverWait wait =new WebDriverWait(driver,(60));
        List<WebElement> customer_checkbox_list = Element.GetListOfAllElements(CustomersPage.table_column_checkBox);
        wait.until(ExpectedConditions.visibilityOfAllElements(customer_checkbox_list));
        List<WebElement> customer_id_list = Element.GetListOfAllElements(CustomersPage.tablecell_CutomerID);
        Constants.Customers = customer_id_list.get(0).getText();
//		Element.javaScriptClick(CustomersPage.table_column_checkBox, "customer_id");
        Element.javaScriptClickWebElement(customer_checkbox_list.get(0), "customer_id");
        System.out.println(Constants.Customers);

    }

    @When("^LinkCustomersToNewCaseForConsents \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void LinkCustomersToNewCaseForConsents(String TypeSubType, String Consent) {
//--->	Added by BAE    Prasanth  
        WebDriverWait wait =new WebDriverWait(driver,(60));
        wait.until(ExpectedConditions.elementToBeClickable(CustomersPage.imgbuttoon_CreateCaseOnSelectedCustomers));

        Element.click(CustomersPage.imgbuttoon_CreateCaseOnSelectedCustomers, "Create case on selected customer(s)");
        Element.enterText(CreateCasePage.text_area_case_description1, "Enter Case Description", "CASE_DESCRIPTION");
        Element.select(AllCasesPage.dropdown_Type_Sub_Type, "Type_Sub_Type", TypeSubType);
        Element.click(CreateCasePage.button_Continue, "Click Continue");
        Element.select(CustomersPage.dropdown_Consent, "Consent", Consent);
        Element.click(CreateCasePage.button_Save, "Click Save");

    }

    @When("^LinkCustomersToNewAlertForConsents \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void LinkCustomersToNewAlertForConsents(String TypeSubType, String Consent) {

        WebDriverWait wait = new WebDriverWait(driver,(60));
        wait.until(ExpectedConditions.elementToBeClickable(CustomersPage.imgbuttoon_CreateCaseOnSelectedCustomers));
        Element.scrolldown();
        Element.javaScriptClick(CustomersPage.selectAll, "Check Box");

        Element.click(CustomersPage.imgbutton_CreateAlertOnSelectCustomers,
                "Image icon:Create Alert on Selected Customers");
        Element.enterText(CreateAlertPage.textarea_Alert_Description, "Type Alert Description", "Alert_Description");
        Element.select(AllCasesPage.dropdown_Type_Sub_Type, "Type_Sub_Type", TypeSubType);
        Element.click(CreateCasePage.button_Continue, "Click Continue");
        Element.enterText(CreateAlertPage.input_Reporting_Sort_Code2, "Enter Reporting Sort code", "111111");
        Element.select(CustomersPage.dropdown_Consent, "Consent", Consent);
        Element.click(CreateCasePage.button_Save, "Click Save");
        String alertId=Element.getText(AllAlertsPage.AlertID);
        if(Constants.alert_ID.equals(""))
        {
            Constants.alert_ID=alertId;
            System.out.println(Constants.alert_ID);
        }
        else
        {
            Constants.alert_ID1=alertId;
            System.out.println(Constants.alert_ID1);
        }

    }

    // ------------------->NCA
    @SuppressWarnings("deprecation")
    @When("^SearchCustomer\"([^\"]*)\",\"([^\"]*)\"$")
    public void searchcustomer(String CustomerID, String CustomerType) throws Throwable {
        Element.click(CustomersPage.button_Clear, "Clear");
        Element.enterText(CustomersPage.input_Customer_ID, "Customer Id", CustomerID);
        if (Element.IsDisplayed(CustomersPage.plusbutton_Supplementary_Attributes)) {
            Element.click(CustomersPage.plusbutton_Supplementary_Attributes, "SUPPLEMENTARY ATTRIBUTES plus button");
        } else {
            Assert.assertTrue(false);
        }
        Element.select(CustomersPage.dropdown_CUSTOMER_TYPE, "CustomerType", CustomerType);
        Element.click(CustomersPage.button_search, "Search");
        WebDriverWait wait =new WebDriverWait(driver,(60));
        wait.until(ExpectedConditions.elementToBeClickable(CustomersPage.tablecell_CutomerName));
        Element.javaScriptClick(CustomersPage.tablecell_CutomerName, "Customer");

    }

    @SuppressWarnings("deprecation")
    @When("^Search Customer by\"([^\"]*)\",\"([^\"]*)\"$")
    public void search_Customer_by(String CUSTOMER_NAME, String CustomerType) throws Throwable {
        Element.click(CustomersPage.button_Clear, "Clear");
        if (CUSTOMER_NAME.equals("")) {
            Element.enterText(CustomersPage.input_Customer_Name, "Customer Name", Constants.Name);
        }else {
        Element.enterText(CustomersPage.input_Customer_Name, "Customer Name", CUSTOMER_NAME);}
        if (Element.IsDisplayed(CustomersPage.plusbutton_Supplementary_Attributes)) {
            Element.click(CustomersPage.plusbutton_Supplementary_Attributes, "SUPPLEMENTARY ATTRIBUTES plus button");
        } else {
            Assert.assertTrue(false);
        }
        Element.select(CustomersPage.dropdown_CUSTOMER_TYPE, "CustomerType", CustomerType);
        Element.click(CustomersPage.button_search, "Search");
        WebDriverWait wait =new WebDriverWait(driver,(60));
        wait.until(ExpectedConditions.elementToBeClickable(CustomersPage.tablecell_CutomerName));
        if (Constants.MainSubject.equalsIgnoreCase("")) {
            Constants.MainSubject = Element.getText(CustomersPage.tablecell_CutomerName);
        } else {
            Constants.OtherCustomer = Element.getText(CustomersPage.tablecell_CutomerName);
        }
        Element.javaScriptClick(CustomersPage.tablecell_CutomerName, "Customer");

}

    @When("^Search \"([^\"]*)\",\"([^\"]*)\" & select (\\d+) from that list$")
    public void search_select_from_that_list(String CUSTOMERID, String CustomerType, int limit) throws Throwable {
        Element.click(CustomersPage.button_Clear, "Clear");
        Element.enterText(CustomersPage.input_Customer_ID, "Customer Name", CUSTOMERID);
        Element.IsDisplayed(CustomersPage.plusbutton_Supplementary_Attributes);
        Element.click(CustomersPage.plusbutton_Supplementary_Attributes, "SUPPLEMENTARY ATTRIBUTES plus button");
        Element.select(CustomersPage.dropdown_CUSTOMER_TYPE, "CustomerType", CustomerType);
        Element.click(CustomersPage.button_search, "Search");
        WebDriverWait wait =new WebDriverWait(driver,(60));
        Constants.MainSubject = Element.getText(CustomersPage.tablecell_CutomerName);

        int next = limit / 20;
        limit = limit % 20;
        for (int i = 0; i < next; i++) {
            wait.until(ExpectedConditions.visibilityOfAllElementsLocatedBy(CustomersPage.tablecell_CutomerName));
            Element.javaScriptClick(CustomersPage.checkbox_CustomerAll, "CustomerList");
            Element.scrolldown();
            Element.javaScriptClick(CustomersPage.btn_NextPage, "NextPage");
            Element.scrollUp();
        }
        for (int i = 1; i <= limit; i++) {
            wait.until(ExpectedConditions.visibilityOfAllElements(
                    driver.findElement(By.xpath("(//td[contains(@class,'check')])[" + i + "]"))));
            if (i == 8) {
                Element.scrolldown();
            }
            driver.findElement(By.xpath("(//td[contains(@class,'check')])[" + i + "]")).click();
        }

    }

    @Then("^verify OtherIdentification is raed only$")
    public void verify_OtherIdentification_is_raed_only() throws Throwable {
        Element.click(CustomersPage.tab_AssociatedInformation, "AssociatedInformation");
        Element.scrolldown();
        Element.click(CustomersPage.img_OtherIdentification, "Image_OtherInformation");
        boolean btnDelete = Element.IsDisplayed(CustomersPage.edit_Delete);
        boolean btnSave = Element.IsDisplayed(CustomersPage.edit_Save);
        assertTrue(!btnSave && !btnDelete);
        Element.screenShot("C:\\LBGAutomationPack_08Nov\\LBGPackage_16May2022\\target\\ScreenShots\\ReadOnly");
        Element.click(CustomersPage.link_Close, "Close");

    }

    @SuppressWarnings("deprecation")
    @Then("^Verify Number Field is mandatory in AddPassport popup$")
    public void verify_Number_Field_is_mandatory_AddPassport_popup() throws Throwable {
        Element.click(CustomersPage.tab_AssociatedInformation, "AssociatedInformation");
        Element.scrollUp();
        Element.click(CustomersPage.img_AddItem, "Add Item");
        Element.click(CustomersPage.link_AddPassport, "AddPassport");
        Element.click(CustomersPage.btn_PassportSave, "Save");
        String text = Element.getText(CustomersPage.errorMsg);
        if (text.contains("Number is mandatory")) {
            Assert.assertTrue(true);
        } else {
            Assert.assertTrue(false);
        }

    }

    @Then("^Add passport Details\"([^\"]*)\",\"([^\"]*)\" and Verify$")
    public void add_passport_Details_and_Verify(String Number, String CountryOfIssue) throws Throwable {
        Element.click(CustomersPage.img_AddItem, "Add Item");
        Element.click(CustomersPage.link_AddPassport, "AddPassport");
        Element.select(CustomersPage.dropdown_CountryIssue, "CountryOfIssue", CountryOfIssue);
        Element.enterText(CustomersPage.input_Number, "Number", Number);
        Element.click(CustomersPage.btn_PassportSave, "Save");
        Element.scrolldown();
        Element.click(CustomersPage.img_EditPassPort, "EditPassport");
        assertEquals(Number, Element.getTextByValue(CustomersPage.input_Number));
        Constants.Number = Number;
        assertEquals(CountryOfIssue, Element.getText(CustomersPage.edit_ddn_CountryOfIssueSelected));
        Constants.Country = CountryOfIssue;
        Element.click(CustomersPage.btn_PassportSave, "Save");
    }

    @Then("^Add passport Details\"([^\"]*)\",\"([^\"]*)\"$")
    public void add_passport_Details(String Number, String CountryOfIssue) throws Throwable {
        Element.click(CustomersPage.img_AddItem, "Add Item");
        Element.click(CustomersPage.link_AddPassport, "AddPassport");
        Element.enterText(CustomersPage.input_Number, "Number", Number);
        Element.selectByValue(CustomersPage.dropdown_CountryIssue, "CountryOfIssue", CountryOfIssue);
        if (Element.IsDisplayed(CustomersPage.edit_Save2)) {
            Element.javaScriptClick(CustomersPage.edit_Save2, "Save");
        }else {
            Element.javaScriptClick(CustomersPage.edit_Save1, "Save");
        }
        Element.scrolldown();
        Element.click(CustomersPage.img_EditPassPort, "EditPassport");
        assertEquals(Number, Element.getTextByValue(CustomersPage.input_Number));
        Constants.Number = Number;
        assertEquals(CountryOfIssue, Element.getTextByValue(CustomersPage.edit_ddn_CountryOfIssueSelected));
        Constants.Country = CountryOfIssue;
        if (Element.IsDisplayed(CustomersPage.edit_Save2)) {
            Element.javaScriptClick(CustomersPage.edit_Save2, "Save");
        }else {
            Element.javaScriptClick(CustomersPage.edit_Save1, "Save");
        }	}

    @When("^Add passport Details\"([^\"]*)\",\"([^\"]*)\" and Verify for other Customer$")
    public void add_passport_Details_and_Verify_for_other_Customer(String Number, String CountryOfIssue)
            throws Throwable {
        List<WebElement> elements = Element.GetListOfAllElements(CustomersPage.list_CustomersName);
        for (int k = 1; k <= elements.size(); k++) {
            String text = driver.findElement(By.xpath(
                    "(//table[@id='LBG_EIM_CaseAssociatedCustomers_interactiveListTable']//tbody//tr//td[contains(@class,'CUSTOMER_NAME')]//a)["
                            + k + "]"))
                    .getText();
            // System.out.println(text);
            if (!text.equalsIgnoreCase(Constants.MainSubject)) {
                driver.findElement(By.xpath(
                        "(//table[@id='LBG_EIM_CaseAssociatedCustomers_interactiveListTable']//tbody//tr//td[contains(@class,'CUSTOMER_NAME')]//a)["
                                + k + "]"))
                        .click();
                Element.click(CustomersPage.tab_AssociatedInformation, "AssociatedInformation");
                Element.click(CustomersPage.img_AddItem, "Add Item");
                Element.click(CustomersPage.link_AddPassport, "AddPassport");
                Element.enterText(CustomersPage.input_Number, "Number", Number);
                Element.selectByValue(CustomersPage.dropdown_CountryIssue, "CountryOfIssue", CountryOfIssue);
                Element.click(CustomersPage.btn_PassportSave, "Save");

                Element.scrolldown();
                Element.click(CustomersPage.img_EditPassPort, "EditPassport");
                assertEquals(Number, Element.getTextByValue(CustomersPage.input_Number));
                Constants.Number1 = Number;
                assertEquals(CountryOfIssue, Element.getTextByValue(CustomersPage.edit_ddn_CountryOfIssueSelected));
                Constants.Country1 = CountryOfIssue;
                Element.click(CustomersPage.btn_PassportSave, "Save");

                break;
            }

        }

    }

    @When("^Add passport Details\"([^\"]*)\",\"([^\"]*)\" and Verify for other Party$")
    public void add_passport_Details_and_Verify_for_other_Party(String Number, String CountryOfIssue) throws Throwable {
        List<WebElement> elements = Element.GetListOfAllElements(AssociatedPartiesPage.table_AssociatedParty);
        for (int k = 1; k <= elements.size(); k++) {
            String text = driver.findElement(By.xpath(
                    "(//table[contains(@id,'LBG_EIM_Case_OtherAssociatedParties_interactiveListTable')]//tbody//tr//td[contains(@class,'ASSOCIATED_PARTY_NAME')]//a)["
                            + k + "]"))
                    .getText();
            if (!text.equalsIgnoreCase(Constants.MainSubject)) {
                driver.findElement(By.xpath(
                        "(//table[contains(@id,'LBG_EIM_Case_OtherAssociatedParties_interactiveListTable')]//tbody//tr//td[contains(@class,'ASSOCIATED_PARTY_NAME')]//a)["
                                + k + "]"))
                        .click();
                Element.click(CustomersPage.tab_AssociatedInformation, "AssociatedInformation");
                Element.click(CustomersPage.img_AddItem, "Add Item");
                Element.click(CustomersPage.link_AddPassport, "AddPassport");
                Element.enterText(CustomersPage.input_Number, "Number", Number);
                Element.selectByValue(CustomersPage.dropdown_CountryIssue, "CountryOfIssue", CountryOfIssue);
                Element.click(CustomersPage.btn_PassportSave, "Save");

                Element.scrolldown();
                Element.click(CustomersPage.img_EditPassPort, "EditPassport");
                assertEquals(Number, Element.getTextByValue(CustomersPage.input_Number));
                Constants.Number1 = Number;
                assertEquals(CountryOfIssue, Element.getTextByValue(CustomersPage.edit_ddn_CountryOfIssueSelected));
                Constants.Country1 = CountryOfIssue;
                Element.click(CustomersPage.btn_PassportSave, "Save");

                break;
            }

        }

    }

    @Then("^Verify \"([^\"]*)\" is displayed in tree view$")
    public void verify_is_displayed_in_tree_view(String Number) throws Throwable {
        Element.scrolldown();
        String Passport = Element.getText(CustomersPage.treeView_Passport);
        if (Passport.contains(Number)) {
            assertTrue(true);
        } else {
            assertTrue(false);
        }

    }

    @SuppressWarnings("deprecation")
    @Then("^Edit Passport Details\"([^\"]*)\",\"([^\"]*)\" and Verify$")
    public void edit_Passport_Details_and_Verify(String Number, String CountryOfIssue) throws Throwable {
        Element.scrolldown();
        Element.click(CustomersPage.img_EditPassPort, "EditPassport");
        driver.findElement(By.xpath("//input[@name='NUMBERID']")).clear();
        Element.select(CustomersPage.dropdown_CountryIssue, "CountryOfIssue", CountryOfIssue);
        Element.enterText(CustomersPage.input_Number, "Number", Number);
        Element.click(CustomersPage.btn_PassportSave, "Save");
        Element.click(CustomersPage.img_EditPassPort, "EditPassport");
        assertEquals(Number, Element.getTextByValue(CustomersPage.input_Number));
        assertEquals(CountryOfIssue, Element.getText(CustomersPage.edit_ddn_CountryOfIssueSelected));
        Element.click(CustomersPage.btn_PassportSave, "Save");
    }

    @Then("^Edit Passport Details\"([^\"]*)\",\"([^\"]*)\" and Verify error msg$")
    public void edit_Passport_Details_and_Verify_error_msg(String Number, String CountryOfIssue) throws Throwable {
        Element.scrolldown();
        Element.click(CustomersPage.img_EditPassPort, "EditPassport");
        driver.findElement(By.xpath("//input[@name='NUMBERID']")).clear();
        Element.select(CustomersPage.dropdown_CountryIssue, "CountryOfIssue", CountryOfIssue);
        Element.enterText(CustomersPage.input_Number, "Number", Number);
        Element.click(CustomersPage.btn_PassportSave, "Save");
        String text = Element.getText(CustomersPage.errorMsg);
        if (text.contains(
                "Passport Country of Issue/Nationality has been set as 'United Kingdom', the Passport Number should be defined with exactly 9 digits.")) {
            assertTrue(true);
        } else {
            assertTrue(false);
        }
    }

    @Then("^Verify mandatory fields in Address popup$")
    public void verify_mandatory_fields_in_Address_popup() throws Throwable {
        Element.click(CustomersPage.tab_AssociatedInformation, "AssociatedInformation");
        Element.click(CustomersPage.img_AddItem, "Add Item");
        Element.javaScriptClick(CustomersPage.Btn_AddAddress, "Add Address");
        Element.javaScriptClick(CustomersPage.edit_Save, "Save");
        String text = Element.getText(CustomersPage.errorMsg);
    //	System.out.println(text);
        if(!text.contains("CFG-10021 - Address Line 1 is mandatory."))
        {
            assertTrue(false);
        }
        if(!text.contains("CFG-10021 - Address Line 2 is mandatory."))
        {
            assertTrue(false);
        }

        if(!text.contains("CFG-10021 - ZIP/Postal Code is mandatory."))
        {
            assertTrue(false);
        }
        Constants.CurrentAddress="";
        Constants.CurrentAddress1="";
        Constants.CurrentAddress2="";
        }

@Then("^Verify AddressLineOne is mandatory$")
public void verify_AddressLineOne_is_mandatory() throws Throwable {
    Element.click(CustomersPage.tab_AssociatedInformation, "AssociatedInformation");
    Element.click(CustomersPage.img_AddItem, "Add Item");
    Element.javaScriptClick(CustomersPage.Btn_AddAddress, "Add Address");
    Element.enterText(CustomersPage.input_AddAddress_line2, "Address_line2", "AddressLine2");
    Element.enterText(CustomersPage.input_Zip, "Zip", "123321");
    Element.javaScriptClick(CustomersPage.edit_Save, "Save");
    String text = Element.getText(CustomersPage.errorMsg);
    System.out.println(text);
    if (!text.contains("Address Line 1 is mandatory.")  ) {
        assertTrue(false);
    }

}

@Then("^Verify AddressLineTwo is mandatory$")
public void verify_AddressLineTwo_is_mandatory() throws Throwable {
    Element.click(CustomersPage.tab_AssociatedInformation, "AssociatedInformation");
    Element.click(CustomersPage.img_AddItem, "Add Item");
    Element.javaScriptClick(CustomersPage.Btn_AddAddress, "Add Address");
    Element.enterText(CustomersPage.input_AddAddress_line1, "Address_line1", "AddressLine1");
    Element.enterText(CustomersPage.input_Zip, "Zip", "123321");

    Element.javaScriptClick(CustomersPage.edit_Save, "Save");
    String text = Element.getText(CustomersPage.errorMsg);
    if (!text.contains("CFG-10021 - Address Line 2 is mandatory.")  ) {
        assertTrue(false);
    }

}

@Then("^Verify Zip/postal code is mandatory$")
public void verify_Zip_postal_code_is_mandatory() throws Throwable {
    Element.click(CustomersPage.tab_AssociatedInformation, "AssociatedInformation");
    Element.click(CustomersPage.img_AddItem, "Add Item");
    Element.javaScriptClick(CustomersPage.Btn_AddAddress, "Add Address");
    Element.enterText(CustomersPage.input_AddAddress_line1, "Address_line1", "AddressLine1");
    Element.enterText(CustomersPage.input_AddAddress_line2, "Address_line2", "AddressLine2");
    Element.javaScriptClick(CustomersPage.edit_Save, "Save");
    String text = Element.getText(CustomersPage.errorMsg);
    if ( !text.contains("CFG-10021 - ZIP/Postal Code is mandatory.")  ) {
        assertTrue(false);
    }

}



    @Then("^Select \"([^\"]*)\" in CountryOfIssue and Verify Number Field is Nine Digit$")
    public void select_in_CountryOfIssue_and_Verify_Number_Field_is_Nine_Digit(String CountryOfIssue) throws Throwable {
        Element.click(CustomersPage.img_AddItem, "Add Item");
        Element.click(CustomersPage.link_AddPassport, "AddPassport");
        Element.select(CustomersPage.dropdown_CountryIssue, "CountryOfIssue", CountryOfIssue);
        Element.enterText(CustomersPage.input_Number, "Number", "12345678");
        Element.click(CustomersPage.btn_PassportSave, "Save");
        String text = Element.getText(CustomersPage.errorMsg);
        if (text.contains(
                "Passport Country of Issue/Nationality has been set as 'United Kingdom', the Passport Number should be defined with exactly 9 digits.")) {
            assertTrue(true);
        } else {
            assertTrue(false);
        }

    }

    @SuppressWarnings("deprecation")
    @Then("^Verify \"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\" and \"([^\"]*)\" values present in AddressType$")
    public void verify_and_values_present_in_AddressType(String arg1, String arg2, String arg3, String arg4,
            String arg5, String arg6) throws Throwable {
        Element.click(CustomersPage.img_AddItem, "Add Item");
        Element.click(CustomersPage.Btn_AddAddress, "Add Address");
        List<WebElement> elements = driver.findElements(By.xpath("//select[@name='ADDRESS_TYPE_CODE']//option"));
        String values[] = { arg1, arg2, arg3, arg4, arg5, arg6 };
        int count = 0;
        for (int i = 0; i < elements.size(); i++) {
            for (int j = 0; j < values.length; j++) {
                if (elements.get(i).getText().contains(values[j])) {
                    System.out.println(values[j]);
                    count++;
                }

            }
        }
        if (count == 6) {
            assertTrue(true);
        } else {
            assertTrue(false);
        }
         Constants.Type="";
         Constants.Type1="";
         Constants.Type2="";
    }

    @When("^Add address details\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\"and \"([^\"]*)\"$")
    public void add_address_details_and(String CurrentAddress, String AddressLine1,String AddressLine2,String Zip, String Type) throws Throwable {
        Element.javaScriptClick(CustomersPage.img_AddItem, "Add Item");
        Element.javaScriptClick(CustomersPage.Btn_AddAddress, "Add Address");

        Element.select(CustomersPage.dropdown_CurrentAddress, "CurrentAddress", CurrentAddress);
        Element.enterText(CustomersPage.input_AddAddress_line1, "Address_line1", AddressLine1);
        Element.enterText(CustomersPage.input_AddAddress_line2, "Address_line2", AddressLine2);
        Element.enterText(CustomersPage.input_Zip, "Zip", Zip);
        Element.select(CustomersPage.dropdown_AddAddress_Type, "Type", Type);
        Element.click(CustomersPage.edit_Save, "Save");

    }
    @Then("^Add address details\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\"and \"([^\"]*)\" & cancel$")
    public void add_address_details_and_cancel(String CurrentAddress, String AddressLine1,String AddressLine2,String Zip, String Type) throws Throwable {
        Element.click(CustomersPage.img_AddItem, "Add Item");
        Element.click(CustomersPage.Btn_AddAddress, "Add Address");

        Element.select(CustomersPage.dropdown_CurrentAddress, "CurrentAddress", CurrentAddress);
        Element.enterText(CustomersPage.input_AddAddress_line1, "Address_line1", AddressLine1);
        Element.enterText(CustomersPage.input_AddAddress_line2, "Address_line2", AddressLine2);
        Element.enterText(CustomersPage.input_Zip, "Zip", Zip);
        Element.select(CustomersPage.dropdown_AddAddress_Type, "Type", Type);
        Element.javaScriptClick(CustomersPage.btn_cancel, "cancel");
        assertFalse(Element.IsDisplayed(CustomersPage.edit_Address));

    }



    @Then("^Verify the address detatils\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\"and \"([^\"]*)\" & AddressType ddn$")
    public void verify_the_address_detatils_and_AddressType_ddn(String CurrentAddress, String AddressLine1,String AddressLine2,String Zip, String Type)
            throws Throwable {

        List<WebElement> list = Element.GetListOfAllElements(CustomersPage.edit_Address);
        String address ="";
        if(list.size()==1) {
            Element.javaScriptClick(CustomersPage.edit_Address, "edit");
            Constants.AddressLineOne=AddressLine1;
        }
        else if(list.size()>1)
        {
            Element.javaScriptClick(CustomersPage.edit_Address, "edit");
            address =Element.getTextByValue(CustomersPage.input_AddAddress_line1).trim();
            if(!address.equals(AddressLine1))
            {
                Element.javaScriptClick(CustomersPage.btn_cancel, "cancel");
                Element.javaScriptClickWebElement(driver.findElement(By.xpath("(//div[@id='dAddresses']//img)[2]")), "edit");
                //Element.javaScriptClickWebElement(list.get(1), "edit");

            }
            Constants.AddressLineOne1=AddressLine1;
        }
        address =Element.getTextByValue(CustomersPage.input_AddAddress_line1).trim();
        assertEquals(AddressLine1, address);
        assertEquals(CurrentAddress, Element.getText(CustomersPage.edit_CurrentAddressSelected));
        assertEquals(Type, Element.getText(CustomersPage.edit_typeSelected));
        String address2  = Element.getTextByValue(CustomersPage.input_AddAddress_line2).trim();
        String postalCode= Element.getTextByValue(CustomersPage.input_Zip).trim();
        assertEquals(AddressLine2, address2);
        assertEquals(Zip, postalCode);

    if (Constants.Type.equals("")) {
        Constants.Type = Type;
    } else if (Constants.Type1.equals("")) {
        Constants.Type1 = Type;
    } else {
        Constants.Type2 = Type;
    }


        List<WebElement> elements = driver.findElements(By.xpath("//select[@name='ADDRESS_TYPE_CODE']//option"));
        String values[] = { "Accommodation", "Home", "Other", "Registered", "Trading", "Unknown" };
        int count = 0;
        for (int i = 0; i < elements.size(); i++) {
            for (int j = 0; j < values.length; j++) {
                if (elements.get(i).getText().contains(values[j])) {
                    System.out.println(values[j]);
                    count++;
                }

            }
        }
        assertTrue(count == 6);
        //WebDriverWait wait = new WebDriverWait(driver, 60);
        //wait.until(ExpectedConditions.elementToBeClickable(CustomersPage.edit_Save));
        Element.javaScriptClick(CustomersPage.edit_Save, "Save");
    }

    @When("^Add address details\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\"and \"([^\"]*)\" for other Customer$")
    public void add_address_details_and_for_other_Customer(String CurrentAddress, String AddressLine1,String AddressLine2,String zip, String Type)
            throws Throwable {
        List<WebElement> elements = Element.GetListOfAllElements(CustomersPage.list_CustomersName);
        for (int k = 1; k <= elements.size(); k++) {
            String text = driver.findElement(By.xpath(
                    "(//table[@id='LBG_EIM_CaseAssociatedCustomers_interactiveListTable']//tbody//tr//td[contains(@class,'CUSTOMER_NAME')]//a)["
                            + k + "]"))
                    .getText();
            // System.out.println(text);
            if (!text.equalsIgnoreCase(Constants.MainSubject)) {
                driver.findElement(By.xpath(
                        "(//table[@id='LBG_EIM_CaseAssociatedCustomers_interactiveListTable']//tbody//tr//td[contains(@class,'CUSTOMER_NAME')]//a)["
                                + k + "]"))
                        .click();

                Element.click(CustomersPage.tab_AssociatedInformation, "AssociatedInformation");
                Element.click(CustomersPage.img_AddItem, "Add Item");
                Element.click(CustomersPage.Btn_AddAddress, "Add Address");

                Element.select(CustomersPage.dropdown_CurrentAddress, "CurrentAddress", CurrentAddress);
                Element.enterText(CustomersPage.input_AddAddress_line1, "Address_line1", AddressLine1);
                Element.enterText(CustomersPage.input_AddAddress_line2, "Address_line2", AddressLine2);
                Element.enterText(CustomersPage.input_Zip, "Zip", zip);
                Element.select(CustomersPage.dropdown_AddAddress_Type, "Type", Type);
                Element.click(CustomersPage.edit_Save, "Save");
                // Element.click(CustomersPage.back_Arrow, "BackArrow");
                // Element.scrolldown();
                break;
            }

        }

    }

    @When("^Add address details\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\"and \"([^\"]*)\" for other Party$")
    public void add_address_details_and_for_other_Party(String CurrentAddress, String AddressLine1,String AddressLine2,String zip, String Type)
            throws Throwable {
        List<WebElement> elements = Element.GetListOfAllElements(AssociatedPartiesPage.table_AssociatedParty);
        for (int k = 1; k <= elements.size(); k++) {
            String text = driver.findElement(By.xpath(
                    "(//table[contains(@id,'LBG_EIM_Case_OtherAssociatedParties_interactiveListTable')]//tbody//tr//td[contains(@class,'ASSOCIATED_PARTY_NAME')]//a)["
                            + k + "]"))
                    .getText();
            // System.out.println(text);
            if (!text.equalsIgnoreCase(Constants.MainSubject)) {
                Element.scrolldown();
                driver.findElement(By.xpath("(//table[contains(@id,'LBG_EIM_Case_OtherAssociatedParties_interactiveListTable')]//tbody//tr//td[contains(@class,'ASSOCIATED_PARTY_NAME')]//a)["+ k + "]")).click();

                Element.click(CustomersPage.tab_AssociatedInformation, "AssociatedInformation");
                Element.click(CustomersPage.img_AddItem, "Add Item");
                Element.click(CustomersPage.Btn_AddAddress, "Add Address");

                Element.select(CustomersPage.dropdown_CurrentAddress, "CurrentAddress", CurrentAddress);
                Element.enterText(CustomersPage.input_AddAddress_line1, "Address_line1", AddressLine1);
                Element.enterText(CustomersPage.input_AddAddress_line2, "Address_line2", AddressLine2);
                Element.enterText(CustomersPage.input_Zip, "Zip", zip);
                Element.select(CustomersPage.dropdown_AddAddress_Type, "Type", Type);
                Element.click(CustomersPage.edit_Save, "Save");
                break;
            }

        }

    }


    @Then("^Verify the address detatils\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\"and \"([^\"]*)\" & \"([^\"]*)\",\"([^\"]*)\" and \"([^\"]*)\" in Current address ddn$")
    public void verify_the_address_detatils_and_and_in_Current_address_ddn(String CurrentAddress, String AddressLine1,
            String AddressLine2,String zip,String Type, String Yes, String No, String Unknown) throws Throwable {
        List<WebElement> list = Element.GetListOfAllElements(CustomersPage.edit_Address);
        String address ="";
        if(list.size()==1) {
            Element.javaScriptClick(CustomersPage.edit_Address, "edit");
            address = Element.getTextByValue(CustomersPage.input_AddAddress_line1).trim();
            Constants.AddressLineOne=address;
            Constants.AddressLineTwo=AddressLine2;
            Constants.Number=zip;
        }
        else if(list.size()>1)
        {
            Element.javaScriptClick(CustomersPage.edit_Address, "edit");
            address =Element.getTextByValue(CustomersPage.input_AddAddress_line1).trim();
            if(!address.equals(AddressLine1))
            {
                Element.javaScriptClick(CustomersPage.btn_cancel, "cancel");
                Element.javaScriptClickWebElement(driver.findElement(By.xpath("(//div[@id='dAddresses']//img)[2]")), "edit");
            //	Element.javaScriptClickWebElement(list.get(1), "edit");
                address =Element.getTextByValue(CustomersPage.input_AddAddress_line1).trim();
            }
            Constants.AddressLineOne1=address;

        }
        if (Constants.CurrentAddress.equals(""))
        {
            Constants.CurrentAddress = CurrentAddress;
            System.out.println("CurrentAddress :"+Constants.CurrentAddress);
        }else if(Constants.CurrentAddress1.equals(""))
        {
            Constants.CurrentAddress1 = CurrentAddress;
            System.out.println("CurrentAddress1 :"+Constants.CurrentAddress1);
        }
        else
        {
            Constants.CurrentAddress2 = CurrentAddress;
            System.out.println("CurrentAddress2 :"+Constants.CurrentAddress2);
        }
        assertEquals(AddressLine1, address);
        assertEquals(CurrentAddress, Element.getText(CustomersPage.edit_CurrentAddressSelected));
        String address2  = Element.getTextByValue(CustomersPage.input_AddAddress_line2).trim();
        String postalCode= Element.getTextByValue(CustomersPage.input_Zip).trim();

        assertEquals(AddressLine2, address2);
        assertEquals(zip, postalCode);
        assertEquals(Type, Element.getText(CustomersPage.edit_typeSelected));
        List<WebElement> elements = driver.findElements(By.xpath("//select[@name='CURRENTADDRESS']//option"));
        String values[] = { Yes, No, Unknown };
        int count = 0;
        for (int i = 0; i < elements.size(); i++) {
            for (int j = 0; j < values.length; j++) {
                if (elements.get(i).getText().contains(values[j])) {
                    System.out.println(values[j]);
                    count++;
                }

            }
        }
        if (count == 3) {
            assertTrue(true);
        } else {
            assertTrue(false);
        }

        //WebDriverWait wait = new WebDriverWait(driver, 60);
        //wait.until(ExpectedConditions.elementToBeClickable(CustomersPage.edit_Save));
        Element.javaScriptClick(CustomersPage.edit_Save, "Save");

    }


@Then("^In Edit screen Verify mandatory fields$")
public void in_Edit_screen_Verify_mandatory_fields() throws Throwable {
    Element.javaScriptClick(CustomersPage.edit_Address, "edit");
    Element.clearText(CustomersPage.input_AddAddress_line1);
    Element.clearText(CustomersPage.input_AddAddress_line2);
    Element.clearText(CustomersPage.input_Zip);
    Element.javaScriptClick(CustomersPage.edit_Save, "Save");
    String text = Element.getText(CustomersPage.errorMsg);
    if(!text.contains("Address Line 1 is mandatory."))
    {
        assertTrue(false);
    }
    if(!text.contains("Address Line 2 is mandatory."))
    {
        assertTrue(false);
    }

    if(!text.contains("ZIP/Postal Code is mandatory."))
    {
        assertTrue(false);
    }


}

@Then("^In Edit screen Verify AddressLineOne is mandatory$")
public void in_Edit_screen_Verify_AddressLineOne_is_mandatory() throws Throwable {
    Element.javaScriptClick(CustomersPage.edit_Address, "edit");
    Element.clearText(CustomersPage.input_AddAddress_line1);
    Element.javaScriptClick(CustomersPage.edit_Save, "Save");
    String text = Element.getText(CustomersPage.errorMsg);
    if (text.contains("Address Line 1 is mandatory")  ) {
        assertTrue(true);
    } else {
        assertTrue(false);
    }

}

@Then("^In Edit screen Verify AddressLineTwo is mandatory$")
public void in_Edit_screen_Verify_AddressLineTwo_is_mandatory() throws Throwable {
    Element.javaScriptClick(CustomersPage.edit_Address, "edit");
    Element.clearText(CustomersPage.input_AddAddress_line2);
    Element.javaScriptClick(CustomersPage.edit_Save, "Save");
    String text = Element.getText(CustomersPage.errorMsg);
    if (text.contains("Address Line 2 is mandatory.") ) {
        assertTrue(true);
    } else {
        assertTrue(false);
    }
 
}

@Then("^In Edit screen Verify Zip/postal code is mandatory$")
public void in_Edit_screen_Verify_Zip_postal_code_is_mandatory() throws Throwable {
    Element.javaScriptClick(CustomersPage.edit_Address, "edit");
    Element.clearText(CustomersPage.input_Zip);
    Element.javaScriptClick(CustomersPage.edit_Save, "Save");
    String text = Element.getText(CustomersPage.errorMsg);
    if ( text.contains("ZIP/Postal Code is mandatory.") ) {
        assertTrue(true);
    } else {
        assertTrue(false);
    }

 
}


    @SuppressWarnings("deprecation")
    @Then("^verify \"([^\"]*)\" is not present in tree view$")
    public void verify_is_not_present_in_tree_view(String Type) throws Throwable {
        List<WebElement> list = Element.GetListOfAllElements(CustomersPage.Address_treeView);
        for(int i=0;i<list.size();i++) {
        String text = list.get(i).getText().trim();
        System.out.println(text);
        if (!text.contains(Type)) {
            assertTrue(true);
        } else {
            assertTrue(false);
        }
        }
    }

    @When("^Edit address detaiils\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\" and \"([^\"]*)\"$")
    public void edit_address_detaiils_and(String CAddress, String ALine1,String AddressLineTwo,String Zip, String Type,String AddressLine1) throws Throwable {
        List<WebElement> list = Element.GetListOfAllElements(CustomersPage.edit_Address);
        String address ="";
        if(list.size()==1) {
            Element.javaScriptClick(CustomersPage.edit_Address, "edit");

        }
        else if(list.size()>1)
        {
            Element.javaScriptClick(CustomersPage.edit_Address, "edit");
            address =Element.getTextByValue(CustomersPage.input_AddAddress_line1).trim();
            if(!address.equals(AddressLine1))
            {
                Element.javaScriptClick(CustomersPage.btn_cancel, "cancel");
                Element.javaScriptClickWebElement(driver.findElement(By.xpath("(//div[@id='dAddresses']//img)[2]")), "edit");
            }

        }

        Element.IsDisplayed(CustomersPage.dropdown_CurrentAddress);
        Element.select(CustomersPage.dropdown_CurrentAddress, "CurrentAddress", CAddress);
        Element.enterText(CustomersPage.edit_line1, "AddressLine1", ALine1);
        Element.enterText(CustomersPage.input_AddAddress_line2, "Address_line2", AddressLineTwo);
        Element.enterText(CustomersPage.input_Zip, "Zip", Zip);
        Element.select(CustomersPage.edit_Type, "Type", Type);
        Element.javaScriptClick(CustomersPage.edit_Save, "Save");
    }

    @When("^link a New Case\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\"$")
    public void link_a_New_Case(String TypeSubType, String CASE_DESCRIPTION, String Consent) throws Throwable {
        Element.scrolldown();
        Element.click(CustomersPage.btn_create_New_Case_On_Customer, "Link A Case");
        Element.enterText(CreateCasePage.text_area_case_description1, "Enter Case Description", CASE_DESCRIPTION);
        Element.select(CreateCasePage.dropdown_type_subType, "Select Domain Id", TypeSubType);
        Element.click(CreateCasePage.button_Continue, "Click Continue");
        Element.select(CreateCasePage.ddn_consent, "Consent Type", Consent);

        Element.click(CreateCasePage.button_Save, "Click Save");
    }

    @Then("^verify \"([^\"]*)\",\"([^\"]*)\" and \"([^\"]*)\" Present in Current Address$")
    public void verify_and_Present_in_Current_Address(String Yes, String No, String Unknown) throws Throwable {

        Element.click(CustomersPage.img_AddItem, "Add Item");
        Element.click(CustomersPage.Btn_AddAddress, "Add Address");
        List<WebElement> elements = driver.findElements(By.xpath("//select[@name='CURRENTADDRESS']//option"));
        String values[] = { Yes, No, Unknown };
        int count = 0;
        for (int i = 0; i < elements.size(); i++) {
            for (int j = 0; j < values.length; j++) {
                if (elements.get(i).getText().contains(values[j])) {
                    System.out.println(values[j]);
                    count++;
                }

            }
        }
        if (count == 3) {
            assertTrue(true);
        } else {
            assertTrue(false);
        }
        Element.javaScriptClick(CustomersPage.edit_Save, "Save");
    }

    @Then("^Verify mandatory field in Email address popup$")
    public void verify_mandatory_field_in_Email_address_popup() throws Throwable {
        Element.click(CustomersPage.tab_AssociatedInformation, "AssociatedInformation");
        Element.click(CustomersPage.img_AddItem, "Add Item");
        Element.click(CustomersPage.link_AddEmail, "Add Email");
        Element.javaScriptClick(CustomersPage.edit_Save, "Save");
        String text = Element.getText(CustomersPage.errorMsg);
        if (text.contains("Email Address is mandatory.")) {
            assertTrue(true);
        } else {
            assertTrue(false);
        }

    }

@When("^Verify EmailAddress CurrentAddress EmailType ValidTo Cancel Save & validfrom fields are present$")
public void verify_EmailAddress_CurrentAddress_EmailType_ValidTo_Cancel_Save_validfrom_fields_are_present() throws Throwable {
    Element.click(CustomersPage.tab_AssociatedInformation, "AssociatedInformation");
    Element.click(CustomersPage.img_AddItem, "Add Item");
    Element.click(CustomersPage.link_AddEmail, "Add Email");
    boolean email = Element.IsDisplayed(CustomersPage.input_Email);
    boolean currentAddress = Element.IsDisplayed(CustomersPage.dropdown_CurrentAddressEmail);
    boolean type = Element.IsDisplayed(CustomersPage.dropdown_EmailType);
    boolean from = Element.IsDisplayed(CustomersPage.input_ValidFrom);
    boolean to = Element.IsDisplayed(CustomersPage.input_ValidTo);
    boolean save = Element.IsDisplayed(CustomersPage.edit_Save);
    boolean cancel = Element.IsDisplayed(CustomersPage.btn_cancel);
    System.out.println(email +" "+ currentAddress +""+ type +""+ from +"" +to +""+ save +""+ cancel );
    assertTrue(email && currentAddress && type && from && to && save && cancel );
    Element.javaScriptClick(CustomersPage.btn_cancel,"cancel");

}

@Then("^verify err msg for invalid \"([^\"]*)\"$")
public void verify_err_msg_for_invalid(String email) throws Throwable {
    Element.click(CustomersPage.tab_AssociatedInformation, "AssociatedInformation");
    Element.click(CustomersPage.img_AddItem, "Add Item");
    Element.click(CustomersPage.link_AddEmail, "Add Email");
    Element.enterText(CustomersPage.input_Email, "Email", email);
    Element.javaScriptClick(CustomersPage.edit_Save, "Save");
    String error="WRN5605 - Address should contain an '@' sign and a standard email address format.";
    if(!Element.getText(CustomersPage.errorMsg).contains(error))
    {
        assertTrue(false);
    }
}





    @Then("^Verify \"([^\"]*)\" address field is not accepting more than (\\d+) characters$")
    public void verify_address_field_is_not_accepting_more_than_characters(String email, int limit) throws Throwable {
        Element.click(CustomersPage.tab_AssociatedInformation, "AssociatedInformation");
        Element.click(CustomersPage.img_AddItem, "Add Item");
        Element.click(CustomersPage.link_AddEmail, "Add Email");
        if (email.length() == limit) {
            email = email + "m";
            Element.enterText(CustomersPage.input_Email, "Email", email);
        }
        Element.javaScriptClick(CustomersPage.edit_Save, "Save");
        Element.scrolldown();
        Element.click(CustomersPage.edit_Email, "Edit email");
        String text = driver.findElement(By.xpath("//input[@name='EMAIL']")).getAttribute("value");
        if (text.length() == limit) {
            assertTrue(true);
        } else {
            assertFalse(false);
        }
        Element.javaScriptClick(CustomersPage.edit_Save, "Save");

    }

@When("^Add \"([^\"]*)\" Address$")
public void add_Address(String email) throws Throwable {
    Element.click(CustomersPage.tab_AssociatedInformation, "AssociatedInformation");
    Element.click(CustomersPage.img_AddItem, "Add Item");
    Element.click(CustomersPage.link_AddEmail, "Add Email");
    Element.enterText(CustomersPage.input_Email, "Email", email);
    Element.javaScriptClick(CustomersPage.edit_Save, "Save");
}


@Then("^Verify \"([^\"]*)\" is present in Edit Email Address$")
public void verify_is_present_in_Edit_Email_Address(String arg1) throws Throwable {
    Element.scrolldown();
    Element.click(CustomersPage.edit_Email, "Edit email");
    assertEquals(arg1,Element.getTextByValue(CustomersPage.input_Email));
    Element.javaScriptClick(CustomersPage.edit_Save, "Save");
}

@Then("^Verify \"([^\"]*)\" is present in Edit NIN$")
public void verify_is_present_in_Edit_NIN(String arg1) throws Throwable {
    Element.scrolldown();
    Element.click(CustomersPage.Edit_OtherStd, "Edit OtherStd");
    assertEquals(arg1,Element.getTextByValue(CustomersPage.input_InformationValue));
    Element.javaScriptClick(CustomersPage.edit_Save, "Save");

}

@When("^Update invalid \"([^\"]*)\" and verify error msg$")
public void update_invalid_and_verify_error_msg(String NIN) throws Throwable {
    Element.scrolldown();
    Element.javaScriptClick(CustomersPage.Edit_OtherStd, "Edit OtherStd");
    Element.select(CustomersPage.dropdown_InformationType, "InformationType", "National Insurance Number");
    Element.clearText(CustomersPage.input_InformationValue);
    Element.enterText(CustomersPage.input_InformationValue, "NIN", NIN);
    Element.javaScriptClick(CustomersPage.btn_OtherStandardSave, "Save");
    String error = Element.getText(CustomersPage.errorMsg);
    if(!error.contains("WRN5607 - Invalid NI Number provided. A NI Number cannot exceed 9 characters and must be uppercase alphanumeric."))
    {
    assertTrue(false);
    }


}

@When("^Update valid \"([^\"]*)\"$")
public void update_valid(String NIN) throws Throwable {
    Element.scrolldown();
    Element.javaScriptClick(CustomersPage.Edit_OtherStd, "Edit OtherStd");
    Element.select(CustomersPage.dropdown_InformationType, "InformationType", "National Insurance Number");
    Element.clearText(CustomersPage.input_InformationValue);
    Element.enterText(CustomersPage.input_InformationValue, "NIN", NIN);
    Element.javaScriptClick(CustomersPage.btn_OtherStandardSave, "Save");
    Constants.Number=NIN;
}





    @When("^Edit Email Address\"([^\"]*)\"$")
    public void edit_Email_Address(String email) throws Throwable {
        Element.scrolldown();
        Element.javaScriptClick(CustomersPage.edit_Email, "Edit email");
        Element.clearText(CustomersPage.input_Email);
        Element.IsDisplayed(CustomersPage.input_Email);
        Element.enterText(CustomersPage.input_Email, "Email", email);
        //Element.IsDisplayed(CustomersPage.edit_Save);
        Element.click(CustomersPage.edit_Save, "Save");
        Constants.email = email;

    }

    @When("^Delete existing data$")
    public void delete_existing_data() throws Throwable {
        Element.click(CustomersPage.tab_AssociatedInformation, "AssociatedInformation");
        List<WebElement> list = driver.findElements(By.xpath("//img[@class='ab-image popupImg']"));
        int n = 1;
        for (int i = 0; i < list.size(); i++) {
            try {
                driver.findElement(By.xpath("(//img[@class='ab-image popupImg'])[" + n + "]")).click();
                visibilityOfElement(CustomersPage.edit_Delete);
                Element.javaScriptClick(CustomersPage.edit_Delete, "Delete");

            } catch (Exception e) {
                n = n + 1;
                Element.click(CustomersPage.link_Close, "close");
            }
        }

    }

    @When("^Delete existing data after link$")
    public void delete_existing_data_after_link() throws Throwable {
        try {


        Element.scrolldown();
        List<WebElement> elements = Element.GetListOfAllElements(CustomersPage.list_CustomersName);
        for (int k = 1; k <= elements.size()+1; k++) {
            String text = driver.findElement(By.xpath(
                    "(//table[contains(@id,'LBG_EIM_CaseAssociatedCustomers_interactiveListTable')]//tbody//tr//td[contains(@class,'CUSTOMER_NAME')]//a)["
                            + k + "]"))
                    .getText();
            System.out.println(text);
            if (!text.equalsIgnoreCase(Constants.MainSubject)) {
                driver.findElement(By.xpath(
                        "(//table[contains(@id,'LBG_EIM_CaseAssociatedCustomers_interactiveListTable')]//tbody//tr//td[contains(@class,'CUSTOMER_NAME')]//a)["
                                + k + "]"))
                        .click();

                Element.click(CustomersPage.tab_AssociatedInformation, "AssociatedInformation");
                List<WebElement> list = driver.findElements(By.xpath("//img[@class='ab-image popupImg']"));
                int n = 1;
                for (int i = 0; i < list.size(); i++) {
                    try {
                        driver.findElement(By.xpath("(//img[@class='ab-image popupImg'])[" + n + "]")).click();
                        visibilityOfElement(CustomersPage.edit_Delete);
                        Element.javaScriptClick(CustomersPage.edit_Delete, "Delete");

                    } catch (Exception e) {
                        n = n + 1;
                        Element.click(CustomersPage.link_Close, "close");
                    }
                }
                Element.click(CustomersPage.back_Arrow, "backarrow");
                Element.scrolldown();

            }
        }
        } catch (Exception e) {
        System.out.println("Not Deleted");
        }

    }

    @Then("^verify Email is present in tree view \"([^\"]*)\"$")
    public void verify_Email_is_present_in_tree_view(String email) throws Throwable {
        Element.scrolldown();
        String text = Element.getText(CustomersPage.Email_treeView);
        if (text.contains(email)) {
           assertTrue(true);
        } else {
            assertTrue(false);

        }

    }

    // ------------------->created by Muthu BAE
    @When("^Get the GenderValue in Both customers$")
    public void get_the_GenderValue_in_Both_customers() throws Throwable {
        Element.scrolldown();
        List<WebElement> elements = Element.GetListOfAllElements(CustomersPage.list_CustomersName);
        for (int k = 1; k <= elements.size(); k++) {
            Element.scrolldown();
            String text = driver.findElement(By.xpath(
                    "(//table[contains(@id,'LBG_EIM_CaseAssociatedCustomers_interactiveListTable')]//tbody//tr//td[contains(@class,'CUSTOMER_NAME')]//a)["
                            + k + "]"))
                    .getText();
            System.out.println(text);
            driver.findElement(By.xpath(
                    "(//table[contains(@id,'LBG_EIM_CaseAssociatedCustomers_interactiveListTable')]//tbody//tr//td[contains(@class,'CUSTOMER_NAME')]//a)["
                            + k + "]"))
                    .click();
            Element.javaScriptClick(CustomersPage.tab_BiographicalSummary, "Bio");
            Element.scrolldown();
            String gender = driver.findElement(By.xpath("//span[contains(@class,'BioSummary_gender')]//span"))
                    .getText();

            if (text.equalsIgnoreCase(Constants.MainSubject)) {
                Constants.genderByValue1 = gender.trim();
            } else {
                Constants.genderByValue2 = gender.trim();
            }

            Element.click(CustomersPage.back_Arrow, "backarrow");

        }

        System.out.println("Gender=" + Constants.genderByValue2 + "Gender=" + Constants.genderByValue1);
    }

    @Then("^Verify mandatory fields in PhoneNumber popup$")
    public void verify_mandatory_fields_in_PhoneNumber_popup() throws Throwable {
        Element.click(CustomersPage.tab_AssociatedInformation, "AssociatedInformation");
        Element.click(CustomersPage.img_AddItem, "Add Item");
        Element.click(CustomersPage.Button_addPhoneNumber, "Add Phone");
        // WebDriverWait wait=new WebDriverWait(driver,60);
        // wait.until(ExpectedConditions.elementToBeClickable(CustomersPage.Btn_AddAddress_Save));
        Element.javaScriptClick(CustomersPage.edit_PhoneSave, "Save");
        String text = Element.getText(CustomersPage.errorMsg);
        if (text.contains("Number is mandatory.") && text.contains("Personal / Business is mandatory.")) {
            Assert.assertTrue(true);
        } else {
            Assert.assertTrue(false);
        }

    }

    @Then("^verify \"([^\"]*)\" is not present in phone tree view$")
    public void verify_is_not_present_in_phone_tree_view(String NumberType) throws Throwable {

        List<WebElement> list = Element.GetListOfAllElements(CustomersPage.PhoneTreeView);
        for(int i=0;i<list.size();i++) {
        String text = list.get(i).getText().trim();
        System.out.println(text);
        if (!text.contains(NumberType)) {
            assertTrue(true);
        } else {
            assertTrue(false);
        }
        }
        }
    @Then("^verify \"([^\"]*)\" is not present in DL tree view$")
    public void verify_is_not_present_in_dl_tree_view(String NumberType) throws Throwable {

        List<WebElement> list = Element.GetListOfAllElements(CustomersPage.DLTreeView);
        for(int i=0;i<list.size();i++) {
        String text = list.get(i).getText().trim();
        System.out.println(text);
        if (!text.contains(NumberType)) {
            assertTrue(true);
        } else {
            assertTrue(false);
        }
        }
        }

    @When("^Add PhoneNumber details\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\"$")
    public void add_PhoneNumber_details(String Number, String PersonalBusiness, String NumberType)
            throws Throwable {
        Element.click(CustomersPage.img_AddItem, "Add Item");
        Element.click(CustomersPage.Button_addPhoneNumber, "Add Number");
        Element.enterText(CustomersPage.input_phonenumber, "Number", Number);
        Element.select(CustomersPage.dropdown_Num_perBus, "Address_line1", PersonalBusiness);
        Element.select(CustomersPage.dropdown_Edit_NumberType, "NumberType", NumberType);
        Element.javaScriptClick(CustomersPage.edit_PhoneSave, "Save");

    }

    @When("^Add PhoneNumber details\"([^\"]*)\",\"([^\"]*)\"and \"([^\"]*)\" for other Customer$")
    public void add_PhoneNumber_details_and_for_other_Customer(String Number, String PersonalBusiness,
            String NumberType) throws Throwable {

        List<WebElement> elements = Element.GetListOfAllElements(CustomersPage.list_CustomersName);
        for (int k = 1; k <= elements.size(); k++) {
            String text = driver.findElement(By.xpath(
                    "(//table[@id='LBG_EIM_CaseAssociatedCustomers_interactiveListTable']//tbody//tr//td[contains(@class,'CUSTOMER_NAME')]//a)["
                            + k + "]"))
                    .getText();
            if (!text.equalsIgnoreCase(Constants.MainSubject)) {
                driver.findElement(By.xpath(
                        "(//table[@id='LBG_EIM_CaseAssociatedCustomers_interactiveListTable']//tbody//tr//td[contains(@class,'CUSTOMER_NAME')]//a)["
                                + k + "]"))
                        .click();

                Element.click(CustomersPage.tab_AssociatedInformation, "AssociatedInformation");
                Element.click(CustomersPage.img_AddItem, "Add Item");
                Element.click(CustomersPage.Button_addPhoneNumber, "Add Number");
                Element.enterText(CustomersPage.input_phonenumber, "Number", Number);
                Element.select(CustomersPage.dropdown_Num_perBus, "Address_line1", PersonalBusiness);
                Element.select(CustomersPage.dropdown_Edit_NumberType, "NumberType", NumberType);
                Element.javaScriptClick(CustomersPage.edit_PhoneSave, "Save");

                break;
            }

        }

    }

    @When("^Add PhoneNumber details\"([^\"]*)\",\"([^\"]*)\"and \"([^\"]*)\" for other Party$")
    public void add_PhoneNumber_details_and_for_other_Party(String Number, String PersonalBusiness, String NumberType)
            throws Throwable {
        List<WebElement> elements = Element.GetListOfAllElements(AssociatedPartiesPage.table_AssociatedParty);
        for (int k = 1; k <= elements.size(); k++) {
            String text = driver.findElement(By.xpath(
                    "(//table[contains(@id,'LBG_EIM_Case_OtherAssociatedParties_interactiveListTable')]//tbody//tr//td[contains(@class,'ASSOCIATED_PARTY_NAME')]//a)["
                            + k + "]"))
                    .getText();
            // System.out.println(text);
            if (!text.equalsIgnoreCase(Constants.MainSubject)) {
                driver.findElement(By.xpath(
                        "(//table[contains(@id,'LBG_EIM_Case_OtherAssociatedParties_interactiveListTable')]//tbody//tr//td[contains(@class,'ASSOCIATED_PARTY_NAME')]//a)["
                                + k + "]"))
                        .click();

                Element.click(CustomersPage.tab_AssociatedInformation, "AssociatedInformation");
                Element.click(CustomersPage.img_AddItem, "Add Item");
                Element.click(CustomersPage.Button_addPhoneNumber, "Add Number");
                Element.enterText(CustomersPage.input_phonenumber, "Number", Number);
                Element.select(CustomersPage.dropdown_Num_perBus, "Address_line1", PersonalBusiness);
                Element.select(CustomersPage.dropdown_Edit_NumberType, "NumberType", NumberType);
                Element.javaScriptClick(CustomersPage.edit_PhoneSave, "Save");

                break;
            }

        }

    }

    @Then("^Verify the PhoneNumber detatils\"([^\"]*)\",\"([^\"]*)\"and \"([^\"]*)\" & \"([^\"]*)\",\"([^\"]*)\" present in Edit Screen$")
    public void verify_the_PhoneNumber_detatils_and_present_in_Edit_Screen(String Number, String PersonalBusiness,
            String NumberType, String Fixed, String Mobile) throws Throwable {
        List<WebElement> list = Element.GetListOfAllElements(CustomersPage.Edit_phone);
        String number ="";
        if(list.size()==1) {
            Element.javaScriptClick(CustomersPage.Edit_phone, "edit");
            number = Element.getTextByValue(CustomersPage.input_phonenumber).trim();
        }
        else if(list.size()>1)
        {
            Element.javaScriptClick(CustomersPage.Edit_phone, "edit");
            number =Element.getTextByValue(CustomersPage.input_phonenumber).trim();
            if(!number.equals(Number))
            {
                Element.javaScriptClick(CustomersPage.btn_cancel, "cancel");
                Element.javaScriptClickWebElement(list.get(1), "edit");
                number =Element.getTextByValue(CustomersPage.input_phonenumber).trim();
            }
        }
        assertEquals(Number, number);
        assertEquals(PersonalBusiness, Element.getText(CustomersPage.PersonalorBusiness_Selected));
        assertEquals(NumberType, Element.getText(CustomersPage.Numtype_Selected));
        if (Constants.Type.equals("")) {
            Constants.Type = NumberType;
        } else if (Constants.Type1.equals("")) {
            Constants.Type1 = NumberType;
        } else {
            Constants.Type2 = NumberType;
        }
        List<WebElement> elements = driver.findElements(AssociatedPartiesPage.dropdown_NumberType);
        String values[] = { Fixed, Mobile };
        int count = 0;
        for (int i = 0; i < elements.size(); i++) {
            for (int j = 0; j < values.length; j++) {
                if (elements.get(i).getText().contains(values[j])) {
                    System.out.println(values[j]);
                    count++;
                }

            }
        }
        assertTrue(count == 2);

        Element.javaScriptClick(CustomersPage.edit_PhoneSave, "Save");

    }

    @Then("^verify \"([^\"]*)\"and\"([^\"]*)\" Present in NumberType$")
    public void verify_mandatory_fields_and_Present_in_numbertype(String Fixed, String Mobile) throws Throwable {
        Element.click(CustomersPage.img_AddItem, "Add Item");
        Element.click(CustomersPage.Button_addPhoneNumber, "Add Phone");
        List<WebElement> elements = driver.findElements(AssociatedPartiesPage.dropdown_NumberType);
        String values[] = { Fixed, Mobile };
        int count = 0;
        for (int i = 0; i < elements.size(); i++) {
            for (int j = 0; j < values.length; j++) {
                if (elements.get(i).getText().contains(values[j])) {
                    System.out.println(values[j]);
                    count++;
                }

            }
        }
        System.out.println(count);
        if (count == 2) {
            assertTrue(true);
        } else {
            assertTrue(false);
        }

        Element.javaScriptClick(CustomersPage.edit_PhoneSave, "Save");
        Constants.Type = "";
        Constants.Type1 ="";
        Constants.Type2= "";

    }

    @Then("^Verify\"([^\"]*)\",\"([^\"]*)\" and \"([^\"]*)\" is present in InformationType$")
    public void verify_and_is_present_in_InformationType(String CarRegistration, String NationalHealthServiceNumber,
            String PassIDNumber) throws Throwable {
        Element.javaScriptClick(CustomersPage.img_AddItem, "Add Item");
        Element.javaScriptClick(CustomersPage.link_AddOtherStandard, "OtherStandard");
        List<WebElement> elements = driver.findElements(By.xpath("//select[@name='STYPE']//option"));
        String values[] = { CarRegistration, NationalHealthServiceNumber, PassIDNumber };
        int count = 0;
        for (int i = 0; i < values.length; i++) {
            for (int j = 0; j < elements.size(); j++) {
                if (elements.get(j).getText().contains(values[i])) {
                    System.out.println(values[i]);
                    count++;
                }

            }
        }
        if (count == 3) {
            assertTrue(true);
        } else {
            assertTrue(false);
        }
        Element.javaScriptClick(CustomersPage.btn_OtherStandardSave, "Save");
    }

    @When("^Add \"([^\"]*)\" and \"([^\"]*)\"$")
    public void add_and(String InformationType, String Value) throws Throwable {
        Element.click(CustomersPage.img_AddItem, "Add Item");
        Element.click(CustomersPage.link_AddOtherStandard, "OtherStandard");
        Element.select(CustomersPage.dropdown_InformationType, "InformationType", InformationType);
        Element.enterText(CustomersPage.input_InformationValue, "value", Value);
        Constants.email=Value;
        Element.javaScriptClick(CustomersPage.btn_OtherStandardSave, "Save");

    }

@Then("^Verify \"([^\"]*)\" is present in NIN tree view$")
public void verify_is_present_in_NIN_tree_view(String NIN) throws Throwable {
    Element.scrolldown();
    String text = Element.getText(CustomersPage.treeView_OtherStd);
    if (text.contains(NIN)) {
       assertTrue(true);
    } else {
        assertTrue(false);

    }

}



@Then("^Add \"([^\"]*)\" and \"([^\"]*)\" click cancel & verify value is not saved$")
public void add_and_click_cancel_verify_value_is_not_saved(String InformationType, String Value) throws Throwable {
    Element.click(CustomersPage.img_AddItem, "Add Item");
    Element.click(CustomersPage.link_AddOtherStandard, "OtherStandard");
    Element.select(CustomersPage.dropdown_InformationType, "InformationType", InformationType);
    Element.enterText(CustomersPage.input_InformationValue, "value", Value);
    Element.javaScriptClick(CustomersPage.btn_cancel, "cancel");
    assertFalse( Element.IsDisplayed(CustomersPage.treeView_OtherStd));


}


    @Then("^Verify NationalInsuranceNumber is mandatory$")
    public void verify_National_Insurance_Number_is_mandatory() throws Throwable {
        Element.click(CustomersPage.img_AddItem, "Add Item");
        Element.click(CustomersPage.link_AddOtherStandard, "OtherStandard");
        Element.select(CustomersPage.dropdown_InformationType, "InformationType", "National Insurance Number");
        Element.clearText(CustomersPage.input_InformationValue);
        Element.javaScriptClick(CustomersPage.btn_OtherStandardSave, "Save");
        String error = Element.getText(CustomersPage.errorMsg);
        if(!error.contains("CFG-10021 - Information Value is mandatory."))
        {
        assertTrue(false);
        }

    }

@Then("^Verify error message for invalid\"([^\"]*)\"$")
public void verify_error_message_for_invalid(String Value) throws Throwable {
    Element.click(CustomersPage.img_AddItem, "Add Item");
    Element.click(CustomersPage.link_AddOtherStandard, "OtherStandard");
    Element.select(CustomersPage.dropdown_InformationType, "InformationType", "National Insurance Number");
    Element.enterText(CustomersPage.input_InformationValue, "value", Value);
    Element.javaScriptClick(CustomersPage.btn_OtherStandardSave, "Save");
    String error = Element.getText(CustomersPage.errorMsg);
    if(!error.contains("WRN5607 - Invalid NI Number provided. A NI Number cannot exceed 9 characters and must be uppercase alphanumeric."))
    {
    assertTrue(false);
    }

}



    @Then("^verify error msg for incorrect \"([^\"]*)\" and \"([^\"]*)\"$")
    public void verify_error_msg_for_incorrect_and(String InformationType, String Value) throws Throwable {
        Element.click(CustomersPage.img_AddItem, "Add Item");
        Element.click(CustomersPage.link_AddOtherStandard, "OtherStandard");
        Element.select(CustomersPage.dropdown_InformationType, "InformationType", InformationType);
        Element.enterText(CustomersPage.input_InformationValue, "value", Value);
        Element.javaScriptClick(CustomersPage.btn_OtherStandardSave, "Save");
        String error=Element.getText(CustomersPage.errorMsg);
        if(!error.contains("WRN5604 - Information Value must not contain strings 'http(s)://', 'ftp(s)://' or 'file://'. Information Value must not exceed 100 characters."))
        {
            assertTrue(false);
        }
    }


@Then("^verify max length of Information value field is (\\d+)$")
public void verify_max_length_of_Information_value_field_is(int limit) throws Throwable {
    Element.click(CustomersPage.img_AddItem, "Add Item");
    Element.click(CustomersPage.link_AddOtherStandard, "OtherStandard");
    Element.select(CustomersPage.dropdown_InformationType, "InformationType", "Website Address");
    String value ="Lorem ipsum dolor sit amet, consectetuer adipiscing elit. Aenean commodo ligula eget dolor. Aenean ma";
    if(value.length()>limit) {
    Element.enterText(CustomersPage.input_InformationValue, "value", value);
    Element.click(CustomersPage.btn_OtherStandardSave, "Save");
    }
    Element.javaScriptClick(CustomersPage.Edit_OtherStd,"OtherStandard");
    String value2 = Element.getTextByValue(CustomersPage.input_InformationValue);
    if(value2.length()!=limit)
    {
        assertTrue(false);
    }
    Element.javaScriptClick(CustomersPage.edit_Delete, "delete");
}

@Then("^Edit \"([^\"]*)\" & verify error msg$")
public void edit_and_verify_error_msg( String Value) throws Throwable {
    Element.javaScriptClick(CustomersPage.Edit_OtherStd,"OtherStandard");
    Element.clearText(CustomersPage.input_InformationValue);
    Element.enterText(CustomersPage.input_InformationValue, "value", Value);
    Element.click(CustomersPage.btn_OtherStandardSave, "Save");
    String error=Element.getText(CustomersPage.errorMsg);
    if(!error.contains("WRN5604 - Information Value must not contain strings 'http(s)://', 'ftp(s)://' or 'file://'. Information Value must not exceed 100 characters."))
    {
        assertTrue(false);
    }

}



    @Then("^Verify \"([^\"]*)\" is present in IdType under OtherIdentification\"([^\"]*)\"$")
    public void verify_is_present_in_IdType_under_OtherIdentification(String arg1, String CustomerType)
            throws Throwable {
        if (CustomerType.equalsIgnoreCase("Personal")) {
            Element.click(CustomersPage.img_AddItem, "Add Item");
            Element.click(CustomersPage.link_AddOtherIdentification, "OtherIdentification");
            List<WebElement> elements = driver.findElements(By.xpath("//select[@name='ID_TYPE']//option"));
            int count = 0;
            for (int j = 0; j < elements.size(); j++) {
                if (elements.get(j).getText().contains(arg1)) {
                    count++;
                    break;
                }

            }
            if (count == 1) {
                assertTrue(true);
            } else {
                assertTrue(false);
            }

            Element.click(CustomersPage.edit_Save, "Save");
        }
    }

    @When("^Add\"([^\"]*)\",\"([^\"]*)\" and \"([^\"]*)\" in OtherIdentification\"([^\"]*)\"$")
    public void add_and_in_OtherIdentification(String IdType, String IdNumber, String IdDetail, String CustomerType)
            throws Throwable {
        if (CustomerType.equalsIgnoreCase("Personal")) {
            Element.click(CustomersPage.img_AddItem, "Add Item");
            Element.click(CustomersPage.link_AddOtherIdentification, "AddOtherIdentification");

            Element.select(CustomersPage.dropdown_IdType, "IdType", IdType);
            Element.enterText(CustomersPage.input_IdNumber, "value", IdNumber);
            Element.enterText(CustomersPage.input_IdDetails, "value", IdDetail);
            Element.click(CustomersPage.edit_Save, "Save");
            if (Element.IsDisplayed(AllCasesPage.imgbutton_Go_BackToCase)) {
                Element.click(AllCasesPage.imgbutton_Go_BackToCase, "Case Img");

            }

        }
    }

    @Then("^Verify\"([^\"]*)\",\"([^\"]*)\" and \"([^\"]*)\" is present in InformationType for other Customer$")
    public void verify_and_is_present_in_InformationType_for_other_Customer(String arg1, String arg2, String arg3)
            throws Throwable {
        List<WebElement> elements = Element.GetListOfAllElements(CustomersPage.list_CustomersName);
        for (int k = 1; k <= elements.size(); k++) {
            String text = driver.findElement(By.xpath("(//table[@id='LBG_EIM_CaseAssociatedCustomers_interactiveListTable']//tbody//tr//td[contains(@class,'CUSTOMER_NAME')]//a)["+ k + "]")).getText();
            System.out.println(text);
            if (!text.equalsIgnoreCase(Constants.MainSubject)) {
                driver.findElement(By.xpath("(//table[@id='LBG_EIM_CaseAssociatedCustomers_interactiveListTable']//tbody//tr//td[contains(@class,'CUSTOMER_NAME')]//a)["+ k + "]")).click();
                break;
            }}
                Element.click(CustomersPage.tab_AssociatedInformation, "AssociatedInformation");

                Element.click(CustomersPage.img_AddItem, "Add Item");
                Element.click(CustomersPage.link_AddOtherStandard, "OtherStandard");
                List<WebElement> list = driver.findElements(By.xpath("//select[@name='STYPE']//option"));
                String values[] = { arg1, arg2, arg3 };
                int count = 0;
                for (int i = 0; i < values.length; i++) {
                    for (int j = 0; j < list.size(); j++) {
                        if (list.get(j).getText().contains(values[i])) {
                            System.out.println(values[i]);
                            count++;
                        }

                    }
                }
                if (count == 3) {
                    assertTrue(true);
                } else {
                    assertTrue(false);
                }

                Element.javaScriptClick(CustomersPage.btn_cancel, "cancel");



    }

    @Then("^Verify\"([^\"]*)\",\"([^\"]*)\" and \"([^\"]*)\" is present in InformationType for other Party$")
    public void verify_and_is_present_in_InformationType_for_other_Party(String arg1, String arg2, String arg3)
            throws Throwable {
        List<WebElement> elements = Element.GetListOfAllElements(AssociatedPartiesPage.table_AssociatedParty);
        for (int k = 1; k <= elements.size(); k++) {
            String text = driver.findElement(By.xpath(
                    "(//table[contains(@id,'LBG_EIM_Case_OtherAssociatedParties_interactiveListTable')]//tbody//tr//td[contains(@class,'ASSOCIATED_PARTY_NAME')]//a)["
                            + k + "]"))
                    .getText();
            // System.out.println(text);
            if (!text.equalsIgnoreCase(Constants.MainSubject)) {
                driver.findElement(By.xpath(
                        "(//table[contains(@id,'LBG_EIM_Case_OtherAssociatedParties_interactiveListTable')]//tbody//tr//td[contains(@class,'ASSOCIATED_PARTY_NAME')]//a)["
                                + k + "]"))
                        .click();
                break;
            }}
                Element.click(CustomersPage.tab_AssociatedInformation, "AssociatedInformation");

                Element.click(CustomersPage.img_AddItem, "Add Item");
                Element.click(CustomersPage.link_AddOtherStandard, "OtherStandard");
                List<WebElement> list = driver.findElements(By.xpath("//select[@name='STYPE']//option"));
                String values[] = { arg1, arg2, arg3 };
                int count = 0;
                for (int i = 0; i < values.length; i++) {
                    for (int j = 0; j < list.size(); j++) {
                        if (list.get(j).getText().contains(values[i])) {
                            System.out.println(values[i]);
                            count++;
                        }

                    }
                }
                if (count == 3) {
                    assertTrue(true);
                } else {
                    assertTrue(false);
                }

                Element.click(CustomersPage.btn_cancel, "Save");




    }

    @SuppressWarnings("deprecation")
    @Then("^Verify User is unable to enter more than (\\d+) charcters in AddressLine Fields and State Field\"([^\"]*)\",\"([^\"]*)\"$")
    public void verify_User_is_unable_to_enter_more_than_charcters_in_AddressLine_Field(int limit,
            String CurrentAddress, String Type) throws Throwable {
        Element.javaScriptClick(CustomersPage.img_AddItem, "Add Item");
        Element.javaScriptClick(CustomersPage.Btn_AddAddress, "Add Address");

        Element.select(CustomersPage.dropdown_CurrentAddress, "CurrentAddress", CurrentAddress);
        String text = "Sed ut perspiciatis unde omnis iste natus error sit voluptatem accusantium doloremque laudantium, tot";
        if (text.length() > limit) {

            Element.enterText(CustomersPage.input_AddAddress_line1, "Address_line1", text);
            Element.enterText(CustomersPage.input_AddAddress_line2, "Address_line2", text);
            Element.enterText(CustomersPage.input_AddAddress_line3, "Address_line3", text);
            Element.enterText(CustomersPage.input_State, "State", text);
        }
        Element.enterText(CustomersPage.input_Zip, "Zip", "123456");
        Element.select(CustomersPage.dropdown_AddAddress_Type, "Type", Type);
        Element.click(CustomersPage.edit_Save, "Save");
        Element.click(CustomersPage.edit_Address, "edit");
        String address1 = Element.getTextByValue(CustomersPage.input_AddAddress_line1);
        String address2 = Element.getTextByValue(CustomersPage.input_AddAddress_line2);
        String address3 = Element.getTextByValue(CustomersPage.input_AddAddress_line3);
        String state = Element.getTextByValue(CustomersPage.input_State);
        assertTrue(address1.length() == limit && address2.length() == limit && address3.length() == limit
                && state.length() == limit);
        Element.javaScriptClick(CustomersPage.edit_Delete, "Delete");

    }

    @SuppressWarnings("deprecation")
    @Then("^Verify User is unable to enter more than (\\d+) charcters in Zip/postal code field\"([^\"]*)\",\"([^\"]*)\"$")
    public void verify_User_is_unable_to_enter_more_than_charcters_in_Zip_postal_code_field(int limit,
            String CurrentAddress, String Type) throws Throwable {
        Element.click(CustomersPage.img_AddItem, "Add Item");
        Element.click(CustomersPage.Btn_AddAddress, "Add Address");
        Element.enterText(CustomersPage.input_AddAddress_line1, "Address_line1", "Address_line1");
        Element.enterText(CustomersPage.input_AddAddress_line2, "Address_line1", "Address_line2");
        Element.enterText(CustomersPage.input_Zip, "Zip", "123456");
        Element.select(CustomersPage.dropdown_CurrentAddress, "CurrentAddress", CurrentAddress);
        String text = "012345678901234567890";
        if (text.length() > limit) {

            Element.enterText(CustomersPage.input_Zip, "Zip", text);
        }
        Element.select(CustomersPage.dropdown_AddAddress_Type, "Type", Type);
        Element.click(CustomersPage.edit_Save, "Save");
        Element.click(CustomersPage.edit_Address, "edit");
        String Zip = Element.getTextByValue(CustomersPage.input_Zip);
        assertTrue(Zip.length() == limit);
        Element.javaScriptClick(CustomersPage.edit_Delete, "Delete");

    }

    @Then("^Verify Valid from and To Date Error message\"([^\"]*)\",\"([^\"]*)\"$")
    public void verify_Valid_from_and_To_Date_Error_message(String CurrentAddress, String Type) throws Throwable {
        Element.click(CustomersPage.img_AddItem, "Add Item");
        Element.click(CustomersPage.Btn_AddAddress, "Add Address");
        Element.enterText(CustomersPage.input_AddAddress_line1, "Address_line1", "Address_line1");
        Element.select(CustomersPage.dropdown_CurrentAddress, "CurrentAddress", CurrentAddress);
        Element.select(CustomersPage.dropdown_AddAddress_Type, "Type", Type);
        Element.enterText(CustomersPage.input_From, "FromDate", "05/07/2022");
        Element.enterText(CustomersPage.input_To, "FromDate", "04/07/2022");
        Element.click(CustomersPage.edit_Save, "Save");
        String text = Element.getText(CustomersPage.errorMsg);
        if (text.contains("The from date must be earlier than or equal to the to date.")) {
            assertTrue(true);
        } else {
            assertTrue(false);
        }

    }


    @When("^Make a note of the existing Nationality value$")
    public void make_a_note_of_the_existing_Nationality_value() throws Throwable {

        List<WebElement> elements = Element.GetListOfAllElements(CustomersPage.list_CustomersName);
        for (int k = 1; k <= elements.size(); k++) {
            String subject = driver.findElement(By.xpath(
                    "(//table[@id='LBG_EIM_CaseAssociatedCustomers_interactiveListTable']//tbody//tr//td[contains(@class,'CUSTOMER_NAME')]//a)["
                            + k + "]"))
                    .getText();
            driver.findElement(By.xpath(
                    "(//table[@id='LBG_EIM_CaseAssociatedCustomers_interactiveListTable']//tbody//tr//td[contains(@class,'CUSTOMER_NAME')]//a)["
                            + k + "]"))
                    .click();
            Element.javaScriptClick(CustomersPage.tab_BiographicalSummary, "BiographicalInformation");
            String text = Element.getText(CustomersPage.label_Nationality);

            if (subject.equalsIgnoreCase(Constants.MainSubject)) {
                Constants.Nationality1 = text.trim();

            } else {
                Constants.Nationality2 = text.trim();
            }
            Element.click(CustomersPage.back_Arrow, "backarrow");
            Element.scrolldown();

        }
        System.out.println(Constants.Nationality1 + "" + Constants.Nationality2);
    }

    @When("^NavigateToAdministrationAndMaintenanceAndLookupList$")
    public void navigatetoadministrationandmaintenanceandlookuplist() throws Throwable {
        Element.click(HomePage.main_menu_icon, "Menu");

        Element.click(By.xpath("//*[@id='home_administration']"), "Admin");
        Element.click(By.xpath("//li[@id='home_administration_menu-item_maintenance_path']"), "Maintance");
        Element.click(By.xpath("//li[@id='home_administration_menu-item_maintenance_path_menu-item_lookup_list_path']"),
                "LookUpList");
    }

    @When("^Verify \"([^\"]*)\" is present$")
    public void verify_is_present(String arg1) throws Throwable {
        Element.click(By.xpath("//a[@id='EIM_Lookup_Type_List_sort1']"), "Sort");
        String attribute = driver.findElement(By.xpath("//a[@id='EIM_Lookup_Type_List_sort1']/img"))
                .getAttribute("alt");
        System.out.println("attribute" + attribute);
        if (attribute.equals("Decending")) {
            Element.click(By.xpath("//a[@id='EIM_Lookup_Type_List_sort1']"), "Sort");
        }
        List<WebElement> type = driver.findElements(By.xpath("//td[@class='cell_EIM_Lookup_Type']//a//span"));
        for (int i = 1; i <= type.size(); i++) {
            int k = i;
            String expected = "DISCLOSURE_SUMMARY";
            String actual = Element.getText(By.xpath("(//td[@class='cell_EIM_Lookup_Type']//a//span)[" + k + "]"));
            System.out.println(actual);
            System.out.println("I value is " + i);
            System.out.println("K value is " + k);
            if (expected.contains(actual)) {
                System.out.println("**************************   VERIFIED ***********************");
                assertEquals(expected, actual);
                break;
            }

        }

    }

@Then("^Verify Trade Timestamp,settlement date fields are displayed$")
public void verify_Trade_Timestamp_settlement_date_fields_are_displayed() throws Throwable {
    boolean tradeTimeStamp = Element.IsDisplayed(CustomersPage.input_tradeTimeStamp);
    boolean settlementDate = Element.IsDisplayed(CustomersPage.input_SettlementDate);
    assertTrue(tradeTimeStamp && settlementDate);
}

@Then("^Verify Timestamp,settlementdate are displayed in interactive search view$")
public void verify_Timestamp_settlementdate_are_displayed_in_interactive_search_view() throws Throwable {
    boolean tradeTimeStamp = Element.IsDisplayed(CustomersPage.filter_TradeTimestampFrom);
    boolean settlementDate = Element.IsDisplayed(CustomersPage.filter_SettlementDateFrom);
    assertTrue(tradeTimeStamp && settlementDate);


}


@Then("^Verify err msg for search without entering any data$")
public void verify_err_msg_for_search_without_entering_any_data() throws Throwable {
    Element.click(CustomersPage.button_search, "search");
    String text = Element.getText(CustomersPage.errorMsg);
    if(!text.contains(Constants.SearchErrorTrade))
    {
        assertTrue(false);
    }
    }

@Then("^Verify search result for timeStamp from \"([^\"]*)\"$")
public void verify_search_result_for_timeStamp_from(String from) throws Throwable {
 Element.enterText(CustomersPage.input_tradeTimeStamp, "from", from);
 Element.click(CustomersPage.button_search, "search");
 Element.scrolldown();
 SimpleDateFormat sdf = new SimpleDateFormat("dd/MM/yyyy");  
 Date date1 = sdf.parse(from);  
  
 List<WebElement> elements = Element.GetListOfAllElements(CustomersPage.table_TradeTimestamp);
 for (WebElement x : elements) {
     String[] split = x.getText().trim().split(" ");
     Date date2 = sdf.parse(split[0]);
     if(date1.compareTo(date2)>0)
     {
        assertTrue(false);
     }
}
 
}


@Then("^Verify search result for timeStamp to \"([^\"]*)\"$")
public void verify_search_result_for_timeStamp_to(String to) throws Throwable {
    Element.scrollUp();
    Element.click(CustomersPage.button_Clear, "clear");
    Element.enterText(CustomersPage.input_tradeTimeStampTo, "to", to);
    Element.click(CustomersPage.button_search, "search");
    Element.scrolldown();
    SimpleDateFormat sdf = new SimpleDateFormat("dd/MM/yyyy");  
    Date date1 = sdf.parse(to);

     List<WebElement> elements = Element.GetListOfAllElements(CustomersPage.table_TradeTimestamp);
     for (WebElement x : elements) {
         String[] split = x.getText().trim().split(" ");
         Date date2 = sdf.parse(split[0]);
         if(date1.compareTo(date2)<0)
         {
            assertTrue(false);
         }
    }

}


@Then("^Verify search result for settlement date from \"([^\"]*)\"$")
public void verify_search_result_for_settlement_date_from(String from) throws Throwable {
    Element.scrollUp();
    Element.click(CustomersPage.button_Clear, "clear");
    Element.enterText(CustomersPage.input_SettlementDate, "from", from);
     Element.click(CustomersPage.button_search, "search");
     Element.scrolldown();
     SimpleDateFormat sdf = new SimpleDateFormat("dd/MM/yyyy");
     Date date1 = sdf.parse(from);

     List<WebElement> elements = Element.GetListOfAllElements(CustomersPage.table_SettlementDate);
     for (WebElement x : elements) {
         String[] split = x.getText().trim().split(" ");
         Date date2 = sdf.parse(split[0]);
         if(date1.compareTo(date2)>0)
         {
            assertTrue(false);
         }
    }

}

@Then("^Verify search result for settlement date to \"([^\"]*)\"$")
public void verify_search_result_for_settlement_date_to(String to) throws Throwable {
    Element.scrollUp();
    Element.click(CustomersPage.button_Clear, "clear");
    Element.enterText(CustomersPage.input_SettlementDateTo, "to", to);
    Element.click(CustomersPage.button_search, "search");
    Element.scrolldown();
    SimpleDateFormat sdf = new SimpleDateFormat("dd/MM/yyyy");  
    Date date1 = sdf.parse(to);

     List<WebElement> elements = Element.GetListOfAllElements(CustomersPage.table_SettlementDate);
     for (WebElement x : elements) {
         String[] split = x.getText().trim().split(" ");
         Date date2 = sdf.parse(split[0]);
         if(date1.compareTo(date2)<0)
         {
            assertTrue(false);
         }
    }

}
@Then("^Verify search result for \"([^\"]*)\",\"([^\"]*)\"$")
public void verify_search_result_for(String from, String from2) throws Throwable {
    Element.scrollUp();
    Element.click(CustomersPage.button_Clear, "clear");
    Element.enterText(CustomersPage.input_tradeTimeStamp, "from", from);
    Element.enterText(CustomersPage.input_SettlementDate, "from", from2);
     Element.click(CustomersPage.button_search, "search");
     Element.scrolldown();
     SimpleDateFormat sdf = new SimpleDateFormat("dd/MM/yyyy");
     Date date1 = sdf.parse(from);
     Date date2 = sdf.parse(from2);
     List<WebElement> element = Element.GetListOfAllElements(CustomersPage.table_TradeTimestamp);
     List<WebElement> element1 = Element.GetListOfAllElements(CustomersPage.table_SettlementDate);
     for (WebElement x : element) {
         String[] split = x.getText().trim().split(" ");
         Date date3 = sdf.parse(split[0]);
         if(date1.compareTo(date3)>0)
         {
            assertTrue(false);
         }
    }
     for (WebElement x : element1) {
         String[] split = x.getText().trim().split(" ");
         Date date4 = sdf.parse(split[0]);
         if(date2.compareTo(date4)>0)
         {
            assertTrue(false);
         }
    }
}

@Then("^Fileter Trade Timestamp from \"([^\"]*)\"$")
public void fileter_Trade_Timestamp_from(String from) throws Throwable {
    Element.scrolldown();
    Element.enterText(CustomersPage.filter_TradeTimestampFrom, "from", from);
    Element.clickEnter(CustomersPage.filter_TradeTimestampFrom);
    Element.click(CustomersPage.button_Done, "Done");
    SimpleDateFormat sdf = new SimpleDateFormat("dd/MM/yyyy");
    Date date1 = sdf.parse(from);
    List<WebElement> element = Element.GetListOfAllElements(CustomersPage.table_TradeTimestamp);
     for (WebElement x : element) {
         String[] split = x.getText().trim().split(" ");
         Date date2 = sdf.parse(split[0]);
         if(date1.compareTo(date2)>0)
         {
            assertTrue(false);
         }
    }
     Element.clearText(CustomersPage.filter_TradeTimestampFrom);
     Element.click(CustomersPage.button_Done, "Done");
}

@Then("^Fileter Trade Settlement date from \"([^\"]*)\"$")
public void fileter_Trade_Settlement_date_from(String from) throws Throwable {

    Element.scrollUp();
    Element.enterText(CustomersPage.filter_SettlementDateFrom, "from", from);
    Element.clickEnter(CustomersPage.filter_SettlementDateFrom);
    Element.click(CustomersPage.button_Done, "Done");
    SimpleDateFormat sdf = new SimpleDateFormat("dd/MM/yyyy");
    Date date1 = sdf.parse(from);
    List<WebElement> element = Element.GetListOfAllElements(CustomersPage.table_SettlementDate);
     for (WebElement x : element) {
         String[] split = x.getText().trim().split(" ");
         Date date2 = sdf.parse(split[0]);
         if(date1.compareTo(date2)>0)
         {
            assertTrue(false);
         }
    }
     Element.clearText(CustomersPage.filter_SettlementDateFrom);
     Element.click(CustomersPage.button_Done, "Done");
}

    @When("^Navigate to customer details page from customer search results$")
    public void Navigate_to_customer_details_page_from_customer_search_results() throws Throwable {
        Element.waitFor(1000);
        JavascriptExecutor je = (JavascriptExecutor) driver;
        WebElement tableresults = driver.findElement(By.xpath(CustomersPage.moveToCustomerFromTableTo));
        je.executeScript("arguments[0].scrollIntoView(true);", tableresults);
        Element.waitFor(1000);
        Element.click(CustomersPage.selectCustomerFromTable, "Done");
    }

    @When("^Search for counterparty by organization unit \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void search_for_counterparty_by_organization_unit(String CounterPartyID, String OrgUnit) throws Throwable {
        Element.IsDisplayed(CustomersPage.subjectTabInCustomerDetail);
        Element.click(CustomersPage.subjectTabInCustomerDetail, "SubjectTab");
        Element.waitFor(1000);
        Element.click(CustomersPage.counterPartyTabSelect, "CounterPartySearch");
        Element.clearText(CustomersPage.enterCounterPartyID);
        Element.enterText(CustomersPage.enterCounterPartyID, "CounterPartID", CounterPartyID);
        if (Element.IsDisplayed(CustomersPage.supplementaryAttribute)) {
            Element.click(CustomersPage.supplementaryAttribute, "Supplementary Attributes plusbutton_");
        }
        Element.select(CustomersPage.selectSupplementaryDropdown, "Org Unit", OrgUnit);

        Element.click(CustomersPage.button_search, "Search");
        if (Element.IsDisplayed(CustomersPage.counterPartyErrorText)) {
            assertTrue(false);
        }

    }

    @Then("^Verify no system error message is displayed$")
    public void verify_no_system_error_message_is_displayed() throws Throwable {
        if (Element.IsDisplayed(CustomersPage.counterPartyErrorText)) {
            assertTrue(false);
        }
    }

    @Then("^Verify whether alert is created for the selected customer \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void verify_whether_alert_is_created_for_the_selected_customer(String Alert_Description, String AlertTypeOrSubType, String AlertOrgUnit, String ReportingSortCode) throws InterruptedException {
        JavascriptExecutor je = (JavascriptExecutor) driver;
        WebElement tableresults = driver.findElement(By.xpath(CustomersPage.selectCustomerCheckBoxOdd));
        je.executeScript("arguments[0].scrollIntoView(true);", tableresults);
        Element.click(CustomersPage.selectCustomerByCheckBoxOdd, "customer checkbox");
        String customerName= Element.getText(CustomersPage.getCustomerName);
        Element.click(CustomersPage.createAlertOnSelecteCustomer, "create alert on customer");
        Element.enterText(CreateAlertPage.textarea_Alert_Description, "Type Alert Description", Alert_Description);
        Element.select(CreateAlertPage.dropdown_TypeORSubType, "Select Type/Sub Type", AlertTypeOrSubType);
        Element.select(CreateAlertPage.dropdown_orgnization_unit, "Select Org Unit", AlertOrgUnit);
        Element.click(CreateAlertPage.btn_continue, "Click Continue Button");
        //Element.verifyText(CreateAlertPage.label_WorkFlow_Step_Count, "Verify Work Flow Step", "Workflow step 2 of 2");
        Element.waitFor(2000);
        Element.enterText(CreateAlertPage.input_Reporting_Sort_Code2, "Enter Reporting Sort code",ReportingSortCode);
        Element.click(CreateAlertPage.btn_Save, "Click Save");
        Element.waitFor(2000);
        Element.verifyText(CreateAlertPage.label_success, "Verify Alert creation",
                "CFG-20009 - Workflow action completed.");
        String customerNameInHeader= Element.getText(CustomersPage.getHeaderDetails);
        if (customerNameInHeader.contains(customerName)) {
            System.out.println("Financial alert is created for the selected customer.");
            Allure.step("Financial alert is not created for the selected customer");
        } else {
         fail("Financial alert is not created for the selected customer");
        }

    }

    @Then("^Verify whether alert is created for the selected associated party \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void verify_whether_alert_is_created_for_the_selected_associated_party(String Alert_Description, String AlertTypeOrSubType, String AlertOrgUnit, String ReportingSortCode) throws InterruptedException {
        JavascriptExecutor je = (JavascriptExecutor) driver;
            WebElement tableresults = driver.findElement(By.xpath(CustomersPage.selectCustomerCheckBoxOdd));
            je.executeScript("arguments[0].scrollIntoView(true);", tableresults);
        int totalAP= driver.findElements(CustomersPage.totalAP).size();
        String selectCheckBox = null;
        boolean locked = true;
        for(int i=1; i<=totalAP;i++) {
            try {
                String isLocked= CustomersPage.checkAPlockedState.replaceAll("X", Integer.toString(i));
                locked =driver.findElement(By.xpath(isLocked)).isDisplayed();
                if(!locked) {
                    selectCheckBox= CustomersPage.selectAPByCheckBoxOdd.replaceAll("X", Integer.toString(i));
                    break;
                }
            } catch (NoSuchElementException e) {
                    selectCheckBox= CustomersPage.selectAPByCheckBoxOdd.replaceAll("X", Integer.toString(i));
                    break;
            }
        }
        By selectCheckBoxBy = By.xpath(selectCheckBox);
        Element.click(selectCheckBoxBy, "customer checkbox");
        String apName= Element.getText(CustomersPage.getAssPartyName);
        WebElement alertIcon = driver.findElement(By.xpath(CustomersPage.createAlertAP));
        je.executeScript("arguments[0].scrollIntoView(true);", alertIcon);
        Element.waitFor(1000);
        Element.click(CustomersPage.createAlertOnAP, "create alert on customer");
        Element.enterText(CreateAlertPage.textarea_Alert_Description, "Type Alert Description", Alert_Description);
        Element.select(CreateAlertPage.dropdown_TypeORSubType, "Select Type/Sub Type", AlertTypeOrSubType);
        Element.select(CreateAlertPage.dropdown_orgnization_unit, "Select Org Unit", AlertOrgUnit);
        Element.click(CreateAlertPage.btn_continue, "Click Continue Button");
        //Element.verifyText(CreateAlertPage.label_WorkFlow_Step_Count, "Verify Work Flow Step", "Workflow step 2 of 2");
        Element.waitFor(2000);
        Element.enterText(CreateAlertPage.input_Reporting_Sort_Code2, "Enter Reporting Sort code",ReportingSortCode);
        Element.click(CreateAlertPage.btn_Save, "Click Save");
        Element.waitFor(2000);
        Element.verifyText(CreateAlertPage.label_success, "Verify Alert creation",
                "CFG-20009 - Workflow action completed.");
        String apNameInHeader= Element.getText(CustomersPage.getHeaderDetails);
        if (apNameInHeader.contains(apName)) {
            System.out.println("Financial alert is created for the selected assosiated party.");
            Allure.step("Financial alert is not created for the selected assosiated party");
        } else {
         fail("Financial alert is not created for the selected assosiated party");
        }

    }

    @When("^Search account by account name \"([^\\\"]*)\"$")
    public void Search_account_by_account_name(String AccountName) {
        Element.click(AccountsPage.button_Clear, "Clear");
        Element.enterText(AccountsPage.input_Account_Name, "Enter Account Name", AccountName);
        Element.click(AccountsPage.button_Search, "Search");
        Element.scrolldown();
    }

    @When("^Search for the assosiated party \"([^\"]*)\",\"([^\"]*)\"$")
    public void Search_for_the_assosiated_party(String Name, String AssociatedPartyType) throws Throwable {
        Element.click(AssociatedPartiesPage.button_Clear, "Clear");
        Element.enterText(AssociatedPartiesPage.input_Associated_PartyName, "Name", Name);
        visibilityOfElement(AssociatedPartiesPage.plusbutton_SupplementaryAttributes);
        Element.click(AssociatedPartiesPage.plusbutton_SupplementaryAttributes, "Supplementary Attributes Plus");
        Element.select(AssociatedPartiesPage.dropdown_Associated_Party_Type, "Associated Party Type",
                AssociatedPartyType);
        Element.click(AssociatedPartiesPage.button_Search, "search button");
        WebDriverWait wait = new WebDriverWait(driver,(60));
        wait.until(ExpectedConditions.elementToBeClickable(AssociatedPartiesPage.table_cell_Name));

        if(Constants.MainSubject.equalsIgnoreCase(""))
        {
        Constants.MainSubject = Element.getText(AssociatedPartiesPage.table_cell_Name);
        }else
        {
        Constants.OtherCustomer = Element.getText(AssociatedPartiesPage.table_cell_Name);
        }
        System.out.println("MainSubject "+Constants.MainSubject);

    }
    @Then("^Verify whether alert is created for the selected counterparty \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void verify_whether_alert_is_created_for_the_selected_counterparty(String Alert_Description, String AlertTypeOrSubType, String AlertOrgUnit, String ReportingSortCode) throws InterruptedException {
        JavascriptExecutor je = (JavascriptExecutor) driver;
        WebElement tableresults = driver.findElement(By.xpath(CustomersPage.selectCP));
        je.executeScript("arguments[0].scrollIntoView(true);", tableresults);
        Element.click(CustomersPage.selectCounterParty, "customer checkbox");
        String cpname= Element.getText(CustomersPage.getCPName);
        Element.click(CustomersPage.createAlertOnSelectedCP, "create alert on customer");
        Element.enterText(CreateAlertPage.textarea_Alert_Description, "Type Alert Description", Alert_Description);
        Element.select(CreateAlertPage.dropdown_TypeORSubType, "Select Type/Sub Type", AlertTypeOrSubType);
        Element.select(CreateAlertPage.dropdown_orgnization_unit, "Select Org Unit", AlertOrgUnit);
        Element.click(CreateAlertPage.btn_continue, "Click Continue Button");
        Element.waitFor(2000);
        Element.enterText(CreateAlertPage.input_Reporting_Sort_Code2, "Enter Reporting Sort code",ReportingSortCode);
        Element.click(CreateAlertPage.btn_Save, "Click Save");

        Element.waitFor(2000);
        Element.verifyText(CreateAlertPage.label_success, "Verify Alert creation",
                "CFG-20009 - Workflow action completed.");
        Element.MouseOver(CustomersPage.subjectDropdown, "subjectTab");
        Element.click(CustomersPage.counterParySelect, "selectCounterParty");
        Element.waitFor(1000);
        String cpName= Element.getText(CustomersPage.getCPNameFromTable);

        if (cpName.contains(cpname)) {
            System.out.println("Financial alert is created for the selected counterparty.");
            Allure.step("Financial alert is not created for the selected counterparty");
        } else {
         fail("Financial alert is not created for the selected counterparty");
        }
    }

    @Then("^Verify whether alert is created for the selected account \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void verify_whether_alert_is_created_for_the_selected_account(String Alert_Description, String AlertTypeOrSubType, String AlertOrgUnit, String ReportingSortCode) throws InterruptedException {
        JavascriptExecutor je = (JavascriptExecutor) driver;
        WebElement tableresults = driver.findElement(By.xpath(CustomersPage.selectCP));
        je.executeScript("arguments[0].scrollIntoView(true);", tableresults);
    int totalAP= driver.findElements(CustomersPage.toalAccounts).size();
    String selectCheckBox = null;
    boolean locked = true;
    for(int i=1; i<=totalAP;i++) {
        try {
            String isLocked= CustomersPage.checkAccountLockedState.replaceAll("X", Integer.toString(i));
            locked =driver.findElement(By.xpath(isLocked)).isDisplayed();
            if(!locked) {
                selectCheckBox= CustomersPage.selectAPByCheckBoxOdd.replaceAll("X", Integer.toString(i));
                break;
            }
        } catch (NoSuchElementException e) {
                selectCheckBox= CustomersPage.selectAPByCheckBoxOdd.replaceAll("X", Integer.toString(i));
                break;
        }
    }
    By selectCheckBoxBy = By.xpath(selectCheckBox);
    Element.click(selectCheckBoxBy, "account checkbox");
    String accIDName= Element.getText(CustomersPage.getAccRefID);
    WebElement alertIcon = driver.findElement(By.xpath(CustomersPage.createAlertAccID));
    je.executeScript("arguments[0].scrollIntoView(true);", alertIcon);
    Element.waitFor(1000);
    Element.click(CustomersPage.createAlertAccIDIcon, "create alert on customer");
    Element.enterText(CreateAlertPage.textarea_Alert_Description, "Type Alert Description", Alert_Description);
    Element.select(CreateAlertPage.dropdown_TypeORSubType, "Select Type/Sub Type", AlertTypeOrSubType);
    Element.select(CreateAlertPage.dropdown_orgnization_unit, "Select Org Unit", AlertOrgUnit);
    Element.click(CreateAlertPage.btn_continue, "Click Continue Button");
    //Element.verifyText(CreateAlertPage.label_WorkFlow_Step_Count, "Verify Work Flow Step", "Workflow step 2 of 2");
    Element.waitFor(2000);
    Element.enterText(CreateAlertPage.input_Reporting_Sort_Code2, "Enter Reporting Sort code",ReportingSortCode);
    Element.click(CreateAlertPage.btn_Save, "Click Save");
    Element.waitFor(2000);
    Element.verifyText(CreateAlertPage.label_success, "Verify Alert creation",
            "CFG-20009 - Workflow action completed.");
    Element.MouseOver(CustomersPage.entityDropDown, "EntityDeopdown");
    Element.click(CustomersPage.selectAccount, "selectCounterParty");
    Element.waitFor(4000);
    String accIDLinked= Element.getText(CustomersPage.getAccIDfromTable);
    if (accIDLinked.contains(accIDName)) {
        System.out.println("Financial alert is created for the selected account ID.");
        Allure.step("Financial alert is not created for the selected account ID");
    } else {
     fail("Financial alert is not created for the selected account ID");
    }
    }

    @When("^Search for the transactions with To date$")
    public void search_for_the_transactions_with_To_date() {
        Element.click(TransactionsPage.button_Clear, "Clear");
        Element.waitFor(1000);
        Element.click(CustomersPage.selectTrxView, "selectView");
        Element.click(CustomersPage.selectTrxViewfromDrp, "selectView");
        Element.click(CustomersPage.trx_value_ToDate,"Date");
        Element.click(CustomersPage.todayButton,"todayButton");
        Element.javaScriptClick(TransactionsPage.button_Search, "Search");
        Element.waitFor(2000);
        Element.scrolldown();
    }

    @Then("^Verify whether alert is created for the selected transaction \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void verify_whether_alert_is_created_for_the_selected_transaction(String Alert_Description, String AlertTypeOrSubType, String AlertOrgUnit, String ReportingSortCode) throws InterruptedException {
        JavascriptExecutor je = (JavascriptExecutor) driver;
        WebElement tableresults = driver.findElement(By.xpath(CustomersPage.selectCP));
        je.executeScript("arguments[0].scrollIntoView(true);", tableresults);
    int totalAP= driver.findElements(CustomersPage.totalTrx).size();
    String selectCheckBox = null;
    boolean locked = true;
    for(int i=1; i<=totalAP;i++) {
        try {
            String isLocked= CustomersPage.checkTrxLockedState.replaceAll("X", Integer.toString(i));
            locked =driver.findElement(By.xpath(isLocked)).isDisplayed();
        } catch (NoSuchElementException e) {
                selectCheckBox= CustomersPage.selectAPByCheckBoxOdd.replaceAll("X", Integer.toString(i));
                break;
        }
    }
    By selectCheckBoxBy = By.xpath(selectCheckBox);
    Element.click(selectCheckBoxBy, "account checkbox");
    String tRxIDName= Element.getText(CustomersPage.getTrxRefID);
    WebElement alertIcon = driver.findElement(By.xpath(CustomersPage.createAlertTrx));
    je.executeScript("arguments[0].scrollIntoView(true);", alertIcon);
    Element.waitFor(1000);
    Element.click(CustomersPage.createAlertTrxIcon, "cre ate alert on customer");
    Element.enterText(CreateAlertPage.textarea_Alert_Description, "Type Alert Description", Alert_Description);
    Element.select(CreateAlertPage.dropdown_TypeORSubType, "Select Type/Sub Type", AlertTypeOrSubType);
    Element.select(CreateAlertPage.dropdown_orgnization_unit, "Select Org Unit", AlertOrgUnit);
    Element.click(CreateAlertPage.btn_continue, "Click Continue Button");
    //Element.verifyText(CreateAlertPage.label_WorkFlow_Step_Count, "Verify Work Flow Step", "Workflow step 2 of 2");
    Element.waitFor(2000);
    Element.enterText(CreateAlertPage.input_Reporting_Sort_Code2, "Enter Reporting Sort code",ReportingSortCode);
    Element.click(CreateAlertPage.btn_Save, "Click Save");
    Element.waitFor(2000);
    Element.verifyText(CreateAlertPage.label_success, "Verify Alert creation",
            "CFG-20009 - Workflow action completed.");
    Element.MouseOver(CustomersPage.entityDropDown, "EntityDeopdown");
    Element.click(CustomersPage.selectTrx, "selecttranscation");
    Element.waitFor(4000);
    String trxIDLinked= Element.getText(CustomersPage.getTrxIDfromTable);
    if (trxIDLinked.contains(tRxIDName)) {
        System.out.println("Financial alert is created for the selected account ID.");
        Allure.step("Financial alert is not created for the selected account ID");
    } else {
     fail("Financial alert is not created for the selected account ID");
    }
    }

    @Then("^Verify whether the downloaded report have the same column order as expected for the alert status$")
      public void columnOrderForAlertStatus() {
          String alertStatusList= "Alert Identifier,Alert Date,Alert Type,Sub Type,Orgunit,Customer Id,Customer Name,Alert Status,Last Updated,Assigned To,Assigned By,Created By,Alert Source,Original Score,Alert Score,Alert Age,Due Timestamp,Close Reason,Reporting Sort Code,Previous Status,Division,Branch Name,Account ID,Customer Sort Code,Customer Type,Type,Bureau,Original Organization Unit,Consent,Initial Consent Timestamp,Latest Consent Timestamp,Case ID,Case Status,Disclosure ID,Disclosure Status,FM Book Entity";
            String[] alertStatuslist= alertStatusList.split(",");
            List<String> UIDetailViewList = new ArrayList<>(Arrays.asList(alertStatuslist));
            Element.click(ReportBuilderPage.export_detailView, "ExportDetailView");
            Element.waitFor(20000);
            List<String> columnNames = null;
            List<String> columnNameList =new ArrayList<>();
             try (BufferedReader br = new BufferedReader(new FileReader("C:\\Users\\Administrator\\Downloads\\- Detailed View.csv"))) {
                    String line;
                    if ((line = br.readLine()) != null) {
                       columnNames = Arrays.asList(line.split(","));
                        System.out.println("Column Names: " + columnNames);
                    }
                } catch (IOException e) {
                    e.printStackTrace();
                }
             columnNameList.addAll(columnNames);
             UIDetailViewList.remove(0);
             columnNameList.remove(0);
             boolean isEqual = columnNameList.equals(UIDetailViewList);
             int i=0;
             for(String fields:UIDetailViewList) {
                 String xx=columnNameList.get(i);
                 if(!fields.equalsIgnoreCase(columnNameList.get(i))) {
                     System.out.println(fields+" "+columnNameList.get(i));
                     fail("alert status not as per the order");
                 }
                 i++;
             }
      }

  @When("^User logsout from the application$")
  public void UserLogout() {
      Element.waitFor(2000);
      Element.click(HomePage.User_Icon, "CustomerIcon");
      Element.click(HomePage.main_menu_logout, "CustomerIcon");
      driver.close();
  }
  
  @Then("^Verify whether the downloaded report have the same column order as expected for the case status$")
  public void columnOrderForCaseStatus() {	  	
      String caseStatusList= "Case ID,Case Type,Sub Type,Assigned By,Assigned To,Created By,Creation Date,Case Age,Case Reason,Last Updated,Org Unit,Case Status,Due Timestamp,Disclosure Status,Consent Timestamp,Reporting Branch code,Acknowledgment Timestamp,Previous Status,Previous Previous Status,Customer Type,Type,Bureau,Consent,Initial Consent Timestamp,Latest Consent Timestamp,Latest Close Reason,Customer Management Category";
        String[] caseStatuslist= caseStatusList.split(",");
        List<String> UIDetailViewList = new ArrayList<>(Arrays.asList(caseStatuslist));
        Element.click(ReportBuilderPage.export_detailView, "ExportDetailView");
        Element.waitFor(6000);
        List<String> columnNames = null;
        List<String> columnNameList =new ArrayList<>();
         try (BufferedReader br = new BufferedReader(new FileReader("C:\\Users\\Administrator\\Downloads\\- Detailed View.csv"))) {
                String line;
                if ((line = br.readLine()) != null) {
                   columnNames = Arrays.asList(line.split(","));
                    System.out.println("Column Names: " + columnNames);
                }
            } catch (IOException e) {
                e.printStackTrace();
            }
         columnNameList.addAll(columnNames);
         UIDetailViewList.remove(0);
         columnNameList.remove(0);
         boolean isEqual = columnNameList.equals(UIDetailViewList);
         int i=0;
         for(String fields:UIDetailViewList) {
             String xx=columnNameList.get(i);
             if(!fields.equalsIgnoreCase(columnNameList.get(i))) {
                 System.out.println(fields+" "+columnNameList.get(i));
                 fail("column order not as expected");
             }
             i++;
         }
  }

  @Then("^Verify whether created alert is displayed in consent alert dashboard$")
  public void verify_created_alert_in_consent_alert_dashboard() {
      String alertLink = AllAlertsPage.Link_ConsentAlertID.replaceAll("X", Constants.alert_ID);
      Element.waitFor(2000);
      By alertIDLink = By.xpath(alertLink);
      Element.click(alertIDLink,"AlertID displayed");
      Element.waitFor(1000);
      String alertDetails = AllAlertsPage.AlertDetails_AlertID.replaceAll("X", Constants.alert_ID);
      By alertIDDetails = By.xpath(alertLink);
      if(!Element.IsDisplayed(alertIDDetails)) {
          fail("alert details not present");
      }
      Element.click(AllAlertsPage.backToconsentAlert, "back navigation");
      Element.waitFor(1000);
  }
  
  @When("^Export the consent alert dashboard report$")
  public void export_the_consent_alert_dashboard_report() {	  
        Element.waitFor(2000);
        LocalDateTime now = LocalDateTime.now();
        DateTimeFormatter formatter = DateTimeFormatter.ofPattern("yyyy-MM-dd_HH-mm-");
        String formattedDateTime = now.format(formatter);     
        String fileName = "report_" +  formattedDateTime;
        System.out.println(fileName);
        String filePath = "C:\\Users\\Administrator\\Downloads\\"+fileName;
        Element.click(ReportBuilderPage.export_consent_report, "ExportConsentDashboard");        
        Element.waitFor(6000);
        Constants.FilePath = fileName;        
  }
  
    @Then("^Verify the details in the exported csv report$")
    public void verify_created_alert_details_in_csv_report() throws FileNotFoundException, IOException {
        String alertID = Constants.alert_ID;
        String alertID1 = "\"" + alertID + "\"";
        System.out.println(alertID1);
        String cusName = Constants.CustomerName;
        String cusName1 = "\"" + cusName + "\"";
        System.out.println(cusName1);
        String directoryPath = "C:\\Users\\Administrator\\Downloads";
        String filePrefix = Constants.FilePath;
        try {
            Path directory = Paths.get(directoryPath);
            // Define a PathMatcher for CSV files
            PathMatcher pathMatcher = FileSystems.getDefault().getPathMatcher("glob:" + filePrefix + "*.csv");
            // Use Files.walk to traverse the directory and filter CSV files
            Files.walk(directory).filter(path -> pathMatcher.matches(path.getFileName())).forEach(path -> {
                try (BufferedReader br = Files.newBufferedReader(path)) {
                    System.out.println(path);
                    // Keep track of whether each text is found
                    boolean alertIDValue = false;
                    boolean custName = false;
                    // Check if each text is present in any line of the CSV file
                    while ((alertIDValue== false) || (custName== false)) {
                        String line = br.readLine();
                        if (line == null) {
                            break;
                        }
                        if (line.contains(cusName1)) {
                            custName = true;
                        }
                        if (line.contains(alertID1)) {
                            alertIDValue = true;
                        }
                    }
                    if (alertIDValue && custName) {
                        System.out.println("Both alert id and cus name found in CSV file: " + path);
                    } else {
                        System.out.println("Both alert id and cus name not found in CSV file: " + path);
                        fail("Both alert id and cus name not found in CSV file: " + path);
                    }
                } catch (IOException e) {
                    e.printStackTrace();
                }
            });
        } catch (IOException e) {
            e.printStackTrace();
        }

    }

    @When("Store the alert ID and customer name")
    public void store_alertID_and_customer_name() {
        String heading = Element.getText(AllAlertsPage.headingText);
        String[] headerAry = heading.split(" ");
        String cusName = headerAry[headerAry.length - 1];
        String alertID = Constants.alert_ID;
        System.out.println("customer name: " + cusName);
        Constants.CustomerName = cusName;
        System.out.println("alert ID: " + alertID);

    }

    @When("^Complte the key action To Be investigated$")
    public void complte_the_key_action_ToBeInvestigated() {
        Element.click(AllAlertsPage.toBeInvestigateKeyAction, "KeyAction");
        Element.enterText(AllAlertsPage.keyActionComment, "KeyActionComment", "Test");
        Element.click(AllAlertsPage.saveAction, "saveKeyAction");
    }

    @When("^Navigate to CB transaction tab and search with \"([^\\\"]*)\"$")
    public void navigate_to_CB_transaction_and_search_with(String Currency) {
        Element.click(CustomersPage.cbTransactionTab, "cbTab");
        Element.waitFor(2000);
        if (Element.IsDisplayed(CustomersPage.searchCBcollapsed)) {
            Element.click(CustomersPage.searchCBcollapsed, "CB transaction search expand");
        }
        Element.waitFor(3000);
        Element.click(CustomersPage.button_Clear, "clear search");
        Element.waitFor(1000);
        if (Element.IsDisplayed(CustomersPage.coreAttributeCollapsed)) {
            Element.click(CustomersPage.coreAttributeCollapsed, "core Attributes plusbutton");
        }
        Element.click(CustomersPage.originToDate, "cbTab");
        Element.click(CustomersPage.todayButton, "cbTab");
        if (Element.IsDisplayed(CustomersPage.supplementaryAttributeCollapsed)) {
            Element.click(CustomersPage.supplementaryAttributeCollapsed, "supplmentary Attributes plusbutton");
        }
        Element.scrolldown();
        Element.select(CustomersPage.currencyDropdown, "currency origin", Currency);
        Element.click(CustomersPage.button_search, "search button");

    }

    @When("^Navigate to account details$")
    public void Navigate_to_account_details() {
        Element.waitFor(2000);
        Element.click(CustomersPage.selectFirstAccount, "select account");
    }

    @Then("^Verify no error message is diplayed for the search action$")
    public void verify_no_error_message_is_diplayed() {
        Element.waitFor(4000);
        if (Element.IsDisplayed(CustomersPage.CBsearchErrorMessage)) {
            fail("Error message displyaed for the CB search");
        }
    }

    @When("^Navigate to counterparty details$")
    public void Navigate_to_counterparty_details() {
        Element.waitFor(2000);
        Element.click(CustomersPage.selectFirstCP, "select CP");
    }

    @When("^Assign the alert to the \"([^\\\"]*)\", \"([^\\\"]*)\", with \"([^\\\"]*)\" not present in the dropdown$")
    public void AssignAlertToTheGroup(String Group, String User, String NonGroup) {
        Element.waitFor(2000);
        Element.click(CustomersPage.AssignTask, "Assing Task");
        Element.enterText(CustomersPage.EnterAssignComment, "Enter comments", "test");
        Element.click(CustomersPage.saveComment, "save comments");
        List<WebElement> getGroupIdElem = driver.findElements(By.xpath(CustomersPage.getGroupIds));
        List<String> groupIdNames =new ArrayList<String>();
        for(WebElement element:getGroupIdElem) {
            groupIdNames.add(element.getText());
        }
        if(groupIdNames.contains(NonGroup)) {
            fail(NonGroup+" present in the group id dropdown");
        }
        Element.select(CustomersPage.selectGroupId, "SelectGroupID", Group);
        Element.click(CustomersPage.searchAssignGroup, "Search Group");
        String user =CustomersPage.selectUserToAssign.replaceAll("X", User);
        By selectUser= By.xpath(user);
        Element.click(selectUser, "Select User");
    }

    @Then("^Verify whether alert is assigned to the \"([^\\\"]*)\"$")
    public void verify_alert_is_assigned_to_the_UserRole(String User) {
        Element.waitFor(2000);
        if (Element.IsDisplayed(CustomersPage.expandPeopleAndDates)) {
            Element.click(CustomersPage.expandPeopleAndDates, "People and Date");
        }
        String assignedTo=Element.getText(CustomersPage.getAssignedToDtls);
        if(assignedTo.equalsIgnoreCase(User)) {
            System.out.println("successfully assigned to the user: "+User);
        }else {
            fail("Unable to assign alert to the: "+User);
        }
    }

    @When("^Searh for the alert with Alert ID$")
    public void search_Alert_with_alertID() {
        Element.click(AllAlertsPage.btn_Clear, "Clear");
        Element.waitFor(3000);
        Element.enterText(AllAlertsPage.input_Alert_ID, "Alert ID", Constants.alert_ID);
        Element.waitFor(3000);
        Element.click(AllAlertsPage.btn_Search, "Search");
        Element.waitForProcessingPopup();
    }

    @Then("^Verify whether alert is assigned to the \"([^\\\"]*)\" in matching alerts$")
    public void verify_UserRole_InMatahcingAlert(String User) {
        Element.waitFor(2000);
        String assignedTo=Element.getText(CustomersPage.getAssignedtoDtlsInTable);
        if(assignedTo.equalsIgnoreCase(User)) {
            System.out.println("successfully assigned to the user: "+User);
        }else {
            fail("Unable to assign alert to the: "+User);
        }
    }

    @When("^Assign the case to the \"([^\\\"]*)\", \"([^\\\"]*)\", with \"([^\\\"]*)\" not present in the dropdown$")
    public void AssignCaseToTheGroup(String Group, String User, String NonGroup) {
        Element.waitFor(2000);
        Element.click(CustomersPage.AssignTask, "Assing Task");
        List<WebElement> getGroupIdElem = driver.findElements(By.xpath(CustomersPage.getGroupIds));
        List<String> groupIdNames =new ArrayList<String>();
        for(WebElement element:getGroupIdElem) {
            groupIdNames.add(element.getText());
        }
        if(groupIdNames.contains(NonGroup)) {
            fail(NonGroup+" present in the group id dropdown");
        }
        Element.select(CustomersPage.selectGroupId, "SelectGroupID", Group);
        Element.click(CustomersPage.searchAssignGroup, "Search Group");
        String user =CustomersPage.selectUserToAssign.replaceAll("X", User);
        By selectUser= By.xpath(user);
        Element.click(selectUser, "Select User");
        Element.enterText(CustomersPage.EnterAssignComment, "Enter comments", "test");
        Element.click(CustomersPage.saveComment, "save comments");
    }

    @Then("^Verify whether case is assigned to the \"([^\\\"]*)\"$")
    public void verify_case_is_assigned_to_the_UserRole(String User) {
        Element.waitFor(2000);
        if (Element.IsDisplayed(CustomersPage.expandCaseManagement)) {
            Element.click(CustomersPage.expandCaseManagement, "Case management");
        }
        String assignedTo=Element.getText(CustomersPage.getAssignedToDtls);
        if(assignedTo.equalsIgnoreCase(User)) {
            System.out.println("successfully assigned to the user: "+User);
        }else {
            fail("Unable to assign alert to the: "+User);
        }
    }

    @When("^Search for the case with Case ID$")
    public void Search_case_with_CaseID() {
        Element.waitFor(2000);
        Element.click(AllCasesPage.Clear_btn, "Clear ");
        Element.waitFor(2000);
        System.out.println(Constants.getCase_ID());
        Element.enterText(AllCasesPage.input_Case_ID, "Case ID", Constants.getCase_ID());
        Element.click(AllCasesPage.Serach_btn, "Search");
    }

    @Then("^Verify whether case is assigned to the \"([^\\\"]*)\" in matching cases$")
    public void verify_case_is_assigned_to_the_UserRole_InMatahcingCases(String User) {
        verify_UserRole_InMatahcingAlert(User);
    }

    @When("^CreatePersonalAssociatedParty \"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\"$")
    public void CreatePersonalAssociatedParty(String AssociatedPartyFirstName, String AssociatedPartyLastName,
            String AssociatedPartyCategory, String AssociatedPartyOccupation) {
            Element.click(AssociatedPartiesPage.imgbutton_CreateAssociatedParty, "Create Associated Party");
            Element.javaScriptClick(AssociatedPartiesPage.option_PersonalAssociatedParty,
                    "Create Personal Associated Party");
            Element.enterText(AssociatedPartiesPage.input_FirstName, "Associated Party FirstName",
                    AssociatedPartyFirstName);
            Element.enterText(AssociatedPartiesPage.input_LastName, "Associated Party LastName",
                    AssociatedPartyLastName);
            Element.select(AssociatedPartiesPage.dropdown_category, "Associated Party category",
                    AssociatedPartyCategory);
            Element.enterText(AssociatedPartiesPage.input_AssociatedPartyOccupation, "Associated Party Occupation",
                    AssociatedPartyOccupation);
            Random random = new Random();

            int AssociatedPartyTaxNumber = 100000 + random.nextInt(900000);

            Element.enterText(AssociatedPartiesPage.input_AssociatedParty_TaxNumber, "Associated Party TAX number",
                    Integer.toString(AssociatedPartyTaxNumber));
            Constants.TaxNo = Integer.toString(AssociatedPartyTaxNumber);
            System.out.println(AssociatedPartyTaxNumber);
            Element.click(AssociatedPartiesPage.button_Save, "Save button");
            Element.waitForProcessingPopup();
    }

    @When("^Select the alert from the search results$")
    public void selectAlertFromResult(){
        Element.waitFor(4000);
        JavascriptExecutor je = (JavascriptExecutor) driver;
        WebElement tableresults = driver.findElement(By.xpath(CustomersPage.moveAlertID));
        je.executeScript("arguments[0].scrollIntoView(true);", tableresults);
        Element.click(CustomersPage.selectAlertID, "select AlertID");
    }

    @When("^Add assosiated party to the alert$")
    public void addAssosiatedParyToTheAlert() {
        Element.MouseOver(CustomersPage.subjectDropDown, "Subject dropdown");
        Element.click(CustomersPage.OtherAssosiatedParty, "Other Assosiated Party");
        Element.click(CustomersPage.linkAssosiatedParty, "Other Assosiated Party");
        Element.waitFor(2000);
        Element.click(AllCasesPage.Clear_btn, "Clear ");
        Element.waitFor(2000);
        Element.enterText(CustomersPage.searchByTaxNumber, "TaxNumber", Constants.TaxNo);
        Element.click(AllCasesPage.Serach_btn, "Search");
        Element.waitFor(2000);
        Element.click(CustomersPage.linkAP, "Link AP");
    }

    @When("^Assign the related alerts to the \"([^\\\"]*)\", \"([^\\\"]*)\", with \"([^\\\"]*)\" not present in the dropdown$")
    public void AssignRelatedAlertsToTheGroup(String Group, String User, String NonGroup) {
        Element.waitFor(2000);
        Element.click(CustomersPage.entityDropdown, "Entity Dropdown");
        Element.click(CustomersPage.relatedAlerts, "Related Alerts");
        Element.click(CustomersPage.selectAllAlert, "Select All alerts");
        Element.click(CustomersPage.assignButton, "Assign Button");
        Element.waitFor(2000);
        List<WebElement> getGroupIdElem = driver.findElements(By.xpath(CustomersPage.getGroupIds));
        List<String> groupIdNames =new ArrayList<String>();
        for(WebElement element:getGroupIdElem) {
            groupIdNames.add(element.getText());
        }
        if(groupIdNames.contains(NonGroup)) {
            fail(NonGroup+" present in the group id dropdown");
        }
        Element.select(CustomersPage.selectGroupId, "SelectGroupID", Group);
        Element.click(CustomersPage.searchAssignGroup, "Search Group");
        String user =CustomersPage.selectUserToAssign.replaceAll("X", User);
        By selectUser= By.xpath(user);
        Element.click(selectUser, "Select User");
        Element.enterText(CustomersPage.EnterAssignComment, "Enter comments", "test");
        Element.click(CustomersPage.saveComment, "save comments");
    }

    @Then("^Verify whether related alerts are assigned to the \"([^\\\"]*)\" in matching cases$")
    public void verify_related_alerts_are_assigned_to_the_UserRole_InMatahcingCases(String User) {
        verify_UserRole_InMatahcingAlert(User);
    }

    @Then("^Verify whether assign action is not present for the alert$")
    public void assign_action_not_present_for_the_alert() {
        if (Element.IsDisplayed(CustomersPage.AssignTask)) {
            fail("Assign action is present for the alert");
        }
        if (Element.IsDisplayed(CustomersPage.assignSearchAlert)) {
            fail("Assign action is present for the alert");
        }
        Allure.step("assign action is not present for the alert");
    }

    @When("^Select the matching alerts and assign the alert to the \"([^\\\"]*)\", \"([^\\\"]*)\", with \"([^\\\"]*)\" not present in the dropdown$")
    public void AssignMatchingAlertToTheGroup(String Group, String User, String NonGroup) {
        Element.waitFor(2000);
        JavascriptExecutor je = (JavascriptExecutor) driver;
        WebElement matchingResults = driver.findElement(By.xpath(CustomersPage.scrollToMatchingAlert));
        je.executeScript("arguments[0].scrollIntoView(true);", matchingResults);
        Element.click(CustomersPage.selectMatchingAlert, "select matching alert");
        Element.click(CustomersPage.AssignTask, "Assing Task");

        List<WebElement> getGroupIdElem = driver.findElements(By.xpath(CustomersPage.getGroupIds));
        List<String> groupIdNames =new ArrayList<String>();
        for(WebElement element:getGroupIdElem) {
            groupIdNames.add(element.getText());
        }
        if(groupIdNames.contains(NonGroup)) {
            fail(NonGroup+" present in the group id dropdown");
        }
        Element.select(CustomersPage.selectGroupId, "SelectGroupID", Group);
        Element.click(CustomersPage.searchAssignGroup, "Search Group");
        String user =CustomersPage.selectUserToAssign.replaceAll("X", User);
        By selectUser= By.xpath(user);
        Element.click(selectUser, "Select User");
        Element.enterText(CustomersPage.EnterAssignComment, "Enter comments", "test");
        Element.click(CustomersPage.saveComment, "save comments");
    }

   @When("^Verify the search results of the case with Case ID, Sub type and Customer name \"([^\\\"]*)\", \"([^\\\"]*)\"$")
   public void Search_case_with_CaseID_SubType_CustomerName(String Type, String CustomerName) {
        Element.waitFor(2000);
        Element.click(AllCasesPage.Clear_btn, "Clear ");
        Element.waitFor(2000);
        System.out.println(Constants.getCase_ID());
        Element.enterText(AllCasesPage.input_Case_ID, "Case ID", Constants.getCase_ID());
        if (Element.IsDisplayed(AllCasesPage.expand_Supplementarty_Link)) {
            Element.click(AllCasesPage.expand_Supplementarty_Link, "Link to expand");
        }
        Element.select(AllCasesPage.dropdown_Type_Sub_Type, "CustomerType", Type);
        Element.click(AllCasesPage.Serach_btn, "Search");
        Element.waitFor(2000);
        if (Element.IsDisplayed(CustomersPage.counterPartyErrorText)) {
               fail("Error message displayed for the case search");
        }
        if (!Element.IsDisplayed(AllCasesPage.caseSearchResults)) {
               fail("No results displayed for case search");
        }
        Element.click(AllCasesPage.Clear_btn, "Clear ");
        if (Element.IsDisplayed(AllCasesPage.expand_LinkedTo_Link)) {
            Element.click(AllCasesPage.expand_LinkedTo_Link, "Link to expand");
        }
        Element.enterText(AllCasesPage.input_Customer_Name, "Enter customer name", CustomerName);
        Element.click(AllCasesPage.Serach_btn, "Search");
        Element.waitFor(2000);
        if (Element.IsDisplayed(CustomersPage.counterPartyErrorText)) {
               fail("Error message displayed for the case search");
        }
        if (!Element.IsDisplayed(AllCasesPage.caseSearchResults)) {
               fail("No results displayed for case search");
        }
    }
   
   @When("^Search customer with \"([^\"]*)\",\"([^\"]*)\" and risk attributes$")
    public void searchCustomer(String CustomerID, String CustomerType) throws Throwable {
        Element.click(CustomersPage.button_Clear, "Clear");
        Element.enterText(CustomersPage.input_Customer_ID, "Customer Id", CustomerID);
        if (Element.IsDisplayed(CustomersPage.plusbutton_Supplementary_Attributes)) {
            Element.click(CustomersPage.plusbutton_Supplementary_Attributes, "SUPPLEMENTARY ATTRIBUTES plus button");
        }
        Element.select(CustomersPage.dropdown_CUSTOMER_TYPE, "CustomerType", CustomerType);
        Element.click(CustomersPage.button_search, "Search");
        WebDriverWait wait =new WebDriverWait(driver,(60));
        wait.until(ExpectedConditions.elementToBeClickable(CustomersPage.tablecell_CutomerName));
        Element.IsDisplayed(CustomersPage.tablecell_CutomerName);
        Element.click(CustomersPage.button_Clear, "Clear");
        Element.enterText(CustomersPage.input_Customer_ID, "Customer Id", CustomerID);
        if (Element.IsDisplayed(AllCasesPage.cddKycRiskAttributesExpand)) {
            Element.click(AllCasesPage.cddKycRiskAttributesExpand, "CDD Key Risk attributes plus button");
        }
        Element.select(CustomersPage.pepFlag, "PEP Flag", "Yes");
        Element.select(CustomersPage.sanctionedFlag, "Sanctioned Flag", "Yes");
        Element.click(CustomersPage.button_search, "Search");
        if (Element.IsDisplayed(CustomersPage.errorText)) {
               fail("Error message displayed for the customer search");
        }
    }
   
   @When("^Search for Counterparty with \"([^\\\"]*)\", \"([^\\\"]*)\"$")
    public void SearchByCounterpartyID(String ID, String OrgUnit) {
        Element.click(CustomersPage.button_Clear, "Clear");
        if (ID.equals("")) {
            Element.enterText(CounterPartiesPage.input_Counterparty_ID, "Counterparty ID", Constants.OriginatorId);

        } else {
            Element.enterText(CounterPartiesPage.input_Counterparty_ID, "Counterparty ID", ID);
        }
        if (Element.IsDisplayed(AllCasesPage.expand_supplementarty)) {
            Element.click(AllCasesPage.expand_supplementarty, "expand supplementarty plus button");
        }
        Element.select(AllCasesPage.select_org_unit, "Select ORg Unit", OrgUnit);
        Element.click(CustomersPage.button_search, "Search");
        Element.waitForProcessingPopup();
        if (Element.IsDisplayed(CustomersPage.errorText)) {
               fail("Error message displayed for the counterparty search");
        }
    }
   
   @When("^Search for the assosiated party with \"([^\"]*)\",\"([^\"]*)\" and risk attributes$")
    public void Search_for_the_assosiated_party_with_risk_attributes(String Name, String AssociatedPartyType) throws Throwable {
        Element.click(AssociatedPartiesPage.button_Clear, "Clear");
        Element.enterText(AssociatedPartiesPage.input_Associated_PartyName, "Name", Name);
        visibilityOfElement(AssociatedPartiesPage.plusbutton_SupplementaryAttributes);
        Element.click(AssociatedPartiesPage.plusbutton_SupplementaryAttributes, "Supplementary Attributes Plus");
        Element.select(AssociatedPartiesPage.dropdown_Associated_Party_Type, "Associated Party Type",
                AssociatedPartyType);

        if (Element.IsDisplayed(AllCasesPage.cddKycRiskAttributesExpand)) {
            Element.click(AllCasesPage.cddKycRiskAttributesExpand, "CDD Key Risk attributes plus button");
        }
        Element.select(CustomersPage.pepFlag, "PEP Flag", "Yes");
        Element.select(CustomersPage.sanctionedFlag, "Sanctioned Flag", "Yes");
        Element.click(AssociatedPartiesPage.button_Search, "search button");
        Element.waitFor(2000);
        if (Element.IsDisplayed(CustomersPage.errorText)) {
               fail("Error message displayed for the customer search");
        }
    }
   
   
    @When("^Search for the case with Case ID \"([^\\\"]*)\"$")
    public void Search_case_with_CaseID_FromJson(String FolderName) {
        String caseID = null;
        try {
            String filePath=getTestDataJsonPath(FolderName);
            // Read JSON file into JsonNode
            JsonNode jsonNode = readJsonFile(filePath);
            // Access data
            caseID = jsonNode.get("CaseID").asText();
            System.out.println("caseID: " + caseID);
        } catch (IOException e) {
            e.printStackTrace();
        }
        Element.waitFor(2000);
        Element.click(AllCasesPage.Clear_btn, "Clear ");
        Element.waitFor(2000);
        System.out.println(Constants.getCase_ID());
        Element.enterText(AllCasesPage.input_Case_ID, "Case ID", caseID);
        Constants.case_ID=caseID;
        Element.click(AllCasesPage.Serach_btn, "Search");
    }

    @When("^Select the case id from search results$")
    public void selectCaseIDfromResutls() {
        Element.waitFor(3000);
        Element.click(AllCasesPage.select_CaseID, "Case ID link");
        Element.waitFor(2000);

    }

    @When("^Searh for the alert with Alert ID \"([^\\\"]*)\"$")
    public void search_Alert_with_alertID(String FolderName) throws IOException {
        String filePath=getTestDataJsonPath(FolderName);
        JsonNode jsonNode = readJsonFile(filePath);
        String alertID = jsonNode.get("AlertID").asText();
        Element.click(AllAlertsPage.btn_Clear, "Clear");
        Element.waitFor(3000);
        Element.enterText(AllAlertsPage.input_Alert_ID, "Alert ID", alertID);
        Element.waitFor(3000);
        Element.click(AllAlertsPage.btn_Search, "Search");
        Element.waitForProcessingPopup();
    }

    @When("^LinkCustomersToNewCaseFromCustomerDetails \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void LinkCustomersToNewCaseFromCustomerDetails(String SuccessMessage,String CASE_NAME, String CASE_DESCRIPTION,
            String ORGANIZATION_UNIT, String TypeSubType) throws InterruptedException {
        Element.click(CreateCasePage.img_CreateCase_icon, "CreateCase");
        Element.waitFor(2000);
        CreateCasePageComponents createCasePageComponents=new CreateCasePageComponents();
        createCasePageComponents.VerifyMandatoryFieldsAndCreateCase(CASE_NAME,CASE_DESCRIPTION,ORGANIZATION_UNIT,TypeSubType,SuccessMessage);
//		Element.verifyText(AllCasesPage.label_Success_Message, "Work Flow Action Completed Text", SuccessMessage);

    }

    @When("^Navigate to unlocked customer details page from customer search results$")
    public void Navigate_to_unlocked_customer_details_page_from_customer_search_results() throws Throwable {
        Element.waitFor(1000);
        boolean unlocked=false;
        int i=1;
        selectCustomer(i);
        Element.waitFor(1000);
        unlocked=Element.IsDisplayed(CustomersPage.lockedCustomerMsg);
        while(unlocked==true) {
            Element.click(AllAlertsPage.BTN_BackLink, "Back");
            Element.waitFor(2000);
            selectCustomer(i);
            unlocked=Element.IsDisplayed(CustomersPage.lockedCustomerMsg);
            i++;
        }
    }

    public void selectCustomer(Integer i) {
        JavascriptExecutor je = (JavascriptExecutor) driver;
        String moveToCustomer=CustomersPage.moveToCustomerDetails.replaceAll("X", Integer.toString(i));
        WebElement tableresults = driver.findElement(By.xpath(moveToCustomer));
        je.executeScript("arguments[0].scrollIntoView(true);", tableresults);
        String selectCustomer=CustomersPage.selectCustomerFromTableToDtls.replaceAll("X", Integer.toString(i));
        By selectCustomerName= By.xpath(selectCustomer);
        Element.click(selectCustomerName,"Select Customer");
    }

    @Then("^AddNoteToCustomerDetailsAndVerify$")
    public void AddNoteToCustomerDetailsAndVerify() {
        Element.javaScriptClick(CustomersPage.contentTabSelect, "contentTab");
        Element.click(CustomersPage.notesTabSelect, "NotesTabSelect");
        Element.click(CustomersPage.addNewNote, "Add Note");
        long currTime = System.currentTimeMillis();
        Element.enterText(AllCasesPage.textarea_Comment_Text, "notes", "Test" + " " + currTime);
        Element.click(AllCasesPage.btn_addNote_Save_button, "Save Button");
        Element.scrolldown();
        Element.verifyText(CustomersPage.label_first_row_Note, "Verify Added Note", "Test" + " " + currTime);
    }

    @Then("^LinkCustomerToCustomer \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void LinkCustomerToCustomer(String CustomerID, String CustomerCategory,String SuccessMessage) throws InterruptedException {
        Element.javaScriptClick(CustomersPage.subjectTab, "subjectTab");
        Element.click(CustomersPage.customerTab, "customerTab");
        Element.click(CustomersPage.linkAnotheCustomer, "linkAnotheCustomer");
        Element.click(CustomersPage.button_Clear, "Clear");
        Element.enterText(CustomersPage.input_Customer_ID, "Customer Id", CustomerID);
        Element.select(CustomersPage.selectCategory, "Customer Category", CustomerCategory);
        Element.click(CustomersPage.button_search, "Search");
        Element.click(CustomersPage.selectCutomer, "select Cutomer");
        Element.waitFor(2000);
        Element.verifyText(AllCasesPage.label_Success_Message, "Work Flow Action Completed Text", SuccessMessage);
    }

    @When("^NavigateToCustomerSummaryTab$")
    public void NavigateToCustomerSummaryTab() {
        Element.waitFor(2000);
        Element.click(CustomersPage.summaryTab, "Summary Tab");
    }

    @When("^CreateAlertFromCustomer \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void CreateAlertFromCustomer(String Alert_Description, String AlertTypeOrSubType, String AlertOrgUnit,
            String ReportingSortCode, String E2E, String Category, String Alert_Reason, String Reported_By,
            String Alert_Type, String Sub_Category, String Due_Date, String Bureau, String consent) throws InterruptedException {
        Element.scrolldown();
        Element.waitFor(2000);
        Element.click(CustomersPage.alertTab, "AlertTab");
        Element.javaScriptClick(CustomersPage.createAlertOnCustomer, "CreateNewAlert");
        CreateAlertPageComponents.CreateAlertAndVerify(Alert_Description,AlertTypeOrSubType,  AlertOrgUnit,
                 ReportingSortCode,  E2E,  Category,  Alert_Reason,  Reported_By,
                 Alert_Type,  Sub_Category,  Due_Date,  Bureau,  consent);

    }

    @When("^CreateNewAlertFromCustomerMainAction \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void CreateNewAlertFromCustomerMainAction(String Alert_Description, String AlertTypeOrSubType, String AlertOrgUnit,
            String ReportingSortCode, String E2E, String Category, String Alert_Reason, String Reported_By,
            String Alert_Type, String Sub_Category, String Due_Date, String Bureau, String consent) throws InterruptedException {
        Element.scrolldown();
        Element.javaScriptClick(CustomersPage.customerMainAction, "Main Action");
        Element.javaScriptClick(CustomersPage.createNewAlertFromMain, "Create NewAlert FromMain");
        CreateAlertPageComponents.CreateAlertAndVerify(Alert_Description,AlertTypeOrSubType,  AlertOrgUnit,
                 ReportingSortCode,  E2E,  Category,  Alert_Reason,  Reported_By,
                 Alert_Type,  Sub_Category,  Due_Date,  Bureau,  consent);

    }

    @When("^SelectCustomerCheckbox$")
    public void selectCustomerCheckbox() {
        Element.waitFor(3000);
        Element.waitForProcessingPopup();
        Element.scrolldown();
        Element.javaScriptClick(CustomersPage.selectCheckBox,"Select Customer");
    }

    @When("^CreateNewAlertFromCustomerMatchResults \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void CreateNewAlertFromCustomerMatchResults(String Alert_Description, String AlertTypeOrSubType, String AlertOrgUnit,
            String ReportingSortCode, String E2E, String Category, String Alert_Reason, String Reported_By,
            String Alert_Type, String Sub_Category, String Due_Date, String Bureau, String consent) throws InterruptedException {
        Element.scrolldown();
        Element.waitFor(1000);
        Element.javaScriptClick(CustomersPage.createNewAlertFromSelectedCus, "Create NewAlert From Selected Customer");
        Element.waitFor(1000);
        CreateAlertPageComponents.CreateAlertAndVerify(Alert_Description,AlertTypeOrSubType,  AlertOrgUnit,
                 ReportingSortCode,  E2E,  Category,  Alert_Reason,  Reported_By,
                 Alert_Type,  Sub_Category,  Due_Date,  Bureau,  consent);

    }

    @When("^CreateCaseFromCustomer \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void CreateCaseFromCustomer(String CASE_NAME, String CASE_DESCRIPTION,
            String ORGANIZATION_UNIT, String TypeSubType, String SuccessMessage) throws InterruptedException {
        Element.scrolldown();
        Element.javaScriptClick(CustomersPage.caseTabCustomer, "Case Tab");
        Element.javaScriptClick(CustomersPage.createCaseOnCus, "createNewCase");
        CreateCasePageComponents createCasePageComponents=new CreateCasePageComponents();
        createCasePageComponents.VerifyMandatoryFieldsAndCreateCase(CASE_NAME,CASE_DESCRIPTION,ORGANIZATION_UNIT,TypeSubType,SuccessMessage);
    }

    @When("^CreateNewCaseFromCustomerMainAction \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void CreateNewCaseFromCustomerMainAction(String CASE_NAME, String CASE_DESCRIPTION,
            String ORGANIZATION_UNIT, String TypeSubType, String SuccessMessage) throws InterruptedException {
        Element.waitFor(1000);
        Element.javaScriptClick(CustomersPage.customerMainAction, "Main Action");
        Element.waitFor(1000);
        Element.javaScriptClick(CustomersPage.createNewCaseFromMain, "Create New Case FromMain");
        CreateCasePageComponents createCasePageComponents=new CreateCasePageComponents();
        createCasePageComponents.VerifyMandatoryFieldsAndCreateCase(CASE_NAME,CASE_DESCRIPTION,ORGANIZATION_UNIT,TypeSubType,SuccessMessage);
    }

    @When("^CreateNewCaseFromCustomerMatchResults \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void CreateNewCaseFromCustomerMatchResults(String CASE_NAME, String CASE_DESCRIPTION,
            String ORGANIZATION_UNIT, String TypeSubType, String SuccessMessage) throws InterruptedException {
        Element.scrolldown();
        Element.waitFor(1000);
        Element.javaScriptClick(CustomersPage.createNewCaseFromSelectedCus, "Create New Case From Selected Customer");
        Element.waitFor(1000);
        CreateCasePageComponents createCasePageComponents=new CreateCasePageComponents();
        createCasePageComponents.VerifyMandatoryFieldsAndCreateCase(CASE_NAME,CASE_DESCRIPTION,ORGANIZATION_UNIT,TypeSubType,SuccessMessage);
    }

    @When("^ClickAssignToMeFromSearchResults$")
    public void ClickAssignToMeFromSearchResults() {
        Element.scrolldown();
        Element.waitFor(1000);
        Element.click(CustomersPage.assignToMeLink, "AssignToMe");
    }

    @Then("^Verify whether the downloaded report have the same column order as expected for the case as data source$")
      public void columnOrderForCaseStatusNew() {
          String caseStatusList= "Case ID,Case Type,Sub Type,Creation Date,Case Reason,Case Status,Case Risk,Case Priority,Assigned By,Assigned To,Created By,Org Unit,Last Updated,Case Age,Status Timestamp,Due Timestamp,Latest Close Reason,Previous Status,Previous Previous Status,Pending Days,Current Time in Pending,Wake Up Date,Division,Customer Type,Type,Bureau,HRCM Pending Reason,Category,Consent,Initial Consent Timestamp,Latest Consent Timestamp,Customer Management Category,Latest Decision,Decision Changed?,Latest Pending Reason";
            String[] caseStatuslist= caseStatusList.split(",");
            List<String> UIDetailViewList = new ArrayList<>(Arrays.asList(caseStatuslist));
            Element.click(ReportBuilderPage.export_detailView, "ExportDetailView");
            Element.waitFor(6000);
            List<String> columnNames = null;
            List<String> columnNameList =new ArrayList<>();
             try (BufferedReader br = new BufferedReader(new FileReader("C:\\Users\\Administrator\\Downloads\\- Detailed View.csv"))) {
                    String line;
                    if ((line = br.readLine()) != null) {
                       columnNames = Arrays.asList(line.split(","));
                        System.out.println("Column Names: " + columnNames);
                    }
                } catch (IOException e) {
                    e.printStackTrace();
                }
             columnNameList.addAll(columnNames);
             UIDetailViewList.remove(0);
             columnNameList.remove(0);
             boolean isEqual = columnNameList.equals(UIDetailViewList);
             int i=0;
             for(String fields:UIDetailViewList) {
                 String xx=columnNameList.get(i);
                 if(!fields.equalsIgnoreCase(columnNameList.get(i))) {
                     System.out.println(fields+" "+columnNameList.get(i));
                     fail("column order not as expected");
                 }
                 i++;
             }
      }

    @Then("^Verify no error message is diplayed in tweleve months dashboard$")
    public void verify_no_error_message_is_diplayed_In12Months_dashbaord() {
        Element.waitFor(4000);
        if (Element.IsDisplayed(CustomersPage.errorText)) {
            fail("Error message displyaed tweleve months dashboard");
        }
    }


}
