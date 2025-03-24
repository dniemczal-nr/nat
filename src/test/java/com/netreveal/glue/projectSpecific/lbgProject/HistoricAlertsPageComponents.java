package com.netreveal.glue.projectSpecific.lbgProject;

import static org.junit.Assert.assertEquals;
import static org.junit.Assert.assertFalse;
import static org.junit.Assert.assertTrue;
import static org.junit.Assert.fail;
//import com.cucumber.listener.Reporter;
//import com.netreveal.pageobjects.AccountsPage;
//import com.netreveal.pageobjects.AllAlertsPage;
//import com.netreveal.pageobjects.AllCasesPage;
//import com.netreveal.pageobjects.CustomersPage;
//import com.netreveal.pageobjects.HistoricAlertsPage;
//import com.netreveal.pageobjects.ReportBuilderPage;
//import com.netreveal.resuable.Constants;
//import com.netreveal.resuable.Element;
//import com.netreveal.resuable.FrameWorkException;
//import com.opencsv.CSVReader;
//import com.opencsv.exceptions.CsvValidationException;
//import commonFunctions.Common;
//
//import cucumber.api.java.en.Then;
//import cucumber.api.java.en.When;

//import gherkin.lexer.Hi;

import com.netreveal.glue.projectSpecific.lbgProject.commonFunctions.Common;
import com.netreveal.pages.projectSpecific.lbgProject.*;
import com.netreveal.glue.projectSpecific.lbgProject.reusable.*;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;


import io.qameta.allure.Allure;
import org.junit.Assert;
import org.openqa.selenium.By;
import org.openqa.selenium.JavascriptExecutor;

import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.ui.ExpectedConditions;
import org.openqa.selenium.support.ui.WebDriverWait;

import java.awt.*;
import java.awt.event.KeyEvent;
import java.io.File;
import java.io.FileNotFoundException;
import java.io.FileReader;
import java.io.IOException;
import java.text.DateFormat;

import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Calendar;
import java.util.Date;
import java.util.List;

public class HistoricAlertsPageComponents extends Common {

    //private CSVReader csvReader;
    private String[] csvCell;
    String actual;

    @Then("^search by \"([^\"]*)\"$")
    public void searchByCustomerID(String CustomerID) {
        Element.click(HistoricAlertsPage.button_Clear, "Clear button");
        System.out.println(CustomerID);
        Element.enterText(HistoricAlertsPage.input_CustomerId, "Customer ID", CustomerID);
        Element.click(HistoricAlertsPage.button_Search, "Search");
        // VerifySearchResultsInTable(HistoricAlertsPage.table_column_Customer_ID,
        // "Customer ID", "Customer ID");
        if (Element.isDisplayed(CustomersPage.errorText)) {
            fail("Error message displayed for the historic alert searchm with customer id");
        }
    }

    @Then("^click on customer link$")
    public void clickOnCustomerLink() {
        Element.click(HistoricAlertsPage.Customer_hyperlink, "Customer hyperlink");
        Element.waitFor(2000);
        String expected = "EIM: Historic Customer Details: Johny Will Jordan";
        String Actual = driver.findElement(By.xpath("//h1")).getText();

        if (expected.equals(Actual)) {
            System.out.println("Customer summary screen displayed");
        } else {
            System.out.println("Customer summary screen not displayed");
        }

    }

    @Then("^click on MoreCustomerInformationPopUp$")
    public void clickOnMoreCustomerInformationPopUp() throws InterruptedException {
        Element.click(HistoricAlertsPage.MoreInfo_PopUp, "MoreInfoPopup");
        Element.isDisplayed(HistoricAlertsPage.PopupWindow);
    }

    @Then("^searchbyName \"([^\"]*)\" \"([^\"]*)\"$")
    public void searchByName(String ForeName, String LastName) {
        Element.click(HistoricAlertsPage.button_Clear, "Clear button");
        Element.enterText(HistoricAlertsPage.input_ForeName, "Forename", ForeName);
        Element.enterText(HistoricAlertsPage.input_LastName, "Lastname", LastName);
        Element.click(HistoricAlertsPage.button_Search, "Search");
        verifySearchResultsInTable(HistoricAlertsPage.table_column_Customer_ID, "Customer ID", "Customer ID");

    }

    /*
     * @Then("^searchbyLastname \"([^\"]*)\"$") public void
     * search_by_Lastname(String LastName) {
     * Element.click(HistoricAlertsPage.button_Clear, "Clear button");
     * Element.enterText(HistoricAlertsPage.input_LastName, "Lastname", LastName);
     * Element.click(HistoricAlertsPage.button_Search, "Search");
     * VerifySearchResultsInTable(HistoricAlertsPage.table_column_Customer_ID,
     * "Customer ID", "Customer ID");
     *
     * }
     */
    @Then("^searchbyPostcode \"([^\"]*)\"$")
    public void searchByPostcode(String Postcode) {
        Element.click(HistoricAlertsPage.button_Clear, "Clear button");
        Element.enterText(HistoricAlertsPage.input_Postcode, "Postcode", Postcode);
        Element.click(HistoricAlertsPage.button_Search, "Search");
        verifySearchResultsInTable(HistoricAlertsPage.table_column_Customer_ID, "Customer ID", "Customer ID");

    }

    @Then("^searchbyCompanyName \"([^\"]*)\"$")
    public void searchByCompanyName(String CompanyName) {
        Element.click(HistoricAlertsPage.button_Clear, "Clear button");
        Element.enterText(HistoricAlertsPage.input_CompanyName, "CompanyName", CompanyName);
        Element.click(HistoricAlertsPage.button_Search, "Search");
        verifySearchResultsInTable(HistoricAlertsPage.table_column_Customer_ID, "Customer ID", "Customer ID");

    }

    @Then("^searchbyProofOfIdentity \"([^\"]*)\"$")
    public void searchByProofOfIdentity(String ProofOfIdentity) {
        Element.click(HistoricAlertsPage.button_Clear, "Clear button");
        Element.enterText(HistoricAlertsPage.input_ProofOfIdentity, "ProofOfIdentity", ProofOfIdentity);
        Element.click(HistoricAlertsPage.button_Search, "Search");
        verifySearchResultsInTable(HistoricAlertsPage.table_column_Customer_ID, "Customer ID", "Customer ID");

    }

    @Then("^searchbyDOB \"([^\"]*)\",\"([^\"]*)\"$")
    public void searchByDOB(String DOBFrom, String DOBTo) {
        Element.click(HistoricAlertsPage.button_Clear, "Clear button");
        Element.enterText(HistoricAlertsPage.input_DATE_OF_BIRTH_FROM, "DOB", DOBFrom);
        Element.enterText(HistoricAlertsPage.input_DATE_OF_BIRTH_TO, "DOB", DOBTo);

        Element.click(HistoricAlertsPage.button_Search, "Search");
        verifySearchResultsInTable(HistoricAlertsPage.table_column_Customer_ID, "Customer ID", "Customer ID");

    }

    @Then("^searchbyCountry \"([^\"]*)\"$")
    public void searchByCountry(String Country) {
        Element.click(HistoricAlertsPage.button_Clear, "Clear button");
        Element.enterText(HistoricAlertsPage.input_Country, "Country", Country);
        Element.click(HistoricAlertsPage.button_Search, "Search");
        verifySearchResultsInTable(HistoricAlertsPage.table_column_Customer_ID, "Customer ID", "Customer ID");

    }

    @Then("^searchbyOccupation \"([^\"]*)\"$")
    public void searchByOccupation(String Occupation) {
        Element.click(HistoricAlertsPage.button_Clear, "Clear button");
        Element.enterText(HistoricAlertsPage.input_OCCUPATION, "Occupation", Occupation);
        Element.click(HistoricAlertsPage.button_Search, "Search");
        verifySearchResultsInTable(HistoricAlertsPage.table_column_Customer_ID, "Customer ID", "Customer ID");

    }

    @Then("^searchbyNationality \"([^\"]*)\"$")
    public void searchByNationality(String Nationality) {
        Element.click(HistoricAlertsPage.button_Clear, "Clear button");
        Element.enterText(HistoricAlertsPage.input_NATIONALITIY, "Nationality", Nationality);
        Element.click(HistoricAlertsPage.button_Search, "Search");
        verifySearchResultsInTable(HistoricAlertsPage.table_column_Customer_ID, "Customer ID", "Customer ID");

    }

    @Then("^searchbyAsssociationDate \"([^\"]*)\",\"([^\"]*)\"$")
    public void searchByAsssociationDate(String AsssociationDateFrom, String AsssociationDateTo) {
        Element.click(HistoricAlertsPage.button_Clear, "Clear button");
        Element.enterText(HistoricAlertsPage.input_Association_Date_From, "AsssociationDate", AsssociationDateFrom);
        Element.enterText(HistoricAlertsPage.input_Association_Date_To, "AsssociationDate", AsssociationDateTo);

        Element.click(HistoricAlertsPage.button_Search, "Search");
        verifySearchResultsInTable(HistoricAlertsPage.table_column_Customer_ID, "Customer ID", "Customer ID");

    }

    @Then("^searchbyFirstNameAndLastName \"([^\"]*)\",\"([^\"]*)\"$")
    public void searchByFirstNameAndLastName(String FirstName, String LastName) {
        Element.click(HistoricAlertsPage.button_Clear, "Clear button");
        Element.enterText(HistoricAlertsPage.input_ForeName, "FirstName", FirstName);
        Element.enterText(HistoricAlertsPage.input_LastName, "LastName", LastName);
        Element.click(HistoricAlertsPage.button_Search, "Search");
        verifySearchResultsInTable(HistoricAlertsPage.table_column_Customer_ID, "Customer ID", "Customer ID");

    }

    @Then("^Verify HistoricAlertTab is displayed$")
    public void verifyHistoricAlertTabIsDisplayed() {
        Element.verifyText(HistoricAlertsPage.HistoricAlertTab, "Verify tab", "Historic Alerts");

    }

    @Then("^Click on HistoricAlertTab$")
    public void clickOnHistoricAlertTab() {
        Element.click(HistoricAlertsPage.HistoricAlertTab, "HistoricAlertTab");

    }

    @Then("^Verify HistoricAlertsFor CustomerCategory SubjectRemediationType Customer Status is displayed$")
    public void verifyHistoricAlertsForCustomerCategorySubjectRemediationTypeCustomerStatusIsDisplayed() {

        Element.verifyText(HistoricAlertsPage.HistoricAlertsFor, "Verify tab", "Historic Alerts For");
        Element.verifyText(HistoricAlertsPage.SubjectRemediationType, "Verify tab", "Subject Remediation Type");
        Element.verifyText(HistoricAlertsPage.CustomerCategory, "Verify tab", "Customer Category");
        Element.verifyText(HistoricAlertsPage.CustomerStatus, "Verify tab", "Customer Status");
    }

    @Then("^Check Alerts are displayed as list$")
    public void checkAlertsAreDisplayedAsList() {
        Element.verifyText(HistoricAlertsPage.ListView, "Verify tab", "List View");
    }

    @Then("^Click AlertID$")
    public void clickAlertID() {
        WebDriverWait wait = new WebDriverWait(driver, (60));
        wait.until(
                ExpectedConditions.visibilityOfAllElementsLocatedBy(HistoricAlertsPage.tablesearchforHA_Cell_AlertID));
        Constants.alertId = Element.getText(HistoricAlertsPage.tablesearchforHA_Cell_AlertID);
        Element.scrolldown();
        Element.click(HistoricAlertsPage.tablesearchforHA_Cell_AlertID, "Alert ID " + Constants.alertId);

    }

    @Then("^verify link arrow not displayed for alerts$")
    public void verifyLinkArrowNotDisplayedForAlerts() throws InterruptedException {

        boolean w1 = Element.isDisplayed(AllAlertsPage.buttonLinkToCurrentCase);
        System.out.println(w1);
        if (w1 == false) {
            Allure.step("Link arrow not displayed to the user");
        } else {
            fail("Link arrow  displayed to the user");
        }

    }

    @Then("^verifyHistoricAlertFor \"([^\"]*)\"$")
    public void verifyHistoricAlertFor(String CustomerName) {

        String HistorricAlertsFor = driver
                .findElement(By.xpath(
                        "//span[@class='pairRight fieldspan_LBG_HA_CustomerHistoricAlerts_HistoricAlertsFor ']/span"))
                .getText();
        String[] s2 = HistorricAlertsFor.split(": ");
        System.out.println(s2[1]);
        System.out.println(CustomerName);
        if (CustomerName.equals(s2[1])) {
            Allure.step("Customer name is same as HistoricalAlertsFor");
        } else {
            fail("Customer name is not same as HistoricalAlertsFor");
        }

    }

