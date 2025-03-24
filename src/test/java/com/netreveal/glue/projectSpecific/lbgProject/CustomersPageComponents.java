package com.netreveal.glue.projectSpecific.lbgProject;

import static org.junit.Assert.assertEquals;
import static org.junit.Assert.assertFalse;
import static org.junit.Assert.assertTrue;
import static org.junit.Assert.fail;

import java.io.BufferedReader;
import java.io.FileNotFoundException;
import java.io.FileReader;
import java.io.IOException;
import java.nio.file.FileSystems;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.PathMatcher;
import java.nio.file.Paths;
import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Calendar;
import java.util.Date;
import java.util.GregorianCalendar;
import java.util.List;
import java.util.Random;
import java.util.concurrent.TimeUnit;

import com.netreveal.glue.projectSpecific.lbgProject.commonFunctions.Common;
import com.netreveal.pages.projectSpecific.lbgProject.*;
import com.netreveal.glue.projectSpecific.lbgProject.reusable.*;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;
import io.qameta.allure.Allure;
import org.openqa.selenium.By;
import org.openqa.selenium.JavascriptExecutor;
import org.openqa.selenium.NoSuchElementException;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.ui.ExpectedConditions;
import org.openqa.selenium.support.ui.WebDriverWait;
import junit.framework.Assert;
import com.fasterxml.jackson.databind.JsonNode;

public class CustomersPageComponents extends Common {

    @When("^SearchCustomerByCustomerID \"([^\\\"]*)\"$")
    public void searchCustomerByCustomerID(String CustomerID) {
        Element.click(CustomersPage.buttonClear, "Clear");
        Element.enterText(CustomersPage.inputCustomerId, "Customer Id", CustomerID);
        Element.click(CustomersPage.buttonSearch, "Search");
        Element.waitForProcessingPopup();
        // Element.hitEnterButton(CustomersPage.input_Customer_ID);
        verifySerachResultsInTable(CustomersPage.tableCellCustomerId, CustomerID, "Customer ID");
    }

    @When("^SearchCustomerByCustomerName \"([^\\\"]*)\"$")
    public void searchCustomerByCustomerName(String customerName) throws InterruptedException {
        Element.click(CustomersPage.buttonClear, "Clear");
        Element.enterText(CustomersPage.input_Customer_Name, "Customer Name", customerName);
        Element.click(CustomersPage.buttonSearch, "Search");
        /*
         * while (Element.IsDisplayed(AllAlertsPage.popup_processing)) {
         * Element.waitFor(5000);}
         * //VerifySerachResultsInTable(CustomersPage.tablecell_CutomerName,
         * customerName, "CUSTOMER NAME");
         */
    }

    @When("^SearchCustomerByTaxNumber \"([^\\\"]*)\"$")
    public void searchCustomerByTaxNumber(String TaxNumber) throws InterruptedException {
        Element.click(CustomersPage.buttonClear, "Clear");
        Element.enterText(CustomersPage.input_Tax_Number, "Tax Number", TaxNumber);
        Element.click(CustomersPage.buttonSearch, "Search");
        while (Element.isDisplayed(AllAlertsPage.popupProcessing)) {
            Element.waitFor(1000);
        }
        verifySerachResultsInTable(CustomersPage.tablecell_TaxNumber, TaxNumber, "Tax Number");
    }

    @When("^SearchCustomerByNationality \"([^\\\"]*)\"$")
    public void searchCustomerByNationality(String CustomerNationality) throws InterruptedException {
        Element.click(CustomersPage.buttonClear, "Clear");
        Element.enterText(CustomersPage.inputCustomerId, "Customer ID", "%E%");
        if (Element.isDisplayed(CustomersPage.plusbutton_Supplementary_Attributes)) {
            Element.click(CustomersPage.plusbutton_Supplementary_Attributes, "Supplementary Attributes plusbutton");
        }
        Element.enterText(CustomersPage.input_NATIONALITIY, "Nationality", "%" + CustomerNationality + "%");
        Element.click(CustomersPage.buttonSearch, "Search");
        verifySerachResultsInTable(CustomersPage.tablecell_Nationality_1, CustomerNationality, "Nationality");
    }

    @When("^SearchCustomerByDateOfBirth \"([^\\\"]*)\"$")
    public void searchCustomerByDateOfBirth(String CustomerDOB) throws InterruptedException {
        Element.click(CustomersPage.buttonClear, "Clear");
        Element.enterText(CustomersPage.inputCustomerId, "Customer ID", "%E%");
        if (Element.isDisplayed(CustomersPage.plusbutton_Supplementary_Attributes)) {
            Element.click(CustomersPage.plusbutton_Supplementary_Attributes, "Supplementary Attributes plusbutton");
        }
        Element.enterText(CustomersPage.input_DATE_OF_BIRTH_FROM, "Date Of Birth From:", CustomerDOB);
        Element.enterText(CustomersPage.input_DATE_OF_BIRTH_TO, "Date Of Birth To:", CustomerDOB);
        Element.click(CustomersPage.buttonSearch, "Search");
        verifySerachResultsInTable(CustomersPage.tablecell_Date_Of_Birth, CustomerDOB, "Date Of Birth");
    }

    @When("^SearchCustomerByOccupation \"([^\\\"]*)\"$")
    public void searchCustomerByOccupation(String CustomerOccupation) throws InterruptedException {
        Element.click(CustomersPage.buttonClear, "Clear");
        Element.enterText(CustomersPage.inputCustomerId, "Customer ID", "%E%");
        if (Element.isDisplayed(CustomersPage.plusbutton_Supplementary_Attributes)) {
            Element.click(CustomersPage.plusbutton_Supplementary_Attributes, "Supplementary Attributes plusbutton");
        }
        Element.enterText(CustomersPage.input_OCCUPATION, "Occupation", CustomerOccupation);
        Element.click(CustomersPage.buttonSearch, "Search");
        verifySerachResultsInTable(CustomersPage.tablecell_Occupation, CustomerOccupation, "Occupation");
    }

    @When("^SearchCustomerByBranchName \"([^\\\"]*)\"$")
    public void searchCustomerByBranchName(String branchName) throws InterruptedException {
        Element.click(CustomersPage.buttonClear, "Clear");
        Element.enterText(CustomersPage.input_Branch_Name, "Branch Name", branchName);
        Element.click(CustomersPage.buttonSearch, "Search");
        Element.scrolldown();
        // Element.click(CustomersPage.tablecell_CutomerName, "Customer Name");
        List<WebElement> searchTableRows = driver.findElements(CustomersPage.tableCellCustomerName);
        boolean tax = true;
        for (int i = 0; i < searchTableRows.size(); i++) {
            List<WebElement> searchTableRowss = driver.findElements(CustomersPage.tableCellCustomerName);
            Element.javaScriptClickWebElement(searchTableRowss.get(i), "search result");
            Element.click(CustomersPage.button_View_Full_Details, "View Full Details");
            String branchName = Element.getText(CustomersPage.link_Branch_Name);
            System.out.println("branchName:" + branchName);
            System.out.println("Branch NAme:" + branchName);
            if (branchName.equals(branchName)) {
                // Do Nothing
            } else {
                tax = false;
            }
            Element.click(CustomersPage.buttonBack, "Back");
            // Element.click(CustomersPage.button_Back, "Back");
            Element.waitFor(2000);
            break;
        }
        if (tax == true) {

            Allure.step("Branch Name successfully displayed to the user");
            // CRAFT_Report.LogInfo("Verify Search Result", "Customers marked against
            // "+CRAFT_DB.getData("branchName")+ "Branch Name successfully displayed to the
            // user", Status.PASS);
            // Customers marked against chosen Tax Number successfully displayed to the user
        } else {

            fail("Branch Name not displayed to the user");
            // CRAFT_Report.LogInfo("Verify Search Result", "Customers marked against
            // "+CRAFT_DB.getData("branchName")+ "Branch Name not displayed to the user",
            // Status.FAIL);
        }
    }

    @When("^SearchCustomerByRelationshipManager \"([^\\\"]*)\"$")
    public void searchCustomerByRelationshipManager(String relationshipManager) throws InterruptedException {
        Element.click(CustomersPage.buttonClear, "Clear");
        Element.enterText(CustomersPage.input_Relationship_Manager, "Relationship Manager", relationshipManager);
        Element.click(CustomersPage.buttonSearch, "Search");
        // Element.click(CustomersPage.tablecell_CutomerName, "Customer Name");
        List<WebElement> searchTableRows = driver.findElements(CustomersPage.tableCellCustomerName);
        boolean tax = true;
        for (int i = 0; i < searchTableRows.size(); i++) {
            List<WebElement> searchTableRowss = driver.findElements(CustomersPage.tableCellCustomerName);
            searchTableRowss.get(i).click();
            Element.click(CustomersPage.button_View_Full_Details, "View Full Details");
            String relManagerName = Element.getText(CustomersPage.link_RelationshipManagerName);

            if (relManagerName.equals(relationshipManager)) {
                // Do Nothing
            } else {
                tax = false;
            }
            Element.click(CustomersPage.buttonBack, "Back");
            Element.click(CustomersPage.buttonBack, "Back"); // uncommented by BAE
            break;
        }
        if (tax == true) {

            Allure.step(
                    "Customers marked against \"+relationshipManager+ \" Relationship Manager successfully displayed to the user");
            // CRAFT_Report.LogInfo("Verify Search Result", "Customers marked against
            // "+relationshipManager+ " Relationship Manager successfully displayed to the
            // user", Status.PASS);
            // Customers marked against chosen Tax Number successfully displayed to the user
        } else {

            fail("+relationshipManager+ \" Relationship Manager not displayed to the user");
            // CRAFT_Report.LogInfo("Verify Search Result", "Customers marked against
            // "+relationshipManager+ " Relationship Manager not displayed to the user",
            // Status.FAIL);
        }
    }

    @When("^SearchCustomerBySortCode \"([^\\\"]*)\"$")
    public void searchCustomerBySortCode(String bankSortCode) throws InterruptedException {
        Element.click(CustomersPage.buttonClear, "Clear");
        Element.enterText(CustomersPage.input_Sort_Code, "Relationship Manager", bankSortCode);
        Element.click(CustomersPage.buttonSearch, "Search");
        Element.waitForProcessingPopup();
        // Element.click(CustomersPage.tablecell_CutomerName, "Customer Name");
        Element.scrolldown();
        List<WebElement> searchTableRows = driver.findElements(CustomersPage.tableCellCustomerName);
        boolean tax = false;
        for (int i = 0; i < searchTableRows.size(); i++) {
            List<WebElement> searchTableRowss = driver.findElements(CustomersPage.tableCellCustomerName);
            Element.javaScriptClickWebElement(searchTableRowss.get(i), "search result");
            Element.waitForProcessingPopup();
            if (!Element.isDisplayed(CustomersPage.lockedNotification)) {
                Element.click(CustomersPage.button_View_Full_Details, "View Full Details");
                String relManagerName = Element.getText(CustomersPage.label_Sort_Code);

                if (relManagerName.contains(bankSortCode.replaceAll("%", ""))) {
                    tax = true;
                } else {
                    tax = false;
                }
            }
            Element.click(CustomersPage.buttonBack, "Back");
            // Element.click(CustomersPage.button_Back, "Back");
            Element.waitForProcessingPopup();
            break;
        }
        if (tax == true) {

            Allure.step(" Sort Code successfully displayed to the user");
            // CRAFT_Report.LogInfo("Verify Search Result", "Customers marked against this
            // "+bankSortCode+ " Sort Code successfully displayed to the user",
            // Status.PASS);
            // Customers marked against chosen Tax Number successfully displayed to the user
        } else {

            fail("Sort Code not displayed to the user");
            // CRAFT_Report.LogInfo("Verify Search Result", "Customers marked against this
            // "+bankSortCode+ " Sort Code not displayed to the user", Status.FAIL);
        }
    }

