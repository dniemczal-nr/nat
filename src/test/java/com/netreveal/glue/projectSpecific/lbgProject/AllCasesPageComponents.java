package com.netreveal.glue.projectSpecific.lbgProject;

import static org.junit.Assert.assertEquals;
import static org.junit.Assert.assertFalse;
import static org.junit.Assert.assertTrue;
import static org.junit.Assert.fail;

import java.awt.AWTException;
import java.awt.Robot;
import java.awt.event.KeyEvent;
import java.io.BufferedWriter;
import java.io.File;
import java.io.FileWriter;
import java.io.IOException;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Date;
import java.util.List;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

import com.fasterxml.jackson.databind.JsonNode;
import com.netreveal.support.testData.*;
import org.apache.commons.lang3.StringUtils;
import org.apache.http.HttpResponse;
import org.apache.http.client.ClientProtocolException;
import org.apache.http.client.HttpClient;
import org.apache.http.client.methods.HttpHead;
import org.apache.http.impl.client.HttpClientBuilder;
import org.json.simple.JSONObject;
import org.junit.Assert;
import org.openqa.selenium.By;
import org.openqa.selenium.JavascriptExecutor;
import org.openqa.selenium.Keys;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.interactions.Actions;
import org.openqa.selenium.support.ui.ExpectedConditions;
import org.openqa.selenium.support.ui.WebDriverWait;
import com.netreveal.glue.projectSpecific.lbgProject.commonFunctions.Common;
import com.netreveal.pages.projectSpecific.lbgProject.*;
import com.netreveal.glue.projectSpecific.lbgProject.reusable.*;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;
import io.qameta.allure.Allure;


public class AllCasesPageComponents extends Common {

    public static String customers = "";
    public static String accounts = "";
    public static String transactions = "";

    @When("^Search by case ID and verify \"([^\\\"]*)\"$")
    public void searchByCaseIdAndVerify(String caseId)
            throws InterruptedException, IOException, ParseException, Throwable {
        Element.click(AllCasesPage.clearButton, "Clear ");
        if (caseId.startsWith("CaseID")) {
            Constants.caseId = caseId;
            Constants.caseDetails = true;
            JsonHandling.readJson();
            Thread.sleep(2000);
            Element.enterText(AllCasesPage.inputCaseId, "Case ID", Constants.getCaseId());
            caseId = Constants.getCaseId();
        } else if (!caseId.equals("")) {
            Element.enterText(AllCasesPage.inputCaseId, "Case ID", caseId);
            Constants.caseId = caseId;
        } else if (!Constants.caseId.equals("")) {
            Element.enterText(AllCasesPage.inputCaseId, "Case ID", Constants.caseId);
        }
        Element.click(AllCasesPage.searchButton, "Search");
    }

    @When("^Verify previous status \"([^\\\"]*)\"$")
    public void verifyPreviousStatus(String previousStatus) {
        Reusable.verifySerachResultsInTable(AllCasesPage.tableColumnPreviousStatus, previousStatus,
                "Previous Status", "Cases");
    }

    @When("^Search case by alternate ID and verify \"([^\\\"]*)\"$")
    public void searchCaseByAlternateIdAndVerify(String alternateId) throws InterruptedException {
        Element.click(AllCasesPage.clearButton, "Clear button");
        Element.enterText(AllCasesPage.inputAlternativeIdentifier, "Alternate Case ID", alternateId);
        Element.click(AllCasesPage.searchButton, "Search");
        if (!Element.isDisplayed(AllCasesPage.tableColumnAlternateId)) {
            Element.click(AllCasesPage.buttonAddRemoveColumns, "+/- Columns");
            Element.click(AllCasesPage.buttonAlternateId, "Alternate ID");
        }
        verifySearchResultsInTable(getByFromElement(
                AllCasesPage.tableColumnAlternateId), alternateId, "Alternate ID");
    }

    @When("^Search case by case ID and verify \"([^\\\"]*)\"$")
    public void searchCaseByCaseIdAndVerify(String caseId)
            throws InterruptedException, IOException, ParseException, Throwable {
        Element.click(AllCasesPage.clearButton, "Clear button");
        if (caseId.contains("CaseID")) {
            Constants.caseId = caseId;
            Constants.caseDetails = true;
            JsonHandling.readJson();
            Thread.sleep(2000);
            Element.enterText(AllCasesPage.inputCaseId, "Case ID", Constants.getCaseId());
            caseId = Constants.getCaseId();
        } else if (!caseId.equals("")) {
            Element.enterText(AllCasesPage.inputCaseId, "Case ID", caseId);
            Constants.caseId = caseId;
        } else if (!Constants.caseId.equals("")) {
            Element.enterText(AllCasesPage.inputCaseId, "Case ID", Constants.caseId);
        }
        Element.click(AllCasesPage.searchButton, "Search");
    }

    @When("^Search case by case name and verify \"([^\\\"]*)\"$")
    public void searchCaseByCaseNameAndVerify(String caseName) {
        Element.click(AllCasesPage.clearButton, "Clear");
        Element.enterText(AllCasesPage.inputCaseName, "Case Name", caseName);
        Element.click(AllCasesPage.searchButton, "Search");
    }

    @Then("^Search case by customer name and verify \"([^\\\"]*)\"$")
    public void searchCaseByCustomerNameAndVerify(String customerName) throws InterruptedException {
        Element.click(AllCasesPage.clearButton, "Clear");
        if (Element.isDisplayed(AllCasesPage.expandButtonLinkedTo)) {
            Element.click(AllCasesPage.expandButtonLinkedTo, "Linked to expand icon");
        }
        Element.enterText(AllCasesPage.inputCustomerName, "Customer Name", customerName);
        Element.click(AllCasesPage.searchButton, "Search");
        Element.waitFor(2000);
        Element.scrolldown();
        List<WebElement> searchTableRows = driver.findElements(getByFromElement(AllCasesPage.tableColumnCaseId));
        boolean customerFound = false;
        for (int i = 0; i < searchTableRows.size(); i++) {
            List<WebElement> searchTableRows1 = driver.findElements(getByFromElement(AllCasesPage.tableColumnCaseId));
            Element.waitFor(3000);
            String cusId = searchTableRows1.get(i).getText();
            Element.javaScriptClickWebElement(searchTableRows1.get(i), "search result");
            Allure.step("Clicked Case ID " + cusId);
            Element.click(AllCasesPage.linkSubjects, "Subjects");
            List<WebElement> searchCustomer = driver.findElements(getByFromElement(AllCasesPage.linkCustomers));
            int j;
            for (j = 0; j < searchCustomer.size(); j++) {
                String customer = searchCustomer.get(j).getText();
                if (customer.contains(customerName)) {
                    customerFound = true;
                    break;
                }
            }
            if (searchCustomer.size() - 1 == j && customerFound == false) {
                Element.click(AllCasesPage.buttonBack, "Back");
                break;
            }
            Element.click(AllCasesPage.buttonBack, "Back");
            break;
        }
        if (customerFound == true) {
            Allure.step(
                    "Cases linked against customer name : '" + customerName + "' successfully displayed to the user");
        } else {
            fail("Cases linked against customer name : " + customerName + " not displayed to the user");
        }
    }

    @Then("^Search case by customer ID and verify \"([^\\\"]*)\"$")
    public void searchCaseByCustomerIdAndVerify(String customerId) throws InterruptedException {
        Element.click(AllCasesPage.clearButton, "Clear");
        if (Element.isDisplayed(AllCasesPage.expandButtonLinkedTo)) {
            Element.click(AllCasesPage.expandButtonLinkedTo, "Linked to expand icon");
        }
        Element.enterText(AllCasesPage.inputCustomerId, "Customer Id", customerId);
        Element.click(AllCasesPage.searchButton, "Search");
        Element.waitFor(2000);
        Element.scrolldown();
        List<WebElement> searchTableRows = driver.findElements(getByFromElement(AllCasesPage.tableColumnCaseId));
        boolean customerFound = false;
        for (int i = 0; i < searchTableRows.size(); i++) {
            List<WebElement> searchTableRows1 = driver.findElements(getByFromElement(AllCasesPage.tableColumnCaseId));
            Element.waitFor(3000);
            String cusId = searchTableRows1.get(i).getText();
            Element.javaScriptClickWebElement(searchTableRows1.get(i), "search result");
            Allure.step("Clicked Case ID " + cusId);
            Element.click(AllCasesPage.linkSubjects, "Subjects");
            List<WebElement> searchCustomer = driver.findElements(getByFromElement(AllCasesPage.linkCustomers));
            int j;
            for (j = 0; j < searchCustomer.size(); j++) {
                String customer = searchCustomer.get(j).getText();
                if (customer.contains(customerId)) {
                    customerFound = true;
                    break;
                }
            }
            if (searchCustomer.size() - 1 == j && customerFound == false) {
                Element.click(AllCasesPage.buttonBack, "Back");
                break;
            }
            Element.click(AllCasesPage.buttonBack, "Back");
            break;
        }
        if (customerFound == true) {
            Allure.step(
                    "Cases linked against customer name : '" + customerId + "' successfully displayed to the user");
        } else {
            fail("Cases linked against customer name : " + customerId + " not displayed to the user");
        }
    }

    @Then("^Search case by account name and verify \"([^\\\"]*)\"$")
    public void searchCaseByAccountNameAndVerify(String accountName) throws InterruptedException {
        Element.click(AllCasesPage.clearButton, "Clear");
        if (Element.isDisplayed(AllCasesPage.expandButtonLinkedTo)) {
            Element.click(AllCasesPage.expandButtonLinkedTo, "Linked to expand icon");
        }
        Element.enterText(AllCasesPage.inputAccountName, "Account Name", accountName);
        Element.click(AllCasesPage.searchButton, "Search");
        Element.waitFor(2000);
        List<WebElement> searchTableRows = driver.findElements(getByFromElement(AllCasesPage.tableColumnCaseId));
        boolean customerFound = false;
        for (int i = 0; i < searchTableRows.size(); i++) {
            List<WebElement> searchTableRows1 = driver.findElements(getByFromElement(AllCasesPage.tableColumnCaseId));
            Element.waitFor(3000);
            String cusId = searchTableRows1.get(i).getText();
            searchTableRows1.get(i).click();
            Allure.step("Clicked Case ID : " + cusId);
            Element.click(AllCasesPage.linkSubjects, "Subjects");
            List<WebElement> searchCustomer = driver.findElements(getByFromElement(AllCasesPage.linkCustomers));
            int j;
            for (j = 0; j < searchCustomer.size(); j++) {
                String customer = searchCustomer.get(j).getText();
                if (customer.contains(accountName)) {
                    break;
                }
            }
            if (searchCustomer.size() - 1 == j && customerFound == false) {
                Element.click(AllCasesPage.buttonBack, "Back");
            }
            break;
        }
        if (customerFound == true) {
            Allure.step(
                    "Cases linked against Account Name : '" + accountName + "' successfully displayed to the user");
        } else {
            fail("Cases linked against Account Name : '" + accountName + "' not displayed to the user");
        }
    }

    public static By getByLocator(WebElement webElement) {
        String element = webElement.toString().split(
                "(?=\\sid:\\s|\\sname:\\s|\\sselector:\\s|\\slink text:|\\sxpath:\\s|"
                        + "By.id:\\s|By.name:\\s|By.tagName:\\s|By.className:\\s|By.cssSelector:\\s|"
                        + "By.linkText:\\s|By.partialLinkText:\\s|By.xpath:\\s)")[1];
        String[] locator = StringUtils.removeEnd(element, "]").split(":\\s");
        return By.xpath(locator[1]);
    }

    ;

    @Then("^Search case by account ID and verify \"([^\\\"]*)\"$")
    public void searchCaseByAccountIdAndVerify(String accountNumber) throws InterruptedException {
        Element.click(AllCasesPage.clearButton, "Clear");
        if (Element.isDisplayed(AllCasesPage.expandButtonLinkedTo)) {
            Element.click(AllCasesPage.expandButtonLinkedTo, "Linked to expand icon");
        }
        Element.enterText(AllCasesPage.inputAccountId, "Account Id", accountNumber);
        Element.click(AllCasesPage.searchButton, "Search");
        Element.waitFor(2000);
        List<WebElement> searchTableRows = driver.findElements((By) AllCasesPage.tableColumnCaseId);
        boolean customerFound = true;
        for (int i = 0; i < searchTableRows.size(); i++) {
            List<WebElement> searchTableRows1 = driver.findElements(getByLocator(AllCasesPage.tableColumnCaseId));
            String cusId = searchTableRows1.get(i).getText();
            searchTableRows1.get(i).click();
            Allure.step("Clicked Customer ID");
            Element.click(AllCasesPage.linkSubjects, "Subjects");
            List<WebElement> searchCustomer = driver.findElements(getByLocator(AllCasesPage.linkAccounts));
            int j;
            for (j = 0; j < searchCustomer.size(); j++) {
                String customer = searchCustomer.get(j).getText();
                if (customer.contains(accountNumber)) {
                    customerFound = true;
                    break;
                }
            }
            if (searchCustomer.size() - 1 == j && customerFound == false) {
                Element.click(AllCasesPage.buttonBack, "Back");
                break;
            }
            Element.click(AllCasesPage.buttonBack, "Back");
        }
        if (customerFound == true) {
            Allure.step("Cases linked against Account ID");
        } else {
            fail("Cases linked against Account ID:" + accountNumber + " not displayed to the user");
        }
    }

    @Then("^Search case by employee name and verify \"([^\\\"]*)\"$")
    public void searchCaseByEmployeeNameAndVerify(String employeeName) throws InterruptedException {
        Element.click(AllCasesPage.clearButton, "Clear");
        if (Element.isDisplayed(AllCasesPage.expandButtonLinkedTo)) {
            Element.click(AllCasesPage.expandButtonLinkedTo, "Linked to expand icon");
        }
        Element.enterText(AllCasesPage.inputEmployeeName, "Employee Name", employeeName);
        Element.click(AllCasesPage.searchButton, "Search");
        Element.waitFor(2000);
        List<WebElement> searchTableRows = driver.findElements(getByLocator(AllCasesPage.tableColumnCaseId));
        boolean customerFound = false;
        for (int i = 0; i < searchTableRows.size(); i++) {
            List<WebElement> searchTableRows1 = driver.findElements(getByLocator(AllCasesPage.tableColumnCaseId));
            String cusId = searchTableRows1.get(i).getText();
            searchTableRows1.get(i).click();
            Allure.step("Clicked Customer ID:\"+cus_id");
            Element.click(AllCasesPage.linkSubjects, "Subjects");
            List<WebElement> searchCustomer = driver.findElements(getByLocator(AllCasesPage.linkEmployee));
            int j;
            for (j = 0; j < searchCustomer.size(); j++) {
                String customer = searchCustomer.get(j).getText();
                if (customer.contains(employeeName)) {
                    customerFound = true;
                    break;
                }
            }
            if (searchCustomer.size() - 1 == j && customerFound == false) {
                Element.click(AllCasesPage.buttonBack, "Back");
                break;
            }
            Element.click(AllCasesPage.buttonBack, "Back");
            Element.waitForProcessingPopup();
        }
        if (customerFound == true) {
            Allure.step("Cases linked against Employee Name successfully displayed to the user");
        } else {
            fail("Cases linked against Employee Name not displayed to the user");
        }
    }

    @Then("^Search case by employee ID and verify \"([^\\\"]*)\"$")
    public void searchCaseByEmployeeIdAndVerify(String employeeId) throws InterruptedException {
        Element.click(AllCasesPage.clearButton, "Clear");
        if (Element.isDisplayed(AllCasesPage.expandButtonLinkedTo)) {
            Element.click(AllCasesPage.expandButtonLinkedTo, "Linked to expand icon");
        }
        Element.enterText(AllCasesPage.inputEmployeeId, "Employee ID", employeeId);
        Element.click(AllCasesPage.searchButton, "Search");
        Element.waitFor(2000);
        List<WebElement> searchTableRows = driver.findElements(getByLocator(AllCasesPage.tableColumnCaseId));
        boolean customerFound = true;
        for (int i = 0; i < searchTableRows.size(); i++) {
            List<WebElement> searchTableRows1 = driver.findElements(getByLocator(AllCasesPage.tableColumnCaseId));
            String cusId = searchTableRows1.get(i).getText();
            searchTableRows1.get(i).click();
            Allure.step("Clicked Customer ID");
            Element.click(AllCasesPage.linkSubjects, "Subjects");
            List<WebElement> searchCustomer = driver.findElements(getByLocator(AllCasesPage.linkEmployee));
            int j;
            for (j = 0; j < searchCustomer.size(); j++) {
                String customer = searchCustomer.get(j).getText();
                Pattern r = Pattern.compile("\\(([^)]+)\\)");
                String empid = "";
                Matcher m = r.matcher(customer);
                if (m.find()) {
                    empid = m.group(1);
                }
                if (empid.equals(employeeId)) {
                    customerFound = true;
                    break;
                }
            }
            if (searchCustomer.size() - 1 == j && customerFound == false) {
                Element.click(AllCasesPage.buttonBack, "Back");
                break;
            }
            Element.click(AllCasesPage.buttonBack, "Back");
        }
        if (customerFound == true) {
            Allure.step("Cases linked against Employee successfully displayed to the user");
        } else {
            fail("Cases linked against Employee ID  not displayed to the user");
        }
    }

    @When("^Search case by type or subtype and verify \"([^\\\"]*)\"$")
    public void searchCaseByTypeOrSubTypeAndVerify(String typeSubType) throws InterruptedException {
        Element.click(AllCasesPage.clearButton, "Clear");
        Element.enterText(AllCasesPage.inputCaseId, "Case ID", "%C%");
        if (Element.isDisplayed(AllCasesPage.plusButtonSupplementaryAttributes)) {
            Element.click(AllCasesPage.plusButtonSupplementaryAttributes, "Other Attributes expand icon");
        }
        Element.select(AllCasesPage.dropdownTypeSubType, "Type_Sub_Type", typeSubType);
        Element.click(AllCasesPage.searchButton, "Search");
        verifySearchResultsInTable(getByLocator(AllCasesPage.tableColumnTypeSubType), typeSubType, "Type/Sub Type");
    }

    @When("^Search case by Org Unit and verify \"([^\\\"]*)\"$")
    public void searchCaseByOrgUnitAndVerify(String orgUnit) throws InterruptedException {
        Element.click(AllCasesPage.clearButton, "Clear");
        Element.enterText(AllCasesPage.inputCaseId, "Case ID", "%C%");
        if (Element.isDisplayed(AllCasesPage.plusButtonSupplementaryAttributes)) {
            Element.click(AllCasesPage.plusButtonSupplementaryAttributes, "Other Attributes expand icon");
        }
        Element.select(AllCasesPage.dropdownOrgUnit, "Organization unit", orgUnit);
        Element.click(AllCasesPage.searchButton, "Search");
        Element.waitFor(2000);
        if (!Element.isDisplayed(AllCasesPage.tableColumnOrgUnit)) {
            Element.click(AllCasesPage.buttonAddRemoveColumns, "+/- Columns");
            Element.click(AllCasesPage.buttonOrgUnit, "Org Unit");
        }
        verifySearchResultsInTable(getByLocator(AllCasesPage.tableColumnOrgUnit), orgUnit, "ORGANIZATION UNIT");
    }