    @Then("^verifyListViewColumn$")
    public void verifyListViewColumn() throws InterruptedException {

        boolean col1 = Element.isDisplayed(HistoricAlertsPage.table_column_ExtAlertStatus);
        boolean col2 = Element.isDisplayed(HistoricAlertsPage.table_column_AlertType);
        boolean col3 = Element.isDisplayed(HistoricAlertsPage.table_column_Domain);
        boolean col4 = Element.isDisplayed(HistoricAlertsPage.table_column_DateRaised);
        boolean col5 = Element.isDisplayed(HistoricAlertsPage.table_column_ExtAlertPrevStatus);
        boolean col6 = Element.isDisplayed(HistoricAlertsPage.table_column_LBGUCAType);
        boolean col7 = Element.isDisplayed(HistoricAlertsPage.table_column_OriginalScore);
        boolean col8 = Element.isDisplayed(HistoricAlertsPage.table_column_SubType);
        boolean col9 = Element.isDisplayed(HistoricAlertsPage.table_column_ExtStatusDate);
        boolean col10 = Element.isDisplayed(HistoricAlertsPage.table_column_AlertID);
        boolean col11 = Element.isDisplayed(AccountsPage.AlertDescription);
        if ((col1 == true) && (col2 == true) && (col3 == true) && (col4 == true) && (col5 == true) && (col6 == true)
                && (col7 == true) && (col8 == true) && (col9 == true) && (col10 == true) && (col11 == false)) {
            Allure.step("List View fields displayed");
        } else {
            fail("List View fields not displayed");
        }

    }

    @Then("^verifyMatchingCustomertablecolumns")
    public void verifyMatchingCustomertablecolumns() throws InterruptedException {
        if ((Element.isDisplayed(HistoricAlertsPage.table_column_Customer_ID))
                && (Element.isDisplayed(HistoricAlertsPage.table_column_Customer_Name))
                && (Element.isDisplayed(HistoricAlertsPage.table_column_DOB))
                && (Element.isDisplayed(HistoricAlertsPage.table_column_Customer_Address))
                && (Element.isDisplayed(HistoricAlertsPage.table_column_AssociationDate))
                && (Element.isDisplayed(HistoricAlertsPage.table_column_Nationality))
                && (Element.isDisplayed(HistoricAlertsPage.table_column_Occupation))
                && (Element.isDisplayed(HistoricAlertsPage.table_column_POI))
                && (Element.isDisplayed(HistoricAlertsPage.table_column_MoreInfo))) {
            Allure.step("Customer table column displayed");
        } else {
            fail("Customer table column not displayed");
        }

    }

    @Then("^ClickExporttoCSV")
    public void clickExporttoCSV() {
        Element.click(HistoricAlertsPage.button_ExportCSV, "Export To CSV");
    }

    @Then("^VerifyCustomerStatus \"([^\"]*)\"$")
    public void verifyCustomerStatus(String CustomerStatus) {
        String Expected = Element.getText(HistoricAlertsPage.Text_CustomerStatus);
        if (Expected.equals(CustomerStatus)) {

            Allure.step("Customer Status is Active");
        } else {
            fail("Customer Status is not Active");
        }
    }

    @Then("^VerifySearchPageFields$")
    public void verifySearchPageFields() throws InterruptedException {
        if ((Element.isDisplayed(HistoricAlertsPage.Text_CustomerID))
                && (Element.isDisplayed(HistoricAlertsPage.Text_CompanyName))
                && (Element.isDisplayed(HistoricAlertsPage.Text_ForeName))
                && (Element.isDisplayed(HistoricAlertsPage.Text_LastName))
                && (Element.isDisplayed(HistoricAlertsPage.Text_Postcode))
                && (Element.isDisplayed(HistoricAlertsPage.Text_DateofBirth))
                && (Element.isDisplayed(HistoricAlertsPage.Text_Nationality))
                && (Element.isDisplayed(HistoricAlertsPage.Text_ProofOfIdentity))
                && (Element.isDisplayed(HistoricAlertsPage.Text_AssociationDate))
                && (Element.isDisplayed(HistoricAlertsPage.Text_Country))
                && (Element.isDisplayed(HistoricAlertsPage.Text_Occupation))) {
            Allure.step("All search page field displayed");
        } else {
            fail("All search page field not displayed");
        }
    }

    @Then("^VerifyAlertIDHyperlink$")
    public void verifyAlertIDHyperlink() {
        String content = "//tr[@id='LBG_HA_HistoricAlertCustomerrow0']/td/a";
        List<WebElement> hrefs = driver.findElements(By.xpath(content));

        if (hrefs.size() > 0) {
            Allure.step("Alert Id is hyperlink");
        } else {
            fail("Alert Id is not hyperlink");
        }
    }

    @Then("^VerifyCustomerIDHyperlink$")
    public void verifyCustomerIDHyperlink() {
        String content = "//span[@class='pairRight fieldspan_LBG_HA_CustomerDetailsID ']/a";
        List<WebElement> hrefs = driver.findElements(By.xpath(content));

        if (hrefs.size() > 0) {
            Allure.step("Customer Id is hyperlink");
        } else {
            fail("Customer Id is not hyperlink");
        }
    }

    @Then("^ClickCustomerID$")
    public void clickCustomerID() {

        Element.click(HistoricAlertsPage.link_CustomerID, "Link_CustomerID");
    }

    @Then("^VerifySearchResultsInTable \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void verifySearchResultsInTable(By tableColumn, String expectedData, String label) {
        JavascriptExecutor jse = (JavascriptExecutor) driver;
        jse.executeScript("window.scrollBy(0,350)", "");
        By tableColumn1 = tableColumn;
        List<WebElement> searchTableRows = driver.findElements(tableColumn1);

        Element.waitFor(5000);
        boolean typeFound = true;
        for (int i = 0; i < searchTableRows.size(); i++) {
            System.out.println(searchTableRows.size());
            String type = searchTableRows.get(i).getText();

            if (type.equals(expectedData)) {
                System.out.println("type:" + i + type);
                typeFound = true;
                break;
            } else {
                System.out.println("type:" + type);
                typeFound = false;
                break;
            }

        }

        if (typeFound == true) {
            Allure.step("Historic Alert marked against " + label + " : " + expectedData
                    + " successfully displayed to the user");
            // CRAFT_Report.LogInfo("Verify Search Result", "Cases Marked against"
            // +label+":"+expectedData+ " successfully displayed to the user", Status.PASS);
            // Customers marked against chosen Tax Number successfully displayed to the user
        } else {

            fail("Historic marked against " + label + " : " + expectedData + " not displayed to the user");
            // CRAFT_Report.LogInfo("Verify Search Result", "Cases Marked against"
            // +label+":"+expectedData+ " not displayed to the user", Status.FAIL);
        }
    }

    @When("^SearchHistoricAlertBySortCode \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void searchHistoricAlertBySortCode(String SortCode, String AccountNumber) {
        Element.click(HistoricAlertsPage.button_Clear, "Clear");
        Element.enterText(HistoricAlertsPage.input_Sort_Code, "Sort Code", SortCode);
        Element.enterText(HistoricAlertsPage.input_Account_Number, "Account Number", AccountNumber);
        Element.click(HistoricAlertsPage.button_Search, "Search");
        verifySearchResultsInTable(HistoricAlertsPage.table_cell_SortCode, SortCode, "Sort Code");
    }

    @When("^SearchHistoricAlertBySortCodeOnlyAndValidate \"([^\\\"]*)\"$")
    public void searchHistoricAlertBySortCodeOnlyAndValidate(String SortCode) throws InterruptedException {
        Element.click(HistoricAlertsPage.button_Clear, "Clear");
        Element.enterText(HistoricAlertsPage.input_Sort_Code, "Sort Code", SortCode);
        Element.click(HistoricAlertsPage.button_Search, "Search");
        if (Element.IsDisplayed(HistoricAlertsPage.error)) {
            Allure.step("Error Message displayed");
        } else {
            Allure.step("Error message not displayed");
        }
    }

    @When("^SearchHistoricAlertByAccountNumber \"([^\\\"]*)\"$")
    public void searchHistoricAlertByAccountNumber(String AccountNumber) {
        Element.click(HistoricAlertsPage.button_Clear, "Clear");
        Element.enterText(HistoricAlertsPage.input_Account_Number, "Account Number", AccountNumber);
        Element.click(HistoricAlertsPage.button_Search, "Search");
        // VerifySearchResultsInTable(HistoricAlertsPage.table_cell_AccountNumber,
        // AccountNumber, "Account Number");
        if (Element.isDisplayed(CustomersPage.errorText)) {
            fail("Error message displayed for the historic alert search with account number");
        }
    }

    @Then("^VerifyAccountDetails$")
    public void verifyAccountDetails() throws InterruptedException {
        String AccountName = Element.getText(HistoricAlertsPage.table_cell_AccountName);
        String SortCode = Element.getText(HistoricAlertsPage.table_cell_SortCode);
        String AccountNumber = Element.getText(HistoricAlertsPage.table_cell_AccountNumber);
        Element.click(HistoricAlertsPage.link_AccountNumber, "Account Number");
        String Title = Element.getText(HistoricAlertsPage.HAdetails_Tab);
        Assert.assertEquals("Historic Account Details page displayed", "Historic Account Details", Title);
        if ((AccountNumber.equals(Element.getText(HistoricAlertsPage.link_AccountNumber_HADetails)))
                && (SortCode.equals(Element.getText(HistoricAlertsPage.SortCode_HADetails)))
                && (AccountName.equals(Element.getText(HistoricAlertsPage.AccountName_HADetails)))) {
            Allure.step("Account details Matched ");

        } else {

            fail("Record not matched");

        }
        Element.click(HistoricAlertsPage.link_AccountNumber_HADetails, "Account Number");
        Element.click(HistoricAlertsPage.HA_Tab_AccountDetails, "Historic Alerts");
        if (Element.isDisplayed(HistoricAlertsPage.table_cell_AlertID_HADetails)) {
            Allure.step("Account Summary Displayed ");
        }
    }

    @Then("^VerifyHistoricAlertDetails$")
    public void verifyHistoricAlertDetails() throws InterruptedException {
        String AccountName = Element.getText(HistoricAlertsPage.table_cell_AccountName);
        String SortCode = Element.getText(HistoricAlertsPage.table_cell_SortCode);
        String AccountNumber = Element.getText(HistoricAlertsPage.table_cell_AccountNumber);
        Element.click(HistoricAlertsPage.link_AccountNumber, "Account Number");
        String Title = Element.getText(HistoricAlertsPage.HAdetails_Tab);
        Assert.assertEquals("Historic Account Details page displayed", "Historic Account Details", Title);
        if ((AccountNumber.equals(Element.getText(HistoricAlertsPage.link_AccountNumber_HADetails)))
                && (SortCode.equals(Element.getText(HistoricAlertsPage.SortCode_HADetails)))
                && (AccountName.equals(Element.getText(HistoricAlertsPage.AccountName_HADetails)))) {
            Allure.step("Account details Matched ");

        } else {

            fail("Record not matched");

        }
        if ((Element.isDisplayed(HistoricAlertsPage.table_Header_AlertID))
                && (Element.isDisplayed(HistoricAlertsPage.table_Header_Score))
                && (Element.isDisplayed(HistoricAlertsPage.table_Header_AlertType))
                && (Element.isDisplayed(HistoricAlertsPage.table_Header_Domain))
                && (Element.isDisplayed(HistoricAlertsPage.table_Header_AlertSubType))
                && (Element.isDisplayed(HistoricAlertsPage.table_Header_AlertDateRaised))
                && (Element.isDisplayed(HistoricAlertsPage.table_Header_AlertStatus))
                && (Element.isDisplayed(HistoricAlertsPage.table_Header_AlertStatusDate))
                && (Element.isDisplayed(HistoricAlertsPage.table_Header_AlertPreviousStatus))
                && (Element.isDisplayed(HistoricAlertsPage.table_Header_UCAType))) {
            Allure.step("HA Details are Displayed");
        } else {

            fail("HA details not found");

        }
        if (Element.isDisplayed(HistoricAlertsPage.table_cell_AlertID_HADetails)) {
            Allure.step("Alert ID is a Hyperlink");
        } else {
            fail("Alert ID is not a Hyperlink");
        }
    }

    @When("^VerifyExporttoCSV")
    public void verifyExporttoCSV() {

        try {

            File fileLocation = new File("C:\\Users\\Administrator\\Downloads");
            File[] totalFiles = fileLocation.listFiles();

            for (File file : totalFiles) {
                if (file.getName().contains(".csv")) {
                    file.delete();
                    System.out.println("Existing files deleted");

                }

            }
            WebDriverWait wait = new WebDriverWait(driver, (60));
            wait.until(ExpectedConditions.elementToBeClickable(HistoricAlertsPage.button_ExportToCSV));
            Element.javaScriptClick(HistoricAlertsPage.button_ExportToCSV, "Export To CSV");

            csvReader = new CSVReader(new FileReader("C:\\Users\\Administrator\\Downloads\\Matching_Accounts.csv"));
            while ((csvCell = csvReader.readNext()) != null) {
                String SortCode = csvCell[0];
                String AccountNumber = csvCell[1];
                String AccountName = csvCell[2];

                if (SortCode.equals("Sort Code") && AccountNumber.equals("Account Number")
                        && AccountName.equals("Account Name")) {
                    System.out.println("Test Passed");

                }

            }

        } catch (CsvValidationException e) {
            e.printStackTrace();
        } catch (FileNotFoundException e) {
            e.printStackTrace();
        } catch (IOException e) {
            e.printStackTrace();
        }

    }

