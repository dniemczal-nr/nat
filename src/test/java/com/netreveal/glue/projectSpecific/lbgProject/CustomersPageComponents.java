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
       
    @When("^Search customer by customer ID \"([^\\\"]*)\"$")
    public void searchCustomerByCustomerId(String customerId) {
        Element.click(CustomersPage.buttonClear, "Clear");
        Element.enterText(CustomersPage.inputCustomerId, "Customer Id", customerId);
        Element.click(CustomersPage.buttonSearch, "Search");
        Element.waitForProcessingPopup();
        verifySearchResultsInTable(CustomersPage.tableCellCustomerId, customerId, "Customer ID");
    }

    @When("^Search customer by customer name \"([^\\\"]*)\"$")
    public void searchCustomerByCustomerName(String customerName) throws InterruptedException {
        Element.click(CustomersPage.buttonClear, "Clear");
        Element.enterText(CustomersPage.inputCustomerName, "Customer Name", customerName);
        Element.click(CustomersPage.buttonSearch, "Search");
    }

    @When("^Search customer by tax number \"([^\\\"]*)\"$")
    public void searchCustomerByTaxNumber(String taxNumber) throws InterruptedException {
        Element.click(CustomersPage.buttonClear, "Clear");
        Element.enterText(CustomersPage.inputTaxNumber, "Tax Number", taxNumber);
        Element.click(CustomersPage.buttonSearch, "Search");
        while (Element.IsDisplayed(AllAlertsPage.popupProcessing)) {
            Element.waitFor(1000);
        }
        verifySearchResultsInTable(CustomersPage.tableCellTaxNumber, taxNumber, "Tax Number");
    }

    @When("^Search customer by nationality \"([^\\\"]*)\"$")
    public void searchCustomerByNationality(String customerNationality) throws InterruptedException {
        Element.click(CustomersPage.buttonClear, "Clear");
        Element.enterText(CustomersPage.inputCustomerId, "Customer ID", "%E%");
        if (Element.IsDisplayed(CustomersPage.plusButtonSupplementaryAttributes)) {
            Element.click(CustomersPage.plusButtonSupplementaryAttributes, "Supplementary Attributes plusbutton");
        }
        Element.enterText(CustomersPage.inputNationality, "Nationality", "%" + customerNationality + "%");
        Element.click(CustomersPage.buttonSearch, "Search");
        verifySearchResultsInTable(CustomersPage.tableCellNationality1, customerNationality, "Nationality");
    }

    @When("^Search customer by date of birth \"([^\\\"]*)\"$")
    public void searchCustomerByDateOfBirth(String customerDob) throws InterruptedException {
        Element.click(CustomersPage.buttonClear, "Clear");
        Element.enterText(CustomersPage.inputCustomerId, "Customer ID", "%E%");
        if (Element.IsDisplayed(CustomersPage.plusButtonSupplementaryAttributes)) {
            Element.click(CustomersPage.plusButtonSupplementaryAttributes, "Supplementary Attributes plusbutton");
        }
        Element.enterText(CustomersPage.inputDateOfBirthFrom, "Date Of Birth From:", customerDob);
        Element.enterText(CustomersPage.inputDateOfBirthTo, "Date Of Birth To:", customerDob);
        Element.click(CustomersPage.buttonSearch, "Search");
        verifySearchResultsInTable(CustomersPage.tableCellDateOfBirth, customerDob, "Date Of Birth");
    }

    @When("^Search customer by occupation \"([^\\\"]*)\"$")
    public void searchCustomerByOccupation(String customerOccupation) throws InterruptedException {
        Element.click(CustomersPage.buttonClear, "Clear");
        Element.enterText(CustomersPage.inputCustomerId, "Customer ID", "%E%");
        if (Element.IsDisplayed(CustomersPage.plusButtonSupplementaryAttributes)) {
            Element.click(CustomersPage.plusButtonSupplementaryAttributes, "Supplementary Attributes plusbutton");
        }
        Element.enterText(CustomersPage.inputOccupation, "Occupation", customerOccupation);
        Element.click(CustomersPage.buttonSearch, "Search");
        verifySearchResultsInTable(CustomersPage.tableCellOccupation, customerOccupation, "Occupation");
    }

    @When("^Search customer by branch name \"([^\\\"]*)\"$")
    public void searchCustomerByBranchName(String branchName) throws InterruptedException {
        Element.click(CustomersPage.buttonClear, "Clear");
        Element.enterText(CustomersPage.inputBranchName, "Branch Name", branchName);
        Element.click(CustomersPage.buttonSearch, "Search");
        Element.scrolldown();
        List<WebElement> searchTableRows = driver.findElements(CustomersPage.tableCellCustomerName);
        boolean tax = true;
        for (int i = 0; i < searchTableRows.size(); i++) {
            List<WebElement> searchTableRows1 = driver.findElements(CustomersPage.tableCellCustomerName);
            Element.javaScriptClickWebElement(searchTableRows1.get(i), "search result");
            Element.click(CustomersPage.buttonViewFullDetails, "View Full Details");
            String branchName1 = Element.getText(CustomersPage.linkBranchName);
            if (branchName1.equals(branchName)) {
                System.out.println("todo");
            } else {
                tax = false;
            }
            Element.click(CustomersPage.buttonBack, "Back");
            Element.waitFor(2000);
            break;
        }
        if (tax == true) {
            Allure.step("Branch Name successfully displayed to the user");
        } else {
            fail("Branch Name not displayed to the user");
        }
    }

    @When("^Search customer by relationship manager \"([^\\\"]*)\"$")
    public void searchCustomerByRelationshipManager(String relationshipManager) throws InterruptedException {
        Element.click(CustomersPage.buttonClear, "Clear");
        Element.enterText(CustomersPage.inputRelationshipManager, "Relationship Manager", relationshipManager);
        Element.click(CustomersPage.buttonSearch, "Search");
        List<WebElement> searchTableRows = driver.findElements(CustomersPage.tableCellCustomerName);
        boolean tax = true;
        for (int i = 0; i < searchTableRows.size(); i++) {
            List<WebElement> searchTableRows1 = driver.findElements(CustomersPage.tableCellCustomerName);
            searchTableRows1.get(i).click();
            Element.click(CustomersPage.buttonViewFullDetails, "View Full Details");
            String relManagerName = Element.getText(CustomersPage.linkRelationshipManagerName);

            if (relManagerName.equals(relationshipManager)) {
                System.out.println("todo");
            } else {
                tax = false;
            }
            Element.click(CustomersPage.buttonBack, "Back");
            Element.click(CustomersPage.buttonBack, "Back");
            break;
        }
        if (tax == true) {
            Allure.step(
                    "Customers marked against \"+Relationship_Manager+ \" Relationship Manager successfully displayed to the user");
        } else {
            fail("+Relationship_Manager+ \" Relationship Manager not displayed to the user");
        }
    }

    @When("^Search customer by sort code \"([^\\\"]*)\"$")
    public void searchCustomerBySortCode(String bankSortCode) throws InterruptedException {
        Element.click(CustomersPage.buttonClear, "Clear");
        Element.enterText(CustomersPage.inputSortCode, "SortCode", bankSortCode);
        Element.click(CustomersPage.buttonSearch, "Search");
        Element.waitForProcessingPopup();
        Element.scrolldown();
        List<WebElement> searchTableRows = driver.findElements(CustomersPage.tableCellCustomerName);
        boolean tax = false;
        for (int i = 0; i < searchTableRows.size(); i++) {
            List<WebElement> searchTableRows1 = driver.findElements(CustomersPage.tableCellCustomerName);
            Element.javaScriptClickWebElement(searchTableRows1.get(i), "search result");
            Element.waitForProcessingPopup();
            if (!Element.IsDisplayed(CustomersPage.lockedNotification)) {
                Element.click(CustomersPage.buttonViewFullDetails, "View Full Details");
                String sortCode = Element.getText(CustomersPage.labelSortCode);
                if (sortCode.contains(bankSortCode.replaceAll("%", ""))) {
                    tax = true;
                } else {
                    tax = false;
                }
            }
            Element.click(CustomersPage.buttonBack, "Back");
            Element.waitForProcessingPopup();
            break;
        }
        if (tax == true) {
            Allure.step(" Sort Code successfully displayed to the user");
        } else {
            fail("Sort Code not displayed to the user");
        }
    }

    @When("^Search customer by customer type \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void searchCustomerByCustomerType(String customerId, String customerType) throws InterruptedException {
        Element.click(CustomersPage.buttonClear, "Clear");
        Element.enterText(CustomersPage.inputCustomerId, "Customer Id", customerId);
        if (Element.IsDisplayed(CustomersPage.plusButtonSupplementaryAttributes)) {
            Element.click(CustomersPage.plusButtonSupplementaryAttributes, "Supplementary Attributes plusbutton_");
        }
        Element.select(CustomersPage.dropdownCustomerType, "Customer Type", customerType);
        Element.click(CustomersPage.buttonSearch, "Search");
        Element.waitFor(2000);
        List<WebElement> searchTableRows = driver.findElements(CustomersPage.tableCellCustomerName);
        boolean tax = true;
        for (int i = 0; i < searchTableRows.size(); i++) {
            List<WebElement> searchTableRows1 = driver.findElements(CustomersPage.tableCellCustomerName);
            searchTableRows1.get(i).click();
            String[] summary = Element.getText(CustomersPage.labelCustomerSummary).split(" ");
            String cusType = summary[0];
            if (cusType.equals(customerType)) {
                System.out.println("todo");
            } else {
                tax = false;
            }
            Element.click(CustomersPage.buttonBack, "Back");
        }
        if (tax == true) {
            Allure.step("successfully displayed to the user");
        } else {
            fail("Code not displayed to the user");
        }
    }

    @When("^Search customer by Org Unit \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void searchCustomerByOrgUnit(String customerId, String organizationUnit) throws InterruptedException {
        Element.click(CustomersPage.buttonClear, "Clear");
        Element.enterText(CustomersPage.inputCustomerId, "Customer Id", customerId);
        if (Element.IsDisplayed(CustomersPage.plusButtonSupplementaryAttributes)) {
            Element.click(CustomersPage.plusButtonSupplementaryAttributes, "Supplementary Attributes plusbutton_");
        }
        Element.select(CustomersPage.dropdownOrgUnit, "Organization Unit", organizationUnit);
        Element.click(CustomersPage.buttonSearch, "Search");
        Element.waitFor(2000);
        Element.scrolldown();
        List<WebElement> searchTableRows = driver.findElements(CustomersPage.tableCellCustomerName);
        boolean tax = true;
        for (int i = 0; i < searchTableRows.size(); i++) {
            List<WebElement> searchTableRows1 = driver.findElements(CustomersPage.tableCellCustomerName);
            Element.javaScriptClickWebElement(searchTableRows1.get(i), "search result");
            String orgUnit = Element.getText(CustomersPage.labelOrgUnit);
            if (orgUnit.equals(organizationUnit)) {
                System.out.println("todo");
            } else {
                tax = false;
            }
            Element.click(CustomersPage.buttonBack, "Back");
        }
        if (tax == true) {
            Allure.step(
                    "Customers marked against Orgnanization Unit \"+organizationUnit+ \" successfully displayed to the user");
        } else {
            fail("Customers marked against Orgnanization Unit \"+organizationUnit+ \"  not displayed to the user");
        }
    }

    @When("^Search customer by CDD risk \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void searchCustomerByCddRisk(String customerId, String cddRisk) throws InterruptedException {
        Element.click(CustomersPage.buttonClear, "Clear");
        Element.enterText(CustomersPage.inputCustomerId, "Customer Id", customerId);
        if (Element.IsDisplayed(CustomersPage.plusButtonSupplementaryAttributes)) {
            Element.click(CustomersPage.plusButtonSupplementaryAttributes, "Supplementary Attributes plusbutton_");
        }
        Element.select(CustomersPage.dropdownCddRisk, "CDD Risk", cddRisk);
        Element.click(CustomersPage.buttonSearch, "Search");
        if (!Element.IsDisplayed(CustomersPage.tableCellCddRisk)) {
            Element.click(CustomersPage.buttonAddRemoveColumns, "+/- columns");
            Element.click(CustomersPage.buttonCddRisk, "CDD Risk");
        }
        verifySearchResultsInTable(CustomersPage.tableCellCddRisk, cddRisk, "CDD Risk");
    }

    @When("^Search customer by customer category \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void searchCustomerByCustomerCategory(String customerId, String customerCategory)
            throws InterruptedException {
        Element.click(CustomersPage.buttonClear, "Clear");
        Element.enterText(CustomersPage.inputCustomerId, "Customer Id", customerId);
        if (Element.IsDisplayed(CustomersPage.plusButtonSupplementaryAttributes)) {
            Element.click(CustomersPage.plusButtonSupplementaryAttributes, "Supplementary Attributes plusbutton_");
        }
        Element.select(CustomersPage.dropdownCustomerCategory, "Customer Category", customerCategory);
        Element.click(CustomersPage.buttonSearch, "Search");
        while (Element.IsDisplayed(AllAlertsPage.popupProcessing)) {
            Element.waitFor(1000);
        }
        if (!Element.IsDisplayed(CustomersPage.tableCellCustomerCategory)) {
            Element.click(CustomersPage.buttonAddRemoveColumns, "+/- columns");
            Element.click(CustomersPage.buttonCustomerCategory, "Cusomer Categoryt");
        }
        verifySearchResultsInTable(CustomersPage.tableCellCustomerCategory, customerCategory, "Customer Category");
    }

    @When("^Search customer by PEP status \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void searchCustomerByPepStatus(String customerId, String customerCategory, String pepStatus)
            throws InterruptedException {
        Element.click(CustomersPage.buttonClear, "Clear");
        Element.enterText(CustomersPage.inputCustomerId, "Customer Id", customerId);
        if (Element.isDisplayed(CustomersPage.plusButtonSupplementaryAttributes)) {
            Element.click(CustomersPage.plusButtonSupplementaryAttributes, "Supplementary Attributes plusbutton_");
        }
        Element.select(CustomersPage.dropdownCustomerCategory, "Customer Category", customerCategory);
        if (Element.isDisplayed(CustomersPage.plusButtonCddRiskAttributes)) {
            Element.click(CustomersPage.plusButtonCddRiskAttributes, "Supplementary Attributes plusbutton");
        }
        Element.select(CustomersPage.dropdownPep, "PEP status", pepStatus);
        Element.click(CustomersPage.buttonSearch, "Search");
        while (Element.isDisplayed(AllAlertsPage.popupProcessing)) {
            Element.waitFor(1000);
        }
        Element.scrolldown();
        List<WebElement> searchTableRows = driver.findElements(CustomersPage.tableCellCustomerName);
        boolean tax = false;
        for (int i = 0; i < searchTableRows.size(); i++) {
            List<WebElement> searchTableRows1 = driver.findElements(CustomersPage.tableCellCustomerName);
            Element.javaScriptClickWebElement(searchTableRows1.get(i), "search result");
            Element.click(CustomersPage.linkCddKycTab, "CDD/KYC Risk Factors Tab");
            String pepStts = Element.getText(CustomersPage.labelPep).replace(" ", "");
            if (pepStts.equals(pepStatus)) {
                tax = true;
            } else {
                tax = false;
            }
            Element.click(CustomersPage.buttonBack, "Back");
            break;
        }
        if (tax == true) {
            Allure.step(
                    "Customers marked against PEP Status \"+CRAFT_DB.getData(\"PEPStatus\")+ \" successfully displayed to the user");
        } else {
            fail("Customers marked against PEP Status \"+CRAFT_DB.getData(\"PEPStatus\")+ \"  not displayed to the user");
        }
    }

    @Then("^Search customer by sanctioned status \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void searchCustomerBySanctionedStatus(String customerId, String sanctionedStatus)
            throws InterruptedException {
        Element.click(CustomersPage.buttonClear, "Clear");
        Element.enterText(CustomersPage.inputCustomerId, "Customer Id", customerId);
        if (Element.isDisplayed(CustomersPage.plusButtonCddRiskAttributes)) {
            Element.click(CustomersPage.plusButtonCddRiskAttributes, "Supplementary Attributes plusbutton");
        }
        Element.select(CustomersPage.dropdownSanctioned, "Sanctioned status", sanctionedStatus);
        Element.click(CustomersPage.buttonSearch, "Search");
        Element.scrolldown();
        List<WebElement> searchTableRows = driver.findElements(CustomersPage.tableCellCustomerName);
        boolean tax = true;
        for (int i = 0; i < searchTableRows.size(); i++) {
            List<WebElement> searchTableRows1 = driver.findElements(CustomersPage.tableCellCustomerName);
            Element.javaScriptClickWebElement(searchTableRows1.get(i), "Search result");
            Element.click(CustomersPage.linkCddKycTab, "CDD/KYC Risk Factors Tab");
            String pepStatus = Element.getText(CustomersPage.labelSanctionedStatus).replace(" ", "");
            if (pepStatus.equals(sanctionedStatus)) {
                System.out.println("todo");
            } else {
                tax = false;
                fail("Sanctioned Status not shown as expected");
            }
            Element.click(CustomersPage.buttonBack, "Back");
            break;
        }
        if (tax) {
            Allure.step("SanctionedStatus\")+ \" successfully displayed to the user");
        } else {
            fail("SanctionedStatus\")+ \"  not displayed to the user");
        }
    }

    @Then("^Search customer by on other watchlist \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void searchCustomerByOnOtherWatchlist(String customerId, String onOtherWatchlist)
            throws InterruptedException {
        Element.click(CustomersPage.buttonClear, "Clear");
        Element.enterText(CustomersPage.inputCustomerId, "Customer Id", customerId);
        if (Element.isDisplayed(CustomersPage.plusButtonCddRiskAttributes)) {
            Element.click(CustomersPage.plusButtonCddRiskAttributes, "Supplementary Attributes plusbutton");
        }
        Element.select(CustomersPage.dropdownOnOtherWatchlist, "On Other Watchlist", onOtherWatchlist);
        Element.click(CustomersPage.buttonSearch, "Search");
        Element.scrolldown();
        List<WebElement> searchTableRows = driver.findElements(CustomersPage.tableCellCustomerName);
        boolean tax = true;
        for (int i = 0; i < searchTableRows.size(); i++) {
            List<WebElement> searchTableRows1 = driver.findElements(CustomersPage.tableCellCustomerName);
            Element.javaScriptClickWebElement(searchTableRows1.get(i), "Search result");
            Element.click(CustomersPage.linkCddKycTab, "CDD/KYC Risk Factors Tab");
            String pepStatus = Element.getText(CustomersPage.labelOnOtherWatchlist).replace(" ", "");
            if (pepStatus.equals(onOtherWatchlist)) {
                System.out.println("todo");
            } else {
                tax = false;
            }
            Element.click(CustomersPage.buttonBack, "Back");
            break;
        }
        if (tax == true) {
            Allure.step("OnOtherWatchlist\")+ \" successfully displayed to the user");
        } else {
            fail("OnOtherWatchlist\")+ \"  not displayed to the user");
        }
    }

    @Then("^Search customer by bankrupt status \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void searchCustomerByBankruptStatus(String customerId, String bankrupt) throws InterruptedException {
        Element.click(CustomersPage.buttonClear, "Clear");
        Element.enterText(CustomersPage.inputCustomerId, "Customer Id", customerId);
        if (Element.isDisplayed(CustomersPage.plusButtonCddRiskAttributes)) {
            Element.click(CustomersPage.plusButtonCddRiskAttributes, "CDDRisk Attributes plusbutton");
        }
        Element.select(CustomersPage.dropdownBankrupt, "Bankrupt", bankrupt);
        Element.click(CustomersPage.buttonSearch, "Search");
        Element.scrolldown();
        List<WebElement> searchTableRows = driver.findElements(CustomersPage.tableCellCustomerName);
        boolean tax = true;
        for (int i = 0; i < searchTableRows.size(); i++) {
            List<WebElement> searchTableRows1 = driver.findElements(CustomersPage.tableCellCustomerName);
            Element.javaScriptClickWebElement(searchTableRows1.get(i), "Search result");
            Element.click(CustomersPage.linkCddKycTab, "CDD/KYC Risk Factors Tab");
            String pepStatus = Element.getText(CustomersPage.labelBankrupt).replace(" ", "");
            if (pepStatus.equals(bankrupt)) {
                System.out.println("todo");
            } else {
                tax = false;
            }
            Element.click(CustomersPage.buttonBack, "Back");
            break;
        }
        if (tax == true) {
            Allure.step("Bankrupt\")+ \" successfully displayed to the user");
        } else {
            fail("Bankrupt\")+ \"  not displayed to the user");
        }
    }

    @When("^Search customer by customer segment \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void searchCustomerByCustomerSegment(String customerId, String customerSegment) throws InterruptedException {
        Element.click(CustomersPage.buttonClear, "Clear");
        Element.enterText(CustomersPage.inputCustomerId, "Customer Id", customerId);
        if (Element.IsDisplayed(CustomersPage.plusButtonSupplementaryAttributes)) {
            Element.click(CustomersPage.plusButtonSupplementaryAttributes, "Supplementary Attributes plusbutton_");
        }
        Element.enterText(CustomersPage.inputCustomerSegment, "CustomerSegment", customerSegment);
        Element.click(CustomersPage.buttonSearch, "Search");
        while (Element.IsDisplayed(AllAlertsPage.popupProcessing)) {
            Element.waitFor(1000);
        }
        verifySearchResultsInTable(CustomersPage.tableCellCustomerSegment, customerSegment, "Customer Segment");
    }

    @When("^Search customer by only include employees flag \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void searchCustomerByOnlyIncludeEmployeesFlag(String customerId, String onlyIncludeEmployees)
            throws InterruptedException {
        Element.click(CustomersPage.buttonClear, "Clear");
        Element.enterText(CustomersPage.inputCustomerId, "Customer Id", customerId);
        if (Element.IsDisplayed(CustomersPage.plusButtonSupplementaryAttributes)) {
            Element.click(CustomersPage.plusButtonSupplementaryAttributes, "Supplementary Attributes plusbutton_");
        }
        Element.javaScriptClick(CustomersPage.checkboxOnlyIncludeEmployees, "Only Include Employess check box");
        Element.click(CustomersPage.buttonSearch, "Search");
        Element.scrolldown();
        List<WebElement> searchTableRows = driver.findElements(CustomersPage.tableCellCustomerName);
        boolean tax = true;
        for (int i = 0; i < searchTableRows.size(); i++) {
            List<WebElement> searchTableRows1 = driver.findElements(CustomersPage.tableCellCustomerName);
            Element.javaScriptClickWebElement(searchTableRows1.get(i), "results");
            String pepStatus = Element.getText(CustomersPage.linkEmployeeFlag).replace(" ", "");
            if (pepStatus.equals(onlyIncludeEmployees)) {
                System.out.println("todo");
            } else {
                tax = false;
            }
            Element.click(CustomersPage.buttonBack, "Back");
            break;
        }
        if (tax == true) {
            Allure.step("OnlyIncludeEmployees\")+ \" successfully displayed to the user");
        } else {
            fail("OnlyIncludeEmployees\")+ \"  not displayed to the user");
        }
    }

    @When("^Search customer by customer for \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void searchCustomerByCustomerFor(String customerId, String customerFor)
            throws ParseException, InterruptedException {
        Element.click(CustomersPage.buttonClear, "Clear");
        Element.enterText(CustomersPage.inputCustomerId, "Customer Id", customerId);
        if (Element.IsDisplayed(CustomersPage.plusButtonSupplementaryAttributes)) {
            Element.click(CustomersPage.plusButtonSupplementaryAttributes, "Supplementary Attributes plusbutton_");
        }
        Element.select(CustomersPage.dropdownCustomerFor, "Customer For ", customerFor);
        Element.click(CustomersPage.buttonSearch, "Search");
        List<WebElement> searchTableRows = driver.findElements(CustomersPage.tableCellCustomerName);
        boolean customerAssociated = true;
        for (int i = 0; i < searchTableRows.size(); i++) {
            searchTableRows = driver.findElements(CustomersPage.tableCellCustomerName);
            searchTableRows.get(i).click();
            String associationDate = Element.getText(CustomersPage.labelCustomerAssociationDate).replace(" ", "");
            SimpleDateFormat myFormat = new SimpleDateFormat("dd/MM/yyyy");
            String inputString2 = associationDate;
            Calendar cal = null;
            try {
                cal = Calendar.getInstance();
                Date date1 = myFormat.parse(inputString2);
                Date date2 = cal.getTime();
                long diff = date2.getTime() - date1.getTime();
            } catch (ParseException e) {
                e.printStackTrace();
            }
            Calendar startCalendar = new GregorianCalendar();
            startCalendar.setTime(myFormat.parse(inputString2));
            Calendar endCalendar = new GregorianCalendar();
            endCalendar.setTime(cal.getTime());
            int diffYear = endCalendar.get(Calendar.YEAR) - startCalendar.get(Calendar.YEAR);
            int diffMonth = diffYear * 12 + endCalendar.get(Calendar.MONTH) - startCalendar.get(Calendar.MONTH);
            String cstmrFor = customerFor;
            if (cstmrFor.equals("0 - 6 months")) {
                if (diffMonth >= 0 && diffMonth <= 6) {
                    System.out.println("todo");
                } else {
                    customerAssociated = false;
                }
            } else if (cstmrFor.equals("6 months - 1 year")) {
                if (diffMonth >= 6 && diffMonth <= 12) {
                    System.out.println("todo");
                } else {
                    customerAssociated = false;
                }
            } else if (cstmrFor.equals("1 - 2 years")) {
                if (diffMonth >= 12 && diffMonth <= 24) {
                    System.out.println("todo");
                } else {
                    customerAssociated = false;
                }
            } else if (cstmrFor.equals("2 - 4 years")) {
                if (diffMonth >= 24 && diffMonth <= 48) {
                    System.out.println("todo");
                } else {
                    customerAssociated = false;
                }
            } else if (cstmrFor.equals("4 - 7 years")) {
                if (diffMonth >= 48 && diffMonth <= 84) {
                    System.out.println("todo");
                } else {
                    customerAssociated = false;
                }
            } else if (cstmrFor.equals("7 - 10 years")) {
                if (diffMonth >= 84 && diffMonth <= 120) {
                    System.out.println("todo");
                } else {
                    customerAssociated = false;
                }
            } else if (cstmrFor.equals("> 10 years")) {
                if (diffMonth > 120) {
                    System.out.println("todo");
                } else {
                    customerAssociated = false;
                }
            }
            Element.click(CustomersPage.buttonBack, "Back");
            break;
        }
        if (customerAssociated == true) {
            Allure.step("CustomerFor\")+ \" successfully displayed to the user");
        } else {
            fail("CustomerFor\")+ \"  not displayed to the user");
        }
    }

    @When("^Validate disclosure table headers$")
    public void validateDisclosureTableHeaders() {
        Element.click(CustomersPage.tableCellCustomerName, "Customer Name");
        Element.click(CustomersPage.linkContent, "Content");
        Element.click(CustomersPage.linkDisclosures, "disclosures");
        Element.verifyText(AllCasesPage.tableHeaderDisclosureId, "Disclosure ID", "Disclosure ID");
        Element.verifyText(AllCasesPage.tableHeaderDisclosureDateCreated, "Date Created", "Date Created");
        Element.verifyText(AllCasesPage.tableHeaderDisclosureCreatedBy, "Created By", "Created By");
        Element.verifyText(AllCasesPage.tableHeaderDisclosureDateLastUpdated, "Date Last Updated",
                "Date Last Updated");
        Element.verifyText(AllCasesPage.tableHeaderDisclosureLastUpdatedBy, "Last Updated By", "Last Updated By");
        Element.verifyText(AllCasesPage.tableHeaderDisclosureStatus, "Disclosure Status", "Disclosure Status");
        Element.verifyText(CustomersPage.tableHeaderDisclosureNcaUrn, "NCA URN", "NCA URN");
        Element.verifyText(AllCasesPage.tableHeaderDisclosureAssignedTo, "Assigned To", "Assigned To");
        Element.verifyText(AllCasesPage.tableHeaderDisclosureSarType, "SAR Type", "SAR Type");
    }

    @When("^Select three customers from search result$")
    public void selectThreeCustomersFromSearchResult() {
        List<WebElement> customerCheckboxList = Element.GetListOfAllElements(CustomersPage.tableColumnCheckBox);
        List<WebElement> customerIdList = Element.GetListOfAllElements(CustomersPage.tableCellCustomerId);
        Constants.customers = "";
        for (int i = 0; i < 3; i++) {
            String customerId = customerIdList.get(i).getText();
            Element.javaScriptClickWebElement(customerCheckboxList.get(i), "Check Box of " + customerId);
            Constants.customers = Constants.customers + customerId + ",";
        }
    }

    @When("^Link customers to new case \"([^\\\"]*)\"$")
    public void linkCustomersToNewCase(String successMessage) throws InterruptedException {
        if (Constants.currentUserRole.equals("InvestigatorL1UK") || Constants.currentUserRole.equals("InvestigatorL2UK")
                || Constants.currentUserRole.equals("SupervisorUK")
                || Constants.currentUserRole.equals("FrontLineManagerUK") || Constants.currentUserRole.equals("")) {
            WebElement we = driver.findElement(CustomersPage.imgButtonCreateCaseOnSelectedCustomers);
            String mouseOverScript = "if(document.createEvent){var evObj = document.createEvent('MouseEvents');evObj.initEvent('mouseover',true, false); arguments[0].dispatchEvent(evObj);} else if(document.createEventObject) { arguments[0].fireEvent('onmouseover');}";
            ((JavascriptExecutor) driver).executeScript(mouseOverScript, we);
            WebElement we1 = driver.findElement(CustomersPage.listDropdownAmlSuspiciousActivity);
            ((JavascriptExecutor) driver).executeScript(mouseOverScript, we1);
            ((JavascriptExecutor) driver).executeScript("arguments[0].click();", we1);
            Element.verifyText(AllCasesPage.labelSuccessMessage, "Work Flow Action Completed Text", successMessage);
        } else {
            if (!Element.IsDisplayed(CustomersPage.imgButtonCreateCaseOnSelectedCustomers)) {
                Allure.step("Create Case icon is not shown");
            } else {
                fail("Create Case icon is shown");
            }
        }
    }

    @When("^Link customers to new case other user \"([^\\\"]*)\"$")
    public void linkCustomersToNewCaseOtherUser(String successMessage) throws InterruptedException {
        {
            if (!Element.IsDisplayed(CustomersPage.imgButtonCreateCaseOnSelectedCustomers)) {
                Allure.step("Create Case icon is not shown");
            } else {
                fail("Create Case icon is shown");
            }
        }
    }

    @When("^Link customers to new case other user summary screen$")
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
            Element.enterText(CreateCasePage.textAreaCaseDescription1, "Enter Case Description", "CASE_DESCRIPTION");
            Element.click(CreateCasePage.buttonContinue, "Click Continue");
            Element.click(CreateCasePage.buttonSave, "Click Save");
            Element.verifyText(CreateCasePage.labelSuccessMessage, "Verify Success Message",
                    "CFG-20009 - Workflow action completed.");
        } else {
            if (Element.IsEnabled(AccountsPage.disableLinkToNewCase)) {
                Allure.step("Link icon is disabled shown for \"+Constants.CurrentUserRole");
            } else {
                fail("Link icon is not disabled for  \"+Constants.CurrentUserRole");
            }
        }
    }

    @Then("^Link customers to current case \"([^\\\"]*)\"$")
    public void linkCustomersToCurrentCase(String successMessage) throws InterruptedException {
        if (Constants.currentUserRole.equals("InvestigatorL1UK") || Constants.currentUserRole.equals("InvestigatorL2UK")
                || Constants.currentUserRole.equals("SupervisorUK")
                || Constants.currentUserRole.equals("FrontLineManagerUK") || Constants.currentUserRole.equals("")) {
            Element.click(CustomersPage.imgButtonLinkSelectedCustomersToCurrentCase,
                    "Link selected customer(s) to the current case");
            Element.verifyText(AllCasesPage.labelSuccessMessage, "Work Flow Action Completed Text", successMessage);
        } else {
            if (!Element.IsDisplayed(CustomersPage.imgButtonLinkSelectedCustomersToCurrentCase)) {
                Allure.step("Link to current case icon is not shown");
            } else {
                fail("Link to current case icon is shown");
            }
        }
    }

    @Then("^Link customers to current case other user \"([^\\\"]*)\"$")
    public void linkCustomersToCurrentCaseOtherUser(String successMessage) throws InterruptedException {
        {
            if (!Element.IsDisplayed(CustomersPage.imgButtonLinkSelectedCustomersToCurrentCase)) {
                Allure.step("Link to current case icon is not shown");
            } else {
                fail("Link to current case icon is shown");
            }
        }
    }

    @When("^Link customers to current Alert \"([^\\\"]*)\"$")
    public void linkCustomersToCurrentAlert(String successMessage) {
        Element.click(CustomersPage.imgButtonLinkSelectedCustomersToCurrentAlert,
                "Link selected customer(s) to the current alert");
        Element.verifyText(AllCasesPage.labelSuccessMessage, "Work Flow Action Completed Message", successMessage);
    }

    @When("^Link customers to existing case \"([^\\\"]*)\"$")
    public void linkCustomersToExistingCase(String successMessage) {
        Element.click(CustomersPage.imgButtonLinkSelectedCustomersToExistingCase,
                "Link customer(s) to an existing case");
        Element.enterText(AllCasesPage.inputCaseId, "Case ID", "%C%");
        Element.click(AllCasesPage.searchButton, "Search");
        Element.click(AllCasesPage.tableColumnSelectCase, "Select Case");
    }

    @Then("^Verify search results in table \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void verifySearchResultsInTable(By tableColumn, String expectedData, String label) {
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
                    "Customers Marked against" + label + ":" + expectedData + " successfully displayed to the user");
        } else {
            fail("Customers Marked against not displayed to the user");
        }
    }

    @When("^Create Alert on customer$")
    public void createAlertOnCustomer() throws InterruptedException {
        Element.click(CustomersPage.tableColumnCheckBox, "Check Box of Customer");
        Element.click(CustomersPage.imgButtonCreateAlertOnSelectCustomers,
                "Image icon:Create Alert on Selected Customers");
        CreateAlertPageComponents.createAlertAndVerify("002_FLM_Alert_Link Account to New Alert",
                "AML - Suspicious Activity", "United Kingdom", "111111", "", "Cash", "", "", "",
                "Large cash withdrawal amount(s)", "", "No","");
    }

    @When("^Link customers to new Alert$")
    public void linkCustomersToNewAlert() throws InterruptedException {
        Element.scrolldown();
        Element.javaScriptClick(CustomersPage.selectAll, "Check Box");
        Element.click(CustomersPage.imgButtonCreateAlertOnSelectCustomers,
                "Image icon:Create Alert on Selected Customers");
        CreateAlertPageComponents.createAlertAndVerify("002_FLM_Alert_Link Account to New Alert",
                "AML - Suspicious Activity", "United Kingdom", "111111", "", "Cash", "", "", "",
                "Large cash withdrawal amount(s)", "", "No","");
    }

    @When("^Link customers to new Alert other user summary screen$")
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
                    "Alert_Description");
            Element.click(CreateAlertPage.buttonContinue, "Click Continue Button");
            Element.enterText(CreateAlertPage.inputReportingSortCode2, "Enter Reporting Sort code", "111111");
            Element.click(CreateAlertPage.buttonSave, "Click Save");
            Element.verifyText(CreateAlertPage.labelSuccess, "Verify Alert creation",
                    "CFG-20009 - Workflow action completed.");
        } else {
            if (Element.IsEnabled(AccountsPage.disableLinkToCurrentAlert)) {
                Allure.step("Link icon is disabled shown for \"+Constants.CurrentUserRole");
            } else {
                fail("Link icon is not disabled for  \"+Constants.CurrentUserRole");
            }
        }
    }

    @When("^Click through customer$")
    public void clickThroughCustomer() {
        Element.scrolldown();
        Constants.customers = Element.getText(CustomersPage.tableCellCustomerId);
        Element.click(CustomersPage.tableCellCustomerName, "CustomerName " + Constants.customers);
    }

    @When("^Create new case on customer via customer details$")
    public void createNewCaseOnCustomerViaCustomerDetails() throws InterruptedException {
        if (Constants.currentUserRole.equals("InvestigatorL1UK") || Constants.currentUserRole.equals("InvestigatorL2UK")
                || Constants.currentUserRole.equals("SupervisorUK")
                || Constants.currentUserRole.equals("FrontLineManagerUK") || Constants.currentUserRole.equals("")) {
            Element.click(CustomersPage.buttonCreateNewCaseOnCustomer, "Create New Case On Customer");
            CreateCasePageComponents.verifyMandatoryFieldsAndCreateCase("Automation Case Name",
                    "Automation Case Description", "United Kingdom", "AML - Suspicious Activity",
                    "CFG-20009 - Workflow action completed.");
        } else {
            if (!Element.IsDisplayed(CustomersPage.buttonCreateNewCaseOnCustomer)) {
                Allure.step("Create Case icon is not shown for CurrentUserRole");
            } else {
                fail("Create Case icon is shown for CurrentUserRole");
            }
        }
    }

    @When("^Create new case on customer via customer details other user$")
    public void createNewCaseOnCustomerViaCustomerDetailsOtherUser() throws InterruptedException {
        {
            if (!Element.IsDisplayed(CustomersPage.buttonCreateNewCaseOnCustomer)) {
                Allure.step("Create Case icon is not shown for CurrentUserRole");
            } else {
                fail("Create Case icon is shown for CurrentUserRole");
            }
        }
    }

    @When("^Create new Alert on customer via customer details$")
    public void createNewAlertOnCustomerViaCustomerDetails() throws InterruptedException {
        Element.click(TransactionsPage.linkAlerts, "Alert Tab");
        Element.click(CustomersPage.buttonCreateNewAlertOnCustomer, "Create New Case On Customer");
        CreateAlertPageComponents.createAlertAndVerify("002_FLM_Alert_Link Account to New Alert",
                "AML - Suspicious Activity", "United Kingdom", "223046", "", "Cash", "", "", "",
                "Large cash withdrawal amount(s)", "", "No","");
    }

    @When("^Open customer$")
    public void openCustomer() {
        String name = Element.getText(CustomersPage.tableCellCustomerName);
        try {
            String customerId = Element.getText(CustomersPage.tableCellCustomerId);
            Constants.customers = customerId;
        } catch (Exception e) {
            e.printStackTrace();
        }
        Element.click(CustomersPage.tableCellCustomerName, "Customer Name " + name);
    }

    @When("^Select one customer from search result$")
    public void selectOneCustomerFromSearchResult() {
        WebDriverWait wait = new WebDriverWait(driver,(60));
        List<WebElement> customerCheckboxList = Element.GetListOfAllElements(CustomersPage.tableColumnCheckBox);
        wait.until(ExpectedConditions.visibilityOfAllElements(customerCheckboxList));
        List<WebElement> customerIdList = Element.GetListOfAllElements(CustomersPage.tableCellCustomerId);
        Constants.customers = customerIdList.get(0).getText();
        Element.javaScriptClickWebElement(customerCheckboxList.get(0), "customer_id");
    }

    @When("^Link customers to new case for consents \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void linkCustomersToNewCaseForConsents(String typeSubType, String consent) {
        WebDriverWait wait = new WebDriverWait(driver,(60));
        wait.until(ExpectedConditions.elementToBeClickable(CustomersPage.imgButtonCreateCaseOnSelectedCustomers));
        Element.click(CustomersPage.imgButtonCreateCaseOnSelectedCustomers, "Create case on selected customer(s)");
        Element.enterText(CreateCasePage.textAreaCaseDescription1, "Enter Case Description", "CASE_DESCRIPTION");
        Element.select(AllCasesPage.dropdownTypeSubType, "Type_Sub_Type", typeSubType);
        Element.click(CreateCasePage.buttonContinue, "Click Continue");
        Element.select(CustomersPage.dropdownConsent, "Consent", consent);
        Element.click(CreateCasePage.buttonSave, "Click Save");
    }

    @When("^Link customers to new Alert for consents \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void linkCustomersToNewAlertForConsents(String typeSubType, String consent) {
        WebDriverWait wait = new WebDriverWait(driver,(60));
        wait.until(ExpectedConditions.elementToBeClickable(CustomersPage.imgButtonCreateCaseOnSelectedCustomers));
        Element.scrolldown();
        Element.javaScriptClick(CustomersPage.selectAll, "Check Box");
        Element.click(CustomersPage.imgButtonCreateAlertOnSelectCustomers,
                "Image icon:Create Alert on Selected Customers");
        Element.enterText(CreateAlertPage.textAreaAlertDescription, "Type Alert Description", "Alert_Description");
        Element.select(AllCasesPage.dropdownTypeSubType, "Type_Sub_Type", typeSubType);
        Element.click(CreateCasePage.buttonContinue, "Click Continue");
        Element.enterText(CreateAlertPage.inputReportingSortCode2, "Enter Reporting Sort code", "111111");
        Element.select(CustomersPage.dropdownConsent, "Consent", consent);
        Element.click(CreateCasePage.buttonSave, "Click Save");
        String alertId = Element.getText(AllAlertsPage.alertId);
        if (Constants.alertId.equals(""))
        {
            Constants.alertId = alertId;
        } else {
            Constants.alertId1 = alertId;
        }
    }

    @SuppressWarnings("deprecation")
    @When("^Search customer \"([^\"]*)\",\"([^\"]*)\"$")
    public void searchCustomer(String customerId, String customerType) throws Throwable {
        Element.click(CustomersPage.buttonClear, "Clear");
        Element.enterText(CustomersPage.inputCustomerId, "Customer Id", customerId);
        if (Element.IsDisplayed(CustomersPage.plusButtonSupplementaryAttributes)) {
            Element.click(CustomersPage.plusButtonSupplementaryAttributes, "SUPPLEMENTARY ATTRIBUTES plus button");
        } else {
            Assert.assertTrue(false);
        }
        Element.select(CustomersPage.dropdownCustomerType, "CustomerType", customerType);
        Element.click(CustomersPage.buttonSearch, "Search");
        WebDriverWait wait = new WebDriverWait(driver,(60));
        wait.until(ExpectedConditions.elementToBeClickable(CustomersPage.tableCellCustomerName));
        Element.javaScriptClick(CustomersPage.tableCellCustomerName, "Customer");
    }

    @SuppressWarnings("deprecation")
    @When("^Search customer by \"([^\"]*)\",\"([^\"]*)\"$")
    public void searchCustomerBy(String customerName, String customerType) throws Throwable {
        Element.click(CustomersPage.buttonClear, "Clear");
        if (customerName.equals("")) {
            Element.enterText(CustomersPage.inputCustomerName, "Customer Name", Constants.name);
        } else {
            Element.enterText(CustomersPage.inputCustomerName, "Customer Name", customerName);
        }
        if (Element.IsDisplayed(CustomersPage.plusButtonSupplementaryAttributes)) {
            Element.click(CustomersPage.plusButtonSupplementaryAttributes, "SUPPLEMENTARY ATTRIBUTES plus button");
        } else {
            Assert.assertTrue(false);
        }
        Element.select(CustomersPage.dropdownCustomerType, "CustomerType", customerType);
        Element.click(CustomersPage.buttonSearch, "Search");
        WebDriverWait wait = new WebDriverWait(driver,(60));
        wait.until(ExpectedConditions.elementToBeClickable(CustomersPage.tableCellCustomerName));
        if (Constants.mainSubject.equalsIgnoreCase("")) {
            Constants.mainSubject = Element.getText(CustomersPage.tableCellCustomerName);
        } else {
            Constants.otherCustomer = Element.getText(CustomersPage.tableCellCustomerName);
        }
        Element.javaScriptClick(CustomersPage.tableCellCustomerName, "Customer");
    }

    @When("^Search \"([^\"]*)\",\"([^\"]*)\" and select (\\d+) from that list$")
    public void searchSelectFromThatList(String customerId, String customerType, int limit) throws Throwable {
        Element.click(CustomersPage.buttonClear, "Clear");
        Element.enterText(CustomersPage.inputCustomerId, "Customer Name", customerId);
        Element.IsDisplayed(CustomersPage.plusButtonSupplementaryAttributes);
        Element.click(CustomersPage.plusButtonSupplementaryAttributes, "SUPPLEMENTARY ATTRIBUTES plus button");
        Element.select(CustomersPage.dropdownCustomerType, "CustomerType", customerType);
        Element.click(CustomersPage.buttonSearch, "Search");
        WebDriverWait wait = new WebDriverWait(driver,(60));
        Constants.mainSubject = Element.getText(CustomersPage.tableCellCustomerName);
        int next = limit / 20;
        limit = limit % 20;
        for (int i = 0; i < next; i++) {
            wait.until(ExpectedConditions.visibilityOfAllElementsLocatedBy(CustomersPage.tableCellCustomerName));
            Element.javaScriptClick(CustomersPage.checkboxCustomerAll, "CustomerList");
            Element.scrolldown();
            Element.javaScriptClick(CustomersPage.buttonNextPage, "NextPage");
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

    @Then("^Verify other identification is read only$")
    public void verifyOtherIdentificationIsReadOnly() throws Throwable {
        Element.click(CustomersPage.tabAssociatedInformation, "AssociatedInformation");
        Element.scrolldown();
        Element.click(CustomersPage.imgOtherIdentification, "Image_OtherInformation");
        boolean btnDelete = Element.IsDisplayed(CustomersPage.editDelete);
        boolean btnSave = Element.IsDisplayed(CustomersPage.editSave);
        assertTrue(!btnSave && !btnDelete);
        Element.screenShot("C:\\LBGAutomationPack_08Nov\\LBGPackage_16May2022\\target\\ScreenShots\\ReadOnly");
        Element.click(CustomersPage.linkClose, "Close");
    }

    @SuppressWarnings("deprecation")
    @Then("^Verify number field is mandatory in add passport popup$")
    public void verifyNumberFieldIsMandatoryInAddPassportPopup() throws Throwable {
        Element.click(CustomersPage.tabAssociatedInformation, "AssociatedInformation");
        Element.scrollUp();
        Element.click(CustomersPage.imgAddItem, "Add Item");
        Element.click(CustomersPage.linkAddPassport, "AddPassport");
        Element.click(CustomersPage.buttonPassportSave, "Save");
        String text = Element.getText(CustomersPage.errorMessage);
        if (text.contains("Number is mandatory")) {
            Assert.assertTrue(true);
        } else {
            Assert.assertTrue(false);
        }
    }

    @Then("^Add passport details \"([^\"]*)\",\"([^\"]*)\" and verify$")
    public void addPassportDetailsAndVerify(String number, String countryOfIssue) throws Throwable {
        Element.click(CustomersPage.imgAddItem, "Add Item");
        Element.click(CustomersPage.linkAddPassport, "AddPassport");
        Element.select(CustomersPage.dropdownCountryOfIssue, "CountryOfIssue", countryOfIssue);
        Element.enterText(CustomersPage.inputNumber, "Number", number);
        Element.click(CustomersPage.buttonPassportSave, "Save");
        Element.scrolldown();
        Element.click(CustomersPage.imgEditPassport, "EditPassport");
        assertEquals(number, Element.getTextByValue(CustomersPage.inputNumber));
        Constants.number = number;
        assertEquals(countryOfIssue, Element.getText(CustomersPage.editDropdownCountryOfIssueSelected));
        Constants.country = countryOfIssue;
        Element.click(CustomersPage.buttonPassportSave, "Save");
    }

    @Then("^Add passport details \"([^\"]*)\",\"([^\"]*)\"$")
    public void addPassportDetails(String number, String countryOfIssue) throws Throwable {
        Element.click(CustomersPage.imgAddItem, "Add Item");
        Element.click(CustomersPage.linkAddPassport, "AddPassport");
        Element.enterText(CustomersPage.inputNumber, "Number", number);
        Element.selectByValue(CustomersPage.dropdownCountryOfIssue, "CountryOfIssue", countryOfIssue);
        if (Element.IsDisplayed(CustomersPage.editSave2)) {
            Element.javaScriptClick(CustomersPage.editSave2, "Save");
        } else {
            Element.javaScriptClick(CustomersPage.editSave1, "Save");
        }
        Element.scrolldown();
        Element.click(CustomersPage.imgEditPassport, "EditPassport");
        assertEquals(number, Element.getTextByValue(CustomersPage.inputNumber));
        Constants.number = number;
        assertEquals(countryOfIssue, Element.getTextByValue(CustomersPage.editDropdownCountryOfIssueSelected));
        Constants.country = countryOfIssue;
        if (Element.IsDisplayed(CustomersPage.editSave2)) {
            Element.javaScriptClick(CustomersPage.editSave2, "Save");
        } else {
            Element.javaScriptClick(CustomersPage.editSave1, "Save");
        }
    }

    @When("^Add passport details \"([^\"]*)\",\"([^\"]*)\" and verify for other customer$")
    public void addPassportDetailsAndVerifyForOtherCustomer(String number, String countryOfIssue)
            throws Throwable {
        List<WebElement> elements = Element.GetListOfAllElements(CustomersPage.listCustomersName);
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
                Element.click(CustomersPage.linkAddPassport, "AddPassport");
                Element.enterText(CustomersPage.inputNumber, "Number", number);
                Element.selectByValue(CustomersPage.dropdownCountryOfIssue, "CountryOfIssue", countryOfIssue);
                Element.click(CustomersPage.buttonPassportSave, "Save");
                Element.scrolldown();
                Element.click(CustomersPage.imgEditPassport, "EditPassport");
                assertEquals(number, Element.getTextByValue(CustomersPage.inputNumber));
                Constants.number1 = number;
                assertEquals(countryOfIssue, Element.getTextByValue(CustomersPage.editDropdownCountryOfIssueSelected));
                Constants.country1 = countryOfIssue;
                Element.click(CustomersPage.buttonPassportSave, "Save");
                break;
            }
        }
    }

    @When("^Add passport details \"([^\"]*)\",\"([^\"]*)\" and verify for other party$")
    public void addPassportDetailsAndVerifyForOtherParty(String number, String countryOfIssue) throws Throwable {
        List<WebElement> elements = Element.GetListOfAllElements(AssociatedPartiesPage.tableAssociatedParty);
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
                Element.click(CustomersPage.linkAddPassport, "AddPassport");
                Element.enterText(CustomersPage.inputNumber, "Number", number);
                Element.selectByValue(CustomersPage.dropdownCountryOfIssue, "CountryOfIssue", countryOfIssue);
                Element.click(CustomersPage.buttonPassportSave, "Save");
                Element.scrolldown();
                Element.click(CustomersPage.imgEditPassport, "EditPassport");
                assertEquals(number, Element.getTextByValue(CustomersPage.inputNumber));
                Constants.number1 = number;
                assertEquals(countryOfIssue, Element.getTextByValue(CustomersPage.editDropdownCountryOfIssueSelected));
                Constants.country1 = countryOfIssue;
                Element.click(CustomersPage.buttonPassportSave, "Save");
                break;
            }
        }
    }

    @Then("^Verify passport number \"([^\"]*)\" is displayed in tree view$")
    public void verifyPassportNumberIsDisplayedInTreeView(String Number) throws Throwable {
        Element.scrolldown();
        String Passport = Element.getText(CustomersPage.treeViewPassport);
        if (Passport.contains(Number)) {
            assertTrue(true);
        } else {
            assertTrue(false);
        }
    }

    @SuppressWarnings("deprecation")
    @Then("^Edit passport details \"([^\"]*)\",\"([^\"]*)\" and verify$")
    public void editPassportDetailsAndVerify(String number, String countryOfIssue) throws Throwable {
        Element.scrolldown();
        Element.click(CustomersPage.imgEditPassport, "EditPassport");
        driver.findElement(By.xpath("//input[@name='NUMBERID']")).clear();
        Element.select(CustomersPage.dropdownCountryOfIssue, "CountryOfIssue", countryOfIssue);
        Element.enterText(CustomersPage.inputNumber, "Number", number);
        Element.click(CustomersPage.buttonPassportSave, "Save");
        Element.click(CustomersPage.imgEditPassport, "EditPassport");
        assertEquals(number, Element.getTextByValue(CustomersPage.inputNumber));
        assertEquals(countryOfIssue, Element.getText(CustomersPage.editDropdownCountryOfIssueSelected));
        Element.click(CustomersPage.buttonPassportSave, "Save");
    }

    @Then("^Edit passport details \"([^\"]*)\",\"([^\"]*)\" and verify error message$")
    public void editPassportDetailsAndVerifyErrorMessage(String number, String countryOfIssue) throws Throwable {
        Element.scrolldown();
        Element.click(CustomersPage.imgEditPassport, "EditPassport");
        driver.findElement(By.xpath("//input[@name='NUMBERID']")).clear();
        Element.select(CustomersPage.dropdownCountryOfIssue, "CountryOfIssue", countryOfIssue);
        Element.enterText(CustomersPage.inputNumber, "Number", number);
        Element.click(CustomersPage.buttonPassportSave, "Save");
        String text = Element.getText(CustomersPage.errorMessage);
        if (text.contains(
                "Passport Country of Issue/Nationality has been set as 'United Kingdom', the Passport Number should be defined with exactly 9 digits.")) {
            assertTrue(true);
        } else {
            assertTrue(false);
        }
    }

    @Then("^Verify mandatory fields in address popup$")
    public void verifyMandatoryFieldsInAddressPopup() throws Throwable {
        Element.click(CustomersPage.tabAssociatedInformation, "AssociatedInformation");
        Element.click(CustomersPage.imgAddItem, "Add Item");
        Element.javaScriptClick(CustomersPage.buttonAddAddress, "Add Address");
        Element.javaScriptClick(CustomersPage.editSave, "Save");
        String text = Element.getText(CustomersPage.errorMessage);
        if (!text.contains("CFG-10021 - Address Line 1 is mandatory."))
        {
            assertTrue(false);
        }
        if (!text.contains("CFG-10021 - Address Line 2 is mandatory."))
        {
            assertTrue(false);
        }

        if (!text.contains("CFG-10021 - ZIP/Postal Code is mandatory."))
        {
            assertTrue(false);
        }
        Constants.currentAddress = "";
        Constants.currentAddress1 = "";
        Constants.currentAddress2 = "";
    }

    @Then("^Verify address line 1 is mandatory$")
    public void verifyAddressLine1IsMandatory() throws Throwable {
        Element.click(CustomersPage.tabAssociatedInformation, "AssociatedInformation");
        Element.click(CustomersPage.imgAddItem, "Add Item");
        Element.javaScriptClick(CustomersPage.buttonAddAddress, "Add Address");
        Element.enterText(CustomersPage.inputAddressLine2, "Address_line2", "AddressLine2");
        Element.enterText(CustomersPage.inputZip, "Zip", "123321");
        Element.javaScriptClick(CustomersPage.editSave, "Save");
        String text = Element.getText(CustomersPage.errorMessage);
        if (!text.contains("Address Line 1 is mandatory.")  ) {
            assertTrue(false);
        }
    }

    @Then("^Verify address line 2 is mandatory$")
    public void verifyAddressLine2IsMandatory() throws Throwable {
        Element.click(CustomersPage.tabAssociatedInformation, "AssociatedInformation");
        Element.click(CustomersPage.imgAddItem, "Add Item");
        Element.javaScriptClick(CustomersPage.buttonAddAddress, "Add Address");
        Element.enterText(CustomersPage.inputAddressLine1, "Address_line1", "AddressLine1");
        Element.enterText(CustomersPage.inputZip, "Zip", "123321");
        Element.javaScriptClick(CustomersPage.editSave, "Save");
        String text = Element.getText(CustomersPage.errorMessage);
        if (!text.contains("CFG-10021 - Address Line 2 is mandatory.")  ) {
            assertTrue(false);
        }
    }

    @Then("^Verify zip / postal code is mandatory$")
    public void verifyZipPostalCodeIsMandatory() throws Throwable {
        Element.click(CustomersPage.tabAssociatedInformation, "AssociatedInformation");
        Element.click(CustomersPage.imgAddItem, "Add Item");
        Element.javaScriptClick(CustomersPage.buttonAddAddress, "Add Address");
        Element.enterText(CustomersPage.inputAddressLine1, "Address_line1", "AddressLine1");
        Element.enterText(CustomersPage.inputAddressLine2, "Address_line2", "AddressLine2");
        Element.javaScriptClick(CustomersPage.editSave, "Save");
        String text = Element.getText(CustomersPage.errorMessage);
        if ( !text.contains("CFG-10021 - ZIP/Postal Code is mandatory.")  ) {
            assertTrue(false);
        }
    }

    @Then("^Select \"([^\"]*)\" in country of issue and verify number field is nine digits long$")
    public void selectValueInCountryOfIssueAndVerifyNumberFieldIsNineDigitsLong(String countryOfIssue) throws Throwable {
        Element.click(CustomersPage.imgAddItem, "Add Item");
        Element.click(CustomersPage.linkAddPassport, "AddPassport");
        Element.select(CustomersPage.dropdownCountryOfIssue, "CountryOfIssue", countryOfIssue);
        Element.enterText(CustomersPage.inputNumber, "Number", "12345678");
        Element.click(CustomersPage.buttonPassportSave, "Save");
        String text = Element.getText(CustomersPage.errorMessage);
        if (text.contains(
                "Passport Country of Issue/Nationality has been set as 'United Kingdom', the Passport Number should be defined with exactly 9 digits.")) {
            assertTrue(true);
        } else {
            assertTrue(false);
        }
    }

    @SuppressWarnings("deprecation")
    @Then("^Verify \"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\" and \"([^\"]*)\" values present in address type$")
    public void verifyValuesPresentInAddressType(String value1, String value2, String value3, String value4,
            String value5, String value6) throws Throwable {
        Element.click(CustomersPage.imgAddItem, "Add Item");
        Element.click(CustomersPage.buttonAddAddress, "Add Address");
        List<WebElement> elements = driver.findElements(By.xpath("//select[@name='ADDRESS_TYPE_CODE']//option"));
        String[] values = { value1, value2, value3, value4, value5, value6 };
        int count = 0;
        for (int i = 0; i < elements.size(); i++) {
            for (int j = 0; j < values.length; j++) {
                if (elements.get(i).getText().contains(values[j])) {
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

    @When("^Add address details \"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\" and \"([^\"]*)\"$")
    public void addAddressDetailsAnd(String currentAddress, String addressLine1,String addressLine2,String zip, String type) throws Throwable {
        Element.javaScriptClick(CustomersPage.imgAddItem, "Add Item");
        Element.javaScriptClick(CustomersPage.buttonAddAddress, "Add Address");
        Element.select(CustomersPage.dropdownCurrentAddress, "CurrentAddress", currentAddress);
        Element.enterText(CustomersPage.inputAddressLine1, "Address_line1", addressLine1);
        Element.enterText(CustomersPage.inputAddressLine2, "Address_line2", addressLine2);
        Element.enterText(CustomersPage.inputZip, "Zip", zip);
        Element.select(CustomersPage.dropdownAddAddressType, "Type", type);
        Element.click(CustomersPage.editSave, "Save");
    }

    @Then("^Add address details \"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\" and cancel$")
    public void addAddressDetailsAndCancel(String currentAddress, String addressLine1,String addressLine2,String zip, String type) throws Throwable {
        Element.click(CustomersPage.imgAddItem, "Add Item");
        Element.click(CustomersPage.buttonAddAddress, "Add Address");
        Element.select(CustomersPage.dropdownCurrentAddress, "CurrentAddress", currentAddress);
        Element.enterText(CustomersPage.inputAddressLine1, "Address_line1", addressLine1);
        Element.enterText(CustomersPage.inputAddressLine2, "Address_line2", addressLine2);
        Element.enterText(CustomersPage.inputZip, "Zip", zip);
        Element.select(CustomersPage.dropdownAddAddressType, "Type", type);
        Element.javaScriptClick(CustomersPage.buttonCancel, "cancel");
        assertFalse(Element.IsDisplayed(CustomersPage.editAddress));
    }

    @Then("^Verify address details \"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\" and address type dropdown$")
    public void verifyAddressDetailsAndAddressTypeDropdown(String currentAddress, String addressLine1,String addressLine2,String zip, String type)
            throws Throwable {
        List<WebElement> list = Element.GetListOfAllElements(CustomersPage.editAddress);
        String address = "";
        if (list.size() == 1) {
            Element.javaScriptClick(CustomersPage.editAddress, "edit");
            Constants.addressLineOne = addressLine1;
        } else if (list.size() > 1)
        {
            Element.javaScriptClick(CustomersPage.editAddress, "edit");
            address = Element.getTextByValue(CustomersPage.inputAddressLine1).trim();
            if (!address.equals(addressLine1))
            {
                Element.javaScriptClick(CustomersPage.buttonCancel, "cancel");
                Element.javaScriptClickWebElement(driver.findElement(By.xpath("(//div[@id='dAddresses']//img)[2]")), "edit");
            }
            Constants.addressLineOne1 = addressLine1;
        }
        address = Element.getTextByValue(CustomersPage.inputAddressLine1).trim();
        assertEquals(addressLine1, address);
        assertEquals(currentAddress, Element.getText(CustomersPage.editCurrentAddressSelected));
        assertEquals(type, Element.getText(CustomersPage.editTypeSelected));
        String address2 = Element.getTextByValue(CustomersPage.inputAddressLine2).trim();
        String postalCode = Element.getTextByValue(CustomersPage.inputZip).trim();
        assertEquals(addressLine2, address2);
        assertEquals(zip, postalCode);
        if (Constants.type.equals("")) {
            Constants.type = type;
        } else if (Constants.type1.equals("")) {
            Constants.type1 = type;
        } else {
            Constants.type2 = type;
        }
        List<WebElement> elements = driver.findElements(By.xpath("//select[@name='ADDRESS_TYPE_CODE']//option"));
        String[] values = { "Accommodation", "Home", "Other", "Registered", "Trading", "Unknown" };
        int count = 0;
        for (int i = 0; i < elements.size(); i++) {
            for (int j = 0; j < values.length; j++) {
                if (elements.get(i).getText().contains(values[j])) {
                    count++;
                }
            }
        }
        assertTrue(count == 6);
        Element.javaScriptClick(CustomersPage.editSave, "Save");
    }

    @When("^Add address details \"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\" and \"([^\"]*)\" for other customer$")
    public void addAddressDetailsAndForOtherCustomer(String currentAddress, String addressLine1,String addressLine2,String zip, String type)
            throws Throwable {
        List<WebElement> elements = Element.GetListOfAllElements(CustomersPage.listCustomersName);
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
                Element.click(CustomersPage.buttonAddAddress, "Add Address");
                Element.select(CustomersPage.dropdownCurrentAddress, "CurrentAddress", currentAddress);
                Element.enterText(CustomersPage.inputAddressLine1, "Address_line1", addressLine1);
                Element.enterText(CustomersPage.inputAddressLine2, "Address_line2", addressLine2);
                Element.enterText(CustomersPage.inputZip, "Zip", zip);
                Element.select(CustomersPage.dropdownAddAddressType, "Type", type);
                Element.click(CustomersPage.editSave, "Save");
                break;
            }
        }
    }

    @When("^Add address details \"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\" and \"([^\"]*)\" for other party$")
    public void addAddressDetailsAndForOtherParty(String currentAddress, String addressLine1,String addressLine2,String zip, String type)
            throws Throwable {
        List<WebElement> elements = Element.GetListOfAllElements(AssociatedPartiesPage.tableAssociatedParty);
        for (int k = 1; k <= elements.size(); k++) {
            String text = driver.findElement(By.xpath(
                    "(//table[contains(@id,'LBG_EIM_Case_OtherAssociatedParties_interactiveListTable')]//tbody//tr//td[contains(@class,'ASSOCIATED_PARTY_NAME')]//a)["
                            + k + "]"))
                    .getText();
            if (!text.equalsIgnoreCase(Constants.mainSubject)) {
                Element.scrolldown();
                driver.findElement(By.xpath("(//table[contains(@id,'LBG_EIM_Case_OtherAssociatedParties_interactiveListTable')]//tbody//tr//td[contains(@class,'ASSOCIATED_PARTY_NAME')]//a)[" + k + "]")).click();
                Element.click(CustomersPage.tabAssociatedInformation, "AssociatedInformation");
                Element.click(CustomersPage.imgAddItem, "Add Item");
                Element.click(CustomersPage.buttonAddAddress, "Add Address");
                Element.select(CustomersPage.dropdownCurrentAddress, "CurrentAddress", currentAddress);
                Element.enterText(CustomersPage.inputAddressLine1, "Address_line1", addressLine1);
                Element.enterText(CustomersPage.inputAddressLine2, "Address_line2", addressLine2);
                Element.enterText(CustomersPage.inputZip, "Zip", zip);
                Element.select(CustomersPage.dropdownAddAddressType, "Type", type);
                Element.click(CustomersPage.editSave, "Save");
                break;
            }
        }
    }

    @Then("^Verify address details \"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\" and values \"([^\"]*)\",\"([^\"]*)\" and \"([^\"]*)\" present in current address dropdown$")
    public void verifyAddressDetailsAndValuesPresentInCurrentAddressDropdown(String currentAddress, String addressLine1,
            String addressLine2,String zip,String type, String yes, String no, String unknown) throws Throwable {
        List<WebElement> list = Element.GetListOfAllElements(CustomersPage.editAddress);
        String address = "";
        if (list.size() == 1) {
            Element.javaScriptClick(CustomersPage.editAddress, "edit");
            address = Element.getTextByValue(CustomersPage.inputAddressLine1).trim();
            Constants.addressLineOne = address;
            Constants.addressLineTwo = addressLine2;
            Constants.number = zip;
        } else if (list.size() > 1)
        {
            Element.javaScriptClick(CustomersPage.editAddress, "edit");
            address = Element.getTextByValue(CustomersPage.inputAddressLine1).trim();
            if (!address.equals(addressLine1))
            {
                Element.javaScriptClick(CustomersPage.buttonCancel, "cancel");
                Element.javaScriptClickWebElement(driver.findElement(By.xpath("(//div[@id='dAddresses']//img)[2]")), "edit");
                address = Element.getTextByValue(CustomersPage.inputAddressLine1).trim();
            }
            Constants.addressLineOne1 = address;
        }
        if (Constants.currentAddress.equals(""))
        {
            Constants.currentAddress = currentAddress;
        } else if (Constants.currentAddress1.equals(""))
        {
            Constants.currentAddress1 = currentAddress;
        } else {
            Constants.currentAddress2 = currentAddress;
        }
        assertEquals(addressLine1, address);
        assertEquals(currentAddress, Element.getText(CustomersPage.editCurrentAddressSelected));
        String address2 = Element.getTextByValue(CustomersPage.inputAddressLine2).trim();
        String postalCode = Element.getTextByValue(CustomersPage.inputZip).trim();
        assertEquals(addressLine2, address2);
        assertEquals(zip, postalCode);
        assertEquals(type, Element.getText(CustomersPage.editTypeSelected));
        List<WebElement> elements = driver.findElements(By.xpath("//select[@name='CURRENTADDRESS']//option"));
        String[] values = { yes, no, unknown };
        int count = 0;
        for (int i = 0; i < elements.size(); i++) {
            for (int j = 0; j < values.length; j++) {
                if (elements.get(i).getText().contains(values[j])) {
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


    @Then("^Verify mandatory fields in edit screen$")
    public void verifyMandatoryFieldsInEditScreen() throws Throwable {
        Element.javaScriptClick(CustomersPage.editAddress, "edit");
        Element.clearText(CustomersPage.inputAddressLine1);
        Element.clearText(CustomersPage.inputAddressLine2);
        Element.clearText(CustomersPage.inputZip);
        Element.javaScriptClick(CustomersPage.editSave, "Save");
        String text = Element.getText(CustomersPage.errorMessage);
        if (!text.contains("Address Line 1 is mandatory."))
        {
            assertTrue(false);
        }
        if (!text.contains("Address Line 2 is mandatory."))
        {
            assertTrue(false);
        }
        if (!text.contains("ZIP/Postal Code is mandatory."))
        {
            assertTrue(false);
        }
    }

    @Then("^Verify address line 1 is mandatory in edit screen$")
    public void verifyAddressLine1IsMandatoryInEditScreen() throws Throwable {
        Element.javaScriptClick(CustomersPage.editAddress, "edit");
        Element.clearText(CustomersPage.inputAddressLine1);
        Element.javaScriptClick(CustomersPage.editSave, "Save");
        String text = Element.getText(CustomersPage.errorMessage);
        if (text.contains("Address Line 1 is mandatory")  ) {
            assertTrue(true);
        } else {
            assertTrue(false);
        }
    }

    @Then("^Verify address line 2 is mandatory in edit screen$")
    public void verifyAddressLine2IsMandatoryInEditScreen() throws Throwable {
        Element.javaScriptClick(CustomersPage.editAddress, "edit");
        Element.clearText(CustomersPage.inputAddressLine2);
        Element.javaScriptClick(CustomersPage.editSave, "Save");
        String text = Element.getText(CustomersPage.errorMessage);
        if (text.contains("Address Line 2 is mandatory.") ) {
            assertTrue(true);
        } else {
            assertTrue(false);
        }
    }

    @Then("^Verify zip / postal code is mandatory in edit screen$")
    public void verifyZipPostalCodeIsMandatoryInEditScreen() throws Throwable {
        Element.javaScriptClick(CustomersPage.editAddress, "edit");
        Element.clearText(CustomersPage.inputZip);
        Element.javaScriptClick(CustomersPage.editSave, "Save");
        String text = Element.getText(CustomersPage.errorMessage);
        if ( text.contains("ZIP/Postal Code is mandatory.") ) {
            assertTrue(true);
        } else {
            assertTrue(false);
        }
    }

    @SuppressWarnings("deprecation")
    @Then("^Verify \"([^\"]*)\" is not present in tree view$")
    public void verifyTypeIsNotPresentInTreeView(String type) throws Throwable {
        List<WebElement> list = Element.GetListOfAllElements(CustomersPage.addressTreeView);
        for (int i = 0; i < list.size(); i++) {
            String text = list.get(i).getText().trim();
            if (!text.contains(type)) {
                assertTrue(true);
            } else {
                assertTrue(false);
            }
        }
    }

    @When("^Edit address details \"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\" and \"([^\"]*)\"$")
    public void editAddressDetails(String currentAddress, String addressLineOne,String addressLineTwo,String zip, String addressType,String addressToEdit) throws Throwable {
        List<WebElement> list = Element.GetListOfAllElements(CustomersPage.editAddress);
        String address = "";
        if (list.size() == 1) {
            Element.javaScriptClick(CustomersPage.editAddress, "edit");
        } else if (list.size() > 1)
        {
            Element.javaScriptClick(CustomersPage.editAddress, "edit");
            address = Element.getTextByValue(CustomersPage.inputAddressLine1).trim();
            if (!address.equals(addressToEdit))
            {
                Element.javaScriptClick(CustomersPage.buttonCancel, "cancel");
                Element.javaScriptClickWebElement(driver.findElement(By.xpath("(//div[@id='dAddresses']//img)[2]")), "edit");
            }
        }
        Element.IsDisplayed(CustomersPage.dropdownCurrentAddress);
        Element.select(CustomersPage.dropdownCurrentAddress, "CurrentAddress", currentAddress);
        Element.enterText(CustomersPage.editAddressLine1, "AddressLine1", addressLineOne);
        Element.enterText(CustomersPage.inputAddressLine2, "Address_line2", addressLineTwo);
        Element.enterText(CustomersPage.inputZip, "Zip", zip);
        Element.select(CustomersPage.editType, "Type", addressType);
        Element.javaScriptClick(CustomersPage.editSave, "Save");
    }

    @When("^Link new case \"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\"$")
    public void linkNewCase(String typeSubType, String caseDescription, String consent) throws Throwable {
        Element.scrolldown();
        Element.click(CustomersPage.buttonCreateNewCaseOnCustomer, "Link A Case");
        Element.enterText(CreateCasePage.textAreaCaseDescription1, "Enter Case Description", caseDescription);
        Element.select(CreateCasePage.dropdownTypeSubType, "Select Domain Id", typeSubType);
        Element.click(CreateCasePage.buttonContinue, "Click Continue");
        Element.select(CreateCasePage.dropdownConsent, "Consent Type", consent);
        Element.click(CreateCasePage.buttonSave, "Click Save");
    }

    @Then("^Verify \"([^\"]*)\",\"([^\"]*)\" and \"([^\"]*)\" values present in current address dropdown$")
    public void verifyValuesPresentInCurrentAddressDropdown(String yes, String no, String unknown) throws Throwable {
        Element.click(CustomersPage.imgAddItem, "Add Item");
        Element.click(CustomersPage.buttonAddAddress, "Add Address");
        List<WebElement> elements = driver.findElements(By.xpath("//select[@name='CURRENTADDRESS']//option"));
        String[] values = { yes, no, unknown };
        int count = 0;
        for (int i = 0; i < elements.size(); i++) {
            for (int j = 0; j < values.length; j++) {
                if (elements.get(i).getText().contains(values[j])) {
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
        Element.click(CustomersPage.linkAddEmail, "Add Email");
        Element.javaScriptClick(CustomersPage.editSave, "Save");
        String text = Element.getText(CustomersPage.errorMessage);
        if (text.contains("Email Address is mandatory.")) {
            assertTrue(true);
        } else {
            assertTrue(false);
        }

    }

    @When("^Verify fields present in add email address popup$")
    public void verifyFieldsPresentInEmailAddressPopup() throws Throwable {
        Element.click(CustomersPage.tabAssociatedInformation, "AssociatedInformation");
        Element.click(CustomersPage.imgAddItem, "Add Item");
        Element.click(CustomersPage.linkAddEmail, "Add Email");
        boolean email = Element.IsDisplayed(CustomersPage.inputEmail);
        boolean currentAddress = Element.IsDisplayed(CustomersPage.dropdown_CurrentAddressEmail);
        boolean type = Element.IsDisplayed(CustomersPage.dropdownEmailType);
        boolean from = Element.IsDisplayed(CustomersPage.inputValidFrom);
        boolean to = Element.IsDisplayed(CustomersPage.inputValidTo);
        boolean save = Element.IsDisplayed(CustomersPage.editSave);
        boolean cancel = Element.IsDisplayed(CustomersPage.buttonCancel);
        assertTrue(email && currentAddress && type && from && to && save && cancel );
        Element.javaScriptClick(CustomersPage.buttonCancel,"cancel");
    }

    @Then("^Verify error message for invalid \"([^\"]*)\"$")
    public void verifyErrorMessageForInvalidEmail(String email) throws Throwable {
        Element.click(CustomersPage.tabAssociatedInformation, "AssociatedInformation");
        Element.click(CustomersPage.imgAddItem, "Add Item");
        Element.click(CustomersPage.linkAddEmail, "Add Email");
        Element.enterText(CustomersPage.inputEmail, "Email", email);
        Element.javaScriptClick(CustomersPage.editSave, "Save");
        String error = "WRN5605 - Address should contain an '@' sign and a standard email address format.";
        if (!Element.getText(CustomersPage.errorMessage).contains(error))
        {
            assertTrue(false);
        }
    }

    @Then("^Verify \"([^\"]*)\" address field is not accepting more than (\\d+) characters$")
    public void verifyAddressFieldIsNotAcceptingMoreThanCharacters(String email, int limit) throws Throwable {
        Element.click(CustomersPage.tabAssociatedInformation, "AssociatedInformation");
        Element.click(CustomersPage.imgAddItem, "Add Item");
        Element.click(CustomersPage.linkAddEmail, "Add Email");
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

    @When("^Add email \"([^\"]*)\" address$")
    public void addEmailAddress(String email) throws Throwable {
        Element.click(CustomersPage.tabAssociatedInformation, "AssociatedInformation");
        Element.click(CustomersPage.imgAddItem, "Add Item");
        Element.click(CustomersPage.linkAddEmail, "Add Email");
        Element.enterText(CustomersPage.inputEmail, "Email", email);
        Element.javaScriptClick(CustomersPage.editSave, "Save");
    }

    @Then("^Verify email \"([^\"]*)\" is present in edit email address$")
    public void verifyEmailIsPresentInEditEmailAddress(String email) throws Throwable {
        Element.scrolldown();
        Element.click(CustomersPage.editEmail, "Edit email");
        assertEquals(email,Element.getTextByValue(CustomersPage.inputEmail));
        Element.javaScriptClick(CustomersPage.editSave, "Save");
    }

    @Then("^Verify \"([^\"]*)\" is present in edit NIN$")
    public void verifyNinIsPresentInEditNin(String nin) throws Throwable {
        Element.scrolldown();
        Element.click(CustomersPage.editOtherStandard, "Edit OtherStd");
        assertEquals(nin,Element.getTextByValue(CustomersPage.inputInformationValue));
        Element.javaScriptClick(CustomersPage.editSave, "Save");
    }

    @When("^Update invalid \"([^\"]*)\" and verify error message$")
    public void updateInvalidNinAndVerifyErrorMessage(String nin) throws Throwable {
        Element.scrolldown();
        Element.javaScriptClick(CustomersPage.editOtherStandard, "Edit OtherStd");
        Element.select(CustomersPage.dropdownInformationType, "InformationType", "National Insurance Number");
        Element.clearText(CustomersPage.inputInformationValue);
        Element.enterText(CustomersPage.inputInformationValue, "NIN", nin);
        Element.javaScriptClick(CustomersPage.buttonOtherStandardSave, "Save");
        String error = Element.getText(CustomersPage.errorMessage);
        if (!error.contains("WRN5607 - Invalid NI Number provided. A NI Number cannot exceed 9 characters and must be uppercase alphanumeric."))
        {
            assertTrue(false);
        }
    }

    @When("^Update valid \"([^\"]*)\"$")
    public void updateValidNin(String nin) throws Throwable {
        Element.scrolldown();
        Element.javaScriptClick(CustomersPage.editOtherStandard, "Edit OtherStd");
        Element.select(CustomersPage.dropdownInformationType, "InformationType", "National Insurance Number");
        Element.clearText(CustomersPage.inputInformationValue);
        Element.enterText(CustomersPage.inputInformationValue, "NIN", nin);
        Element.javaScriptClick(CustomersPage.buttonOtherStandardSave, "Save");
        Constants.number = nin;
    }

    @When("^Edit email address \"([^\"]*)\"$")
    public void editEmailAddress(String email) throws Throwable {
        Element.scrolldown();
        Element.javaScriptClick(CustomersPage.editEmail, "Edit email");
        Element.clearText(CustomersPage.inputEmail);
        Element.IsDisplayed(CustomersPage.inputEmail);
        Element.enterText(CustomersPage.inputEmail, "Email", email);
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
            List<WebElement> elements = Element.GetListOfAllElements(CustomersPage.listCustomersName);
            for (int k = 1; k <= elements.size() + 1; k++) {
                String text = driver.findElement(By.xpath(
                        "(//table[contains(@id,'LBG_EIM_CaseAssociatedCustomers_interactiveListTable')]//tbody//tr//td[contains(@class,'CUSTOMER_NAME')]//a)["
                            + k + "]"))
                        .getText();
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
            e.printStackTrace();
        }
    }

    @Then("^Verify email is present in tree view \"([^\"]*)\"$")
    public void verifyEmailIsPresentInTreeView(String email) throws Throwable {
        Element.scrolldown();
        String text = Element.getText(CustomersPage.emailTreeView);
        if (text.contains(email)) {
            assertTrue(true);
        } else {
            assertTrue(false);
        }
    }

    @When("^Get gender value of both customers$")
    public void getGenderValueOfBothCustomers() throws Throwable {
        Element.scrolldown();
        List<WebElement> elements = Element.GetListOfAllElements(CustomersPage.listCustomersName);
        for (int k = 1; k <= elements.size(); k++) {
            Element.scrolldown();
            final String text = driver.findElement(By.xpath(
                    "(//table[contains(@id,'LBG_EIM_CaseAssociatedCustomers_interactiveListTable')]//tbody//tr//td[contains(@class,'CUSTOMER_NAME')]//a)["
                            + k + "]"))
                    .getText();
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
    }

    @Then("^Verify mandatory fields in phone number popup$")
    public void verifyMandatoryFieldsInPhoneNumberPopup() throws Throwable {
        Element.click(CustomersPage.tabAssociatedInformation, "AssociatedInformation");
        Element.click(CustomersPage.imgAddItem, "Add Item");
        Element.click(CustomersPage.buttonAddPhoneNumber, "Add Phone");
        Element.javaScriptClick(CustomersPage.editPhoneSave, "Save");
        String text = Element.getText(CustomersPage.errorMessage);
        if (text.contains("Number is mandatory.") && text.contains("Personal / Business is mandatory.")) {
            Assert.assertTrue(true);
        } else {
            Assert.assertTrue(false);
        }
    }

    @Then("^Verify number type \"([^\"]*)\" is not present in phone tree view$")
    public void verifyNumberTypeIsNotPresentInPhoneTreeView(String numberType) throws Throwable {
        List<WebElement> list = Element.GetListOfAllElements(CustomersPage.phoneTreeView);
        for (int i = 0; i < list.size(); i++) {
            String text = list.get(i).getText().trim();
            if (!text.contains(numberType)) {
                assertTrue(true);
            } else {
                assertTrue(false);
            }
        }
    }

    @Then("^Verify country of issue \"([^\"]*)\" is not present in driving licence tree view$")
    public void verifyCountryOfIssueIsNotPresentInDlTreeView(String countryOfIssue) throws Throwable {
        List<WebElement> list = Element.GetListOfAllElements(CustomersPage.drivingLicenceTreeView);
        for (int i = 0; i < list.size(); i++) {
            String text = list.get(i).getText().trim();
            if (!text.contains(countryOfIssue)) {
                assertTrue(true);
            } else {
                assertTrue(false);
            }
        }
    }

    @When("^Add phone number details \"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\"$")
    public void addPhoneNumberDetails(String number, String personalBusiness, String numberType)
            throws Throwable {
        Element.click(CustomersPage.imgAddItem, "Add Item");
        Element.click(CustomersPage.buttonAddPhoneNumber, "Add Number");
        Element.enterText(CustomersPage.inputPhoneNumber, "Number", number);
        Element.select(CustomersPage.dropdownNumPersonalBusiness, "Address_line1", personalBusiness);
        Element.select(CustomersPage.dropdownEditNumberType, "NumberType", numberType);
        Element.javaScriptClick(CustomersPage.editPhoneSave, "Save");
    }

    @When("^Add phone number details \"([^\"]*)\",\"([^\"]*)\" and \"([^\"]*)\" for other customer$")
    public void addPhoneNumberDetailsForOtherCustomer(String number, String personalBusiness,
            String numberType) throws Throwable {
        List<WebElement> elements = Element.GetListOfAllElements(CustomersPage.listCustomersName);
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
                Element.click(CustomersPage.buttonAddPhoneNumber, "Add Number");
                Element.enterText(CustomersPage.inputPhoneNumber, "Number", number);
                Element.select(CustomersPage.dropdownNumPersonalBusiness, "Address_line1", personalBusiness);
                Element.select(CustomersPage.dropdownEditNumberType, "NumberType", numberType);
                Element.javaScriptClick(CustomersPage.editPhoneSave, "Save");
                break;
            }
        }
    }

    @When("^Add phone number details \"([^\"]*)\",\"([^\"]*)\" and \"([^\"]*)\" for other party$")
    public void addPhoneNumberDetailsForOtherParty(String number, String personalBusiness, String numberType)
            throws Throwable {
        List<WebElement> elements = Element.GetListOfAllElements(AssociatedPartiesPage.tableAssociatedParty);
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
                Element.click(CustomersPage.buttonAddPhoneNumber, "Add Number");
                Element.enterText(CustomersPage.inputPhoneNumber, "Number", number);
                Element.select(CustomersPage.dropdownNumPersonalBusiness, "Address_line1", personalBusiness);
                Element.select(CustomersPage.dropdownEditNumberType, "NumberType", numberType);
                Element.javaScriptClick(CustomersPage.editPhoneSave, "Save");
                break;
            }
        }
    }

    @Then("^Verify phone number details \"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\" fields and \"([^\"]*)\",\"([^\"]*)\" number type dropdown values present in edit screen$")
    public void verifyPhoneNumberDetailsArePresentInEditScreen(String number, String personalBusiness,
            String numberType, String fixed, String mobile) throws Throwable {
        List<WebElement> list = Element.GetListOfAllElements(CustomersPage.editPhone);
        String nmbr = "";
        if (list.size() == 1) {
            Element.javaScriptClick(CustomersPage.editPhone, "edit");
            nmbr = Element.getTextByValue(CustomersPage.inputPhoneNumber).trim();
        } else if (list.size() > 1)
        {
            Element.javaScriptClick(CustomersPage.editPhone, "edit");
            nmbr = Element.getTextByValue(CustomersPage.inputPhoneNumber).trim();
            if (!nmbr.equals(number))
            {
                Element.javaScriptClick(CustomersPage.buttonCancel, "cancel");
                Element.javaScriptClickWebElement(list.get(1), "edit");
                nmbr = Element.getTextByValue(CustomersPage.inputPhoneNumber).trim();
            }
        }
        assertEquals(number, nmbr);
        assertEquals(personalBusiness, Element.getText(CustomersPage.personalOrBusinessSelected));
        assertEquals(numberType, Element.getText(CustomersPage.numberTypeSelected));
        if (Constants.type.equals("")) {
            Constants.type = numberType;
        } else if (Constants.type1.equals("")) {
            Constants.type1 = numberType;
        } else {
            Constants.type2 = numberType;
        }
        List<WebElement> elements = driver.findElements(AssociatedPartiesPage.dropdownNumberType);
        String[] values = { fixed, mobile };
        int count = 0;
        for (int i = 0; i < elements.size(); i++) {
            for (int j = 0; j < values.length; j++) {
                if (elements.get(i).getText().contains(values[j])) {
                    count++;
                }
            }
        }
        assertTrue(count == 2);
        Element.javaScriptClick(CustomersPage.editPhoneSave, "Save");
    }

    @Then("^Verify \"([^\"]*)\" and \"([^\"]*)\" values present in number type dropdown in phone number popup$")
    public void verifyValuesPresentInNumberTypeDropdown(String fixed, String mobile) throws Throwable {
        Element.click(CustomersPage.imgAddItem, "Add Item");
        Element.click(CustomersPage.buttonAddPhoneNumber, "Add Phone");
        List<WebElement> elements = driver.findElements(AssociatedPartiesPage.dropdownNumberType);
        String[] values = { fixed, mobile };
        int count = 0;
        for (int i = 0; i < elements.size(); i++) {
            for (int j = 0; j < values.length; j++) {
                if (elements.get(i).getText().contains(values[j])) {
                    count++;
                }
            }
        }
        if (count == 2) {
            assertTrue(true);
        } else {
            assertTrue(false);
        }
        Element.javaScriptClick(CustomersPage.editPhoneSave, "Save");
        Constants.type = "";
        Constants.type1 = "";
        Constants.type2 = "";
    }

    @Then("^Verify \"([^\"]*)\",\"([^\"]*)\" and \"([^\"]*)\" values present in information type dropdown in other item \\(standard\\) popup$")
    public void verifyValuesPresentInInformationTypeDropdown(String informationType1, String informationType2,
            String informationType3) throws Throwable {
        Element.javaScriptClick(CustomersPage.imgAddItem, "Add Item");
        Element.javaScriptClick(CustomersPage.linkAddOtherStandard, "OtherStandard");
        List<WebElement> elements = driver.findElements(By.xpath("//select[@name='STYPE']//option"));
        String[] values = { informationType1, informationType2, informationType3 };
        int count = 0;
        for (int i = 0; i < values.length; i++) {
            for (int j = 0; j < elements.size(); j++) {
                if (elements.get(j).getText().contains(values[i])) {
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

    @When("^Add information type \"([^\"]*)\" and value \"([^\"]*)\"$")
    public void addInformationTypeAndValue(String informationType, String value) throws Throwable {
        Element.click(CustomersPage.imgAddItem, "Add Item");
        Element.click(CustomersPage.linkAddOtherStandard, "OtherStandard");
        Element.select(CustomersPage.dropdownInformationType, "InformationType", informationType);
        Element.enterText(CustomersPage.inputInformationValue, "value", value);
        Constants.email = value;
        Element.javaScriptClick(CustomersPage.buttonOtherStandardSave, "Save");
    }

    @Then("^Verify \"([^\"]*)\" is present in NIN tree view$")
    public void verifyNinPresentInNinTreeView(String nin) throws Throwable {
        Element.scrolldown();
        String text = Element.getText(CustomersPage.treeViewOtherStandard);
        if (text.contains(nin)) {
            assertTrue(true);
        } else {
            assertTrue(false);
        }
    }

    @Then("^Add \"([^\"]*)\" and \"([^\"]*)\", click cancel and verify value is not saved$")
    public void addInformationTypeClickCancelAndVerifyValueIsNotSaved(String informationType, String value) throws Throwable {
        Element.click(CustomersPage.imgAddItem, "Add Item");
        Element.click(CustomersPage.linkAddOtherStandard, "OtherStandard");
        Element.select(CustomersPage.dropdownInformationType, "InformationType", informationType);
        Element.enterText(CustomersPage.inputInformationValue, "value", value);
        Element.javaScriptClick(CustomersPage.buttonCancel, "cancel");
        assertFalse( Element.IsDisplayed(CustomersPage.treeViewOtherStandard));
    }

    @Then("^Verify national insurance number is mandatory$")
    public void verifyNationalInsuranceNumberIsMandatory() throws Throwable {
        Element.click(CustomersPage.imgAddItem, "Add Item");
        Element.click(CustomersPage.linkAddOtherStandard, "OtherStandard");
        Element.select(CustomersPage.dropdownInformationType, "InformationType", "National Insurance Number");
        Element.clearText(CustomersPage.inputInformationValue);
        Element.javaScriptClick(CustomersPage.buttonOtherStandardSave, "Save");
        String error = Element.getText(CustomersPage.errorMessage);
        if (!error.contains("CFG-10021 - Information Value is mandatory."))
        {
            assertTrue(false);
        }
    }

    @Then("^Verify error message for invalid value \"([^\"]*)\"$")
    public void verifyErrorMessageForInvalidValue(String value) throws Throwable {
        Element.click(CustomersPage.imgAddItem, "Add Item");
        Element.click(CustomersPage.linkAddOtherStandard, "OtherStandard");
        Element.select(CustomersPage.dropdownInformationType, "InformationType", "National Insurance Number");
        Element.enterText(CustomersPage.inputInformationValue, "value", value);
        Element.javaScriptClick(CustomersPage.buttonOtherStandardSave, "Save");
        String error = Element.getText(CustomersPage.errorMessage);
        if (!error.contains("WRN5607 - Invalid NI Number provided. A NI Number cannot exceed 9 characters and must be uppercase alphanumeric."))
        {
            assertTrue(false);
        }
    }

    @Then("^Verify error message for incorrect information type \"([^\"]*)\" and value \"([^\"]*)\" in other item \\(standard\\) popup$")
    public void verifyErrorMessageForIncorrectInformationTypeAndValue(String informationType, String value) throws Throwable {
        Element.click(CustomersPage.imgAddItem, "Add Item");
        Element.click(CustomersPage.linkAddOtherStandard, "OtherStandard");
        Element.select(CustomersPage.dropdownInformationType, "InformationType", informationType);
        Element.enterText(CustomersPage.inputInformationValue, "value", value);
        Element.javaScriptClick(CustomersPage.buttonOtherStandardSave, "Save");
        String error = Element.getText(CustomersPage.errorMessage);
        if (!error.contains("WRN5604 - Information Value must not contain strings 'http(s)://', 'ftp(s)://' or 'file://'. Information Value must not exceed 100 characters."))
        {
            assertTrue(false);
        }
    }


    @Then("^Verify maximum length of information value field is (\\d+)$")
    public void verifyMaximumLengthOfInformationValueField(int limit) throws Throwable {
        Element.click(CustomersPage.imgAddItem, "Add Item");
        Element.click(CustomersPage.linkAddOtherStandard, "OtherStandard");
        Element.select(CustomersPage.dropdownInformationType, "InformationType", "Website Address");
        String value = "Lorem ipsum dolor sit amet, consectetuer adipiscing elit. Aenean commodo ligula eget dolor. Aenean ma";
        if (value.length() > limit) {
            Element.enterText(CustomersPage.inputInformationValue, "value", value);
            Element.click(CustomersPage.buttonOtherStandardSave, "Save");
        }
        Element.javaScriptClick(CustomersPage.editOtherStandard,"OtherStandard");
        String value2 = Element.getTextByValue(CustomersPage.inputInformationValue);
        if (value2.length() != limit)
        {
            assertTrue(false);
        }
        Element.javaScriptClick(CustomersPage.editDelete, "delete");
    }

    @Then("^Edit value \"([^\"]*)\" and verify error message$")
    public void editValueAndVerifyErrorMessage(String value) throws Throwable {
        Element.javaScriptClick(CustomersPage.editOtherStandard,"OtherStandard");
        Element.clearText(CustomersPage.inputInformationValue);
        Element.enterText(CustomersPage.inputInformationValue, "value", value);
        Element.click(CustomersPage.buttonOtherStandardSave, "Save");
        String error = Element.getText(CustomersPage.errorMessage);
        if (!error.contains("WRN5604 - Information Value must not contain strings 'http(s)://', 'ftp(s)://' or 'file://'. Information Value must not exceed 100 characters."))
        {
            assertTrue(false);
        }
    }

    @Then("^Verify \"([^\"]*)\" is present in ID type dropdown under other identification \"([^\"]*)\"$")
    public void verifyValueIsPresentInIdTypeUnderOtherIdentification(String arg1, String customerType)
            throws Throwable {
        if (customerType.equalsIgnoreCase("Personal")) {
            Element.click(CustomersPage.imgAddItem, "Add Item");
            Element.click(CustomersPage.linkAddOtherIdentification, "OtherIdentification");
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

    @When("^Add ID type \"([^\"]*)\", ID number \"([^\"]*)\" and ID details \"([^\"]*)\" in other identification for customer type \"([^\"]*)\"$")
    public void addIdTypeIdNumberAndIdDetailsInOtherIdentificationForCustomerType(String idType, String idNumber, String idDetail, String customerType)
            throws Throwable {
        if (customerType.equalsIgnoreCase("Personal")) {
            Element.click(CustomersPage.imgAddItem, "Add Item");
            Element.click(CustomersPage.linkAddOtherIdentification, "AddOtherIdentification");
            Element.select(CustomersPage.dropdownIdType, "IdType", idType);
            Element.enterText(CustomersPage.inputIdNumber, "value", idNumber);
            Element.enterText(CustomersPage.inputIdDetails, "value", idDetail);
            Element.click(CustomersPage.editSave, "Save");
            if (Element.IsDisplayed(AllCasesPage.imgButtonGoBackToCase)) {
                Element.click(AllCasesPage.imgButtonGoBackToCase, "Case Img");
            }
        }
    }

    @Then("^Verify information type values \"([^\"]*)\",\"([^\"]*)\" and \"([^\"]*)\" are present in information type dropdown for other customer$")
    public void verifyInformationTypeValuesArePresentInInformationTypeDropdownForOtherCustomer(String infoType1, String infoType2, String infoType3)
            throws Throwable {
        List<WebElement> elements = Element.GetListOfAllElements(CustomersPage.listCustomersName);
        for (int k = 1; k <= elements.size(); k++) {
            String text = driver.findElement(By.xpath("(//table[@id='LBG_EIM_CaseAssociatedCustomers_interactiveListTable']//tbody//tr//td[contains(@class,'CUSTOMER_NAME')]//a)[" + k + "]")).getText();
            if (!text.equalsIgnoreCase(Constants.mainSubject)) {
                driver.findElement(By.xpath("(//table[@id='LBG_EIM_CaseAssociatedCustomers_interactiveListTable']//tbody//tr//td[contains(@class,'CUSTOMER_NAME')]//a)[" + k + "]")).click();
                break;
            }
        }
        Element.click(CustomersPage.tabAssociatedInformation, "AssociatedInformation");
        Element.click(CustomersPage.imgAddItem, "Add Item");
        Element.click(CustomersPage.linkAddOtherStandard, "OtherStandard");
        List<WebElement> list = driver.findElements(By.xpath("//select[@name='STYPE']//option"));
        String[] values = { infoType1, infoType2, infoType3 };
        int count = 0;
        for (int i = 0; i < values.length; i++) {
            for (int j = 0; j < list.size(); j++) {
                if (list.get(j).getText().contains(values[i])) {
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

    @Then("^Verify information type values \"([^\"]*)\",\"([^\"]*)\" and \"([^\"]*)\" are present in information type dropdown for other party$")
    public void verifyInformationTypeValuesArePresentInInformationTypeDropdownForOtherParty(String infoType1, String infoType2, String infoType3)
            throws Throwable {
        List<WebElement> elements = Element.GetListOfAllElements(AssociatedPartiesPage.tableAssociatedParty);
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
                break;
            }
        }
        Element.click(CustomersPage.tabAssociatedInformation, "AssociatedInformation");
        Element.click(CustomersPage.imgAddItem, "Add Item");
        Element.click(CustomersPage.linkAddOtherStandard, "OtherStandard");
        List<WebElement> list = driver.findElements(By.xpath("//select[@name='STYPE']//option"));
        String[] values = { infoType1, infoType2, infoType3 };
        int count = 0;
        for (int i = 0; i < values.length; i++) {
            for (int j = 0; j < list.size(); j++) {
                if (list.get(j).getText().contains(values[i])) {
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
    @Then("^Verify user is unable to enter more than (\\d+) characters in address line and state fields \"([^\"]*)\",\"([^\"]*)\"$")
    public void verifyUserIsUnableToEnterMoreThanCharactersInAddressLineAndStateFields(int limit,
            String currentAddress, String addressType) throws Throwable {
        Element.javaScriptClick(CustomersPage.imgAddItem, "Add Item");
        Element.javaScriptClick(CustomersPage.buttonAddAddress, "Add Address");
        Element.select(CustomersPage.dropdownCurrentAddress, "CurrentAddress", currentAddress);
        String text = "Sed ut perspiciatis unde omnis iste natus error sit voluptatem accusantium doloremque laudantium, tot";
        if (text.length() > limit) {
            Element.enterText(CustomersPage.inputAddressLine1, "Address_line1", text);
            Element.enterText(CustomersPage.inputAddressLine2, "Address_line2", text);
            Element.enterText(CustomersPage.inputAddAddressLine3, "Address_line3", text);
            Element.enterText(CustomersPage.inputState, "State", text);
        }
        Element.enterText(CustomersPage.inputZip, "Zip", "123456");
        Element.select(CustomersPage.dropdownAddAddressType, "Type", addressType);
        Element.click(CustomersPage.editSave, "Save");
        Element.click(CustomersPage.editAddress, "edit");
        String address1 = Element.getTextByValue(CustomersPage.inputAddressLine1);
        String address2 = Element.getTextByValue(CustomersPage.inputAddressLine2);
        String address3 = Element.getTextByValue(CustomersPage.inputAddAddressLine3);
        String state = Element.getTextByValue(CustomersPage.inputState);
        assertTrue(address1.length() == limit && address2.length() == limit && address3.length() == limit
                && state.length() == limit);
        Element.javaScriptClick(CustomersPage.editDelete, "Delete");
    }

    @SuppressWarnings("deprecation")
    @Then("^Verify user is unable to enter more than (\\d+) characters in zip / postal code field \"([^\"]*)\",\"([^\"]*)\"$")
    public void verifyUserIsUnableToEnterMoreThanCharactersInZipPostalCodeField(int limit,
            String currentAddress, String addressType) throws Throwable {
        Element.click(CustomersPage.imgAddItem, "Add Item");
        Element.click(CustomersPage.buttonAddAddress, "Add Address");
        Element.enterText(CustomersPage.inputAddressLine1, "Address_line1", "Address_line1");
        Element.enterText(CustomersPage.inputAddressLine2, "Address_line1", "Address_line2");
        Element.enterText(CustomersPage.inputZip, "Zip", "123456");
        Element.select(CustomersPage.dropdownCurrentAddress, "CurrentAddress", currentAddress);
        String text = "012345678901234567890";
        if (text.length() > limit) {
            Element.enterText(CustomersPage.inputZip, "Zip", text);
        }
        Element.select(CustomersPage.dropdownAddAddressType, "Type", addressType);
        Element.click(CustomersPage.editSave, "Save");
        Element.click(CustomersPage.editAddress, "edit");
        String Zip = Element.getTextByValue(CustomersPage.inputZip);
        assertTrue(Zip.length() == limit);
        Element.javaScriptClick(CustomersPage.editDelete, "Delete");
    }

    @Then("^Verify valid from and valid to date error message \"([^\"]*)\",\"([^\"]*)\"$")
    public void verifyValidFromAndValidToDateErrorMessage(String currentAddress, String addressType) throws Throwable {
        Element.click(CustomersPage.imgAddItem, "Add Item");
        Element.click(CustomersPage.buttonAddAddress, "Add Address");
        Element.enterText(CustomersPage.inputAddressLine1, "Address_line1", "Address_line1");
        Element.select(CustomersPage.dropdownCurrentAddress, "CurrentAddress", currentAddress);
        Element.select(CustomersPage.dropdownAddAddressType, "Type", addressType);
        Element.enterText(CustomersPage.inputFrom, "FromDate", "05/07/2022");
        Element.enterText(CustomersPage.inputTo, "FromDate", "04/07/2022");
        Element.click(CustomersPage.editSave, "Save");
        String text = Element.getText(CustomersPage.errorMessage);
        if (text.contains("The from date must be earlier than or equal to the to date.")) {
            assertTrue(true);
        } else {
            assertTrue(false);
        }
    }

    @When("^Make note of existing nationality value$")
    public void makeNoteOfExistingNationalityValue() throws Throwable {
        List<WebElement> elements = Element.GetListOfAllElements(CustomersPage.listCustomersName);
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
    }

    @When("^Navigate to administration -> maintenance -> lookup list$")
    public void navigateToAdministrationMaintenanceLookupList() throws Throwable {
        Element.click(HomePage.mainMenuIcon, "Menu");
        Element.click(By.xpath("//*[@id='home_administration']"), "Admin");
        Element.click(By.xpath("//li[@id='home_administration_menu-item_maintenance_path']"), "Maintance");
        Element.click(By.xpath("//li[@id='home_administration_menu-item_maintenance_path_menu-item_lookup_list_path']"),
                "LookUpList");
    }

    @When("^Verify disclosure summary element is present$")
    public void verifyDisclosureSummaryIsPresent() throws Throwable {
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

    @Then("^Verify trade timestamp and settlement date fields are displayed$")
    public void verifyTradeTimestampAndSettlementDateFieldsAreDisplayed() throws Throwable {
        boolean tradeTimeStamp = Element.IsDisplayed(CustomersPage.inputTradeTimestampFrom);
        boolean settlementDate = Element.IsDisplayed(CustomersPage.inputSettlementDateFrom);
        assertTrue(tradeTimeStamp && settlementDate);
    }

    @Then("^Verify trade timestamp and settlement date fields are displayed in interactive search view$")
    public void verifyTradeTimestampAndSettlementDateFieldsAreDisplayedInInteractiveSearchView() throws Throwable {
        boolean tradeTimeStamp = Element.IsDisplayed(CustomersPage.filterTradeTimestampFrom);
        boolean settlementDate = Element.IsDisplayed(CustomersPage.filterSettlementDateFrom);
        assertTrue(tradeTimeStamp && settlementDate);
    }

    @Then("^Verify error message for search without entering any data$")
    public void verifyErrorMessageForSearchWithoutEnteringAnyData() throws Throwable {
        Element.click(CustomersPage.buttonSearch, "search");
        String text = Element.getText(CustomersPage.errorMessage);
        if (!text.contains(Constants.searchErrorTrade))
        {
            assertTrue(false);
        }
    }

    @Then("^Verify search result for trade timestamp from \"([^\"]*)\"$")
    public void verifySearchResultForTradeTimestampFrom(String tradeTimestampFrom) throws Throwable {
        Element.enterText(CustomersPage.inputTradeTimestampFrom, "from", tradeTimestampFrom);
        Element.click(CustomersPage.buttonSearch, "search");
        Element.scrolldown();
        SimpleDateFormat sdf = new SimpleDateFormat("dd/MM/yyyy");
        Date date1 = sdf.parse(tradeTimestampFrom);
        List<WebElement> elements = Element.GetListOfAllElements(CustomersPage.tableTradeTimestamp);
        for (WebElement x : elements) {
            String[] split = x.getText().trim().split(" ");
            Date date2 = sdf.parse(split[0]);
            if (date1.compareTo(date2) > 0)
            {
                assertTrue(false);
            }
        }
    }

    @Then("^Verify search result for trade timestamp to \"([^\"]*)\"$")
    public void verifySearchResultForTradeTimestampTo(String tradeTimestampTo) throws Throwable {
        Element.scrollUp();
        Element.click(CustomersPage.buttonClear, "clear");
        Element.enterText(CustomersPage.inputTradeTimestampTo, "to", tradeTimestampTo);
        Element.click(CustomersPage.buttonSearch, "search");
        Element.scrolldown();
        SimpleDateFormat sdf = new SimpleDateFormat("dd/MM/yyyy");
        Date date1 = sdf.parse(tradeTimestampTo);
        List<WebElement> elements = Element.GetListOfAllElements(CustomersPage.tableTradeTimestamp);
        for (WebElement x : elements) {
            String[] split = x.getText().trim().split(" ");
            Date date2 = sdf.parse(split[0]);
            if (date1.compareTo(date2) < 0)
            {
                assertTrue(false);
            }
        }
    }


    @Then("^Verify search result for settlement date from \"([^\"]*)\"$")
    public void verifySearchResultForSettlementDateFrom(String settlementDateFrom) throws Throwable {
        Element.scrollUp();
        Element.click(CustomersPage.buttonClear, "clear");
        Element.enterText(CustomersPage.inputSettlementDateFrom, "from", settlementDateFrom);
        Element.click(CustomersPage.buttonSearch, "search");
        Element.scrolldown();
        SimpleDateFormat sdf = new SimpleDateFormat("dd/MM/yyyy");
        Date date1 = sdf.parse(settlementDateFrom);
        List<WebElement> elements = Element.GetListOfAllElements(CustomersPage.tableSettlementDate);
        for (WebElement x : elements) {
            String[] split = x.getText().trim().split(" ");
            Date date2 = sdf.parse(split[0]);
            if (date1.compareTo(date2) > 0)
            {
                assertTrue(false);
            }
        }
    }

    @Then("^Verify search result for settlement date to \"([^\"]*)\"$")
    public void verifySearchResultForSettlementDateTo(String settlementDateTo) throws Throwable {
        Element.scrollUp();
        Element.click(CustomersPage.buttonClear, "clear");
        Element.enterText(CustomersPage.inputSettlementDateTo, "to", settlementDateTo);
        Element.click(CustomersPage.buttonSearch, "search");
        Element.scrolldown();
        SimpleDateFormat sdf = new SimpleDateFormat("dd/MM/yyyy");
        Date date1 = sdf.parse(settlementDateTo);
        List<WebElement> elements = Element.GetListOfAllElements(CustomersPage.tableSettlementDate);
        for (WebElement x : elements) {
            String[] split = x.getText().trim().split(" ");
            Date date2 = sdf.parse(split[0]);
            if (date1.compareTo(date2) < 0)
            {
                assertTrue(false);
            }
        }
    }

    @Then("^Verify search result for trade timestamp from \"([^\"]*)\" and settlement date from \"([^\"]*)\"$")
    public void verifySearchResultForTradeTimestampFromAndSettlementDateTo(String tradeTimestampFrom, String settlementDateFrom) throws Throwable {
        Element.scrollUp();
        Element.click(CustomersPage.buttonClear, "clear");
        Element.enterText(CustomersPage.inputTradeTimestampFrom, "from", tradeTimestampFrom);
        Element.enterText(CustomersPage.inputSettlementDateFrom, "from", settlementDateFrom);
        Element.click(CustomersPage.buttonSearch, "search");
        Element.scrolldown();
        SimpleDateFormat sdf = new SimpleDateFormat("dd/MM/yyyy");
        Date date1 = sdf.parse(tradeTimestampFrom);
        Date date2 = sdf.parse(settlementDateFrom);
        List<WebElement> element = Element.GetListOfAllElements(CustomersPage.tableTradeTimestamp);
        List<WebElement> element1 = Element.GetListOfAllElements(CustomersPage.tableSettlementDate);
        for (WebElement x : element) {
            String[] split = x.getText().trim().split(" ");
            Date date3 = sdf.parse(split[0]);
            if (date1.compareTo(date3) > 0)
            {
                assertTrue(false);
            }
        }
        for (WebElement x : element1) {
            String[] split = x.getText().trim().split(" ");
            Date date4 = sdf.parse(split[0]);
            if (date2.compareTo(date4) > 0)
            {
                assertTrue(false);
            }
        }
    }

    @Then("^Filter trade timestamp from \"([^\"]*)\"$")
    public void filterTradeTimestampFrom(String tradeTimestampFrom) throws Throwable {
        Element.scrolldown();
        Element.enterText(CustomersPage.filterTradeTimestampFrom, "from", tradeTimestampFrom);
        Element.clickEnter(CustomersPage.filterTradeTimestampFrom);
        Element.click(CustomersPage.buttonDone, "Done");
        SimpleDateFormat sdf = new SimpleDateFormat("dd/MM/yyyy");
        Date date1 = sdf.parse(tradeTimestampFrom);
        List<WebElement> element = Element.GetListOfAllElements(CustomersPage.tableTradeTimestamp);
        for (WebElement x : element) {
            String[] split = x.getText().trim().split(" ");
            Date date2 = sdf.parse(split[0]);
            if (date1.compareTo(date2) > 0)
            {
                assertTrue(false);
            }
        }
        Element.clearText(CustomersPage.filterTradeTimestampFrom);
        Element.click(CustomersPage.buttonDone, "Done");
    }

    @Then("^Filter trade settlement date from \"([^\"]*)\"$")
    public void filterTradeSettlementDateFrom(String settlementDateFrom) throws Throwable {
        Element.scrollUp();
        Element.enterText(CustomersPage.filterSettlementDateFrom, "from", settlementDateFrom);
        Element.clickEnter(CustomersPage.filterSettlementDateFrom);
        Element.click(CustomersPage.buttonDone, "Done");
        SimpleDateFormat sdf = new SimpleDateFormat("dd/MM/yyyy");
        Date date1 = sdf.parse(settlementDateFrom);
        List<WebElement> element = Element.GetListOfAllElements(CustomersPage.tableSettlementDate);
        for (WebElement x : element) {
            String[] split = x.getText().trim().split(" ");
            Date date2 = sdf.parse(split[0]);
            if (date1.compareTo(date2) > 0)
            {
                assertTrue(false);
            }
        }
        Element.clearText(CustomersPage.filterSettlementDateFrom);
        Element.click(CustomersPage.buttonDone, "Done");
    }

    @When("^Navigate to customer details page from customer search results$")
    public void navigateToCustomerDetailsPageFromCustomerSearchResults() throws Throwable {
        Element.waitFor(1000);
        JavascriptExecutor je = (JavascriptExecutor) driver;
        WebElement tableResults = driver.findElement(By.xpath(CustomersPage.moveToCustomerFromTableTo));
        je.executeScript("arguments[0].scrollIntoView(true);", tableResults);
        Element.waitFor(1000);
        Element.click(CustomersPage.selectCustomerFromTable, "Done");
    }

    @When("^Search for counterparty by organization unit \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void searchForCounterpartyByOrganizationUnit(String counterpartyId, String orgUnit) throws Throwable {
        Element.IsDisplayed(CustomersPage.subjectTabInCustomerDetail);
        Element.click(CustomersPage.subjectTabInCustomerDetail, "SubjectTab");
        Element.waitFor(1000);
        Element.click(CustomersPage.counterpartyTabSelect, "CounterPartySearch");
        Element.clearText(CustomersPage.enterCounterpartyId);
        Element.enterText(CustomersPage.enterCounterpartyId, "CounterPartID", counterpartyId);
        if (Element.IsDisplayed(CustomersPage.supplementaryAttribute)) {
            Element.click(CustomersPage.supplementaryAttribute, "Supplementary Attributes plusbutton_");
        }
        Element.select(CustomersPage.selectSupplementaryDropdown, "Org Unit", orgUnit);
        Element.click(CustomersPage.buttonSearch, "Search");
        if (Element.IsDisplayed(CustomersPage.counterpartyErrorText)) {
            assertTrue(false);
        }
    }

    @Then("^Verify no system error message is displayed$")
    public void verifyNoSystemErrorMessageIsDisplayed() throws Throwable {
        if (Element.IsDisplayed(CustomersPage.counterpartyErrorText)) {
            assertTrue(false);
        }
    }

    @Then("^Verify whether Alert is created for the selected customer \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void verifyWhetherAlertIsCreatedForTheSelectedCustomer(String alertDescription, String alertTypeOrSubType, String alertOrgUnit, String reportingSortCode) throws InterruptedException {
        JavascriptExecutor je = (JavascriptExecutor) driver;
        WebElement tableResults = driver.findElement(By.xpath(CustomersPage.selectCustomerCheckBoxOdd));
        je.executeScript("arguments[0].scrollIntoView(true);", tableResults);
        Element.click(CustomersPage.selectCustomerByCheckBoxOdd, "customer checkbox");
        String customerName = Element.getText(CustomersPage.getCustomerName);
        System.out.println(customerName);
        Element.click(CustomersPage.createAlertOnSelecteCustomer, "create alert on customer");
        Element.enterText(CreateAlertPage.textAreaAlertDescription, "Type Alert Description", alertDescription);
        Element.select(CreateAlertPage.dropdownTypeOrSubType, "Select Type/Sub Type", alertTypeOrSubType);
        Element.select(CreateAlertPage.dropdownOrganizationUnit, "Select Org Unit", alertOrgUnit);
        Element.click(CreateAlertPage.buttonContinue, "Click Continue Button");
        Element.waitFor(2000);
        Element.enterText(CreateAlertPage.inputReportingSortCode2, "Enter Reporting Sort code",reportingSortCode);
        Element.click(CreateAlertPage.buttonSave, "Click Save");
        Element.waitFor(2000);
        Element.verifyText(CreateAlertPage.labelSuccess, "Verify Alert creation",
                "CFG-20009 - Workflow action completed.");
        String customerNameInHeader = Element.getText(CustomersPage.getHeaderDetails);
        if (customerNameInHeader.contains(customerName)) {
            Allure.step("Financial alert is not created for the selected customer");
        } else {
            fail("Financial alert is not created for the selected customer");
        }
    }

    @Then("^Verify whether Alert is created for the selected associated party \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void verifyWhetherAlertIsCreatedForTheSelectedAssociatedParty(String alertDescription, String alertTypeOrSubType, String alertOrgUnit, String reportingSortCode) throws InterruptedException {
        JavascriptExecutor je = (JavascriptExecutor) driver;
        WebElement tableResults = driver.findElement(By.xpath(CustomersPage.selectCustomerCheckBoxOdd));
        je.executeScript("arguments[0].scrollIntoView(true);", tableResults);
        int totalAP = driver.findElements(CustomersPage.totalAp).size();
        String selectCheckbox = null;
        boolean locked = true;
        for (int i = 1; i <= totalAP ;i++) {
            try {
                String isLocked = CustomersPage.checkAPlockedState.replaceAll("X", Integer.toString(i));
                locked = driver.findElement(By.xpath(isLocked)).isDisplayed();
                if (!locked) {
                    selectCheckbox = CustomersPage.selectApByCheckboxOdd.replaceAll("X", Integer.toString(i));
                    break;
                }
            } catch (NoSuchElementException e) {
                selectCheckbox = CustomersPage.selectApByCheckboxOdd.replaceAll("X", Integer.toString(i));
                break;
            }
        }
        By selectCheckBoxBy = By.xpath(selectCheckbox);
        Element.click(selectCheckBoxBy, "customer checkbox");
        String apName = Element.getText(CustomersPage.getAssociatedPartyName);
        System.out.println(apName);
        WebElement alertIcon = driver.findElement(By.xpath(CustomersPage.createAlertAp));
        je.executeScript("arguments[0].scrollIntoView(true);", alertIcon);
        Element.waitFor(1000);
        Element.click(CustomersPage.createAlertOnAp, "create alert on customer");
        Element.enterText(CreateAlertPage.textAreaAlertDescription, "Type Alert Description", alertDescription);
        Element.select(CreateAlertPage.dropdownTypeOrSubType, "Select Type/Sub Type", alertTypeOrSubType);
        Element.select(CreateAlertPage.dropdownOrganizationUnit, "Select Org Unit", alertOrgUnit);
        Element.click(CreateAlertPage.buttonContinue, "Click Continue Button");
        Element.waitFor(2000);
        Element.enterText(CreateAlertPage.inputReportingSortCode2, "Enter Reporting Sort code",reportingSortCode);
        Element.click(CreateAlertPage.buttonSave, "Click Save");
        Element.waitFor(2000);
        Element.verifyText(CreateAlertPage.labelSuccess, "Verify Alert creation",
                "CFG-20009 - Workflow action completed.");
        String apNameInHeader = Element.getText(CustomersPage.getHeaderDetails);
        if (apNameInHeader.contains(apName)) {
            Allure.step("Financial alert is not created for the selected assosiated party");
        } else {
            fail("Financial alert is not created for the selected assosiated party");
        }
    }

    @When("^Search account by account name \"([^\\\"]*)\"$")
    public void searchAccountByAccountName(String accountName) {
        Element.click(AccountsPage.buttonClear, "Clear");
        Element.enterText(AccountsPage.inputAccountName, "Enter Account Name", accountName);
        Element.click(AccountsPage.buttonSearch, "Search");
        Element.scrolldown();
    }

    @When("^Search for the associated party \"([^\"]*)\",\"([^\"]*)\"$")
    public void searchForTheAssociatedParty(String name, String associatedPartyType) throws Throwable {
        Element.click(AssociatedPartiesPage.buttonClear, "Clear");
        Element.enterText(AssociatedPartiesPage.inputAssociatedPartyName, "Name", name);
        visibilityOfElement(AssociatedPartiesPage.plusButtonSupplementaryAttributes);
        Element.click(AssociatedPartiesPage.plusButtonSupplementaryAttributes, "Supplementary Attributes Plus");
        Element.select(AssociatedPartiesPage.dropdownAssociatedPartyType, "Associated Party Type",
                associatedPartyType);
        Element.click(AssociatedPartiesPage.buttonSearch, "search button");
        WebDriverWait wait = new WebDriverWait(driver,(60));
        wait.until(ExpectedConditions.elementToBeClickable(AssociatedPartiesPage.tableCellName));
        if (Constants.mainSubject.equalsIgnoreCase(""))
        {
            Constants.mainSubject = Element.getText(AssociatedPartiesPage.tableCellName);
        } else {
            Constants.otherCustomer = Element.getText(AssociatedPartiesPage.tableCellName);
        }
    }

    @Then("^Verify whether Alert is created for the selected counterparty \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void verifyWhetherAlertIsCreatedForTheSelectedCounterparty(String alertDescription, String alertTypeOrSubType, String alertOrgUnit, String reportingSortCode) throws InterruptedException {
        JavascriptExecutor je = (JavascriptExecutor) driver;
        WebElement tableResults = driver.findElement(By.xpath(CustomersPage.selectCp));
        je.executeScript("arguments[0].scrollIntoView(true);", tableResults);
        Element.click(CustomersPage.selectCounterparty, "customer checkbox");
        String cpName = Element.getText(CustomersPage.getCpName);
        Element.click(CustomersPage.createAlertOnSelectedCp, "create alert on customer");
        Element.enterText(CreateAlertPage.textAreaAlertDescription, "Type Alert Description", alertDescription);
        Element.select(CreateAlertPage.dropdownTypeOrSubType, "Select Type/Sub Type", alertTypeOrSubType);
        Element.select(CreateAlertPage.dropdownOrganizationUnit, "Select Org Unit", alertOrgUnit);
        Element.click(CreateAlertPage.buttonContinue, "Click Continue Button");
        Element.waitFor(2000);
        Element.enterText(CreateAlertPage.inputReportingSortCode2, "Enter Reporting Sort code",reportingSortCode);
        Element.click(CreateAlertPage.buttonSave, "Click Save");
        Element.waitFor(2000);
        Element.verifyText(CreateAlertPage.labelSuccess, "Verify Alert creation",
                "CFG-20009 - Workflow action completed.");
        Element.MouseOver(CustomersPage.subjectDropdown, "subjectTab");
        Element.click(CustomersPage.counterpartySelect, "selectCounterParty");
        Element.waitFor(1000);
        String cpName = Element.getText(CustomersPage.getCpNameFromTable);
        if (cpName.contains(cpName)) {
            Allure.step("Financial alert is not created for the selected counterparty");
        } else {
            fail("Financial alert is not created for the selected counterparty");
        }
    }

    @Then("^Verify whether Alert is created for the selected account \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void verifyWhetherAlertIsCreatedForTheSelectedAccount(String alertDescription, String alertTypeOrSubType, String alertOrgUnit, String reportingSortCode) throws InterruptedException {
        JavascriptExecutor je = (JavascriptExecutor) driver;
        WebElement tableResults = driver.findElement(By.xpath(CustomersPage.selectCp));
        je.executeScript("arguments[0].scrollIntoView(true);", tableResults);
        int totalAP = driver.findElements(CustomersPage.totalAccounts).size();
        String selectCheckbox = null;
        boolean locked = true;
        for (int i = 1; i <= totalAP; i++) {
            try {
                String isLocked = CustomersPage.checkAccountLockedState.replaceAll("X", Integer.toString(i));
                locked = driver.findElement(By.xpath(isLocked)).isDisplayed();
                if (!locked) {
                    selectCheckbox = CustomersPage.selectApByCheckboxOdd.replaceAll("X", Integer.toString(i));
                    break;
                }
            } catch (NoSuchElementException e) {
                selectCheckbox = CustomersPage.selectApByCheckboxOdd.replaceAll("X", Integer.toString(i));
                break;
            }
        }
        By selectCheckboxBy = By.xpath(selectCheckbox);
        Element.click(selectCheckboxBy, "account checkbox");
        String accIDName = Element.getText(CustomersPage.getAccRefId);
        System.out.println(accIDName);
        WebElement alertIcon = driver.findElement(By.xpath(CustomersPage.createAlertAccId));
        je.executeScript("arguments[0].scrollIntoView(true);", alertIcon);
        Element.waitFor(1000);
        Element.click(CustomersPage.createAlertAccIdIcon, "create alert on customer");
        Element.enterText(CreateAlertPage.textAreaAlertDescription, "Type Alert Description", alertDescription);
        Element.select(CreateAlertPage.dropdownTypeOrSubType, "Select Type/Sub Type", alertTypeOrSubType);
        Element.select(CreateAlertPage.dropdownOrganizationUnit, "Select Org Unit", alertOrgUnit);
        Element.click(CreateAlertPage.buttonContinue, "Click Continue Button");
        Element.waitFor(2000);
        Element.enterText(CreateAlertPage.inputReportingSortCode2, "Enter Reporting Sort code",reportingSortCode);
        Element.click(CreateAlertPage.buttonSave, "Click Save");
        Element.waitFor(2000);
        Element.verifyText(CreateAlertPage.labelSuccess, "Verify Alert creation",
                "CFG-20009 - Workflow action completed.");
        Element.MouseOver(CustomersPage.entityDropdown, "EntityDeopdown");
        Element.click(CustomersPage.selectAccount, "selectCounterParty");
        Element.waitFor(4000);
        String accIDLinked = Element.getText(CustomersPage.getAccIdfromTable);
        if (accIDLinked.contains(accIDName)) {
            Allure.step("Financial alert is not created for the selected account ID");
        } else {
            fail("Financial alert is not created for the selected account ID");
        }
    }

    @When("^Search for transactions with to date$")
    public void searchForTransactionsWithToDate() {
        Element.click(TransactionsPage.buttonClear, "Clear");
        Element.waitFor(1000);
        Element.click(CustomersPage.selectTxnView, "selectView");
        Element.click(CustomersPage.selectTxnViewFromDropdown, "selectView");
        Element.click(CustomersPage.txnValueToDate,"Date");
        Element.click(CustomersPage.todayButton,"todayButton");
        Element.javaScriptClick(TransactionsPage.buttonSearch, "Search");
        Element.waitFor(2000);
        Element.scrolldown();
    }

    @Then("^Verify whether Alert is created for the selected transaction \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void verifyWhetherAlertIsCreatedForTheSelectedTransaction(String alertDescription, String alertTypeOrSubType, String alertOrgUnit, String reportingSortCode) throws InterruptedException {
        JavascriptExecutor je = (JavascriptExecutor) driver;
        WebElement tableResults = driver.findElement(By.xpath(CustomersPage.selectCp));
        je.executeScript("arguments[0].scrollIntoView(true);", tableResults);
        int totalAP = driver.findElements(CustomersPage.totalTxn).size();
        String selectCheckBox = null;
        boolean locked = true;
        for (int i = 1; i <= totalAP; i++) {
            try {
                String isLocked = CustomersPage.checkTxnLockedState.replaceAll("X", Integer.toString(i));
                locked = driver.findElement(By.xpath(isLocked)).isDisplayed();
            } catch (NoSuchElementException e) {
                selectCheckBox = CustomersPage.selectApByCheckboxOdd.replaceAll("X", Integer.toString(i));
                break;
            }
        }
        By selectCheckBoxBy = By.xpath(selectCheckBox);
        Element.click(selectCheckBoxBy, "account checkbox");
        String txnIdName = Element.getText(CustomersPage.getTxnRefId);
        System.out.println(txnIdName);
        WebElement alertIcon = driver.findElement(By.xpath(CustomersPage.createAlertTxn));
        je.executeScript("arguments[0].scrollIntoView(true);", alertIcon);
        Element.waitFor(1000);
        Element.click(CustomersPage.createAlertTxnIcon, "cre ate alert on customer");
        Element.enterText(CreateAlertPage.textAreaAlertDescription, "Type Alert Description", alertDescription);
        Element.select(CreateAlertPage.dropdownTypeOrSubType, "Select Type/Sub Type", alertTypeOrSubType);
        Element.select(CreateAlertPage.dropdownOrganizationUnit, "Select Org Unit", alertOrgUnit);
        Element.click(CreateAlertPage.buttonContinue, "Click Continue Button");
        Element.waitFor(2000);
        Element.enterText(CreateAlertPage.inputReportingSortCode2, "Enter Reporting Sort code",reportingSortCode);
        Element.click(CreateAlertPage.buttonSave, "Click Save");
        Element.waitFor(2000);
        Element.verifyText(CreateAlertPage.labelSuccess, "Verify Alert creation",
                "CFG-20009 - Workflow action completed.");
        Element.MouseOver(CustomersPage.entityDropdown, "EntityDeopdown");
        Element.click(CustomersPage.selectTxn, "selecttranscation");
        Element.waitFor(4000);
        String txnIdLinked = Element.getText(CustomersPage.getTxnIdFromTable);
        if (txnIdLinked.contains(txnIdName)) {
            Allure.step("Financial alert is not created for the selected account ID");
        } else {
            fail("Financial alert is not created for the selected account ID");
        }
    }

    @Then("^Verify whether the downloaded report has the same column order as expected for the Alert status$")
        public void columnOrderForAlertStatus() {
        String alertStatusList = "Alert Identifier,Alert Date,Alert Type,Sub Type,Orgunit,Customer Id,Customer Name,Alert Status,Last Updated,Assigned To,Assigned By,Created By,Alert Source,Original Score,Alert Score,Alert Age,Due Timestamp,Close Reason,Reporting Sort Code,Previous Status,Division,Branch Name,Account ID,Customer Sort Code,Customer Type,Type,Bureau,Original Organization Unit,Consent,Initial Consent Timestamp,Latest Consent Timestamp,Case ID,Case Status,Disclosure ID,Disclosure Status,FM Book Entity";
        String[] alertStatuslist = alertStatusList.split(",");
        List<String> UIDetailViewList = new ArrayList<>(Arrays.asList(alertStatuslist));
        System.out.println(UIDetailViewList);
        Element.click(ReportBuilderPage.exportDetailView, "ExportDetailView");
        Element.waitFor(20000);
        List<String> columnNames = null;
        List<String> columnNameList = new ArrayList<>();
        try (BufferedReader br = new BufferedReader(new FileReader("C:\\Users\\Administrator\\Downloads\\- Detailed View.csv"))) {
            String line;
            if ((line = br.readLine()) != null) {
                columnNames = Arrays.asList(line.split(","));
            }
        } catch (IOException e) {
            e.printStackTrace();
        }
        columnNameList.addAll(columnNames);
        UIDetailViewList.remove(0);
        columnNameList.remove(0);
        boolean isEqual = columnNameList.equals(UIDetailViewList);
        int i = 0;
        for (String fields:UIDetailViewList) {
            String xx = columnNameList.get(i);
            if (!fields.equalsIgnoreCase(columnNameList.get(i))) {
                fail("alert status not as per the order");
            }
            i++;
        }
    }

    @When("^User logs out from the application$")
    public void userLogout() {
        Element.waitFor(2000);
        Element.click(HomePage.userIcon, "CustomerIcon");
        Element.click(HomePage.mainMenuLogout, "CustomerIcon");
        driver.close();
    }
  
    @Then("^Verify whether the downloaded report have the same column order as expected for the case status$")
    public void columnOrderForCaseStatus() {
        String caseStatusList = "Case ID,Case Type,Sub Type,Assigned By,Assigned To,Created By,Creation Date,Case Age,Case Reason,Last Updated,Org Unit,Case Status,Due Timestamp,Disclosure Status,Consent Timestamp,Reporting Branch code,Acknowledgment Timestamp,Previous Status,Previous Previous Status,Customer Type,Type,Bureau,Consent,Initial Consent Timestamp,Latest Consent Timestamp,Latest Close Reason,Customer Management Category";
        String[] caseStatuslist = caseStatusList.split(",");
        List<String> UIDetailViewList = new ArrayList<>(Arrays.asList(caseStatuslist));
        System.out.println(UIDetailViewList);
        Element.click(ReportBuilderPage.exportDetailView, "ExportDetailView");
        Element.waitFor(6000);
        List<String> columnNames = null;
        List<String> columnNameList = new ArrayList<>();
        try (BufferedReader br = new BufferedReader(new FileReader("C:\\Users\\Administrator\\Downloads\\- Detailed View.csv"))) {
            String line;
            if ((line = br.readLine()) != null) {
                columnNames = Arrays.asList(line.split(","));
            }
        } catch (IOException e) {
            e.printStackTrace();
        }
        columnNameList.addAll(columnNames);
        UIDetailViewList.remove(0);
        columnNameList.remove(0);
        boolean isEqual = columnNameList.equals(UIDetailViewList);
        int i = 0;
        for (String fields:UIDetailViewList) {
            String xx = columnNameList.get(i);
            if (!fields.equalsIgnoreCase(columnNameList.get(i))) {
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
        Element.click(alertIDLink,"AlertID displayed");
        Element.waitFor(1000);
        String alertDetails = AllAlertsPage.AlertDetailsAlertId.replaceAll("X", Constants.alertId);
        By alertIDDetails = By.xpath(alertLink);
        if (!Element.IsDisplayed(alertIDDetails)) {
            fail("alert details not present");
        }
        Element.click(AllAlertsPage.backToConsentAlert, "back navigation");
        Element.waitFor(1000);
    }
  
    @When("^Export consent alert dashboard report$")
    public void exportConsentAlertDashboardReport() {
        Element.waitFor(2000);
        LocalDateTime now = LocalDateTime.now();
        DateTimeFormatter formatter = DateTimeFormatter.ofPattern("yyyy-MM-dd_HH-mm-");
        String formattedDateTime = now.format(formatter);     
        String fileName = "report_" +  formattedDateTime;
        String filePath = "C:\\Users\\Administrator\\Downloads\\" + fileName;
        Element.click(ReportBuilderPage.exportConsentReport, "ExportConsentDashboard");
        Element.waitFor(6000);
        Constants.filePath = fileName;
    }
  
    @Then("^Verify Alert details in the exported csv report$")
    public void verifyCreatedAlertDetailsInCsvReport() throws FileNotFoundException, IOException {
        String alertID = Constants.alertId;
        String alertID1 = "\"" + alertID + "\"";
        String cusName = Constants.customerName;
        String cusName1 = "\"" + cusName + "\"";
        String directoryPath = "C:\\Users\\Administrator\\Downloads";
        String filePrefix = Constants.filePath;
        try {
            Path directory = Paths.get(directoryPath);
            PathMatcher pathMatcher = FileSystems.getDefault().getPathMatcher("glob:" + filePrefix + "*.csv");
            Files.walk(directory).filter(path -> pathMatcher.matches(path.getFileName())).forEach(path -> {
                try (BufferedReader br = Files.newBufferedReader(path)) {
                    boolean alertIDValue = false;
                    boolean custName = false;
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
                        System.out.println("todo");
                    } else {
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

    @When("Store Alert ID and customer name")
    public void storeAlertIdAndCustomerName() {
        String heading = Element.getText(AllAlertsPage.headingText);
        String[] headerAry = heading.split(" ");
        String cusName = headerAry[headerAry.length - 1];
        String alertId = Constants.alertId;
        Constants.customerName = cusName;
    }

    @When("^Complete to be investigated key action$")
    public void completeToBeInvestigatedKeyAction() {
        Element.click(AllAlertsPage.toBeInvestigateKeyAction, "KeyAction");
        Element.enterText(AllAlertsPage.keyActionComment, "KeyActionComment", "Test");
        Element.click(AllAlertsPage.saveAction, "saveKeyAction");
    }

    @When("^Navigate to CB transactions tab and search with original currency \"([^\\\"]*)\"$")
    public void navigateToCbTransactionsTabAndSearchWithOriginalCurrency(String currency) {
        Element.click(CustomersPage.cbTransactionsTab, "cbTab");
        Element.waitFor(2000);
        if (Element.IsDisplayed(CustomersPage.searchCbCollapsed)) {
            Element.click(CustomersPage.searchCbCollapsed, "CB transaction search expand");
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
        Element.select(CustomersPage.currencyDropdown, "original currency", currency);
        Element.click(CustomersPage.buttonSearch, "search button");
    }

    @When("^Navigate to account details$")
    public void navigateToAccountDetails() {
        Element.waitFor(2000);
        Element.click(CustomersPage.selectFirstAccount, "select account");
    }

    @Then("^Verify no error message is displayed for the search action$")
    public void verifyNoErrorMessageIsDisplayed() {
        Element.waitFor(4000);
        if (Element.IsDisplayed(CustomersPage.cbSearchErrorMessage)) {
            fail("Error message displayed for the CB search");
        }
    }

    @When("^Navigate to counterparty details$")
    public void navigateToCounterpartyDetails() {
        Element.waitFor(2000);
        Element.click(CustomersPage.selectFirstCp, "select CP");
    }

    @When("^Assign the Alert to the group \"([^\\\"]*)\", user \"([^\\\"]*)\", with group \"([^\\\"]*)\" not present in the dropdown$")
    public void assignAlertToTheGroup(String group, String user, String nonGroup) {
        Element.waitFor(2000);
        Element.click(CustomersPage.assignTask, "Assign Task");
        Element.enterText(CustomersPage.enterAssignComment, "Enter comments", "test");
        Element.click(CustomersPage.saveComment, "save comments");
        List<WebElement> getGroupIdElem = driver.findElements(By.xpath(CustomersPage.getGroupIds));
        List<String> groupIdNames = new ArrayList<String>();
        for (WebElement element:getGroupIdElem) {
            groupIdNames.add(element.getText());
        }
        if (groupIdNames.contains(nonGroup)) {
            fail(nonGroup + " present in the group id dropdown");
        }
        Element.select(CustomersPage.selectGroupId, "SelectGroupID", group);
        Element.click(CustomersPage.searchAssignGroup, "Search Group");
        String User = CustomersPage.selectUserToAssign.replaceAll("X", user);
        By selectUser = By.xpath(User);
        Element.click(selectUser, "Select User");
    }

    @Then("^Verify whether Alert is assigned to the user \"([^\\\"]*)\"$")
    public void verifyAlertIsAssignedToTheUserRole(String user) {
        Element.waitFor(2000);
        if (Element.IsDisplayed(CustomersPage.expandPeopleAndDates)) {
            Element.click(CustomersPage.expandPeopleAndDates, "People and Date");
        }
        String assignedTo = Element.getText(CustomersPage.getAssignedToDetails);
        if (assignedTo.equalsIgnoreCase(user)) {
            System.out.println("todo");
        } else {
            fail("Unable to assign alert to the: " + user);
        }
    }

    @When("^Search for the Alert with Alert ID$")
    public void searchAlertWithAlertId() {
        Element.click(AllAlertsPage.buttonClear, "Clear");
        Element.waitFor(3000);
        Element.enterText(AllAlertsPage.inputAlertId, "Alert ID", Constants.alertId);
        Element.waitFor(3000);
        Element.click(AllAlertsPage.buttonSearch, "Search");
        Element.waitForProcessingPopup();
    }

    @Then("^Verify whether Alert is assigned to the user \"([^\\\"]*)\" in matching alerts section$")
    public void verifyUserRoleInMatchingAlert(String user) {
        Element.waitFor(2000);
        String assignedTo = Element.getText(CustomersPage.getAssignedtoDetailsInTable);
        if (assignedTo.equalsIgnoreCase(user)) {
            System.out.println("todo");
        } else {
            fail("Unable to assign alert to the: " + user);
        }
    }

    @When("^Assign the case to the group \"([^\\\"]*)\", user \"([^\\\"]*)\", with group \"([^\\\"]*)\" not present in the dropdown$")
    public void assignCaseToTheGroup(String group, String user, String nonGroup) {
        Element.waitFor(2000);
        Element.click(CustomersPage.assignTask, "Assing Task");
        List<WebElement> getGroupIdElem = driver.findElements(By.xpath(CustomersPage.getGroupIds));
        List<String> groupIdNames = new ArrayList<String>();
        for (WebElement element:getGroupIdElem) {
            groupIdNames.add(element.getText());
        }
        if (groupIdNames.contains(nonGroup)) {
            fail(nonGroup + " present in the group id dropdown");
        }
        Element.select(CustomersPage.selectGroupId, "SelectGroupID", group);
        Element.click(CustomersPage.searchAssignGroup, "Search Group");
        String User = CustomersPage.selectUserToAssign.replaceAll("X", user);
        By selectUser = By.xpath(User);
        Element.click(selectUser, "Select User");
        Element.enterText(CustomersPage.enterAssignComment, "Enter comments", "test");
        Element.click(CustomersPage.saveComment, "save comments");
    }

    @Then("^Verify case is assigned to user \"([^\\\"]*)\"$")
    public void verifyCaseIsAssignedToUser(String user) {
        Element.waitFor(2000);
        if (Element.IsDisplayed(CustomersPage.expandCaseManagement)) {
            Element.click(CustomersPage.expandCaseManagement, "Case management");
        }
        String assignedTo = Element.getText(CustomersPage.getAssignedToDetails);
        if (assignedTo.equalsIgnoreCase(user)) {
            System.out.println("todo");
        } else {
            fail("Unable to assign alert to the: " + user);
        }
    }

    @When("^Search for the case with Case ID$")
    public void searchCaseWithCaseId() {
        Element.waitFor(2000);
        Element.click(AllCasesPage.clearButton, "Clear ");
        Element.waitFor(2000);
        Element.enterText(AllCasesPage.inputCaseId, "Case ID", Constants.getCaseId());
        Element.click(AllCasesPage.searchButton, "Search");
    }

    @Then("^Verify case is assigned to user \"([^\\\"]*)\" in matching cases$")
    public void verifyCaseIsAssignedToUserInMatchingCases(String user) {
        verifyUserRoleInMatchingAlert(user);
    }

    @When("^Create personal associated party \"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\"$")
    public void createPersonalAssociatedParty(String associatedPartyFirstName, String associatedPartyLastName,
            String associatedPartyCategory, String associatedPartyOccupation) {
        Element.click(AssociatedPartiesPage.imgButtonCreateAssociatedParty, "Create Associated Party");
        Element.javaScriptClick(AssociatedPartiesPage.optionPersonalAssociatedParty,
                    "Create Personal Associated Party");
        Element.enterText(AssociatedPartiesPage.inputFirstName, "Associated Party FirstName",
                    associatedPartyFirstName);
        Element.enterText(AssociatedPartiesPage.inputLastName, "Associated Party LastName",
                    associatedPartyLastName);
        Element.select(AssociatedPartiesPage.dropdownCategory, "Associated Party category",
                    associatedPartyCategory);
        Element.enterText(AssociatedPartiesPage.inputAssociatedPartyOccupation, "Associated Party Occupation",
                    associatedPartyOccupation);
        Random random = new Random();
        int AssociatedPartyTaxNumber = 100000 + random.nextInt(900000);
        Element.enterText(AssociatedPartiesPage.inputAssociatedPartyTaxNumber, "Associated Party TAX number",
                    Integer.toString(AssociatedPartyTaxNumber));
        Constants.taxNo = Integer.toString(AssociatedPartyTaxNumber);
        Element.click(AssociatedPartiesPage.buttonSave, "Save button");
        Element.waitForProcessingPopup();
    }

    @When("^Select Alert from search results$")
    public void selectAlertFromSearchResults() {
        Element.waitFor(4000);
        JavascriptExecutor je = (JavascriptExecutor) driver;
        WebElement tableresults = driver.findElement(By.xpath(CustomersPage.moveAlertId));
        je.executeScript("arguments[0].scrollIntoView(true);", tableresults);
        Element.click(CustomersPage.selectAlertId, "select AlertID");
    }

    @When("^Add associated party to Alert$")
    public void addAssociatedPartyToAlert() {
        Element.MouseOver(CustomersPage.subjectDropdown, "Subject dropdown");
        Element.click(CustomersPage.otherAssociatedParty, "Other Associated Party");
        Element.click(CustomersPage.linkAssociatedParty, "Other Associated Party");
        Element.waitFor(2000);
        Element.click(AllCasesPage.clearButton, "Clear ");
        Element.waitFor(2000);
        Element.enterText(CustomersPage.searchByTaxNumber, "TaxNumber", Constants.taxNo);
        Element.click(AllCasesPage.searchButton, "Search");
        Element.waitFor(2000);
        Element.click(CustomersPage.linkAp, "Link AP");
    }

    @When("^Assign the related alerts to the group \"([^\\\"]*)\", user \"([^\\\"]*)\", with group \"([^\\\"]*)\" not present in the dropdown$")
    public void assignRelatedAlertsToTheGroup(String group, String user, String nonGroup) {
        Element.waitFor(2000);
        Element.click(CustomersPage.entityDropdown, "Entity Dropdown");
        Element.click(CustomersPage.relatedAlerts, "Related Alerts");
        Element.click(CustomersPage.selectAllAlerts, "Select All alerts");
        Element.click(CustomersPage.assignButton, "Assign Button");
        Element.waitFor(2000);
        List<WebElement> getGroupIdElem = driver.findElements(By.xpath(CustomersPage.getGroupIds));
        List<String> groupIdNames = new ArrayList<String>();
        for (WebElement element:getGroupIdElem) {
            groupIdNames.add(element.getText());
        }
        if (groupIdNames.contains(nonGroup)) {
            fail(nonGroup + " present in the group id dropdown");
        }
        Element.select(CustomersPage.selectGroupId, "SelectGroupID", group);
        Element.click(CustomersPage.searchAssignGroup, "Search Group");
        String User = CustomersPage.selectUserToAssign.replaceAll("X", user);
        By selectUser = By.xpath(User);
        Element.click(selectUser, "Select User");
        Element.enterText(CustomersPage.enterAssignComment, "Enter comments", "test");
        Element.click(CustomersPage.saveComment, "save comments");
    }

    @Then("^Verify whether related alerts are assigned to user \"([^\\\"]*)\" in matching cases$")
    public void verifyRelatedAlertsIsAssignedToUserInMatchingCases(String user) {
        verifyUserRoleInMatchingAlert(user);
    }

    @Then("^Verify whether assign action is not present for the Alert$")
    public void assignActionNotPresentForTheAlert() {
        if (Element.IsDisplayed(CustomersPage.assignTask)) {
            fail("Assign action is present for the alert");
        }
        if (Element.IsDisplayed(CustomersPage.assignSearchAlert)) {
            fail("Assign action is present for the alert");
        }
        Allure.step("assign action is not present for the alert");
    }

    @When("^Select the matching alerts and assign the alert to the group \"([^\\\"]*)\", user \"([^\\\"]*)\", with group \"([^\\\"]*)\" not present in the dropdown$")
    public void assignMatchingAlertToTheGroup(String group, String user, String nonGroup) {
        Element.waitFor(2000);
        JavascriptExecutor je = (JavascriptExecutor) driver;
        WebElement matchingResults = driver.findElement(By.xpath(CustomersPage.scrollToMatchingAlert));
        je.executeScript("arguments[0].scrollIntoView(true);", matchingResults);
        Element.click(CustomersPage.selectMatchingAlert, "select matching alert");
        Element.click(CustomersPage.assignTask, "Assing Task");
        List<WebElement> getGroupIdElem = driver.findElements(By.xpath(CustomersPage.getGroupIds));
        List<String> groupIdNames = new ArrayList<String>();
        for (WebElement element:getGroupIdElem) {
            groupIdNames.add(element.getText());
        }
        if (groupIdNames.contains(nonGroup)) {
            fail(nonGroup + " present in the group id dropdown");
        }
        Element.select(CustomersPage.selectGroupId, "SelectGroupID", group);
        Element.click(CustomersPage.searchAssignGroup, "Search Group");
        String User = CustomersPage.selectUserToAssign.replaceAll("X", user);
        By selectUser = By.xpath(User);
        Element.click(selectUser, "Select User");
        Element.enterText(CustomersPage.enterAssignComment, "Enter comments", "test");
        Element.click(CustomersPage.saveComment, "save comments");
    }

    @When("^Verify the search results of the case with case ID, subtype and customer name \"([^\\\"]*)\", \"([^\\\"]*)\"$")
    public void searchCaseWithCaseIdSubTypeCustomerName(String subType, String customerName) {
        Element.waitFor(2000);
        Element.click(AllCasesPage.clearButton, "Clear ");
        Element.waitFor(2000);
        Element.enterText(AllCasesPage.inputCaseId, "Case ID", Constants.getCaseId());
        if (Element.IsDisplayed(AllCasesPage.expandSupplementaryLink)) {
            Element.click(AllCasesPage.expandSupplementaryLink, "Link to expand");
        }
        Element.select(AllCasesPage.dropdownTypeSubType, "CustomerType", subType);
        Element.click(AllCasesPage.searchButton, "Search");
        Element.waitFor(2000);
        if (Element.IsDisplayed(CustomersPage.counterpartyErrorText)) {
            fail("Error message displayed for the case search");
        }
        if (!Element.IsDisplayed(AllCasesPage.caseSearchResults)) {
            fail("No results displayed for case search");
        }
        Element.click(AllCasesPage.clearButton, "Clear ");
        if (Element.IsDisplayed(AllCasesPage.expandLinkedToLink)) {
            Element.click(AllCasesPage.expandLinkedToLink, "Link to expand");
        }
        Element.enterText(AllCasesPage.inputCustomerName, "Enter customer name", customerName);
        Element.click(AllCasesPage.searchButton, "Search");
        Element.waitFor(2000);
        if (Element.IsDisplayed(CustomersPage.counterpartyErrorText)) {
            fail("Error message displayed for the case search");
        }
        if (!Element.IsDisplayed(AllCasesPage.caseSearchResults)) {
            fail("No results displayed for case search");
        }
    }
   
    @When("^Search customer with customer ID \"([^\"]*)\", customer type \"([^\"]*)\" and risk attributes$")
    public void searchForCustomerWithRiskAttributes(String customerId, String customerType) throws Throwable {
        Element.click(CustomersPage.buttonClear, "Clear");
        Element.enterText(CustomersPage.inputCustomerId, "Customer Id", customerId);
        if (Element.IsDisplayed(CustomersPage.plusButtonSupplementaryAttributes)) {
            Element.click(CustomersPage.plusButtonSupplementaryAttributes, "SUPPLEMENTARY ATTRIBUTES plus button");
        }
        Element.select(CustomersPage.dropdownCustomerType, "CustomerType", customerType);
        Element.click(CustomersPage.buttonSearch, "Search");
        WebDriverWait wait = new WebDriverWait(driver,(60));
        wait.until(ExpectedConditions.elementToBeClickable(CustomersPage.tableCellCustomerName));
        Element.IsDisplayed(CustomersPage.tableCellCustomerName);
        Element.click(CustomersPage.buttonClear, "Clear");
        Element.enterText(CustomersPage.inputCustomerId, "Customer Id", customerId);
        if (Element.IsDisplayed(AllCasesPage.cddKycRiskAttributesExpand)) {
            Element.click(AllCasesPage.cddKycRiskAttributesExpand, "CDD Key Risk attributes plus button");
        }
        Element.select(CustomersPage.pepFlag, "PEP Flag", "Yes");
        Element.select(CustomersPage.sanctionedFlag, "Sanctioned Flag", "Yes");
        Element.click(CustomersPage.buttonSearch, "Search");
        if (Element.IsDisplayed(CustomersPage.errorText)) {
            fail("Error message displayed for the customer search");
        }
    }
   
    @When("^Search for counterparty with counterparty ID \"([^\\\"]*)\" and org unit \"([^\\\"]*)\"$")
    public void searchByCounterpartyID(String id, String orgUnit) {
        Element.click(CustomersPage.buttonClear, "Clear");
        if (id.equals("")) {
            Element.enterText(CounterpartiesPage.inputCounterpartyId, "Counterparty ID", Constants.originatorId);

        } else {
            Element.enterText(CounterpartiesPage.inputCounterpartyId, "Counterparty ID", id);
        }
        if (Element.IsDisplayed(AllCasesPage.expandSupplementary)) {
            Element.click(AllCasesPage.expandSupplementary, "expand supplementarty plus button");
        }
        Element.select(AllCasesPage.selectOrgUnit, "Select ORg Unit", orgUnit);
        Element.click(CustomersPage.buttonSearch, "Search");
        Element.waitForProcessingPopup();
        if (Element.IsDisplayed(CustomersPage.errorText)) {
            fail("Error message displayed for the counterparty search");
        }
    }
   
    @When("^Search for associated party with associated party name \"([^\"]*)\" and type \"([^\"]*)\" and risk attributes$")
    public void searchForAssociatedPartyWithRiskAttributes(String name, String associatedPartyType) throws Throwable {
        Element.click(AssociatedPartiesPage.buttonClear, "Clear");
        Element.enterText(AssociatedPartiesPage.inputAssociatedPartyName, "Name", name);
        visibilityOfElement(AssociatedPartiesPage.plusButtonSupplementaryAttributes);
        Element.click(AssociatedPartiesPage.plusButtonSupplementaryAttributes, "Supplementary Attributes Plus");
        Element.select(AssociatedPartiesPage.dropdownAssociatedPartyType, "Associated Party Type",
                associatedPartyType);
        if (Element.IsDisplayed(AllCasesPage.cddKycRiskAttributesExpand)) {
            Element.click(AllCasesPage.cddKycRiskAttributesExpand, "CDD Key Risk attributes plus button");
        }
        Element.select(CustomersPage.pepFlag, "PEP Flag", "Yes");
        Element.select(CustomersPage.sanctionedFlag, "Sanctioned Flag", "Yes");
        Element.click(AssociatedPartiesPage.buttonSearch, "search button");
        Element.waitFor(2000);
        if (Element.IsDisplayed(CustomersPage.errorText)) {
            fail("Error message displayed for the customer search");
        }
    }

    @When("^Search for the case with Case ID from JSON folder \"([^\\\"]*)\"$")
    public void searchCaseWithCaseIdFromJsonFolder(String folderName) {
        String caseID = null;
        try {
            String filePath = getTestDataJsonPath(folderName);
            JsonNode jsonNode = readJsonFile(filePath);
            caseID = jsonNode.get("CaseID").asText();
        } catch (IOException e) {
            e.printStackTrace();
        }
        Element.waitFor(2000);
        Element.click(AllCasesPage.clearButton, "Clear ");
        Element.waitFor(2000);
        Element.enterText(AllCasesPage.inputCaseId, "Case ID", caseID);
        Constants.caseId = caseID;
        Element.click(AllCasesPage.searchButton, "Search");
    }

    @When("^Select case ID from search results$")
    public void selectCaseIdFromResults() {
        Element.waitFor(3000);
        Element.click(AllCasesPage.selectCaseId, "Case ID link");
        Element.waitFor(2000);

    }

    @When("^Search for Alert with Alert ID from JSON folder \"([^\\\"]*)\"$")
    public void searchAlertWithAlertIdFromJsonFolder(String folderName) throws IOException {
        String filePath = getTestDataJsonPath(folderName);
        JsonNode jsonNode = readJsonFile(filePath);
        String alertID = jsonNode.get("AlertID").asText();
        Element.click(AllAlertsPage.buttonClear, "Clear");
        Element.waitFor(3000);
        Element.enterText(AllAlertsPage.inputAlertId, "Alert ID", alertID);
        Element.waitFor(3000);
        Element.click(AllAlertsPage.buttonSearch, "Search");
        Element.waitForProcessingPopup();
    }

    @When("^Link customers to new case from customer details \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void linkCustomersToNewCaseFromCustomerDetails(String successMessage,String caseName, String caseDescription,
            String organizationUnit, String typeSubType) throws InterruptedException {
        Element.click(CreateCasePage.imgCreateCaseIcon, "CreateCase");
        Element.waitFor(2000);
        CreateCasePageComponents createCasePageComponents = new CreateCasePageComponents();
        createCasePageComponents.verifyMandatoryFieldsAndCreateCase(caseName,caseDescription,organizationUnit,typeSubType,successMessage);
    }

    @When("^Navigate to unlocked customer details page from customer search results$")
    public void navigateToUnlockedCustomerDetailsPageFromCustomerSearchResults() throws Throwable {
        Element.waitFor(1000);
        boolean unlocked = false;
        int i = 1;
        selectCustomer(i);
        Element.waitFor(1000);
        unlocked = Element.IsDisplayed(CustomersPage.lockedCustomerMessage);
        while (unlocked == true) {
            Element.click(AllAlertsPage.buttonBackLink, "Back");
            Element.waitFor(2000);
            selectCustomer(i);
            unlocked = Element.IsDisplayed(CustomersPage.lockedCustomerMessage);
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
        Element.click(selectCustomerName,"Select Customer");
    }

    @Then("^Add note to customer details and verify$")
    public void addNoteToCustomerDetailsAndVerify() {
        Element.javaScriptClick(CustomersPage.contentTabSelect, "contentTab");
        Element.click(CustomersPage.notesTabSelect, "NotesTabSelect");
        Element.click(CustomersPage.addNewNote, "Add Note");
        long currTime = System.currentTimeMillis();
        Element.enterText(AllCasesPage.textAreaCommentText, "notes", "Test" + " " + currTime);
        Element.click(AllCasesPage.buttonAddNoteSaveButton, "Save Button");
        Element.scrolldown();
        Element.verifyText(CustomersPage.labelFirstRowNote, "Verify Added Note", "Test" + " " + currTime);
    }

    @Then("^Link customer to customer \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void linkCustomerToCustomer(String customerId, String customerCategory,String successMessage) throws InterruptedException {
        Element.javaScriptClick(CustomersPage.subjectsTab, "subjectTab");
        Element.click(CustomersPage.customerTab, "customerTab");
        Element.click(CustomersPage.linkAnotherCustomer, "linkAnotherCustomer");
        Element.click(CustomersPage.buttonClear, "Clear");
        Element.enterText(CustomersPage.inputCustomerId, "Customer Id", customerId);
        Element.select(CustomersPage.selectCategory, "Customer Category", customerCategory);
        Element.click(CustomersPage.buttonSearch, "Search");
        Element.click(CustomersPage.selectCustomer, "select Customer");
        Element.waitFor(2000);
        Element.verifyText(AllCasesPage.labelSuccessMessage, "Work Flow Action Completed Text", successMessage);
    }

    @When("^Navigate to customer summary tab$")
    public void navigateToCustomerSummaryTab() {
        Element.waitFor(2000);
        Element.click(CustomersPage.summaryTab, "Summary Tab");
    }

    @When("^Create Alert from customer \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void createAlertFromCustomer(String alertDescription, String alertTypeOrSubType, String alertOrgUnit,
            String reportingSortCode, String e2e, String category, String alertReason, String reportedBy,
            String alertType, String subCategory, String dueDate, String bureau, String consent) throws InterruptedException {
        Element.scrolldown();
        Element.waitFor(2000);
        Element.click(CustomersPage.alertTab, "AlertTab");
        Element.javaScriptClick(CustomersPage.createAlertOnCustomer, "CreateNewAlert");
        CreateAlertPageComponents.createAlertAndVerify(alertDescription,alertTypeOrSubType,  alertOrgUnit,
                 reportingSortCode,  e2e,  category,  alertReason,  reportedBy,
                 alertType,  subCategory,  dueDate,  bureau,  consent);
    }

    @When("^Create new Alert from customer main action \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void createNewAlertFromCustomerMainAction(String alertDescription, String alertTypeOrSubType, String alertOrgUnit,
            String reportingSortCode, String e2e, String category, String alertReason, String reportedBy,
            String alertType, String subCategory, String dueDate, String bureau, String consent) throws InterruptedException {
        Element.scrolldown();
        Element.javaScriptClick(CustomersPage.customerMainAction, "Main Action");
        Element.javaScriptClick(CustomersPage.createNewAlertFromMainAction, "Create NewAlert FromMain");
        CreateAlertPageComponents.createAlertAndVerify(alertDescription, alertTypeOrSubType, alertOrgUnit,
                 reportingSortCode, e2e, category, alertReason, reportedBy,
                 alertType, subCategory, dueDate, bureau, consent);
    }

    @When("^Select customer checkbox$")
    public void selectCustomerCheckbox() {
        Element.waitFor(3000);
        Element.waitForProcessingPopup();
        Element.scrolldown();
        Element.javaScriptClick(CustomersPage.selectCheckbox,"Select Customer");
    }

    @When("^Create new Alert from customer match results \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void createNewAlertFromCustomerMatchResults(String alertDescription, String alertTypeOrSubType, String alertOrgUnit,
            String reportingSortCode, String e2e, String category, String alertReason, String reportedBy,
            String alertType, String subCategory, String dueDate, String bureau, String consent) throws InterruptedException {
        Element.scrolldown();
        Element.waitFor(1000);
        Element.javaScriptClick(CustomersPage.createNewAlertFromSelectedCus, "Create NewAlert From Selected Customer");
        Element.waitFor(1000);
        CreateAlertPageComponents.createAlertAndVerify(alertDescription, alertTypeOrSubType, alertOrgUnit,
                 reportingSortCode, e2e, category, alertReason, reportedBy,
                 alertType, subCategory, dueDate, bureau, consent);
    }

    @When("^Create case from customer \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void createCaseFromCustomer(String caseName, String caseDescription,
            String organizationUnit, String typeSubType, String successMessage) throws InterruptedException {
        Element.scrolldown();
        Element.javaScriptClick(CustomersPage.caseTabCustomer, "Case Tab");
        Element.javaScriptClick(CustomersPage.createCaseOnCus, "createNewCase");
        CreateCasePageComponents createCasePageComponents = new CreateCasePageComponents();
        createCasePageComponents.verifyMandatoryFieldsAndCreateCase(caseName,caseDescription,organizationUnit,typeSubType,successMessage);
    }

    @When("^CreateNewCaseFromCustomerMainAction \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void createNewCaseFromCustomerMainAction(String caseName, String caseDescription,
            String organizationUnit, String typeSubType, String successMessage) throws InterruptedException {
        Element.waitFor(1000);
        Element.javaScriptClick(CustomersPage.customerMainAction, "Main Action");
        Element.waitFor(1000);
        Element.javaScriptClick(CustomersPage.createNewCaseFromMain, "Create New Case FromMain");
        CreateCasePageComponents createCasePageComponents = new CreateCasePageComponents();
        createCasePageComponents.verifyMandatoryFieldsAndCreateCase(caseName,caseDescription,organizationUnit,typeSubType,successMessage);
    }

    @When("^Create new case from customer match results \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void createNewCaseFromCustomerMatchResults(String caseName, String caseDescription,
            String organizationUnit, String typeSubType, String successMessage) throws InterruptedException {
        Element.scrolldown();
        Element.waitFor(1000);
        Element.javaScriptClick(CustomersPage.createNewCaseFromSelectedCus, "Create New Case From Selected Customer");
        Element.waitFor(1000);
        CreateCasePageComponents createCasePageComponents = new CreateCasePageComponents();
        createCasePageComponents.verifyMandatoryFieldsAndCreateCase(caseName,caseDescription,organizationUnit,typeSubType,successMessage);
    }

    @When("^Click assign to me from search results$")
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
        Element.click(ReportBuilderPage.exportDetailView, "ExportDetailView");
        Element.waitFor(6000);
        List<String> columnNames = null;
        List<String> columnNameList = new ArrayList<>();
        try (BufferedReader br = new BufferedReader(new FileReader("C:\\Users\\Administrator\\Downloads\\- Detailed View.csv"))) {
            String line;
            if ((line = br.readLine()) != null) {
                columnNames = Arrays.asList(line.split(","));
            }
        } catch (IOException e) {
            e.printStackTrace();
        }
        columnNameList.addAll(columnNames);
        UIDetailViewList.remove(0);
        columnNameList.remove(0);
        boolean isEqual = columnNameList.equals(UIDetailViewList);
        int i = 0;
        for (String fields:UIDetailViewList) {
            String xx = columnNameList.get(i);
            if (!fields.equalsIgnoreCase(columnNameList.get(i))) {
                fail("column order not as expected");
            }
            i++;
        }
    }

    @Then("^Verify no error message is displayed in twelve months dashboard$")
    public void verifyNoErrorMessageIsDisplayedInTwelveMonthsDashboard() {
        Element.waitFor(4000);
        if (Element.IsDisplayed(CustomersPage.errorText)) {
            fail("Error message displayed twelve months dashboard");
        }
    }
}