    @When("^Search case by status and verify \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void searchCaseByStatusAndVerify(String createdBetween, String caseStatus)
            throws InterruptedException, IOException, ParseException, Throwable {
        Element.click(AllCasesPage.clearButton, "Clear");
        if (!createdBetween.equals("")) {
            String CreatedDates = createdBetween;
            String[] date = CreatedDates.split("-");
            Element.enterText(AllCasesPage.inputCreatedBetweenFrom, "Created Between From Date", date[0]);
            Element.submit(getByLocator(AllCasesPage.inputCreatedBetweenFrom));
        } else {
            Constants.createdDatesDetails = true;
            JsonHandling.readJson();
            Thread.sleep(2000);
            Element.enterText(AllCasesPage.inputCreatedBetweenFrom, "Created Between From Date",
                    Constants.getCreatedFrom());
            Element.enterText(AllCasesPage.inputCreatedBetweenTo, "Created Between To Date",
                    Constants.getCreatedTo());
        }
        String flag = Element.getAttributeValue(getByLocator(AllDisclosuresPage.plusButtonSupplementaryAttributes1), "title");
        if (flag.equals("Expand")) {
            Element.javaScriptClick(AllDisclosuresPage.plusButtonSupplementaryAttributes1,
                    "SUPPLEMENTARY ATTRIBUTES plus button");
        }
        Element.select(AllCasesPage.dropdownStatus, "Case Status", caseStatus);
        Element.click(AllCasesPage.searchButton, "Search");
    }

    @Then("^Search case by priority and verify$")
    public void searchCaseByPriorityAndVerify() throws InterruptedException {
        Element.click(AllCasesPage.clearButton, "Clear");
        if (Element.isDisplayed(AllCasesPage.expandButtonOtherAttributes)) {
            Element.click(AllCasesPage.expandButtonOtherAttributes, "Other Attributes expand icon");
        }
        Element.enterText(AllCasesPage.inputCaseId, "Case ID", "%C%");
        if (!Element.isDisplayed(AllAlertsPage.dropdownPriority)) {
            Allure.step("Priority Dropdown field is not shown to the user");
        } else {
            fail("Priority Dropdown field is  shown to the user");
        }
        if (!Element.isDisplayed(AllCasesPage.tableColumnPriority)) {
            Allure.step("Priority column is not shown to the user");
        } else {
            fail("Priority column is  shown to the user");
        }
    }

    @Then("^Search case by risk and verify$")
    public void searchCaseByRiskAndVerify() throws InterruptedException {
        Element.click(AllCasesPage.clearButton, "Clear");
        if (Element.isDisplayed(AllCasesPage.expandButtonOtherAttributes)) {
            Element.click(AllCasesPage.expandButtonOtherAttributes, "Other Attributes expand icon");
        }
        Element.enterText(AllCasesPage.inputCaseId, "Case ID", "%C%");
        if (!Element.isDisplayed(AllCasesPage.dropdownRisk)) {
            Allure.step("Risk Dropdown field is not shown to the user");
        } else {
            fail("Risk Dropdown field is  shown to the user");
        }
        if (!Element.isDisplayed(AllCasesPage.tableColumnRisk)) {
            Allure.step("Risk column is not shown to the user");
        } else {
            fail("Risk column is  shown to the user");
        }
    }

    @When("^Search case by description and verify \"([^\\\"]*)\"$")
    public void searchCaseByDescriptionAndVerify(String caseDescription) throws InterruptedException {
        Element.click(AllCasesPage.clearButton, "Clear");
        Element.enterText(AllCasesPage.inputCaseId, "Case ID", "%C%");
        if (Element.isDisplayed(AllCasesPage.plusButtonSupplementaryAttributes)) {
            Element.click(AllCasesPage.plusButtonSupplementaryAttributes, "Other Attributes expand icon");
        }
        Element.enterText(AllCasesPage.inputDescription, "CASE DESCRIPTION", caseDescription);
        Element.click(AllCasesPage.searchButton, "Search");
        if (!Element.isDisplayed(AllCasesPage.tableColumnDescription)) {
            Element.click(AllCasesPage.buttonAddRemoveColumns, "+/- Columns");
            Element.check(AllCasesPage.checkboxDescription, "Description");
            Element.waitFor(2000);
        }
        verifySearchResultsInTable(getByLocator(AllCasesPage.tableColumnDescription),
                caseDescription, "CASE DESCRIPTION");
    }

    @When("^Search case by assigned to and verify \"([^\\\"]*)\"$")
    public void searchCaseByAssignedToAndVerify(String assignedTo) {
        Element.click(AllCasesPage.clearButton, "Clear");
        Element.enterText(AllCasesPage.inputAssignedTo, "Assigned To", assignedTo);
        Element.click(AllCasesPage.searchButton, "Search");
        Element.scrolldown();
        verifySearchResultsInTable(getByLocator(AllCasesPage.tableColumnAssignedTo), assignedTo, "Assigned To");
    }

    @Then("^Search case by created between and verify \"([^\\\"]*)\"$")
    public void searchCaseByCreatedBetweenAndVerify(String createdBetween)
            throws InterruptedException, IOException, Throwable {
        Element.click(AllCasesPage.clearButton, "Clear");
        SimpleDateFormat format = new SimpleDateFormat("dd/MM/yyyy");
        Date fromDate;
        Date toDate;
        String createdDates;
        if (!createdBetween.equals("")) {
            createdDates = createdBetween;
            String[] date = createdDates.split("-");
            fromDate = format.parse(date[0]);
            toDate = format.parse(date[1]);
            Element.enterText(AllCasesPage.inputCreatedBetweenFrom, "Created Between From Date",
                    format.format(fromDate));
            Element.enterText(AllCasesPage.inputCreatedBetweenTo, "Created Between To Date", format.format(toDate));
        } else {
            Constants.createdDatesDetails = true;
            JsonHandling.readJson();
            Thread.sleep(2000);
            Element.enterText(AllCasesPage.inputCreatedBetweenFrom, "Created Between From Date",
                    Constants.getCreatedFrom());
            Element.enterText(AllCasesPage.inputCreatedBetweenTo, "Created Between To Date",
                    Constants.getCreatedTo());
            fromDate = format.parse(Constants.getCreatedFrom());
            toDate = format.parse(Constants.getCreatedTo());
            createdDates = Constants.getCreatedFrom();
        }
        Thread.sleep(2000);
        Element.javaScriptClick(AllCasesPage.searchButton, "Search");
        if (!Element.isDisplayed(AllCasesPage.tableColumnCreatedOn)) {
            Element.click(AllCasesPage.buttonAddRemoveColumns, "+/- Columns");
            Element.check(AllCasesPage.checkboxCreatedOn, "Created On");
        }
        while (Element.isDisplayed(AllAlertsPage.popupProcessing)) {
            Element.waitFor(1000);
        }
        JavascriptExecutor jse = (JavascriptExecutor) driver;
        jse.executeScript("window.scrollTo(0, document.body.scrollHeight)", "");
        List<WebElement> searchTableRows = driver.findElements(getByLocator(AllCasesPage.tableColumnCreatedOn));
        boolean dateFound = false;
        for (int i = 0; i < searchTableRows.size(); i++) {
            String tabledate = searchTableRows.get(i).getText();
            Date createdDate = format.parse(tabledate);
            if (createdDate.compareTo(fromDate) >= 0 && createdDate.compareTo(toDate) <= 0) {
                dateFound = true;
            } else {
                dateFound = false;
                break;
            }
        }
        if (dateFound == true) {
            Allure.step(
                    "Cases Marked against Created Between:" + createdDates + " successfully displayed to the user");
        } else {
            fail("Cases Marked against Created Between:" + createdDates + " not displayed to the user");
        }
    }

    @Then("^Search case by closed between and verify \"([^\\\"]*)\"$")
    public void searchCaseByClosedBetweenAndVerify(String closedBetween)
            throws InterruptedException, IOException, Throwable {
        Element.click(AllCasesPage.clearButton, "Clear");
        SimpleDateFormat format = new SimpleDateFormat("dd/MM/yyyy");
        Date fromDate;
        Date toDate;
        String closedDates;
        if (!closedBetween.equals("")) {
            closedDates = closedBetween;
            String[] date = closedDates.split("-");
            fromDate = format.parse(date[0]);
            toDate = format.parse(date[1]);
            Element.enterText(AllCasesPage.inputClosedBetweenFrom, "Closed Between From Date",
                    format.format(fromDate));
            Element.enterText(AllCasesPage.inputClosedBetweenTo, "Closed Between To Date", format.format(toDate));
        } else {
            Constants.createdDatesDetails = true;
            JsonHandling.readJson();
            Thread.sleep(2000);
            Element.enterText(AllCasesPage.inputClosedBetweenFrom, "Closed Between From Date",
                    Constants.getCreatedFrom());
            Element.enterText(AllCasesPage.inputClosedBetweenTo, "Closed Between To Date", Constants.getCreatedTo());
            fromDate = format.parse(Constants.getCreatedFrom());
            toDate = format.parse(Constants.getCreatedTo());
            closedDates = Constants.getCreatedFrom();
        }
        Thread.sleep(2000);
        Element.javaScriptClick(AllCasesPage.searchButton, "Search");
        if (!Element.isDisplayed(AllCasesPage.tableColumnClosedOn)) {
            Element.click(AllCasesPage.buttonAddRemoveColumns, "+/- Columns");
            Element.check(AllCasesPage.checkboxClosedOn, "Closed On");
        }
        while (Element.isDisplayed(AllAlertsPage.popupProcessing)) {
            Element.waitFor(1000);
        }
        JavascriptExecutor jse = (JavascriptExecutor) driver;
        jse.executeScript("window.scrollTo(0, document.body.scrollHeight)", "");
        List<WebElement> searchTableRows = driver.findElements(getByLocator(AllCasesPage.tableColumnClosedOn));
        boolean dateFound = false;
        for (int i = 0; i < searchTableRows.size(); i++) {
            String tableDate = searchTableRows.get(i).getText();
            Date createdDate = format.parse(tableDate);
            if (createdDate.compareTo(fromDate) >= 0 && createdDate.compareTo(toDate) <= 0) {
                dateFound = true;
            } else {
                dateFound = false;
                break;
            }
        }
        if (dateFound == true) {
            Allure.step(
                    "Cases marked against Closed Between : " + closedDates + " successfully displayed to the user");
        } else {
            fail("Cases marked against Closed Between : " + closedDates + " not displayed to the user");
        }
    }

    @Then("^Verify search results in table \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void verifySearchResultsInTable(By tableColumn, String expectedData, String label) {
        JavascriptExecutor jse = (JavascriptExecutor) driver;
        jse.executeScript("window.scrollBy(0,350)", "");
        List<WebElement> searchTableRows = driver.findElements(tableColumn);
        Element.waitFor(5000);
        boolean typeFound = true;
        for (WebElement searchTableRow : searchTableRows) {
            String type = searchTableRow.getText();
            if (!type.equals(expectedData)) {
                typeFound = false;
                break;
            }
        }
        if (typeFound) {
            Allure.step(
                    "Cases marked against " + label + " : " + expectedData + " successfully displayed to the user");
        } else {
            fail("Cases marked against " + label + " : " + expectedData + " not displayed to the user");
        }
    }

    @When("^Search case by multiple names and verify \"([^\\\"]*)\"$")
    public void searchCaseByMultipleNamesAndVerify(String caseName) {
        Element.click(AllCasesPage.clearButton, "Clear");
        Element.enterText(AllCasesPage.inputCaseName, "Case Name", caseName);
        Element.enterText(AllCasesPage.inputCaseId, "Case ID", "%C%");
        Element.click(AllCasesPage.searchButton, "Search");
        Element.verifyText(AllCasesPage.tableColumnCaseName, "Verify Case ID", caseName);
    }

    @When("^Search case by assigned to \"([^\\\"]*)\"$")
    public void searchCaseByAssignedTo(String caseName) {
        Element.click(AllCasesPage.clearButton, "Clear");
        Element.enterText(AllCasesPage.inputCaseName, "Case Name", caseName);
        Element.enterText(AllCasesPage.inputAssignedTo, "Assigned To", caseName);
        Element.click(AllCasesPage.searchButton, "Search");
        Element.verifyText(AllCasesPage.tableColumnCaseName, "Verify Case ID", caseName);
    }

    @When("^Search five year old cases data$")
    public void searchFiveYearOldCasesData() {
        Element.click(AllCasesPage.clearButton, "Clear");
        Element.enterText(AllCasesPage.inputCreatedBetweenFrom, "Creation From Date", Get.getFiveYearOldDate());
        Element.click(AllCasesPage.searchButton, "Search");
    }

    @When("^Filter case by case status \"([^\\\"]*)\"$")
    public void filterCaseByCaseStatus(String caseStatus) {
        Element.enterText(AllCasesPage.inputFilterCaseStatus, "Case Status in Filter Box", caseStatus);
        AllCasesPage.inputFilterCaseStatus.sendKeys(Keys.ENTER);
        Element.waitFor(2000);
        verifySearchResultsInTable(getByFromElement(AllCasesPage.tableColumnStatus), caseStatus, "Case Staus");
    }

    @When("^Add note and verify \"([^\\\"]*)\"$")
    public void addNoteAndVerify(String addNoteText) throws InterruptedException {
        Element.scrolldown();
        Element.click(AllCasesPage.tableColumnCaseId, "Case ID");
        Element.click(AllCasesPage.linkAddNote, "Add Note");
        long currTime = System.currentTimeMillis();
        Element.enterText(AllCasesPage.textAreaCommentText, "notes", addNoteText + " " + currTime);
        Element.click(AllCasesPage.buttonAddNoteSaveButton, "Save Button");
        Element.scrolldown();
        Element.verifyText(AllCasesPage.labelFirstRowNote, "Verify Added Note", addNoteText + " " + currTime);
    }

    @When("^Add note and verify spell checker$")
    public void addNoteAndVerifySpellChecker() throws InterruptedException {
        Element.click(AllCasesPage.tableColumnCaseId, "Case Name");
        Element.click(AllCasesPage.linkAddNote, "Add Note");
        Element.enterText(AllCasesPage.textAreaCommentText, "notes", "testt");
        final String winHandleBefore = driver.getWindowHandle();
        Element.click(AllCasesPage.buttonAddNoteSpellCheck, "Spell Check Button");
        Thread.sleep(5000);
        for (String winHandle : driver.getWindowHandles()) {
            driver.switchTo().window(winHandle);
        }
        Element.click(AllCasesPage.buttonAddNoteChangeAll, "Change All Button");
        driver.switchTo().alert().accept();
        driver.switchTo().window(winHandleBefore);
        Element.verifyTextareaText(AllCasesPage.textAreaCommentText, "Verify Added Note", "test");
        Element.click(AllCasesPage.buttonAddNoteSaveButton, "Save Button");
    }

    @When("^Test upload$")
    public void testUpload() throws AWTException, InterruptedException, ClientProtocolException, IOException {
        Element.click(By.linkText("C170901008"), "Link");
        Actions a = new Actions(driver);
        WebElement content = driver
                .findElement(By.id("EIM_ViewAssembleCaseInformationCaseDetailsEIM_btnContent4_dd_icon"));
        a.moveToElement(content)
                .moveToElement(driver.findElement(
                        By.id("EIM_ViewAssembleCaseInformationCaseDetailsEIM_btnContent_AttachedFilesEIM_btnContent1")))
                .click().build().perform();
        String link = driver.findElement(By.linkText("TestFile")).getAttribute("href");
        HttpClient httpclient = HttpClientBuilder.create().build();
        HttpHead request = new HttpHead(link);
        HttpResponse response = httpclient.execute(request);
        String Contenttype = response.getFirstHeader("Content-Type").getValue();
        int contentlength = Integer.parseInt(response.getFirstHeader("Content-Length").getValue());
        Robot object = new Robot();
        object.keyRelease(KeyEvent.VK_ENTER);
    }

    @Then("^Link customer to case \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void linkCustomerToCase(String customerId, String successMessage) throws InterruptedException {
        Element.verifyText(AllCasesPage.linkAssembleAndCaseInfo, "Assemble and View Case Information",
                "Assemble and View Case Information");
        Element.javaScriptClick(AllCasesPage.imgButtonSubjectsDropdown, "Subjects");
        Element.click(AllCasesPage.listDropdownCustomers, "Customers");
        if (Constants.currentUserRole.equals("InvestigatorL1UK") || Constants.currentUserRole.equals("InvestigatorL2UK")
                || Constants.currentUserRole.equals("SupervisorUK")
                || Constants.currentUserRole.equals("FrontLineManagerUK") || Constants.currentUserRole.equals("")
                || Constants.currentUserRole.equals("ConsentL2") || Constants.currentUserRole.equals("CBL1")
                || Constants.currentUserRole.equals("CBL2")) {
            Element.click(AllCasesPage.imgButtonLinkCustomerToCase, "Link Customer To Case");
            Element.enterText(CustomersPage.inputCustomerId, "Customer ID", customerId);
            Element.click(CustomersPage.buttonSearch, "Search");
            String text = Element.getText(CustomersPage.tableCellSelectCustomer);
            Element.click(CustomersPage.tableCellSelectCustomer, "Customer Name");
            if (Constants.mainSubject.equals("")) {
                if (text.contains("Select")) {
                    Constants.mainSubject = text.split(":")[1].trim();
                } else {
                    Constants.mainSubject = text.trim();
                }
            }
            Element.verifyTextContains(AllCasesPage.labelSuccessMessage, "Success Message", successMessage);
        } else {
            if (!Element.isDisplayed(AllCasesPage.imgButtonLinkCustomerToCase)) {
                Allure.step("link icon is not shown");
            } else {
                fail("link icon is shown");
            }
        }
    }

    @Then("^Link customer to case other user$")
    public void linkCustomerToCaseOtherUser() throws InterruptedException {
        Element.verifyText(AllCasesPage.linkAssembleAndCaseInfo, "Assemble and View Case Information",
                "Assemble and View Case Information");
        Element.click(AllCasesPage.imgButtonSubjectsDropdown, "Subjects");
        Element.click(AllCasesPage.listDropdownCustomers, "Customers");
        {
            if (!Element.isDisplayed(AllCasesPage.imgButtonLinkCustomerToCase)) {
                Allure.step("link icon is not shown");
            } else {
                fail("link icon is shown");
            }
        }
    }

    @Then("^Unlink customer from case$")
    public void unLinkCustomerFromCase() throws InterruptedException {
        Element.verifyText(AllCasesPage.linkAssembleAndCaseInfo, "Assemble and View Case Information",
                "Assemble and View Case Information");
        Element.click(AllCasesPage.imgButtonSubjectsDropdown, "Subjects");
        if (Element.isDisplayed(AllAlertsPage.tableRowRecordNotFound)) {
            linkCustomerToCase("CUST-CT-10101001", "CFG-20009 - Workflow action completed.");
        }
        List<WebElement> customerList = Element.getListOfAllElements(AllAlertsPage.tableCellCustomerId);
        for (int i = 0; i < customerList.size(); i++) {
            List<WebElement> customerLists = Element.getListOfAllElements(AllCasesPage.tableCellCustomerUnlink);
            Element.javaScriptClickWebElement(customerLists.get(0), "Unlink customer from the case");
            Element.waitFor(6000);
        }
        if (Element.isDisplayed(AllAlertsPage.tableRowRecordNotFound)) {
            Allure.step("All  customer unlinked from the case");
        } else {
            fail("All  customer not unlinked from the case");
        }
    }

    @Then("^Link employee to case \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void linkEmployeeToCase(String employeeId, String successMessage) throws InterruptedException {
        Element.verifyText(AllCasesPage.linkAssembleAndCaseInfo, "Assemble and View Case Information",
                "Assemble and View Case Information");
        Element.javaScriptClick(AllCasesPage.imgButtonSubjectsDropdown, "Subjects");
        Element.click(AllCasesPage.listDropdownEmployees, "Employees");
        if (Constants.currentUserRole.equals("InvestigatorL1UK") || Constants.currentUserRole.equals("InvestigatorL2UK")
                || Constants.currentUserRole.equals("SupervisorUK")
                || Constants.currentUserRole.equals("FrontLineManagerUK") || Constants.currentUserRole.equals("")) {
            Element.click(AllCasesPage.imgButtonLinkEmployeesToCase, "Employees");
            Element.click(EmployeesPage.buttonClear, "Clear");
            Element.enterText(EmployeesPage.inputEmployeeId, "Employee ID", employeeId);
            Element.click(EmployeesPage.buttonSearch, "Search");
            Element.click(EmployeesPage.tableSelectEmployee, "Employee Name");
            Element.verifyTextContains(AllCasesPage.labelSuccessMessage, "Suucess Message", successMessage);
        } else {
            if (!Element.isDisplayed(AllCasesPage.imgButtonLinkEmployeesToCase)) {
                Allure.step("Link icon is disabled/not shown");
            } else {
                fail("Link icon is shown");
            }
        }
    }

    @Then("^Link employee to case other user$")
    public void linkEmployeeToCaseOtherUser() throws InterruptedException {
        {
            if (!Element.isDisplayed(AllCasesPage.imgButtonLinkEmployeesToCase)) {
                Allure.step("Link icon is disabled/not shown");
            } else {
                fail("Link icon is shown");
            }
        }
    }

    @Then("^UnLink employee from case$")
    public void unLinkEmployeeFromCase() throws InterruptedException {
        Element.verifyText(AllCasesPage.linkAssembleAndCaseInfo, "Assemble and View Case Information",
                "Assemble and View Case Information");
        Element.javaScriptClick(AllCasesPage.imgButtonSubjectsDropdown, "Subjects");
        Element.click(AllCasesPage.listDropdownEmployees, "Employees");
        Element.waitForProcessingPopup();
        if (Constants.currentUserRole.equals("InvestigatorL1UK") || Constants.currentUserRole.equals("InvestigatorL2UK")
                || Constants.currentUserRole.equals("SupervisorUK")
                || Constants.currentUserRole.equals("FrontLineManagerUK") || Constants.currentUserRole.equals("")) {
            List<WebElement> customerList = Element.getListOfAllElements(AllAlertsPage.tableCellEmployeeId);
            for (int i = 0; i < customerList.size(); i++) {
                List<WebElement> customerLists = Element.getListOfAllElements(AllCasesPage.tableCellEmployeeUnlink);
                Element.javaScriptClickWebElement(customerLists.get(0), "Unlink employee from the case");
                Element.waitFor(6000);
            }
            if (Element.isDisplayed(AllAlertsPage.tableRowRecordNotFound)) {
                Allure.step("All  employee unlinked from the case");
            } else {
                fail("All  employee not unlinked from the case");
            }
        } else {
            if (Element.isDisplayed(AllCasesPage.tableCellEmployeeUnlinkDisabled)) {
                Allure.step("UnLink icon is disabled/not shown");
            } else {
                fail("UnLink icon is not disabled");
            }
        }
    }

    @Then("^UnLink employee from case other user$")
    public void unLinkEmployeeFromCaseOtherUser() throws InterruptedException {
        Element.verifyText(AllCasesPage.linkAssembleAndCaseInfo, "Assemble and View Case Information",
                "Assemble and View Case Information");
        Element.javaScriptClick(AllCasesPage.imgButtonSubjectsDropdown, "Subjects");
        Element.javaScriptClick(AllCasesPage.listDropdownEmployees, "Employees");
        Element.waitForProcessingPopup();
        {
            if (!Element.isDisplayed(AllCasesPage.tableCellEmployeeUnlinkDisabled)) {
                Allure.step("UnLink icon is disabled/not shown");
            } else {
                fail("UnLink icon is not disabled");
            }
        }
    }

    @Then("^Add associated party to case \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void addAssociatedPartyToCase(String associatedPartyFirstName, String associatedPartyLastName)
            throws InterruptedException {
        if (Constants.currentUserRole.equals("InvestigatorL1UK") || Constants.currentUserRole.equals("InvestigatorL2UK")
                || Constants.currentUserRole.equals("SupervisorUK")
                || Constants.currentUserRole.equals("FrontLineManagerUK") || Constants.currentUserRole.equals("")) {
            Element.verifyText(AllCasesPage.linkAssembleAndCaseInfo, "Assemble and View Case Information",
                    "Assemble and View Case Information");
            Element.javaScriptClick(AllCasesPage.imgButtonSubjectsDropdown, "Subjects");
            Element.click(AllCasesPage.listDropdownAssociatedParties, "Other Associated Parties");
            WebElement we = AssociatedPartiesPage.buttonCreateNewAssociatedParty1;
            String mouseOverScript = "if(document.createEvent){var evObj = document.createEvent('MouseEvents');evObj.initEvent('mouseover',true, false); arguments[0].dispatchEvent(evObj);} else if(document.createEventObject) { arguments[0].fireEvent('onmouseover');}";
            ((JavascriptExecutor) driver).executeScript(mouseOverScript, we);
            WebElement we1 = AssociatedPartiesPage.optionPersonalAssociatedParty2;
            ((JavascriptExecutor) driver).executeScript(mouseOverScript, we1);
            ((JavascriptExecutor) driver).executeScript("arguments[0].click();", we1);
            AssociatedPartiesComponents a = new AssociatedPartiesComponents();
            a.createPersonalAssociatedParty("Mr", "Yosuva", "", "Arulanthu", "", "Male", "Other", "SW Developer",
                    "India", "United Kingdom", "", "07/03/1993");
            if (!associatedPartyFirstName.equals("")) {
                Constants.associatedPartyName = associatedPartyFirstName + " " + associatedPartyLastName;
            }
            Element.enterText(AllAlertsPage.inputAssociatedPartyNameFilterBox, "Associated Party Name",
                    Constants.associatedPartyName);
            while (Element.isDisplayed(AllAlertsPage.popupProcessing)) {
                Element.waitFor(1000);
            }
            Element.verifyText(AllCasesPage.tableCellAssociatedPartyName, "Name", Constants.associatedPartyName);
        } else {
            if (!Element.isDisplayed(AssociatedPartiesPage.buttonCreateNewAssociatedParty)) {
                Allure.step("Add Associated party button is not shown or disabled");
            } else {
                fail("Add Associated party button is shown or enabled");
            }
        }
    }

    @Then("^Add associated party to case other user$")
    public void addAssociatedPartyToCaseOtherUser() throws InterruptedException {
        {
            if (!Element.isDisplayed(AssociatedPartiesPage.buttonCreateNewAssociatedParty)) {
                Allure.step("Add Associated party button is not shown or disabled");
            } else {
                fail("Add Associated party button is shown or enabled");
            }
        }
    }

    @When("^Link associated party to case \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void linkAssociatedPartyToCase(String associatedPartyFirstName, String associatedPartyLastName,
                                          String successMessage) throws InterruptedException, IOException, ParseException, Throwable {
        Element.verifyText(AllCasesPage.linkAssembleAndCaseInfo, "Assemble and View Case Information",
                "Assemble and View Case Information");
        Element.javaScriptClick(AllCasesPage.imgButtonSubjectsDropdown, "Subjects");
        Element.click(AllCasesPage.listDropdownAssociatedParties, "Other Associated Parties");
        Element.click(AllCasesPage.imgButtonLinkAssociatedPartyToCase, "Link Associated Party");
        Element.click(AssociatedPartiesPage.buttonClear, "Clear");
        if (!associatedPartyFirstName.equals("") && !associatedPartyLastName.equals("")) {
            String associatedPartyName = associatedPartyFirstName + " " + associatedPartyLastName;
            Element.enterText(AssociatedPartiesPage.inputAssociatedPartyName, "Associated Party Name",
                    associatedPartyName);
        } else {
            Constants.apDetails = true;
            JsonHandling.readJson();
            String associatedPartyName = Constants.getAssociatedPartyFirstName() + " "
                    + Constants.getAssociatedPartyLastName();
            Element.enterText(AssociatedPartiesPage.inputAssociatedPartyName, "Associated Party Name",
                    associatedPartyName);
        }
        Element.click(AssociatedPartiesPage.buttonSearch, "Search");
        Element.click(AssociatedPartiesPage.tableCellName, "Associated_PartyName");
        Element.verifyText(AllCasesPage.labelSuccessMessage, "Success Message", successMessage);
    }

    @When("^Link associated party to case \"([^\"]*)\",\"([^\"]*)\"$")
    public void linkAssociatedPartyToCase(String associatedPartyName, String associatedPartyType) throws Throwable {
        Element.javaScriptClick(AllCasesPage.imgButtonSubjectsDropdown, "Subjects");
        Element.click(AllCasesPage.listDropdownAssociatedParties, "Other Associated Parties");
        Element.click(AllCasesPage.imgButtonLinkAssociatedPartyToCase, "Link Associated Party");
        Element.click(AssociatedPartiesPage.buttonClear, "Clear");
        Element.enterText(AssociatedPartiesPage.inputAssociatedPartyName, "Associated Party Name",
                associatedPartyName);
        visibilityOfElement(AssociatedPartiesPage.plusButtonSupplementaryAttributes);
        Element.click(AssociatedPartiesPage.plusButtonSupplementaryAttributes, "Supplementary Attributes Plus");
        Element.select(AssociatedPartiesPage.dropdownAssociatedPartyType, "Associated Party Type",
                associatedPartyType);
        Element.click(AssociatedPartiesPage.buttonSearch, "Search");
        String text = Element.getText(AssociatedPartiesPage.tableCellName);
        if (Constants.mainSubject.equals("")) {
            if (text.contains("Select")) {
                Constants.mainSubject = text.split(":")[1].trim();
            } else {
                Constants.mainSubject = text.trim();
            }
        }
        Element.click(AssociatedPartiesPage.tableCellName, "Associated_PartyName");
    }

    @Then("^Unlink associated party from case$")
    public void unlinkAssociatedPartyFromCase() throws InterruptedException, IOException, ParseException, Throwable {
        Element.verifyText(AllCasesPage.linkAssembleAndCaseInfo, "Assemble and View Case Information",
                "Assemble and View Case Information");
        Element.click(AllCasesPage.imgButtonSubjectsDropdown, "Subjects");
        Element.click(AllCasesPage.listDropdownAssociatedParties, "Other Associated Parties");
        Element.waitForProcessingPopup();
        if (!Element.isDisplayed(AllAlertsPage.tableCellAssociatedPartyName)) {
            linkAssociatedPartyToCase("TestAuto", "AP4", "CFG-20009 - Workflow action completed.");
        }
        List<WebElement> customerList = Element.getListOfAllElements(AllAlertsPage.tableCellAssociatedPartyName);
        for (int i = 0; i < customerList.size(); i++) {
            List<WebElement> customerLists = Element
                    .getListOfAllElements(AllCasesPage.tableCellAssociatedPartyUnlink);
            Element.waitFor(5000);
            Element.javaScriptClickWebElement(customerLists.get(0), "Unlink Associated Party from Case");
            Element.waitFor(11000);
        }
        Element.waitForProcessingPopup();
        if (Element.isDisplayed(AllAlertsPage.tableRowRecordNotFound)) {
            Allure.step("All  Associated Party unlinked from the case");
        } else {
            fail("All  Associated Party not unlinked from the case");
        }
    }

    @Then("^Link accounts to case \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void linkAccountsToCase(String accountNumber, String successMessage) throws InterruptedException {
        Element.javaScriptClick(AllCasesPage.imgButtonEntitiesDropdown, "Entities");
        Element.click(AllCasesPage.listDropdownAccounts, "Accounts form Entities list");
        Element.verifyText(AllCasesPage.linkAssembleAndCaseInfo, "Assemble and View Case Information",
                "Assemble and View Case Information");
        if (Constants.currentUserRole.equals("InvestigatorL1UK") || Constants.currentUserRole.equals("InvestigatorL2UK")
                || Constants.currentUserRole.equals("SupervisorUK")
                || Constants.currentUserRole.equals("FrontLineManagerUK") || Constants.currentUserRole.equals("")) {
            Element.click(AllCasesPage.imgButtonLinkAccountToCase, "Link Account to the case");
            Element.enterText(AccountsPage.inputAccountNumber, "Account Number", accountNumber);
            Element.click(AccountsPage.buttonSearch, "Search");
            Element.click(AccountsPage.tableCellAccountId, "Account Number");
            Element.verifyText(AllCasesPage.labelSuccessMessage, "Success Message", successMessage);
        } else {
            if (!Element.isDisplayed(AllCasesPage.imgButtonLinkAccountToCase)) {
                Allure.step("Link icon is not shown");
            } else {
                fail("Link icon is shown");
            }
        }
        String text = Element.getText(By.xpath("//td[@class=' CUSTOMER_NAME']//a"));
        if (Constants.mainSubject.equals("")) {
            if (text.contains("Select")) {
                Constants.mainSubject = text.split(":")[1];
            } else {
                Constants.mainSubject = text;
            }
        }
    }

    @Then("^Link accounts to case other user$")
    public void linkAccountsToCaseOtherUser() throws InterruptedException {
        Element.click(AllCasesPage.imgButtonEntitiesDropdown, "Entities");
        Element.click(AllCasesPage.listDropdownAccounts, "Accounts form Entities list");
        Element.verifyText(AllCasesPage.linkAssembleAndCaseInfo, "Assemble and View Case Information",
                "Assemble and View Case Information");
        {
            if (!Element.isDisplayed(AllCasesPage.imgButtonLinkAccountToCase)) {
                Allure.step("Link icon is not shown");
            } else {
                fail("Link icon is shown");
            }
        }
    }

    @Then("^Change relationship type of customer$")
    public void changeRelationshipTypeOfCustomer() throws InterruptedException {
        Element.javaScriptClick(AllCasesPage.imgButtonSubjectsDropdown, "Subject Tab");
        Element.click(AllCasesPage.tableCellLinkedAs, "Linked As Column bubble");
        if (Constants.currentUserRole.equals("InvestigatorL1UK") || Constants.currentUserRole.equals("InvestigatorL2UK")
                || Constants.currentUserRole.equals("SupervisorUK")
                || Constants.currentUserRole.equals("FrontLineManagerUK") || Constants.currentUserRole.equals("")) {
            Element.select(AllCasesPage.dropdownLinkedAs, "Linked As", "Main Subject");
            Element.click(AllCasesPage.buttonLinkedAsSaveButton, "Save");
            String status = Element.getText(AllCasesPage.tableCellLinkedAsValue);
            if (status.equals("Main Subject")) {
                Allure.step("Status value matches with the expected value Witness");
            } else {
                fail("Status value is not same as  expected value Witness");
            }
        } else {
            if (!Element.isDisplayed(AllCasesPage.buttonLinkedAsSaveButton)) {
                Allure.step("Save button is not shown or disabled");
            } else {
                fail("Save button is shown or enabled");
            }
        }
    }

    @Then("^Change relationship type of customer other user$")
    public void changeRelationshipTypeOfCustomerOtherUser() throws InterruptedException {
        Element.click(AllCasesPage.imgButtonSubjectsDropdown, "Subject Tab");
        Element.click(AllCasesPage.listDropdownCustomers, "Customers");
        Element.click(AllCasesPage.tableCellLinkedAs, "Linked As Column bubble");
        {
            if (!Element.isDisplayed(AllCasesPage.buttonLinkedAsSaveButton)) {
                Allure.step("Save button is not shown or disabled");
            } else {
                fail("Save button is shown or enabled");
            }
        }
    }

    @Then("^Change relationship type of associated party$")
    public void changeRelationshipTypeOfAssociatedParty() throws InterruptedException {
        Element.click(AllCasesPage.imgButtonSubjectsDropdown, "Subjects");
        Element.click(AllCasesPage.listDropdownAssociatedParties, "Other Associated Parties");
        Element.click(AllCasesPage.tableCellLinkedAs, "Linked As Column bubble");
        if (Constants.currentUserRole.equals("InvestigatorL1UK") || Constants.currentUserRole.equals("InvestigatorL2UK")
                || Constants.currentUserRole.equals("SupervisorUK")
                || Constants.currentUserRole.equals("FrontLineManagerUK") || Constants.currentUserRole.equals("")) {
            Element.select(AllCasesPage.dropdownLinkedAs, "Linked As", "Main Subject");
            Element.click(AllCasesPage.buttonLinkedAsSaveButton, "Save");
            String status = Element.getText(AllCasesPage.tableCellLinkedAsValue);
            if (status.contains("Main Subject")) {
                Allure.step("Status value matches with the expected value Witness");
            } else {
                fail("Status value is not same as  expected value Witness");
            }
        } else {
            if (Element.isDisplayed(AllCasesPage.buttonLinkedAsSaveButtonDisabled)) {
                Allure.step("Save button is not shown or disabled");
            } else {
                fail("Save button is shown or enabled");
            }
        }
    }

    @Then("^Change relationship type of associated party other user$")
    public void changeRelationshipTypeOfAssociatedPartyOtherUser() throws InterruptedException {
        Element.click(AllCasesPage.imgButtonSubjectsDropdown, "Subjects");
        Element.click(AllCasesPage.listDropdownAssociatedParties, "Other Associated Parties");
        Element.click(AllCasesPage.tableCellLinkedAs, "Linked As Column bubble");
        {
            if (!Element.isDisplayed(AllCasesPage.buttonLinkedAsSaveButtonDisabled)) {
                Allure.step("Save button is not shown or disabled");
            } else {
                fail("Save button is shown or enabled");
            }
        }
    }

    @Then("^Change relationship type of employee$")
    public void changeRelationshipTypeOfEmployee() throws InterruptedException {
        Element.javaScriptClick(AllCasesPage.imgButtonSubjectsDropdown, "Subjects");
        Element.click(AllCasesPage.listDropdownEmployees, "Employees");
        Element.click(AllCasesPage.tableCellLinkedAs, "Linked As Column bubble");
        if (Constants.currentUserRole.equals("InvestigatorL1UK") || Constants.currentUserRole.equals("InvestigatorL2UK")
                || Constants.currentUserRole.equals("SupervisorUK")
                || Constants.currentUserRole.equals("FrontLineManagerUK") || Constants.currentUserRole.equals("")) {
            Element.select(AllCasesPage.dropdownLinkedAs, "Linked As", "Main Subject");
            Element.click(AllCasesPage.buttonLinkedAsSaveButton, "Save");
            String status = Element.getText(AllCasesPage.tableCellLinkedAsValue);
            if (status.equals("Main Subject")) {
                Allure.step("Status value matches with the expected value Witness");
            } else {
                fail("Status value is not same as  expected value Witness");
            }
        } else {
            if (!Element.isDisplayed(AllCasesPage.buttonLinkedAsSaveButton)) {
                Allure.step("Save button is not shown or disabled");
            } else {
                fail("Save button is shown or enabled");
            }
        }

    }

    @Then("^Change relationship type of employee other user$")
    public void changeRelationshipTypeOfEmployeeOtherUser() throws InterruptedException {
        Element.click(AllCasesPage.imgButtonSubjectsDropdown, "Subjects");
        Element.click(AllCasesPage.listDropdownEmployees, "Employees");
        Element.click(AllCasesPage.tableCellLinkedAs, "Linked As Column bubble");
        {
            if (!Element.isDisplayed(AllCasesPage.buttonLinkedAsSaveButton)) {
                Allure.step("Save button is not shown or disabled");
            } else {
                fail("Save button is shown or enabled");
            }
        }
    }

    @Then("^Unlink accounts from case$")
    public void unlinkAccountsFromCase() throws InterruptedException {
        Element.verifyText(AllCasesPage.linkAssembleAndCaseInfo, "Assemble and View Case Information",
                "Assemble and View Case Information");
        Element.javaScriptClick(AllCasesPage.imgButtonEntitiesDropdown, "Entities");
        Element.click(AllCasesPage.listDropdownAccounts, "Accounts");

        if (Element.isDisplayed(AllAlertsPage.tableRowRecordNotFound)) {
            linkAccountsToCase("ACC-AT-10101005", "CFG-20009 - Workflow action completed.");
        }
        List<WebElement> customerList = Element.getListOfAllElements(AllCasesPage.tableCellAccountUnlink);
        for (int i = 0; i < customerList.size(); i++) {
            Element.javaScriptClickWebElement(driver.findElement(By.xpath("//img[@alt='Unlink Account from Case']")),
                    "Unlink account from the case");
            Element.waitFor(6000);
        }
        if (Element.isDisplayed(AllAlertsPage.tableRowRecordNotFound)) {
            Allure.step("All  accounts unlinked from the case");
        } else {
            fail("All  accounts not unlinked from the case");
        }
    }

    @When("^Link transactions to case \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void linkTransactionsToCase(String transactionId, String successMessage) {
        Element.javaScriptClick(AllCasesPage.imgButtonEntitiesDropdown, "Entities");
        Element.click(AllCasesPage.listDropdownTransactions, "Transactions form Entities list");
        Element.verifyText(AllCasesPage.linkAssembleAndCaseInfo, "Assemble and View Case Information",
                "Assemble and View Case Information");
        Element.click(AllCasesPage.imgButtonLinkTransactionToCase, "Link Transaction to the case");
        if (Element.isDisplayed(TransactionsPage.viewCbTransactionsDropdown)) {
            Element.click(TransactionsPage.viewCbTransactionsDropdown, "TransactionID Dropdown");
            Element.waitFor(1000);
            Element.click(TransactionsPage.selectTxn, "TransactionID");
        }
        if (Element.isDisplayed(TransactionsPage.transactionsDropdown)) {
            Element.click(TransactionsPage.transactionsDropdown, "Transaction ID Dropdown");
            Element.waitFor(1000);
            Element.click(TransactionsPage.selectTxn, "TransactionID");
        }
        Element.click(TransactionsPage.buttonClear, "Clear");
        Element.enterText(TransactionsPage.inputTransactionId, "Transaction ID", transactionId);
        Element.click(TransactionsPage.buttonSearch, "Search");
        Element.javaScriptClick(TransactionsPage.checkboxTransaction, "Select Transaction");
        Element.click(TransactionsPage.imgButtonLinkToCurrentCase, "Link to current case");
        Element.verifyText(AllCasesPage.labelSuccessMessage, "Success Message", successMessage);
    }

    @Then("^Unlink transaction from case \"([^\\\"]*)\"$")
    public void unlinkTransactionFromCase(String transactionId) throws InterruptedException {
        Element.verifyText(AllCasesPage.linkAssembleAndCaseInfo, "Assemble and View Case Information",
                "Assemble and View Case Information");
        Element.click(AllCasesPage.imgButtonEntitiesDropdown, "Entities");
        Element.click(AllCasesPage.listDropdownTransactions, "Transactions form Entities list");
        Element.enterText(AllAlertsPage.inputTransactionFilterBox, "Transaction ID", transactionId);
        Element.waitFor(4000);
        Element.verifyText(TransactionsPage.tableCellTransactionId, "Transaction ID", transactionId);
        Element.click(AllAlertsPage.imgButtonUnlink, "Unlink");
        if (!Element.isDisplayed(TransactionsPage.tableCellTransactionId)) {
            Allure.step("Transaction " + transactionId + "successfully unlinked from the case");
        } else {
            fail("Transaction " + transactionId + "not successfully unlinked from the case");
        }
    }

    @When("^Verify linked transaction from case$")
    public void verifyLinkedTransactionFromCase() {
        Element.verifyText(AllCasesPage.linkAssembleAndCaseInfo, "Assemble and View Case Information",
                "Assemble and View Case Information");
        Element.click(AllCasesPage.imgButtonEntitiesDropdown, "Entities");
        Element.click(AllCasesPage.listDropdownTransactions, "Transactions form Entities list");
        String[] transactions = Constants.transactions.split("\\|");
        for (int i = 0; i < transactions.length; i++) {
            Element.enterText(AllAlertsPage.inputTransactionFilterBox, "Transaction ID", transactions[i]);
            Element.waitFor(4000);
            Element.verifyText(TransactionsPage.tableCellTransactionId, "Transaction ID", transactions[i]);
        }
    }

    @When("^Add document to case$")
    public void addDocumentToCase() throws InterruptedException {
        String status = Element.getText(AllCasesPage.labelKeyActionCaseStatus).split(":")[0];
        if (status.contains("Closed")) {
            reopenCase("Additional Information Received From Business", "CFG-20009 - Workflow action completed.");
            CreateCasePageComponents.navigateToContentAttachedFiles();
        }
        Element.click(AllAlertsPage.imgButtonContentDropdown, "Contents");
        Element.click(AllAlertsPage.linkAttachedFiles, "Attached Files");
        attachFile("CFG-20009 - Workflow action completed.");
    }

    @Then("^Attach file \"([^\\\"]*)\"$")
    public void attachFile(String successMessage) throws InterruptedException {
        if (Constants.currentUserRole.equals("InvestigatorL1UK") || Constants.currentUserRole.equals("InvestigatorL2UK")
                || Constants.currentUserRole.equals("SupervisorUK")
                || Constants.currentUserRole.equals("FrontLineManagerUK")
                || Constants.currentUserRole.equals("TeamManagerUK") || Constants.currentUserRole.equals("")
                || Constants.currentUserRole.equals("ConsentTL") || Constants.currentUserRole.equals("ConsentL2")) {
            File file = new File("./Test.txt");
            String filename = "Test File" + System.currentTimeMillis();
            Element.click(AllCasesPage.imgButtonAttachFiles, "Attach File image");
            Element.enterText(AllCasesPage.inputDocumentUrl, "Document URL", file.getAbsolutePath());
            Element.enterText(AllCasesPage.textAreaAttachFileComment, "Comment",
                    "Test file for testing add document feature");
            Element.click(AllCasesPage.buttonSave, "Save");
            Element.verifyText(AllCasesPage.labelSuccessMessage, "Suucess Message", successMessage);
            Element.verifyText(AllCasesPage.linkDocumentName, "Document Name", "Test.txt");
        } else {
            if (!Element.isDisplayed(AllCasesPage.imgButtonAttachFiles)) {
                Allure.step("Attach file icon not shown to the user");
            } else {
                fail("Attach file icon  shown to the user");
            }
        }
    }

    @When("^Remove document from case$")
    public void removeDocumentFromCase() throws InterruptedException {
        if (Constants.currentUserRole.equals("SupervisorUK") || Constants.currentUserRole.equals("FrontLineManagerUK")
                || Constants.currentUserRole.equals("")) {
            if (Element.isDisplayed(AllCasesPage.tableCellAttachedFileDate) == false) {
                addDocumentToCase();
            }
        }
        removeAttachment();
    }

    @Then("^Remove attachment$")
    public void removeAttachment() throws InterruptedException {
        if (Constants.currentUserRole.equals("InvestigatorL1UK") || Constants.currentUserRole.equals("InvestigatorL2UK")
                || Constants.currentUserRole.equals("SupervisorUK") || Constants.currentUserRole.equals("")) {
            if (Element.isDisplayed(AllCasesPage.imgButtonDelete1)) {
                fail("Delete icon displayed");
            } else {
                Allure.step("Delete icon not displayed");
            }
            Constants.currentUserRole = "";
            return;
        } else {
            String date = Element.getText(AllCasesPage.tableCellAttachedFileDate);
            String fileName = Element.getText(AllCasesPage.tableCellAttachedFileName);
            boolean attachmentnotfound = false;
            Element.click(AllCasesPage.imgButtonDelete1, "Delete");
            if (Element.isDisplayed(AllCasesPage.tableCellAttachedFileDate) == false) {
                Allure.step("Document " + fileName + "successfully deleted from the list");
            } else {
                List<WebElement> attachedfilesnewcount = Element
                        .getListOfAllElements(AllCasesPage.tableCellAttachedFileDate);
                for (int i = 0; i < attachedfilesnewcount.size(); i++) {
                    if (!date.equals(attachedfilesnewcount.get(i).getText())) {
                        attachmentnotfound = true;
                    } else {
                        fail("Document " + fileName + " not deleted from the list");
                        break;
                    }
                }
            }
            if (attachmentnotfound) {
                Allure.step("successfully deleted from the list");
            }
        }

    }

    @When("^Add task to case$")
    public void addTaskToCase() throws InterruptedException {
        Element.click(AllCasesPage.imgButtonTasks, "Tasks");
        addTask("CFG-20009 - Workflow action completed.");
    }

    @Then("^Add task \"([^\\\"]*)\"$")
    public static void addTask(String successMessage) throws InterruptedException {
        if (Constants.currentUserRole.equals("InvestigatorL1UK") || Constants.currentUserRole.equals("InvestigatorL2UK")
                || Constants.currentUserRole.equals("SupervisorUK")
                || Constants.currentUserRole.equals("FrontLineManagerUK")) {
            Element.click(AllCasesPage.imgButtonNewTask, "New Task");
            String description = "Complete this case by EOD" + System.currentTimeMillis();
            Element.enterText(TaskPage.textAreaDescription, "Description", description);
            Element.enterText(TaskPage.inputDueDate, "Due Date", Get.getFutureDate());
            Element.click(TaskPage.buttonSave, "Save");
            Element.verifyText(AllCasesPage.labelSuccessMessage, "Work Flow Action Completed Text", successMessage);
            if (!Element.isDisplayed(By.xpath("//img[@alt='Descending']"))) {
                Element.click(By.xpath("//a[text()='Due Date']"), "Click Date Filter");
                if (!Element.isDisplayed(By.xpath("//img[@alt='Descending']"))) {
                    Element.click(By.xpath("//a[text()='Due Date']"), "Click Date Filter");
                }
            }
            List<WebElement> tasks = Element.getListOfAllElements(TaskPage.tableCellDescription);
            boolean found = false;
            String actualDescription = null;
            for (int i = 0; i < tasks.size(); i++) {
                actualDescription = tasks.get(i).getText();
                if (actualDescription.equals(description)) {
                    found = true;
                    break;
                }
            }
            if (found) {
                Allure.step("Task added successfully");
            } else {
                fail("Task not added successfully.");
            }
        } else {
            if (!Element.isDisplayed(AllCasesPage.imgButtonNewTask)) {
                Allure.step("Add Task button is not shown");
            } else {
                fail("Add Task button is shown");
            }
        }
    }

    @Then("^Create task \"([^\\\"]*)\"$")
    public String createTask(String successMessage) {
        Element.click(AllCasesPage.imgButtonNewTask, "Task");
        String description = "Complete this case by EOD" + System.currentTimeMillis();
        Element.enterText(TaskPage.textAreaDescription, "Description", description);
        Element.enterText(TaskPage.inputDueDate, "Due Date", Get.getFutureDate());
        Element.click(TaskPage.buttonSave, "Save");
        Element.verifyText(AllCasesPage.labelSuccessMessage, "Work Flow Action Completed Text", successMessage);
        if (HomePageComponents.MethodName.equals("MyTask")) {
            Element.enterText(TaskPage.inputTaskFor, "Task For Date field", Get.getFutureDate());
            Element.click(TaskPage.buttonShowSelectedDay, "Show Selected Day");
        }
        List<WebElement> tasks = Element.getListOfAllElements(TaskPage.tableCellDescription);
        boolean found = false;
        String actualDescription = null;
        for (int i = 0; i < tasks.size(); i++) {
            actualDescription = tasks.get(i).getText();
            if (actualDescription.equals(description)) {
                found = true;
                break;
            }
        }
        if (found) {
            Allure.step("Task added successfully");
        } else {
            fail("Task not added successfully.");
        }
        return description;
    }

    @Then("^Create task and delegate \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void createTaskAndDelegate(String name, String successMessage) throws InterruptedException {
        if (Constants.currentUserRole.equals("SupervisorUK")
                || Constants.currentUserRole.equals("FrontLineManagerUK")) {
            Element.click(AllCasesPage.imgButtonNewTask, "Task");
            String description = "Complete this case by EOD" + System.currentTimeMillis();
            Element.enterText(TaskPage.textAreaDescription, "Description", description);
            Element.enterText(TaskPage.inputDueDate, "Due Date", Get.getFutureDate());
            Element.click(TaskPage.buttonSave, "Save");
            Element.enterText(AllAlertsPage.inputUserName, "User Name", name);
            Element.click(AllAlertsPage.buttonSearch, "Search");
            Element.click(AllAlertsPage.linkUserNameSearchResult, "User name:" + name);
            Element.verifyText(AllCasesPage.labelSuccessMessage, "Work Flow Action Completed Text", successMessage);
            Element.enterText(TaskPage.inputTaskFor, "Task For Date field", Get.getFutureDate());
            Element.click(TaskPage.buttonShowSelectedDay, "Show Selected Day");
            List<WebElement> tasks = Element.getListOfAllElements(TaskPage.tableCellDescription);
            boolean found = false;
            String actualDescription = null;
            for (int i = 0; i < tasks.size(); i++) {
                actualDescription = tasks.get(i).getText();
                if (actualDescription.equals(description)) {
                    found = true;
                    break;
                }
            }
            if (found) {
                Allure.step("Task added successfully");
            } else {
                fail("Task not added successfully.");
            }
        } else {
            if (!Element.isDisplayed(AllCasesPage.imgButtonNewTask)) {
                Allure.step("New Task Icon not shown to the user");
            } else {
                fail("New Task Icon  shown to the user");
            }
        }
    }

    @Then("^Mark task as done \"([^\\\"]*)\"$")
    public void markTaskAsDone(String successMessage) {
        Element.click(TaskPage.tableCellDescription, "Task Name/Description");
        Element.select(TaskPage.dropdownStatus, "Task Status", "Done");
        Element.click(TaskPage.buttonSave, "Save");
        Element.verifyText(AllCasesPage.labelSuccessMessage, "Work Flow Action Completed Text", successMessage);
        String status = Element.getSelectedDropdownValue(TaskPage.dropdownStatus);
        if (status.equals("Done")) {
            Allure.step("Task Marked As Done");
        } else {
            fail("Task not Marked As Done");
        }
    }

    @Then("^Mark task as to do \"([^\\\"]*)\"$")
    public void markTaskAsToDo(String successMessage) {
        Element.click(TaskPage.tableCellDescription, "Task Name/Description");
        Element.select(TaskPage.dropdownStatus, "Task Status", "To Do");
        Element.click(TaskPage.buttonSave, "Save");
        Element.verifyText(AllCasesPage.labelSuccessMessage, "Work Flow Action Completed Text", successMessage);
        String status = Element.getSelectedDropdownValue(TaskPage.dropdownStatus);
        if (status.equals("To Do")) {
            Allure.step("Task Marked As To Do");
        } else {
            fail("Task not Marked As To Do");
        }
    }

    @Then("^Update task \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void updateTask(String name, String successMessage) {
        String description = null;
        String date = null;
        List<WebElement> tasks = Element.getListOfAllElements(TaskPage.tableCellDescription);
        List<WebElement> username = Element.getListOfAllElements(TaskPage.tableCellSource);
        for (int i = 0; i < tasks.size(); i++) {
            String taskUserName = username.get(i).getText();
            description = "Complete this case by tomorrow EOD" + System.currentTimeMillis();
            date = Get.getFutureDate();
            if (taskUserName.equals(name)) {
                tasks.get(i).click();
                Allure.step("Task Description:  \"+description+\" clicked successfully");
                Element.enterText(TaskPage.textAreaDescription, "Description", description);
                Element.enterText(TaskPage.inputDueDate, "Due Date", date);
                Element.click(TaskPage.buttonSave, "Save");
                Element.verifyText(AllCasesPage.labelSuccessMessage, "Work Flow Action Completed Text",
                        successMessage);
                break;
            }
        }
        String updatedDesc = Element.getText(TaskPage.textAreaDescription);
        String updatedDate = Element.getTextByValue(TaskPage.inputDueDate);
        if (description.equals(updatedDesc) && date.equals(updatedDate)) {
            Allure.step("Task Updated successfully with description");
        } else {
            fail("Task not Updated successfully");
        }
    }

    @Then("^Delegate task \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void delegateTask(String name, String successMessage) throws InterruptedException {
        Constants.taskDescription = "";
        Constants.taskDescription = Element.getText(TaskPage.tableCellDescription);
        Element.click(TaskPage.tableCellDescription, "Task Name/Description " + Constants.taskDescription);
        if (Constants.currentUserRole.equals("SupervisorUK")
                || Constants.currentUserRole.equals("FrontLineManagerUK")) {
            Element.click(TaskPage.buttonDelegate, "Delegate To");
            Element.enterText(AllAlertsPage.inputUserName, "User Name", name);
            Element.click(AllAlertsPage.buttonSearch, "Search");
            Element.click(AllAlertsPage.linkUserNameSearchResult, "User name:" + name);
            Element.verifyText(AllCasesPage.labelSuccessMessage, "Work Flow Action Completed Text", successMessage);
        } else {
            if (!Element.isDisplayed(TaskPage.buttonDelegate)) {
                Allure.step("Delegate Task button not shown to the user");
            } else {
                fail("Delegate Task button  shown to the user");
            }
        }
    }

    @When("^Set reminder 15 mins \"([^\\\"]*)\"$")
    public void setReminder15mins(String successMessage) {
        Element.click(AllCasesPage.imgButtonNewTask, "New Task");
        Constants.notificationMessage = "";
        Constants.notificationMessage = "Testing Task Reminder" + System.currentTimeMillis();
        Element.enterText(TaskPage.textAreaDescription, "Desctiption", Constants.notificationMessage);
        Element.enterText(TaskPage.inputDueDate, "Due Date", Get.get15MinsReminderTime());
        Element.select(TaskPage.dropdownReminder, "Reminder", "15 minutes");
        Element.click(TaskPage.buttonSave, "Save");
        Element.verifyText(AllCasesPage.labelSuccessMessage, "Work Flow Action Completed Text", successMessage);
        Element.click(NotificationPage.imgButtonMyNotifications, "My Notifications ");
    }

    @Then("^Validate task sent$")
    public void validateTaskSent() {
        Element.enterText(TaskPage.inputTaskFor, "Task For Date", Get.getFutureDate());
        Element.click(TaskPage.buttonShowSelectedDay, "Show Selected Day");
        List<WebElement> tasks = Element.getListOfAllElements(TaskPage.tableCellDescription);
        boolean found = false;
        String actualDescription = null;
        for (int i = 0; i < tasks.size(); i++) {
            actualDescription = tasks.get(i).getText();
            if (actualDescription.equals(Constants.taskDescription)) {
                found = true;
                break;
            }
        }
        if (found) {
            Allure.step("Task Assigned successfully");
        } else {
            fail("Task not Assigned successfully.");
        }
    }

    @Then("^Delete task \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void deleteTask(String name, String successMessage) throws InterruptedException {
        String description = null;
        Element.waitFor(2000);
        List<WebElement> tasks = Element.getListOfAllElements(TaskPage.tableCellDescription);
        List<WebElement> username = Element.getListOfAllElements(TaskPage.tableCellSource);
        for (int i = 0; i < tasks.size(); i++) {
            String taskUserName = username.get(i).getText();
            description = tasks.get(i).getText();
            if (taskUserName.equals(name)) {
                tasks.get(i).click();
                Allure.step("Task Description:  \"+description+\" clicked successfully");
                Element.click(TaskPage.buttonDelete, "Delete");
                Element.verifyText(AllCasesPage.labelSuccessMessage, "Work Flow Action Completed Text",
                        successMessage);
                break;
            }
        }
        List<WebElement> task = Element.getListOfAllElements(TaskPage.tableCellDescription);
        boolean found = false;
        String actualDescription = null;
        if (!Element.isDisplayed(TaskPage.labelNoRow)) {
            for (int i = 0; i < task.size(); i++) {
                actualDescription = task.get(i).getText();
                if (actualDescription.equals(description)) {
                    found = true;
                    break;
                }
            }
        } else {
            Allure.step("Task Deleted successfully");
        }
        if (!found) {
            Allure.step("Task Deleted successfully.");
        } else {
            fail("Task not Deleted successfully.");
        }
    }

    @Then("^Link task to case$")
    public void linkTaskToCase() throws ParseException, InterruptedException {
        Element.click(AllCasesPage.imgButtonTasks, "Tasks");
        if (Constants.currentUserRole.equals("InvestigatorL1UK") || Constants.currentUserRole.equals("InvestigatorL2UK")
                || Constants.currentUserRole.equals("SupervisorUK")
                || Constants.currentUserRole.equals("FrontLineManagerUK") || Constants.currentUserRole.equals("")) {
            if (Element.isDisplayed(AllCasesPage.labelNoRowsFound)) {
                createTask("CFG-20009 - Workflow action completed.");
            }
            String description = Element.getText(TaskPage.tableCellDescription);
            Element.click(TaskPage.tableCellDescription, "Task's Description");
            Element.click(AllCasesPage.linkLinkedToCases, "Linked To Cases");
            Element.click(AllCasesPage.imgButtonLinkAnotherCaseToTask, "Link Another Case To this Task");
            Element.enterText(AllCasesPage.inputCaseId, "Case ID", "%C%");
            Element.click(AllCasesPage.searchButton, "Search");
            while (Element.isDisplayed(AllAlertsPage.popupProcessing)) {
                Element.waitFor(1000);
            }
            String caseId = "";
            List<WebElement> cases = Element.getListOfAllElements(AllCasesPage.tableColumnSelectCase);
            for (int i = 0; i < cases.size(); i++) {
                caseId = cases.get(i).getText().split(":")[1];
                if (!Constants.caseId.equals(caseId)) {
                    Element.javaScriptClickWebElement(cases.get(i), "Case ID " + caseId);
                    break;
                }
            }
            Element.enterText(AllCasesPage.inputFilterCaseId, "Case Id Filter box", caseId);
            Element.waitFor(2000);
            openCase();
            Element.click(AllCasesPage.imgButtonTasks, "Tasks");
            String date = Element.getText(AllCasesPage.tableColumnTaskDueDate);
            SimpleDateFormat format = new SimpleDateFormat("dd/MM/yyyy");
            Date dueDate = format.parse(date);
            Date today = format.parse(format.format(new Date()));
            if (dueDate.compareTo(today) < 0) {
                Element.click(AllCasesPage.tableHeaderTaskDueDate, "Due Date Column Header");
            }
            List<WebElement> tasks = Element.getListOfAllElements(TaskPage.tableCellDescription);
            boolean found = false;
            String actualDescription = null;
            for (int i = 0; i < tasks.size(); i++) {
                actualDescription = tasks.get(i).getText();
                if (actualDescription.equals(description)) {
                    found = true;
                    break;
                }
            }
            if (found) {
                Allure.step("Task added successfully.");
            } else {
                fail("Task not added successfully.");
            }
        } else {
            Element.click(TaskPage.tableCellDescription, "Task's Description");
            Element.click(AllCasesPage.linkLinkedToCases, "Linked To Cases");
            if (!Element.isDisplayed(AllCasesPage.imgButtonLinkAnotherCaseToTask)) {
                Allure.step("Link Case button not shown");
            } else {
                fail("Link Case button is shown");
            }
        }
    }

    @Then("^Move case to Pending state$")
    public void moveCaseToPendingState() throws InterruptedException {
        if (Constants.currentUserRole.equals("InvestigatorL1UK") || Constants.currentUserRole.equals("InvestigatorL2UK")
                || Constants.currentUserRole.equals("SupervisorUK")
                || Constants.currentUserRole.equals("FrontLineManagerUK") || Constants.currentUserRole.equals("")) {
            Actions action = new Actions(driver);
            JavascriptExecutor je = (JavascriptExecutor) driver;
            WebElement element = AllCasesPage.tabCaseKeyActions;
            je.executeScript("arguments[0].scrollIntoView(true);", element);
            WebElement collapsibleButton = AllCasesPage.tabCaseKeyActions;
            action.moveToElement(collapsibleButton).build().perform();
            Element.click(AllCasesPage.buttonMoveToPending, "Move To Pending");
            Element.enterText(AllCasesPage.textAreaCommentCloseCase, "Comment", "Test Comments");
            Element.select(AllCasesPage.dropdownPendingDays, "Pending Days", "1 Day (24 hours)");
            Element.click(AllCasesPage.buttonSave, "Save");
            String status = Element.getText(AllCasesPage.labelKeyActionCaseStatus).split(":")[0];
            if (status.equals("Pending")) {
                Allure.step("Status Validated successfully and it is Pending");
            } else {
                fail("Status Validated not changed to pending.");
            }
        } else {

            if (!Element.isDisplayed(AllCasesPage.buttonMoveToPending)) {
                Allure.step("Move To Pending Button is not shown");
            } else {
                fail("Move To Pending Button is  shown");
            }
        }
    }

    @Then("^Move case to Pending state other user$")
    public void moveCaseToPendingStateOtherUser() throws InterruptedException {
        {
            if (!Element.isDisplayed(AllCasesPage.buttonMoveToPending)) {
                Allure.step("Move To Pending Button is not shown");
            } else {
                fail("Move To Pending Button is  shown");
            }
        }
    }

    @Then("^Move case from Pending to Under Investigation state using Info Received$")
    public void moveCaseFromPendingToUnderInvestigationStateUsingInfoReceived() throws InterruptedException {
        if (Constants.currentUserRole.equals("InvestigatorL1UK") || Constants.currentUserRole.equals("InvestigatorL2UK")
                || Constants.currentUserRole.equals("SupervisorUK")
                || Constants.currentUserRole.equals("FrontLineManagerUK") || Constants.currentUserRole.equals("")) {
            Element.click(AllCasesPage.buttonInfoReceived, "Info Received");
            Element.enterText(AllCasesPage.textAreaCommentCloseCase, "Comment", "Test Comments");
            Element.click(AllCasesPage.buttonSave, "Save");
            String status = Element.getText(AllCasesPage.labelKeyActionCaseStatus).split(":")[0];
            if (status.equals("Under Investigation")) {
                Allure.step("Status Validated sucessfully and it is Under Investigation");
            } else {
                fail("Status Validated not changed to Under Investigation");
            }
        } else {
            if (!Element.isDisplayed(AllCasesPage.buttonInfoReceived)) {
                Allure.step("Information Received Button is not shown");
            } else {
                fail("Information Received Button is  shown");
            }
        }
    }

    @Then("^Move case from Pending to Under Investigation state using Info Received other user$")
    public void moveCaseFromPendingToUnderInvestigationStateUsingInfoReceivedOtherUser() throws InterruptedException {
        {
            if (!Element.isDisplayed(AllCasesPage.buttonInfoReceived)) {
                Allure.step("Information Received Button is not shown");
            } else {
                fail("Information Received Button is shown");
            }
        }
    }

    @Then("^Remove task from case$")
    public void removeTaskFromCase() throws InterruptedException {
        String description = "Complete this cases tomorrow EOD" + System.currentTimeMillis();
        Element.click(AllCasesPage.tableColumnCaseId, "Case ID");
        Element.click(AllCasesPage.imgButtonTasks, "Tasks");
        if (Element.isDisplayed(TaskPage.tableCellDescription) == false) {
            Element.click(AllCasesPage.imgButtonNewTask, "New Task");
            Element.enterText(TaskPage.textAreaDescription, "Description", description);
            Element.enterText(TaskPage.inputDueDate, "Due Date", Get.getFutureDate());
            Element.click(TaskPage.buttonSave, "Save");
        }
        if (Constants.currentUserRole.equals("FrontLineManagerUK")) {
            description = Element.getText(TaskPage.tableCellDescription);
            Element.click(AllCasesPage.tableCellUnlink, "Unink Icon of  " + description);
            boolean found = false;
            if (Element.isDisplayed(TaskPage.tableCellDescription)) {
                List<WebElement> tasks = Element.getListOfAllElements(TaskPage.tableCellDescription);
                String actualDescription = null;
                for (int i = 0; i < tasks.size(); i++) {
                    actualDescription = tasks.get(i).getText();
                    if (actualDescription.equals(description)) {
                        found = true;
                        break;
                    }
                }
            }
            if (!found) {
                Allure.step("Task Unlinked successfully");
            } else {
                fail("Task not unlinked successfully.");
            }
        } else {
            String value = AllCasesPage.tableCellUnlink.getAttribute("class");
            if (value.contains("disable")) {
                Allure.step("Unlink icon disable");
            } else {
                fail("Unlink icon enabled");
            }
        }
    }

    @Then("^Close case \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void closeCase(String caseClosingReason, String successMessage) throws InterruptedException {
        String caseStatus = Element.getText(AllCasesPage.labelKeyActionCaseStatus).split(":")[0];
        if (caseStatus.equals("Under Investigation") || (caseStatus.equals("Close Requested"))) {
            if (Constants.currentUserRole.equals("InvestigatorL1UK")
                    || Constants.currentUserRole.equals("QualityCheckingUK")
                    || Constants.currentUserRole.equals("TeamManagerUK")
                    || Constants.currentUserRole.equals("ReadOnlyUK")) {
                if (Element.isDisplayed(AllCasesPage.buttonClose)) {
                    fail("Close button displayed");
                } else {
                    Allure.step("Close button not displayed");
                }
                Constants.currentUserRole = "";
                return;
            }
        } else if (caseStatus.equals("Case QA")) {
            if (Constants.currentUserRole.equals("InvestigatorL2UK") || Constants.currentUserRole.equals("SupervisorUK")
                    || Constants.currentUserRole.equals("FrontLineManagerUK")
                    || Constants.currentUserRole.equals("TeamManagerUK")) {
                if (Element.isDisplayed(AllCasesPage.buttonClose)) {
                    fail("Close button displayed ");
                } else {
                    Allure.step("Close button not displayed");
                }
                Constants.currentUserRole = "";
                return;
            }
        }
        if (caseStatus.equals("Pending")) {
            moveCaseFromPendingToUnderInvestigationStateUsingInfoReceived();
        } else if (caseStatus.equals("Closed")) {
            reopenCase("Additional Information Received From Business", "CFG-20009 - Workflow action completed.");
        }
        Actions action = new Actions(driver);
        WebElement collapsibleButton = AllCasesPage.tabCaseKeyActions;
        action.moveToElement(collapsibleButton).perform();
        Element.click(AllCasesPage.buttonClose, "Close");
        Element.select(AllCasesPage.dropdownReason, "Reason", caseClosingReason);
        Element.enterText(AllCasesPage.textAreaCommentCloseCase, "Comment",
                "Closing this case becaue" + caseClosingReason);
        Element.click(AllCasesPage.buttonSave, "Save");
        Element.verifyText(AllCasesPage.labelSuccessMessage, "Work Flow Action Completed Text", successMessage);
        String status = Element.getText(AllCasesPage.labelKeyActionCaseStatus).split(":")[0];
        if (status.contains("Closed")) {
            Allure.step("Status Validated successfully and it is Closed");
        } else {
            fail("Status Validated and not changed to Closed");
        }
    }

    @Then("^Close case  team manager \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void closeCaseTeamManager(String caseClosingReason, String successMessage) throws InterruptedException {
        String caseStatus = Element.getText(AllCasesPage.labelKeyActionCaseStatus).split(":")[0];
        if (caseStatus.equals("Under Investigation") || (caseStatus.equals("Close Requested"))) {
            {
                if (Element.isDisplayed(AllCasesPage.buttonClose)) {
                    fail("Close button displayed");
                } else {
                    Allure.step("Close button not displayed");
                }
                Constants.currentUserRole = "";
                return;
            }
        }
        if (caseStatus.equals("Case QA")) {
            {
                if (Element.isDisplayed(AllCasesPage.buttonClose)) {
                    fail("Close button displayed ");
                } else {
                    Allure.step("Close button not displayed");
                }
                Constants.currentUserRole = "";
                return;
            }
        }
        {
        }
        if (caseStatus.equals("Pending")) {
            moveCaseFromPendingToUnderInvestigationStateUsingInfoReceived();
        } else if (caseStatus.equals("Closed")) {
            reopenCase("Additional Information Received From Business", "CFG-20009 - Workflow action completed.");
        }
        Actions action = new Actions(driver);
        WebElement collapsibleButton = AllCasesPage.tabCaseKeyActions;
        action.moveToElement(collapsibleButton).perform();
        Element.click(AllCasesPage.buttonClose, "Close");
        Element.select(AllCasesPage.dropdownReason, "Reason", caseClosingReason);
        Element.enterText(AllCasesPage.textAreaCommentCloseCase, "Comment",
                "Closing this case becaue" + caseClosingReason);
        Element.click(AllCasesPage.buttonSave, "Save");
        Element.verifyText(AllCasesPage.labelSuccessMessage, "Work Flow Action Completed Text", successMessage);
        String status = Element.getText(AllCasesPage.labelKeyActionCaseStatus).split(":")[0];
        if (status.equals("Closed")) {
            Allure.step("Status Validated sucessfully and it is Closed");
        } else {
            fail("Status Validated and not changed to Closed");
        }
    }

    @Then("^Close case other user \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void closeCaseOtherUser(String caseClosingReason, String successMessage) throws InterruptedException {
        String caseStatus = Element.getText(AllCasesPage.labelKeyActionCaseStatus).split(":")[0];
        Thread.sleep(2000);
        Actions action = new Actions(driver);
        WebElement collapsibleButton = AllCasesPage.tabCaseKeyActions;
        action.moveToElement(collapsibleButton).perform();
        Element.click(AllCasesPage.buttonClose, "Close");
        Element.select(AllCasesPage.dropdownReason, "Reason", caseClosingReason);
        Element.enterText(AllCasesPage.textAreaCommentCloseCase, "Comment",
                "Closing this case because" + caseClosingReason);
        Element.click(AllCasesPage.buttonSave, "Save");
        Element.verifyText(AllCasesPage.labelSuccessMessage, "Work Flow Action Completed Text", successMessage);
        String status = Element.getText(AllCasesPage.labelKeyActionCaseStatus).split(":")[0];
        if (status.equals("Closed")) {
            Allure.step("Status Validated successfully and it is Closed");
        } else {
            fail("Status Validated and not changed to Closed");
        }
    }

    @Then("^Request Close case \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void requestCloseCase(String name, String groups) throws InterruptedException {
        String caseStatus = Element.getText(AllCasesPage.labelKeyActionCaseStatus).split(":")[0];
        if (caseStatus.equals("Pending")) {
            moveCaseFromPendingToUnderInvestigationStateUsingInfoReceived();
        } else if (caseStatus.equals("Closed")) {
            reopenCase("Additional Information Received From Business", "CFG-20009 - Workflow action completed.");
        }
        Actions action = new Actions(driver);
        WebElement collapsibleButton = AllCasesPage.tabCaseKeyActions;
        action.moveToElement(collapsibleButton).perform();
        Element.click(AllCasesPage.buttonRequestClose, "Request Close");
        Element.enterText(AllAlertsPage.inputUserName, "User Name", name);
        Element.select(CreateAlertPage.dropdownGroupId, "Group", groups);
        Element.click(CreateAlertPage.buttonSearch, "Search");
        Element.click(AllAlertsPage.tableCellUserName, "UserName");
        Element.enterText(AllAlertsPage.textAreaComment, "Comment",
                "Alert Already Investigated.So I am closing this Alert");
        Element.click(CreateAlertPage.buttonSave, "Save");
        String actualStatus = Element.getText(AllCasesPage.labelKeyActionCaseStatus).split(":")[0];
        if (actualStatus.equals("Close Requested")) {
            Allure.step("Case status matched with expected value Close Requested");
        } else {
            fail("Case status not matched with expected value Close Requested");
        }
    }

    @Then("^Reopen case \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void reopenCase(String caseReopenReason, String successMessage) throws InterruptedException {
        String status = Element.getText(AllCasesPage.labelKeyActionCaseStatus).split(":")[0];
        if (!status.contains("Closed") && !status.contains("Case QA")) {
            closeCase("Investigation Complete", "CFG-20009 - Workflow action completed.");
        }
        status = Element.getText(AllCasesPage.labelKeyActionCaseStatus).split(":")[0];
        Actions action = new Actions(driver);
        WebElement collapsibleButton = AllCasesPage.tabCaseKeyActions;
        action.moveToElement(collapsibleButton).build().perform();
        Element.click(AllCasesPage.buttonReopen, "Re-Open");
        Element.select(AllCasesPage.dropdownReason, "Reason", caseReopenReason);
        Element.enterText(AllCasesPage.textAreaCommentCloseCase, "Automation Test",
                "Additional Information Received From Business");
        Element.click(AllCasesPage.buttonSave, "Save");
        Element.verifyText(AllCasesPage.labelSuccessMessage, "Work Flow Action Completed Text", successMessage);
        String newStatus = Element.getText(AllCasesPage.labelKeyActionCaseStatus).split(":")[0];
        if (newStatus.equals("Under Investigation")) {
            Allure.step("Status Validated sucessfully and it is Under Investigation");
        } else {
            fail("Status Validated and not changed to Under Investigation");
        }
    }

    @Then("^Reopen case other user$")
    public void reopenCaseOtherUser() throws InterruptedException {
        if (Constants.currentUserRole.equals("InvestigatorL1UK") || Constants.currentUserRole.equals("InvestigatorL2UK")
                || Constants.currentUserRole.equals("SupervisorUK")) {
            if (Element.isDisplayed(AllCasesPage.buttonReopen)) {
                fail("Re-Open Button displayed for " + Constants.currentUserRole);
            } else {
                Allure.step("Re-Open Button not displayed for " + Constants.currentUserRole);
            }
        }
        String status = Element.getText(AllCasesPage.labelKeyActionCaseStatus).split(":")[0];
        if (!status.equals("Closed") && !status.equals("Case QA") && !status.equals("AML Decision Complete - Closed")) {
            closeCase("Investigation Complete", "CFG-20009 - Workflow action completed.");
        }
        status = Element.getText(AllCasesPage.labelKeyActionCaseStatus).split(":")[0];
        {
            if (Element.isDisplayed(AllCasesPage.buttonReopen)) {
                fail("Re-Open Button displayed for " + Constants.currentUserRole);
            } else {
                Allure.step("Re-Open Button not displayed for " + Constants.currentUserRole);
            }
            Constants.currentUserRole = "";
        }
    }

    @When("^Open case$")
    public void openCase() {
        List<WebElement> consentStatus = Element.getListOfAllElements(AllCasesPage.tableCellCaseConsentStatus);
        List<WebElement> caseId = Element.getListOfAllElements(AllCasesPage.tableColumnCaseId);
        Constants.caseId = Element.getText(AllCasesPage.tableColumnCaseId);
        try {
            List<WebElement> Lock = Element.getListOfAllElements(AllAlertsPage.lockSymbol);
            int locksize = Lock.size();
        } catch (Exception e) {
            e.printStackTrace();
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
                }
                if (val) {
                    //empty block
                }
            } catch (Exception e) {
                e.printStackTrace();
            }
            if ((!status.contains("Consent")) && (!val)) {
                Constants.caseId = caseId.get(i).getText();
                Element.click((By.xpath("//*[@role='row'][" + x + " ]//a")), "Case ID " + Constants.caseId);
                break;
            }
        }
    }