    @When("^ExportDetailedView$")
    public void exportdetailedview() throws Throwable {


        try {

            File fileLocation = new File("C:\\Users\\Administrator\\Downloads");
            File[] totalFiles = fileLocation.listFiles();

            for (File file : totalFiles) {
                if (file.getName().contains(".csv")) {
                    file.delete();
                    System.out.println("Existing files deleted");

                }

            }
            WebDriverWait wait = new WebDriverWait(driver, (60));
            wait.until(ExpectedConditions.elementToBeClickable(ReportBuilderPage.tab_DetailedView));
            Element.javaScriptClick(ReportBuilderPage.tab_DetailedView, "DetailedView");

            csvReader = new CSVReader(new FileReader("C:\\Users\\Administrator\\Downloads\\Detailed View.csv"));
            while ((csvCell = csvReader.readNext()) != null) {
                String AlertID = csvCell[0];
                String AlertDate = csvCell[1];
                String AlertType = csvCell[2];

                if (AlertID.equals("Alert Identifier") && AlertDate.equals("Alert Date")
                        && AlertType.equals("Alert Type")) {
                    System.out.println("Test Passed");

                }

            }

        } catch (CsvValidationException e) {
            e.printStackTrace();
        } catch (FileNotFoundException e) {
            e.printStackTrace();
        } catch (IOException e) {
            e.printStackTrace();
        }
    }

    @When("^SearchHistoricAlertByAlertID \"([^\\\"]*)\"$")
    public void searchHistoricAlertByAlertID(String AlertID) {
        Element.click(HistoricAlertsPage.button_Clear, "Clear");
        Element.enterText(HistoricAlertsPage.input_Alert_ID, "Alert ID", AlertID);
        Element.click(HistoricAlertsPage.button_Search, "Search");
        // VerifySearchResultsInTable(HistoricAlertsPage.table_cell_AlertID, AlertID,
        // "Alert ID");
        if (Element.isDisplayed(CustomersPage.errorText)) {
            fail("Error message displayed for the historic alert search");
        }
    }

    @When("^SearchHistoricAlertByFID \"([^\\\"]*)\"$")
    public void searchHistoricAlertByFID(String FID) {
        Element.click(HistoricAlertsPage.button_Clear, "Clear");
        Element.enterText(HistoricAlertsPage.input_FID, "FID", FID);
        Element.click(HistoricAlertsPage.button_Search, "Search");
        verifySearchResultsInTable(HistoricAlertsPage.tablesearchforHA_Cell_FID, FID, "FID");
    }

    @When("^SearchHistoricAlertBySourceReference \"([^\\\"]*)\"$")
    public void searchHistoricAlertBySourceReference(String SourceReference) {
        Element.click(HistoricAlertsPage.button_Clear, "Clear");
        Element.enterText(HistoricAlertsPage.input_Source_Reference, "Source Reference", SourceReference);
        Element.click(HistoricAlertsPage.button_Search, "Search");
        verifySearchResultsInTable(HistoricAlertsPage.tablesearchforHA_Cell_SourceReference, SourceReference,
                "Source Reference");
    }

    @Then("^VerifyAlertDetailsInSearchForHAPage$")
    public void verifyAlertDetailsInSearchForHAPage() throws InterruptedException {

        if ((Element.isDisplayed(HistoricAlertsPage.tablesearchforHA_Cell_AlertID))
                && (Element.isDisplayed(HistoricAlertsPage.tablesearchforHA_Cell_OriginalScore))
                && (Element.isDisplayed(HistoricAlertsPage.tablesearchforHA_Cell_AlertType))
                && (Element.isDisplayed(HistoricAlertsPage.tablesearchforHA_Cell_UCAType))
                && (Element.isDisplayed(HistoricAlertsPage.tablesearchforHA_Cell_AlertSubType))
                && (Element.isDisplayed(HistoricAlertsPage.tablesearchforHA_Cell_AlertDateRaised))
                && (Element.isDisplayed(HistoricAlertsPage.tablesearchforHA_Cell_AlertStatus))
                && (Element.isDisplayed(HistoricAlertsPage.tablesearchforHA_Cell_AlertStatusDate))
                && (Element.isDisplayed(HistoricAlertsPage.tablesearchforHA_Cell_AlertPreviousStatus))
                && (Element.isDisplayed(HistoricAlertsPage.tablesearchforHA_Cell_Domain))
                && (Element.isDisplayed(HistoricAlertsPage.tablesearchforHA_Cell_CustomerName))
                && (Element.isDisplayed(HistoricAlertsPage.tablesearchforHA_Cell_Address))
                && (Element.isDisplayed(HistoricAlertsPage.tablesearchforHA_Cell_DOB))
                && (Element.isDisplayed(HistoricAlertsPage.tablesearchforHA_Cell_UCASubType))
                && (Element.isDisplayed(HistoricAlertsPage.tablesearchforHA_Cell_FID))
                && (Element.isDisplayed(HistoricAlertsPage.tablesearchforHA_Cell_SourceReference))) {
            Allure.step("HA Details are Displayed");
        } else {

            fail("HA details not found");

        }
        if (Element.isDisplayed(HistoricAlertsPage.tablesearchforHA_Cell_AlertID)) {
            Allure.step("Alert ID is a Hyperlink");
        } else {
            fail("Alert ID is not a Hyperlink");
        }
    }

    @Then("^VerifyAMLTrxMonitoringAlert$")
    public void verifyAMLTrxMonitoringAlert() throws InterruptedException {

        String AlertID = Element.getText(HistoricAlertsPage.tablesearchforHA_Cell_AlertID);
        Element.click(HistoricAlertsPage.tablesearchforHA_Cell_AlertID, "Alert ID");
        if (AlertID.equals(Element.getText(HistoricAlertsPage.AlertDetailsSummary_Value_AlertID))) {
            Allure.step("Account details Matched ");

        } else {

            fail("Record not matched");

        }
        if (Element.isDisplayed(HistoricAlertsPage.AMLTrx_Status)) {
            Allure.step("AML Trx status Details are Displayed");
        } else {

            fail("AML Trx status details not found");

        }
    }

    @Then("^VerifyAlertDetailsInAlertDetailsSummaryPage$")
    public void verifyAlertDetailsInAlertDetailsSummaryPage() throws InterruptedException {

        if ((Element.isDisplayed(HistoricAlertsPage.AlertDetailsSummary_AlertID))
                && (Element.isDisplayed(HistoricAlertsPage.AlertDetailsSummary_FID))
                && (Element.isDisplayed(HistoricAlertsPage.AlertDetailsSummary_Domain))
                && (Element.isDisplayed(HistoricAlertsPage.AlertDetailsSummary_ExtStatusDate))
                && (Element.isDisplayed(HistoricAlertsPage.AlertDetailsSummary_AccountID))
                && (Element.isDisplayed(HistoricAlertsPage.AlertDetailsSummary_EventDate))
                && (Element.isDisplayed(HistoricAlertsPage.AlertDetailsSummary_AccountNumber))
                && (Element.isDisplayed(HistoricAlertsPage.AlertDetailsSummary_CustomerName))
                && (Element.isDisplayed(HistoricAlertsPage.AlertDetailsSummary_AccountOpened))
                && (Element.isDisplayed(HistoricAlertsPage.AlertDetailsSummary_CreatedDate))
                && (Element.isDisplayed(HistoricAlertsPage.AlertDetailsSummary_AlertSubType))
                && (Element.isDisplayed(HistoricAlertsPage.AlertDetailsSummary_UCAType))
                && (Element.isDisplayed(HistoricAlertsPage.AlertDetailsSummary_Address))
                && (Element.isDisplayed(HistoricAlertsPage.AlertDetailsSummary_ReportingBranch))
                && (Element.isDisplayed(HistoricAlertsPage.AlertDetailsSummary_AlertPreviousStatus))
                && (Element.isDisplayed(HistoricAlertsPage.AlertDetailsSummary_RankedScore))
                && (Element.isDisplayed(HistoricAlertsPage.AlertDetailsSummary_AlertStatus))
                && (Element.isDisplayed(HistoricAlertsPage.AlertDetailsSummary_UCAType))
                && (Element.isDisplayed(HistoricAlertsPage.AlertDetailsSummary_AlertType))
                && (Element.isDisplayed(HistoricAlertsPage.AlertDetailsSummary_OriginalScore))
                && (Element.isDisplayed(HistoricAlertsPage.AlertDetailsSummary_CustomerID))
                && (Element.isDisplayed(HistoricAlertsPage.AlertDetailsSummary_UCASubType))
                && (Element.isDisplayed(HistoricAlertsPage.AlertDetailsSummary_Branch))
                && (Element.isDisplayed(HistoricAlertsPage.AlertDetailsSummary_BranchTNTCode))
                && (Element.isDisplayed(HistoricAlertsPage.AlertDetailsSummary_ProductType))) {
            Allure.step("HA fields are Displayed");
        } else {

            fail("HA fields not found");

        }
    }

    @Then("^VerifyAlertTriggersTab$")
    public void verifyAlertTriggersTab() throws InterruptedException {
        Element.click(HistoricAlertsPage.AlertTriggers_Tab, "Alert Triggers");
        if ((Element.isDisplayed(HistoricAlertsPage.table_AT_SortCode))
                && (Element.isDisplayed(HistoricAlertsPage.table_AT_AlertSource))
                && (Element.isDisplayed(HistoricAlertsPage.table_AT_AccountNumber))
                && (Element.isDisplayed(HistoricAlertsPage.table_AT_Scenario))) {
            Allure.step("Alert Triggers are Displayed");
        } else {

            fail("Alert Triggers fields not found");

        }

    }

    @Then("^VerifyCommentaryTab$")
    public void verifyCommentaryTab() throws InterruptedException {
        Element.click(HistoricAlertsPage.Commentary_Tab, "Commentary");
        if ((Element.isDisplayed(HistoricAlertsPage.table_Commentary_Date))
                && (Element.isDisplayed(HistoricAlertsPage.table_Commentary_PerformedBy))
                && (Element.isDisplayed(HistoricAlertsPage.table_Commentary_Comment))
                && (Element.isDisplayed(HistoricAlertsPage.table_Commentary_State))
                && (Element.isDisplayed(HistoricAlertsPage.table_Commentary_Action))) {
            Allure.step("Commentary fields are Displayed");
        } else {

            fail("Commentary fields not found");

        }

    }

    @Then("^VerifyAttachmentsTab$")
    public void verifyAttachmentsTab() throws InterruptedException {
        Element.click(HistoricAlertsPage.Attachments_Tab, "Attachments");
        if (Element.isDisplayed(HistoricAlertsPage.table_Attachments_FileName)) {
            Element.click(HistoricAlertsPage.table_Cell_Attachments_FileName, "File Name");
            Allure.step("Attachments are Displayed");
        } else {

            fail("Attachments not found");

        }

    }

    @Then("^VerifyNoAttachments$")
    public void verifyNoAttachments() throws InterruptedException {
        Element.click(HistoricAlertsPage.Attachments_Tab, "Attachments");
        if (!Element.isDisplayed(HistoricAlertsPage.table_Cell_Attachments_FileName)) {
            Allure.step("Attachments are not Displayed");
        } else {

            Assert.fail("Attachments  found");

        }

    }

    @Then("^ClickDisclosureTab$")
    public void clickDisclosureTab() {
        Element.click(HistoricAlertsPage.Disclosures_Tab, "DisclosureTab");
    }

    @Then("^ClickViewHyperlink$")
    public void clickViewHyperlink() {
        Element.click(HistoricAlertsPage.Disclosuredetails_View, "ViewDisclosure");
    }

    @Then("^VerifyDisclosureNarrative$")
    public void verifyDisclosureNarrative() throws InterruptedException {

        if ((Element.IsDisplayed(HistoricAlertsPage.label_Consent_Disclosure))
                && (Element.IsDisplayed(HistoricAlertsPage.label_DisclosureCode_Disclosure))
                && (Element.IsDisplayed(HistoricAlertsPage.label_DisclosureDate_Disclosure))
                && (Element.IsDisplayed(HistoricAlertsPage.label_DisclosureType_Disclosure))
                && (Element.IsDisplayed(HistoricAlertsPage.label_BranchCode_Disclosure))
                && (Element.IsDisplayed(HistoricAlertsPage.label_ConstructiveTrust_Disclosure))
                && (Element.IsDisplayed(HistoricAlertsPage.label_ElmerIntelID_Disclosure))
                && (Element.IsDisplayed(HistoricAlertsPage.label_FinInstitutionAddress_Disclosure))
                && (Element.IsDisplayed(HistoricAlertsPage.label_FinInstitutionName_Disclosure))
                && (Element.IsDisplayed(HistoricAlertsPage.label_FurtherInformation_Disclosure))
                && (Element.IsDisplayed(HistoricAlertsPage.label_HistoricalAlertID_Disclosure))) {

            Allure.step("Disclosure details verified successfully");
        } else {
            fail("Disclosure details not verified successfully");
        }
    }