    @When("^SearchCustomerByCustomerType \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void searchCustomerByCustomerType(String CustomerID, String CustomerType) throws InterruptedException {
        Element.click(CustomersPage.buttonClear, "Clear");
        Element.enterText(CustomersPage.inputCustomerId, "Customer Id", CustomerID);
        if (Element.isDisplayed(CustomersPage.plusbutton_Supplementary_Attributes)) {
            Element.click(CustomersPage.plusbutton_Supplementary_Attributes, "Supplementary Attributes plusbutton_");
        }
        Element.select(CustomersPage.dropdown_CUSTOMER_TYPE, "Customer Type", CustomerType);
        Element.click(CustomersPage.buttonSearch, "Search");
        Element.waitFor(2000);
        // Element.click(CustomersPage.tablecell_CutomerName, "Customer Name");
        List<WebElement> searchTableRows = driver.findElements(CustomersPage.tableCellCustomerName);
        boolean tax = true;
        for (int i = 0; i < searchTableRows.size(); i++) {
            List<WebElement> searchTableRowss = driver.findElements(CustomersPage.tableCellCustomerName);
            searchTableRowss.get(i).click();
            String[] summary = Element.getText(CustomersPage.label_Customer_Summary).split(" ");
            String cusType = summary[0];
            if (cusType.equals(CustomerType)) {
                // Do Nothing
            } else {
                tax = false;
            }
            Element.click(CustomersPage.buttonBack, "Back");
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
    public void searchCustomerByOrgUnit(String CustomerID, String organizationUnit) throws InterruptedException {
        Element.click(CustomersPage.buttonClear, "Clear");
        Element.enterText(CustomersPage.inputCustomerId, "Customer Id", CustomerID);
        if (Element.isDisplayed(CustomersPage.plusbutton_Supplementary_Attributes)) {
            Element.click(CustomersPage.plusbutton_Supplementary_Attributes, "Supplementary Attributes plusbutton_");
        }
        Element.select(CustomersPage.dropdown_ORGUNIT, "Organization Unit", organizationUnit);
        Element.click(CustomersPage.buttonSearch, "Search");
        Element.waitFor(2000);
        // Element.click(CustomersPage.tablecell_CutomerName, "Customer Name");
        Element.scrolldown();
        List<WebElement> searchTableRows = driver.findElements(CustomersPage.tableCellCustomerName);
        boolean tax = true;
        for (int i = 0; i < searchTableRows.size(); i++) {
            List<WebElement> searchTableRowss = driver.findElements(CustomersPage.tableCellCustomerName);
            Element.javaScriptClickWebElement(searchTableRowss.get(i), "search result");
            String orgUnit = Element.getText(CustomersPage.label_Org_Unit);

            if (orgUnit.equals(organizationUnit)) {
                // Do Nothing
            } else {
                tax = false;
            }
            Element.click(CustomersPage.buttonBack, "Back");

        }
        if (tax == true) {

            Allure.step(
                    "Customers marked against Orgnanization Unit \"+organizationUnit+ \" successfully displayed to the user");
            // CRAFT_Report.LogInfo("Verify Search Result", "Customers marked against
            // Orgnanization Unit "+organizationUnit+ " successfully displayed to the
            // user", Status.PASS);
            // Customers marked against chosen Tax Number successfully displayed to the user
        } else {
            fail("Customers marked against Orgnanization Unit \"+organizationUnit+ \"  not displayed to the user");

            // CRAFT_Report.LogInfo("Verify Search Result", "Customers marked against
            // Orgnanization Unit "+organizationUnit+ " not displayed to the user",
            // Status.FAIL);
        }
    }

    @When("^SearchCustomerByCDDRisk \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void searchCustomerByCDDRisk(String CustomerID, String CDDRisk) throws InterruptedException {
        Element.click(CustomersPage.buttonClear, "Clear");
        Element.enterText(CustomersPage.inputCustomerId, "Customer Id", CustomerID);
        if (Element.isDisplayed(CustomersPage.plusbutton_Supplementary_Attributes)) {
            Element.click(CustomersPage.plusbutton_Supplementary_Attributes, "Supplementary Attributes plusbutton_");
        }
        Element.select(CustomersPage.dropdown_CDD_Risk, "CDD Risk", CDDRisk);
        Element.click(CustomersPage.buttonSearch, "Search");
        if (!Element.isDisplayed(CustomersPage.tablecell_CDD_Risk)) {
            Element.click(CustomersPage.button_addRemoveColumns, "+/- columns");
            Element.click(CustomersPage.button_CDDRisk, "CDD Risk");
            // Element.click(CustomersPage.button_addRemoveColumns, "+/- columns");
        }
        verifySerachResultsInTable(CustomersPage.tablecell_CDD_Risk, CDDRisk, "CDD Risk");
    }

    @When("^SearchCustomerByCustomerCategory \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void searchCustomerByCustomerCategory(String CustomerID, String CustomerCategory)
            throws InterruptedException {
        Element.click(CustomersPage.buttonClear, "Clear");
        Element.enterText(CustomersPage.inputCustomerId, "Customer Id", CustomerID);
        if (Element.isDisplayed(CustomersPage.plusbutton_Supplementary_Attributes)) {
            Element.click(CustomersPage.plusbutton_Supplementary_Attributes, "Supplementary Attributes plusbutton_");
        }
        Element.select(CustomersPage.dropdown_CUSTOMER_CATEGORY, "Customer Category", CustomerCategory);
        Element.click(CustomersPage.buttonSearch, "Search");
        while (Element.isDisplayed(AllAlertsPage.popupProcessing)) {
            Element.waitFor(1000);
        }
        if (!Element.isDisplayed(CustomersPage.tablecell_Customer_category)) {
            Element.click(CustomersPage.button_addRemoveColumns, "+/- columns");
            Element.click(CustomersPage.button_Customer_category, "Cusomer Categoryt");
        }
        verifySerachResultsInTable(CustomersPage.tablecell_Customer_category, CustomerCategory, "Customer Category");
    }

    @When("^SearchCustomerByPEPStatus \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void searchCustomerByPEPStatus(String CustomerID, String CustomerCategory, String PEPStatus)
            throws InterruptedException {
        Element.click(CustomersPage.buttonClear, "Clear");
        Element.enterText(CustomersPage.inputCustomerId, "Customer Id", CustomerID);
        // work around for CDD KEYC
        if (Element.isDisplayed(CustomersPage.plusbutton_Supplementary_Attributes)) {
            Element.click(CustomersPage.plusbutton_Supplementary_Attributes, "Supplementary Attributes plusbutton_");
        }
        Element.select(CustomersPage.dropdown_CUSTOMER_CATEGORY, "Customer Category", CustomerCategory);
        if (Element.isDisplayed(CustomersPage.plusbutton_CDDRisk_Attributes)) {
            Element.click(CustomersPage.plusbutton_CDDRisk_Attributes, "Supplementary Attributes plusbutton");
        }
        Element.select(CustomersPage.dropdown_PEP, "PEP status", PEPStatus);
        Element.click(CustomersPage.buttonSearch, "Search");
        while (Element.isDisplayed(AllAlertsPage.popupProcessing)) {
            Element.waitFor(1000);
        }
        Element.scrolldown();
        List<WebElement> searchTableRows = driver.findElements(CustomersPage.tableCellCustomerName);
        boolean tax = false;
        for (int i = 0; i < searchTableRows.size(); i++) {
            List<WebElement> searchTableRowss = driver.findElements(CustomersPage.tableCellCustomerName);
            Element.javaScriptClickWebElement(searchTableRowss.get(i), "search result");
            Element.click(CustomersPage.link_CDD_KYC_Tab, "CDD/KYC Risk Factors Tab");
            // Element.click(CustomersPage.button_View_Full_Details, "View Full Details");
            String pepStatus = Element.getText(CustomersPage.label_PEP).replace(" ", "");
            System.out.println("pepStatus:" + pepStatus);
            System.out.println("pepStatus len:" + pepStatus.length());
            if (pepStatus.equals(PEPStatus)) {
                tax = true;
            } else {
                tax = false;
            }
            Element.click(CustomersPage.buttonBack, "Back");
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
    public void searchCustomerBySanctionedStatus(String CustomerID, String SanctionedStatus)
            throws InterruptedException {
        Element.click(CustomersPage.buttonClear, "Clear");
        Element.enterText(CustomersPage.inputCustomerId, "Customer Id", CustomerID);
        if (Element.isDisplayed(CustomersPage.plusbutton_CDDRisk_Attributes)) {
            Element.click(CustomersPage.plusbutton_CDDRisk_Attributes, "Supplementary Attributes plusbutton");
        }
        Element.select(CustomersPage.dropdown_SANCTIONED, "Sanctioned status", SanctionedStatus);
        Element.click(CustomersPage.buttonSearch, "Search");
        Element.scrolldown();
        List<WebElement> searchTableRows = driver.findElements(CustomersPage.tableCellCustomerName);
        boolean tax = true;
        for (int i = 0; i < searchTableRows.size(); i++) {
            List<WebElement> searchTableRowss = driver.findElements(CustomersPage.tableCellCustomerName);
            Element.javaScriptClickWebElement(searchTableRowss.get(i), "Search result");
            Element.click(CustomersPage.link_CDD_KYC_Tab, "CDD/KYC Risk Factors Tab");
            // Element.click(CustomersPage.button_View_Full_Details, "View Full Details");
            String pepStatus = Element.getText(CustomersPage.label_Sanctioned_status).replace(" ", "");
            System.out.println("pepStatus:" + pepStatus);
            System.out.println("pepStatus len:" + pepStatus.length());
            if (pepStatus.equals(SanctionedStatus)) {
                // Do Nothing
            } else {
                tax = false;
                fail("Sanctioned Status not shown as expected");
                // CRAFT_Report.LogInfo("Validate Sanctioned Status", "Sanctioned Status not
                // shown as expected", Status.FAIL);
            }
            Element.click(CustomersPage.buttonBack, "Back");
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
    public void searchCustomerByOnOtherWatchlist(String CustomerID, String OnOtherWatchlist)
            throws InterruptedException {
        Element.click(CustomersPage.buttonClear, "Clear");
        Element.enterText(CustomersPage.inputCustomerId, "Customer Id", CustomerID);
        if (Element.isDisplayed(CustomersPage.plusbutton_CDDRisk_Attributes)) {
            Element.click(CustomersPage.plusbutton_CDDRisk_Attributes, "Supplementary Attributes plusbutton");
        }
        Element.select(CustomersPage.dropdown_ON_OTHER_WATCH_LIST, "On Other Watchlist", OnOtherWatchlist);
        Element.click(CustomersPage.buttonSearch, "Search");
        Element.scrolldown();
        List<WebElement> searchTableRows = driver.findElements(CustomersPage.tableCellCustomerName);
        boolean tax = true;
        for (int i = 0; i < searchTableRows.size(); i++) {
            List<WebElement> searchTableRowss = driver.findElements(CustomersPage.tableCellCustomerName);
            Element.javaScriptClickWebElement(searchTableRowss.get(i), "Search result");
            Element.click(CustomersPage.link_CDD_KYC_Tab, "CDD/KYC Risk Factors Tab");
            // Element.click(CustomersPage.button_View_Full_Details, "View Full Details");
            String pepStatus = Element.getText(CustomersPage.label_On_Other_Watch_List).replace(" ", "");
            System.out.println("pepStatus:" + pepStatus);
            System.out.println("pepStatus len:" + pepStatus.length());
            if (pepStatus.equals(OnOtherWatchlist)) {
                // Do Nothing
            } else {
                tax = false;
            }
            Element.click(CustomersPage.buttonBack, "Back");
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
    public void searchCustomerByBankruptStatus(String CustomerID, String Bankrupt) throws InterruptedException {
        Element.click(CustomersPage.buttonClear, "Clear");
        Element.enterText(CustomersPage.inputCustomerId, "Customer Id", CustomerID);
        if (Element.isDisplayed(CustomersPage.plusbutton_CDDRisk_Attributes)) {
            Element.click(CustomersPage.plusbutton_CDDRisk_Attributes, "CDDRisk Attributes plusbutton");
        }
        System.out.println("Bank:" + Bankrupt);
        Element.select(CustomersPage.dropdown_BANKRUPT, "Bankrupt", Bankrupt);
        Element.click(CustomersPage.buttonSearch, "Search");
        Element.scrolldown();
        List<WebElement> searchTableRows = driver.findElements(CustomersPage.tableCellCustomerName);
        boolean tax = true;
        for (int i = 0; i < searchTableRows.size(); i++) {
            List<WebElement> searchTableRowss = driver.findElements(CustomersPage.tableCellCustomerName);
            Element.javaScriptClickWebElement(searchTableRowss.get(i), "Search result");

            Element.click(CustomersPage.link_CDD_KYC_Tab, "CDD/KYC Risk Factors Tab");
            // Element.click(CustomersPage.button_View_Full_Details, "View Full Details");
            String pepStatus = Element.getText(CustomersPage.label_Bankrupt).replace(" ", "");
            System.out.println("pepStatus:" + pepStatus);
            System.out.println("pepStatus len:" + pepStatus.length());
            if (pepStatus.equals(Bankrupt)) {
                // Do Nothing
            } else {
                tax = false;
            }
            Element.click(CustomersPage.buttonBack, "Back");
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
    public void searchCustomerByCustomerSegment(String CustomerID, String CustomerSegment) throws InterruptedException {
        Element.click(CustomersPage.buttonClear, "Clear");
        Element.enterText(CustomersPage.inputCustomerId, "Customer Id", CustomerID);
        if (Element.isDisplayed(CustomersPage.plusbutton_Supplementary_Attributes)) {
            Element.click(CustomersPage.plusbutton_Supplementary_Attributes, "Supplementary Attributes plusbutton_");
        }

        Element.enterText(CustomersPage.input_Customer_Segment, "CustomerSegment", CustomerSegment);
        Element.click(CustomersPage.buttonSearch, "Search");
        while (Element.isDisplayed(AllAlertsPage.popupProcessing)) {
            Element.waitFor(1000);
        }
        verifySerachResultsInTable(CustomersPage.tablecell_Customer_Segment, CustomerSegment, "Customer Segment");

    }

    @When("^SearchCustomerByOnlyIncludeEmployeesFlag \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void searchCustomerByOnlyIncludeEmployeesFlag(String CustomerID, String OnlyIncludeEmployees)
            throws InterruptedException {
        Element.click(CustomersPage.buttonClear, "Clear");
        Element.enterText(CustomersPage.inputCustomerId, "Customer Id", CustomerID);
        if (Element.isDisplayed(CustomersPage.plusbutton_Supplementary_Attributes)) {
            Element.click(CustomersPage.plusbutton_Supplementary_Attributes, "Supplementary Attributes plusbutton_");
        }

        Element.javaScriptClick(CustomersPage.checkbox_Only_Include_Employees, "Only Include Employess check box");
        Element.click(CustomersPage.buttonSearch, "Search");
        Element.scrolldown();
        List<WebElement> searchTableRows = driver.findElements(CustomersPage.tableCellCustomerName);
        boolean tax = true;
        for (int i = 0; i < searchTableRows.size(); i++) {
            List<WebElement> searchTableRowss = driver.findElements(CustomersPage.tableCellCustomerName);
            Element.javaScriptClickWebElement(searchTableRowss.get(i), "results");

            // Element.click(CustomersPage.button_View_Full_Details, "View Full Details");
            String pepStatus = Element.getText(CustomersPage.link_EmployeeFlag).replace(" ", "");
            System.out.println("pepStatus:" + pepStatus);
            System.out.println("pepStatus len:" + pepStatus.length());
            if (pepStatus.equals(OnlyIncludeEmployees)) {
                // Do Nothing
            } else {
                tax = false;
            }
            Element.click(CustomersPage.buttonBack, "Back");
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
    public void searchCustomerByCustomerFor(String CustomerID, String CustomerFor)
            throws ParseException, InterruptedException {
        Element.click(CustomersPage.buttonClear, "Clear");
        Element.enterText(CustomersPage.inputCustomerId, "Customer Id", CustomerID);
        if (Element.isDisplayed(CustomersPage.plusbutton_Supplementary_Attributes)) {
            Element.click(CustomersPage.plusbutton_Supplementary_Attributes, "Supplementary Attributes plusbutton_");
        }
        Element.select(CustomersPage.dropdown_Customer_For, "Customer For ", CustomerFor);
        Element.click(CustomersPage.buttonSearch, "Search");
        List<WebElement> searchTableRows = driver.findElements(CustomersPage.tableCellCustomerName);
        boolean customerAssociated = true;
        for (int i = 0; i < searchTableRows.size(); i++) {
            searchTableRows = driver.findElements(CustomersPage.tableCellCustomerName);
            searchTableRows.get(i).click();

            String associationDate = Element.getText(CustomersPage.label_Customer_Association_Date).replace(" ", "");
            SimpleDateFormat myFormat = new SimpleDateFormat("dd/MM/yyyy");
            String inputString2 = associationDate;
            System.out.println("Date:" + associationDate);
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
            String customerFor = CustomerFor;
            if (customerFor.equals("0 - 6 months")) {
                if (diffMonth >= 0 && diffMonth <= 6) {
                    //empty block
                } else {
                    customerAssociated = false;
                }
            } else if (customerFor.equals("6 months - 1 year")) {
                if (diffMonth >= 6 && diffMonth <= 12) {
                    //empty block
                } else {
                    customerAssociated = false;
                }
            } else if (customerFor.equals("1 - 2 years")) {
                if (diffMonth >= 12 && diffMonth <= 24) {
                    //empty block
                } else {
                    customerAssociated = false;
                }
            } else if (customerFor.equals("2 - 4 years")) {
                if (diffMonth >= 24 && diffMonth <= 48) {
                    //empty block
                } else {
                    customerAssociated = false;
                }
            } else if (customerFor.equals("4 - 7 years")) {
                if (diffMonth >= 48 && diffMonth <= 84) {
                    //empty block
                } else {
                    customerAssociated = false;
                }
            } else if (customerFor.equals("7 - 10 years")) {
                if (diffMonth >= 84 && diffMonth <= 120) {
                    //empty block
                } else {
                    customerAssociated = false;
                }
            } else if (customerFor.equals("> 10 years")) {
                if (diffMonth > 120) {
                    //empty block
                } else {
                    customerAssociated = false;
                }
            }
            Element.click(CustomersPage.buttonBack, "Back");
            break;
        }
        if (customerAssociated == true) {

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
    public void validateDisclosureTableHeaders() {
        Element.click(CustomersPage.tableCellCustomerName, "Customer Name");
        Element.click(CustomersPage.linkContent, "Content");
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
    public void selectThreeCustomerFromSearchResult() {
        List<WebElement> customerCheckboxList = Element.getListOfAllElements(CustomersPage.tableColumnCheckBox);
        List<WebElement> customerIdList = Element.getListOfAllElements(CustomersPage.tableCellCustomerId);
        Constants.customers = "";
        for (int i = 0; i < 3; i++) {
            String customerId = customerIdList.get(i).getText();
            /*
             * if(CRAFT_DB.getData("CustomerID").contains(customerId)) {
             */
            // checkbox_list.get(i).click();
            Element.javaScriptClickWebElement(customerCheckboxList.get(i), "Check Box of " + customerId);
            Constants.customers = Constants.customers + customerId + ",";
            /* } */
        }
    }

    @When("^LinkCustomersToNewCase \"([^\\\"]*)\"$")
    public void linkCustomersToNewCase(String SuccessMessage) throws InterruptedException {
        if (Constants.currentUserRole.equals("InvestigatorL1UK") || Constants.currentUserRole.equals("InvestigatorL2UK")
                || Constants.currentUserRole.equals("SupervisorUK")
                || Constants.currentUserRole.equals("FrontLineManagerUK") || Constants.currentUserRole.equals("")) {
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

            Element.verifyText(AllCasesPage.labelSuccessMessage, "Work Flow Action Completed Text", SuccessMessage);
        } else {
            if (!Element.isDisplayed(CustomersPage.imgbuttoon_CreateCaseOnSelectedCustomers)) {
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
    public void linkCustomersToNewCaseOtherUser(String SuccessMessage) throws InterruptedException {
        {
            if (!Element.isDisplayed(CustomersPage.imgbuttoon_CreateCaseOnSelectedCustomers)) {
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
    public void linkCustomersToNewCaseOtherUserSummaryScreen() throws InterruptedException {

        WebElement we = driver.findElement(AccountsPage.mouseoverLinkingSingleCaseOrAlert);
        WebElement we1 = driver.findElement(AccountsPage.disableLinkToNewCase);

        String mouseOverScript = "if(document.createEvent){var evObj = document.createEvent('MouseEvents');evObj.initEvent('mouseover',true, false); arguments[0].dispatchEvent(evObj);} else if(document.createEventObject) { arguments[0].fireEvent('onmouseover');}";
        ((JavascriptExecutor) driver).executeScript(mouseOverScript, we);
        Thread.sleep(5000);
        ((JavascriptExecutor) driver).executeScript(mouseOverScript, we1);
        Thread.sleep(5000);

        if (Constants.currentUserRole.equals("SupervisorUK")) {
            ((JavascriptExecutor) driver).executeScript("arguments[0].click();", we1);
            Thread.sleep(5000);

            Element.enterText(CreateCasePage.textAreaCaseDescription1, "Enter Case Description", "caseDescription");
            Element.click(CreateCasePage.buttonContinue, "Click Continue");
            Element.click(CreateCasePage.buttonSave, "Click Save");
            Element.verifyText(CreateCasePage.labelSuccessMessage, "Verify Success Message",
                    "CFG-20009 - Workflow action completed.");
        } else {

            if (Element.isEnabled(AccountsPage.disableLinkToNewCase)) {
                Allure.step("Link icon is disabled shown for \"+Constants.CurrentUserRole");

            } else {
                fail("Link icon is not disabled for  \"+Constants.CurrentUserRole");
            }
        }
    }

    @Then("^LinkCustomersToCurrentCase \"([^\\\"]*)\"$")
    public void linkCustomersToCurrentCase(String SuccessMessage) throws InterruptedException {
        if (Constants.currentUserRole.equals("InvestigatorL1UK") || Constants.currentUserRole.equals("InvestigatorL2UK")
                || Constants.currentUserRole.equals("SupervisorUK")
                || Constants.currentUserRole.equals("FrontLineManagerUK") || Constants.currentUserRole.equals("")) {
            Element.click(CustomersPage.imgbuttoon_LinkSelectedCustomersToCurrentCase,
                    "Link selected customer(s) to the current case");

            Element.verifyText(AllCasesPage.labelSuccessMessage, "Work Flow Action Completed Text", SuccessMessage);
        } else {
            if (!Element.isDisplayed(CustomersPage.imgbuttoon_LinkSelectedCustomersToCurrentCase)) {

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
    public void linkCustomersToCurrentCaseOtherUser(String SuccessMessage) throws InterruptedException {

        {
            if (!Element.isDisplayed(CustomersPage.imgbuttoon_LinkSelectedCustomersToCurrentCase)) {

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
    public void linkCustomersToCurrentAlert(String SuccessMessage) {
        Element.click(CustomersPage.imgbuttoon_LinkSelectedCustomersToCurrentAlert,
                "Link selected customer(s) to the current alert");
        Element.verifyText(AllCasesPage.labelSuccessMessage, "Work Flow Action Completed Message", SuccessMessage);
    }

    @When("^LinkCustomersToExistingCase \"([^\\\"]*)\"$")
    public void linkCustomersToExistingCase(String SuccessMessage) {
        Element.click(CustomersPage.imgbuttoon_LinkSelectedCustomersToExistingCase,
                "Link customer(s) to an existing case");
        Element.enterText(AllCasesPage.inputCaseId, "Case ID", "%C%");
        Element.click(AllCasesPage.searchButton, "Search");
        Element.click(AllCasesPage.tableColumnSelectCase, "Select Case");
        // Element.verifyText(AllAlertsPage.label_Success_Message, " Workflow Action",
        // SuccessMessage);
    }

    @Then("^VerifySerachResultsInTable \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void verifySerachResultsInTable(By tableColumn, String expectedData, String label) {
        JavascriptExecutor jse = (JavascriptExecutor) driver;
        jse.executeScript("window.scrollBy(0,350)", "");
        List<WebElement> searchTableRows = driver.findElements(tableColumn);

        boolean typeFound = false;
        for (int i = 0; i < searchTableRows.size(); i++) {
            String type = searchTableRows.get(i).getText();

            if (type.equalsIgnoreCase(expectedData)) {
                typeFound = true;
            } else {
                typeFound = false;
                break;
            }

        }

        if (typeFound == true) {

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
    public void createAlertOnCustomer() throws InterruptedException {
        Element.click(CustomersPage.tableColumnCheckBox, "Check Box of Customer");
        Element.click(CustomersPage.imgButtonCreateAlertOnSelectCustomers,
                "Image icon:Create Alert on Selected Customers");
        CreateAlertPageComponents.createAlertAndVerify("002_FLM_Alert_Link Account to New Alert",
                "AML - Suspicious Activity", "United Kingdom", "111111", "", "Cash", "", "", "",
                "Large cash withdrawal amount(s)", "", "No", ""); // parameter modified by BAE

    }

    @When("^LinkCustomersToNewAlert$")
    public void linkCustomersToNewAlert() throws InterruptedException {
        Element.scrolldown();
        Element.javaScriptClick(CustomersPage.selectAll, "Check Box");
        Element.click(CustomersPage.imgButtonCreateAlertOnSelectCustomers,
                "Image icon:Create Alert on Selected Customers");
        CreateAlertPageComponents.createAlertAndVerify("002_FLM_Alert_Link Account to New Alert",
                "AML - Suspicious Activity", "United Kingdom", "111111", "", "Cash", "", "", "",
                "Large cash withdrawal amount(s)", "", "No", "");

    }

    @When("^LinkCustomersToNewAlert Other User Summary Screen$")
    public void linkCustomersToNewAlertOtherUserSummaryScreen() throws InterruptedException {
        WebElement we = driver.findElement(AccountsPage.mouseoverLinkingSingleCaseOrAlert);
        WebElement we1 = driver.findElement(AccountsPage.disableLinkToCurrentAlert);

        String mouseOverScript = "if(document.createEvent){var evObj = document.createEvent('MouseEvents');evObj.initEvent('mouseover',true, false); arguments[0].dispatchEvent(evObj);} else if(document.createEventObject) { arguments[0].fireEvent('onmouseover');}";
        ((JavascriptExecutor) driver).executeScript(mouseOverScript, we);
        Thread.sleep(5000);
        ((JavascriptExecutor) driver).executeScript(mouseOverScript, we1);
        Thread.sleep(5000);

        if (Constants.currentUserRole.equals("SupervisorUK")) {
            ((JavascriptExecutor) driver).executeScript("arguments[0].click();", we1);
            Thread.sleep(5000);

            Element.enterText(CreateAlertPage.textAreaAlertDescription, "Type Alert Description",
                    "alertDescription");
            Element.click(CreateAlertPage.buttonContinue, "Click Continue Button");
            Element.enterText(CreateAlertPage.inputReportingSortCode2, "Enter Reporting Sort code", "111111");
            Element.click(CreateAlertPage.buttonSave, "Click Save");
            Element.verifyText(CreateAlertPage.labelSuccess, "Verify Alert creation",
                    "CFG-20009 - Workflow action completed.");
        } else {

            if (Element.isEnabled(AccountsPage.disableLinkToCurrentAlert)) {
                Allure.step("Link icon is disabled shown for \"+Constants.CurrentUserRole");

            } else {
                fail("Link icon is not disabled for  \"+Constants.CurrentUserRole");
            }

        }

    }

    @When("^ClickThroughCustomer$")
    public void clickThroughCustomer() {
        Element.scrolldown();
        Constants.customers = Element.getText(CustomersPage.tableCellCustomerId);
        Element.click(CustomersPage.tableCellCustomerName, "CustomerName " + Constants.customers);
    }

    @When("^CreateNewCaseOnCustomerViaCustomerDetails$")
    public void createNewCaseOnCustomerViaCustomerDetails() throws InterruptedException {
        if (Constants.currentUserRole.equals("InvestigatorL1UK") || Constants.currentUserRole.equals("InvestigatorL2UK")
                || Constants.currentUserRole.equals("SupervisorUK")
                || Constants.currentUserRole.equals("FrontLineManagerUK") || Constants.currentUserRole.equals("")) {
            Element.click(CustomersPage.btn_create_New_Case_On_Customer, "Create New Case On Customer");
            CreateCasePageComponents.verifyMandatoryFieldsAndCreateCase("Automation Case Name",
                    "Automation Case Discription", "United Kingdom", "AML - Suspicious Activity",
                    "CFG-20009 - Workflow action completed.");
        } else {
            if (!Element.isDisplayed(CustomersPage.btn_create_New_Case_On_Customer)) {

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
    public void createNewCaseOnCustomerViaCustomerDetailsOtherUser() throws InterruptedException {

        {
            if (!Element.isDisplayed(CustomersPage.btn_create_New_Case_On_Customer)) {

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
    public void createNewAlertOnCustomerViaCustomerDetails() throws InterruptedException {
        Element.click(TransactionsPage.linkAlerts, "Alert Tab");
        Element.click(CustomersPage.btn_create_New_Alert_On_Customer, "Create New Case On Customer");
        CreateAlertPageComponents.createAlertAndVerify("002_FLM_Alert_Link Account to New Alert",
                "AML - Suspicious Activity", "United Kingdom", "223046", "", "Cash", "", "", "",
                "Large cash withdrawal amount(s)", "", "No", "");
    }

    @When("^OpenCustomer$")
    public void openCustomer() {
        String name = Element.getText(CustomersPage.tableCellCustomerName);
        try {
            String customerid = Element.getText(CustomersPage.tableCellCustomerId);
            Constants.customers = customerid;
        } catch (Exception e) {
            // TODO: handle exception
        }
        Element.click(CustomersPage.tableCellCustomerName, "Customer Name " + name);

    }

    @When("^SelectOneCustomerFromSearchResult$")
    public void selectOneCustomerFromSearchResult() {
        WebDriverWait wait = new WebDriverWait(driver, (60));
        List<WebElement> customerCheckboxList = Element.getListOfAllElements(CustomersPage.tableColumnCheckBox);
        wait.until(ExpectedConditions.visibilityOfAllElements(customerCheckboxList));
        List<WebElement> customerIdList = Element.getListOfAllElements(CustomersPage.tableCellCustomerId);
        Constants.customers = customerIdList.get(0).getText();
        //Element.javaScriptClick(CustomersPage.table_column_checkBox, "customer_id");
        Element.javaScriptClickWebElement(customerCheckboxList.get(0), "customer_id");
        System.out.println(Constants.customers);

    }

    @When("^LinkCustomersToNewCaseForConsents \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void linkCustomersToNewCaseForConsents(String TypeSubType, String Consent) {
        //Added by BAE    Prasanth
        WebDriverWait wait = new WebDriverWait(driver, (60));
        wait.until(ExpectedConditions.elementToBeClickable(CustomersPage.imgbuttoon_CreateCaseOnSelectedCustomers));

        Element.click(CustomersPage.imgbuttoon_CreateCaseOnSelectedCustomers, "Create case on selected customer(s)");
        Element.enterText(CreateCasePage.textAreaCaseDescription1, "Enter Case Description", "caseDescription");
        Element.select(AllCasesPage.dropdownTypeSubType, "Type_Sub_Type", TypeSubType);
        Element.click(CreateCasePage.buttonContinue, "Click Continue");
        Element.select(CustomersPage.dropdown_Consent, "Consent", Consent);
        Element.click(CreateCasePage.buttonSave, "Click Save");

    }

    @When("^LinkCustomersToNewAlertForConsents \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void linkCustomersToNewAlertForConsents(String TypeSubType, String Consent) {

        WebDriverWait wait = new WebDriverWait(driver, (60));
        wait.until(ExpectedConditions.elementToBeClickable(CustomersPage.imgbuttoon_CreateCaseOnSelectedCustomers));
        Element.scrolldown();
        Element.javaScriptClick(CustomersPage.selectAll, "Check Box");

        Element.click(CustomersPage.imgButtonCreateAlertOnSelectCustomers,
                "Image icon:Create Alert on Selected Customers");
        Element.enterText(CreateAlertPage.textAreaAlertDescription, "Type Alert Description", "alertDescription");
        Element.select(AllCasesPage.dropdownTypeSubType, "Type_Sub_Type", TypeSubType);
        Element.click(CreateCasePage.buttonContinue, "Click Continue");
        Element.enterText(CreateAlertPage.inputReportingSortCode2, "Enter Reporting Sort code", "111111");
        Element.select(CustomersPage.dropdown_Consent, "Consent", Consent);
        Element.click(CreateCasePage.buttonSave, "Click Save");
        String alertId = Element.getText(AllAlertsPage.AlertID);
        if (Constants.alertId.equals("")) {
            Constants.alertId = alertId;
            System.out.println(Constants.alertId);
        } else {
            Constants.alertId1 = alertId;
            System.out.println(Constants.alertId1);
        }

    }

    // ------------------->NCA
    @SuppressWarnings("deprecation")
    @When("^SearchCustomer\"([^\"]*)\",\"([^\"]*)\"$")
    public void searchcustomer(String CustomerID, String CustomerType) throws Throwable {
        Element.click(CustomersPage.buttonClear, "Clear");
        Element.enterText(CustomersPage.inputCustomerId, "Customer Id", CustomerID);
        if (Element.isDisplayed(CustomersPage.plusbutton_Supplementary_Attributes)) {
            Element.click(CustomersPage.plusbutton_Supplementary_Attributes, "SUPPLEMENTARY ATTRIBUTES plus button");
        } else {
            Assert.assertTrue(false);
        }
        Element.select(CustomersPage.dropdown_CUSTOMER_TYPE, "CustomerType", CustomerType);
        Element.click(CustomersPage.buttonSearch, "Search");
        WebDriverWait wait = new WebDriverWait(driver, (60));
        wait.until(ExpectedConditions.elementToBeClickable(CustomersPage.tableCellCustomerName));
        Element.javaScriptClick(CustomersPage.tableCellCustomerName, "Customer");

    }

    @SuppressWarnings("deprecation")
    @When("^Search Customer by\"([^\"]*)\",\"([^\"]*)\"$")
    public void searchCustomerBy(String customerName, String CustomerType) throws Throwable {
        Element.click(CustomersPage.buttonClear, "Clear");
        if (customerName.equals("")) {
            Element.enterText(CustomersPage.input_Customer_Name, "Customer Name", Constants.Name);
        } else {
            Element.enterText(CustomersPage.input_Customer_Name, "Customer Name", customerName);
        }
        if (Element.isDisplayed(CustomersPage.plusbutton_Supplementary_Attributes)) {
            Element.click(CustomersPage.plusbutton_Supplementary_Attributes, "SUPPLEMENTARY ATTRIBUTES plus button");
        } else {
            Assert.assertTrue(false);
        }
        Element.select(CustomersPage.dropdown_CUSTOMER_TYPE, "CustomerType", CustomerType);
        Element.click(CustomersPage.buttonSearch, "Search");
        WebDriverWait wait = new WebDriverWait(driver, (60));
        wait.until(ExpectedConditions.elementToBeClickable(CustomersPage.tableCellCustomerName));
        if (Constants.mainSubject.equalsIgnoreCase("")) {
            Constants.mainSubject = Element.getText(CustomersPage.tableCellCustomerName);
        } else {
            Constants.otherCustomer = Element.getText(CustomersPage.tableCellCustomerName);
        }
        Element.javaScriptClick(CustomersPage.tableCellCustomerName, "Customer");

    }

    @When("^Search \"([^\"]*)\",\"([^\"]*)\" & select (\\d+) from that list$")
    public void searchSelectFromThatList(String customerid, String CustomerType, int limit) throws Throwable {
        Element.click(CustomersPage.buttonClear, "Clear");
        Element.enterText(CustomersPage.inputCustomerId, "Customer Name", customerid);
        Element.isDisplayed(CustomersPage.plusbutton_Supplementary_Attributes);
        Element.click(CustomersPage.plusbutton_Supplementary_Attributes, "SUPPLEMENTARY ATTRIBUTES plus button");
        Element.select(CustomersPage.dropdown_CUSTOMER_TYPE, "CustomerType", CustomerType);
        Element.click(CustomersPage.buttonSearch, "Search");
        WebDriverWait wait = new WebDriverWait(driver, (60));
        Constants.mainSubject = Element.getText(CustomersPage.tableCellCustomerName);

        int next = limit / 20;
        limit = limit % 20;
        for (int i = 0; i < next; i++) {
            wait.until(ExpectedConditions.visibilityOfAllElementsLocatedBy(CustomersPage.tableCellCustomerName));
            Element.javaScriptClick(CustomersPage.checkboxCustomerAll, "CustomerList");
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
    public void verifyOtherIdentificationIsRaedOnly() throws Throwable {
        Element.click(CustomersPage.tabAssociatedInformation, "AssociatedInformation");
        Element.scrolldown();
        Element.click(CustomersPage.img_OtherIdentification, "Image_OtherInformation");
        boolean btnDelete = Element.isDisplayed(CustomersPage.editDelete);
        boolean btnSave = Element.isDisplayed(CustomersPage.editSave);
        assertTrue(!btnSave && !btnDelete);
        Element.screenShot("C:\\LBGAutomationPack_08Nov\\LBGPackage_16May2022\\target\\ScreenShots\\ReadOnly");
        Element.click(CustomersPage.linkClose, "Close");

    }

    @SuppressWarnings("deprecation")
    @Then("^Verify Number Field is mandatory in AddPassport popup$")
    public void verifyNumberFieldIsMandatoryAddPassportPopup() throws Throwable {
        Element.click(CustomersPage.tabAssociatedInformation, "AssociatedInformation");
        Element.scrollUp();
        Element.click(CustomersPage.imgAddItem, "Add Item");
        Element.click(CustomersPage.link_AddPassport, "AddPassport");
        Element.click(CustomersPage.buttonPassportSave, "Save");
        String text = Element.getText(CustomersPage.errorMsg);
        if (text.contains("Number is mandatory")) {
            Assert.assertTrue(true);
        } else {
            Assert.assertTrue(false);
        }

    }

    @Then("^Add passport Details\"([^\"]*)\",\"([^\"]*)\" and Verify$")
    public void addPassportDetailsAndVerify(String Number, String CountryOfIssue) throws Throwable {
        Element.click(CustomersPage.imgAddItem, "Add Item");
        Element.click(CustomersPage.link_AddPassport, "AddPassport");
        Element.select(CustomersPage.dropdownCountryOfIssue, "CountryOfIssue", CountryOfIssue);
        Element.enterText(CustomersPage.input_Number, "Number", Number);
        Element.click(CustomersPage.buttonPassportSave, "Save");
        Element.scrolldown();
        Element.click(CustomersPage.imgEditPassport, "EditPassport");
        assertEquals(Number, Element.getTextByValue(CustomersPage.input_Number));
        Constants.number = Number;
        assertEquals(CountryOfIssue, Element.getText(CustomersPage.editDropdownCountryOfIssueSelected));
        Constants.country = CountryOfIssue;
        Element.click(CustomersPage.buttonPassportSave, "Save");
    }

    @Then("^Add passport Details\"([^\"]*)\",\"([^\"]*)\"$")
    public void addPassportDetails(String Number, String CountryOfIssue) throws Throwable {
        Element.click(CustomersPage.imgAddItem, "Add Item");
        Element.click(CustomersPage.link_AddPassport, "AddPassport");
        Element.enterText(CustomersPage.input_Number, "Number", Number);
        Element.selectByValue(CustomersPage.dropdownCountryOfIssue, "CountryOfIssue", CountryOfIssue);
        if (Element.isDisplayed(CustomersPage.editSave2)) {
            Element.javaScriptClick(CustomersPage.editSave2, "Save");
        } else {
            Element.javaScriptClick(CustomersPage.editSave1, "Save");
        }
        Element.scrolldown();
        Element.click(CustomersPage.imgEditPassport, "EditPassport");
        assertEquals(Number, Element.getTextByValue(CustomersPage.input_Number));
        Constants.number = Number;
        assertEquals(CountryOfIssue, Element.getTextByValue(CustomersPage.editDropdownCountryOfIssueSelected));
        Constants.country = CountryOfIssue;
        if (Element.isDisplayed(CustomersPage.editSave2)) {
            Element.javaScriptClick(CustomersPage.editSave2, "Save");
        } else {
            Element.javaScriptClick(CustomersPage.editSave1, "Save");
        }
    }

    @When("^Add passport Details\"([^\"]*)\",\"([^\"]*)\" and Verify for other Customer$")
    public void addPassportDetailsAndVerifyForOtherCustomer(String Number, String CountryOfIssue)
            throws Throwable {
        List<WebElement> elements = Element.getListOfAllElements(CustomersPage.list_CustomersName);
        for (int k = 1; k <= elements.size(); k++) {
            String text = driver.findElement(By.xpath(
                            "(//table[@id='LBG_EIM_CaseAssociatedCustomers_interactiveListTable']//tbody//tr//td[contains(@class,'CUSTOMER_NAME')]//a)["
                                    + k + "]"))
                    .getText();
            // System.out.println(text);
            if (!text.equalsIgnoreCase(Constants.mainSubject)) {
                driver.findElement(By.xpath(
                                "(//table[@id='LBG_EIM_CaseAssociatedCustomers_interactiveListTable']//tbody//tr//td[contains(@class,'CUSTOMER_NAME')]//a)["
                                        + k + "]"))
                        .click();
                Element.click(CustomersPage.tabAssociatedInformation, "AssociatedInformation");
                Element.click(CustomersPage.imgAddItem, "Add Item");
                Element.click(CustomersPage.link_AddPassport, "AddPassport");
                Element.enterText(CustomersPage.input_Number, "Number", Number);
                Element.selectByValue(CustomersPage.dropdownCountryOfIssue, "CountryOfIssue", CountryOfIssue);
                Element.click(CustomersPage.buttonPassportSave, "Save");

                Element.scrolldown();
                Element.click(CustomersPage.imgEditPassport, "EditPassport");
                assertEquals(Number, Element.getTextByValue(CustomersPage.input_Number));
                Constants.number1 = Number;
                assertEquals(CountryOfIssue, Element.getTextByValue(CustomersPage.editDropdownCountryOfIssueSelected));
                Constants.country1 = CountryOfIssue;
                Element.click(CustomersPage.buttonPassportSave, "Save");

                break;
            }

        }

    }

    @When("^Add passport Details\"([^\"]*)\",\"([^\"]*)\" and Verify for other Party$")
    public void addPassportDetailsAndVerifyForOtherParty(String Number, String CountryOfIssue) throws Throwable {
        List<WebElement> elements = Element.getListOfAllElements(AssociatedPartiesPage.tableAssociatedParty);
        for (int k = 1; k <= elements.size(); k++) {
            String text = driver.findElement(By.xpath(
                            "(//table[contains(@id,'LBG_EIM_Case_OtherAssociatedParties_interactiveListTable')]//tbody//tr//td[contains(@class,'ASSOCIATED_PARTY_NAME')]//a)["
                                    + k + "]"))
                    .getText();
            if (!text.equalsIgnoreCase(Constants.mainSubject)) {
                driver.findElement(By.xpath(
                                "(//table[contains(@id,'LBG_EIM_Case_OtherAssociatedParties_interactiveListTable')]//tbody//tr//td[contains(@class,'ASSOCIATED_PARTY_NAME')]//a)["
                                        + k + "]"))
                        .click();
                Element.click(CustomersPage.tabAssociatedInformation, "AssociatedInformation");
                Element.click(CustomersPage.imgAddItem, "Add Item");
                Element.click(CustomersPage.link_AddPassport, "AddPassport");
                Element.enterText(CustomersPage.input_Number, "Number", Number);
                Element.selectByValue(CustomersPage.dropdownCountryOfIssue, "CountryOfIssue", CountryOfIssue);
                Element.click(CustomersPage.buttonPassportSave, "Save");

                Element.scrolldown();
                Element.click(CustomersPage.imgEditPassport, "EditPassport");
                assertEquals(Number, Element.getTextByValue(CustomersPage.input_Number));
                Constants.number1 = Number;
                assertEquals(CountryOfIssue, Element.getTextByValue(CustomersPage.editDropdownCountryOfIssueSelected));
                Constants.country1 = CountryOfIssue;
                Element.click(CustomersPage.buttonPassportSave, "Save");

                break;
            }

        }

    }

    @Then("^Verify \"([^\"]*)\" is displayed in tree view$")
    public void verifyIsDisplayedInTreeView(String Number) throws Throwable {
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
    public void editPassportDetailsAndVerify(String Number, String CountryOfIssue) throws Throwable {
        Element.scrolldown();
        Element.click(CustomersPage.imgEditPassport, "EditPassport");
        driver.findElement(By.xpath("//input[@name='NUMBERID']")).clear();
        Element.select(CustomersPage.dropdownCountryOfIssue, "CountryOfIssue", CountryOfIssue);
        Element.enterText(CustomersPage.input_Number, "Number", Number);
        Element.click(CustomersPage.buttonPassportSave, "Save");
        Element.click(CustomersPage.imgEditPassport, "EditPassport");
        assertEquals(Number, Element.getTextByValue(CustomersPage.input_Number));
        assertEquals(CountryOfIssue, Element.getText(CustomersPage.editDropdownCountryOfIssueSelected));
        Element.click(CustomersPage.buttonPassportSave, "Save");
    }

    @Then("^Edit Passport Details\"([^\"]*)\",\"([^\"]*)\" and Verify error msg$")
    public void editPassportDetailsAndVerifyErrorMsg(String Number, String CountryOfIssue) throws Throwable {
        Element.scrolldown();
        Element.click(CustomersPage.imgEditPassport, "EditPassport");
        driver.findElement(By.xpath("//input[@name='NUMBERID']")).clear();
        Element.select(CustomersPage.dropdownCountryOfIssue, "CountryOfIssue", CountryOfIssue);
        Element.enterText(CustomersPage.input_Number, "Number", Number);
        Element.click(CustomersPage.buttonPassportSave, "Save");
        String text = Element.getText(CustomersPage.errorMsg);
        if (text.contains(
                "Passport Country of Issue/Nationality has been set as 'United Kingdom', the Passport Number should be defined with exactly 9 digits.")) {
            assertTrue(true);
        } else {
            assertTrue(false);
        }
    }

    @Then("^Verify mandatory fields in Address popup$")
    public void verifyMandatoryFieldsInAddressPopup() throws Throwable {
        Element.click(CustomersPage.tabAssociatedInformation, "AssociatedInformation");
        Element.click(CustomersPage.imgAddItem, "Add Item");
        Element.javaScriptClick(CustomersPage.buttonAddAddress, "Add Address");
        Element.javaScriptClick(CustomersPage.editSave, "Save");
        String text = Element.getText(CustomersPage.errorMsg);
        System.out.println(text);
        if (!text.contains("CFG-10021 - Address Line 1 is mandatory.")) {
            assertTrue(false);
        }
        if (!text.contains("CFG-10021 - Address Line 2 is mandatory.")) {
            assertTrue(false);
        }

        if (!text.contains("CFG-10021 - ZIP/Postal Code is mandatory.")) {
            assertTrue(false);
        }
        Constants.currentAddress = "";
        Constants.currentAddress1 = "";
        Constants.currentAddress2 = "";
    }

    @Then("^Verify AddressLineOne is mandatory$")
    public void verifyAddressLineOneIsMandatory() throws Throwable {
        Element.click(CustomersPage.tabAssociatedInformation, "AssociatedInformation");
        Element.click(CustomersPage.imgAddItem, "Add Item");
        Element.javaScriptClick(CustomersPage.buttonAddAddress, "Add Address");
        Element.enterText(CustomersPage.inputAddressLine2, "Address_line2", "AddressLine2");
        Element.enterText(CustomersPage.input_Zip, "Zip", "123321");
        Element.javaScriptClick(CustomersPage.editSave, "Save");
        String text = Element.getText(CustomersPage.errorMsg);
        System.out.println(text);
        if (!text.contains("Address Line 1 is mandatory.")) {
            assertTrue(false);
        }

    }

    @Then("^Verify AddressLineTwo is mandatory$")
    public void verifyAddressLineTwoIsMandatory() throws Throwable {
        Element.click(CustomersPage.tabAssociatedInformation, "AssociatedInformation");
        Element.click(CustomersPage.imgAddItem, "Add Item");
        Element.javaScriptClick(CustomersPage.buttonAddAddress, "Add Address");
        Element.enterText(CustomersPage.inputAddressLine1, "Address_line1", "AddressLine1");
        Element.enterText(CustomersPage.input_Zip, "Zip", "123321");

        Element.javaScriptClick(CustomersPage.editSave, "Save");
        String text = Element.getText(CustomersPage.errorMsg);
        if (!text.contains("CFG-10021 - Address Line 2 is mandatory.")) {
            assertTrue(false);
        }

    }

    @Then("^Verify Zip/postal code is mandatory$")
    public void verifyZipPostalCodeIsMandatory() throws Throwable {
        Element.click(CustomersPage.tabAssociatedInformation, "AssociatedInformation");
        Element.click(CustomersPage.imgAddItem, "Add Item");
        Element.javaScriptClick(CustomersPage.buttonAddAddress, "Add Address");
        Element.enterText(CustomersPage.inputAddressLine1, "Address_line1", "AddressLine1");
        Element.enterText(CustomersPage.inputAddressLine2, "Address_line2", "AddressLine2");
        Element.javaScriptClick(CustomersPage.editSave, "Save");
        String text = Element.getText(CustomersPage.errorMsg);
        if (!text.contains("CFG-10021 - ZIP/Postal Code is mandatory.")) {
            assertTrue(false);
        }

    }


    @Then("^Select \"([^\"]*)\" in CountryOfIssue and Verify Number Field is Nine Digit$")
    public void selectInCountryOfIssueAndVerifyNumberFieldIsNineDigit(String CountryOfIssue) throws Throwable {
        Element.click(CustomersPage.imgAddItem, "Add Item");
        Element.click(CustomersPage.link_AddPassport, "AddPassport");
        Element.select(CustomersPage.dropdownCountryOfIssue, "CountryOfIssue", CountryOfIssue);
        Element.enterText(CustomersPage.input_Number, "Number", "12345678");
        Element.click(CustomersPage.buttonPassportSave, "Save");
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
    public void verifyAndValuesPresentInAddressType(String arg1, String arg2, String arg3, String arg4,
                                                    String arg5, String arg6) throws Throwable {
        Element.click(CustomersPage.imgAddItem, "Add Item");
        Element.click(CustomersPage.buttonAddAddress, "Add Address");
        List<WebElement> elements = driver.findElements(By.xpath("//select[@name='ADDRESS_TYPE_CODE']//option"));
        String [] values = {arg1, arg2, arg3, arg4, arg5, arg6};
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
        Constants.type = "";
        Constants.type1 = "";
        Constants.type2 = "";
    }

    @When("^Add address details\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\"and \"([^\"]*)\"$")
    public void addAddressDetailsAnd(String CurrentAddress, String AddressLine1, String AddressLine2, String Zip, String Type) throws Throwable {
        Element.javaScriptClick(CustomersPage.imgAddItem, "Add Item");
        Element.javaScriptClick(CustomersPage.buttonAddAddress, "Add Address");

        Element.select(CustomersPage.dropdownCurrentAddress, "CurrentAddress", CurrentAddress);
        Element.enterText(CustomersPage.inputAddressLine1, "Address_line1", AddressLine1);
        Element.enterText(CustomersPage.inputAddressLine2, "Address_line2", AddressLine2);
        Element.enterText(CustomersPage.input_Zip, "Zip", Zip);
        Element.select(CustomersPage.dropdownAddAddressType, "Type", Type);
        Element.click(CustomersPage.editSave, "Save");

    }

    @Then("^Add address details\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\"and \"([^\"]*)\" & cancel$")
    public void addAddressDetailsAndCancel(String CurrentAddress, String AddressLine1, String AddressLine2, String Zip, String Type) throws Throwable {
        Element.click(CustomersPage.imgAddItem, "Add Item");
        Element.click(CustomersPage.buttonAddAddress, "Add Address");

        Element.select(CustomersPage.dropdownCurrentAddress, "CurrentAddress", CurrentAddress);
        Element.enterText(CustomersPage.inputAddressLine1, "Address_line1", AddressLine1);
        Element.enterText(CustomersPage.inputAddressLine2, "Address_line2", AddressLine2);
        Element.enterText(CustomersPage.input_Zip, "Zip", Zip);
        Element.select(CustomersPage.dropdownAddAddressType, "Type", Type);
        Element.javaScriptClick(CustomersPage.buttonCancel, "cancel");
        assertFalse(Element.isDisplayed(CustomersPage.editAddress));

    }


    @Then("^Verify the address detatils\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\"and \"([^\"]*)\" & AddressType ddn$")
    public void verifyTheAddressDetatilsAndAddressTypeDdn(String CurrentAddress, String AddressLine1, String AddressLine2, String Zip, String Type)
            throws Throwable {

        List<WebElement> list = Element.getListOfAllElements(CustomersPage.editAddress);
        String address = "";
        if (list.size() == 1) {
            Element.javaScriptClick(CustomersPage.editAddress, "edit");
            Constants.addressLineOne = AddressLine1;
        } else if (list.size() > 1) {
            Element.javaScriptClick(CustomersPage.editAddress, "edit");
            address = Element.getTextByValue(CustomersPage.inputAddressLine1).trim();
            if (!address.equals(AddressLine1)) {
                Element.javaScriptClick(CustomersPage.buttonCancel, "cancel");
                Element.javaScriptClickWebElement(driver.findElement(By.xpath("(//div[@id='dAddresses']//img)[2]")), "edit");
                //Element.javaScriptClickWebElement(list.get(1), "edit");

            }
            Constants.AddressLineOne1 = AddressLine1;
        }
        address = Element.getTextByValue(CustomersPage.inputAddressLine1).trim();
        assertEquals(AddressLine1, address);
        assertEquals(CurrentAddress, Element.getText(CustomersPage.editCurrentAddressSelected));
        assertEquals(Type, Element.getText(CustomersPage.editTypeSelected));
        String address2 = Element.getTextByValue(CustomersPage.inputAddressLine2).trim();
        String postalCode = Element.getTextByValue(CustomersPage.input_Zip).trim();
        assertEquals(AddressLine2, address2);
        assertEquals(Zip, postalCode);

        if (Constants.type.equals("")) {
            Constants.type = Type;
        } else if (Constants.type1.equals("")) {
            Constants.type1 = Type;
        } else {
            Constants.type2 = Type;
        }


        List<WebElement> elements = driver.findElements(By.xpath("//select[@name='ADDRESS_TYPE_CODE']//option"));
        String [] values = {"Accommodation", "Home", "Other", "Registered", "Trading", "Unknown"};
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
        Element.javaScriptClick(CustomersPage.editSave, "Save");
    }

    @When("^Add address details\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\"and \"([^\"]*)\" for other Customer$")
    public void addAddressDetailsAndForOtherCustomer(String CurrentAddress, String AddressLine1, String AddressLine2, String zip, String Type)
            throws Throwable {
        List<WebElement> elements = Element.getListOfAllElements(CustomersPage.list_CustomersName);
        for (int k = 1; k <= elements.size(); k++) {
            String text = driver.findElement(By.xpath(
                            "(//table[@id='LBG_EIM_CaseAssociatedCustomers_interactiveListTable']//tbody//tr//td[contains(@class,'CUSTOMER_NAME')]//a)["
                                    + k + "]"))
                    .getText();
            // System.out.println(text);
            if (!text.equalsIgnoreCase(Constants.mainSubject)) {
                driver.findElement(By.xpath(
                                "(//table[@id='LBG_EIM_CaseAssociatedCustomers_interactiveListTable']//tbody//tr//td[contains(@class,'CUSTOMER_NAME')]//a)["
                                        + k + "]"))
                        .click();

                Element.click(CustomersPage.tabAssociatedInformation, "AssociatedInformation");
                Element.click(CustomersPage.imgAddItem, "Add Item");
                Element.click(CustomersPage.buttonAddAddress, "Add Address");

                Element.select(CustomersPage.dropdownCurrentAddress, "CurrentAddress", CurrentAddress);
                Element.enterText(CustomersPage.inputAddressLine1, "Address_line1", AddressLine1);
                Element.enterText(CustomersPage.inputAddressLine2, "Address_line2", AddressLine2);
                Element.enterText(CustomersPage.input_Zip, "Zip", zip);
                Element.select(CustomersPage.dropdownAddAddressType, "Type", Type);
                Element.click(CustomersPage.editSave, "Save");
                // Element.click(CustomersPage.back_Arrow, "BackArrow");
                // Element.scrolldown();
                break;
            }

        }

    }

    @When("^Add address details\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\"and \"([^\"]*)\" for other Party$")
    public void addAddressDetailsAndForOtherParty(String CurrentAddress, String AddressLine1, String AddressLine2, String zip, String Type)
            throws Throwable {
        List<WebElement> elements = Element.getListOfAllElements(AssociatedPartiesPage.tableAssociatedParty);
        for (int k = 1; k <= elements.size(); k++) {
            String text = driver.findElement(By.xpath(
                            "(//table[contains(@id,'LBG_EIM_Case_OtherAssociatedParties_interactiveListTable')]//tbody//tr//td[contains(@class,'ASSOCIATED_PARTY_NAME')]//a)["
                                    + k + "]"))
                    .getText();
            // System.out.println(text);
            if (!text.equalsIgnoreCase(Constants.mainSubject)) {
                Element.scrolldown();
                driver.findElement(By.xpath("(//table[contains(@id,'LBG_EIM_Case_OtherAssociatedParties_interactiveListTable')]//tbody//tr//td[contains(@class,'ASSOCIATED_PARTY_NAME')]//a)[" + k + "]")).click();

                Element.click(CustomersPage.tabAssociatedInformation, "AssociatedInformation");
                Element.click(CustomersPage.imgAddItem, "Add Item");
                Element.click(CustomersPage.buttonAddAddress, "Add Address");

                Element.select(CustomersPage.dropdownCurrentAddress, "CurrentAddress", CurrentAddress);
                Element.enterText(CustomersPage.inputAddressLine1, "Address_line1", AddressLine1);
                Element.enterText(CustomersPage.inputAddressLine2, "Address_line2", AddressLine2);
                Element.enterText(CustomersPage.input_Zip, "Zip", zip);
                Element.select(CustomersPage.dropdownAddAddressType, "Type", Type);
                Element.click(CustomersPage.editSave, "Save");
                break;
            }

        }

    }


    @Then("^Verify the address detatils\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\"and \"([^\"]*)\" & \"([^\"]*)\",\"([^\"]*)\" and \"([^\"]*)\" in Current address ddn$")
    public void verifyTheAddressDetatilsAndAndInCurrentAddressDdn(String CurrentAddress, String AddressLine1,
                                                                  String AddressLine2, String zip, String Type, String Yes, String No, String Unknown) throws Throwable {
        List<WebElement> list = Element.getListOfAllElements(CustomersPage.editAddress);
        String address = "";
        if (list.size() == 1) {
            Element.javaScriptClick(CustomersPage.editAddress, "edit");
            address = Element.getTextByValue(CustomersPage.inputAddressLine1).trim();
            Constants.addressLineOne = address;
            Constants.addressLineTwo = AddressLine2;
            Constants.number = zip;
        } else if (list.size() > 1) {
            Element.javaScriptClick(CustomersPage.editAddress, "edit");
            address = Element.getTextByValue(CustomersPage.inputAddressLine1).trim();
            if (!address.equals(AddressLine1)) {
                Element.javaScriptClick(CustomersPage.buttonCancel, "cancel");
                Element.javaScriptClickWebElement(driver.findElement(By.xpath("(//div[@id='dAddresses']//img)[2]")), "edit");
                //Element.javaScriptClickWebElement(list.get(1), "edit");
                address = Element.getTextByValue(CustomersPage.inputAddressLine1).trim();
            }
            Constants.AddressLineOne1 = address;

        }
        if (Constants.currentAddress.equals("")) {
            Constants.currentAddress = CurrentAddress;
            System.out.println("CurrentAddress :" + Constants.currentAddress);
        } else if (Constants.currentAddress1.equals("")) {
            Constants.currentAddress1 = CurrentAddress;
            System.out.println("CurrentAddress1 :" + Constants.currentAddress1);
        } else {
            Constants.currentAddress2 = CurrentAddress;
            System.out.println("CurrentAddress2 :" + Constants.currentAddress2);
        }
        assertEquals(AddressLine1, address);
        assertEquals(CurrentAddress, Element.getText(CustomersPage.editCurrentAddressSelected));
        String address2 = Element.getTextByValue(CustomersPage.inputAddressLine2).trim();
        String postalCode = Element.getTextByValue(CustomersPage.input_Zip).trim();

        assertEquals(AddressLine2, address2);
        assertEquals(zip, postalCode);
        assertEquals(Type, Element.getText(CustomersPage.editTypeSelected));
        List<WebElement> elements = driver.findElements(By.xpath("//select[@name='CURRENTADDRESS']//option"));
        String [] values = {Yes, No, Unknown};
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
        Element.javaScriptClick(CustomersPage.editSave, "Save");

    }


    @Then("^In Edit screen Verify mandatory fields$")
    public void inEditScreenVerifyMandatoryFields() throws Throwable {
        Element.javaScriptClick(CustomersPage.editAddress, "edit");
        Element.clearText(CustomersPage.inputAddressLine1);
        Element.clearText(CustomersPage.inputAddressLine2);
        Element.clearText(CustomersPage.input_Zip);
        Element.javaScriptClick(CustomersPage.editSave, "Save");
        String text = Element.getText(CustomersPage.errorMsg);
        if (!text.contains("Address Line 1 is mandatory.")) {
            assertTrue(false);
        }
        if (!text.contains("Address Line 2 is mandatory.")) {
            assertTrue(false);
        }

        if (!text.contains("ZIP/Postal Code is mandatory.")) {
            assertTrue(false);
        }


    }

    @Then("^In Edit screen Verify AddressLineOne is mandatory$")
    public void inEditScreenVerifyAddressLineOneIsMandatory() throws Throwable {
        Element.javaScriptClick(CustomersPage.editAddress, "edit");
        Element.clearText(CustomersPage.inputAddressLine1);
        Element.javaScriptClick(CustomersPage.editSave, "Save");
        String text = Element.getText(CustomersPage.errorMsg);
        if (text.contains("Address Line 1 is mandatory")) {
            assertTrue(true);
        } else {
            assertTrue(false);
        }

    }

    @Then("^In Edit screen Verify AddressLineTwo is mandatory$")
    public void inEditScreenVerifyAddressLineTwoIsMandatory() throws Throwable {
        Element.javaScriptClick(CustomersPage.editAddress, "edit");
        Element.clearText(CustomersPage.inputAddressLine2);
        Element.javaScriptClick(CustomersPage.editSave, "Save");
        String text = Element.getText(CustomersPage.errorMsg);
        if (text.contains("Address Line 2 is mandatory.")) {
            assertTrue(true);
        } else {
            assertTrue(false);
        }

    }

    @Then("^In Edit screen Verify Zip/postal code is mandatory$")
    public void inEditScreenVerifyZipPostalCodeIsMandatory() throws Throwable {
        Element.javaScriptClick(CustomersPage.editAddress, "edit");
        Element.clearText(CustomersPage.input_Zip);
        Element.javaScriptClick(CustomersPage.editSave, "Save");
        String text = Element.getText(CustomersPage.errorMsg);
        if (text.contains("ZIP/Postal Code is mandatory.")) {
            assertTrue(true);
        } else {
            assertTrue(false);
        }


    }


    @SuppressWarnings("deprecation")
    @Then("^verify \"([^\"]*)\" is not present in tree view$")
    public void verifyIsNotPresentInTreeView(String Type) throws Throwable {
        List<WebElement> list = Element.getListOfAllElements(CustomersPage.Address_treeView);
        for (int i = 0; i < list.size(); i++) {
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
    public void editAddressDetaiilsAnd(String CAddress, String ALine1, String AddressLineTwo, String Zip, String Type, String AddressLine1) throws Throwable {
        List<WebElement> list = Element.getListOfAllElements(CustomersPage.editAddress);
        String address = "";
        if (list.size() == 1) {
            Element.javaScriptClick(CustomersPage.editAddress, "edit");

        } else if (list.size() > 1) {
            Element.javaScriptClick(CustomersPage.editAddress, "edit");
            address = Element.getTextByValue(CustomersPage.inputAddressLine1).trim();
            if (!address.equals(AddressLine1)) {
                Element.javaScriptClick(CustomersPage.buttonCancel, "cancel");
                Element.javaScriptClickWebElement(driver.findElement(By.xpath("(//div[@id='dAddresses']//img)[2]")), "edit");
            }

        }

        Element.isDisplayed(CustomersPage.dropdownCurrentAddress);
        Element.select(CustomersPage.dropdownCurrentAddress, "CurrentAddress", CAddress);
        Element.enterText(CustomersPage.edit_line1, "AddressLine1", ALine1);
        Element.enterText(CustomersPage.inputAddressLine2, "Address_line2", AddressLineTwo);
        Element.enterText(CustomersPage.input_Zip, "Zip", Zip);
        Element.select(CustomersPage.edit_Type, "Type", Type);
        Element.javaScriptClick(CustomersPage.editSave, "Save");
    }

    @When("^link a New Case\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\"$")
    public void linkANewCase(String TypeSubType, String caseDescription, String Consent) throws Throwable {
        Element.scrolldown();
        Element.click(CustomersPage.btn_create_New_Case_On_Customer, "Link A Case");
        Element.enterText(CreateCasePage.textAreaCaseDescription1, "Enter Case Description", caseDescription);
        Element.select(CreateCasePage.dropdownTypeSubType, "Select Domain Id", TypeSubType);
        Element.click(CreateCasePage.buttonContinue, "Click Continue");
        Element.select(CreateCasePage.dropdownConsent, "Consent Type", Consent);

        Element.click(CreateCasePage.buttonSave, "Click Save");
    }

    @Then("^verify \"([^\"]*)\",\"([^\"]*)\" and \"([^\"]*)\" Present in Current Address$")
    public void verifyAndPresentInCurrentAddress(String Yes, String No, String Unknown) throws Throwable {

        Element.click(CustomersPage.imgAddItem, "Add Item");
        Element.click(CustomersPage.buttonAddAddress, "Add Address");
        List<WebElement> elements = driver.findElements(By.xpath("//select[@name='CURRENTADDRESS']//option"));
        String [] values = {Yes, No, Unknown};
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
        Element.javaScriptClick(CustomersPage.editSave, "Save");
    }

    @Then("^Verify mandatory field in Email address popup$")
    public void verifyMandatoryFieldInEmailAddressPopup() throws Throwable {
        Element.click(CustomersPage.tabAssociatedInformation, "AssociatedInformation");
        Element.click(CustomersPage.imgAddItem, "Add Item");
        Element.click(CustomersPage.link_AddEmail, "Add Email");
        Element.javaScriptClick(CustomersPage.editSave, "Save");
        String text = Element.getText(CustomersPage.errorMsg);
        if (text.contains("Email Address is mandatory.")) {
            assertTrue(true);
        } else {
            assertTrue(false);
        }

    }

    @When("^Verify EmailAddress CurrentAddress EmailType ValidTo Cancel Save & validfrom fields are present$")
    public void verifyEmailAddressCurrentAddressEmailTypeValidToCancelSaveValidfromFieldsArePresent() throws Throwable {
        Element.click(CustomersPage.tabAssociatedInformation, "AssociatedInformation");
        Element.click(CustomersPage.imgAddItem, "Add Item");
        Element.click(CustomersPage.link_AddEmail, "Add Email");
        boolean email = Element.isDisplayed(CustomersPage.inputEmail);
        boolean currentAddress = Element.isDisplayed(CustomersPage.dropdown_CurrentAddressEmail);
        boolean type = Element.isDisplayed(CustomersPage.dropdown_EmailType);
        boolean from = Element.isDisplayed(CustomersPage.input_ValidFrom);
        boolean to = Element.isDisplayed(CustomersPage.input_ValidTo);
        boolean save = Element.isDisplayed(CustomersPage.editSave);
        boolean cancel = Element.isDisplayed(CustomersPage.buttonCancel);
        System.out.println(email + " " + currentAddress + "" + type + "" + from + "" + to + "" + save + "" + cancel);
        assertTrue(email && currentAddress && type && from && to && save && cancel);
        Element.javaScriptClick(CustomersPage.buttonCancel, "cancel");

    }

    @Then("^verify err msg for invalid \"([^\"]*)\"$")
    public void verifyErrMsgForInvalid(String email) throws Throwable {
        Element.click(CustomersPage.tabAssociatedInformation, "AssociatedInformation");
        Element.click(CustomersPage.imgAddItem, "Add Item");
        Element.click(CustomersPage.link_AddEmail, "Add Email");
        Element.enterText(CustomersPage.inputEmail, "Email", email);
        Element.javaScriptClick(CustomersPage.editSave, "Save");
        String error = "WRN5605 - Address should contain an '@' sign and a standard email address format.";
        if (!Element.getText(CustomersPage.errorMsg).contains(error)) {
            assertTrue(false);
        }
    }


    @Then("^Verify \"([^\"]*)\" address field is not accepting more than (\\d+) characters$")
    public void verifyAddressFieldIsNotAcceptingMoreThanCharacters(String email, int limit) throws Throwable {
        Element.click(CustomersPage.tabAssociatedInformation, "AssociatedInformation");
        Element.click(CustomersPage.imgAddItem, "Add Item");
        Element.click(CustomersPage.link_AddEmail, "Add Email");
        if (email.length() == limit) {
            email = email + "m";
            Element.enterText(CustomersPage.inputEmail, "Email", email);
        }
        Element.javaScriptClick(CustomersPage.editSave, "Save");
        Element.scrolldown();
        Element.click(CustomersPage.editEmail, "Edit email");
        String text = driver.findElement(By.xpath("//input[@name='EMAIL']")).getAttribute("value");
        if (text.length() == limit) {
            assertTrue(true);
        } else {
            assertFalse(false);
        }
        Element.javaScriptClick(CustomersPage.editSave, "Save");

    }

    @When("^Add \"([^\"]*)\" Address$")
    public void addAddress(String email) throws Throwable {
        Element.click(CustomersPage.tabAssociatedInformation, "AssociatedInformation");
        Element.click(CustomersPage.imgAddItem, "Add Item");
        Element.click(CustomersPage.link_AddEmail, "Add Email");
        Element.enterText(CustomersPage.inputEmail, "Email", email);
        Element.javaScriptClick(CustomersPage.editSave, "Save");
    }


    @Then("^Verify \"([^\"]*)\" is present in Edit Email Address$")
    public void verifyIsPresentInEditEmailAddress(String arg1) throws Throwable {
        Element.scrolldown();
        Element.click(CustomersPage.editEmail, "Edit email");
        assertEquals(arg1, Element.getTextByValue(CustomersPage.inputEmail));
        Element.javaScriptClick(CustomersPage.editSave, "Save");
    }

    @Then("^Verify \"([^\"]*)\" is present in Edit NIN$")
    public void verifyIsPresentInEditNIN(String arg1) throws Throwable {
        Element.scrolldown();
        Element.click(CustomersPage.editOtherStd, "Edit OtherStd");
        assertEquals(arg1, Element.getTextByValue(CustomersPage.input_InformationValue));
        Element.javaScriptClick(CustomersPage.editSave, "Save");

    }

    @When("^Update invalid \"([^\"]*)\" and verify error msg$")
    public void updateInvalidAndVerifyErrorMsg(String NIN) throws Throwable {
        Element.scrolldown();
        Element.javaScriptClick(CustomersPage.editOtherStd, "Edit OtherStd");
        Element.select(CustomersPage.dropdownInformationType, "InformationType", "National Insurance Number");
        Element.clearText(CustomersPage.input_InformationValue);
        Element.enterText(CustomersPage.input_InformationValue, "NIN", NIN);
        Element.javaScriptClick(CustomersPage.buttonOtherStandardSave, "Save");
        String error = Element.getText(CustomersPage.errorMsg);
        if (!error.contains("WRN5607 - Invalid NI Number provided. A NI Number cannot exceed 9 characters and must be uppercase alphanumeric.")) {
            assertTrue(false);
        }


    }

    @When("^Update valid \"([^\"]*)\"$")
    public void updateValid(String NIN) throws Throwable {
        Element.scrolldown();
        Element.javaScriptClick(CustomersPage.editOtherStd, "Edit OtherStd");
        Element.select(CustomersPage.dropdownInformationType, "InformationType", "National Insurance Number");
        Element.clearText(CustomersPage.input_InformationValue);
        Element.enterText(CustomersPage.input_InformationValue, "NIN", NIN);
        Element.javaScriptClick(CustomersPage.buttonOtherStandardSave, "Save");
        Constants.number = NIN;
    }


    @When("^Edit Email Address\"([^\"]*)\"$")
    public void editEmailAddress(String email) throws Throwable {
        Element.scrolldown();
        Element.javaScriptClick(CustomersPage.editEmail, "Edit email");
        Element.clearText(CustomersPage.inputEmail);
        Element.isDisplayed(CustomersPage.inputEmail);
        Element.enterText(CustomersPage.inputEmail, "Email", email);
        //Element.IsDisplayed(CustomersPage.edit_Save);
        Element.click(CustomersPage.editSave, "Save");
        Constants.email = email;

    }

    @When("^Delete existing data$")
    public void deleteExistingData() throws Throwable {
        Element.click(CustomersPage.tabAssociatedInformation, "AssociatedInformation");
        List<WebElement> list = driver.findElements(By.xpath("//img[@class='ab-image popupImg']"));
        int n = 1;
        for (int i = 0; i < list.size(); i++) {
            try {
                driver.findElement(By.xpath("(//img[@class='ab-image popupImg'])[" + n + "]")).click();
                visibilityOfElement(CustomersPage.editDelete);
                Element.javaScriptClick(CustomersPage.editDelete, "Delete");

            } catch (Exception e) {
                n = n + 1;
                Element.click(CustomersPage.linkClose, "close");
            }
        }

    }

    @When("^Delete existing data after link$")
    public void deleteExistingDataAfterLink() throws Throwable {
        try {


            Element.scrolldown();
            List<WebElement> elements = Element.getListOfAllElements(CustomersPage.list_CustomersName);
            for (int k = 1; k <= elements.size() + 1; k++) {
                String text = driver.findElement(By.xpath(
                                "(//table[contains(@id,'LBG_EIM_CaseAssociatedCustomers_interactiveListTable')]//tbody//tr//td[contains(@class,'CUSTOMER_NAME')]//a)["
                                        + k + "]"))
                        .getText();
                System.out.println(text);
                if (!text.equalsIgnoreCase(Constants.mainSubject)) {
                    driver.findElement(By.xpath(
                                    "(//table[contains(@id,'LBG_EIM_CaseAssociatedCustomers_interactiveListTable')]//tbody//tr//td[contains(@class,'CUSTOMER_NAME')]//a)["
                                            + k + "]"))
                            .click();

                    Element.click(CustomersPage.tabAssociatedInformation, "AssociatedInformation");
                    List<WebElement> list = driver.findElements(By.xpath("//img[@class='ab-image popupImg']"));
                    int n = 1;
                    for (int i = 0; i < list.size(); i++) {
                        try {
                            driver.findElement(By.xpath("(//img[@class='ab-image popupImg'])[" + n + "]")).click();
                            visibilityOfElement(CustomersPage.editDelete);
                            Element.javaScriptClick(CustomersPage.editDelete, "Delete");

                        } catch (Exception e) {
                            n = n + 1;
                            Element.click(CustomersPage.linkClose, "close");
                        }
                    }
                    Element.click(CustomersPage.backArrow, "backarrow");
                    Element.scrolldown();

                }
            }
        } catch (Exception e) {
            System.out.println("Not Deleted");
        }

    }

    @Then("^verify Email is present in tree view \"([^\"]*)\"$")
    public void verifyEmailIsPresentInTreeView(String email) throws Throwable {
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
    public void getTheGenderValueInBothCustomers() throws Throwable {
        Element.scrolldown();
        List<WebElement> elements = Element.getListOfAllElements(CustomersPage.list_CustomersName);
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
            Element.javaScriptClick(CustomersPage.tabBiographicalSummary, "Bio");
            Element.scrolldown();
            String gender = driver.findElement(By.xpath("//span[contains(@class,'BioSummary_gender')]//span"))
                    .getText();

            if (text.equalsIgnoreCase(Constants.mainSubject)) {
                Constants.genderByValue1 = gender.trim();
            } else {
                Constants.genderByValue2 = gender.trim();
            }

            Element.click(CustomersPage.backArrow, "backarrow");

        }

        System.out.println("Gender=" + Constants.genderByValue2 + "Gender=" + Constants.genderByValue1);
    }

    @Then("^Verify mandatory fields in PhoneNumber popup$")
    public void verifyMandatoryFieldsInPhoneNumberPopup() throws Throwable {
        Element.click(CustomersPage.tabAssociatedInformation, "AssociatedInformation");
        Element.click(CustomersPage.imgAddItem, "Add Item");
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
    public void verifyIsNotPresentInPhoneTreeView(String NumberType) throws Throwable {

        List<WebElement> list = Element.getListOfAllElements(CustomersPage.PhoneTreeView);
        for (int i = 0; i < list.size(); i++) {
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
    public void verifyIsNotPresentInDlTreeView(String NumberType) throws Throwable {

        List<WebElement> list = Element.getListOfAllElements(CustomersPage.DLTreeView);
        for (int i = 0; i < list.size(); i++) {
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
    public void addPhoneNumberDetails(String Number, String PersonalBusiness, String NumberType)
            throws Throwable {
        Element.click(CustomersPage.imgAddItem, "Add Item");
        Element.click(CustomersPage.Button_addPhoneNumber, "Add Number");
        Element.enterText(CustomersPage.input_phonenumber, "Number", Number);
        Element.select(CustomersPage.dropdown_Num_perBus, "Address_line1", PersonalBusiness);
        Element.select(CustomersPage.dropdownEditNumberType, "NumberType", NumberType);
        Element.javaScriptClick(CustomersPage.edit_PhoneSave, "Save");

    }

    @When("^Add PhoneNumber details\"([^\"]*)\",\"([^\"]*)\"and \"([^\"]*)\" for other Customer$")
    public void addPhoneNumberDetailsAndForOtherCustomer(String Number, String PersonalBusiness,
                                                         String NumberType) throws Throwable {

        List<WebElement> elements = Element.getListOfAllElements(CustomersPage.list_CustomersName);
        for (int k = 1; k <= elements.size(); k++) {
            String text = driver.findElement(By.xpath(
                            "(//table[@id='LBG_EIM_CaseAssociatedCustomers_interactiveListTable']//tbody//tr//td[contains(@class,'CUSTOMER_NAME')]//a)["
                                    + k + "]"))
                    .getText();
            if (!text.equalsIgnoreCase(Constants.mainSubject)) {
                driver.findElement(By.xpath(
                                "(//table[@id='LBG_EIM_CaseAssociatedCustomers_interactiveListTable']//tbody//tr//td[contains(@class,'CUSTOMER_NAME')]//a)["
                                        + k + "]"))
                        .click();

                Element.click(CustomersPage.tabAssociatedInformation, "AssociatedInformation");
                Element.click(CustomersPage.imgAddItem, "Add Item");
                Element.click(CustomersPage.Button_addPhoneNumber, "Add Number");
                Element.enterText(CustomersPage.input_phonenumber, "Number", Number);
                Element.select(CustomersPage.dropdown_Num_perBus, "Address_line1", PersonalBusiness);
                Element.select(CustomersPage.dropdownEditNumberType, "NumberType", NumberType);
                Element.javaScriptClick(CustomersPage.edit_PhoneSave, "Save");

                break;
            }

        }

    }

    @When("^Add PhoneNumber details\"([^\"]*)\",\"([^\"]*)\"and \"([^\"]*)\" for other Party$")
    public void addPhoneNumberDetailsAndForOtherParty(String Number, String PersonalBusiness, String NumberType)
            throws Throwable {
        List<WebElement> elements = Element.getListOfAllElements(AssociatedPartiesPage.tableAssociatedParty);
        for (int k = 1; k <= elements.size(); k++) {
            String text = driver.findElement(By.xpath(
                            "(//table[contains(@id,'LBG_EIM_Case_OtherAssociatedParties_interactiveListTable')]//tbody//tr//td[contains(@class,'ASSOCIATED_PARTY_NAME')]//a)["
                                    + k + "]"))
                    .getText();
            // System.out.println(text);
            if (!text.equalsIgnoreCase(Constants.mainSubject)) {
                driver.findElement(By.xpath(
                                "(//table[contains(@id,'LBG_EIM_Case_OtherAssociatedParties_interactiveListTable')]//tbody//tr//td[contains(@class,'ASSOCIATED_PARTY_NAME')]//a)["
                                        + k + "]"))
                        .click();

                Element.click(CustomersPage.tabAssociatedInformation, "AssociatedInformation");
                Element.click(CustomersPage.imgAddItem, "Add Item");
                Element.click(CustomersPage.Button_addPhoneNumber, "Add Number");
                Element.enterText(CustomersPage.input_phonenumber, "Number", Number);
                Element.select(CustomersPage.dropdown_Num_perBus, "Address_line1", PersonalBusiness);
                Element.select(CustomersPage.dropdownEditNumberType, "NumberType", NumberType);
                Element.javaScriptClick(CustomersPage.edit_PhoneSave, "Save");

                break;
            }

        }

    }

    @Then("^Verify the PhoneNumber detatils\"([^\"]*)\",\"([^\"]*)\"and \"([^\"]*)\" & \"([^\"]*)\",\"([^\"]*)\" present in Edit Screen$")
    public void verifyThePhoneNumberDetatilsAndPresentInEditScreen(String Number, String PersonalBusiness,
                                                                   String NumberType, String Fixed, String Mobile) throws Throwable {
        List<WebElement> list = Element.getListOfAllElements(CustomersPage.editPhone);
        String number = "";
        if (list.size() == 1) {
            Element.javaScriptClick(CustomersPage.editPhone, "edit");
            number = Element.getTextByValue(CustomersPage.input_phonenumber).trim();
        } else if (list.size() > 1) {
            Element.javaScriptClick(CustomersPage.editPhone, "edit");
            number = Element.getTextByValue(CustomersPage.input_phonenumber).trim();
            if (!number.equals(Number)) {
                Element.javaScriptClick(CustomersPage.buttonCancel, "cancel");
                Element.javaScriptClickWebElement(list.get(1), "edit");
                number = Element.getTextByValue(CustomersPage.input_phonenumber).trim();
            }
        }
        assertEquals(Number, number);
        assertEquals(PersonalBusiness, Element.getText(CustomersPage.PersonalorBusiness_Selected));
        assertEquals(NumberType, Element.getText(CustomersPage.numberTypeSelected));
        if (Constants.type.equals("")) {
            Constants.type = NumberType;
        } else if (Constants.type1.equals("")) {
            Constants.type1 = NumberType;
        } else {
            Constants.type2 = NumberType;
        }
        List<WebElement> elements = driver.findElements(AssociatedPartiesPage.dropdownNumberType);
        String [] values = {Fixed, Mobile};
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
    public void verifyMandatoryFieldsAndPresentInNumbertype(String Fixed, String Mobile) throws Throwable {
        Element.click(CustomersPage.imgAddItem, "Add Item");
        Element.click(CustomersPage.Button_addPhoneNumber, "Add Phone");
        List<WebElement> elements = driver.findElements(AssociatedPartiesPage.dropdownNumberType);
        String [] values = {Fixed, Mobile};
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
        Constants.type = "";
        Constants.type1 = "";
        Constants.type2 = "";

    }

    @Then("^Verify\"([^\"]*)\",\"([^\"]*)\" and \"([^\"]*)\" is present in InformationType$")
    public void verifyAndIsPresentInInformationType(String CarRegistration, String NationalHealthServiceNumber,
                                                    String PassIDNumber) throws Throwable {
        Element.javaScriptClick(CustomersPage.imgAddItem, "Add Item");
        Element.javaScriptClick(CustomersPage.linkAddOtherStandard, "OtherStandard");
        List<WebElement> elements = driver.findElements(By.xpath("//select[@name='STYPE']//option"));
        String [] values = {CarRegistration, NationalHealthServiceNumber, PassIDNumber};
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
        Element.javaScriptClick(CustomersPage.buttonOtherStandardSave, "Save");
    }

    @When("^Add \"([^\"]*)\" and \"([^\"]*)\"$")
    public void addAnd(String InformationType, String Value) throws Throwable {
        Element.click(CustomersPage.imgAddItem, "Add Item");
        Element.click(CustomersPage.linkAddOtherStandard, "OtherStandard");
        Element.select(CustomersPage.dropdownInformationType, "InformationType", InformationType);
        Element.enterText(CustomersPage.input_InformationValue, "value", Value);
        Constants.email = Value;
        Element.javaScriptClick(CustomersPage.buttonOtherStandardSave, "Save");

    }

    @Then("^Verify \"([^\"]*)\" is present in NIN tree view$")
    public void verifyIsPresentInNINTreeView(String NIN) throws Throwable {
        Element.scrolldown();
        String text = Element.getText(CustomersPage.treeView_OtherStd);
        if (text.contains(NIN)) {
            assertTrue(true);
        } else {
            assertTrue(false);

        }

    }


    @Then("^Add \"([^\"]*)\" and \"([^\"]*)\" click cancel & verify value is not saved$")
    public void addAndClickCancelVerifyValueIsNotSaved(String InformationType, String Value) throws Throwable {
        Element.click(CustomersPage.imgAddItem, "Add Item");
        Element.click(CustomersPage.linkAddOtherStandard, "OtherStandard");
        Element.select(CustomersPage.dropdownInformationType, "InformationType", InformationType);
        Element.enterText(CustomersPage.input_InformationValue, "value", Value);
        Element.javaScriptClick(CustomersPage.buttonCancel, "cancel");
        assertFalse(Element.isDisplayed(CustomersPage.treeView_OtherStd));


    }


    @Then("^Verify NationalInsuranceNumber is mandatory$")
    public void verifyNationalInsuranceNumberIsMandatory() throws Throwable {
        Element.click(CustomersPage.imgAddItem, "Add Item");
        Element.click(CustomersPage.linkAddOtherStandard, "OtherStandard");
        Element.select(CustomersPage.dropdownInformationType, "InformationType", "National Insurance Number");
        Element.clearText(CustomersPage.input_InformationValue);
        Element.javaScriptClick(CustomersPage.buttonOtherStandardSave, "Save");
        String error = Element.getText(CustomersPage.errorMsg);
        if (!error.contains("CFG-10021 - Information Value is mandatory.")) {
            assertTrue(false);
        }

    }

    @Then("^Verify error message for invalid\"([^\"]*)\"$")
    public void verifyErrorMessageForInvalid(String Value) throws Throwable {
        Element.click(CustomersPage.imgAddItem, "Add Item");
        Element.click(CustomersPage.linkAddOtherStandard, "OtherStandard");
        Element.select(CustomersPage.dropdownInformationType, "InformationType", "National Insurance Number");
        Element.enterText(CustomersPage.input_InformationValue, "value", Value);
        Element.javaScriptClick(CustomersPage.buttonOtherStandardSave, "Save");
        String error = Element.getText(CustomersPage.errorMsg);
        if (!error.contains("WRN5607 - Invalid NI Number provided. A NI Number cannot exceed 9 characters and must be uppercase alphanumeric.")) {
            assertTrue(false);
        }

    }


    @Then("^verify error msg for incorrect \"([^\"]*)\" and \"([^\"]*)\"$")
    public void verifyErrorMsgForIncorrectAnd(String InformationType, String Value) throws Throwable {
        Element.click(CustomersPage.imgAddItem, "Add Item");
        Element.click(CustomersPage.linkAddOtherStandard, "OtherStandard");
        Element.select(CustomersPage.dropdownInformationType, "InformationType", InformationType);
        Element.enterText(CustomersPage.input_InformationValue, "value", Value);
        Element.javaScriptClick(CustomersPage.buttonOtherStandardSave, "Save");
        String error = Element.getText(CustomersPage.errorMsg);
        if (!error.contains("WRN5604 - Information Value must not contain strings 'http(s)://', 'ftp(s)://' or 'file://'. Information Value must not exceed 100 characters.")) {
            assertTrue(false);
        }
    }


    @Then("^verify max length of Information value field is (\\d+)$")
    public void verifyMaxLengthOfInformationValueFieldIs(int limit) throws Throwable {
        Element.click(CustomersPage.imgAddItem, "Add Item");
        Element.click(CustomersPage.linkAddOtherStandard, "OtherStandard");
        Element.select(CustomersPage.dropdownInformationType, "InformationType", "Website Address");
        String value = "Lorem ipsum dolor sit amet, consectetuer adipiscing elit. Aenean commodo ligula eget dolor. Aenean ma";
        if (value.length() > limit) {
            Element.enterText(CustomersPage.input_InformationValue, "value", value);
            Element.click(CustomersPage.buttonOtherStandardSave, "Save");
        }
        Element.javaScriptClick(CustomersPage.editOtherStd, "OtherStandard");
        String value2 = Element.getTextByValue(CustomersPage.input_InformationValue);
        if (value2.length() != limit) {
            assertTrue(false);
        }
        Element.javaScriptClick(CustomersPage.editDelete, "delete");
    }

    @Then("^Edit \"([^\"]*)\" & verify error msg$")
    public void editAndVerifyErrorMsg(String Value) throws Throwable {
        Element.javaScriptClick(CustomersPage.editOtherStd, "OtherStandard");
        Element.clearText(CustomersPage.input_InformationValue);
        Element.enterText(CustomersPage.input_InformationValue, "value", Value);
        Element.click(CustomersPage.buttonOtherStandardSave, "Save");
        String error = Element.getText(CustomersPage.errorMsg);
        if (!error.contains("WRN5604 - Information Value must not contain strings 'http(s)://', 'ftp(s)://' or 'file://'. Information Value must not exceed 100 characters.")) {
            assertTrue(false);
        }

    }


    @Then("^Verify \"([^\"]*)\" is present in IdType under OtherIdentification\"([^\"]*)\"$")
    public void verifyIsPresentInIdTypeUnderOtherIdentification(String arg1, String CustomerType)
            throws Throwable {
        if (CustomerType.equalsIgnoreCase("Personal")) {
            Element.click(CustomersPage.imgAddItem, "Add Item");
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

            Element.click(CustomersPage.editSave, "Save");
        }
    }

    @When("^Add\"([^\"]*)\",\"([^\"]*)\" and \"([^\"]*)\" in OtherIdentification\"([^\"]*)\"$")
    public void addAndInOtherIdentification(String IdType, String IdNumber, String IdDetail, String CustomerType)
            throws Throwable {
        if (CustomerType.equalsIgnoreCase("Personal")) {
            Element.click(CustomersPage.imgAddItem, "Add Item");
            Element.click(CustomersPage.link_AddOtherIdentification, "AddOtherIdentification");

            Element.select(CustomersPage.dropdown_IdType, "IdType", IdType);
            Element.enterText(CustomersPage.input_IdNumber, "value", IdNumber);
            Element.enterText(CustomersPage.input_IdDetails, "value", IdDetail);
            Element.click(CustomersPage.editSave, "Save");
            if (Element.isDisplayed(AllCasesPage.imgButtonGoBackToCase)) {
                Element.click(AllCasesPage.imgButtonGoBackToCase, "Case Img");

            }

        }
    }

    @Then("^Verify\"([^\"]*)\",\"([^\"]*)\" and \"([^\"]*)\" is present in InformationType for other Customer$")
    public void verifyAndIsPresentInInformationTypeForOtherCustomer(String arg1, String arg2, String arg3)
            throws Throwable {
        List<WebElement> elements = Element.getListOfAllElements(CustomersPage.list_CustomersName);
        for (int k = 1; k <= elements.size(); k++) {
            String text = driver.findElement(By.xpath("(//table[@id='LBG_EIM_CaseAssociatedCustomers_interactiveListTable']//tbody//tr//td[contains(@class,'CUSTOMER_NAME')]//a)[" + k + "]")).getText();
            System.out.println(text);
            if (!text.equalsIgnoreCase(Constants.mainSubject)) {
                driver.findElement(By.xpath("(//table[@id='LBG_EIM_CaseAssociatedCustomers_interactiveListTable']//tbody//tr//td[contains(@class,'CUSTOMER_NAME')]//a)[" + k + "]")).click();
                break;
            }
        }
        Element.click(CustomersPage.tabAssociatedInformation, "AssociatedInformation");

        Element.click(CustomersPage.imgAddItem, "Add Item");
        Element.click(CustomersPage.linkAddOtherStandard, "OtherStandard");
        List<WebElement> list = driver.findElements(By.xpath("//select[@name='STYPE']//option"));
        String [] values = {arg1, arg2, arg3};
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

        Element.javaScriptClick(CustomersPage.buttonCancel, "cancel");


    }

    @Then("^Verify\"([^\"]*)\",\"([^\"]*)\" and \"([^\"]*)\" is present in InformationType for other Party$")
    public void verifyAndIsPresentInInformationTypeForOtherParty(String arg1, String arg2, String arg3)
            throws Throwable {
        List<WebElement> elements = Element.getListOfAllElements(AssociatedPartiesPage.tableAssociatedParty);
        for (int k = 1; k <= elements.size(); k++) {
            String text = driver.findElement(By.xpath(
                            "(//table[contains(@id,'LBG_EIM_Case_OtherAssociatedParties_interactiveListTable')]//tbody//tr//td[contains(@class,'ASSOCIATED_PARTY_NAME')]//a)["
                                    + k + "]"))
                    .getText();
            // System.out.println(text);
            if (!text.equalsIgnoreCase(Constants.mainSubject)) {
                driver.findElement(By.xpath(
                                "(//table[contains(@id,'LBG_EIM_Case_OtherAssociatedParties_interactiveListTable')]//tbody//tr//td[contains(@class,'ASSOCIATED_PARTY_NAME')]//a)["
                                        + k + "]"))
                        .click();
                break;
            }
        }
        Element.click(CustomersPage.tabAssociatedInformation, "AssociatedInformation");

        Element.click(CustomersPage.imgAddItem, "Add Item");
        Element.click(CustomersPage.linkAddOtherStandard, "OtherStandard");
        List<WebElement> list = driver.findElements(By.xpath("//select[@name='STYPE']//option"));
        String [] values = {arg1, arg2, arg3};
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

        Element.click(CustomersPage.buttonCancel, "Save");


    }

    @SuppressWarnings("deprecation")
    @Then("^Verify User is unable to enter more than (\\d+) charcters in AddressLine Fields and State Field\"([^\"]*)\",\"([^\"]*)\"$")
    public void verifyUserIsUnableToEnterMoreThanCharctersInAddressLineField(int limit,
                                                                             String CurrentAddress, String Type) throws Throwable {
        Element.javaScriptClick(CustomersPage.imgAddItem, "Add Item");
        Element.javaScriptClick(CustomersPage.buttonAddAddress, "Add Address");

        Element.select(CustomersPage.dropdownCurrentAddress, "CurrentAddress", CurrentAddress);
        String text = "Sed ut perspiciatis unde omnis iste natus error sit voluptatem accusantium doloremque laudantium, tot";
        if (text.length() > limit) {

            Element.enterText(CustomersPage.inputAddressLine1, "Address_line1", text);
            Element.enterText(CustomersPage.inputAddressLine2, "Address_line2", text);
            Element.enterText(CustomersPage.input_AddAddress_line3, "Address_line3", text);
            Element.enterText(CustomersPage.input_State, "State", text);
        }
        Element.enterText(CustomersPage.input_Zip, "Zip", "123456");
        Element.select(CustomersPage.dropdownAddAddressType, "Type", Type);
        Element.click(CustomersPage.editSave, "Save");
        Element.click(CustomersPage.editAddress, "edit");
        String address1 = Element.getTextByValue(CustomersPage.inputAddressLine1);
        String address2 = Element.getTextByValue(CustomersPage.inputAddressLine2);
        String address3 = Element.getTextByValue(CustomersPage.input_AddAddress_line3);
        String state = Element.getTextByValue(CustomersPage.input_State);
        assertTrue(address1.length() == limit && address2.length() == limit && address3.length() == limit
                && state.length() == limit);
        Element.javaScriptClick(CustomersPage.editDelete, "Delete");

    }

    @SuppressWarnings("deprecation")
    @Then("^Verify User is unable to enter more than (\\d+) charcters in Zip/postal code field\"([^\"]*)\",\"([^\"]*)\"$")
    public void verifyUserIsUnableToEnterMoreThanCharctersInZipPostalCodeField(int limit,
                                                                               String CurrentAddress, String Type) throws Throwable {
        Element.click(CustomersPage.imgAddItem, "Add Item");
        Element.click(CustomersPage.buttonAddAddress, "Add Address");
        Element.enterText(CustomersPage.inputAddressLine1, "Address_line1", "Address_line1");
        Element.enterText(CustomersPage.inputAddressLine2, "Address_line1", "Address_line2");
        Element.enterText(CustomersPage.input_Zip, "Zip", "123456");
        Element.select(CustomersPage.dropdownCurrentAddress, "CurrentAddress", CurrentAddress);
        String text = "012345678901234567890";
        if (text.length() > limit) {

            Element.enterText(CustomersPage.input_Zip, "Zip", text);
        }
        Element.select(CustomersPage.dropdownAddAddressType, "Type", Type);
        Element.click(CustomersPage.editSave, "Save");
        Element.click(CustomersPage.editAddress, "edit");
        String Zip = Element.getTextByValue(CustomersPage.input_Zip);
        assertTrue(Zip.length() == limit);
        Element.javaScriptClick(CustomersPage.editDelete, "Delete");

    }

    @Then("^Verify Valid from and To Date Error message\"([^\"]*)\",\"([^\"]*)\"$")
    public void verifyValidFromAndToDateErrorMessage(String CurrentAddress, String Type) throws Throwable {
        Element.click(CustomersPage.imgAddItem, "Add Item");
        Element.click(CustomersPage.buttonAddAddress, "Add Address");
        Element.enterText(CustomersPage.inputAddressLine1, "Address_line1", "Address_line1");
        Element.select(CustomersPage.dropdownCurrentAddress, "CurrentAddress", CurrentAddress);
        Element.select(CustomersPage.dropdownAddAddressType, "Type", Type);
        Element.enterText(CustomersPage.input_From, "FromDate", "05/07/2022");
        Element.enterText(CustomersPage.input_To, "FromDate", "04/07/2022");
        Element.click(CustomersPage.editSave, "Save");
        String text = Element.getText(CustomersPage.errorMsg);
        if (text.contains("The from date must be earlier than or equal to the to date.")) {
            assertTrue(true);
        } else {
            assertTrue(false);
        }

    }


    @When("^Make a note of the existing Nationality value$")
    public void makeANoteOfTheExistingNationalityValue() throws Throwable {

        List<WebElement> elements = Element.getListOfAllElements(CustomersPage.list_CustomersName);
        for (int k = 1; k <= elements.size(); k++) {
            String subject = driver.findElement(By.xpath(
                            "(//table[@id='LBG_EIM_CaseAssociatedCustomers_interactiveListTable']//tbody//tr//td[contains(@class,'CUSTOMER_NAME')]//a)["
                                    + k + "]"))
                    .getText();
            driver.findElement(By.xpath(
                            "(//table[@id='LBG_EIM_CaseAssociatedCustomers_interactiveListTable']//tbody//tr//td[contains(@class,'CUSTOMER_NAME')]//a)["
                                    + k + "]"))
                    .click();
            Element.javaScriptClick(CustomersPage.tabBiographicalSummary, "BiographicalInformation");
            String text = Element.getText(CustomersPage.labelNationality);

            if (subject.equalsIgnoreCase(Constants.mainSubject)) {
                Constants.nationality1 = text.trim();

            } else {
                Constants.nationality2 = text.trim();
            }
            Element.click(CustomersPage.backArrow, "backarrow");
            Element.scrolldown();

        }
        System.out.println(Constants.nationality1 + "" + Constants.nationality2);
    }

    @When("^NavigateToAdministrationAndMaintenanceAndLookupList$")
    public void navigatetoadministrationandmaintenanceandlookuplist() throws Throwable {
        Element.click(HomePage.mainMenuIcon, "Menu");

        Element.click(By.xpath("//*[@id='home_administration']"), "Admin");
        Element.click(By.xpath("//li[@id='home_administration_menu-item_maintenance_path']"), "Maintance");
        Element.click(By.xpath("//li[@id='home_administration_menu-item_maintenance_path_menu-item_lookup_list_path']"),
                "LookUpList");
    }

    @When("^Verify \"([^\"]*)\" element is present$")
    public void verifyDisclosureSummaryIsPresent(String arg1) throws Throwable {
        Element.click(By.xpath("//a[@id='EIM_Lookup_Type_List_sort1']"), "Sort");
        String attribute = driver.findElement(By.xpath("//a[@id='EIM_Lookup_Type_List_sort1']/img"))
                .getAttribute("alt");
        if (attribute.equals("Descending")) {
            Element.click(By.xpath("//a[@id='EIM_Lookup_Type_List_sort1']"), "Sort");
        }
        List<WebElement> type = driver.findElements(By.xpath("//td[@class='cell_EIM_Lookup_Type']//a//span"));
        for (int i = 1; i <= type.size(); i++) {
            int k = i;
            String expected = "DISCLOSURE_SUMMARY";
            String actual = Element.getText(By.xpath("(//td[@class='cell_EIM_Lookup_Type']//a//span)[" + k + "]"));
            if (expected.contains(actual)) {
                assertEquals(expected, actual);
                break;
            }
        }
    }

    @Then("^Verify Trade Timestamp,settlement date fields are displayed$")
    public void verifyTradeTimestampSettlementDateFieldsAreDisplayed() throws Throwable {
        boolean tradeTimeStamp = Element.isDisplayed(CustomersPage.input_tradeTimeStamp);
        boolean settlementDate = Element.isDisplayed(CustomersPage.input_SettlementDate);
        assertTrue(tradeTimeStamp && settlementDate);
    }

    @Then("^Verify Timestamp,settlementdate are displayed in interactive search view$")
    public void verifyTimestampSettlementdateAreDisplayedInInteractiveSearchView() throws Throwable {
        boolean tradeTimeStamp = Element.isDisplayed(CustomersPage.filter_TradeTimestampFrom);
        boolean settlementDate = Element.isDisplayed(CustomersPage.filter_SettlementDateFrom);
        assertTrue(tradeTimeStamp && settlementDate);


    }


    @Then("^Verify err msg for search without entering any data$")
    public void verifyErrMsgForSearchWithoutEnteringAnyData() throws Throwable {
        Element.click(CustomersPage.buttonSearch, "search");
        String text = Element.getText(CustomersPage.errorMsg);
        if (!text.contains(Constants.SearchErrorTrade)) {
            assertTrue(false);
        }
    }

    @Then("^Verify search result for timeStamp from \"([^\"]*)\"$")
    public void verifySearchResultForTimeStampFrom(String from) throws Throwable {
        Element.enterText(CustomersPage.input_tradeTimeStamp, "from", from);
        Element.click(CustomersPage.buttonSearch, "search");
        Element.scrolldown();
        SimpleDateFormat sdf = new SimpleDateFormat("dd/MM/yyyy");
        Date date1 = sdf.parse(from);

        List<WebElement> elements = Element.getListOfAllElements(CustomersPage.table_TradeTimestamp);
        for (WebElement x : elements) {
            String[] split = x.getText().trim().split(" ");
            Date date2 = sdf.parse(split[0]);
            if (date1.compareTo(date2) > 0) {
                assertTrue(false);
            }
        }

    }


    @Then("^Verify search result for timeStamp to \"([^\"]*)\"$")
    public void verifySearchResultForTimeStampTo(String to) throws Throwable {
        Element.scrollUp();
        Element.click(CustomersPage.buttonClear, "clear");
        Element.enterText(CustomersPage.input_tradeTimeStampTo, "to", to);
        Element.click(CustomersPage.buttonSearch, "search");
        Element.scrolldown();
        SimpleDateFormat sdf = new SimpleDateFormat("dd/MM/yyyy");
        Date date1 = sdf.parse(to);

        List<WebElement> elements = Element.getListOfAllElements(CustomersPage.table_TradeTimestamp);
        for (WebElement x : elements) {
            String[] split = x.getText().trim().split(" ");
            Date date2 = sdf.parse(split[0]);
            if (date1.compareTo(date2) < 0) {
                assertTrue(false);
            }
        }

    }


    @Then("^Verify search result for settlement date from \"([^\"]*)\"$")
    public void verifySearchResultForSettlementDateFrom(String from) throws Throwable {
        Element.scrollUp();
        Element.click(CustomersPage.buttonClear, "clear");
        Element.enterText(CustomersPage.input_SettlementDate, "from", from);
        Element.click(CustomersPage.buttonSearch, "search");
        Element.scrolldown();
        SimpleDateFormat sdf = new SimpleDateFormat("dd/MM/yyyy");
        Date date1 = sdf.parse(from);

        List<WebElement> elements = Element.getListOfAllElements(CustomersPage.table_SettlementDate);
        for (WebElement x : elements) {
            String[] split = x.getText().trim().split(" ");
            Date date2 = sdf.parse(split[0]);
            if (date1.compareTo(date2) > 0) {
                assertTrue(false);
            }
        }

    }

    @Then("^Verify search result for settlement date to \"([^\"]*)\"$")
    public void verifySearchResultForSettlementDateTo(String to) throws Throwable {
        Element.scrollUp();
        Element.click(CustomersPage.buttonClear, "clear");
        Element.enterText(CustomersPage.input_SettlementDateTo, "to", to);
        Element.click(CustomersPage.buttonSearch, "search");
        Element.scrolldown();
        SimpleDateFormat sdf = new SimpleDateFormat("dd/MM/yyyy");
        Date date1 = sdf.parse(to);

        List<WebElement> elements = Element.getListOfAllElements(CustomersPage.table_SettlementDate);
        for (WebElement x : elements) {
            String[] split = x.getText().trim().split(" ");
            Date date2 = sdf.parse(split[0]);
            if (date1.compareTo(date2) < 0) {
                assertTrue(false);
            }
        }

    }

    @Then("^Verify search result for \"([^\"]*)\",\"([^\"]*)\"$")
    public void verifySearchResultFor(String from, String from2) throws Throwable {
        Element.scrollUp();
        Element.click(CustomersPage.buttonClear, "clear");
        Element.enterText(CustomersPage.input_tradeTimeStamp, "from", from);
        Element.enterText(CustomersPage.input_SettlementDate, "from", from2);
        Element.click(CustomersPage.buttonSearch, "search");
        Element.scrolldown();
        SimpleDateFormat sdf = new SimpleDateFormat("dd/MM/yyyy");
        Date date1 = sdf.parse(from);
        Date date2 = sdf.parse(from2);
        List<WebElement> element = Element.getListOfAllElements(CustomersPage.table_TradeTimestamp);
        List<WebElement> element1 = Element.getListOfAllElements(CustomersPage.table_SettlementDate);
        for (WebElement x : element) {
            String[] split = x.getText().trim().split(" ");
            Date date3 = sdf.parse(split[0]);
            if (date1.compareTo(date3) > 0) {
                assertTrue(false);
            }
        }
        for (WebElement x : element1) {
            String[] split = x.getText().trim().split(" ");
            Date date4 = sdf.parse(split[0]);
            if (date2.compareTo(date4) > 0) {
                assertTrue(false);
            }
        }
    }

    @Then("^Fileter Trade Timestamp from \"([^\"]*)\"$")
    public void fileterTradeTimestampFrom(String from) throws Throwable {
        Element.scrolldown();
        Element.enterText(CustomersPage.filter_TradeTimestampFrom, "from", from);
        Element.clickEnter(CustomersPage.filter_TradeTimestampFrom);
        Element.click(CustomersPage.button_Done, "Done");
        SimpleDateFormat sdf = new SimpleDateFormat("dd/MM/yyyy");
        Date date1 = sdf.parse(from);
        List<WebElement> element = Element.getListOfAllElements(CustomersPage.table_TradeTimestamp);
        for (WebElement x : element) {
            String[] split = x.getText().trim().split(" ");
            Date date2 = sdf.parse(split[0]);
            if (date1.compareTo(date2) > 0) {
                assertTrue(false);
            }
        }
        Element.clearText(CustomersPage.filter_TradeTimestampFrom);
        Element.click(CustomersPage.button_Done, "Done");
    }

    @Then("^Fileter Trade Settlement date from \"([^\"]*)\"$")
    public void fileterTradeSettlementDateFrom(String from) throws Throwable {

        Element.scrollUp();
        Element.enterText(CustomersPage.filter_SettlementDateFrom, "from", from);
        Element.clickEnter(CustomersPage.filter_SettlementDateFrom);
        Element.click(CustomersPage.button_Done, "Done");
        SimpleDateFormat sdf = new SimpleDateFormat("dd/MM/yyyy");
        Date date1 = sdf.parse(from);
        List<WebElement> element = Element.getListOfAllElements(CustomersPage.table_SettlementDate);
        for (WebElement x : element) {
            String[] split = x.getText().trim().split(" ");
            Date date2 = sdf.parse(split[0]);
            if (date1.compareTo(date2) > 0) {
                assertTrue(false);
            }
        }
        Element.clearText(CustomersPage.filter_SettlementDateFrom);
        Element.click(CustomersPage.button_Done, "Done");
    }

    @When("^Navigate to customer details page from customer search results$")
    public void navigateToCustomerDetailsPageFromCustomerSearchResults() throws Throwable {
        Element.waitFor(1000);
        JavascriptExecutor je = (JavascriptExecutor) driver;
        WebElement tableresults = driver.findElement(By.xpath(CustomersPage.moveToCustomerFromTableTo));
        je.executeScript("arguments[0].scrollIntoView(true);", tableresults);
        Element.waitFor(1000);
        Element.click(CustomersPage.selectCustomerFromTable, "Done");
    }

    @When("^Search for counterparty by organization unit \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void searchForCounterpartyByOrganizationUnit(String CounterPartyID, String OrgUnit) throws Throwable {
        Element.isDisplayed(CustomersPage.subjectTabInCustomerDetail);
        Element.click(CustomersPage.subjectTabInCustomerDetail, "SubjectTab");
        Element.waitFor(1000);
        Element.click(CustomersPage.counterPartyTabSelect, "CounterPartySearch");
        Element.clearText(CustomersPage.enterCounterPartyID);
        Element.enterText(CustomersPage.enterCounterPartyID, "CounterPartID", CounterPartyID);
        if (Element.isDisplayed(CustomersPage.supplementaryAttribute)) {
            Element.click(CustomersPage.supplementaryAttribute, "Supplementary Attributes plusbutton_");
        }
        Element.select(CustomersPage.selectSupplementaryDropdown, "Org Unit", OrgUnit);

        Element.click(CustomersPage.buttonSearch, "Search");
        if (Element.isDisplayed(CustomersPage.counterPartyErrorText)) {
            assertTrue(false);
        }

    }

    @Then("^Verify no system error message is displayed$")
    public void verifyNoSystemErrorMessageIsDisplayed() throws Throwable {
        if (Element.isDisplayed(CustomersPage.counterPartyErrorText)) {
            assertTrue(false);
        }
    }

    @Then("^Verify whether alert is created for the selected customer \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void verifyWhetherAlertIsCreatedForTheSelectedCustomer(String alertDescription, String AlertTypeOrSubType, String AlertOrgUnit, String ReportingSortCode) throws InterruptedException {
        JavascriptExecutor je = (JavascriptExecutor) driver;
        WebElement tableresults = driver.findElement(By.xpath(CustomersPage.selectCustomerCheckBoxOdd));
        je.executeScript("arguments[0].scrollIntoView(true);", tableresults);
        Element.click(CustomersPage.selectCustomerByCheckBoxOdd, "customer checkbox");
        String customerName = Element.getText(CustomersPage.getCustomerName);
        System.out.println(customerName);
        Element.click(CustomersPage.createAlertOnSelecteCustomer, "create alert on customer");
        Element.enterText(CreateAlertPage.textAreaAlertDescription, "Type Alert Description", alertDescription);
        Element.select(CreateAlertPage.dropdownTypeOrSubType, "Select Type/Sub Type", AlertTypeOrSubType);
        Element.select(CreateAlertPage.dropdown_orgnization_unit, "Select Org Unit", AlertOrgUnit);
        Element.click(CreateAlertPage.buttonContinue, "Click Continue Button");
        //Element.verifyText(CreateAlertPage.label_WorkFlow_Step_Count, "Verify Work Flow Step", "Workflow step 2 of 2");
        Element.waitFor(2000);
        Element.enterText(CreateAlertPage.inputReportingSortCode2, "Enter Reporting Sort code", ReportingSortCode);
        Element.click(CreateAlertPage.buttonSave, "Click Save");
        Element.waitFor(2000);
        Element.verifyText(CreateAlertPage.labelSuccess, "Verify Alert creation",
                "CFG-20009 - Workflow action completed.");
        String customerNameInHeader = Element.getText(CustomersPage.getHeaderDetails);
        if (customerNameInHeader.contains(customerName)) {
            System.out.println("Financial alert is created for the selected customer.");
            Allure.step("Financial alert is not created for the selected customer");
        } else {
            fail("Financial alert is not created for the selected customer");
        }

    }

    @Then("^Verify whether alert is created for the selected associated party \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void verifyWhetherAlertIsCreatedForTheSelectedAssociatedParty(String alertDescription, String AlertTypeOrSubType, String AlertOrgUnit, String ReportingSortCode) throws InterruptedException {
        JavascriptExecutor je = (JavascriptExecutor) driver;
        WebElement tableresults = driver.findElement(By.xpath(CustomersPage.selectCustomerCheckBoxOdd));
        je.executeScript("arguments[0].scrollIntoView(true);", tableresults);
        int totalAP = driver.findElements(CustomersPage.totalAP).size();
        String selectCheckBox = null;
        boolean locked = true;
        for (int i = 1; i <= totalAP; i++) {
            try {
                String isLocked = CustomersPage.checkAPlockedState.replaceAll("X", Integer.toString(i));
                locked = driver.findElement(By.xpath(isLocked)).isDisplayed();
                if (!locked) {
                    selectCheckBox = CustomersPage.selectAPByCheckBoxOdd.replaceAll("X", Integer.toString(i));
                    break;
                }
            } catch (NoSuchElementException e) {
                selectCheckBox = CustomersPage.selectAPByCheckBoxOdd.replaceAll("X", Integer.toString(i));
                break;
            }
        }
        By selectCheckBoxBy = By.xpath(selectCheckBox);
        Element.click(selectCheckBoxBy, "customer checkbox");
        String apName = Element.getText(CustomersPage.getAssPartyName);
        System.out.println(apName);
        WebElement alertIcon = driver.findElement(By.xpath(CustomersPage.createAlertAP));
        je.executeScript("arguments[0].scrollIntoView(true);", alertIcon);
        Element.waitFor(1000);
        Element.click(CustomersPage.createAlertOnAP, "create alert on customer");
        Element.enterText(CreateAlertPage.textAreaAlertDescription, "Type Alert Description", alertDescription);
        Element.select(CreateAlertPage.dropdownTypeOrSubType, "Select Type/Sub Type", AlertTypeOrSubType);
        Element.select(CreateAlertPage.dropdown_orgnization_unit, "Select Org Unit", AlertOrgUnit);
        Element.click(CreateAlertPage.buttonContinue, "Click Continue Button");
        //Element.verifyText(CreateAlertPage.label_WorkFlow_Step_Count, "Verify Work Flow Step", "Workflow step 2 of 2");
        Element.waitFor(2000);
        Element.enterText(CreateAlertPage.inputReportingSortCode2, "Enter Reporting Sort code", ReportingSortCode);
        Element.click(CreateAlertPage.buttonSave, "Click Save");
        Element.waitFor(2000);
        Element.verifyText(CreateAlertPage.labelSuccess, "Verify Alert creation",
                "CFG-20009 - Workflow action completed.");
        String apNameInHeader = Element.getText(CustomersPage.getHeaderDetails);
        if (apNameInHeader.contains(apName)) {
            System.out.println("Financial alert is created for the selected assosiated party.");
            Allure.step("Financial alert is not created for the selected assosiated party");
        } else {
            fail("Financial alert is not created for the selected assosiated party");
        }

    }

    @When("^Search account by account name \"([^\\\"]*)\"$")
    public void searchAccountByAccountName(String AccountName) {
        Element.click(AccountsPage.buttonClear, "Clear");
        Element.enterText(AccountsPage.inputAccountName, "Enter Account Name", AccountName);
        Element.click(AccountsPage.buttonSearch, "Search");
        Element.scrolldown();
    }

    @When("^Search for the assosiated party \"([^\"]*)\",\"([^\"]*)\"$")
    public void searchForTheAssosiatedParty(String Name, String AssociatedPartyType) throws Throwable {
        Element.click(AssociatedPartiesPage.buttonClear, "Clear");
        Element.enterText(AssociatedPartiesPage.inputAssociatedPartyName, "Name", Name);
        visibilityOfElement(AssociatedPartiesPage.plusButtonSupplementaryAttributes);
        Element.click(AssociatedPartiesPage.plusButtonSupplementaryAttributes, "Supplementary Attributes Plus");
        Element.select(AssociatedPartiesPage.dropdownAssociatedPartyType, "Associated Party Type",
                AssociatedPartyType);
        Element.click(AssociatedPartiesPage.buttonSearch, "search button");
        WebDriverWait wait = new WebDriverWait(driver, (60));
        wait.until(ExpectedConditions.elementToBeClickable(AssociatedPartiesPage.tableCellName));

        if (Constants.mainSubject.equalsIgnoreCase("")) {
            Constants.mainSubject = Element.getText(AssociatedPartiesPage.tableCellName);
        } else {
            Constants.otherCustomer = Element.getText(AssociatedPartiesPage.tableCellName);
        }
        System.out.println("MainSubject " + Constants.mainSubject);

    }

    @Then("^Verify whether alert is created for the selected counterparty \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void verifyWhetherAlertIsCreatedForTheSelectedCounterparty(String alertDescription, String AlertTypeOrSubType, String AlertOrgUnit, String ReportingSortCode) throws InterruptedException {
        JavascriptExecutor je = (JavascriptExecutor) driver;
        WebElement tableresults = driver.findElement(By.xpath(CustomersPage.selectCP));
        je.executeScript("arguments[0].scrollIntoView(true);", tableresults);
        Element.click(CustomersPage.selectCounterParty, "customer checkbox");
        String cpname = Element.getText(CustomersPage.getCPName);
        System.out.println(cpname);
        Element.click(CustomersPage.createAlertOnSelectedCP, "create alert on customer");
        Element.enterText(CreateAlertPage.textAreaAlertDescription, "Type Alert Description", alertDescription);
        Element.select(CreateAlertPage.dropdownTypeOrSubType, "Select Type/Sub Type", AlertTypeOrSubType);
        Element.select(CreateAlertPage.dropdown_orgnization_unit, "Select Org Unit", AlertOrgUnit);
        Element.click(CreateAlertPage.buttonContinue, "Click Continue Button");
        Element.waitFor(2000);
        Element.enterText(CreateAlertPage.inputReportingSortCode2, "Enter Reporting Sort code", ReportingSortCode);
        Element.click(CreateAlertPage.buttonSave, "Click Save");

        Element.waitFor(2000);
        Element.verifyText(CreateAlertPage.labelSuccess, "Verify Alert creation",
                "CFG-20009 - Workflow action completed.");
        Element.mouseOver(CustomersPage.subjectDropdown, "subjectTab");
        Element.click(CustomersPage.counterParySelect, "selectCounterParty");
        Element.waitFor(1000);
        String cpName = Element.getText(CustomersPage.getCPNameFromTable);

        if (cpName.contains(cpname)) {
            System.out.println("Financial alert is created for the selected counterparty.");
            Allure.step("Financial alert is not created for the selected counterparty");
        } else {
            fail("Financial alert is not created for the selected counterparty");
        }
    }

    @Then("^Verify whether alert is created for the selected account \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void verifyWhetherAlertIsCreatedForTheSelectedAccount(String alertDescription, String AlertTypeOrSubType, String AlertOrgUnit, String ReportingSortCode) throws InterruptedException {
        JavascriptExecutor je = (JavascriptExecutor) driver;
        WebElement tableresults = driver.findElement(By.xpath(CustomersPage.selectCP));
        je.executeScript("arguments[0].scrollIntoView(true);", tableresults);
        int totalAP = driver.findElements(CustomersPage.totalAccounts).size();
        String selectCheckBox = null;
        boolean locked = true;
        for (int i = 1; i <= totalAP; i++) {
            try {
                String isLocked = CustomersPage.checkAccountLockedState.replaceAll("X", Integer.toString(i));
                locked = driver.findElement(By.xpath(isLocked)).isDisplayed();
                if (!locked) {
                    selectCheckBox = CustomersPage.selectAPByCheckBoxOdd.replaceAll("X", Integer.toString(i));
                    break;
                }
            } catch (NoSuchElementException e) {
                selectCheckBox = CustomersPage.selectAPByCheckBoxOdd.replaceAll("X", Integer.toString(i));
                break;
            }
        }
        By selectCheckBoxBy = By.xpath(selectCheckBox);
        Element.click(selectCheckBoxBy, "account checkbox");
        String accIDName = Element.getText(CustomersPage.getAccRefID);
        System.out.println(accIDName);
        WebElement alertIcon = driver.findElement(By.xpath(CustomersPage.createAlertAccID));
        je.executeScript("arguments[0].scrollIntoView(true);", alertIcon);
        Element.waitFor(1000);
        Element.click(CustomersPage.createAlertAccIDIcon, "create alert on customer");
        Element.enterText(CreateAlertPage.textAreaAlertDescription, "Type Alert Description", alertDescription);
        Element.select(CreateAlertPage.dropdownTypeOrSubType, "Select Type/Sub Type", AlertTypeOrSubType);
        Element.select(CreateAlertPage.dropdown_orgnization_unit, "Select Org Unit", AlertOrgUnit);
        Element.click(CreateAlertPage.buttonContinue, "Click Continue Button");
        //Element.verifyText(CreateAlertPage.label_WorkFlow_Step_Count, "Verify Work Flow Step", "Workflow step 2 of 2");
        Element.waitFor(2000);
        Element.enterText(CreateAlertPage.inputReportingSortCode2, "Enter Reporting Sort code", ReportingSortCode);
        Element.click(CreateAlertPage.buttonSave, "Click Save");
        Element.waitFor(2000);
        Element.verifyText(CreateAlertPage.labelSuccess, "Verify Alert creation",
                "CFG-20009 - Workflow action completed.");
        Element.mouseOver(CustomersPage.entityDropDown, "EntityDeopdown");
        Element.click(CustomersPage.selectAccount, "selectCounterParty");
        Element.waitFor(4000);
        String accIDLinked = Element.getText(CustomersPage.getAccIDfromTable);
        if (accIDLinked.contains(accIDName)) {
            System.out.println("Financial alert is created for the selected account ID.");
            Allure.step("Financial alert is not created for the selected account ID");
        } else {
            fail("Financial alert is not created for the selected account ID");
        }
    }

    @When("^Search for the transactions with To date$")
    public void searchForTheTransactionsWithToDate() {
        Element.click(TransactionsPage.buttonClear, "Clear");
        Element.waitFor(1000);
        Element.click(CustomersPage.selectTrxView, "selectView");
        Element.click(CustomersPage.selectTrxViewfromDrp, "selectView");
        Element.click(CustomersPage.trx_value_ToDate, "Date");
        Element.click(CustomersPage.todayButton, "todayButton");
        Element.javaScriptClick(TransactionsPage.buttonSearch, "Search");
        Element.waitFor(2000);
        Element.scrolldown();
    }

    @Then("^Verify whether alert is created for the selected transaction \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void verifyWhetherAlertIsCreatedForTheSelectedTransaction(String alertDescription, String AlertTypeOrSubType, String AlertOrgUnit, String ReportingSortCode) throws InterruptedException {
        JavascriptExecutor je = (JavascriptExecutor) driver;
        WebElement tableresults = driver.findElement(By.xpath(CustomersPage.selectCP));
        je.executeScript("arguments[0].scrollIntoView(true);", tableresults);
        int totalAP = driver.findElements(CustomersPage.totalTrx).size();
        String selectCheckBox = null;
        boolean locked = true;
        for (int i = 1; i <= totalAP; i++) {
            try {
                String isLocked = CustomersPage.checkTrxLockedState.replaceAll("X", Integer.toString(i));
                locked = driver.findElement(By.xpath(isLocked)).isDisplayed();
            } catch (NoSuchElementException e) {
                selectCheckBox = CustomersPage.selectAPByCheckBoxOdd.replaceAll("X", Integer.toString(i));
                break;
            }
        }
        By selectCheckBoxBy = By.xpath(selectCheckBox);
        Element.click(selectCheckBoxBy, "account checkbox");
        String tRxIDName = Element.getText(CustomersPage.getTrxRefID);
        System.out.println(tRxIDName);
        WebElement alertIcon = driver.findElement(By.xpath(CustomersPage.createAlertTrx));
        je.executeScript("arguments[0].scrollIntoView(true);", alertIcon);
        Element.waitFor(1000);
        Element.click(CustomersPage.createAlertTrxIcon, "cre ate alert on customer");
        Element.enterText(CreateAlertPage.textAreaAlertDescription, "Type Alert Description", alertDescription);
        Element.select(CreateAlertPage.dropdownTypeOrSubType, "Select Type/Sub Type", AlertTypeOrSubType);
        Element.select(CreateAlertPage.dropdown_orgnization_unit, "Select Org Unit", AlertOrgUnit);
        Element.click(CreateAlertPage.buttonContinue, "Click Continue Button");
        //Element.verifyText(CreateAlertPage.label_WorkFlow_Step_Count, "Verify Work Flow Step", "Workflow step 2 of 2");
        Element.waitFor(2000);
        Element.enterText(CreateAlertPage.inputReportingSortCode2, "Enter Reporting Sort code", ReportingSortCode);
        Element.click(CreateAlertPage.buttonSave, "Click Save");
        Element.waitFor(2000);
        Element.verifyText(CreateAlertPage.labelSuccess, "Verify Alert creation",
                "CFG-20009 - Workflow action completed.");
        Element.mouseOver(CustomersPage.entityDropDown, "EntityDeopdown");
        Element.click(CustomersPage.selectTrx, "selecttranscation");
        Element.waitFor(4000);
        String trxIDLinked = Element.getText(CustomersPage.getTrxIDfromTable);
        if (trxIDLinked.contains(tRxIDName)) {
            System.out.println("Financial alert is created for the selected account ID.");
            Allure.step("Financial alert is not created for the selected account ID");
        } else {
            fail("Financial alert is not created for the selected account ID");
        }
    }

    @Then("^Verify whether the downloaded report have the same column order as expected for the alert status$")
    public void columnOrderForAlertStatus() {
        String alertStatusList = "Alert Identifier,Alert Date,Alert Type,Sub Type,Orgunit,Customer Id,Customer Name,Alert Status,Last Updated,Assigned To,Assigned By,Created By,Alert Source,Original Score,Alert Score,Alert Age,Due Timestamp,Close Reason,Reporting Sort Code,Previous Status,Division,Branch Name,Account ID,Customer Sort Code,Customer Type,Type,Bureau,Original Organization Unit,Consent,Initial Consent Timestamp,Latest Consent Timestamp,Case ID,Case Status,Disclosure ID,Disclosure Status,FM Book Entity";
        String[] alertStatuslist = alertStatusList.split(",");
        List<String> UIDetailViewList = new ArrayList<>(Arrays.asList(alertStatuslist));
        System.out.println(UIDetailViewList);
        Element.click(ReportBuilderPage.export_detailView, "ExportDetailView");
        Element.waitFor(20000);
        List<String> columnNames = null;
        List<String> columnNameList = new ArrayList<>();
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
        int i = 0;
        for (String fields : UIDetailViewList) {
            String xx = columnNameList.get(i);
            if (!fields.equalsIgnoreCase(columnNameList.get(i))) {
                System.out.println(fields + " " + columnNameList.get(i));
                fail("alert status not as per the order");
            }
            i++;
        }
    }

    @When("^User logsout from the application$")
    public void userLogout() {
        Element.waitFor(2000);
        Element.click(HomePage.User_Icon, "CustomerIcon");
        Element.click(HomePage.main_menu_logout, "CustomerIcon");
        driver.close();
    }

    @Then("^Verify whether the downloaded report have the same column order as expected for the case status$")
    public void columnOrderForCaseStatus() {
        String caseStatusList = "Case ID,Case Type,Sub Type,Assigned By,Assigned To,Created By,Creation Date,Case Age,Case Reason,Last Updated,Org Unit,Case Status,Due Timestamp,Disclosure Status,Consent Timestamp,Reporting Branch code,Acknowledgment Timestamp,Previous Status,Previous Previous Status,Customer Type,Type,Bureau,Consent,Initial Consent Timestamp,Latest Consent Timestamp,Latest Close Reason,Customer Management Category";
        String[] caseStatuslist = caseStatusList.split(",");
        List<String> UIDetailViewList = new ArrayList<>(Arrays.asList(caseStatuslist));
        System.out.println(UIDetailViewList);
        Element.click(ReportBuilderPage.export_detailView, "ExportDetailView");
        Element.waitFor(6000);
        List<String> columnNames = null;
        List<String> columnNameList = new ArrayList<>();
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
        int i = 0;
        for (String fields : UIDetailViewList) {
            String xx = columnNameList.get(i);
            if (!fields.equalsIgnoreCase(columnNameList.get(i))) {
                System.out.println(fields + " " + columnNameList.get(i));
                fail("column order not as expected");
            }
            i++;
        }
    }

    @Then("^Verify whether created alert is displayed in consent alert dashboard$")
    public void verifyCreatedAlertInConsentAlertDashboard() {
        String alertLink = AllAlertsPage.linkConsentAlertId.replaceAll("X", Constants.alertId);
        Element.waitFor(2000);
        By alertIDLink = By.xpath(alertLink);
        Element.click(alertIDLink, "AlertID displayed");
        Element.waitFor(1000);
        String alertDetails = AllAlertsPage.AlertDetailsAlertId.replaceAll("X", Constants.alertId);
        By alertIDDetails = By.xpath(alertLink);
        if (!Element.isDisplayed(alertIDDetails)) {
            fail("alert details not present");
        }
        Element.click(AllAlertsPage.backToconsentAlert, "back navigation");
        Element.waitFor(1000);
    }

    @When("^Export the consent alert dashboard report$")
    public void exportTheConsentAlertDashboardReport() {
        Element.waitFor(2000);
        LocalDateTime now = LocalDateTime.now();
        DateTimeFormatter formatter = DateTimeFormatter.ofPattern("yyyy-MM-dd_HH-mm-");
        String formattedDateTime = now.format(formatter);
        String fileName = "report_" + formattedDateTime;
        System.out.println(fileName);
        String filePath = "C:\\Users\\Administrator\\Downloads\\" + fileName;
        Element.click(ReportBuilderPage.export_consent_report, "ExportConsentDashboard");
        Element.waitFor(6000);
        Constants.FilePath = fileName;
    }

    @Then("^Verify the details in the exported csv report$")
    public void verifyCreatedAlertDetailsInCsvReport() throws FileNotFoundException, IOException {
        String alertID = Constants.alertId;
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
                    while ((alertIDValue == false) || (custName == false)) {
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
    public void storeAlertIDAndCustomerName() {
        String heading = Element.getText(AllAlertsPage.headingText);
        String[] headerAry = heading.split(" ");
        String cusName = headerAry[headerAry.length - 1];
        String alertID = Constants.alertId;
        System.out.println("customer name: " + cusName);
        Constants.CustomerName = cusName;
        System.out.println("alert ID: " + alertID);

    }

    @When("^Complte the key action To Be investigated$")
    public void complteTheKeyActionToBeInvestigated() {
        Element.click(AllAlertsPage.toBeInvestigateKeyAction, "KeyAction");
        Element.enterText(AllAlertsPage.keyActionComment, "KeyActionComment", "Test");
        Element.click(AllAlertsPage.saveAction, "saveKeyAction");
    }

    @When("^Navigate to CB transaction tab and search with \"([^\\\"]*)\"$")
    public void navigateToCBTransactionAndSearchWith(String Currency) {
        Element.click(CustomersPage.cbTransactionTab, "cbTab");
        Element.waitFor(2000);
        if (Element.IsDisplayed(CustomersPage.searchCBcollapsed)) {
            Element.click(CustomersPage.searchCBcollapsed, "CB transaction search expand");
        }
        Element.waitFor(3000);
        Element.click(CustomersPage.buttonClear, "clear search");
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
        Element.click(CustomersPage.buttonSearch, "search button");

    }

    @When("^Navigate to account details$")
    public void navigateToAccountDetails() {
        Element.waitFor(2000);
        Element.click(CustomersPage.selectFirstAccount, "select account");
    }

    @Then("^Verify no error message is diplayed for the search action$")
    public void verifyNoErrorMessageIsDiplayed() {
        Element.waitFor(4000);
        if (Element.IsDisplayed(CustomersPage.CBsearchErrorMessage)) {
            fail("Error message displyaed for the CB search");
        }
    }

    @When("^Navigate to counterparty details$")
    public void navigateToCounterpartyDetails() {
        Element.waitFor(2000);
        Element.click(CustomersPage.selectFirstCP, "select CP");
    }

    @When("^Assign the alert to the \"([^\\\"]*)\", \"([^\\\"]*)\", with \"([^\\\"]*)\" not present in the dropdown$")
    public void assignAlertToTheGroup(String Group, String User, String NonGroup) {
        Element.waitFor(2000);
        Element.click(CustomersPage.AssignTask, "Assing Task");
        Element.enterText(CustomersPage.EnterAssignComment, "Enter comments", "test");
        Element.click(CustomersPage.saveComment, "save comments");
        List<WebElement> getGroupIdElem = driver.findElements(By.xpath(CustomersPage.getGroupIds));
        List<String> groupIdNames = new ArrayList<String>();
        for (WebElement element : getGroupIdElem) {
            groupIdNames.add(element.getText());
        }
        if (groupIdNames.contains(NonGroup)) {
            fail(NonGroup + " present in the group id dropdown");
        }
        Element.select(CustomersPage.selectGroupId, "SelectGroupID", Group);
        Element.click(CustomersPage.searchAssignGroup, "Search Group");
        String user = CustomersPage.selectUserToAssign.replaceAll("X", User);
        By selectUser = By.xpath(user);
        Element.click(selectUser, "Select User");
    }

    @Then("^Verify whether alert is assigned to the \"([^\\\"]*)\"$")
    public void verifyAlertIsAssignedToTheUserRole(String User) {
        Element.waitFor(2000);
        if (Element.IsDisplayed(CustomersPage.expandPeopleAndDates)) {
            Element.click(CustomersPage.expandPeopleAndDates, "People and Date");
        }
        String assignedTo = Element.getText(CustomersPage.getAssignedToDtls);
        if (assignedTo.equalsIgnoreCase(User)) {
            System.out.println("successfully assigned to the user: " + User);
        } else {
            fail("Unable to assign alert to the: " + User);
        }
    }

    @When("^Searh for the alert with Alert ID$")
    public void searchAlertWithAlertID() {
        Element.click(AllAlertsPage.buttonClear, "Clear");
        Element.waitFor(3000);
        Element.enterText(AllAlertsPage.inputAlertId, "Alert ID", Constants.alertId);
        Element.waitFor(3000);
        Element.click(AllAlertsPage.buttonSearch, "Search");
        Element.waitForProcessingPopup();
    }

    @When("^Searh for the alert with Alert ID \"([^\\\"]*)\"$")
    public void searchAlertWithAlertID(String FolderName) throws IOException {
        String filePath = getTestDataJsonPath(FolderName);
        JsonNode jsonNode = readJsonFile(filePath);
        String alertID = jsonNode.get("AlertID").asText();
        Element.click(AllAlertsPage.buttonClear, "Clear");
        Element.waitFor(3000);
        Element.enterText(AllAlertsPage.inputAlertId, "Alert ID", alertID);
        Element.waitFor(3000);
        Element.click(AllAlertsPage.buttonSearch, "Search");
        Element.waitForProcessingPopup();
    }

    @Then("^Verify whether alert is assigned to the \"([^\\\"]*)\" in matching alerts$")
    public void verifyUserRoleInMatahcingAlert(String User) {
        Element.waitFor(2000);
        String assignedTo = Element.getText(CustomersPage.getAssignedtoDtlsInTable);
        if (assignedTo.equalsIgnoreCase(User)) {
            System.out.println("successfully assigned to the user: " + User);
        } else {
            fail("Unable to assign alert to the: " + User);
        }
    }

    @When("^Assign the case to the \"([^\\\"]*)\", \"([^\\\"]*)\", with \"([^\\\"]*)\" not present in the dropdown$")
    public void assignCaseToTheGroup(String Group, String User, String NonGroup) {
        Element.waitFor(2000);
        Element.click(CustomersPage.AssignTask, "Assing Task");
        List<WebElement> getGroupIdElem = driver.findElements(By.xpath(CustomersPage.getGroupIds));
        List<String> groupIdNames = new ArrayList<String>();
        for (WebElement element : getGroupIdElem) {
            groupIdNames.add(element.getText());
        }
        if (groupIdNames.contains(NonGroup)) {
            fail(NonGroup + " present in the group id dropdown");
        }
        Element.select(CustomersPage.selectGroupId, "SelectGroupID", Group);
        Element.click(CustomersPage.searchAssignGroup, "Search Group");
        String user = CustomersPage.selectUserToAssign.replaceAll("X", User);
        By selectUser = By.xpath(user);
        Element.click(selectUser, "Select User");
        Element.enterText(CustomersPage.EnterAssignComment, "Enter comments", "test");
        Element.click(CustomersPage.saveComment, "save comments");
    }

    @Then("^Verify whether case is assigned to the \"([^\\\"]*)\"$")
    public void verifyCaseIsAssignedToTheUserRole(String User) {
        Element.waitFor(2000);
        if (Element.IsDisplayed(CustomersPage.expandCaseManagement)) {
            Element.click(CustomersPage.expandCaseManagement, "Case management");
        }
        String assignedTo = Element.getText(CustomersPage.getAssignedToDtls);
        if (assignedTo.equalsIgnoreCase(User)) {
            System.out.println("successfully assigned to the user: " + User);
        } else {
            fail("Unable to assign alert to the: " + User);
        }
    }

    @When("^Search for the case with Case ID$")
    public void searchCaseWithCaseID() {
        Element.waitFor(2000);
        Element.click(AllCasesPage.clearButton, "Clear ");
        Element.waitFor(2000);
        System.out.println(Constants.getCaseId());
        Element.enterText(AllCasesPage.inputCaseId, "Case ID", Constants.getCaseId());
        Element.click(AllCasesPage.searchButton, "Search");
    }

    @Then("^Verify whether case is assigned to the \"([^\\\"]*)\" in matching cases$")
    public void verifyCaseIsAssignedToTheUserRoleInMatahcingCases(String User) {
        verifyUserRoleInMatahcingAlert(User);
    }

    @When("^CreatePersonalAssociatedParty \"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\"$")
    public void createPersonalAssociatedParty(String AssociatedPartyFirstName, String AssociatedPartyLastName,
                                              String AssociatedPartyCategory, String AssociatedPartyOccupation) {
        Element.click(AssociatedPartiesPage.imgButtonCreateAssociatedParty, "Create Associated Party");
        Element.javaScriptClick(AssociatedPartiesPage.optionPersonalAssociatedParty,
                "Create Personal Associated Party");
        Element.enterText(AssociatedPartiesPage.inputFirstName, "Associated Party FirstName",
                AssociatedPartyFirstName);
        Element.enterText(AssociatedPartiesPage.inputLastName, "Associated Party LastName",
                AssociatedPartyLastName);
        Element.select(AssociatedPartiesPage.dropdownCategory, "Associated Party category",
                AssociatedPartyCategory);
        Element.enterText(AssociatedPartiesPage.inputAssociatedPartyOccupation, "Associated Party Occupation",
                AssociatedPartyOccupation);
        Random random = new Random();

        int AssociatedPartyTaxNumber = 100000 + random.nextInt(900000);

        Element.enterText(AssociatedPartiesPage.inputAssociatedPartyTaxNumber, "Associated Party TAX number",
                Integer.toString(AssociatedPartyTaxNumber));
        Constants.taxNo = Integer.toString(AssociatedPartyTaxNumber);
        System.out.println(AssociatedPartyTaxNumber);
        Element.click(AssociatedPartiesPage.buttonSave, "Save button");
        Element.waitForProcessingPopup();
    }

    @When("^Select the alert from the search results$")
    public void selectAlertFromResult() {
        Element.waitFor(4000);
        JavascriptExecutor je = (JavascriptExecutor) driver;
        WebElement tableresults = driver.findElement(By.xpath(CustomersPage.moveAlertID));
        je.executeScript("arguments[0].scrollIntoView(true);", tableresults);
        Element.click(CustomersPage.selectAlertID, "select AlertID");
    }

    @When("^Add assosiated party to the alert$")
    public void addAssosiatedParyToTheAlert() {
        Element.mouseOver(CustomersPage.subjectDropDown, "Subject dropdown");
        Element.click(CustomersPage.OtherAssosiatedParty, "Other Assosiated Party");
        Element.click(CustomersPage.linkAssosiatedParty, "Other Assosiated Party");
        Element.waitFor(2000);
        Element.click(AllCasesPage.clearButton, "Clear ");
        Element.waitFor(2000);
        Element.enterText(CustomersPage.searchByTaxNumber, "TaxNumber", Constants.taxNo);
        Element.click(AllCasesPage.searchButton, "Search");
        Element.waitFor(2000);
        Element.click(CustomersPage.linkAP, "Link AP");
    }

    @When("^Assign the related alerts to the \"([^\\\"]*)\", \"([^\\\"]*)\", with \"([^\\\"]*)\" not present in the dropdown$")
    public void assignRelatedAlertsToTheGroup(String Group, String User, String NonGroup) {
        Element.waitFor(2000);
        Element.click(CustomersPage.entityDropdown, "Entity Dropdown");
        Element.click(CustomersPage.relatedAlerts, "Related Alerts");
        Element.click(CustomersPage.selectAllAlert, "Select All alerts");
        Element.click(CustomersPage.assignButton, "Assign Button");
        Element.waitFor(2000);
        List<WebElement> getGroupIdElem = driver.findElements(By.xpath(CustomersPage.getGroupIds));
        List<String> groupIdNames = new ArrayList<String>();
        for (WebElement element : getGroupIdElem) {
            groupIdNames.add(element.getText());
        }
        if (groupIdNames.contains(NonGroup)) {
            fail(NonGroup + " present in the group id dropdown");
        }
        Element.select(CustomersPage.selectGroupId, "SelectGroupID", Group);
        Element.click(CustomersPage.searchAssignGroup, "Search Group");
        String user = CustomersPage.selectUserToAssign.replaceAll("X", User);
        By selectUser = By.xpath(user);
        Element.click(selectUser, "Select User");
        Element.enterText(CustomersPage.EnterAssignComment, "Enter comments", "test");
        Element.click(CustomersPage.saveComment, "save comments");
    }

    @Then("^Verify whether related alerts are assigned to the \"([^\\\"]*)\" in matching cases$")
    public void verifyRelatedAlertsAreAssignedToTheUserRoleInMatahcingCases(String User) {
        verifyUserRoleInMatahcingAlert(User);
    }

    @Then("^Verify whether assign action is not present for the alert$")
    public void assignActionNotPresentForTheAlert() {
        if (Element.IsDisplayed(CustomersPage.AssignTask)) {
            fail("Assign action is present for the alert");
        }
        if (Element.isDisplayed(CustomersPage.assignSearchAlert)) {
            fail("Assign action is present for the alert");
        }
        Allure.step("assign action is not present for the alert");
    }

    @When("^Select the matching alerts and assign the alert to the \"([^\\\"]*)\", \"([^\\\"]*)\", with \"([^\\\"]*)\" not present in the dropdown$")
    public void assignMatchingAlertToTheGroup(String Group, String User, String NonGroup) {
        Element.waitFor(2000);
        JavascriptExecutor je = (JavascriptExecutor) driver;
        WebElement matchingResults = driver.findElement(By.xpath(CustomersPage.scrollToMatchingAlert));
        je.executeScript("arguments[0].scrollIntoView(true);", matchingResults);
        Element.click(CustomersPage.selectMatchingAlert, "select matching alert");
        Element.click(CustomersPage.AssignTask, "Assing Task");

        List<WebElement> getGroupIdElem = driver.findElements(By.xpath(CustomersPage.getGroupIds));
        List<String> groupIdNames = new ArrayList<String>();
        for (WebElement element : getGroupIdElem) {
            groupIdNames.add(element.getText());
        }
        if (groupIdNames.contains(NonGroup)) {
            fail(NonGroup + " present in the group id dropdown");
        }
        Element.select(CustomersPage.selectGroupId, "SelectGroupID", Group);
        Element.click(CustomersPage.searchAssignGroup, "Search Group");
        String user = CustomersPage.selectUserToAssign.replaceAll("X", User);
        By selectUser = By.xpath(user);
        Element.click(selectUser, "Select User");
        Element.enterText(CustomersPage.EnterAssignComment, "Enter comments", "test");
        Element.click(CustomersPage.saveComment, "save comments");
    }

    @When("^Verify the search results of the case with Case ID, Sub type and Customer name \"([^\\\"]*)\", \"([^\\\"]*)\"$")
    public void searchCaseWithCaseIDSubTypeCustomerName(String Type, String CustomerName) {
        Element.waitFor(2000);
        Element.click(AllCasesPage.clearButton, "Clear ");
        Element.waitFor(2000);
        System.out.println(Constants.getCaseId());
        Element.enterText(AllCasesPage.inputCaseId, "Case ID", Constants.getCaseId());
        if (Element.isDisplayed(AllCasesPage.expand_Supplementarty_Link)) {
            Element.click(AllCasesPage.expand_Supplementarty_Link, "Link to expand");
        }
        Element.select(AllCasesPage.dropdownTypeSubType, "CustomerType", Type);
        Element.click(AllCasesPage.searchButton, "Search");
        Element.waitFor(2000);
        if (Element.isDisplayed(CustomersPage.counterPartyErrorText)) {
            fail("Error message displayed for the case search");
        }
        if (!Element.isDisplayed(AllCasesPage.caseSearchResults)) {
            fail("No results displayed for case search");
        }
        Element.click(AllCasesPage.clearButton, "Clear ");
        if (Element.isDisplayed(AllCasesPage.expand_LinkedTo_Link)) {
            Element.click(AllCasesPage.expand_LinkedTo_Link, "Link to expand");
        }
        Element.enterText(AllCasesPage.inputCustomerName, "Enter customer name", CustomerName);
        Element.click(AllCasesPage.searchButton, "Search");
        Element.waitFor(2000);
        if (Element.isDisplayed(CustomersPage.counterPartyErrorText)) {
            fail("Error message displayed for the case search");
        }
        if (!Element.isDisplayed(AllCasesPage.caseSearchResults)) {
            fail("No results displayed for case search");
        }
    }

    @When("^Search customer with \"([^\"]*)\",\"([^\"]*)\" and risk attributes$")
    public void searchCustomer(String CustomerID, String CustomerType) throws Throwable {
        Element.click(CustomersPage.buttonClear, "Clear");
        Element.enterText(CustomersPage.inputCustomerId, "Customer Id", CustomerID);
        if (Element.isDisplayed(CustomersPage.plusbutton_Supplementary_Attributes)) {
            Element.click(CustomersPage.plusbutton_Supplementary_Attributes, "SUPPLEMENTARY ATTRIBUTES plus button");
        }
        Element.select(CustomersPage.dropdown_CUSTOMER_TYPE, "CustomerType", CustomerType);
        Element.click(CustomersPage.buttonSearch, "Search");
        WebDriverWait wait = new WebDriverWait(driver, (60));
        wait.until(ExpectedConditions.elementToBeClickable(CustomersPage.tableCellCustomerName));
        Element.isDisplayed(CustomersPage.tableCellCustomerName);
        Element.click(CustomersPage.buttonClear, "Clear");
        Element.enterText(CustomersPage.inputCustomerId, "Customer Id", CustomerID);
        if (Element.isDisplayed(AllCasesPage.cddKycRiskAttributesExpand)) {
            Element.click(AllCasesPage.cddKycRiskAttributesExpand, "CDD Key Risk attributes plus button");
        }
        Element.select(CustomersPage.pepFlag, "PEP Flag", "Yes");
        Element.select(CustomersPage.sanctionedFlag, "Sanctioned Flag", "Yes");
        Element.click(CustomersPage.buttonSearch, "Search");
        if (Element.isDisplayed(CustomersPage.errorText)) {
            fail("Error message displayed for the customer search");
        }
    }

    @When("^Search for Counterparty with \"([^\\\"]*)\", \"([^\\\"]*)\"$")
    public void searchByCounterpartyID(String ID, String OrgUnit) {
        Element.click(CustomersPage.buttonClear, "Clear");
        if (ID.equals("")) {
            Element.enterText(CounterPartiesPage.inputCounterpartyId, "Counterparty ID", Constants.originatorId);

        } else {
            Element.enterText(CounterPartiesPage.inputCounterpartyId, "Counterparty ID", ID);
        }
        if (Element.isDisplayed(AllCasesPage.expandSupplementary)) {
            Element.click(AllCasesPage.expandSupplementary, "expand supplementarty plus button");
        }
        Element.select(AllCasesPage.selectOrgUnit, "Select ORg Unit", OrgUnit);
        Element.click(CustomersPage.buttonSearch, "Search");
        Element.waitForProcessingPopup();
        if (Element.isDisplayed(CustomersPage.errorText)) {
            fail("Error message displayed for the counterparty search");
        }
    }

    @When("^Search for the assosiated party with \"([^\"]*)\",\"([^\"]*)\" and risk attributes$")
    public void searchForTheAssosiatedPartyWithRiskAttributes(String Name, String AssociatedPartyType) throws Throwable {
        Element.click(AssociatedPartiesPage.buttonClear, "Clear");
        Element.enterText(AssociatedPartiesPage.inputAssociatedPartyName, "Name", Name);
        visibilityOfElement(AssociatedPartiesPage.plusButtonSupplementaryAttributes);
        Element.click(AssociatedPartiesPage.plusButtonSupplementaryAttributes, "Supplementary Attributes Plus");
        Element.select(AssociatedPartiesPage.dropdownAssociatedPartyType, "Associated Party Type",
                AssociatedPartyType);

        if (Element.isDisplayed(AllCasesPage.cddKycRiskAttributesExpand)) {
            Element.click(AllCasesPage.cddKycRiskAttributesExpand, "CDD Key Risk attributes plus button");
        }
        Element.select(CustomersPage.pepFlag, "PEP Flag", "Yes");
        Element.select(CustomersPage.sanctionedFlag, "Sanctioned Flag", "Yes");
        Element.click(AssociatedPartiesPage.buttonSearch, "search button");
        Element.waitFor(2000);
        if (Element.isDisplayed(CustomersPage.errorText)) {
            fail("Error message displayed for the customer search");
        }
    }


    @When("^Search for the case with Case ID \"([^\\\"]*)\"$")
    public void searchCaseWithCaseIDFromJson(String FolderName) {
        String caseID = null;
        try {
            String filePath = getTestDataJsonPath(FolderName);
            // Read JSON file into JsonNode
            JsonNode jsonNode = readJsonFile(filePath);
            // Access data
            caseID = jsonNode.get("CaseID").asText();
            System.out.println("caseID: " + caseID);
        } catch (IOException e) {
            e.printStackTrace();
        }
        Element.waitFor(2000);
        Element.click(AllCasesPage.clearButton, "Clear ");
        Element.waitFor(2000);
        System.out.println(Constants.getCaseId());
        Element.enterText(AllCasesPage.inputCaseId, "Case ID", caseID);
        Constants.caseId = caseID;
        Element.click(AllCasesPage.searchButton, "Search");
    }

    @When("^Select the case id from search results$")
    public void selectCaseIDfromResutls() {
        Element.waitFor(3000);
        Element.click(AllCasesPage.select_CaseID, "Case ID link");
        Element.waitFor(2000);

    }


    @When("^LinkCustomersToNewCaseFromCustomerDetails \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void linkCustomersToNewCaseFromCustomerDetails(String SuccessMessage, String caseName, String caseDescription,
                                                          String organizationUnit, String TypeSubType) throws InterruptedException {
        Element.click(CreateCasePage.img_CreateCase_icon, "CreateCase");
        Element.waitFor(2000);
        CreateCasePageComponents createCasePageComponents = new CreateCasePageComponents();
        createCasePageComponents.verifyMandatoryFieldsAndCreateCase(caseName, caseDescription, organizationUnit, TypeSubType, SuccessMessage);
        //Element.verifyText(AllCasesPage.label_Success_Message, "Work Flow Action Completed Text", SuccessMessage);

    }

    @When("^Navigate to unlocked customer details page from customer search results$")
    public void navigateToUnlockedCustomerDetailsPageFromCustomerSearchResults() throws Throwable {
        Element.waitFor(1000);
        boolean unlocked = false;
        int i = 1;
        selectCustomer(i);
        Element.waitFor(1000);
        unlocked = Element.isDisplayed(CustomersPage.lockedCustomerMsg);
        while (unlocked == true) {
            Element.click(AllAlertsPage.buttonBackLink, "Back");
            Element.waitFor(2000);
            selectCustomer(i);
            unlocked = Element.isDisplayed(CustomersPage.lockedCustomerMsg);
            i++;
        }
    }

    public void selectCustomer(Integer i) {
        JavascriptExecutor je = (JavascriptExecutor) driver;
        String moveToCustomer = CustomersPage.moveToCustomerDetails.replaceAll("X", Integer.toString(i));
        WebElement tableresults = driver.findElement(By.xpath(moveToCustomer));
        je.executeScript("arguments[0].scrollIntoView(true);", tableresults);
        String selectCustomer = CustomersPage.selectCustomerFromTableToDtls.replaceAll("X", Integer.toString(i));
        By selectCustomerName = By.xpath(selectCustomer);
        Element.click(selectCustomerName, "Select Customer");
    }

    @Then("^AddNoteToCustomerDetailsAndVerify$")
    public void addNoteToCustomerDetailsAndVerify() {
        Element.javaScriptClick(CustomersPage.contentTabSelect, "contentTab");
        Element.click(CustomersPage.notesTabSelect, "NotesTabSelect");
        Element.click(CustomersPage.addNewNote, "Add Note");
        long currTime = System.currentTimeMillis();
        Element.enterText(AllCasesPage.textAreaCommentText, "notes", "Test" + " " + currTime);
        Element.click(AllCasesPage.buttonAddNoteSaveButton, "Save Button");
        Element.scrolldown();
        Element.verifyText(CustomersPage.label_first_row_Note, "Verify Added Note", "Test" + " " + currTime);
    }

    @Then("^LinkCustomerToCustomer \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void linkCustomerToCustomer(String CustomerID, String CustomerCategory, String SuccessMessage) throws InterruptedException {
        Element.javaScriptClick(CustomersPage.subjectTab, "subjectTab");
        Element.click(CustomersPage.customerTab, "customerTab");
        Element.click(CustomersPage.linkAnotheCustomer, "linkAnotheCustomer");
        Element.click(CustomersPage.buttonClear, "Clear");
        Element.enterText(CustomersPage.inputCustomerId, "Customer Id", CustomerID);
        Element.select(CustomersPage.selectCategory, "Customer Category", CustomerCategory);
        Element.click(CustomersPage.buttonSearch, "Search");
        Element.click(CustomersPage.selectCutomer, "select Cutomer");
        Element.waitFor(2000);
        Element.verifyText(AllCasesPage.labelSuccessMessage, "Work Flow Action Completed Text", SuccessMessage);
    }

    @When("^NavigateToCustomerSummaryTab$")
    public void navigateToCustomerSummaryTab() {
        Element.waitFor(2000);
        Element.click(CustomersPage.summaryTab, "Summary Tab");
    }

    @When("^CreateAlertFromCustomer \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void createAlertFromCustomer(String alertDescription, String AlertTypeOrSubType, String AlertOrgUnit,
                                        String ReportingSortCode, String E2E, String Category, String alertReason, String reportedBy,
                                        String alertType, String subCategory, String dueDate, String Bureau, String consent) throws InterruptedException {
        Element.scrolldown();
        Element.waitFor(2000);
        Element.click(CustomersPage.alertTab, "AlertTab");
        Element.javaScriptClick(CustomersPage.createAlertOnCustomer, "CreateNewAlert");
        CreateAlertPageComponents.createAlertAndVerify(alertDescription, AlertTypeOrSubType, AlertOrgUnit,
                ReportingSortCode, E2E, Category, alertReason, reportedBy,
                alertType, subCategory, dueDate, Bureau, consent);

    }

    @When("^CreateNewAlertFromCustomerMainAction \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void createNewAlertFromCustomerMainAction(String alertDescription, String AlertTypeOrSubType, String AlertOrgUnit,
                                                     String ReportingSortCode, String E2E, String Category, String alertReason, String reportedBy,
                                                     String alertType, String subCategory, String dueDate, String Bureau, String consent) throws InterruptedException {
        Element.scrolldown();
        Element.javaScriptClick(CustomersPage.customerMainAction, "Main Action");
        Element.javaScriptClick(CustomersPage.createNewAlertFromMain, "Create NewAlert FromMain");
        CreateAlertPageComponents.createAlertAndVerify(alertDescription, AlertTypeOrSubType, AlertOrgUnit,
                ReportingSortCode, E2E, Category, alertReason, reportedBy,
                alertType, subCategory, dueDate, Bureau, consent);

    }

    @When("^SelectCustomerCheckbox$")
    public void selectCustomerCheckbox() {
        Element.waitFor(3000);
        Element.waitForProcessingPopup();
        Element.scrolldown();
        Element.javaScriptClick(CustomersPage.selectCheckBox, "Select Customer");
    }

    @When("^CreateNewAlertFromCustomerMatchResults \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void createNewAlertFromCustomerMatchResults(String alertDescription, String AlertTypeOrSubType, String AlertOrgUnit,
                                                       String ReportingSortCode, String E2E, String Category, String alertReason, String reportedBy,
                                                       String alertType, String subCategory, String dueDate, String Bureau, String consent) throws InterruptedException {
        Element.scrolldown();
        Element.waitFor(1000);
        Element.javaScriptClick(CustomersPage.createNewAlertFromSelectedCus, "Create NewAlert From Selected Customer");
        Element.waitFor(1000);
        CreateAlertPageComponents.createAlertAndVerify(alertDescription, AlertTypeOrSubType, AlertOrgUnit,
                ReportingSortCode, E2E, Category, alertReason, reportedBy,
                alertType, subCategory, dueDate, Bureau, consent);

    }

    @When("^CreateCaseFromCustomer \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void createCaseFromCustomer(String caseName, String caseDescription,
                                       String organizationUnit, String TypeSubType, String SuccessMessage) throws InterruptedException {
        Element.scrolldown();
        Element.javaScriptClick(CustomersPage.caseTabCustomer, "Case Tab");
        Element.javaScriptClick(CustomersPage.createCaseOnCus, "createNewCase");
        CreateCasePageComponents createCasePageComponents = new CreateCasePageComponents();
        createCasePageComponents.verifyMandatoryFieldsAndCreateCase(caseName, caseDescription, organizationUnit, TypeSubType, SuccessMessage);
    }

    @When("^CreateNewCaseFromCustomerMainAction \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void createNewCaseFromCustomerMainAction(String caseName, String caseDescription,
                                                    String organizationUnit, String TypeSubType, String SuccessMessage) throws InterruptedException {
        Element.waitFor(1000);
        Element.javaScriptClick(CustomersPage.customerMainAction, "Main Action");
        Element.waitFor(1000);
        Element.javaScriptClick(CustomersPage.createNewCaseFromMain, "Create New Case FromMain");
        CreateCasePageComponents createCasePageComponents = new CreateCasePageComponents();
        createCasePageComponents.verifyMandatoryFieldsAndCreateCase(caseName, caseDescription, organizationUnit, TypeSubType, SuccessMessage);
    }

    @When("^CreateNewCaseFromCustomerMatchResults \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void createNewCaseFromCustomerMatchResults(String caseName, String caseDescription,
                                                      String organizationUnit, String TypeSubType, String SuccessMessage) throws InterruptedException {
        Element.scrolldown();
        Element.waitFor(1000);
        Element.javaScriptClick(CustomersPage.createNewCaseFromSelectedCus, "Create New Case From Selected Customer");
        Element.waitFor(1000);
        CreateCasePageComponents createCasePageComponents = new CreateCasePageComponents();
        createCasePageComponents.verifyMandatoryFieldsAndCreateCase(caseName, caseDescription, organizationUnit, TypeSubType, SuccessMessage);
    }

    @When("^ClickAssignToMeFromSearchResults$")
    public void clickAssignToMeFromSearchResults() {
        Element.scrolldown();
        Element.waitFor(1000);
        Element.click(CustomersPage.assignToMeLink, "AssignToMe");
    }

    @Then("^Verify whether the downloaded report have the same column order as expected for the case as data source$")
    public void columnOrderForCaseStatusNew() {
        String caseStatusList = "Case ID,Case Type,Sub Type,Creation Date,Case Reason,Case Status,Case Risk,Case Priority,Assigned By,Assigned To,Created By,Org Unit,Last Updated,Case Age,Status Timestamp,Due Timestamp,Latest Close Reason,Previous Status,Previous Previous Status,Pending Days,Current Time in Pending,Wake Up Date,Division,Customer Type,Type,Bureau,HRCM Pending Reason,Category,Consent,Initial Consent Timestamp,Latest Consent Timestamp,Customer Management Category,Latest Decision,Decision Changed?,Latest Pending Reason";
        String[] caseStatuslist = caseStatusList.split(",");
        List<String> UIDetailViewList = new ArrayList<>(Arrays.asList(caseStatuslist));
        System.out.println(UIDetailViewList);
        Element.click(ReportBuilderPage.export_detailView, "ExportDetailView");
        Element.waitFor(6000);
        List<String> columnNames = null;
        List<String> columnNameList = new ArrayList<>();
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
        int i = 0;
        for (String fields : UIDetailViewList) {
            String xx = columnNameList.get(i);
            if (!fields.equalsIgnoreCase(columnNameList.get(i))) {
                System.out.println(fields + " " + columnNameList.get(i));
                fail("column order not as expected");
            }
            i++;
        }
    }

    @Then("^Verify no error message is diplayed in tweleve months dashboard$")
    public void verifyNoErrorMessageIsDiplayedIn12MonthsDashbaord() {
        Element.waitFor(4000);
        if (Element.isDisplayed(CustomersPage.errorText)) {
            fail("Error message displyaed tweleve months dashboard");
        }
    }


}