    @When("^Open case read only$")
    public void openCaseReadOnly() {
        String caseId = Element.getText(AllCasesPage.tableColumnCaseId);
        Element.click(AllCasesPage.tableColumnCaseId, "Case ID " + caseId);
        Constants.caseId = caseId;
    }

    @Then("^Link case to new minor group$")
    public void linkCaseToNewMinorGroup() throws InterruptedException {
        String status = Element.getText(AllCasesPage.labelKeyActionCaseStatus).split(":")[0];
        if (status.contains("Closed")) {
            reopenCase("Additional Information Received", "CFG-20009 - Workflow action completed.");
        }
        if (Constants.currentUserRole.equals("InvestigatorL1UK") || Constants.currentUserRole.equals("InvestigatorL2UK")
                || Constants.currentUserRole.equals("SupervisorUK")
                || Constants.currentUserRole.equals("FrontLineManagerUK") || Constants.currentUserRole.equals("")) {
            if (!Element.isDisplayed(AllCasesPage.buttonLinkToNewMinorGroup)) {
                Allure.step("Link To New Minor group not shown");
            } else {
                fail("Link To New Minor group  shown");
            }
            return;
        } else {
            Actions action = new Actions(driver);
            WebElement collapsibleButton = AllCasesPage.tabCaseKeyActions;
            action.moveToElement(collapsibleButton).build().perform();
            Element.click(AllCasesPage.buttonLinkToNewMinorGroup, "Link to a New Minor Group");
            String groupName = MinorGroupComponents.createMinorGroupAndVerify("CFG-20009 - Workflow action completed.");
            Element.click(AllCasesPage.imgButtonEntitiesDropdown, "Entities Tab");
            Element.click(AllCasesPage.listDropdownMinorGroups, "Minor Groups");
            List<WebElement> minorGroupName = Element.getListOfAllElements(AllCasesPage.tableCellMinorGroupName);
            boolean found = false;
            for (int i = 0; i < minorGroupName.size(); i++) {
                String actualMinorGroupName = minorGroupName.get(i).getText();
                if (actualMinorGroupName.equals(groupName)) {
                    Allure.step("Minor group Validated.");
                    found = true;
                    break;
                }
            }
            while (Element.isDisplayed(AllCasesPage.buttonNext)) {
                Element.click(AllCasesPage.buttonNext, "Next");
                minorGroupName = Element.getListOfAllElements(AllCasesPage.tableCellMinorGroupName);
                for (int i = 0; i < minorGroupName.size(); i++) {
                    String actualMinorGroupName = minorGroupName.get(i).getText();
                    if (actualMinorGroupName.equals(groupName)) {
                        Allure.step("Minor group Validated.");
                        found = true;
                        break;
                    }
                }
            }
            if (found == false) {
                fail("Minor group not created");
            }
        }
    }