    @Then("^ClickPrintButton$")
    public void clickPrintButton() {
        Element.click(HistoricAlertsPage.button_Print, "PrintButton");
    }

    @Then("^VerifyFieldsInDisclosuresTab$")
    public void verifyFieldsInDisclosuresTab() throws InterruptedException {
        System.out.println("verify fields in disclosure tabs");
        Element.click(HistoricAlertsPage.Disclosures_Tab, "Disclosures");
        if ((Element.isDisplayed(HistoricAlertsPage.table_Header_DisclosureDetails))
                && (Element.isDisplayed(HistoricAlertsPage.table_Header_DisclosureCode))
                && (Element.isDisplayed(HistoricAlertsPage.table_Header_Submission))
                && (Element.isDisplayed(HistoricAlertsPage.table_Header_DisclosureDate))
                && (Element.isDisplayed(HistoricAlertsPage.table_Header_ElmerIntelId))) {
            Allure.step("Disclosure Tab fields are Displayed");
        } else {
            fail("Disclosure Tab fields not found");
        }
    }

    @When("^PrintInViewDisclosureDetailsPage$")
    public void printInViewDisclosureDetailsPage() throws InterruptedException {

        if (Element.isDisplayed(HistoricAlertsPage.button_Print)) {
            Allure.step("Print Button Displayed");
            Element.click(HistoricAlertsPage.button_Print, "Print");
        } else {
            fail("Print Button not found");
        }
    }

    @When("^ViewDisclosureDetailsPage$")
    public void viewDisclosureDetailsPage() throws InterruptedException {
        String AlertID = Element.getText(HistoricAlertsPage.AlertDetailsSummary_Value_AlertID);
        System.out.println(AlertID);
        Element.click(HistoricAlertsPage.Disclosuredetails_View, "View");
        if (((Element.isDisplayed(HistoricAlertsPage.DisclosureDetailsSummary_AlertID))
                && (Element.IsDisplayed(HistoricAlertsPage.DisclosureDetailsSummary_Consent))
                && (Element.IsDisplayed(HistoricAlertsPage.DisclosureDetailsSummary_DisclosureCode))
                && (Element.IsDisplayed(HistoricAlertsPage.DisclosureDetailsSummary_BranchCode))
                && (Element.isDisplayed(HistoricAlertsPage.DisclosureDetailsSummary_DisclosureDate))
                && (Element.isDisplayed(HistoricAlertsPage.DisclosureDetailsSummary_ConstructiveTrust))
                && (Element.IsDisplayed(HistoricAlertsPage.DisclosureDetailsSummary_ElemerIntelID))
                && (Element.IsDisplayed(HistoricAlertsPage.DisclosureDetailsSummary_FurtherInformation))
                && (Element.IsDisplayed(HistoricAlertsPage.DisclosureDetailsSummary_InstitutionAddress))
                && (Element.IsDisplayed(HistoricAlertsPage.DisclosureDetailsSummary_Reason))
                && (Element.isDisplayed(HistoricAlertsPage.DisclosureDetailsSummary_InstitutionName))
                && (Element.IsDisplayed(HistoricAlertsPage.DisclosureDetailsSummary_DisclosureType)))) {
            Allure.step("Disclosure details fields are Displayed");
        } else {

            fail("Disclosure details fields not found");

        }

    }

    @When("^VerifyPrintDisclosureDetails$")
    public void verifyprintdisclosuredetails() throws Throwable {
        try {
            String FileNameExact = Element.getText(HistoricAlertsPage.table_Cell_Submission);
            System.out.println(FileNameExact);
            Element.click(HistoricAlertsPage.Disclosuredetails_View, "View");
            File fileLocation = new File("C:\\Users\\8529190\\Downloads");
            File[] totalFiles = fileLocation.listFiles();

            for (File file : totalFiles) {
                if (file.getName().contains(".html")) {
                    file.delete();
                    System.out.println("Existing files deleted");
                    break;
                }

            }
            Element.click(HistoricAlertsPage.button_Print, "Print");
            String Location = "file:///C:/Users/8529190/Downloads/Summary_Report_" + FileNameExact + ".html";

            ((JavascriptExecutor) driver).executeScript("window.open()");
            ArrayList<String> tabs = new ArrayList<String>(driver.getWindowHandles());
            driver.switchTo().window(tabs.get(1));
            driver.get(Location);
            Robot R = new Robot();
            R.keyPress(KeyEvent.VK_ESCAPE);
            R.keyRelease(KeyEvent.VK_ESCAPE);

            if (((Element.IsDisplayed(HistoricAlertsPage.DisclosureDetails_Print))
                    && (Element.IsDisplayed(HistoricAlertsPage.DisclosureDetails_Print_ReasonForDisclosure))
                    && (Element.IsDisplayed(HistoricAlertsPage.DisclosureDetails_Print_HAID))
                    && (Element.IsDisplayed(HistoricAlertsPage.DisclosureDetails_Print_InstitutionAddress))
                    && (Element.IsDisplayed(HistoricAlertsPage.DisclosureDetails_Print_DisclosureType))
                    && (Element.IsDisplayed(HistoricAlertsPage.DisclosureDetails_Print_InstitutionName))
                    && (Element.IsDisplayed(HistoricAlertsPage.DisclosureDetails_Print_DisclosureCode))
                    && (Element.IsDisplayed(HistoricAlertsPage.DisclosureDetails_Print_Trust))
                    && (Element.IsDisplayed(HistoricAlertsPage.DisclosureDetails_Print_DisclosureDate))
                    && (Element.IsDisplayed(HistoricAlertsPage.DisclosureDetails_Print_Consent))
                    && (Element.IsDisplayed(HistoricAlertsPage.DisclosureDetails_Print_ElmerIntelID))
                    && (Element.IsDisplayed(HistoricAlertsPage.DisclosureDetails_Print_FurtherInformation))
                    && (Element.IsDisplayed(HistoricAlertsPage.DisclosureDetails_Print_BranchCode)))) {
                Allure.step("Disclosure details fields are Displayed in html file");
            } else {

                fail("Disclosure details fields not found in html file");
            }
            // driver.close();
            driver.switchTo().window(tabs.get(0));

        } catch (Exception e) {
            // TODO: handle exception
        }
    }

    @When("^VerifyPrintDisclosurePersonalNameDetails$")
    public void verifyPrintDisclosurePersonalNameDetails() throws Throwable {

        String FileNameExact = Element.getText(HistoricAlertsPage.table_Cell_Submission);
        System.out.println(FileNameExact);
        Element.click(HistoricAlertsPage.Disclosuredetails_View, "View");
        File fileLocation = new File("C:\\Users\\8529190\\Downloads");
        File[] totalFiles = fileLocation.listFiles();

        for (File file : totalFiles) {
            if (file.getName().contains(".html")) {
                file.delete();
                System.out.println("Existing files deleted");
                break;
            }

        }
        Element.click(HistoricAlertsPage.button_Print, "Print");
        String Location = "file:///C:/Users/8529190/Downloads/Summary_Report_" + FileNameExact + ".html";

        ((JavascriptExecutor) driver).executeScript("window.open()");
        ArrayList<String> tabs = new ArrayList<String>(driver.getWindowHandles());
        driver.switchTo().window(tabs.get(1));
        driver.get(Location);
        Robot R = new Robot();
        R.keyPress(KeyEvent.VK_ESCAPE);
        R.keyRelease(KeyEvent.VK_ESCAPE);

        if (((Element.IsDisplayed(HistoricAlertsPage.DisclosureDetails_Print_PersonalNameDetails))
                && (Element.IsDisplayed(HistoricAlertsPage.DisclosureDetails_Print_Status))
                && (Element.IsDisplayed(HistoricAlertsPage.DisclosureDetails_Print_MainOrAssociated))
                && (Element.IsDisplayed(HistoricAlertsPage.DisclosureDetails_Print_Employer))
                && (Element.IsDisplayed(HistoricAlertsPage.DisclosureDetails_Print_Occupation))
                && (Element.IsDisplayed(HistoricAlertsPage.DisclosureDetails_Print_Name))
                && (Element.IsDisplayed(HistoricAlertsPage.DisclosureDetails_Print_DOB))
                && (Element.IsDisplayed(HistoricAlertsPage.DisclosureDetails_Print_Gender))
                && (Element.IsDisplayed(HistoricAlertsPage.DisclosureDetails_Print_Reason)))) {
            Allure.step("Personal Name details fields are Displayed in html file");
        } else {

            fail("Personal Name details fields not found in html file");
        }

        driver.switchTo().window(tabs.get(0));
    }

    @When("^VerifyPrintDisclosureCompanyNameDetails$")
    public void verifyPrintDisclosureCompanyNameDetails() throws Throwable {

        String FileNameExact = Element.getText(HistoricAlertsPage.table_Cell_Submission);
        System.out.println(FileNameExact);
        Element.click(HistoricAlertsPage.Disclosuredetails_View, "View");
        File fileLocation = new File("C:\\Users\\8529190\\Downloads");
        File[] totalFiles = fileLocation.listFiles();

        for (File file : totalFiles) {
            if (file.getName().contains(".html")) {
                file.delete();
                System.out.println("Existing files deleted");
                break;
            }

        }
        Element.click(HistoricAlertsPage.button_Print, "Print");
        String Location = "file:///C:/Users/8529190/Downloads/Summary_Report_" + FileNameExact + ".html";

        ((JavascriptExecutor) driver).executeScript("window.open()");
        ArrayList<String> tabs = new ArrayList<String>(driver.getWindowHandles());
        driver.switchTo().window(tabs.get(1));
        driver.get(Location);
        Robot R = new Robot();
        R.keyPress(KeyEvent.VK_ESCAPE);
        R.keyRelease(KeyEvent.VK_ESCAPE);
        if (((Element.IsDisplayed(HistoricAlertsPage.DisclosureDetails_Print_CompanyNameDetails))
                && (Element.IsDisplayed(HistoricAlertsPage.DisclosureDetails_Print_VATNumber))
                && (Element.IsDisplayed(HistoricAlertsPage.DisclosureDetails_Print_CompanyMainOrAssociated))
                && (Element.IsDisplayed(HistoricAlertsPage.DisclosureDetails_Print_Country))
                && (Element.IsDisplayed(HistoricAlertsPage.DisclosureDetails_Print_CompanyStatus))
                && (Element.IsDisplayed(HistoricAlertsPage.DisclosureDetails_Print_Business))
                && (Element.IsDisplayed(HistoricAlertsPage.DisclosureDetails_Print_CompanyName))
                && (Element.IsDisplayed(HistoricAlertsPage.DisclosureDetails_Print_CompanyReason))
                && (Element.IsDisplayed(HistoricAlertsPage.DisclosureDetails_Print_CompanyNumber)))) {
            Allure.step("Company Name details fields are Displayed in html file");
        } else {

            fail("Company Name details fields not found in html file");
        }
        driver.switchTo().window(tabs.get(0));
    }

    @When("^VerifyPrintDisclosureAddressDetails$")
    public void verifyPrintDisclosureAddressDetails() throws Throwable {

        String FileNameExact = Element.getText(HistoricAlertsPage.table_Cell_Submission);
        System.out.println(FileNameExact);
        Element.click(HistoricAlertsPage.Disclosuredetails_View, "View");
        File fileLocation = new File("C:\\Users\\8529190\\Downloads");
        File[] totalFiles = fileLocation.listFiles();

        for (File file : totalFiles) {
            if (file.getName().contains(".html")) {
                file.delete();
                System.out.println("Existing files deleted");
                break;
            }

        }
        Element.click(HistoricAlertsPage.button_Print, "Print");
        String Location = "file:///C:/Users/8529190/Downloads/Summary_Report_" + FileNameExact + ".html";

        ((JavascriptExecutor) driver).executeScript("window.open()");
        ArrayList<String> tabs = new ArrayList<String>(driver.getWindowHandles());
        driver.switchTo().window(tabs.get(1));
        driver.get(Location);
        Robot R = new Robot();
        R.keyPress(KeyEvent.VK_ESCAPE);
        R.keyRelease(KeyEvent.VK_ESCAPE);
        if (((Element.IsDisplayed(HistoricAlertsPage.DisclosureDetails_Print_AddressAddress))
                && (Element.IsDisplayed(HistoricAlertsPage.DisclosureDetails_Print_AddressType))
                && (Element.IsDisplayed(HistoricAlertsPage.DisclosureDetails_Print_AddressDetails))
                && (Element.IsDisplayed(HistoricAlertsPage.DisclosureDetails_Print_PrimaryAddress))
                && (Element.IsDisplayed(HistoricAlertsPage.DisclosureDetails_Print_AddressName)))) {
            Allure.step("Address details fields are Displayed in html file");
        } else {

            fail("Address details fields not found in html file");
        }
        driver.switchTo().window(tabs.get(0));
    }