    @Then("^Link case from related cases tab$")
    public void linkCaseFromRelatedCasesTab() throws InterruptedException {
        Element.click(AllCasesPage.imgButtonEntitiesDropdown, "Entities Tab");
        Element.click(AllCasesPage.labelRelatedCases, "Related Cases");
        if (Constants.currentUserRole.equals("InvestigatorL1UK") || Constants.currentUserRole.equals("InvestigatorL2UK")
                || Constants.currentUserRole.equals("SupervisorUK") || Constants.currentUserRole.equals("FrontLineManagerUK")
                || Constants.currentUserRole.equals("CBL2")) {
            String caseId = Element.getText(AllCasesPage.tableColumnCaseId);
            assertEquals(Constants.caseId, caseId);
        } else {
            if (!Element.isDisplayed(AllCasesPage.imgButtonLinkCaseToAnotherCase)) {
                Allure.step("Link button is not shown or disabled");
            } else {
                fail("Link button is shown or enabled");
            }
        }
    }

    @Then("^Link case from related cases tab other user$")
    public void linkCaseFromRelatedCasesTabOtherUser() throws InterruptedException {
        Element.click(AllCasesPage.imgButtonEntitiesDropdown, "Entities Tab");
        Element.click(AllCasesPage.labelRelatedCases, "Related Cases");
        {
            if (!Element.isDisplayed(AllCasesPage.imgButtonLinkCaseToAnotherCase)) {
                Allure.step("Link button is not shown or disabled");
            } else {
                fail("Link button is shown or enabled");
            }
        }
    }

    @Then("^Link selected case to current case$")
    public void linkSelectedCaseToCurrentCase() throws InterruptedException {
        if (Constants.currentUserRole.equals("InvestigatorL1UK") || Constants.currentUserRole.equals("InvestigatorL2UK")
                || Constants.currentUserRole.equals("SupervisorUK")
                || Constants.currentUserRole.equals("FrontLineManagerUK") || Constants.currentUserRole.equals("")) {
            Element.javaScriptClick(AllCasesPage.imgButtonLinkSelectedCaseToCurrentCase,
                    "Link selected cases to current case");
            Element.click(AllCasesPage.imgButtonGoBackToCase, "Current Case");
            Element.click(AllCasesPage.imgButtonEntitiesDropdown, "Entities Tab");
            Element.javaScriptClick(AllCasesPage.labelRelatedCases, "Related Cases");
            while (Element.isDisplayed(AllAlertsPage.popupProcessing)) {
                Element.waitFor(1000);
            }
            if (Element.isDisplayed(AllCasesPage.tableRelatedCasesCaseId)) {
                Element.click(AllCasesPage.buttonLoadView, "Load View");
                Element.click(AllCasesPage.buttonResetToDefaultView, "Reset To View");
                String[] cases = Constants.caseId.split(",");
                for (int i = 0; i < cases.length - 1; i++) {
                    Element.enterText(AllCasesPage.inputFilterCaseId, "Case Id Filter box", cases[i]);
                    Element.waitForProcessingPopup();
                    String linkedCaseId = Element.getText(AllCasesPage.tableColumnCaseId);
                    if (cases[i].equals(linkedCaseId)) {
                        Allure.step("Case " + linkedCaseId + " is linked  to the current case");
                    } else {
                        fail("Case " + linkedCaseId + " is not linked  to the current case");
                    }
                }
            } else {
                fail("Related/Linked cases not shown to the user");
            }
        } else {
            if (!Element.isDisplayed(AllCasesPage.imgButtonLinkSelectedCaseToCurrentCase)) {
                Allure.step("Link to current case icon is not shown");
            } else {
                fail("Link to current case icon is shown");
            }
        }
    }

    @Then("^Link selected case to current case other user$")
    public void linkSelectedCaseToCurrentCaseOtherUser() throws InterruptedException {
        {
            if (!Element.isDisplayed(AllCasesPage.imgButtonLinkSelectedCaseToCurrentCase)) {
                Allure.step("Link to current case icon is not shown");
            } else {
                fail("Link to current case icon is shown");
            }
        }
    }

    @Then("^Unlink case from current case$")
    public void unlinkCaseFromCurrentCase() throws InterruptedException {
        Element.click(AllCasesPage.imgButtonEntitiesDropdown, "Entities Tab");
        Element.javaScriptClick(AllCasesPage.labelRelatedCases, "Related Cases");
        Element.waitForProcessingPopup();
        if (Element.isDisplayed(AllCasesPage.tableRelatedCasesCaseId)) {
            Element.click(AllCasesPage.buttonLoadView, "Load View");
            Element.click(AllCasesPage.buttonResetToDefaultView, "Reset To View");
            Element.waitForProcessingPopup();
            Actions actions = new Actions(driver);
            actions.sendKeys(Keys.ESCAPE);
            actions.build().perform();
            Element.waitFor(2000);
            String[] cases = Constants.caseId.split(",");
            for (int i = 0; i < cases.length; i++) {
                Element.enterText(AllCasesPage.inputFilterCaseId, "Case Id Filter box", cases[i]);
                Element.waitForProcessingPopup();
                String unlinkedCaseId = Element.getText(AllCasesPage.tableColumnCaseId);
                WebElement element = driver.findElement(By.xpath("//td[contains(@class,'SOURCE_URL')]//img"));
                JavascriptExecutor executor = (JavascriptExecutor) driver;
                executor.executeScript("arguments[0].click();", element);
                Element.waitFor(8000);
                if (!Element.isDisplayed(AllCasesPage.imgButtonUnlinkCase)) {
                    if (cases[i].equals(unlinkedCaseId)) {
                        Allure.step("Case " + unlinkedCaseId + " is unlinked  from the current case");
                    }
                } else {
                    fail("Case " + unlinkedCaseId + " is not unlinked  from the current case");
                }
            }
        } else {
            fail("Related cases not shown to the user");
        }
    }

    @Then("^Unlink minor group from case$")
    public void unlinkMinorGroupFromCase() throws InterruptedException {
        Element.click(AllCasesPage.imgButtonEntitiesDropdown, "Entities Tab");
        Element.click(AllCasesPage.listDropdownMinorGroups, "Minor Groups");
        if (Constants.currentUserRole.equals("InvestigatorL1UK") || Constants.currentUserRole.equals("InvestigatorL2UK")
                || Constants.currentUserRole.equals("SupervisorUK")
                || Constants.currentUserRole.equals("FrontLineManagerUK")) {
            if (!Element.isDisplayed(AllMinorGroupPage.imgButtonLinkCaseToMinorGroup)) {
                Allure.step("Link To New Minor group not shown");
            } else {
                fail("Link To New Minor group  shown");
            }
            return;
        } else {
            String minorGroup = "";
            if (Element.isDisplayed(AllCasesPage.tableCellMinorGroupName)) {
                minorGroup = Element.getText(AllCasesPage.tableCellMinorGroupName);
                Element.click(AllCasesPage.tableCellMinorGroupUnlinkIcon, "Unlink icon");
            } else {
                linkCaseToNewMinorGroup();
                minorGroup = Element.getText(AllCasesPage.tableCellMinorGroupName);
                Element.click(AllCasesPage.tableCellMinorGroupUnlinkIcon, "Unlink icon");
            }
            List<WebElement> minorGroupNames = Element.getListOfAllElements(AllCasesPage.tableCellMinorGroupName);
            boolean found = false;
            if (Element.isDisplayed(AllCasesPage.tableCellMinorGroupName)) {
                for (int i = 0; i < minorGroupNames.size(); i++) {
                    String actualMinorGroupName = minorGroupNames.get(i).getText();
                    if (actualMinorGroupName.equals(minorGroup)) {
                        fail("Minor group not unlinked");
                        found = true;
                        break;
                    }
                }
            }
            if (found == false) {
                Allure.step("Minor group " + minorGroup + " Unlinked from the case");
            }
        }
    }