    @When("^VerifyPrintDisclosureInformationDetails$")
    public void verifyPrintDisclosureInformationDetails() throws Throwable {

        String FileNameExact = Element.getText(HistoricAlertsPage.table_Cell_Submission);
        System.out.println(FileNameExact);
        Element.click(HistoricAlertsPage.Disclosuredetails_View, "View");
        File fileLocation = new File("C:\\Users\\8529190\\Downloads");
        File[] totalFiles = fileLocation.listFiles();

        for (File file : totalFiles) {
            if (file.getName().contains(".html")) {
                file.delete();
                System.out.println("Existing files deleted");
                break;
            }

        }
        Element.click(HistoricAlertsPage.button_Print, "Print");
        String Location = "file:///C:/Users/8529190/Downloads/Summary_Report_" + FileNameExact + ".html";

        ((JavascriptExecutor) driver).executeScript("window.open()");
        ArrayList<String> tabs = new ArrayList<String>(driver.getWindowHandles());
        driver.switchTo().window(tabs.get(1));
        driver.get(Location);
        Robot R = new Robot();
        R.keyPress(KeyEvent.VK_ESCAPE);
        R.keyRelease(KeyEvent.VK_ESCAPE);
        if (((Element.IsDisplayed(HistoricAlertsPage.DisclosureDetails_Print_InformationDetails))
                && (Element.IsDisplayed(HistoricAlertsPage.DisclosureDetails_Print_InfoType))
                && (Element.IsDisplayed(HistoricAlertsPage.DisclosureDetails_Print_InfoName))
                && (Element.IsDisplayed(HistoricAlertsPage.DisclosureDetails_Print_RefNo))
                && (Element.IsDisplayed(HistoricAlertsPage.DisclosureDetails_Print_Other)))) {
            Allure.step("Information details fields are Displayed in html file");
        } else {
            fail("Information details fields not found in html file");
        }
        driver.switchTo().window(tabs.get(0));
    }

    @When("^VerifyPrintDisclosureTransactionDetails$")
    public void verifyPrintDisclosureTransactionDetails() throws Throwable {

        String FileNameExact = Element.getText(HistoricAlertsPage.table_Cell_Submission);
        System.out.println(FileNameExact);
        Element.click(HistoricAlertsPage.Disclosuredetails_View, "View");
        File fileLocation = new File("C:\\Users\\8529190\\Downloads");
        File[] totalFiles = fileLocation.listFiles();

        for (File file : totalFiles) {
            if (file.getName().contains(".html")) {
                file.delete();
                System.out.println("Existing files deleted");
                break;
            }

        }
        Element.click(HistoricAlertsPage.button_Print, "Print");
        String Location = "file:///C:/Users/8529190/Downloads/Summary_Report_" + FileNameExact + ".html";

        ((JavascriptExecutor) driver).executeScript("window.open()");
        ArrayList<String> tabs = new ArrayList<String>(driver.getWindowHandles());
        driver.switchTo().window(tabs.get(1));
        driver.get(Location);
        Robot R = new Robot();
        R.keyPress(KeyEvent.VK_ESCAPE);
        R.keyRelease(KeyEvent.VK_ESCAPE);

        if (((Element.IsDisplayed(HistoricAlertsPage.DisclosureDetails_Print_TransactionDetails))
                && (Element.IsDisplayed(HistoricAlertsPage.DisclosureDetails_Print_AccountBal))
                && (Element.IsDisplayed(HistoricAlertsPage.DisclosureDetails_Print_TrxAmount))
                && (Element.IsDisplayed(HistoricAlertsPage.DisclosureDetails_Print_BalDate))
                && (Element.IsDisplayed(HistoricAlertsPage.DisclosureDetails_Print_TrxDate))
                && (Element.IsDisplayed(HistoricAlertsPage.DisclosureDetails_Print_AccCurrency))
                && (Element.IsDisplayed(HistoricAlertsPage.DisclosureDetails_Print_FIName))
                && (Element.IsDisplayed(HistoricAlertsPage.DisclosureDetails_Print_OverPeriod))
                && (Element.IsDisplayed(HistoricAlertsPage.DisclosureDetails_Print_AccountNumber))
                && (Element.IsDisplayed(HistoricAlertsPage.DisclosureDetails_Print_AccNameOther))
                && (Element.IsDisplayed(HistoricAlertsPage.DisclosureDetails_Print_Closed))
                && (Element.IsDisplayed(HistoricAlertsPage.DisclosureDetails_Print_TrxType))
                && ((Element.IsDisplayed(HistoricAlertsPage.DisclosureDetails_Print_1992))
                && (Element.IsDisplayed(HistoricAlertsPage.DisclosureDetails_Print_TrxNote))
                && (Element.IsDisplayed(HistoricAlertsPage.DisclosureDetails_Print_OverCR))
                && (Element.IsDisplayed(HistoricAlertsPage.DisclosureDetails_Print_AccountName))
                && (Element.IsDisplayed(HistoricAlertsPage.DisclosureDetails_Print_SortCodeOther))
                && (Element.IsDisplayed(HistoricAlertsPage.DisclosureDetails_Print_Opened))
                && (Element.IsDisplayed(HistoricAlertsPage.DisclosureDetails_Print_TrxCurrency))
                && (Element.IsDisplayed(HistoricAlertsPage.DisclosureDetails_Print_DBOrCR))
                && (Element.IsDisplayed(HistoricAlertsPage.DisclosureDetails_Print_TrxAmtGBP))
                && (Element.IsDisplayed(HistoricAlertsPage.DisclosureDetails_Print_OverDB))
                && (Element.IsDisplayed(HistoricAlertsPage.DisclosureDetails_Print_SortCOde))
                && (Element.IsDisplayed(HistoricAlertsPage.DisclosureDetails_Print_FINameOther))
                && (Element.IsDisplayed(HistoricAlertsPage.DisclosureDetails_Print_AccNumOther))))) {
            Allure.step("Transaction details fields are Displayed in html file");
        } else {
            fail("Transaction details fields not found in html file");
        }

        driver.switchTo().window(tabs.get(0));
    }

    @When("^VerifyPrintDisclosureOrientationDetails$")
    public void verifyPrintDisclosureOrientationDetails() throws Throwable {

        String FileNameExact = Element.getText(HistoricAlertsPage.table_Cell_Submission);
        System.out.println(FileNameExact);
        Element.click(HistoricAlertsPage.Disclosuredetails_View, "View");
        File fileLocation = new File("C:\\Users\\8529190\\Downloads");
        File[] totalFiles = fileLocation.listFiles();

        for (File file : totalFiles) {
            if (file.getName().contains(".html")) {
                file.delete();
                System.out.println("Existing files deleted");
                break;
            }

        }
        Element.click(HistoricAlertsPage.button_Print, "Print");
        String Location = "file:///C:/Users/8529190/Downloads/Summary_Report_" + FileNameExact + ".html";

        ((JavascriptExecutor) driver).executeScript("window.open()");
        ArrayList<String> tabs = new ArrayList<String>(driver.getWindowHandles());
        driver.switchTo().window(tabs.get(1));
        driver.get(Location);
        Robot R = new Robot();
        R.keyPress(KeyEvent.VK_ESCAPE);
        R.keyRelease(KeyEvent.VK_ESCAPE);
        DateFormat dateFormat = new SimpleDateFormat("dd/MM/yyyy");
        Calendar cal = Calendar.getInstance();
        Date date = cal.getTime();
        String todaysdate = dateFormat.format(date);
        if ((Element.getText(HistoricAlertsPage.DisclosureDetails_Print_Orientation))
                .contains("Print from MoSAIC on" + todaysdate)) {
            Allure.step("File Orientation with Date Displayed in html file");
        } else {
            Allure.step("File Orientation with Date is not Displayed in html file");
        }

        driver.switchTo().window(tabs.get(0));
    }

    @Then("^VerifyMainCustomerDetailOnDisclosureScreen$")
    public void verifyMainCustomerDetailOnDisclosureScreen() throws InterruptedException {

        if ((Element.IsDisplayed(HistoricAlertsPage.label_MainAssociated))
                && (Element.IsDisplayed(HistoricAlertsPage.label_Status))
                && (Element.IsDisplayed(HistoricAlertsPage.label_Name))
                && (Element.IsDisplayed(HistoricAlertsPage.label_Employer))
                && (Element.IsDisplayed(HistoricAlertsPage.label_Occupation))
                && (Element.IsDisplayed(HistoricAlertsPage.label_DoB))
                && (Element.IsDisplayed(HistoricAlertsPage.label_Gender))
                && (Element.IsDisplayed(HistoricAlertsPage.label_Address))
                && (Element.IsDisplayed(HistoricAlertsPage.label_Information))) {

            Allure.step("Main Customer details are displayed correctly in Disclosure");
        } else {
            fail("Main Customer details are not displayed correctly in Disclosure");
        }
    }

    @Then("^VerifyNonPersonalDetailOnDisclosureScreen$")
    public void verifyNonPersonalDetailOnDisclosureScreen() throws InterruptedException {

        if ((Element.IsDisplayed(HistoricAlertsPage.Label_MainAssociated_Company))
                && (Element.IsDisplayed(HistoricAlertsPage.Label_Status_Company))
                && (Element.IsDisplayed(HistoricAlertsPage.Label_CompanyName))
                && (Element.IsDisplayed(HistoricAlertsPage.Label_VATNumber))
                && (Element.IsDisplayed(HistoricAlertsPage.Label_Country_Company))
                && (Element.IsDisplayed(HistoricAlertsPage.Label_Business))
                && (Element.IsDisplayed(HistoricAlertsPage.Label_ReasonForAssociation_Company))
                && (Element.IsDisplayed(HistoricAlertsPage.Label_Address_Company))
                && (Element.IsDisplayed(HistoricAlertsPage.Label_Information_Company))) {

            Allure.step("Company details are displayed correctly in Disclosure");
        } else {
            fail("Company details are not displayed correctly in Disclosure");
        }
    }

    @Then("^VerifyIdentityDetails$")
    public void verifyIdentityDetails() throws InterruptedException {
        JavascriptExecutor jse = (JavascriptExecutor) driver;
        jse.executeScript("window.scrollBy(0,250)");
        Element.click(HistoricAlertsPage.Button_Information, "Information Button");
        if ((Element.IsDisplayed(HistoricAlertsPage.Label_Name_Information))
                && (Element.IsDisplayed(HistoricAlertsPage.Label_InformationType))
                && (Element.IsDisplayed(HistoricAlertsPage.Label_ReferenceNumber))
                && (Element.IsDisplayed(HistoricAlertsPage.Label_Other))) {
            Allure.step("Identity details are displayed correctly in Disclosure");
        } else {
            fail("Identity details are not displayed correctly in Disclosure");
        }
    }

    @Then("^VerifyTransactionDetailOnDisclosureScreen$")
    public void verifyTransactionDetailOnDisclosureScreen() throws InterruptedException {
        Element.scrolldown();

        if ((Element.IsDisplayed(HistoricAlertsPage.label_TransactionAmount))
                && (Element.IsDisplayed(HistoricAlertsPage.label_TxnCurrency))
                && (Element.IsDisplayed(HistoricAlertsPage.label_TxnType))
                && (Element.IsDisplayed(HistoricAlertsPage.label_TxnDate))
                && (Element.IsDisplayed(HistoricAlertsPage.label_TxnAmtGBP))
                && (Element.IsDisplayed(HistoricAlertsPage.label_TxnNote))
                && (Element.IsDisplayed(HistoricAlertsPage.label_FIName))
                && (Element.IsDisplayed(HistoricAlertsPage.label_Sortcode))
                && (Element.IsDisplayed(HistoricAlertsPage.label_AccountName))
                && (Element.IsDisplayed(HistoricAlertsPage.label_AccountNum))
                && (Element.IsDisplayed(HistoricAlertsPage.label_AccountBal))
                && (Element.IsDisplayed(HistoricAlertsPage.label_Opened))
                && (Element.IsDisplayed(HistoricAlertsPage.label_Closed))
                && (Element.IsDisplayed(HistoricAlertsPage.label_BalDate))
                && (Element.IsDisplayed(HistoricAlertsPage.label_DB_CR))
                && (Element.IsDisplayed(HistoricAlertsPage.label_Pre1992))
                && (Element.IsDisplayed(HistoricAlertsPage.label_AccountCurrency))
                && (Element.IsDisplayed(HistoricAlertsPage.label_T_OverDB))
                && (Element.IsDisplayed(HistoricAlertsPage.label_T_OverCR))
                && (Element.IsDisplayed(HistoricAlertsPage.label_T_OverPeriod))
                && (Element.IsDisplayed(HistoricAlertsPage.label_FINameOther))
                && (Element.IsDisplayed(HistoricAlertsPage.label_SortCodeOther))
                && (Element.IsDisplayed(HistoricAlertsPage.label_T_AccountNameOther))
                && (Element.IsDisplayed(HistoricAlertsPage.label_T_AccountNumOther))) {

            Allure.step("Transaction details displayed in Disclosure");
        } else {
            fail("Transaction details not displayed in Disclosure");
        }
    }