    @Then("^Link case to new minor group mass action \"([^\\\"]*)\"$")
    public void linkCaseToNewMinorGroupMassAction(String caseId) throws InterruptedException {
        if (Constants.currentUserRole.equals("InvestigatorL1UK") || Constants.currentUserRole.equals("InvestigatorL2UK")
                || Constants.currentUserRole.equals("SupervisorUK")
                || Constants.currentUserRole.equals("FrontLineManagerUK") || Constants.currentUserRole.equals("")) {
            if (!Element.isDisplayed(AllCasesPage.buttonLinkToNewMinorGroup)) {
                Allure.step("Link To New Minor group not shown");
            } else {
                fail("Link To New Minor group  shown");
            }
        } else {
            Element.click(AllCasesPage.imgButtonLinkToNewMinorGroup, "Link to New Minor Group");
            Constants.minorGroupName = MinorGroupComponents
                    .createMinorGroupAndVerify("CFG-20009 - Workflow action completed.");
            HomePageComponents.navigateToGroupWorkAllMinorGroups();
            AllMinorGroupsComponents.searchMinorGroupsByMinorGroupName("Automation Minor Group");
            Element.click(AllMinorGroupPage.tableColumnName, "Minor Group Name");
            Element.click(AllMinorGroupPage.imgButtonCases, "Cases");
            List<WebElement> caseIdList = Element.getListOfAllElements(AllMinorGroupPage.tableColumnCaseId);
            String caseIds = "";
            for (int i = 0; i < caseIdList.size(); i++) {
                caseIds = caseIds + caseIdList.get(i).getText() + ",";
            }
            if (caseIds.contains(caseId)) {
                Allure.step("Minor group linked to the case.");
            }
        }
    }

    @Then("^Link case to existing minor group mass action \"([^\\\"]*)\"$")
    public void linkCaseToExistingMinorGroupMassAction(String minorGroupId) throws InterruptedException {
        if (Constants.currentUserRole.equals("InvestigatorL1UK") || Constants.currentUserRole.equals("InvestigatorL2UK")
                || Constants.currentUserRole.equals("SupervisorUK")
                || Constants.currentUserRole.equals("FrontLineManagerUK")) {
            if (!Element.isDisplayed(AllCasesPage.imgButtonLinkToExistingMinorGroup)) {
                Allure.step("Link To Existing Minor group not shown");
            } else {
                fail("Link To Existing Minor group  shown");
            }
        } else {
            Element.click(AllCasesPage.imgButtonLinkToExistingMinorGroup, "Link to Existing Minor Group");
            Element.click(AllMinorGroupPage.buttonClear, "Clear");
            Element.enterText(AllMinorGroupPage.inputMinorGroupId, "Minor Group ID", minorGroupId);
            Element.click(AllMinorGroupPage.buttonSearch, "Search");
            Constants.minorGroupName = Element.getText(AllCasesPage.tableCellMinorGroupSelect).split(": ")[1];
            Element.click(AllCasesPage.tableCellMinorGroupSelect, "Minor Group Link");
            HomePageComponents.navigateToGroupWorkAllMinorGroups();
            AllMinorGroupsComponents.searchMinorGroupsByMinorGroupName("Automation Minor Group");
            Element.click(AllMinorGroupPage.tableColumnName, "Minor Group Name");
            Element.click(AllMinorGroupPage.imgButtonCases, "Cases");
            String[] caseId = Constants.caseId.split(",");
            for (int i = 0; i < caseId.length; i++) {
                Element.enterText(AllCasesPage.inputFilterCaseId, "Case ID", caseId[i]);
                while (Element.isDisplayed(AllAlertsPage.popupProcessing)) {
                    Element.waitFor(1000);
                }
                Element.verifyText(AllCasesPage.tableColumnCaseId, "Case ID", caseId[i]);
            }
        }
    }

    @Then("^Link case to existing minor group \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void linkCaseToExistingMinorGroup(String minorGroupId, String successMessage) throws Exception {
        if (Constants.currentUserRole.equals("InvestigatorL1UK") || Constants.currentUserRole.equals("InvestigatorL2UK")
                || Constants.currentUserRole.equals("SupervisorUK")
                || Constants.currentUserRole.equals("FrontLineManagerUK") || Constants.currentUserRole.equals("")) {
            if (!Element.isDisplayed(AllCasesPage.buttonLinkToExistingMinorGroup)) {
                Allure.step("Link To Existing Minor group not shown");
            } else {
                fail("Link To Existing Minor group  shown");
            }
        } else {
            Element.click(AllCasesPage.buttonLinkToExistingMinorGroup, "Link to an Existing Minor Group");
            Element.click(AllMinorGroupPage.buttonClear, "Clear");
            Element.enterText(AllMinorGroupPage.inputMinorGroupId, "Minor Group ID", minorGroupId);
            Element.click(AllMinorGroupPage.buttonSearch, "Search");
            String minorGroupName = Element.getText(AllCasesPage.tableCellMinorGroupSelect).split(": ")[1];
            Element.click(AllCasesPage.tableCellMinorGroupSelect, "Minor Group Link");
            Element.verifyText(AllCasesPage.labelSuccessMessage, "Work Flow Action Completed Text", successMessage);
            Element.click(AllCasesPage.imgButtonEntitiesDropdown, "Entities Tab");
            Element.click(AllCasesPage.listDropdownMinorGroups, "Minor Groups");
            List<WebElement> minorGroupNameTemp = Element.getListOfAllElements(AllCasesPage.tableCellMinorGroupName);
            boolean found = false;
            for (int i = 0; i < minorGroupNameTemp.size(); i++) {
                String actualMinorGroupName = minorGroupNameTemp.get(i).getText();
                if (actualMinorGroupName.equals(minorGroupNameTemp)) {
                    Allure.step("Minor group Linked successfully.");
                    found = true;
                    break;
                }
            }
            if (found == false) {
                fail("Minor group not created.");
            }
        }
    }

    @When("^Select three cases$")
    public void selectThreeCases() {
        List<WebElement> checkboxList = Element.getListOfAllElements(AllCasesPage.tableColumnCheckbox);
        List<WebElement> caseIdList = Element.getListOfAllElements(AllCasesPage.tableColumnCaseId);
        List<WebElement> consentStatus = Element.getListOfAllElements(AllCasesPage.tableCellCaseConsentStatus);
        String caseid = Constants.caseId;
        Constants.caseId = "";
        int count = 0;
        boolean val = false;
        WebElement newEle;
        int x;
        Element.scrolldown();
        for (int i = 0; i < caseIdList.size(); i++) {
            String status = consentStatus.get(i).getText();
            String caseId = caseIdList.get(i).getText();
            x = i + 1;
            try {
                try {
                    newEle = driver.findElement(By.xpath("(//*[@class=' ROW_LOCK'])[" + x + "]/img"));
                    val = newEle.isDisplayed();
                } catch (Exception e) {
                    val = false;
                }
                if (val) {
                    //empty block
                }
            } catch (Exception e) {
                e.printStackTrace();
            }
            if ((!caseId.equals(caseid)) && (!status.equals("Consent - Pre Event")) && (!status.equals("Consent"))
                    && (!val)) {
                Element.javaScriptClickWebElement(checkboxList.get(i), "Check Box of " + caseId);
                Constants.caseId = Constants.caseId + caseId + ",";
                count++;
            }
            if (count == 3) {
                break;
            }
        }
    }

    @When("^Select one case$")
    public void selectOneCase() {
        Element.waitFor(5000);
        List<WebElement> checkboxList = Element.getListOfAllElements(AllCasesPage.tableColumnCheckbox);
        List<WebElement> caseIdList = Element.getListOfAllElements(AllCasesPage.tableColumnCaseId);
        List<WebElement> consentStatus = Element.getListOfAllElements(AllCasesPage.tableCellCaseConsentStatus);
        Element.scrolldown();
        boolean val = false;
        WebElement newEle;
        int x;
        for (int i = 0; i < consentStatus.size(); i++) {
            x = i + 1;
            String status = consentStatus.get(i).getText();
            String caseId = caseIdList.get(i).getText();
            try {
                try {
                    newEle = driver.findElement(By.xpath("(//*[@class=' ROW_LOCK'])[" + x + "]/img"));
                    val = newEle.isDisplayed();
                } catch (Exception e) {
                    val = false;
                }
                if (val) {
                    //empty block
                }
            } catch (Exception e) {
                e.printStackTrace();
            }
            if ((!status.equals("Consent - Pre Event")) && (!status.equals("Consent")) && (!val)
                    && (!caseId.equals(Constants.caseId))) {
                Element.javaScriptClickWebElement(checkboxList.get(i), "Check Box of " + caseId);
                Constants.caseId = "";
                Constants.caseId = caseId;
                break;
            }
        }
    }

    @When("^Validate customer details in case$")
    public void validateCustomerDetailsInCase() throws InterruptedException {
        Element.javaScriptClick(AllCasesPage.imgButtonSubjectsDropdown, "Subject Tab");
        Element.click(AllCasesPage.listDropdownCustomers, "Customers");
        String[] customers = Constants.customers.split(",");
        for (int i = 0; i < customers.length; i++) {
            Element.enterText(AllCasesPage.inputCustomerIdFilterBox, "Customer ID", customers[i]);
            while (Element.isDisplayed(AllAlertsPage.popupProcessing)) {
                Element.waitFor(1000);
            }
            Element.verifyText(CustomersPage.tableCellCustomerId, "Customer ID", customers[i]);
        }
        Constants.customers = "";
    }

    @When("^Validate account details in case$")
    public void validateAccountDetailsInCase() throws InterruptedException {
        Element.javaScriptClick(AllCasesPage.imgButtonEntitiesDropdown, "Entities Tab");
        Element.click(AllCasesPage.listDropdownAccounts, "Accounts");
        String[] accounts = Constants.accounts.split("\\|");
        for (int i = 0; i < accounts.length; i++) {
            Element.enterText(AllCasesPage.inputAccountFilterBox, "Account ID", accounts[i]);
            while (Element.isDisplayed(AllAlertsPage.popupProcessing)) {
                Element.waitFor(500);
            }
            Element.verifyText(driver.findElement(AccountsPage.tableCellAccountId), "Account ID", accounts[i]);
        }
    }

    @When("^Validate associated party in case$")
    public void validateAssociatedPartyInCase() throws InterruptedException {
        Element.javaScriptClick(AllCasesPage.imgButtonSubjectsDropdown, "Subjects Tab");
        Element.click(AllCasesPage.listDropdownAssociatedParties, "Other Associated Parties");
        String[] associatedParties = Constants.associatedPartyName.split(",");
        for (int i = 0; i < associatedParties.length; i++) {
            Element.enterText(AllCasesPage.inputAssociatedPartyNameFilterBox, "Associated Party Name",
                    associatedParties[i]);
            while (Element.isDisplayed(AllAlertsPage.popupProcessing)) {
                Element.waitFor(1000);
            }
            Element.verifyText(AssociatedPartiesPage.tableCellName, "Associated Party Name", associatedParties[i]);
        }
        Constants.associatedPartyName = "";
    }

    @Then("^Assign case \"([^\\\"]*)\"$")
    public void assignCase(String name) throws InterruptedException {
        if (Constants.currentUserRole.equals("InvestigatorL1UK") || Constants.currentUserRole.equals("InvestigatorL2UK")
                || Constants.currentUserRole.equals("SupervisorUK")
                || Constants.currentUserRole.equals("FrontLineManagerUK")
                || Constants.currentUserRole.equals("TeamManagerUK")) {
            if (Element.isDisplayed(AllAlertsPage.buttonAssign)) {
                Element.click(AllAlertsPage.buttonAssign, "Assign Button");
                Element.enterText(AllAlertsPage.inputUserName, "User Name", name);
                Element.click(AllAlertsPage.buttonSearch, "Search");
                String userName = name;
                Element.click(AllAlertsPage.linkUserNameSearchResult, "User name:" + userName);
                Element.enterText(AllAlertsPage.textAreaComment, "Comment", "Assigning this case to another user");
                Element.click(AllAlertsPage.buttonSave, "Save");
            } else {
                fail("Assign button button not shown in KeyAction section");
            }
        } else {
            if (Element.isDisplayed(AllAlertsPage.buttonAssign)) {
                fail(Constants.currentUserRole + " have permission to  assign case");
            } else {
                Allure.step(Constants.currentUserRole + " have permission to  assign case");
            }
        }
    }

    @Then("^Assign case mass action \"([^\\\"]*)\"$")
    public void assignCaseMassAction(String name) throws InterruptedException {
        if (Constants.currentUserRole.equals("SupervisorUK") || Constants.currentUserRole.equals("FrontLineManagerUK")
                || Constants.currentUserRole.equals("TeamManagerUK")) {
            Element.click(AllAlertsPage.buttonAssign, "Assign Button");
            Element.enterText(AllAlertsPage.inputUserName, "User Name", name);
            Element.click(AllAlertsPage.buttonSearch, "Search");
            String userName = name;
            Element.click(AllAlertsPage.linkUserNameSearchResult, "User name:" + userName);
            Element.enterText(AllAlertsPage.textAreaComment, "Comment", "Assigning this case to another user");
            Element.click(AllAlertsPage.buttonSave, "Save");
        } else if (Constants.currentUserRole.equals("InvestigatorL1UK")
                || Constants.currentUserRole.equals("InvestigatorL2UK")) {
            if (!Element.isDisplayed(AllAlertsPage.buttonAssign)) {
                Allure.step(Constants.currentUserRole + " doesn't have permission to mass assign");
            } else {
                fail(Constants.currentUserRole + "  have permission to mass assign");
            }
        }
    }

    @When("^Verify assign case \"([^\\\"]*)\"$")
    public void verifyAssignCase(String Name) {
        String[] cases = Constants.caseId.split(",");
        for (int i = 0; i < cases.length; i++) {
            Element.click(AllCasesPage.clearButton, "Clear button");
            Element.enterText(AllCasesPage.inputCaseId, "Case ID", cases[i]);
            Element.click(AllCasesPage.searchButton, "Search");
            Element.verifyText(AllCasesPage.tableColumnAssignedTo, "Assigned To", Name);
        }
        Constants.caseId = "";
    }

    @Then("^Validate transaction details in case$")
    public void validateTransactionDetailsInCase() {
        Element.click(AllCasesPage.imgButtonEntitiesDropdown, "Entities Tab");
        Element.click(AllCasesPage.listDropdownTransactions, "Transactions");
        List<WebElement> transactionList = Element.getListOfAllElements(AllAlertsPage.tableCellTransactionId);
        for (int i = 0; i < transactionList.size(); i++) {
            if (transactionList.size() == 1) {
                transactions = transactionList.get(i).getText();
            } else {
                transactions = transactionList.get(i).getText() + "|";
            }
        }
        if (Constants.transactions.equals(transactions)) {
            Allure.step("Transaction IDs Validated.The captured");
        } else {
            fail("All Transaction details not displayed in case");
        }
    }

    @Then("^Case QA Review$")
    public void caseQaReview() throws InterruptedException {
        if (Constants.currentUserRole.equals("QualityCheckingUK")) {
            if (Element.isDisplayed(AllCasesPage.buttonCaseQaReview)) {
                Element.click(AllCasesPage.buttonCaseQaReview, "QA Review ");
                Element.verifyTextContains(AllCasesPage.labelKeyActionCaseStatus, "Case Status", "Case QA");
                Allure.step("QA Review action is performed for the case ");
            } else {
                fail("QA Review button not shown to the user (" + Constants.currentUserRole + ") as expected");
            }
        }
    }

    @Then("^Case QA Review other user$")
    public void caseQaReviewOtherUser() throws InterruptedException {
        if (!Constants.currentUserRole.equals("QualityCheckingUK")) {
            if (Element.isDisplayed(AllCasesPage.buttonCaseQaReview) == false) {
                Allure.step(
                        "QA Review button not shown to the user (" + Constants.currentUserRole + ") as expected");
            } else {
                fail("QA Review button is shown to the user");
            }
        }
    }

    @Then("^Change case type and subtype$")
    public void changeCaseTypeAndSubType() throws InterruptedException {
        if (Constants.currentUserRole.equals("InvestigatorL1UK") || Constants.currentUserRole.equals("InvestigatorL2UK")
                || Constants.currentUserRole.equals("SupervisorUK")
                || Constants.currentUserRole.equals("FrontLineManagerUK") || Constants.currentUserRole.equals("")) {
            Element.enterText(CreateCasePage.inputDueDate, "Due Date", Get.getFutureDate());
            Element.click(CreateCasePage.buttonUpdateCaseDetails, "Update Case Details");
            String caseType = Element.getText(CreateCasePage.labelTypeSubType);
            Element.click(AllCasesPage.buttonChangeCaseType, "Change Case Type");
            Element.click(CreateCasePage.dropdownTypeSubType, "Select Type dropdown menu");
            String type = "";
            if (caseType.equals("AML - Suspicious Activity")) {
                Element.select(CreateCasePage.dropdownTypeSubType, "Select Domain Id", "AML - Manual SAR");
                type = "AML - Manual SAR";
            } else {
                Element.select(CreateCasePage.dropdownTypeSubType, "Select Domain Id", "AML - Suspicious Activity");
                type = "AML - Suspicious Activity";
            }
            Element.click(CreateCasePage.buttonContinue, "Click Continue");
            Element.click(CreateCasePage.buttonSave, "Save");
            String newCaseType = Element.getText(CreateCasePage.labelTypeSubType);
            if (type.equals(newCaseType)) {
                Allure.step("The Case Type/Subtype has  been changed");
            } else {
                fail("The Case Type/Subtype has not been changed");
            }
        } else {
            if (!Element.isDisplayed(AllCasesPage.buttonChangeCaseType)) {
                Allure.step("Change Case Type button is not shown or disabled");
            } else {
                fail("Change Case Type button is shown");
            }
        }

    }

    @Then("^Change case type and subtype other user$")
    public void changeCaseTypeAndSubTypeOtherUser() throws InterruptedException {
        {
            if (!Element.isDisplayed(AllCasesPage.buttonChangeCaseType)) {
                Allure.step("Change Case Type button is not shown or disabled");
            } else {
                fail("Change Case Type button is shown");
            }
        }
    }

    @When("^Link associated party to case via tree view \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void linkAssociatedPartyToCaseViaTreeView(String associatedPartyFirstName, String associatedPartyLastName,
                                                     String successMessage) throws InterruptedException, IOException, ParseException, Throwable {
        Element.verifyText(AllCasesPage.linkAssembleAndCaseInfo, "Assemble and View Case Information",
                "Assemble and View Case Information");
        Element.click(AllCasesPage.imgButtonSubjectsDropdown, "Subjects");
        Element.click(AllCasesPage.listDropdownAssociatedParties, "Other Associated Parties");
        Element.click(AllCasesPage.buttonTreeviewLinkAssociatedPartyToCase, "Link Associated Party");
        Element.click(AssociatedPartiesPage.buttonClear, "Clear");
        Constants.apDetails = true;
        JsonHandling.readJson();
        String associatedPartyName = null;
        if (associatedPartyFirstName.equals("")) {
            associatedPartyName = Constants.getAssociatedPartyFirstName() + " "
                    + Constants.getAssociatedPartyLastName();
        } else {
            associatedPartyName = associatedPartyFirstName + " "
                    + associatedPartyLastName;
        }
        Element.enterText(AssociatedPartiesPage.inputAssociatedPartyName, "Associated_PartyName",
                associatedPartyName);
        Constants.associatedPartyName = associatedPartyName;
        Element.click(AssociatedPartiesPage.buttonSearch, "Search");
        Element.click(AssociatedPartiesPage.tableCellName, "Associated_PartyName");
        Element.verifyText(AllCasesPage.labelSuccessMessage, "Success Message", successMessage);
    }

    @When("^Link associated party to case via tree view other user$")
    public void linkAssociatedPartyToCaseViaTreeViewOtherUser() throws InterruptedException {
        if (!Element.isDisplayed(AllCasesPage.imgButtonLinkAssociatedParty)) {
            Allure.step("LinkAssociatedParty is NOT shown");
        } else {
            fail("LinkAssociatedParty is shown");
        }
    }

    @When("^Link customer to case via tree view \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void linkCustomerToCaseViaTreeView(String customerId, String successMessage) {
        Element.verifyText(AllCasesPage.linkAssembleAndCaseInfo, "Assemble and View Case Information",
                "Assemble and View Case Information");
        Element.click(AllCasesPage.imgButtonSubjectsDropdown, "Subjects");
        Element.click(AllCasesPage.btn_treeview_LinkCustomerToCase, "Link Customer To Case");
        Element.enterText(CustomersPage.inputCustomerId, "Customer ID", customerId);
        Constants.customers = customerId;
        Element.click(CustomersPage.buttonSearch, "Search");
        Element.click(CustomersPage.tableCellSelectCustomer, "Customer Name");
        Element.verifyTextContains(AllCasesPage.labelSuccessMessage, "Success Message", successMessage);
    }

    @Then("^Send email$")
    public void sendEmail() throws InterruptedException {
        if (Constants.currentUserRole.equals("InvestigatorL1UK") || Constants.currentUserRole.equals("InvestigatorL2UK")
                || Constants.currentUserRole.equals("SupervisorUK")
                || Constants.currentUserRole.equals("FrontLineManagerUK") || Constants.currentUserRole.equals("")) {
            if (!Element.isDisplayed(AllCasesPage.imgButtonSendEmail)
                    && Element.isDisplayed(AllCasesPage.linkEmailApplication)) {
                Allure.step("Email Application hyperlink is  shown");
            }
        } else {
            if (!Element.isDisplayed(AllCasesPage.imgButtonSendEmail)
                    && !Element.isDisplayed(AllCasesPage.linkEmailApplication)) {
                Allure.step("Email Application hyperlink is not shown");
            } else {
                fail("Email Application hyperlink/icon is shown");
            }
        }
    }

    @Then("^Send email other user$")
    public void sendEmailOtherUser() throws InterruptedException {
        {
            if (!Element.isDisplayed(AllCasesPage.imgButtonSendEmail)
                    && !Element.isDisplayed(AllCasesPage.linkEmailApplication)) {
                Allure.step("Email Application hyperlink is not shown");
            } else {
                fail("Email Application hyperlink/icon is shown");
            }
        }
    }

    @Then("^Send email mass action$")
    public void sendEmailMassAction() throws InterruptedException {
        if (!Element.isDisplayed(AllCasesPage.imgButtonSendEmail)) {
            Allure.step(Constants.currentUserRole + " doesn't have access for send email mass action ");
        } else {

            fail(Constants.currentUserRole + " has access for send email mass action");
        }
    }

    @Then("^Send email mass action case$")
    public void sendEmailMassActionCase() throws InterruptedException {
        if (!Element.isDisplayed(AllCasesPage.imgButtonSendEmail)) {
            Allure.step(Constants.currentUserRole + " doesn't have access for send email mass action");
        } else {
            fail(Constants.currentUserRole + " has access for send email mass action");
        }
    }

    @Then("^Verify email \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void verifyEmail(String name, String customerName) {
        List<WebElement> emailTable = driver.findElements(getByFromElement(AllCasesPage.tableCellEmailAuthor));
        boolean outboundAuthorFound = false;
        for (int j = 0; j < 2; j++) {
            String author = emailTable.get(j).getText();
            if (author.contains(name)) {
                outboundAuthorFound = true;
                break;
            }
        }
        if (outboundAuthorFound) {
            Allure.step("Outbound email validated");
        } else {
            fail("Outbound email not validated");
        }
        Element.waitFor(60000);
        Element.click(AllCasesPage.imgButtonRefresh, "Refresh");
        List<WebElement> emailTable1 = driver.findElements(getByFromElement(AllCasesPage.tableCellEmailAuthor));
        boolean inboundAuthorFound = false;
        for (int j = 0; j < 2; j++) {
            String author = emailTable1.get(j).getText();
            if (author.contains(customerName)) {
                inboundAuthorFound = true;
                break;
            }
        }
        if (inboundAuthorFound) {
            Allure.step("Inbound email validated");
        } else {
            fail("Inbound email not validated");
        }
    }

    @Then("^Save case ID to JSON$")
    public void saveCaseIdToJson() throws InterruptedException, IOException, ParseException, Throwable {
        Element.click(AllCasesPage.clearButton, "Clear");
        Element.click(AllCasesPage.inputCreatedBetweenFrom, "Created From Date");
        Element.click(AllCasesPage.buttonCalendarToday, "Today");
        Element.click(AllCasesPage.inputCreatedBetweenTo, "Created To Date");
        Element.click(AllCasesPage.buttonCalendarToday, "Today");
        Constants.createdTo = Element.getTextByValue(AllCasesPage.inputCreatedBetweenTo);
        Element.enterText(AllCasesPage.inputAlternativeIdentifier, "Alternate Identifier", "%Auto Case%");
        Element.click(AllCasesPage.searchButton, "Search");
        while (Element.isDisplayed(AllCasesPage.popupProcessing)) {
            Element.waitFor(1000);
        }
        if (!Element.isDisplayed(AllCasesPage.tableColumnAlternateId)) {
            Element.click(AllCasesPage.buttonPlusMinusColumns, "+/- Columns");
            Element.javaScriptClick(AllCasesPage.checkboxAlternateId, "Alternate Identifier");
        }
        List<WebElement> alternateIdentifier = driver.findElements(getByFromElement(AllCasesPage.tableColumnAlternateId));
        List<WebElement> caseId = driver.findElements(getByFromElement(AllCasesPage.tableColumnCaseId));
        List<WebElement> caseName = driver.findElements(getByFromElement(AllCasesPage.tableColumnCaseName));
        Constants.caseId = "";
        for (int i = 0; i < alternateIdentifier.size(); i++) {
            String caseAltId = alternateIdentifier.get(i).getText();
            String caseNameTemp = caseName.get(i).getText();
            if (caseAltId.startsWith("Auto Case")) {
                String CaseID = caseId.get(i).getText();
                Constants.caseId = Constants.caseId + CaseID + ",";
            }
        }
        JsonHandling.writeJson();
    }