    @Then("^VerifyAddressDetails$")
    public void verifyAddressDetails() throws InterruptedException {
        JavascriptExecutor jse = (JavascriptExecutor) driver;
        jse.executeScript("window.scrollBy(0,250)");
        Element.click(HistoricAlertsPage.Button_Address_Disclosure, "Address_Disclosure");

        if ((Element.IsDisplayed(HistoricAlertsPage.label_Name_Popup))
                && (Element.IsDisplayed(HistoricAlertsPage.label_PrimaryAddress))
                && (Element.IsDisplayed(HistoricAlertsPage.label_AddressType))
                && (Element.IsDisplayed(HistoricAlertsPage.label_Address_Popup))) {

            Allure.step("Address details displayed in Disclosure");
        } else {
            fail("Address details not displayed in Disclosure");
        }
    }

    @Then("^AddAttachmentstoPrintReport$")
    public void addAttachmentstoPrintReport() {
        Element.click(HistoricAlertsPage.AddAttachments_PrintReport, "Add Attachments to Print Report");

    }

    @When("^VerifyPrintinAlertDetails$")
    public void verifyPrintinAlertDetails() throws Throwable {

        String FileNameExact = Element.getText(HistoricAlertsPage.AlertDetailsSummary_Value_AlertID);
        System.out.println(FileNameExact);
        String AlertID = Element.getText(HistoricAlertsPage.AlertDetailsSummary_Value_AlertID);
        System.out.println(AlertID);
        String Domain = Element.getText(HistoricAlertsPage.AlertDetailsSummary_Value_Domain);
        System.out.println(Domain);
        String CustomerID = Element.getText(HistoricAlertsPage.AlertDetailsSummary_Value_CustomerID);
        System.out.println(CustomerID);
        String CreatedOn = Element.getText(HistoricAlertsPage.AlertDetailsSummary_Value_CreatedDate);
        System.out.println(CreatedOn);
        String AlertStatus = Element.getText(HistoricAlertsPage.AlertDetailsSummary_Value_AlertStatus);
        System.out.println(AlertStatus);
        String UCAType = Element.getText(HistoricAlertsPage.AlertDetailsSummary_Value_UCAType);
        System.out.println(UCAType);
        String ReportingBranch = Element.getText(HistoricAlertsPage.AlertDetailsSummary_Value_ReportingBranch);
        System.out.println(ReportingBranch);
        String AccountId = Element.getText(HistoricAlertsPage.AlertDetailsSummary_Value_AccountID);
        System.out.println(AccountId);
        String AccountOpened = Element.getText(HistoricAlertsPage.AlertDetailsSummary_Value_AccountOpened);
        System.out.println(AccountOpened);
        String AlertType = Element.getText(HistoricAlertsPage.AlertDetailsSummary_Value_AlertType);
        System.out.println(AlertType);
        String CustomerName = Element.getText(HistoricAlertsPage.AlertDetailsSummary_Value_CustomerName);
        System.out.println(CustomerName);
        String EventDate = Element.getText(HistoricAlertsPage.AlertDetailsSummary_Value_EventDate);
        System.out.println(EventDate);
        String StatusDate = Element.getText(HistoricAlertsPage.AlertDetailsSummary_Value_ExtStatusDate);
        System.out.println(StatusDate);
        String UCASubType = Element.getText(HistoricAlertsPage.AlertDetailsSummary_Value_UCASubType);
        System.out.println(UCASubType);
        String Address = Element.getText(HistoricAlertsPage.AlertDetailsSummary_Value_Address);
        System.out.println(Address);
        String AccountNumber = Element.getText(HistoricAlertsPage.AlertDetailsSummary_Value_AccountNumber);
        System.out.println(AccountNumber);
        String ProductType = Element.getText(HistoricAlertsPage.AlertDetailsSummary_Value_ProductType);
        System.out.println(ProductType);
        String AlertSubType = Element.getText(HistoricAlertsPage.AlertDetailsSummary_Value_AlertSubType);
        System.out.println(AlertSubType);
        String OriginalScore = Element.getText(HistoricAlertsPage.AlertDetailsSummary_Value_OriginalScore);
        System.out.println(OriginalScore);
        String RankedScore = Element.getText(HistoricAlertsPage.AlertDetailsSummary_Value_RankedScore);
        System.out.println(RankedScore);
        String RankedScoreAfter = RankedScore.replaceAll("[,]", "");
        System.out.println(RankedScoreAfter);
        String PrevStatus = Element.getText(HistoricAlertsPage.AlertDetailsSummary_Value_AlertPreviousStatus);
        System.out.println(PrevStatus);
        String FID = Element.getText(HistoricAlertsPage.AlertDetailsSummary_Value_FID);
        System.out.println(FID);
        String BranchCode = Element.getText(HistoricAlertsPage.AlertDetailsSummary_Value_BranchTNTCode);
        System.out.println(BranchCode);
        String Branch = Element.getText(HistoricAlertsPage.AlertDetailsSummary_Value_Branch);
        System.out.println(Branch);

        File fileLocation = new File("C:\\Users\\8529190\\Downloads");
        File[] totalFiles = fileLocation.listFiles();

        for (File file : totalFiles) {
            if (file.getName().contains(".html")) {
                file.delete();
                System.out.println("Existing files deleted");
                break;
            }

        }
        Element.click(HistoricAlertsPage.button_Print, "Print");
        String Location = "C:\\Users\\Administrator\\Downloads\\HistoricAlerts\\Summary_Report_" + FileNameExact
                + ".html";

        ((JavascriptExecutor) driver).executeScript("window.open()");
        ArrayList<String> tabs = new ArrayList<String>(driver.getWindowHandles());
        driver.switchTo().window(tabs.get(1));
        driver.get(Location);
        Robot R = new Robot();
        R.keyPress(KeyEvent.VK_ESCAPE);
        R.keyRelease(KeyEvent.VK_ESCAPE);
        if (((Element.IsDisplayed(HistoricAlertsPage.Print_HAID))
                && (Element.IsDisplayed(HistoricAlertsPage.Print_AlertType))
                && (Element.IsDisplayed(HistoricAlertsPage.Print_AlertSubType))
                && (Element.IsDisplayed(HistoricAlertsPage.Print_Domain))
                && (Element.IsDisplayed(HistoricAlertsPage.Print_CustomerId))
                && (Element.IsDisplayed(HistoricAlertsPage.Print_CustomerName))
                && (Element.IsDisplayed(HistoricAlertsPage.Print_OriginalScore))
                && (Element.IsDisplayed(HistoricAlertsPage.Print_CreatedOn))
                && (Element.IsDisplayed(HistoricAlertsPage.Print_EventDate))
                && (Element.IsDisplayed(HistoricAlertsPage.Print_RankedScore))
                && (Element.IsDisplayed(HistoricAlertsPage.Print_AlertStatus))
                && (Element.IsDisplayed(HistoricAlertsPage.Print_StatusDate))
                && ((Element.IsDisplayed(HistoricAlertsPage.Print_PreviousStatus))
                && (Element.IsDisplayed(HistoricAlertsPage.Print_UCAType))
                && (Element.IsDisplayed(HistoricAlertsPage.Print_UCASubType))
                && (Element.IsDisplayed(HistoricAlertsPage.Print_FID))
                && (Element.IsDisplayed(HistoricAlertsPage.Print_SortBranch))
                && (Element.IsDisplayed(HistoricAlertsPage.Print_BranchAddress))
                && (Element.IsDisplayed(HistoricAlertsPage.Print_BranchCode))
                && (Element.IsDisplayed(HistoricAlertsPage.Print_AccountID))
                && (Element.IsDisplayed(HistoricAlertsPage.Print_AccountNumber))
                && (Element.IsDisplayed(HistoricAlertsPage.Print_AccountOpened))
                && (Element.IsDisplayed(HistoricAlertsPage.Print_Branch))
                && (Element.IsDisplayed(HistoricAlertsPage.Print_ProductType))))) {
            Allure.step("Alert details fields are Displayed in html file");
        } else {
            fail("Alert details fields not found in html file");
        }
        if ((AlertID.equals(Element.getText(HistoricAlertsPage.Print_Value_HAID)))
                && (AlertStatus.equals(Element.getText(HistoricAlertsPage.Print_Value_AlertStatus)))
                && (Domain.equals(Element.getText(HistoricAlertsPage.Print_Value_Domain)))
                && (UCAType.equals(Element.getText(HistoricAlertsPage.Print_Value_UCAType)))
                && (CustomerID.equals(Element.getText(HistoricAlertsPage.Print_Value_CustomerId)))
                && (ReportingBranch.equals(Element.getText(HistoricAlertsPage.Print_Value_SortBranch)))
                && (AccountId.equals(Element.getText(HistoricAlertsPage.Print_Value_AccountID)))
                && (CustomerName.equals(Element.getText(HistoricAlertsPage.Print_Value_CustomerName)))
                && (AccountOpened.equals(Element.getText(HistoricAlertsPage.Print_Value_AccountOpened)))
                && (EventDate.equals(Element.getText(HistoricAlertsPage.Print_Value_EventDate)))
                && (AlertType.equals(Element.getText(HistoricAlertsPage.Print_Value_AlertType)))
                && (StatusDate.equals(Element.getText(HistoricAlertsPage.Print_Value_StatusDate)))
                && (UCASubType.equals(Element.getText(HistoricAlertsPage.Print_Value_UCASubType)))
                && (RankedScoreAfter.equals(Element.getText(HistoricAlertsPage.Print_Value_RankedScore)))
                && (Address.equals(Element.getText(HistoricAlertsPage.Print_Value_BranchAddress)))
                && (PrevStatus.equals(Element.getText(HistoricAlertsPage.Print_Value_PreviousStatus)))
                && (AccountNumber.equals(Element.getText(HistoricAlertsPage.Print_Value_AccountNumber)))
                && (FID.equals(Element.getText(HistoricAlertsPage.Print_Value_FID)))
                && (ProductType.equals(Element.getText(HistoricAlertsPage.Print_Value_ProductType)))
                && (BranchCode.equals(Element.getText(HistoricAlertsPage.Print_Value_BranchCode)))
                && (AlertSubType.equals(Element.getText(HistoricAlertsPage.Print_Value_AlertSubType)))
                && (Branch.equals(Element.getText(HistoricAlertsPage.Print_Value_Branch)))
                && (OriginalScore.equals(Element.getText(HistoricAlertsPage.Print_Value_OriginalScore)))
                && (CreatedOn.equals(Element.getText(HistoricAlertsPage.Print_Value_CreatedOn)))) {
            Allure.step("Alert values details Matched ");

        } else if ((Element.getText(HistoricAlertsPage.Print_Value_AlertStatus).equals(""))
                || (Element.getText(HistoricAlertsPage.Print_Value_Domain).equals(""))
                || (Element.getText(HistoricAlertsPage.Print_Value_UCAType).equals(""))
                || (Element.getText(HistoricAlertsPage.Print_Value_SortBranch).equals(""))
                || (Element.getText(HistoricAlertsPage.Print_Value_CustomerName).equals(""))
                || (Element.getText(HistoricAlertsPage.Print_Value_AccountOpened).equals(""))
                || (Element.getText(HistoricAlertsPage.Print_Value_EventDate).equals(""))
                || (Element.getText(HistoricAlertsPage.Print_Value_AlertType).equals(""))
                || (Element.getText(HistoricAlertsPage.Print_Value_StatusDate).equals(""))
                || (Element.getText(HistoricAlertsPage.Print_Value_UCASubType).equals(""))
                || (Element.getText(HistoricAlertsPage.Print_Value_RankedScore).equals(""))
                || (Element.getText(HistoricAlertsPage.Print_Value_BranchAddress).equals(""))
                || (Element.getText(HistoricAlertsPage.Print_Value_PreviousStatus).equals(""))
                || (Element.getText(HistoricAlertsPage.Print_Value_AccountNumber).equals(""))
                || (Element.getText(HistoricAlertsPage.Print_Value_FID).equals(""))
                || (Element.getText(HistoricAlertsPage.Print_Value_ProductType).equals(""))
                || (Element.getText(HistoricAlertsPage.Print_Value_BranchCode).equals(""))
                || (Element.getText(HistoricAlertsPage.Print_Value_AlertSubType).equals(""))
                || (Element.getText(HistoricAlertsPage.Print_Value_Branch).equals(""))
                || (Element.getText(HistoricAlertsPage.Print_Value_OriginalScore).equals(""))
                || (Element.getText(HistoricAlertsPage.Print_Value_CreatedOn).equals(""))) {
            Allure.step("Alert values details Matched even if blank values ");

        } else {
            fail("Alert Values not Matched");
        }

        driver.switchTo().window(tabs.get(0));
    }