    @When("^Set case to Closed state \"([^\"]*)\"$")
    public void setCaseToClosedState(String successMessage)
            throws InterruptedException, IOException, ParseException, Throwable {
        Element.waitFor(5000);
        Element.click(AllCasesPage.clearButton, "Clear");
        boolean detailsFound = false;
        try {
            for (int i = 6; i < 9; i++) {
                Constants.caseId = "CaseID " + i;
                Constants.caseDetails = true;
                JsonHandling.readJson();
                String caseId = Constants.getCaseId();
                detailsFound = true;
                Element.enterText(AllCasesPage.inputCaseId, "Case ID", caseId);
                Element.click(AllCasesPage.searchButton, "Search");
                if (!Element.getText(AllCasesPage.tableColumnStatus).equalsIgnoreCase("Closed")) {
                    Element.click(AllCasesPage.tableColumnCaseId, "Case ID");
                    Actions action = new Actions(driver);
                    WebElement collapsibleButton = AllCasesPage.tabCaseKeyActions;
                    action.moveToElement(collapsibleButton).perform();
                    Element.click(AllCasesPage.buttonClose, "Close");
                    Element.select(AllCasesPage.dropdownReason, "Reason", "Investigation Complete");
                    Element.enterText(AllCasesPage.textAreaCommentCloseCase, "Comment",
                            "Closing this automation case");
                    Element.click(AllCasesPage.buttonSave, "Save");
                    Element.verifyText(AllCasesPage.labelSuccessMessage, "Work Flow Action Completed Text",
                            successMessage);
                    String status = Element.getText(AllCasesPage.labelKeyActionCaseStatus).split(":")[0];
                    if (status.contains("Closed")) {
                        Allure.step("Status Validated successfully and it is Closed");
                    } else {
                        fail("Status Validated and not changed to Closed");
                    }
                    Element.click(AllAlertsPage.buttonBack1, "Back Button");
                }
            }
        } catch (IOException e) {
            e.printStackTrace();
        }
        if (detailsFound == true) {
            Allure.step("Cases found in JSON file");
        } else {
            fail("Cases NOT found in JSON file");
        }
    }

    @When("^Set case to Case QA state \"([^\"]*)\"$")
    public void setCaseToCaseQaState(String successMessage)
            throws InterruptedException, IOException, ParseException, Throwable {
        Element.click(AllCasesPage.clearButton, "Clear");
        boolean detailsFound = false;
        try {
            for (int i = 7; i < 9; i++) {
                Constants.caseId = "CaseID " + i;
                Constants.caseDetails = true;
                JsonHandling.readJson();
                String caseId = Constants.getCaseId();
                detailsFound = true;
                Element.enterText(AllCasesPage.inputCaseId, "Case ID", caseId);
                Element.click(AllCasesPage.searchButton, "Search");
                if (!Element.getText(AllCasesPage.tableColumnStatus).equalsIgnoreCase("Case QA")) {
                    Element.click(AllCasesPage.tableColumnCaseId, "Case ID");
                    caseQaReview();
                    Element.verifyText(AllCasesPage.labelSuccessMessage, "Work Flow Action Completed Text",
                            successMessage);
                    String status = Element.getText(AllCasesPage.labelKeyActionCaseStatus).split(":")[0];
                    if (status.equals("Case QA")) {
                        Allure.step("Status Validated successfully and it is Case QA");
                    } else {
                        fail("Status Validated and not changed to Case QA");
                    }
                    Element.click(AllAlertsPage.buttonBack1, "Back Button");
                }
            }
        } catch (IOException e) {
            e.printStackTrace();

        }
        if (detailsFound == true) {
            Allure.step("Cases found in JSON file");
        } else {
            fail("Cases NOT found in JSON file");
        }
    }

    @When("^Search case by type or subtype and status \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void searchCaseByTypeOrSubTypeAndStatus(String createdBetween, String typeSubType, String caseStatus,
                                                   String Active) {
        Element.click(AllCasesPage.clearButton, "Clear");
        Element.enterText(AllCasesPage.inputCreatedBetweenFrom, "Created Between From Date", createdBetween);
        if (Element.isDisplayed(AllDisclosuresPage.plusButtonSupplementaryAttributes1)) {
            Element.click(AllDisclosuresPage.plusButtonSupplementaryAttributes1, "Supplementary Attributes expan button");
        } else {
            Assert.fail("Supplementary Attributes  button not found");
        }
        WebDriverWait wait = new WebDriverWait(driver, (30));
        Element.select(AllCasesPage.dropdownTypeSubType, "Type_Sub_Type", typeSubType);
        if (!Element.isDisplayed(AllCasesPage.dropdownStatus)) {
            Element.click(AllCasesPage.plusButtonSupplementaryAttributes, "SupplementaryAttributes");
        }
        wait.until(ExpectedConditions.elementToBeClickable(AllCasesPage.dropdownStatus));
        Element.select(AllCasesPage.dropdownStatus, "Case Status", caseStatus);
        Element.select(AllCasesPage.dropdownActiveStatus, "Active/Inactive Status", Active);
        Element.click(AllCasesPage.searchButton, "Search");
        wait.until(ExpectedConditions.elementToBeClickable(AllCasesPage.tableColumnCaseId));
    }

    @When("^Open case consent$")
    public void openCaseConsent() {
        Element.click(AllCasesPage.tableCellCustomerType, "Customer Type");
        List<WebElement> consentStatus = Element.getListOfAllElements(AllCasesPage.tableCellCaseConsentStatus);
        List<WebElement> caseId = Element.getListOfAllElements(AllCasesPage.tableColumnCaseId);
        Constants.caseId = Element.getText(AllCasesPage.tableColumnCaseId);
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
                }
                if (val) {
                    //empty block
                }
            } catch (Exception e) {
                e.printStackTrace();
            }
            if ((status.equals("Consent")) && (!val)) {
                Constants.caseId = caseId.get(i).getText();
                Element.javaScriptClick(driver.findElement(
                        By.xpath("//*[@role='row'][" + (i + 1) + " ]//a")),
                        "Case ID " + Constants.caseId);
                break;
            }
        }
    }

    @When("^Open case consent pre event$")
    public void openCaseConsentPreEvent() {
        Element.click(AllCasesPage.tableCellCustomerType, "Customer Type");
        List<WebElement> consentStatus = Element.getListOfAllElements(AllCasesPage.tableCellCaseConsentStatus);
        List<WebElement> caseId = Element.getListOfAllElements(AllCasesPage.tableColumnCaseId);
        Constants.caseId = Element.getText(AllCasesPage.tableColumnCaseId);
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
                }
            } catch (Exception e) {
                e.printStackTrace();
            }
            if ((!status.equals("Consent")) && (!status.equals("")) && (!val)) {
                Constants.caseId = caseId.get(i).getText();
                Element.javaScriptClick(driver.findElement(
                        By.xpath("//*[@role='row'][" + (i + 1) + " ]//a")),
                        "Case ID " + Constants.caseId);
                break;
            }
        }
    }

    @When("^Search case by case ID and verify consent status \"([^\\\"]*)\"$")
    public void searchCaseByCaseIdAndVerifyConsentStatus(String status) {
        Element.click(HomePage.mainMenuIcon, "Menu");
        Element.waitFor(1000);
        Element.click(HomePage.mainMenuGroupWork, "Group Work");
        Element.click(HomePage.mainMenuAllCases, "All Cases");
        Element.waitFor(2000);
        Element.click(AllCasesPage.clearButton, "Clear button");
        Element.enterText(AllCasesPage.inputCaseId, "Case ID", Constants.caseId);
        Element.click(AllCasesPage.searchButton, "Search");
        verifySearchResultsInTable(getByFromElement(AllCasesPage.tableColumnCaseId), Constants.caseId, "Case ID");
        List<WebElement> consentStatus = Element.getListOfAllElements(AllCasesPage.tableCellCaseConsentStatus);
        for (int i = 0; i < consentStatus.size(); i++) {
            String status1 = consentStatus.get(i).getText();
            if (status1.equals(status)) {
                //empty block
            }
        }
    }

    @Then("^Verify narrative limit is not changed in case detail screen \"([^\"]*)\"$")
    public void verifyNarrativeLimitIsNotChangedInCaseDetailScreen(String successMessage) throws Throwable {
        Element.click(AllCasesPage.tabNarrative, "Narrative");
        String text = "Lorem ipsum dolor sit amet, consectetuer adipiscing elit. Aenean commodo ligula eget dolor. Aenean massa. Cum sociis natoque penatibus et magnis dis parturient montes, nascetur ridiculus mus. Donec quam felis, ultricies nec, pellentesque eu, pretium quis, sem. Nulla consequat massa quis enim. Donec pede justo, fringilla vel, aliquet nec, vulputate eget, arcu. In enim justo, rhoncus ut, imperdiet a, venenatis vitae, justo. Nullam dictum felis eu pede mollis pretium. Integer tincidunt. Cras dapibus. Vivamus elementum semper nisi. Aenean vulputate eleifend tellus. Aenean leo ligula, porttitor eu, consequat vitae, eleifend ac, enim. Aliquam lorem ante, dapibus in, viverra quis, feugiat a, tellus. Phasellus viverra nulla ut metus varius laoreet. Quisque rutrum. Aenean imperdiet. Etiam ultricies nisi vel augue. Curabitur ullamcorper ultricies nisi. Nam eget dui. Etiam rhoncus. Maecenas tempus, tellus eget condimentum rhoncus, sem quam semper libero, sit amet adipiscing sem neque sed ipsum. Nam quam nunc, blandit vel, luctus pulvinar, hendrerit id, lorem. Maecenas nec odio et ante tincidunt tempus. Donec vitae sapien ut libero venenatis faucibus. Nullam quis ante. Etiam sit amet orci eget eros faucibus tincidunt. Duis leo. Sed fringilla mauris sit amet nibh. Donec sodales sagittis magna. Sed consequat, leo eget bibendum sodales, augue velit cursus nunc, quis gravida magna mi a libero. Fusce vulputate eleifend sapien. Vestibulum purus quam, scelerisque ut, mollis sed, nonummy id, metus. Nullam accumsan lorem in dui. Cras ultricies mi eu turpis hendrerit fringilla. Vestibulum ante ipsum primis in faucibus orci luctus et ultrices posuere cubilia Curae; In ac dui quis mi consectetuer lacinia. Nam pretium turpis et arcu. Duis arcu tortor, suscipit eget, imperdiet nec, imperdiet iaculis, ipsum. Sed aliquam ultrices mauris. Integer ante arcu, accumsan a, consectetuer eget, posuere ut, mauris. Praesent adipiscing. Phasellus ullamcorper ipsum rutrum nunc. Nunc nonummy metus. Vestibulum volutpat pretium libero. Cras id dui. Aenean ut eros et nisl sagittis vestibulum. Nullam nulla eros, ultricies sit amet, nonummy id, imperdiet feugiat, pede. Sed lectus. Donec mollis hendrerit risus. Phasellus nec sem in justo pellentesque facilisis. Etiam imperdiet imperdiet orci. Nunc nec neque. Phasellus leo dolor, tempus non, auctor et, hendrerit quis, nisi. Curabitur ligula sapien, tincidunt non, euismod vitae, posuere imperdiet, leo. Maecenas malesuada. Praesent congue erat at massa. Sed cursus turpis vitae tortor. Donec posuere vulputate arcu. Phasellus accumsan cursus velit. Vestibulum ante ipsum primis in faucibus orci luctus et ultrices posuere cubilia Curae; Sed aliquam, nisi quis porttitor congue, elit erat euismod orci, ac placerat dolor lectus quis orci. Phasellus consectetuer vestibulum elit. Aenean tellus metus, bibendum sed, posuere ac, mattis non, nunc. Vestibulum fringilla pede sit amet augue. In turpis. Pellentesque posuere. Praesent turpis. Aenean posuere, tortor sed cursus feugiat, nunc augue blandit nunc, eu sollicitudin urna dolor sagittis lacus. Donec elit libero, sodales nec, volutpat a, suscipit non, turpis. Nullam sagittis. Suspendisse pulvinar, augue ac venenatis condimentum, sem libero volutpat nibh, nec pellentesque velit pede quis nunc. Vestibulum ante ipsum primis in faucibus orci luctus et ultrices posuere cubilia Curae; Fusce id purus. Ut varius tincidunt libero. Phasellus dolor. Maecenas vestibulum mollis diam. Pellentesque ut neque. Pellentesque habitant morbi tristique senectus et netus et malesuada fames ac turpis egestas. In dui magna, posuere eget, vestibulum et, tempor auctor, justo. In ac felis quis tortor malesuada pretium. Pellentesque auctor neque nec urna. Proin sapien ipsum, porta a, auctor quis, euismod ut, mi. Aenean viverra rhoncus pede. Pellentesque habitant morbi tristique senectus et netus et malesuada fames ac turpis egestas. Ut non enim eleifend felis pretium feugiat. Vivamus quis mi. Phasellus a est. Phasellus magna. In hac habitasse platea dictumst. Curabitur at lacus ac velit ornare lobortis. Curabitur a felis in nunc fringilla tristique. Morbi mattis ullamcorper velit. Phasellus gravida semper nisi. Nullam vel sem. Pellentesque libero tortor, tincidunt et, tincidunt eget, semper nec, quam. Sed hendrerit. Morbi ac felis. Nunc egestas, augue at pellentesque laoreet, felis eros vehicula leo, at malesuada velit leo quis pede. Donec interdum, metus et hendrerit aliquet, dolor diam sagittis ligula, eget egestas libero turpis vel mi. Nunc nulla. Fusce risus nisl, viverra et, tempor et, pretium in, sapien. Donec venenatis vulputate lorem. Morbi nec metus. Phasellus blandit leo ut odio. Maecenas ullamcorper, dui et placerat feugiat, eros pede varius nisi, condimentum viverra felis nunc et lorem. Sed magna purus, fermentum eu, tincidunt eu, varius ut, felis. In auctor lobortis lacus. Quisque libero metus, condimentum nec, tempor a, commodo mollis, magna. Vestibulum ullamcorper mauris at ligula. Fusce fermentum. Nullam cursus lacinia erat. Praesent blandit laoreet nibh. Fusce convallis metus id felis luctus adipiscing. Pellentesque egestas, neque sit amet convallis pulvinar, justo nulla eleifend augue, ac auctor orci leo non est. Quisque id mi. Ut tincidunt tincidunt erat. Etiam feugiat lorem non metus. Vestibulum dapibus nunc ac augue. Curabitur vestibulum aliquam leo. Praesent egestas neque eu enim. In hac habitasse platea dictumst. Fusce a quam. Etiam ut purus mattis mauris sodales aliquam. Curabitur nisi. Quisque malesuada placerat nisl. Nam ipsum risus, rutrum vitae, vestibulum eu, molestie vel, lacus. Sed augue ipsum, egestas nec, vestibulum et, malesuada adipiscing, dui. Vestibulum facilisis, purus nec pulvinar iaculis, ligula mi congue nunc, vitae euismod ligula urna in dolor. Mauris sollicitudin fermentum libero. Praesent nonummy mi in odio. Nunc interdum lacus sit amet orci. Vestibulum rutrum, mi nec elementum vehicula, eros quam gravida nisl, id fringilla neque ante vel mi. Morbi mollis tellus ac sapien. Phasellus volutpat, metus eget egestas mollis, lacus lacus blandit dui, id egestas quam mauris ut lacus. Fusce vel dui. Sed in libero ut nibh placerat accumsan. Proin faucibus arcu quis ante. In consectetuer turpis ut velit. Nulla sit amet est. Praesent metus tellus, elementum eu, semper a, adipiscing nec, purus. Cras risus ipsum, faucibus ut, ullamcorper id, varius ac, leo. Suspendisse feugiat. Suspendisse enim turpis, dictum sed, iaculis a, condimentum nec, nisi. Praesent nec nisl a purus blandit viverra. Praesent ac massa at ligula laoreet iaculis. Nulla neque dolor, sagittis eget, iaculis quis, molestie non, velit. Mauris turpis nunc, blandit et, volutpat molestie, porta ut, ligula. Fusce pharetra convallis urna. Quisque ut nisi. Donec mi odio, faucibus at, scelerisque quis, convallis in, nisi. Suspendisse non nisl sit amet velit hendrerit rutrum. Ut leo. Ut a nisl id ante tempus hendrerit. Proin pretium, leo ac pellentesque mollis, felis nunc ultrices eros, sed gravida augue augue mollis justo. Suspendisse eu ligula. Nulla facilisi. Donec id justo. Praesent porttitor, nulla vitae posuere iaculis, arcu nisl dignissim dolor, a pretium mi sem ut ipsum. Curabitur suscipit suscipit tellus. Praesent vestibulum dapibus nibh. Etiam iaculis nunc ac metus. Ut id nisl quis enim dignissim sagittis. Etiam sollicitudin, ipsum eu pulvinar rutrum, tellus ipsum laoreet sapien, quis venenatis ante odio sit amet eros. Proin magna. Duis vel nibh at velit scelerisque suscipit. Curabitur turpis. Vestibulum suscipit nulla quis orci. Fusce ac felis sit amet ligula pharetra condimentum. Maecenas egestas arcu quis ligula mattis placerat. Duis lobortis massa imperdiet quam. Suspendisse potenti. Pellentesque commodo eros a enim. Vestibulum turpis sem, aliquet eget, lobortis pellentesque, rutrum eu, nisl. Sed libero. Aliquam erat volutpat. Etiam vitae tortor. Morbi vestibulum volutpat enim. Aliquam eu nunc. Nunc sed turpis. Sed mollis, eros et ultr";
        if (text.length() > 8000) {
            Element.enterText(AllCasesPage.inputNarrative, "text", text);
            Element.click(AllCasesPage.buttonSaveSpan, "Save");
            Assert.assertEquals(successMessage, Element.getText(AllDisclosuresPage.labelSuccessMessage));
        }
    }

    @Then("^Note PEP and PEP type values$")
    public void notePepAndPepTypeValues() throws Throwable {
        List<WebElement> customer = driver.findElements(By.xpath("//td[contains(@class,'NAME')]//a"));
        for (int i = 1; i <= customer.size(); i++) {
            Element.scrolldown();
            final String name = driver.findElement(By.xpath("(//td[contains(@class,'NAME')]//a)[" + i + "]")).getText();
            Element.click(By.xpath("(//td[contains(@class,'NAME')]//a)[" + i + "]"), "customer");
            Element.scrolldown();
            Element.scrolldown();
            String pepValue = Element.getText(By.xpath("//span[contains(@class,'CustomerIsPEP')]//span"));
            String pepTypeValue = Element.getText(By.xpath("//span[contains(@class,'CustomerPepType')]//span"));
            if (name.equalsIgnoreCase(Constants.mainSubject)) {
                Constants.pep = pepValue;
                Constants.pepType = pepTypeValue;
            } else {
                Constants.pep1 = pepValue;
                Constants.pepType1 = pepTypeValue;
            }
            Element.click(CustomersPage.buttonBack, "backbutton");
        }
    }

    @When("^Update PEP and PEP type values of associated party$")
    public void updatePepAndPepTypeValuesOfAssociatedParty() throws Throwable {
        for (int i = 1; i <= 2; i++) {
            Element.scrolldown();
            Element.click(By.xpath(
                    "(//td[@class='ASSOCIATED_PARTY_NAME sorting_1']//a)[" + i + "]"), "customer");
            Element.click(AllDisclosuresPage.editPep, "Edit");
            Element.scrolldown();
            if (i == 1) {
                Element.select(driver.findElement(
                        By.xpath("//select[@name='ASSOC_PARTY_PEP_FLAG']")), "PEP", "Yes");
                Element.select(driver.findElement(
                        By.xpath("//select[@name='ASSOC_PARTY_PEP_TYPE']")), "PEPType", "Domestic");
                Element.click(By.xpath("(//span[contains(text(),'Save')])[2]"), "Save");
                Element.click(AllDisclosuresPage.editPep, "Edit");
                String selectedPepFlagText = driver.findElement(
                        By.xpath("//select[@name='ASSOC_PARTY_PEP_FLAG']//option[@selected]"))
                        .getText();
                Constants.pep = selectedPepFlagText;
                Constants.pepType = "Domestic";
                Element.click(AllCasesPage.buttonCancel, "Cancel");
                Element.click(AllCasesPage.buttonBack, "back");
            } else if (i == 2) {
                Element.select(driver.findElement(
                        By.xpath("//select[@name='ASSOC_PARTY_PEP_FLAG']")), "PEP", "Yes");
                Element.select(driver.findElement(
                        By.xpath("//select[@name='ASSOC_PARTY_PEP_TYPE']")), "PEPType", "Overseas");
                Element.click(By.xpath("(//span[contains(text(),'Save')])[2]"), "Save");
                Element.click(AllDisclosuresPage.editPep, "Edit");
                String selectedPepFlagText1 = driver.findElement(By.xpath("//select[@name='ASSOC_PARTY_PEP_FLAG']//option[@selected]"))
                        .getText();
                Constants.pep1 = selectedPepFlagText1;
                Constants.pepType1 = "Overseas";
                Element.click(AllCasesPage.buttonCancel, "Cancel");
                Element.click(AllCasesPage.buttonBack, "back");
            } else {
                break;
            }
        }
    }

    @Then("^Select \"([^\"]*)\" as PEP and \"([^\"]*)\" as PEP type and verify error message$")
    public void selectAsPepAndAsPepTypeAndVerifyErrorMessage(String pep, String pepType) throws Throwable {
        Element.select(AllDisclosuresPage.dropdownPep, "Select_PEP", pep);
        Element.select(AllDisclosuresPage.dropdownPepType, "PEPType", pepType);
        Element.click(AllDisclosuresPage.buttonClose, "Close");
    }

    @When("^My Open Cases status \"([^\"]*)\"$")
    public void myOpenCasesStatus(String value) throws Throwable {
        if (Element.isDisplayed(AllCasesPage.inputCaseId)) {
            Element.enterText(AllCasesPage.inputCaseId, "CaseID", "c%");
            Element.click(AllCasesPage.searchButton, "search");
        }
        if (Element.isDisplayed(CustomersPage.tabAssociatedInformation)) {
            Element.scrolldown();
            Element.click(CustomersPage.tabCases, "Cases");
        }
        Element.click(HomePage.tabMyOpenCases, "Cases");
        Element.enterText(AllCasesPage.inputStatusDropdown, "status", value);
        Element.clickEnter(AllCasesPage.inputStatusDropdown);
        Thread.sleep(2500);
        try {
            String text = Element.getText(AllAlertsPage.tableCellStatus);
            assertTrue(text.equals(value));
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    @Then("^Verify My Open Cases status dropdown values$")
    public void verifyMyOpenCasesStatusDropdownValues() throws Throwable {
        if (!Element.isDisplayed(AllCasesPage.dropdownStatus)) {
            Element.click(AllCasesPage.plusButtonSupplementaryAttributes, "Supplementary");
        }
        String[] expectedValues = {"", "AML Decision Complete - Closed",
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
                "Terminate Review", "Under Investigation"};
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
                assertTrue(false);
            }
        }
    }

    @Then("^Select \"([^\"]*)\" as PEP and \"([^\"]*)\" as PEP Type$")
    public void selectValueAsPepAndValueAsPepType(String pep, String pepType) throws Throwable {
        Element.click(AllDisclosuresPage.editPep, "Edit PEP");
        Element.select(AllDisclosuresPage.dropdownPep, "Select_PEP", pep);
        Constants.pep = pep;
        Element.select(AllDisclosuresPage.dropdownPepType, "PEPType", pepType);
        Constants.pepType = pepType;
        Element.click(AllDisclosuresPage.buttonSave, "Save");
    }

    @Then("^Verify assigned to \"([^\"]*)\"$")
    public void verifyAssignedTo(String userName) throws Throwable {
        Element.scrolldown();
        Element.click(CaseDetailsPage.expandCaseManagement, "Case Management");
        String text = Element.getText(CaseDetailsPage.assignedTo);
        Assert.assertEquals(userName, text);
    }

    @Then("^Verify \"([^\"]*)\",\"([^\"]*)\" is present in consent dropdown$")
    public void verifyValueIsPresentInConsentDropdown(String consentValue1, String consentValue2) throws Throwable {
        Element.scrolldown();
        Element.scrolldown();
        boolean consent = Element.isDisplayed(AllCasesPage.tableHeaderConsent);
        Assert.assertTrue(consent);
        Element.click(AllCasesPage.dropdownButtonConsent, "ddn_btn");
        List<WebElement> list = Element.getListOfAllElements(AllCasesPage.dropdownConsentValues);
        String[] values = {consentValue1, consentValue2};
        for (int i = 0; i < list.size(); i++) {
            if (!list.get(i).getText().equals(values[i])) {
                Assert.assertTrue(false);
            }
        }
    }

    @When("^Navigate To alerts tab on customer page$")
    public void navigateToAlertsTab() throws Throwable {
        Element.click(AllCasesPage.tabAlerts, "Alert tab");
        Element.scrollUp();
        Element.scrollUp();
    }

    @When("^Navigate to Current Alerts tab$")
    public void navigateToCurrentAlertsTab() throws Throwable {
        Element.scrolldown();
        Element.click(AllCasesPage.tabCurrentAlert, "Tab Current Alert");
    }

    @Then("^Verify Case Audit Log \"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\"$")
    public void verifyCaseAuditLog(String action, String comment, String performedBy, String cellFrom, String cellTo,
                                   String reason) throws Throwable {
        if (Element.isDisplayed(AllCasesPage.imgButtonGoBackToCase)) {
            Element.click(AllCasesPage.imgButtonGoBackToCase, "case");
        }
        if (Element.isDisplayed(AllDisclosuresPage.tableColumnCaseId)) {
            Element.click(AllDisclosuresPage.tableColumnCaseId, "id");
        }
        Element.click(AllCasesPage.tabAudit, "Audit");
        Element.click(AllDisclosuresPage.buttonSearch, "search");
        Element.scrolldown();
        SimpleDateFormat formatter = new SimpleDateFormat("dd/MM/yyyy");
        Date date = new Date();
        String text1 = Element.getText(AllDisclosuresPage.tableCellAction);
        String text3 = Element.getText(AllDisclosuresPage.tableCellComment);
        String text4 = Element.getText(AllDisclosuresPage.tableCellPerformedBy);
        String text5 = Element.getText(AllDisclosuresPage.tableCellFrom);
        String text6 = Element.getText(AllDisclosuresPage.tableCellTo);
        String text7 = Element.getText(AllDisclosuresPage.tableCellReason);
        String CaseDate = Element.getText(AllDisclosuresPage.tableCellDate);
        assertTrue(CaseDate.contains(formatter.format(date)));
        if (action.equalsIgnoreCase(Element.getText(AllDisclosuresPage.tableCellAction))
                || Element.getText(AllDisclosuresPage.tableCellAction).equalsIgnoreCase(Constants.alertAction)) {
            Allure.step("Case Audit correct action is displayed");
        } else {
            fail("Case Audit correct action is not displayed");
        }
        if (comment.equals("Close Case ")) {
            comment = comment + Constants.caseId + ".";
        }
        if (Element.getText(AllDisclosuresPage.tableCellPerformedBy).equalsIgnoreCase(Constants.currentUsername)
                || performedBy.equalsIgnoreCase(Element.getText(AllDisclosuresPage.tableCellPerformedBy))) {
            Allure.step("Case Audit correct user is displayed");
        } else {
            fail("Case Audit correct user is not displayed");
        }
        assertEquals(cellFrom, Element.getText(AllDisclosuresPage.tableCellFrom));
        assertEquals(cellTo, Element.getText(AllDisclosuresPage.tableCellTo));
        assertEquals(reason, Element.getText(AllDisclosuresPage.tableCellReason));
        Element.click(AllDisclosuresPage.applicationBackArrow, "Back");
    }

    @When("^Consent assumed$")
    public void consentAssumed() throws Throwable {
        if (!Element.isDisplayed(AllCasesPage.buttonConsentAssumed)) {
            try {
                Element.click(AllCasesPage.tableColumnCaseId, "caseID");
            } catch (Exception e) {
                e.printStackTrace();
                Element.click(HomePage.buttonBack, "Back");
            }
        }
        Element.click(AllCasesPage.buttonConsentAssumed, "Consent_Assumed");
        Element.enterText(NCADisclosureManagementPage.textComment, "Comment", "Automation Test");
        Element.javaScriptClick(NCADisclosureManagementPage.buttonSave, "Save");
        Element.verifyTextContains(AllCasesPage.labelSuccessMessage, "Success Message",
                "CFG-20009 - Workflow action completed.");
    }

    @When("^Consent granted$")
    public void consentGranted() throws Throwable {
        if (!Element.isDisplayed(AllCasesPage.buttonConsentGranted)) {
            try {
                Element.click(AllCasesPage.tableColumnCaseId, "caseID");
            } catch (Exception e) {
                e.printStackTrace();
                Element.click(HomePage.buttonBack, "Back");
            }
        }
        Element.click(AllCasesPage.buttonConsentGranted, "Consent_Granted");
        Element.enterText(NCADisclosureManagementPage.textComment, "Comment", "Automation Test");
        Element.javaScriptClick(NCADisclosureManagementPage.buttonSave, "Save");
    }

    @When("^Consent refused$")
    public void consentRefused() throws Throwable {
        if (!Element.isDisplayed(AllCasesPage.buttonConsentRefused)) {
            try {
                Element.click(AllCasesPage.tableColumnCaseId, "caseID");
            } catch (Exception e) {
                e.printStackTrace();
                Element.click(HomePage.buttonBack, "Back");
            }
        }
        Element.click(AllCasesPage.buttonConsentRefused, "Consent_Refused");
        Element.enterText(NCADisclosureManagementPage.textComment, "Comment", "Automation Test");
        Element.javaScriptClick(NCADisclosureManagementPage.buttonSave, "Save");
    }

    @When("^Order received$")
    public void orderReceived() throws Throwable {
        if (!Element.isDisplayed(AllCasesPage.buttonOrderReceived)) {
            try {
                Element.click(AllCasesPage.tableColumnCaseId, "caseID");
            } catch (Exception e) {
                e.printStackTrace();
                Element.click(HomePage.buttonBack, "Back");
            }
        }
        Element.click(AllCasesPage.buttonOrderReceived, "Order_Received");
        Element.enterText(NCADisclosureManagementPage.textComment, "Comment", "Automation Test");
        Element.javaScriptClick(NCADisclosureManagementPage.buttonSave, "Save");
    }

    @When("^Manage customers$")
    public void manageCustomers() throws Throwable {
        if (!Element.isDisplayed(AllCasesPage.buttonManageCustomer)) {
            Element.scrolldown();
            Element.javaScriptClick(AllAlertsPage.tableCellCaseId, "case");
        }
        Constants.alertAction = "Manage Customer(s)";
        Element.click(AllCasesPage.buttonManageCustomer, "Manage Customer");
        Element.selectByIndex(NCADisclosureManagementPage.dropdownReason, "Reason", 1);
        Element.enterText(NCADisclosureManagementPage.textComment, "Comment", "Testing Practice");
        Element.selectByIndex(AllCasesPage.dropdownCustomerManagementCategory, "Comment", 1);
        Element.javaScriptClick(NCADisclosureManagementPage.buttonSave, "Save");
    }

    @Then("^Manage customer\\(s\\)\"([^\"]*)\",\"([^\"]*)\"$")
    public void manageCustomersParametrized(String dropdownCustomerManagementCategory, String comment) throws Throwable {
        if (!Element.isDisplayed(AllCasesPage.buttonManageCustomer)) {
            Element.scrolldown();
            Element.javaScriptClick(AllAlertsPage.tableCellCaseId, "case");
        }
        Constants.alertAction = "Manage Customer(s)";
        Element.click(AllCasesPage.buttonManageCustomer, "Manage Customer");
        Element.selectByIndex(NCADisclosureManagementPage.dropdownReason, "Reason", 1);
        Element.enterText(NCADisclosureManagementPage.textComment, "Comment", comment);
        Element.select(AllCasesPage.dropdownCustomerManagementCategory, "Comment",
                dropdownCustomerManagementCategory);
        Element.javaScriptClick(NCADisclosureManagementPage.buttonSave, "Save");
    }

    @When("^QA completed$")
    public void qaCompleted() throws Throwable {
        if (Constants.currentUserRole.equals("QualityCheckingUK") || Constants.currentUserRole.equals("QAUK")) {
            if (Element.isDisplayed(AllAlertsPage.buttonQaCompleted)) {
                try {
                    Element.click(AllAlertsPage.buttonQaCompleted, "QA Completed");
                    Element.enterText(AllAlertsPage.textAreaComment, "Comments", "Automation Test");
                    Element.click(AllAlertsPage.buttonSave, "Save Button");
                } catch (Exception e) {
                    e.printStackTrace();
                }
            } else {
                fail("QA Review button not shown to the user");
            }
        } else {
            if (!Element.isDisplayed(AllAlertsPage.buttonQaReview)) {
                Allure.step("QA Review button not shown to the user " + Constants.currentUserRole);
            } else {
                fail("QA Review button shown to the user");
            }
        }
    }

    @Then("^Verify error msg for QA Review$")
    public void verifyErrorMsgForQaReview() throws Throwable {
        Element.click(AllAlertsPage.buttonQaReview, "QA Review ");
        String text = Element.getText(HistoricAlertsPage.error);
        if (!text.contains(Constants.QAReview)) {
            Assert.assertTrue(false);
        }
    }

    @Then("^Verify case status \"([^\"]*)\"$")
    public void verifyCaseStatus(String status) throws Throwable {
        if (!Element.isDisplayed(AllCasesPage.labelKeyActionCaseStatus)) {
            Element.click(AllCasesPage.imgButtonGoBackToCase, "Case");
        }
        String text = Element.getText(AllCasesPage.labelKeyActionCaseStatus);
        String[] split = text.split(":");
        String extractedStatus = split[0].trim();
        if (extractedStatus.contains(status) || extractedStatus.equalsIgnoreCase(status)) {
            Allure.step("Case Status is displayed with Expected value");
        } else {
            fail(extractedStatus + "Case Status is not displayed with Expected value" + status);
        }
    }

    @Then("^Verify cancel in Customer Decision Complete \\(All Maintained\\)$")
    public void verifyCancelInCustomerDecisionCompleteAllMaintained() throws Throwable {
        Element.click(AllCasesPage.buttonCustomerDecisionCompleteAllMaintained,
                "Button_Customer_Decision_Complete_All_Maintained");
        Element.enterText(AllAlertsPage.textAreaComment, "Comments", "Test");
        Element.click(AllCasesPage.buttonCancel, "Canxel Button");
    }

    @Then("^Verify reason \"([^\"]*)\"$")
    public void verifyReason(String actual) throws Throwable {
        Element.click(AllCasesPage.buttonCustomerDecisionCompleteAllMaintained,
                "Button_Customer_Decision_Complete_All_Maintained");
        String expected = Element.getSelectedDropdownValue(AllCasesPage.dropdownReason);
        assertTrue(expected.contains(actual));
        Element.click(AllCasesPage.buttonCancel, "Canxel Button");

    }

    @When("^Customer Decision Complete \\(All Maintained\\)$")
    public void customerDecisionCompleteAllMaintained() throws Throwable {
        Element.click(AllCasesPage.buttonCustomerDecisionCompleteAllMaintained,
                "Button_Customer_Decision_Complete_All_Maintained");
        Element.enterText(AllAlertsPage.textAreaComment, "Comments", "Test");
        Element.click(AllAlertsPage.buttonSave, "Save Button");
    }

    @Then("^Verify Customer Management Not Reviewed button$")
    public void verifyCustomerManagementNotReviewedButton() throws Throwable {
        assertTrue(Element.isDisplayed(AllCasesPage.buttonCustomerManagementNotReviewed));
    }

    @Then("^Verify Customer Management Not Reviewed dropdown values and cancel$")
    public void verifyCustomerManagementNotReviewedDropdownValuesAndCancel() throws Throwable {
        Element.click(AllCasesPage.buttonCustomerManagementNotReviewed, "Button_Customer_Management_not_Retrieved");
        List<String> Expected = Arrays.asList("Customer review not completed - referred to other Business Unit",
                "Customer review not completed - not within current risk appetite or guidelines",
                "Customer review not completed - review or exit already underway",
                "Other");
        List<WebElement> dropdownReason = driver.findElements(By.xpath("//select[@name='REASON_CODE']//option"));
        for (WebElement text : dropdownReason) {
            String actual = text.getText();
            if (Expected.contains(actual)) {
                //empty block
            } else {
                assertFalse("Option not found =" + actual, true);
            }
        }
        Element.click(AllCasesPage.buttonCustomerManagementNotReviewed, "Button_Customer_Management_not_Retrieved");
        Element.enterText(AllAlertsPage.textAreaComment, "Comments", "Automation Test");
        Element.click(AllCasesPage.buttonCancel, "cancel Button");
    }

    @When("^Customer Management Not Reviewed$")
    public void customerManagementNotReviewed() throws Throwable {
        if (Element.isDisplayed(AllCasesPage.buttonCustomerManagementNotReviewed)) {
            Element.click(AllCasesPage.buttonCustomerManagementNotReviewed, "Button_Customer_Management_not_Retrieved");
            Element.enterText(AllAlertsPage.textAreaComment, "Comments", "Automation Test");
            Element.click(AllAlertsPage.buttonSave, "Save Button");
        } else {
            fail("CustomerManagementNotReviewed is not displayed");
        }
    }

    @Then("^Verify \"([^\"]*)\" reason is present$")
    public void verifyReasonIsPresent(String actual) throws Throwable {
        if (actual.contains("Pending Sign Off")) {
            Element.click(AllCasesPage.buttonPendingSignOff, "Button_PendingSignOff");
        } else if (actual.contains("Sign Off Completed")) {
            Element.click(AllCasesPage.buttonSignOffCompleted, "Button_SignOffCompleted");
        }
        String Reason = Element.getSelectedDropdownValue(AllCasesPage.dropdownReason);
        assertEquals(Reason, actual);
    }

    @Then("^Verify Pending Sign Off cancel button$")
    public void verifyPendingSignOffCancelButton() throws Throwable {
        Element.click(AllCasesPage.buttonPendingSignOff, "Button_PendingSignOff");
        Element.enterText(AllAlertsPage.textAreaComment, "Comments", "Automation Test");
        Element.click(AllCasesPage.buttonCancel, "Cancel Button");
    }

    @When("^Pending Sign Off$")
    public void pendingSignOff() throws Throwable {
        Element.click(AllCasesPage.buttonPendingSignOff, "Button_PendingSignOff");
        Element.enterText(AllAlertsPage.textAreaComment, "Comments", "Automation Test");
        Element.click(AllCasesPage.buttonSaveSpan, "Save Button");
    }

    @Then("^Verify Sign Off Completed cancel button$")
    public void verifySignOffCompletedCancelButton() throws Throwable {
        Element.click(AllCasesPage.buttonSignOffCompleted, "Button_SignOffCompleted");
        Element.enterText(AllAlertsPage.textAreaComment, "Comments", "Automation Test");
        Element.click(AllCasesPage.buttonCancel, "Cancel Button");
    }

    @When("^Sign Off Completed$")
    public void signOffCompleted() throws Throwable {
        Element.click(AllCasesPage.buttonSignOffCompleted, "Button_SignOffCompleted");
        Element.enterText(AllAlertsPage.textAreaComment, "Comments", "Automation Test");
        Element.click(AllCasesPage.buttonSaveSpan, "Save Button");
    }

    @Then("^Verify Create HRCM Case button is not present$")
    public void verifyCreateHrcmCaseButtonIsNotPresent() throws Throwable {
        try {
            assertFalse(Element.isDisplayed(driver.findElement(By.xpath("//*[text()='Create HRCM']"))));
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    @Then("^Verify Create Case - Manage Customer\\(s\\) button is present$")
    public void verifyCreateCaseManageCustomersButtonIsPresent() throws Throwable {
        assertTrue(Element.isDisplayed(AllAlertsPage.buttonCreateCaseManageCustomer));
    }

    @Then("^Verify Manage Customer\\(s\\) dropdown values in customer management category$")
    public void verifyManageCustomersDropdownValuesInCustomerManagementCategory() throws Throwable {
        Element.click(AllCasesPage.buttonManageCustomer, "Button_Customer_Management_not_Retrieved");
        List<String> Expected = Arrays.asList("", "Ad-hoc referral", "Adverse Media", "Business Banking referral",
                "Business Through Personal", "CPO referral", "Commercial Referral", "GFIU referral",
                "Multiple Instances of Concern (MIOC)", "Sanctions", "Single Instance of Concern");
        List<WebElement> dropdownReason = driver
                .findElements(By.xpath("//select[@name='CUSTOMER_MANAGEMENT_CATEGORY']//option"));
        for (WebElement text : dropdownReason) {
            String actual = text.getText();
            if (!Expected.contains(actual)) {
                assertFalse("Option not found ", true);
            }
        }
        Element.click(AllCasesPage.buttonManageCustomer, "CreateCase_ManageCustomer");
        Element.enterText(AllAlertsPage.textAreaComment, "Comments", "Automation Test");
        Element.selectByIndex(AllCasesPage.dropdownCustomerManagementCategory, "ddn", 1);
        Element.click(AllCasesPage.buttonCancel, "cancel Button");
    }

    @When("^Exit Confirmed$")
    public void exitConfirmed() throws Throwable {
        Element.click(AllCasesPage.buttonExitConfirmed, "Button_ExitConfirmed");
        Element.select(AllCasesPage.dropdownReason, "ddn", "Other");
        Element.enterText(AllAlertsPage.textAreaComment, "Comments", "Test");
        Element.click(AllCasesPage.buttonSaveSpan, "save Button");
    }

    @When("^Exit Not Confirmed$")
    public void exitNotConfirmed() throws Throwable {
        Element.click(AllCasesPage.buttonExitNotConfirmed, "Button_ExitNotConfirmed");
        Element.select(AllCasesPage.dropdownReason, "ddn", "");
        Element.enterText(AllAlertsPage.textAreaComment, "Comments", "Test");
        Element.click(AllCasesPage.buttonSaveSpan, "save Button");
    }

    @Then("^Verify Exit Confirmed dropdown values and cancel$")
    public void verifyExitConfirmedDropdownValuesAndCancel() throws Throwable {
        Element.click(AllCasesPage.buttonExitConfirmed, "ExitConfirmed");
        List<String> Expected = Arrays.asList("Exit confirmed - Closing the Case", "Other");
        List<WebElement> dropdownReason = driver.findElements(By.xpath("//select[@name='REASON_CODE']//option"));
        for (WebElement text : dropdownReason) {
            String actual = text.getText();
            if (Expected.contains(actual)) {
                //empty block
            } else {
                assertFalse("Option not found ", true);
            }
        }
        Element.click(AllCasesPage.buttonExitConfirmed, "ExitConfirmed");
        Element.enterText(AllAlertsPage.textAreaComment, "Comments", "Automation Test");
        Element.click(AllCasesPage.buttonCancel, "cancel Button");
    }

    @Then("^Verify Exit Not Confirmed dropdown values and cancel$")
    public void verifyExitNotConfirmedDropdownValuesAndCancel() throws Throwable {
        Element.click(AllCasesPage.buttonExitNotConfirmed, "ExitNotConfirmed");
        List<String> Expected = Arrays
                .asList("Exit Not Confirmed - Returning to the Customer Management Decisioning status", "Other");
        List<WebElement> dropdownReason = driver.findElements(By.xpath("//select[@name='REASON_CODE']//option"));
        for (WebElement text : dropdownReason) {
            String actual = text.getText();
            if (Expected.contains(actual)) {
                //empty block
            } else {
                assertFalse("Option not found ", true);
            }
        }
        Element.click(AllCasesPage.buttonExitNotConfirmed, "ExitNotConfirmed");
        Element.enterText(AllAlertsPage.textAreaComment, "Comments", "Automation Test");
        Element.click(AllCasesPage.buttonCancel, "cancel Button");
    }

    @Then("^Information Received$")
    public void informationReceived() throws Throwable {
        Element.click(AllAlertsPage.buttonInfoReceived, "Info Received");
        Element.enterText(AllAlertsPage.textAreaComment, "Comments", "Automation Test");
        Element.click(AllCasesPage.buttonSaveSpan, "save Button");
    }

    @Then("^Verify message is displayed when linking FM Alert \"([^\"]*)\"$")
    public void verifyMessageisDisplayedWhenLinkingFmAlert(String message) throws Throwable {
        Element.click(AllCasesPage.labelEntities, "Entites");
        Element.click(AllCasesPage.tabCurrentAlert, "CurrentAlert");
        Element.click(AllCasesPage.linkCurrentAlerts, "Link CurrentAlert");
        if (message.contains("Workflow action completed")) {
            Element.enterText(AllAlertsPage.inputAlertId, "AlertID", Constants.alertId);
        } else {
            Element.enterText(AllAlertsPage.inputAlertId, "AlertID", Constants.alertId1);
        }
        Element.click(AllAlertsPage.buttonSearch, "Search Button");
        Element.click(AllAlertsPage.tableCellAlertId, "AlertID");
        Element.enterText(AllAlertsPage.textAreaComment, "Comments", "Automation Test");
        Element.click(AllCasesPage.buttonSaveSpan, "save Button");
        String Message = Element.getText(AllDisclosuresPage.labelErrorMsg);
        if (message.equalsIgnoreCase(Message) || message.equalsIgnoreCase(Message)) {
            assertTrue(true);
        } else {
            assertTrue(false);
        }
    }

    @Then("^Verify case ID hyperlink working$")
    public void verifyCaseIdHyperlinkWorking() throws Throwable {
        Element.click(AllCasesPage.labelEntities, "Entites");
        Element.click(AllCasesPage.tabCurrentAlert, "CurrentAlert");
        Element.click(AllAlertsPage.tableCellAlertId, "AlertID");
        if (Element.isDisplayed(AllAlertsPage.linkAlertManagement)) {
            Element.click(AllAlertsPage.linkAlertManagement, "Alert Management");
            Element.click(driver.findElement(By.xpath("//a[@class='ab-collapse collapsed']")), "Expand People");
        }
        String caseID = Element.getText(AllAlertsPage.valueCaseId);
        assertEquals(Constants.caseId, caseID);
        Element.click(AllAlertsPage.valueCaseId, "valueCaseId");
        assertTrue(Element.isDisplayed(AllAlertsPage.linkToolbarAlertId));
        Element.click(AllAlertsPage.linkToolbarAlertId, "link_toolbar_AlertID");
        assertTrue(Element.isDisplayed(AllAlertsPage.linkToolbarAlertId));
        Element.click(AllAlertsPage.linkToolbarCaseId, "link_toolbar_CaseID");
    }

    @Then("^Link to existing case \"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\"$")
    public void linkToExistingCase(String caseId, String typeSubType, String successMessage) throws Throwable {
        Element.click(AllAlertsPage.buttonLinkToExistingCase, "Link To Existing Case");
        Element.wait(AllCasesPage.inputCaseId);
        Element.enterText(AllCasesPage.inputCaseId, "case id", caseId);
        Element.select(AllCasesPage.dropdownTypeSubType, "Type_Sub_Type", typeSubType);
        Element.click(AllAlertsPage.buttonSearch, "search");
        Element.click(AllCasesPage.tableColumnCaseId, "case id");
        Element.enterText(AllCasesPage.textAreaCommentText, "comment", "Test");
        Element.click(AllCasesPage.buttonSave, "save Button");
        String id = Element.getText(AllCasesPage.headCaseId);
        String[] split = id.split(":");
        Constants.caseId = split[2];
        Constants.caseId = Constants.caseId.startsWith(" ") ? Constants.caseId.substring(1) :
                Constants.caseId;
        Element.verifyText(AllCasesPage.labelSuccessMessage, "Success Message",
                successMessage);
    }

    @Then("^Link to current case \"([^\"]*)\"$")
    public void linkToCurrentCase(String successMessage) throws Throwable {
        Element.click(AllAlertsPage.buttonLinkToCurrentCase, "Link To Current Case");
        Element.enterText(AllAlertsPage.textAreaComment, "Comments", "Automation Test");
        Element.click(AllCasesPage.buttonSaveSpan, "save Button");
        Element.verifyText(AllCasesPage.labelSuccessMessage, "Success Message", successMessage);
    }

    @When("^Link to new case \"([^\\\"]*)\\\"$")
    public void linkToNewCase(String successMessage) throws Throwable {
        if ((Constants.alertTypeOrSubType).equalsIgnoreCase("AML - Financial Markets")) {
            Element.click(AllAlertsPage.fmBookEntityAction, "New Case");
            Element.enterText(AllAlertsPage.textAreaComment, "Comment", "Test");
            Element.click(AllDisclosuresPage.validateAndSave, "Save");
        }
        Element.click(AllAlertsPage.buttonLinkToNewCase, "New Case");
        String caseId = Element.getText(AllCasesPage.headCaseId);
        String[] split = caseId.split(":");
        Constants.caseId = split[2];
        Constants.caseId = Constants.caseId.startsWith(" ") ? Constants.caseId.substring(1) : Constants.caseId;
        Element.verifyText(AllCasesPage.labelSuccessMessage, "Success Message", successMessage);
    }

    @When("^Count search case results$")
    public void countSearchCaseResults() throws Throwable {
        for (int i = 1; i < 50; i++) {
            if (Element.isDisplayed(By.xpath("//a[@class='fg-button ui-button ui-state-default next']"))) {
                Element.click(By.xpath("//span[@title='Go To Next Page']"), "NextPage");
            } else if (Element.isDisplayed(By.xpath("//a[@class='fg-button ui-button ui-state-default next ui-state-disabled']"))) {
                break;
            }
        }
        String result = Element.getText(By.xpath("//div[@class='dataTables_info']"));
        String[] split = result.split(" ");
    }

    @When("^Link related cases \"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\"$")
    public void linkRelatedCases(String caseId, String typeSubType, String successMessage) throws Throwable {
        Element.click(AllCasesPage.imgButtonEntitiesDropdown, "Entities Tab");
        Element.click(AllCasesPage.labelRelatedCases, "Related Cases");
        Element.click(AllCasesPage.imgButtonLinkAnotherCaseToCase, "Link");
        Element.enterText(AllCasesPage.inputCaseId, "CaseID", caseId);
        Element.select(AllCasesPage.dropdownTypeSubType, "Type", typeSubType);
        Element.click(AllAlertsPage.buttonSearch, "Search");
        Element.click(AllCasesPage.tableColumnCaseId, "Case Id");
        Element.verifyText(AllCasesPage.labelSuccessMessage, "Success Message",
                successMessage);
    }

    @When("^Link current Alert \"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\"$")
    public void linkCurrentAlert(String alertId, String typeSubType, String successMessage) throws Throwable {
        Element.click(AllCasesPage.imgButtonEntitiesDropdown, "Entities Tab");
        Element.click(AllCasesPage.tabCurrentAlert, "Current Alert");
        Element.click(AllAlertsPage.imgButtonLinkCurrentAlert, "Link");
        if (alertId.equals("")) {
            Element.enterText(AllAlertsPage.inputAlertId, "AlertID", Constants.alertId);
        } else {
            Element.enterText(AllAlertsPage.inputAlertId, "AlertID", alertId);
        }
        Element.select(AllAlertsPage.dropdownTypeOrSubType, "Type", typeSubType);
        Element.click(AllAlertsPage.buttonSearch, "Search");
        Element.click(AllAlertsPage.tableCellAlertId, "Alert Id");
        Element.enterText(AllAlertsPage.textAreaComment, "Comment", "Test");
        Element.click(AllAlertsPage.buttonSave, "save");
        Element.verifyTextContains(AllCasesPage.labelSuccessMessage, "Success Message",
                successMessage);
    }

    @When("^Link created associated party to case$")
    public void linkCreatedAssociatedPartyToCase() throws Throwable {
        Element.javaScriptClick(AssociatedPartiesPage.currentAlertDropdown, "Current Alert dropdown");
        Element.waitFor(2000);
        Element.javaScriptClick(AllCasesPage.imgButtonSubjectsDropdown, "Subjects");
        Element.click(AllCasesPage.listDropdownAssociatedParties, "Other Associated Parties");
        Element.click(AllCasesPage.imgButtonLinkAssociatedPartyToCase, "Link Associated Party");
        Element.click(AssociatedPartiesPage.buttonClear, "Clear");
        Element.waitFor(2000);
        Element.enterText(CustomersPage.searchByTaxNumber, "TaxNumber", Constants.taxNo);
        Element.click(AssociatedPartiesPage.buttonSearch, "Search");
        String text = Element.getText(AssociatedPartiesPage.tableCellName);
        if (Constants.mainSubject.equals("")) {
            if (text.contains("Select")) {
                Constants.mainSubject = text.split(":")[1].trim();
            } else {
                Constants.mainSubject = text.trim();
            }
        }
        Element.click(AssociatedPartiesPage.tableCellName, "Associated_PartyName");
        String selectCase = AllCasesPage.selectCase.replaceAll("X", Constants.getCaseId());
        Element.click(By.xpath(selectCase), "selectCase");
        Element.waitFor(2000);
        Element.javaScriptClick(AllCasesPage.imgButtonSubjectsDropdown, "Subjects");
        Element.click(AllCasesPage.listDropdownAssociatedParties, "Other Associated Parties");
        Element.click(AllCasesPage.imgButtonLinkAssociatedPartyToCase, "Link Associated Party");
        Element.click(AssociatedPartiesPage.buttonClear, "Clear");
        Element.waitFor(2000);
        Element.enterText(CustomersPage.searchByTaxNumber, "TaxNumber", Constants.taxNo);
        Element.click(AssociatedPartiesPage.buttonSearch, "Search");
        if (Constants.mainSubject.equals("")) {
            if (text.contains("Select")) {
                Constants.mainSubject = text.split(":")[1].trim();
            } else {
                Constants.mainSubject = text.trim();
            }
        }
        Element.click(AssociatedPartiesPage.tableCellName, "Associated_PartyName");
    }

    @Then("^Verify whether \"([^\\\"]*)\" is present$")
    public void verifyWhetherKeyActionIsPresent(String keyAction) {
        Element.waitFor(2000);
        String keyActionStatus = AllDisclosuresPage.keyActionStatus.replaceAll("X", keyAction);
        By expectedKeyAction = By.xpath(keyActionStatus);
        if (!Element.isDisplayed(expectedKeyAction)) {
            Element.click(AllDisclosuresPage.applicationBackArrow, "Application back");
        }
        Element.waitFor(2000);
        if (Element.isDisplayed(expectedKeyAction)) {
            Allure.step(keyAction + " key action is displayed");
        } else {
            fail(keyAction + " key action not displayed");
        }
    }

    @Then("^Verify the action comment fields \"([^\\\"]*)\"$")
    public void actionCommentFields(String keyAction) {
        String keyActionStatus = AllDisclosuresPage.keyActionStatus.replaceAll("X", keyAction);
        By expectedKeyAction = By.xpath(keyActionStatus);
        Element.click(expectedKeyAction, "Key action");
        Element.waitFor(1000);
        if (Element.isDisplayed(AllDisclosuresPage.actionCommentSection)) {
            Allure.step("Action comment section is displayed");
            Element.isDisplayed(AllDisclosuresPage.actionLabel);
            Element.isDisplayed(AllDisclosuresPage.reasonLabel);
            Element.isDisplayed(AllDisclosuresPage.commentLabel);
            Element.isDisplayed(AllDisclosuresPage.cancelLabel);
            Element.isDisplayed(AllDisclosuresPage.saveLabel);
        } else {
            fail("Action comment section is not displayed");
        }
        Element.isDisplayed(AllDisclosuresPage.cutomerManKeyActionLabel);
        Element.isDisplayed(AllDisclosuresPage.customerReviewNotComplete);
        Element.isDisplayed(AllDisclosuresPage.customerReviewNotCompleteNotWithInCurrent);
        Element.isDisplayed(AllDisclosuresPage.customerReviewNotCompleteREviewOrExist);
        Element.isDisplayed(AllDisclosuresPage.customerReviewOther);
    }

    @Then("^Verify the cancel functionality of action comment \"([^\\\"]*)\"$")
    public void cancelFunctionalityActionComment(String keyAction) {
        Element.enterText(AllDisclosuresPage.enterComment, "enter action comment", "Test");
        Element.click(AllDisclosuresPage.cancelLabel, "Cancel");
        String keyActionToCheck = AllDisclosuresPage.keyActionStatus.replaceAll("X", keyAction);
        By expectedKeyActionToCheck = By.xpath(keyActionToCheck);
        Element.isDisplayed(expectedKeyActionToCheck);
        Element.click(expectedKeyActionToCheck, "KeyAction");
    }

    @When("^Fill mandatory action comment fields and click on save \"([^\\\"]*)\", \"([^\\\"]*)\", \"([^\\\"]*)\"$")
    public void fillMandatoryActionCommentFields(String reason, String keyAction, String category) {
        String keyActionStatus = AllDisclosuresPage.keyActionStatus.replaceAll("X", keyAction);
        By expectedKeyAction = By.xpath(keyActionStatus);
        if (Element.isDisplayed(expectedKeyAction)) {
            Element.click(expectedKeyAction, "Key action");
            Element.waitFor(1000);
        }
        Element.enterText(AllDisclosuresPage.enterComment, "enter action comment", "Test");
        if (!category.equals("")) {
            if (category.contains("Day")) {
                Element.select(AllDisclosuresPage.pendingPeriod, "Pending Period", category);
            } else {
                Element.select(AllDisclosuresPage.customerManagementCategory, "Customer Category", category);
            }
        }
        Element.click(AllDisclosuresPage.buttonSave, "Save");
    }

    @Then("^Verify case audit log details \"([^\\\"]*)\", \"([^\\\"]*)\", \"([^\\\"]*)\", \"([^\\\"]*)\"$")
    public void verifyCaseAuditLogDetails(String reason, String keyAction, String fromStatus, String toStatus) {
        Element.click(AllCasesPage.tabAudit, "Audit");
        Element.waitFor(2000);
        Element.click(AllDisclosuresPage.actionToDate, "Action To date");
        Element.click(AllDisclosuresPage.buttonToday, "Today Button");
        String column = "Date,Action,Comment,PerformedBy,FromStatus,ToStatus,Reason";
        Element.click(AllDisclosuresPage.buttonSearch, "search");
        Element.waitFor(1000);
        Element.scrolldown();
        String[] columnArray = column.split(",");
        List<String> columnHeader = new ArrayList<>(Arrays.asList(columnArray));
        List<WebElement> getColumnHeader = driver.findElements(
                getByFromElement(AllDisclosuresPage.getAuditLogColumnHeader));
        List<String> getColumnHeaderText = new ArrayList<String>();
        for (WebElement getName : getColumnHeader) {
            String name = getName.getText().split("&")[0];
            if (name.contains("Date")) {
                name = name.split(" ")[0];
            }
            getColumnHeaderText.add(name.replaceAll("\\s", ""));
        }
        boolean columnCompare = getColumnHeaderText.equals(columnHeader);
        if (columnCompare) {
            Allure.step("column headers are like expected");
        } else {
            fail("column headers are not like expected");
        }
        LocalDate currentDate = LocalDate.now();
        DateTimeFormatter formatter = DateTimeFormatter.ofPattern("dd/MM/yyyy");
        String date = currentDate.format(formatter);
        Constants.ActionDate = date;
        if (Element.getText(AllDisclosuresPage.tableCellDate).contains(date)) {
            Allure.step(
                    Element.getText(AllDisclosuresPage.tableCellDate) + " Date column in audit log verified");
        } else {
            fail("Date column in audit log is not same as expected");
        }
        if (Element.getText(AllDisclosuresPage.tableCellAction).equalsIgnoreCase(keyAction)) {
            Allure.step(
                    Element.getText(AllDisclosuresPage.tableCellAction) + " Key action in audit log verified");
        } else {
            fail("Key action in audit log is not same as expected");
        }
        String comment = keyAction + ". User Comment: " + "Test";
        if ((Element.getText(AllDisclosuresPage.tableCellComment)).equalsIgnoreCase(comment)) {
            Allure.step(
                    Element.getText(AllDisclosuresPage.tableCellComment) + " Review comment in audit log verified");
        } else {
            fail("Review comment in audit log is not same as expected");
        }
        if ((Element.getText(AllDisclosuresPage.tableCellPerformedBy)).equalsIgnoreCase(Constants.currentUsername)) {
            Allure.step(Element.getText(AllDisclosuresPage.tableCellPerformedBy)
                    + " Performent by in audit log verified");
        } else {
            fail("Performed by column in audit log is not same as expected");
        }
        if ((Element.getText(AllDisclosuresPage.tableCellFrom)).equalsIgnoreCase(fromStatus)
                & ((Element.getText(AllDisclosuresPage.tableCellTo)).equalsIgnoreCase(toStatus))) {
            Allure.step("From status and To status verified: " + fromStatus + " " + toStatus);
        } else {
            fail("From status and To status in audit log is not same as expected");
        }
        String reasonUi = Element.getText(AllDisclosuresPage.tableCellReason);
        String resonExpected = reason;
        reasonUi = reasonUi.replaceAll("[^a-zA-Z0-9\\s]", "");
        resonExpected = resonExpected.replaceAll("[^a-zA-Z0-9\\s]", "");
        if (reasonUi.equalsIgnoreCase(resonExpected)) {
            Allure.step(Element.getText(AllDisclosuresPage.tableCellReason) + "Reason in audit log verified");
        } else {
            fail("Reason column in audit log is not same as expected");
        }
    }

    @Then("^Verify whether Alert status is displayed as linked$")
    public void verifyAlertStatus() {
        Element.click(AllDisclosuresPage.goToAlertDetails, "Go to alert");
        if (Element.isDisplayed(AllDisclosuresPage.alertLinkedStatus)) {
            Allure.step("Alert status is displayed as Linked as expected");
        } else {
            fail("Alert status is not displayed as Linked as expected");
        }
    }

    @When("^Navigate to disclosure details from Alert details screen$")
    public void navigateToDisclosureDetailsFromAlertDetailsScreen() {
        Element.click(AllDisclosuresPage.goToCaseDetails, "Case details");
        Element.waitFor(1000);
        Element.click(AllDisclosuresPage.contentDropdown, "Content Dropdown");
        Element.click(AllDisclosuresPage.disclosureLink, "Go to disclosure");
        Element.waitFor(1000);
        Element.click(AllDisclosuresPage.editDisclosure, "Edit Disclosure");
        Element.click(AllDisclosuresPage.viewDisclosure, "View Disclosure");
        Element.waitFor(1000);
    }

    @When("^Manually submit disclosure \"([^\\\"]*)\"$")
    public void manuallySubmitDisclosure(String successMessage) {
        Element.waitFor(1000);
        Element.click(AllDisclosuresPage.sumbitDisclosure, "Manually Submit Disclosure");
        Element.click(AllDisclosuresPage.manuallySubmitFile, "Manually Submit Disclosure");
        Element.click(AllDisclosuresPage.buttonConfirmDelete, "Confirm");
        Element.verifyText(AllDisclosuresPage.labelSuccessMessage, "Success Message", successMessage);
    }

    @When("^Save Alert ID, case ID, disclosure ID, action date in JSON into folder \"([^\\\"]*)\"$")
    public void saveAlertIdCaseIdDisclosureIdActionDateInJsonToFolder(String folderName) throws IOException {
        String projectPath = System.getProperty("user.dir");
        String relativePath = "\\src\\test\\resources\\testDataResources";
        String fullPath = projectPath + relativePath + "\\" + folderName + "\\data.json";
        JSONObject jsonObject = new JSONObject();
        jsonObject.put("AlertID", Constants.alertId);
        jsonObject.put("CaseID", Constants.caseId);
        jsonObject.put("DisclosureID", Constants.disclosureId);
        jsonObject.put("TaxNo", Constants.taxNo);
        jsonObject.put("ActionDate", Constants.ActionDate);
        Path path = Paths.get(fullPath);
        FileWriter fileWriter = new FileWriter(path.toFile());
        try {
            BufferedWriter bufferedWriter = new BufferedWriter(fileWriter);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    @When("^Navigate to content -> disclosures from case details$")
    public void navigateToContentDisclosuresFromCaseDetails() {
        Element.click(AllDisclosuresPage.contentDropdown, "Content Dropdown");
        Element.click(AllDisclosuresPage.disclosureLink, "Go to disclosure");
        Element.waitFor(1000);
    }

    @Then("^Click on Update SAR ID and complete the workflow \"([^\\\"]*)\", \"([^\\\"]*)\"$")
    public void updateSarIdAndWorkflow(String sarId, String successMessage) {
        Element.click(AllDisclosuresPage.tableCellUpdateSarId, "SAR Id");
        Element.enterText(NCADisclosureManagementPage.inputUrn, "URN", sarId);
        Element.javaScriptClick(NCADisclosureManagementPage.buttonSave, "Save");
        Element.waitFor(1000);
    }

    @Then("^Verify case audit log details post update \"([^\\\"]*)\", \"([^\\\"]*)\", \"([^\\\"]*)\", \"([^\\\"]*)\", \"([^\\\"]*)\", \"([^\\\"]*)\"$")
    public void verifyCaseAuditLogDetailsPostUpdate(String reason, String keyAction, String folderName, String fromStatus, String toStatus, String comment) throws IOException {
        Element.click(AllCasesPage.tabAudit, "Audit");
        Element.waitFor(2000);
        Element.click(AllDisclosuresPage.actionToDate, "Action To date");
        Element.click(AllDisclosuresPage.buttonToday, "Today Button");
        String column = "Date,Action,Comment,PerformedBy,FromStatus,ToStatus,Reason";
        Element.click(AllDisclosuresPage.buttonSearch, "search");
        Element.waitFor(1000);
        Element.scrolldown();
        String[] columnArray = column.split(",");
        List<String> columnHeader = new ArrayList<>(Arrays.asList(columnArray));
        List<WebElement> getColumnHeader = driver.findElements(getByFromElement(AllDisclosuresPage.getAuditLogColumnHeader));
        List<String> getColumnHeaderText = new ArrayList<String>();
        for (WebElement getName : getColumnHeader) {
            String name = getName.getText().split("&")[0];
            if (name.contains("Date")) {
                name = name.split(" ")[0];
            }
            getColumnHeaderText.add(name.replaceAll("\\s", ""));
        }
        boolean columnCompare = getColumnHeaderText.equals(columnHeader);
        if (columnCompare) {
            Allure.step("column headers are like expected");
        } else {
            fail("column headers are not like expected");
        }
        String filePath = getTestDataJsonPath(folderName);
        JsonNode jsonNode = readJsonFile(filePath);
        if (Element.getText(AllDisclosuresPage.tableCellAction).equalsIgnoreCase(keyAction)) {
            Allure.step(
                    Element.getText(AllDisclosuresPage.tableCellAction) + " Key action in audit log verified");
        } else {
            fail("Key action in audit log is not same as expected");
        }
        if ((Element.getText(AllDisclosuresPage.tableCellComment)).equalsIgnoreCase(comment)) {
            Allure.step(
                    Element.getText(AllDisclosuresPage.tableCellComment) + " Review comment in audit log verified");
        } else {
            fail("Review comment in audit log is not same as expected");
        }
        if ((Element.getText(AllDisclosuresPage.tableCellFrom)).equalsIgnoreCase(fromStatus)
                & ((Element.getText(AllDisclosuresPage.tableCellTo)).equalsIgnoreCase(toStatus))) {
            Allure.step("From status and To status verified: " + fromStatus + " " + toStatus);
        } else {
            fail("From status and To status in audit log is not same as expected");
        }
        String reasonUi = Element.getText(AllDisclosuresPage.tableCellReason);
        String resonExpected = reason;
        reasonUi = reasonUi.replaceAll("[^a-zA-Z0-9\\s]", "");
        resonExpected = resonExpected.replaceAll("[^a-zA-Z0-9\\s]", "");
        if (reasonUi.equalsIgnoreCase(resonExpected)) {
            Allure.step(Element.getText(AllDisclosuresPage.tableCellReason) + "Reason in audit log verified");
        } else {
            fail("Reason column in audit log is not same as expected");
        }
    }

    @Then("^Verify previous and previous previous status from cases table$")
    public void verifyPreviousAndPreviousPreviousStatusFromCasesTable() throws ClassNotFoundException, IOException, SQLException {
        String sqlQuery = "Select PREV_STATUS_CODE, PREV_PREV_STATUS_CODE From CASES Where Case_Identifier='X'";
        sqlQuery = sqlQuery.replaceAll("X", Constants.getCaseId());
        Connection connection = connectToDB();
        Statement statement = connection.createStatement();
        ResultSet resultSet = statement.executeQuery(sqlQuery);
        while (resultSet.next()) {
            String previousStatus = resultSet.getString("PREV_STATUS_CODE");
            String previousPreviousStatus = resultSet.getString("PREV_PREV_STATUS_CODE");
        }
    }

    @Then("^Click Edit button and click Rework button to complete workflow \"([^\\\"]*)\"$")
    public void reworkDisclosure(String successMessage) {
        Element.click(AllDisclosuresPage.editButton, "Edit");
        Element.click(AllDisclosuresPage.reworkButton, "Rework");
        Element.enterText(AllDisclosuresPage.disclosureComment, "ReworkComment", "Test");
        Element.javaScriptClick(NCADisclosureManagementPage.buttonSave, "Save");
        Element.waitFor(1000);
    }

    @Then("^Click Rework button$")
    public void clickReworkButton() {
        Element.waitFor(1000);
        Element.click(AllDisclosuresPage.reworkButton, "Rework");
    }

    @Then("^Verify whether \"([^\\\"]*)\" is not displayed$")
    public void verifyWhetherKeyActionIsNotPresent(String keyAction) {
        Element.waitFor(2000);
        String keyActionStatus = AllDisclosuresPage.keyActionStatus.replaceAll("X", keyAction);
        By expectedKeyAction = By.xpath(keyActionStatus);
        if (!Element.isDisplayed(expectedKeyAction)) {
            Element.click(AllDisclosuresPage.applicationBackArrow, "Application back");
        }
        Element.waitFor(2000);
        if (Element.isDisplayed(expectedKeyAction)) {
            fail(keyAction + " key action is displayed");
        } else {
            Allure.step(keyAction + " key action is not displayed as expected");
        }
    }

    @Then("^Link card to case$")
    public void linkCardToCase() {
        Element.waitFor(2000);
        Element.javaScriptClick(AllAlertsPage.imgButtonEntitiesDropdown, "Entities");
        Element.click(AllAlertsPage.caseEntitiesCards, "Cards");
        Element.click(AllAlertsPage.imgButtonLinkCardToCase, "Link Transaction to the Alert");
        Element.click(TransactionsPage.buttonClear, "Clear");
        Element.click(AllAlertsPage.inputIssuedDateCard, "IssuedDate");
        Element.click(AllAlertsPage.todayButton, "TodayButton");
        Element.click(TransactionsPage.buttonSearch, "Search");
        Element.click(AllAlertsPage.selectCard, "Link to current Alert");
    }

    @Then("^Unlink card from case$")
    public void unlinkCardFromCase() throws InterruptedException {
        Element.waitFor(2000);
        Element.javaScriptClick(AllAlertsPage.imgButtonEntitiesDropdown, "Entities");
        Element.click(AllAlertsPage.caseEntitiesCards, "Cards");
        Element.waitForProcessingPopup();
        List<WebElement> cardCount = driver.findElements(By.xpath(AllCasesPage.getCardListCount));
        int intialCount = cardCount.size();
        Element.click(AllCasesPage.selectCheckbox, "Checbox");
        Element.click(AllCasesPage.unLinkCard, "Unlink");
        List<WebElement> cardCountNew = driver.findElements(By.xpath(AllCasesPage.getCardListCount));
        int finalCount = cardCount.size();
        if (intialCount == finalCount) {
            Allure.step("Added card unlinked");
        } else {
            fail("Added card not unlinked");
        }
    }

    @Then("^Link customer to new case \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void linkCustomerToNewCase(String customerId, String successMessage, String caseName, String caseDescription,
                                      String orgUnit, String typeSubType) throws InterruptedException {
        Element.javaScriptClick(AllCasesPage.imgButtonSubjectsDropdown, "Subjects");
        Element.click(AllCasesPage.listDropdownCustomers, "Customers");
        Element.click(AllCasesPage.selectCheckbox1, "Select Checkbox");
        Element.click(AllCasesPage.newCaseFromCustomer, "Create New Case");
        CreateCasePageComponents createCasePageComponents = new CreateCasePageComponents();
        createCasePageComponents.verifyMandatoryFieldsAndCreateCase(caseName,caseDescription,orgUnit,typeSubType,successMessage);
        linkCustomerToCase(customerId,successMessage);
    }

    @Then("^Link accounts to new case \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void linkAccountsToNewCase(String accountNumber, String successMessage, String caseName, String caseDescription,
                                      String orgUnit, String typeSubType) throws InterruptedException {
        Element.javaScriptClick(AllCasesPage.imgButtonEntitiesDropdown, "Entities");
        Element.click(AllCasesPage.listDropdownAccounts, "Accounts form Entities list");
        Element.click(AllCasesPage.selectCheckbox1, "Select Checkbox");
        Element.click(AllCasesPage.newCaseFromAccount, "Create New Case");
        CreateCasePageComponents createCasePageComponents = new CreateCasePageComponents();
        createCasePageComponents.verifyMandatoryFieldsAndCreateCase(caseName,caseDescription,orgUnit,typeSubType,successMessage);
        linkAccountsToCase(accountNumber,successMessage);
    }

    @Then("^Link transactions to new case \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void linkTransactionsToNewCase(String transactionId, String successMessage, String caseName, String caseDescription,
                                          String orgUnit, String typeSubType) throws InterruptedException {
        Element.javaScriptClick(AllCasesPage.imgButtonEntitiesDropdown, "Entities");
        Element.click(AllCasesPage.listDropdownTransactions, "Transactions form Entities list");
        Element.click(AllCasesPage.selectCheckbox1, "Select Checkbox");
        Element.click(AllCasesPage.newCaseFromTRx, "Create New Case");
        CreateCasePageComponents createCasePageComponents = new CreateCasePageComponents();
        createCasePageComponents.verifyMandatoryFieldsAndCreateCase(caseName,caseDescription,orgUnit,typeSubType,successMessage);
        linkTransactionsToCase(transactionId,successMessage);
    }

    @Then("^Link card to new case \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void linkCardToNewCase(String successMessage, String caseName, String caseDescription,
                                  String orgUnit, String typeSubType) throws InterruptedException {
        Element.javaScriptClick(AllAlertsPage.imgButtonEntitiesDropdown, "Entities");
        Element.click(AllAlertsPage.caseEntitiesCards, "Cards");
        Element.click(AllCasesPage.selectCheckbox1, "Select Checkbox");
        Element.click(AllCasesPage.newCaseFromCard, "Create New Case");
        CreateCasePageComponents createCasePageComponents = new CreateCasePageComponents();
        createCasePageComponents.verifyMandatoryFieldsAndCreateCase(caseName,caseDescription,orgUnit,typeSubType,successMessage);
        linkCardToCase();
    }

    @Then("^Verify whether \"([^\\\"]*)\" key action is not present$")
    public void verifyKeyActionIsNotPresent(String keyAction) {
        Element.waitFor(2000);
        String keyActionStatus = AllDisclosuresPage.keyActionStatus.replaceAll("X", keyAction);
        By expectedKeyAction = By.xpath(keyActionStatus);
        Element.waitFor(2000);
        if (Element.isDisplayed(expectedKeyAction)) {
            fail(keyAction + " key action not displayed");
        } else {
            Allure.step(keyAction + " key action is not displayed as expected");
        }
    }

    @Then("^Verify reason dropdown for \"([^\\\"]*)\" action$")
    public void verifyReasonDropdown(String keyAction) {
        if (keyAction.equalsIgnoreCase("Pending")) {
            String expected = "5 Days - Core Investigations ACU Chaser,10 Days - Pending Sign Off,10 Days - Core Investigations Pending Further Info,15 Days - Core Investigations Pending KYC/KYB,3 Months - Quarterly Review,6 Months - Half Yearly Review";
            List<WebElement> actual = driver.findElements(getByFromElement(AllDisclosuresPage.getPendingActionDD));
            List<String> actualList = new ArrayList<String>();
            for (WebElement element : actual) {
                actualList.add(Element.getText(element).replaceAll("\\s", ""));
            }
            expected = expected.replaceAll("\\s", "");
            String[] expectedArray = expected.split(",");
            List<String> expectedList = new ArrayList<>(Arrays.asList(expectedArray));
            boolean isEqual = expectedList.equals(actualList);
            if (isEqual) {
                //empty block
            } else {
                fail("Dropdown values are not the same");
            }
        }
    }

    @Then("^Verify the category dropdown for \"([^\\\"]*)\" action$")
    public void verifyCategoryDropDown(String keyAction) {
        if (keyAction.equalsIgnoreCase("Pending")) {
            String expected = "Ad-hoc referral,Adverse Media,Business Banking referral,Business Through Personal,CPO referral,Commercial Referral,GFIU referral,Multiple Instances of Concern (MIOC),Sanctions,Single Instance of Concern";
            List<WebElement> actual = driver.findElements(getByFromElement(AllDisclosuresPage.getPendingActionDD));
            List<String> actualList = new ArrayList<String>();
            for (WebElement element : actual) {
                actualList.add(Element.getText(element).replaceAll("\\s", ""));
            }
            expected = expected.replaceAll("\\s", "");
            String[] expectedArray = expected.split(",");
            List<String> expectedList = new ArrayList<>(Arrays.asList(expectedArray));
            boolean isEqual = expectedList.equals(actualList);
            if (isEqual) {
                //empty block
            } else {
                fail("Dropdown values are notsame");
            }
        }
    }

    @When("^Navigate to disclosure details from case details screen$")
    public void navigateToDisclosureDetailsFromCaseDetails() {
        Element.click(AllDisclosuresPage.goToCaseDetails, "Case details");
        Element.waitFor(1000);
        Element.click(AllDisclosuresPage.contentDropdown, "Content Dropdown");
        Element.click(AllDisclosuresPage.disclosureLink, "Go to disclosure");
        Element.waitFor(1000);
    }

    @When("^Open case details$")
    public void openCaseDetails() {
        Element.click((By.xpath("//*[@role='row'][1]//a")), "Case ID " + Constants.caseId);
    }

    @When("^Link to new case if available \"([^\"]*)\"$")
    public void linkToNewCaseIfAvailable(String successMessage) throws Throwable {
        String keyActionElement = AllAlertsPage.actionButton.replaceAll("X", "Link to New Case");
        By keyAction = By.xpath(keyActionElement);
        Element.waitFor(2000);
        if (Element.isDisplayed(keyAction)) {
            if ((Constants.alertTypeOrSubType).equalsIgnoreCase("AML - Financial Markets")) {
                Element.click(AllAlertsPage.fmBookEntityAction, "New Case");
                Element.enterText(AllAlertsPage.textAreaComment, "Comment", "Test");
                Element.click(AllDisclosuresPage.buttonValidateAndSave, "Save");
            }
            Element.click(AllAlertsPage.buttonLinkToNewCase, "New Case");
            String caseId = Element.getText(AllCasesPage.headCaseId);
            String[] split = caseId.split(":");
            Constants.caseId = split[2];
            Constants.caseId = Constants.caseId.startsWith(" ") ? Constants.caseId.substring(1) : Constants.caseId;
            Element.verifyText(AllCasesPage.labelSuccessMessage, "Success Message", successMessage);
        }
    }

    @Then("^Verify case management section header$")
    public static void caseManagementHeader() {
        Element.waitFor(2000);
        Element.isDisplayed(AllCasesPage.customerManSec);
        Element.click(AllCasesPage.customerManSecExpand, "customerManSecExpand");
        Element.isDisplayed(AllCasesPage.customerManSec);
    }

    @Then("^Verify whether disclosure status is displayed as \"([^\"]*)\"$")
    public void disclosureStatus(String status) {
        String disclosureStatus = Element.getText(AllCasesPage.disclosureStatus);
        if (status.equalsIgnoreCase(disclosureStatus)) {
            Allure.step("Disclosure status matched");
        } else {
            fail("Disclosure status not matched");
        }
    }

    @When("^Navigate to case details$")
    public void navigateToCaseDetails() {
        Element.click(AllCasesPage.caseDetails, "caseDeatails");
        Element.waitFor(2000);
    }

    @When("^Navigate to case tab and create case$")
    public void navigateToCaseTabAndCreateCase() {
        Element.click(AllCasesPage.caseTab, "caseTab");
        Element.click(AllCasesPage.createNewCaseOnCustomer, "createNewCaseOnCustomer");
    }

    @When("^Open existing case to link$")
    public void oenExistingCaseToLink() {
        String caseId = Element.getText(AllCasesPage.tableColumnCaseId);
        Element.click(AllCasesPage.tableColumnCaseId, "Case ID " + caseId);
    }
}