    @When("^VerifyPrintInAlertTriggersDetails$")
    public void verifyPrintInAlertTriggersDetails() throws Throwable {
        String FileNameExact = Element.getText(HistoricAlertsPage.AlertDetailsSummary_Value_AlertID);
        if (Element.isDisplayed(HistoricAlertsPage.table_AT_AlertSource)) {
            String AlertSourceAT = Element.getText(HistoricAlertsPage.table_AT_AlertSource);
            System.out.println(AlertSourceAT);
            String SortCodeAT = Element.getText(HistoricAlertsPage.table_AT_SortCode);
            System.out.println(SortCodeAT);
            String ScenarioAT = Element.getText(HistoricAlertsPage.table_AT_Scenario);
            System.out.println(ScenarioAT);
            String AccountNumberAT = Element.getText(HistoricAlertsPage.table_AT_AccountNumber);
            System.out.println(AccountNumberAT);

            File fileLocation = new File("C:\\Users\\8529190\\Downloads");
            File[] totalFiles = fileLocation.listFiles();

            for (File file : totalFiles) {
                if (file.getName().contains(".html")) {
                    file.delete();
                    System.out.println("Existing files deleted");
                    break;
                }

            }
            Element.click(HistoricAlertsPage.button_Print, "Print");
            String Location = "file:///C:/Users/8529190/Downloads/Summary_Report_" + FileNameExact + ".html";

            ((JavascriptExecutor) driver).executeScript("window.open()");
            ArrayList<String> tabs = new ArrayList<String>(driver.getWindowHandles());
            driver.switchTo().window(tabs.get(1));
            driver.get(Location);
            Robot R = new Robot();
            R.keyPress(KeyEvent.VK_ESCAPE);
            R.keyRelease(KeyEvent.VK_ESCAPE);

            if ((AlertSourceAT.equals(Element.getText(HistoricAlertsPage.Print_AlertSource)))
                    && (SortCodeAT.equals(Element.getText(HistoricAlertsPage.Print_SortCode)))
                    && (ScenarioAT.equals(Element.getText(HistoricAlertsPage.Print_Scenario)))
                    && (AccountNumberAT.equals(Element.getText(HistoricAlertsPage.Print_AccountNumberAlertTriggers)))) {
                Allure.step("Alert Triggers details Matched ");

            } else {

                fail("Record not matched");

            }

            driver.switchTo().window(tabs.get(0));
        } else {

            File fileLocation = new File("C:\\Users\\8529190\\Downloads");
            File[] totalFiles = fileLocation.listFiles();

            for (File file : totalFiles) {
                if (file.getName().contains(".html")) {
                    file.delete();
                    System.out.println("Existing files deleted");
                    break;
                }

            }
            Element.click(HistoricAlertsPage.button_Print, "Print");
            String Location = "file:///C:/Users/8529190/Downloads/Summary_Report_" + FileNameExact + ".html";

            ((JavascriptExecutor) driver).executeScript("window.open()");
            ArrayList<String> tabs = new ArrayList<String>(driver.getWindowHandles());
            driver.switchTo().window(tabs.get(1));
            driver.get(Location);
            Robot R = new Robot();
            R.keyPress(KeyEvent.VK_ESCAPE);
            R.keyRelease(KeyEvent.VK_ESCAPE);
            if (!Element.IsDisplayed(HistoricAlertsPage.Print_AlertSource)) {
                Allure.step("AlertTriggers section details Matched ");
            } else {
                Assert.fail("AlertTriggers section details Not Matched ");
            }
            driver.switchTo().window(tabs.get(0));
        }
    }

    @When("^VerifyPrintInCommentsDetails$")
    public void verifyPrintInCommentsDetails() throws Throwable {
        String FileNameExact = Element.getText(HistoricAlertsPage.AlertDetailsSummary_Value_AlertID);
        Element.click(HistoricAlertsPage.Commentary_Tab, "Commentary");
        if (Element.isDisplayed(HistoricAlertsPage.table_Commentary_Comment)) {
            String Date = Element.getText(HistoricAlertsPage.table_Commentary_Date);
            System.out.println(Date);
            String Action = Element.getText(HistoricAlertsPage.table_Commentary_Action);
            System.out.println(Action);
            String State = Element.getText(HistoricAlertsPage.table_Commentary_State);
            System.out.println(State);
            String PerformedBy = Element.getText(HistoricAlertsPage.table_Commentary_PerformedBy);
            System.out.println(PerformedBy);
            String Comment = Element.getText(HistoricAlertsPage.table_Commentary_Comment);
            System.out.println(Comment);

            File fileLocation = new File("C:\\Users\\8529190\\Downloads");
            File[] totalFiles = fileLocation.listFiles();

            for (File file : totalFiles) {
                if (file.getName().contains(".html")) {
                    file.delete();
                    System.out.println("Existing files deleted");
                    break;
                }

            }
            Element.click(HistoricAlertsPage.button_Print, "Print");
            String Location = "file:///C:/Users/8529190/Downloads/Summary_Report_" + FileNameExact + ".html";

            ((JavascriptExecutor) driver).executeScript("window.open()");
            ArrayList<String> tabs = new ArrayList<String>(driver.getWindowHandles());
            driver.switchTo().window(tabs.get(1));
            driver.get(Location);
            Robot R = new Robot();
            R.keyPress(KeyEvent.VK_ESCAPE);
            R.keyRelease(KeyEvent.VK_ESCAPE);

            if ((Date.equals(Element.getText(HistoricAlertsPage.Print_Date)))
                    && (Comment.equals(Element.getText(HistoricAlertsPage.Print_Comment)))
                    && (Action.equals(Element.getText(HistoricAlertsPage.Print_Action)))
                    && (State.equals(Element.getText(HistoricAlertsPage.Print_State)))
                    && (PerformedBy.equals(Element.getText(HistoricAlertsPage.Print_PerformedBy)))) {
                Allure.step("Comments details Matched ");

            } else {

                fail("Record not matched");

            }

            driver.switchTo().window(tabs.get(0));
        } else {

            File fileLocation = new File("C:\\Users\\8529190\\Downloads");
            File[] totalFiles = fileLocation.listFiles();

            for (File file : totalFiles) {
                if (file.getName().contains(".html")) {
                    file.delete();
                    System.out.println("Existing files deleted");
                    break;
                }

            }
            Element.click(HistoricAlertsPage.button_Print, "Print");
            String Location = "file:///C:/Users/8529190/Downloads/Summary_Report_" + FileNameExact + ".html";

            ((JavascriptExecutor) driver).executeScript("window.open()");
            ArrayList<String> tabs = new ArrayList<String>(driver.getWindowHandles());
            driver.switchTo().window(tabs.get(1));
            driver.get(Location);
            Robot R = new Robot();
            R.keyPress(KeyEvent.VK_ESCAPE);
            R.keyRelease(KeyEvent.VK_ESCAPE);
            if (!Element.IsDisplayed(HistoricAlertsPage.Print_Action)) {
                Allure.step("Comments section details Matched ");
            } else {
                Assert.fail("Comments section details Not Matched ");
            }
            driver.switchTo().window(tabs.get(0));

        }
    }

    @When("^VerifyPrintInAttachmentsDetailsWithoutAddAttachments$")
    public void verifyPrintInAttachmentsDetailsWithoutAddAttachments() throws Throwable {
        String FileNameExact = Element.getText(HistoricAlertsPage.AlertDetailsSummary_Value_AlertID);
        Element.click(HistoricAlertsPage.Attachments_Tab, "Attachments");

        if (Element.isDisplayed(HistoricAlertsPage.Link_Cell_Attachments_FileName)) {

            File fileLocation = new File("C:\\Users\\8529190\\Downloads");
            File[] totalFiles = fileLocation.listFiles();

            for (File file : totalFiles) {
                if (file.getName().contains(".html")) {
                    file.delete();
                    System.out.println("Existing files deleted");
                    break;
                }

            }
            Element.click(HistoricAlertsPage.button_Print, "Print");
            String Location = "file:///C:/Users/8529190/Downloads/Summary_Report_" + FileNameExact + ".html";

            ((JavascriptExecutor) driver).executeScript("window.open()");
            ArrayList<String> tabs = new ArrayList<String>(driver.getWindowHandles());
            driver.switchTo().window(tabs.get(1));
            driver.get(Location);
            Robot R = new Robot();
            R.keyPress(KeyEvent.VK_ESCAPE);
            R.keyRelease(KeyEvent.VK_ESCAPE);
            if (!Element.IsDisplayed(HistoricAlertsPage.Print_AttachmentsName)) {
                Allure.step("Attachments section details Matched ");
            } else {
                Assert.fail("Attachments section details Not Matched ");
            }
            driver.switchTo().window(tabs.get(0));

        } else {

            File fileLocation = new File("C:\\Users\\8529190\\Downloads");
            File[] totalFiles = fileLocation.listFiles();

            for (File file : totalFiles) {
                if (file.getName().contains(".html")) {
                    file.delete();
                    System.out.println("Existing files deleted");
                    break;
                }

            }
            Element.click(HistoricAlertsPage.button_Print, "Print");
            String Location = "file:///C:/Users/8529190/Downloads/Summary_Report_" + FileNameExact + ".html";

            ((JavascriptExecutor) driver).executeScript("window.open()");
            ArrayList<String> tabs = new ArrayList<String>(driver.getWindowHandles());
            driver.switchTo().window(tabs.get(1));
            driver.get(Location);
            Robot R = new Robot();
            R.keyPress(KeyEvent.VK_ESCAPE);
            R.keyRelease(KeyEvent.VK_ESCAPE);
            if (!Element.IsDisplayed(HistoricAlertsPage.Print_AttachmentsName)) {
                Allure.step("Attachments section details Matched ");
            } else {
                Assert.fail("Attachments section details Not Matched ");
            }
            driver.switchTo().window(tabs.get(0));
        }
    }

    @When("^VerifyPrintInAttachmentsDetails$")
    public void verifyPrintInAttachmentsDetails() throws Throwable {
        String FileNameExact = Element.getText(HistoricAlertsPage.AlertDetailsSummary_Value_AlertID);
        Element.click(HistoricAlertsPage.Attachments_Tab, "Attachments");
        Element.click(HistoricAlertsPage.AddAttachments_PrintReport, "Add Attachments to Print Report");
        if (Element.isDisplayed(HistoricAlertsPage.Link_Cell_Attachments_FileName)) {
            List<WebElement> FileName = Element
                    .getListOfAllElements(HistoricAlertsPage.table_Cell_Attachments_FileName);
            List<String> fileLists = new ArrayList<>();
            System.out.println("WebList :" + FileName);
            for (WebElement fileName : FileName) {
                System.out.println("one web : " + fileName.getText());
                fileLists.add(fileName.getText());
            }
            int FileSize = FileName.size();
            System.out.println(FileSize);

            File fileLocation = new File("C:\\Users\\8529190\\Downloads");
            File[] totalFiles = fileLocation.listFiles();

            for (File file : totalFiles) {
                if (file.getName().contains(".html")) {
                    file.delete();
                    System.out.println("Existing files deleted");
                    break;
                }

            }
            Element.click(HistoricAlertsPage.button_Print, "Print");
            String Location = "file:///C:/Users/8529190/Downloads/Summary_Report_" + FileNameExact + ".html";

            ((JavascriptExecutor) driver).executeScript("window.open()");
            ArrayList<String> tabs = new ArrayList<String>(driver.getWindowHandles());
            driver.switchTo().window(tabs.get(1));
            driver.get(Location);
            Robot R = new Robot();
            R.keyPress(KeyEvent.VK_ESCAPE);
            R.keyRelease(KeyEvent.VK_ESCAPE);

            WebElement newEle;
            List<String> fileNamePrint = new ArrayList<>();

            for (int i = 2; i <= FileSize + 1; i++) {
                // String AttName = FileName.get(i).getText();
                newEle = driver.findElement(By.xpath("/html/body/table[4]/tbody/tr[" + i + "]/td[1]"));
                fileNamePrint.add(newEle.getText());
                System.out.println("print : " + newEle.getText());
                System.out.println("PrintList : " + fileNamePrint);
            }
            Boolean comparision = false;
            for (int i = 0; i < FileName.size(); i++) {
                if (fileLists.get(i).equals(fileNamePrint.get(i))) {
                    comparision = true;

                } else {
                    comparision = false;
                    break;
                }
            }

            if (comparision == true) {
                Allure.step("Attachments details Matched ");
            } else {
                fail("Attachments not matched");
            }
            driver.switchTo().window(tabs.get(0));
        } else {

            File fileLocation = new File("C:\\Users\\8529190\\Downloads");
            File[] totalFiles = fileLocation.listFiles();

            for (File file : totalFiles) {
                if (file.getName().contains(".html")) {
                    file.delete();
                    System.out.println("Existing files deleted");
                    break;
                }

            }
            Element.click(HistoricAlertsPage.button_Print, "Print");
            String Location = "file:///C:/Users/8529190/Downloads/Summary_Report_" + FileNameExact + ".html";

            ((JavascriptExecutor) driver).executeScript("window.open()");
            ArrayList<String> tabs = new ArrayList<String>(driver.getWindowHandles());
            driver.switchTo().window(tabs.get(1));
            driver.get(Location);
            Robot R = new Robot();
            R.keyPress(KeyEvent.VK_ESCAPE);
            R.keyRelease(KeyEvent.VK_ESCAPE);
            if (!Element.IsDisplayed(HistoricAlertsPage.Print_AttachmentsName)) {
                Allure.step("Attachments section details Matched ");
            } else {
                Assert.fail("Attachments section details Not Matched ");
            }
            driver.switchTo().window(tabs.get(0));

        }
    }

    @Then("^VerifyDownloadAttachments$")
    public void verifyDownloadAttachments() throws Throwable {
        Element.click(HistoricAlertsPage.Attachments_Tab, "Attachments");
        String FileNameExact = Element.getText(HistoricAlertsPage.table_Cell_Attachments_FileName);
        if (Element.isDisplayed(HistoricAlertsPage.Link_Cell_Attachments_FileName)) {
            Allure.step("Attachments are  Displayed");
            Element.click(HistoricAlertsPage.Link_Cell_Attachments_FileName, "FileName");
            File fileLocation = new File("C:\\Users\\8529190\\Downloads");
            File[] totalFiles = fileLocation.listFiles();

            for (File file : totalFiles) {
                if (file.getName().contains(".doc")) {
                    file.delete();
                    System.out.println("Existing files deleted");
                    break;
                }

            }
            String Location = "file:///C:/Users/8529190/Downloads/" + FileNameExact;
            if (!Location.isEmpty()) {
                Allure.step("Attachments Downloaded");
            } else {
                Assert.fail("Attachments not  found");
            }

        } else {

            Allure.step("Attachments not found");
        }

    }

    @Then("^VerifyNoEditAttachments$")
    public void verifyNoEditAttachments() throws Throwable {
        if (!Element.IsDisplayed(HistoricAlertsPage.button_Update)) {
            Allure.step("Attachments not Editable");
        } else {
            Assert.fail("Attachments update button found");
        }
    }

    @Then("^Open Historic Customer Details Screen$")
    public void openHistoricCustomerDetailsScreen() throws Throwable {
        Element.click(HistoricAlertsPage.Customer_hyperlink, "Customer hyperlink");
        if (Element.getPageTitle(" EIM: Historic Customer Details:").equals("")) {
            Assert.assertTrue(false);
        }
    }

    @Then("^Open Cutomer Details Screen$")
    public void openCutomerDetailsScreen() throws Throwable {
        Element.click(HistoricAlertsPage.cutomerId, "CustomerId");
        if (Element.getPageTitle("EIM: Customer:").equals("")) {
            Assert.assertTrue(false);
        }
    }

    @Then("^Verify FID Companyname Forename Lastname fields are displayed$")
    public void verifyFIDCompanynameForenameLastnameFieldsAreDisplayed() throws Throwable {
        boolean fid = Element.isDisplayed(HistoricAlertsPage.input_FID);
        boolean company = Element.isDisplayed(HistoricAlertsPage.input_CompanyName);
        boolean foreName = Element.isDisplayed(HistoricAlertsPage.input_ForeName);
        boolean lastName = Element.isDisplayed(HistoricAlertsPage.input_LastName);
        Assert.assertTrue(fid && company && foreName && lastName);

    }

    @Then("^Verify error msg on \"([^\"]*)\" field$")
    public void verifyErrorMsgOnField(String field) throws Throwable {
        Element.click(HistoricAlertsPage.button_Clear, "Clear");

        if (field.equals("foreName")) {
            Element.enterText(HistoricAlertsPage.input_ForeName, "fore Name", "Test");
        } else {
            Element.enterText(HistoricAlertsPage.input_LastName, "last Name", "Automation");
        }
        Element.click(HistoricAlertsPage.button_Search, "search");
        String text = Element.getText(HistoricAlertsPage.Error);
        if (field.equals("foreName")) {
            if (!text.contains(Constants.SearchHistoricDisclosureError1)) {
                Assert.assertTrue(false);
            }

        } else {
            if (!text.contains(Constants.SearchHistoricDisclosureError2)) {
                Assert.assertTrue(false);
            }

        }

    }

    @Then("^Verify user is able to navigate into Disclosure Details screen$")
    public void verifyUserIsAbleToNavigateIntoDisclosureDetailsScreen() throws Throwable {
        Element.javaScriptClick(HistoricAlertsPage.tablesearchforHA_Cell_FID, "FID");
        String title = Element.getPageTitle("Historical Alert Disclosure");
        if (title.equals("")) {
            Assert.assertTrue(false);
        }

    }

    @When("^OpenHistoricAlert$")
    public void openhistoricalert() throws Throwable {
        Element.javaScriptClick(HistoricAlertsPage.table_cell_AlertID, "AlertID");

    }

    @Then("^VerifyDisclosureCodeAndSubmissionAndElmerInterIDValuesInHistoricAlert$")
    public void verifydisclosurecodeandsubmissionandelmerinteridvaluesinhistoricalert() throws Throwable {
        String Tablesubmission = Element.getText(HistoricAlertsPage.table_Cell_Submission);
        String TableElmerIntelId = Element.getText(HistoricAlertsPage.table_Cell_ElmerIntelId);
        String TableDisclosureCode = Element.getText(HistoricAlertsPage.table_Cell_DisclosureCode);
        Element.javaScriptClick(HistoricAlertsPage.Disclosuredetails_View, "View");

        String submission = Element.getText(HistoricAlertsPage.DisclosureDetailsSummary_Value_ReasonForDisclosure);
        String ElmerIntelId = Element.getText(HistoricAlertsPage.DisclosureDetailsSummary_Value_ElmetInterID);
        String DisclosureCode = Element.getText(HistoricAlertsPage.DisclosureDetailsSummary_Value_DisclosureCode);
        if (submission.contains(Tablesubmission)) {
            assertEquals(TableDisclosureCode, DisclosureCode);
            assertEquals(TableElmerIntelId, ElmerIntelId);
        } else {
            fail("values are not match");
        }
    }

    @Then("^Previous Status \"([^\"]*)\"$")
    public void previousStatus(String PreviousStatus) throws Throwable {
        String text = Element.getText(AllCasesPage.table_cell_Case_number);
        if (!text.equalsIgnoreCase(Constants.caseId)) {
            Element.click(AllCasesPage.label_Sort_CaseNumber, "CaseNumberSort");
        }
        String previousStatus = Element.getText(ReportBuilderPage.table_cell_PreviousStatus);
        assertEquals(PreviousStatus, previousStatus);

    }

    @Then("^PreviousPrevious Status \"([^\"]*)\"$")
    public void previousPreviousStatus(String PreviousStatus) throws Throwable {
        String text = Element.getText(AllCasesPage.table_cell_Case_number);
        if (!text.equalsIgnoreCase(Constants.caseId)) {
            Element.click(AllCasesPage.label_Sort_CaseNumber, "CaseNumberSort");
        }
        String previousStatus = Element.getText(ReportBuilderPage.table_cell_PreviousPreviousStatus);
        assertEquals(PreviousStatus, previousStatus);

    }

    @Then("^Verify whether able to navigate historic alert details page \"([^\"]*)\"$")
    public void historicAlertDetails(String alertID) throws FrameWorkException {
        String alertIDLink = HistoricAlertsPage.alertIDLink.replaceAll("X", alertID);
        Element.click(By.xpath(alertIDLink), "alertID hyperlink");
        System.out.println(Element.getPageTitle(" EIM: Historic Alert:"));
        if ((Element.getText(HistoricAlertsPage.getAlertTitle)).contains(alertID)) {
            System.out.println("alert details displayed");
            Allure.step("alert details displayed");
        } else {
            System.out.println("alert details not displayed");
            fail("alert details not displayed");
        }
        Element.click(HistoricAlertsPage.navigateBack, "Back");
    }

    @When("^SearchHistoricAlertByAlertIDByFIDBySourceRef \"([^\"]*)\" \"([^\"]*)\" \"([^\"]*)\"$")
    public void searchHistoricAlertByAlertIDByFIDBySourceRef(String AlertID, String FID, String Ref) {
        Element.click(HistoricAlertsPage.button_Clear, "Clear");
        Element.click(HistoricAlertsPage.button_Clear, "Clear");
        Element.enterText(HistoricAlertsPage.input_Alert_ID, "Alert ID", AlertID);
        Element.enterText(HistoricAlertsPage.input_FID, "FID", FID);
        Element.enterText(HistoricAlertsPage.input_Source_Reference, "Source Reference", Ref);
        Element.click(HistoricAlertsPage.button_Search, "Search");
    }

    @Then("^Verify whether able to navigate disclosure details page$")
    public void verifyDisclosureDetails() {
        Element.click(HistoricAlertsPage.FIDlink, "FIDlink");
        Element.isDisplayed(HistoricAlertsPage.disclosureHeader);
        Element.isDisplayed(HistoricAlertsPage.companyNameDts);
        Element.isDisplayed(HistoricAlertsPage.transationDtlsHeader);
    }

    @Then("^Verify whether able to navigate customer details page$")
    public void verifyHistoricAlertCustomerDtls() {
        Element.click(HistoricAlertsPage.customerIDLink, "CustomerID");
        Element.isDisplayed(HistoricAlertsPage.historicCustomerDtls);
    }

    @Then("^Verify whether able to navigate historic account details$")
    public void verifyHistoricAccountDtls() {
        Element.click(HistoricAlertsPage.accoutnIDLink, "AccoutnIDLink");
        Element.isDisplayed(HistoricAlertsPage.historicAcntDtls);
        Element.isDisplayed(HistoricAlertsPage.historicAlert);
    }

    @Then("^Verify whether error message is not displayed$")
    public void verifyNoRrrorMessageIsDisplayed() throws Throwable {
        if (Element.isDisplayed(CustomersPage.errorText)) {
            assertTrue(false);
        }
        if (Element.IsDisplayed(CustomersPage.CBsearchErrorMessage)) {
            assertTrue(false);
        }
        if (Element.isDisplayed(CustomersPage.errorMsg)) {
            assertTrue(false);
        }
    }

    @When("^Search with CompanyNameForeNameLastNameFID \"([^\\\"]*)\" \"([^\\\"]*)\" \"([^\\\"]*)\" \"([^\\\"]*)\"$")
    public void searchWithCompanyForeLastName(String CompanyName, String ForeName, String LastName, String FID) {
        Element.click(HistoricAlertsPage.button_Clear, "Clear");
        Element.enterText(HistoricAlertsPage.input_FID, "FID", FID);
        Element.enterText(HistoricAlertsPage.companyName, "CompanyName", CompanyName);
        Element.enterText(HistoricAlertsPage.foreName, "ForeName", ForeName);
        Element.enterText(HistoricAlertsPage.lastName, "LastName", LastName);
        Element.click(HistoricAlertsPage.button_Search, "Search");
        VerifySearchResultsInTable(HistoricAlertsPage.tablesearchforHA_Cell_FID, FID, "FID");
    }

    @Then("^Verify whether able to navigate historic account details page \"([^\"]*)\"$")
    public void historiAccountDetails(String accountID) throws FrameWorkException {
        String accoutnIDLink = HistoricAlertsPage.alertIDLink.replaceAll("X", accountID);
        Element.click(By.xpath(accoutnIDLink), "accountID hyperlink");
        System.out.println(Element.getPageTitle(" EIM: Historic Account Details:"));
        if ((Element.getText(HistoricAlertsPage.getAlertTitle)).contains(accountID)) {
            System.out.println("acccount details displayed");
            Allure.step("acccount details displayed");
        } else {
            System.out.println("acccount details not displayed");
            fail("acccount details not displayed");
        }
        //Element.click(HistoricAlertsPage.navigateBack,"Back");
    }

    @Then("^Verify historical alerts displayed in list view without error message$")
    public void historicalAlertDetailsInListView() {
        Element.isDisplayed(HistoricAlertsPage.historicAlertList);
        Element.waitFor(2000);
        boolean ab = Element.isDisplayed(CustomersPage.errorText);
        if (Element.isDisplayed(CustomersPage.errorText)) {
            assertFalse(true);
        } else {
            assertTrue(true);
        }
    }

    @When("^SearchHistoricAlertBySortCodeAndAccountNumber \"([^\\\"]*)\", \"([^\\\"]*)\"$")
    public void searchHistoricAlertBySortCodeAndAccountNumber(String AccountNumber, String SortCode) {
        Element.click(HistoricAlertsPage.button_Clear, "Clear");
        Element.enterText(HistoricAlertsPage.input_Sort_Code, "Sort Code", SortCode);
        Element.enterText(HistoricAlertsPage.input_Account_Number, "Account Number", AccountNumber);
        Element.click(HistoricAlertsPage.button_Search, "Search");
        if (Element.isDisplayed(CustomersPage.errorText)) {
            fail("Error message displayed for the historic alert search with account number");
        }
    }


    @When("^Navigate to CB transaction tab and verify no error message is diplayed$")
    public void navigateToCBTransactionVerfiyNoErrorMsg() {
        Element.click(CustomersPage.cbTransactionTab, "cbTab");
        if (Element.isDisplayed(CustomersPage.errorText)) {
            fail("Error message dispalyed in cb transaction");
        }
    }
}
