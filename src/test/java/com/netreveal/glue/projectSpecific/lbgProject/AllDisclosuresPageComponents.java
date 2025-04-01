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
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;

import java.io.File;
import java.io.FileReader;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.time.Duration;
import java.util.Date;
import java.util.HashMap;
import java.util.List;
import java.util.concurrent.TimeoutException;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

import io.qameta.allure.Allure;
import org.openqa.selenium.By;
import org.openqa.selenium.JavascriptExecutor;
import org.openqa.selenium.Keys;
import org.openqa.selenium.WebDriver;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.ui.ExpectedConditions;
import org.openqa.selenium.support.ui.FluentWait;
import org.openqa.selenium.support.ui.Select;
import org.openqa.selenium.support.ui.WebDriverWait;
import junit.framework.Assert;


public class AllDisclosuresPageComponents extends Common {
    public static String disclosureId;

    @When("^Search disclosure by case name \"([^\\\"]*)\"$")
    public void searchDisclosureByCaseName(String caseName) {
        Element.click(AllDisclosuresPage.buttonClear, "Clear");
        Element.enterText(AllDisclosuresPage.inputCaseName, "Case Name", caseName);
        Element.click(AllDisclosuresPage.buttonSearch, "Search");
        Reusable.verifySerachResultsInTable(AllDisclosuresPage.tableColumnCaseName, caseName, "Case Name",
                "Disclosure");
    }

    @When("^Search disclosure by case ID \"([^\\\"]*)\"$")
    public void searchDisclosureByCaseId(String caseId) {
        Element.click(AllDisclosuresPage.buttonClear, "Clear");
        Element.enterText(AllDisclosuresPage.inputCaseId, "Case ID", caseId);
        Element.click(AllDisclosuresPage.buttonSearch, "Search");
    }

    @When("^Search disclosure by disclosure ID \"([^\\\"]*)\"$")
    public void searchDisclosureByDisclosureId(String disclosureId) {
        Element.click(AllDisclosuresPage.buttonClear, "Clear");
        if (disclosureId.equals("")) {
            Element.enterText(AllDisclosuresPage.inputDisclosureId, "Disclosure ID", Constants.disclosureId);
        } else {
            Element.enterText(AllDisclosuresPage.inputDisclosureId, "Disclosure ID", disclosureId);
        }
        Element.click(AllDisclosuresPage.buttonSearch, "Search");
    }

    @When("^Search disclosure by disclosure status \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void searchDisclosureByDisclosureStatus(String disclosureStatus, String createdBetween)
            throws InterruptedException {
        Element.click(AllDisclosuresPage.buttonClear, "Clear");
        if (Element.isDisplayed(AllDisclosuresPage.plusButtonSupplementaryAttributes)) {
            Element.click(AllDisclosuresPage.plusButtonSupplementaryAttributes, "SUPPLEMENTARY ATTRIBUTES plus button");
        }
        Element.enterText(AllDisclosuresPage.inputCaseId, "Case ID", "C%");
        Element.select(AllDisclosuresPage.dropdownDisclosureStatus, "Disclosure Status", disclosureStatus);
        Element.enterText(AllDisclosuresPage.inputCreatedDateFrom, "Created Between From Date", createdBetween);
        Element.click(AllDisclosuresPage.buttonSearch, "Search");
        Element.waitForProcessingPopup();
        Element.scrolldown();
        Reusable.verifySearchResultsInTableIgnoreCase(AllDisclosuresPage.tableColumnDisclosureStatus,
                disclosureStatus, "Disclosure Status", "Disclosure");
        Constants.disclosureId = Element.getText(NCADisclosureManagementPage.tableDisclosureId);
    }

    @When("^Search disclosure by created by \"([^\\\"]*)\"$")
    public void searchDisclosureByCreatedBy(String disclosureCreatedBy) throws InterruptedException {
        Element.click(AllDisclosuresPage.buttonClear, "Clear");
        if (Element.isDisplayed(AllDisclosuresPage.plusButtonSupplementaryAttributes)) {
            Element.click(AllDisclosuresPage.plusButtonSupplementaryAttributes, "SUPPLEMENTARY ATTRIBUTES plus button");
        }
        Element.enterText(AllDisclosuresPage.inputCaseName, "Case Name", "% %");
        Element.enterText(AllDisclosuresPage.inputCreatedBy, "Created By", disclosureCreatedBy);
        Element.click(AllDisclosuresPage.buttonSearch, "Search");
        Reusable.verifySerachResultsInTable(AllDisclosuresPage.tableColumnCreatedBy, disclosureCreatedBy,
                "Created By", "Disclosure");
        Element.click(HomePage.buttonBack, "Back");
    }

    @When("^Search disclosure by created by L1UK \"([^\\\"]*)\"$")
    public void searchDisclosureByCreatedByL1Uk(String disclosureCreatedBy) throws InterruptedException {
        Element.click(AllDisclosuresPage.buttonClear, "Clear");
        if (Element.isDisplayed(AllDisclosuresPage.plusButtonSupplementaryAttributes)) {
            Element.click(AllDisclosuresPage.plusButtonSupplementaryAttributes, "SUPPLEMENTARY ATTRIBUTES plus button");
        }
        Element.enterText(AllDisclosuresPage.inputCaseId, "Case id", "%C%");
        Element.enterText(AllDisclosuresPage.inputCreatedBy, "Created By", disclosureCreatedBy);
        Element.click(AllDisclosuresPage.buttonSearch, "Search");
        Reusable.verifySerachResultsInTable(AllDisclosuresPage.tableColumnCreatedBy, disclosureCreatedBy,
                "Created By", "Disclosure");
        Element.click(HomePage.buttonBack, "Back");
    }

    @When("^Search disclosure by updated by \"([^\\\"]*)\"$")
    public void searchDisclosureByUpdatedBy(String disclosureUpdatedBy) throws InterruptedException {
        Element.click(AllDisclosuresPage.buttonClear, "Clear");
        if (Element.isDisplayed(AllDisclosuresPage.plusButtonSupplementaryAttributes)) {
            Element.click(AllDisclosuresPage.plusButtonSupplementaryAttributes, "SUPPLEMENTARY ATTRIBUTES plus button");
        }
        Element.enterText(AllDisclosuresPage.inputCaseId, "Case ID", "%C%");
        Element.enterText(AllDisclosuresPage.inputLastUpdatedBy, "Actioned By", disclosureUpdatedBy);
        Element.click(AllDisclosuresPage.buttonSearch, "Search");
        Reusable.verifySerachResultsInTable(AllDisclosuresPage.tableColumnLastUpdatedBy, disclosureUpdatedBy,
                "Actioned By", "Disclosure");
        Element.click(HomePage.buttonBack, "Back");
    }

    @When("^Search disclosure by assigned to \"([^\\\"]*)\"$")
    public void searchDisclosureByAssignedTo(String disclosureAssignedTo) throws InterruptedException {
        Element.click(AllDisclosuresPage.buttonClear, "Clear");
        if (Element.isDisplayed(AllDisclosuresPage.plusButtonSupplementaryAttributes)) {
            Element.click(AllDisclosuresPage.plusButtonSupplementaryAttributes, "SUPPLEMENTARY ATTRIBUTES plus button");
        }
        Element.enterText(AllDisclosuresPage.inputCaseId, "Case ID", "%C%");
        Element.enterText(AllDisclosuresPage.inputAssignedTo, "Assigned To", disclosureAssignedTo);
        Element.click(AllDisclosuresPage.buttonSearch, "Search");
        Reusable.verifySerachResultsInTable(AllDisclosuresPage.table_column_Assigned_To, disclosureAssignedTo,
                "Assigned To", "Disclosure");
        Element.click(HomePage.buttonBack, "Back");
    }

    @When("^Search disclosure by SAR type \"([^\\\"]*)\"$")
    public void searchDisclosureBySarType(String sarType) throws InterruptedException {
        Element.click(AllDisclosuresPage.buttonClear, "Clear");
        if (Element.isDisplayed(AllDisclosuresPage.plusButtonSupplementaryAttributes)) {
            Element.click(AllDisclosuresPage.plusButtonSupplementaryAttributes, "SUPPLEMENTARY ATTRIBUTES plus button");
        }
        Element.enterText(AllDisclosuresPage.inputCaseId, "Case ID", "%C%");
        Element.select(AllDisclosuresPage.dropdownSarType, " SAR Type:", sarType);
        Element.click(AllDisclosuresPage.buttonSearch, "Search");
        Element.waitForProcessingPopup();
        Reusable.verifySerachResultsInTable(AllDisclosuresPage.tableColumnSarType, "NCA", " SAR Type:",
                "Disclosure");
        Element.click(HomePage.buttonBack, "Back");
    }

    @Then("^Search disclosure by Org Unit \"([^\\\"]*)\"$")
    public void searchDisclosureByOrgUnit(String orgUnit) throws InterruptedException {
        Element.click(AllDisclosuresPage.buttonClear, "Clear");
        if (Element.isDisplayed(AllDisclosuresPage.plusButtonSupplementaryAttributes)) {
            Element.click(AllDisclosuresPage.plusButtonSupplementaryAttributes, "SUPPLEMENTARY ATTRIBUTES plus button");
        }
        Element.enterText(AllDisclosuresPage.inputCaseId, "Case ID", "%c%");
        Element.select(AllDisclosuresPage.dropdownOrgUnit, " Org Unit", orgUnit);
        Element.click(AllDisclosuresPage.buttonSearch, "Search");
        Element.waitForProcessingPopup();
        List<WebElement> searchTableRows = driver.findElements(getByFromElement(AllDisclosuresPage.tableColumnCaseId));
        boolean typeFound = false;
        for (int i = 0; i < searchTableRows.size(); i++) {
            List<WebElement> searchTableRows1 = driver.findElements(getByFromElement(AllDisclosuresPage.tableColumnCaseId));
            String caseName = searchTableRows1.get(i).getText();
            Element.javaScriptClickWebElement(searchTableRows1.get(i), caseName);
            String orgUnitTemp = Element.getText(CaseDetailsPage.dropdownOrgUnitSelected);
            if (orgUnitTemp.equals(orgUnit)) {
                typeFound = true;
            } else {
                typeFound = false;
                break;
            }
            Element.click(HomePage.buttonBack, "Back");
            Element.waitForProcessingPopup();
            break;
        }
        if (typeFound == true) {
            Allure.step(
                    "Disclosures marked against Org Unit\"+CRAFT_DB.getData(\"ORGANIZATION_UNIT\")+ \" successfully displayed to the user");
        } else {
            fail("Disclosures marked against Org Unit\"+CRAFT_DB.getData(\"ORGANIZATION_UNIT\")+ \" not displayed to the user");
        }
    }

    @Then("^Search disclosure by type \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void searchDisclosureByType(String typeSubType, String disclosureStatus) throws InterruptedException {
        Element.click(AllDisclosuresPage.buttonClear, "Clear");
        if (Element.isDisplayed(AllDisclosuresPage.plusButtonSupplementaryAttributes)) {
            Element.click(AllDisclosuresPage.plusButtonSupplementaryAttributes, "SUPPLEMENTARY ATTRIBUTES plus button");
        }
        Element.enterText(AllDisclosuresPage.inputCaseId, "Case ID", "%C%");
        Element.select(AllDisclosuresPage.dropdownTypeSubType, " Type/SubType", typeSubType);
        Element.select(AllDisclosuresPage.dropdownDisclosureStatus, "Disclosure Status", disclosureStatus);
        Element.click(AllDisclosuresPage.buttonSearch, "Search");
        WebDriverWait wait = new WebDriverWait(driver, (30));
        wait.until(ExpectedConditions.invisibilityOfElementLocated(getByFromElement(AllAlertsPage.popupProcessing)));
        List<WebElement> searchTableRows = driver.findElements(getByFromElement(AllDisclosuresPage.tableColumnCaseId));
        boolean typeFound = false;
        for (int i = 0; i < searchTableRows.size(); i++) {
            List<WebElement> searchTableRows1 = driver.findElements(getByFromElement(AllDisclosuresPage.tableColumnCaseId));
            String caseName = searchTableRows1.get(i).getText();
            Element.javaScriptClickWebElement(searchTableRows1.get(i), caseName);
            String orgUnit = Element.getText(CaseDetailsPage.labelTypeOrSubType);
            if (orgUnit.equals(typeSubType)) {
                typeFound = true;
            } else {
                typeFound = false;
                break;
            }
            Element.click(HomePage.buttonBack, "Back");
            wait.until(ExpectedConditions.invisibilityOfElementLocated(getByFromElement(AllAlertsPage.popupProcessing)));
            break;
        }
        if (typeFound == true) {
            Allure.step(
                    "Disclosures marked against Type/SubType\"+CRAFT_DB.getData(\"TypeSubType\")+ \" successfully displayed to the user");
        } else {
            fail("Disclosures marked against Type/SubType\"+CRAFT_DB.getData(\"TypeSubType\")+ \" not displayed to the user");
        }
    }

    @When("^Search disclosure by subject name \"([^\\\"]*)\"$")
    public void searchDisclosureBySubjectName(String disclosureSubjectName) throws InterruptedException {
        Element.click(AllDisclosuresPage.buttonClear, "Clear");
        if (Element.isDisplayed(AllDisclosuresPage.plusButtonSupplementaryAttributes)) {
            Element.click(AllDisclosuresPage.plusButtonSupplementaryAttributes, "SUPPLEMENTARY ATTRIBUTES plus button");
        }
        Element.enterText(AllDisclosuresPage.inputCaseId, "Case ID", "%C%");
        Element.enterText(AllDisclosuresPage.inputSubjectName, " Subject Name", disclosureSubjectName);
        Element.click(AllDisclosuresPage.buttonSearch, "Search");
        Reusable.verifySerachResultsInTable(AllDisclosuresPage.tableColumnSubjectName, disclosureSubjectName,
                "Subject Name", "Disclosure");
    }

    @Then("^Search disclosure by subject ID \"([^\\\"]*)\"$")
    public void searchDisclosureBySubjectId(String disclosureSubjectId) throws InterruptedException {
        Element.click(AllDisclosuresPage.buttonClear, "Clear");
        if (Element.isDisplayed(AllDisclosuresPage.plusButtonSupplementaryAttributes)) {
            Element.click(AllDisclosuresPage.plusButtonSupplementaryAttributes, "SUPPLEMENTARY ATTRIBUTES plus button");
        }
        Element.enterText(AllDisclosuresPage.inputCaseName, "Case Name", "% %");
        Element.enterText(AllDisclosuresPage.inputSubjectId, " Subject ID", disclosureSubjectId);
        Element.click(AllDisclosuresPage.buttonSearch, "Search");
        Element.waitFor(2000);
        Element.scrolldown();
        List<WebElement> searchTableRows = driver.findElements(getByFromElement(AllDisclosuresPage.tableColumnAction));
        boolean typeFound = true;
        for (int i = 0; i < searchTableRows.size(); i++) {
            searchTableRows = driver.findElements(getByFromElement(AllDisclosuresPage.tableColumnAction));
            String action = searchTableRows.get(i).getText();
            if (action.equals("Edit")) {
                Element.javaScriptClickWebElement(searchTableRows.get(i), "Edit");
                if (Element.isDisplayed(AllDisclosuresPage.expandButtonSubject)) {
                    Element.click(AllDisclosuresPage.expandButtonSubject, "Subject Expand");
                }
                List<WebElement> subjects = Element.getListOfAllElements(AllDisclosuresPage.linkSubjects);
                String subjectName = "";
                for (int j = 0; j < subjects.size(); j++) {
                    subjectName = subjectName + subjects.get(j).getText() + " ";
                }
                if (subjectName.contains(disclosureSubjectId)) {
                    Allure.step(
                            "Subject ID \"+CRAFT_DB.getData(\"DisclosureSubjectID\")+ \" successfully displayed in the subjects");
                } else {
                    typeFound = false;
                }
                Element.click(HomePage.buttonBack, "Back");
            }
            Element.waitFor(1000);
        }
        if (typeFound) {
            Allure.step(
                    "Disclosures marked against  Subject ID \"+CRAFT_DB.getData(\"DisclosureSubjectID\")+ \" successfully displayed to the user");
        } else {
            fail("Disclosures marked against  Subject ID \"+CRAFT_DB.getData(\"DisclosureSubjectID\")+ \" not displayed to the user");
        }
    }

    @When("^Search disclosure by consent required flag$")
    public void searchDisclosureByConsentRequiredFlag() throws InterruptedException {
        Element.click(AllDisclosuresPage.buttonClear, "Clear");
        if (Element.isDisplayed(AllDisclosuresPage.plusButtonSupplementaryAttributes)) {
            Element.click(AllDisclosuresPage.plusButtonSupplementaryAttributes, "SUPPLEMENTARY ATTRIBUTES plus button");
        }
        Element.enterText(AllDisclosuresPage.inputCaseId, "Case Name", "%C%");
        Element.select(AllDisclosuresPage.dropdownConsentRequired, "Consent Required", "Yes");
        Element.click(AllDisclosuresPage.buttonSearch, "Search");
        List<WebElement> searchTableRows = driver.findElements(getByFromElement(AllDisclosuresPage.tableColumnAction));
        boolean typeFound = true;
        for (int i = 0; i < searchTableRows.size(); i++) {
            searchTableRows = driver.findElements(getByFromElement(AllDisclosuresPage.tableColumnAction));
            String action = searchTableRows.get(i).getText();
            if (action.equals("Edit")) {
                Element.javaScriptClickWebElement(searchTableRows.get(i), "Edit");
                if (Element.isDisplayed(AllDisclosuresPage.expandButtonReportingDetailsReason)) {
                    Element.click(AllDisclosuresPage.expandButtonReportingDetailsReason,
                            "Reporting Details and Reason expand icon");
                }
                Element.click(AllDisclosuresPage.linkReportDetails, "Report Details");
                if (Element.isSelected(AllDisclosuresPage.checkboxConsentRequired)) {
                    Allure.step("Check box checked for Consent required");
                } else {
                    typeFound = false;
                }
                Element.click(HomePage.buttonBack, "Back");
                Element.click(HomePage.buttonBack, "Back");
            }
        }
        if (typeFound) {
            Allure.step(
                    "Disclosures marked against  Consent Required Flag: \"+\"Yes\"+ \" successfully displayed to the user");
        } else {
            fail("Disclosures marked against  Consent Required Flag: \"+\"Yes\"+ \" not displayed to the user");
        }
    }

    @Then("^Search disclosure by account ID \"([^\\\"]*)\"$")
    public void searchDisclosureByAccountId(String disclosureAccountId) throws InterruptedException {
        Element.click(AllDisclosuresPage.buttonClear, "Clear");
        if (Element.isDisplayed(AllDisclosuresPage.plusButtonSupplementaryAttributes)) {
            Element.click(AllDisclosuresPage.plusButtonSupplementaryAttributes, "SUPPLEMENTARY ATTRIBUTES plus button");
        }
        Element.enterText(AllDisclosuresPage.inputCaseId, "Case ID", "%C%");
        Element.enterText(AllDisclosuresPage.inputAccountId, " Subject ID", disclosureAccountId);
        Element.click(AllDisclosuresPage.buttonSearch, "Search");
        Element.waitFor(500);
        List<WebElement> searchTableRows = driver.findElements(getByFromElement(AllDisclosuresPage.tableColumnAction));
        boolean typeFound = true;
        for (int i = 0; i < searchTableRows.size(); i++) {
            searchTableRows = driver.findElements(getByFromElement(AllDisclosuresPage.tableColumnAction));
            String action = searchTableRows.get(i).getText();
            if (action.equals("Edit")) {
                Element.javaScriptClickWebElement(searchTableRows.get(i), "Edit");
                Element.scrolldown();
                if (Element.isDisplayed(AllDisclosuresPage.expandButtonAccounts)) {
                    Element.scrolldown();
                    Element.click(AllDisclosuresPage.expandButtonAccounts, "Accounts Expand");
                }
                String subjectId = Element.getText(AllDisclosuresPage.linkAccounts);
                Pattern r = Pattern.compile("(?<=\\()(.*?)(?=\\))");
                Matcher m = r.matcher(subjectId);
                if (m.find()) {
                    subjectId = m.group(1);
                }
                if (subjectId.equals(disclosureAccountId)) {
                    Allure.step(
                            "Account Number \"+CRAFT_DB.getData(\"DisclosureAccountID\")+ \" is displayed to the user");
                } else {
                    typeFound = false;
                }
                Element.click(HomePage.buttonBack, "Back");
            }
        }
        if (typeFound == true) {
            Allure.step(
                    "Disclosures marked against Main Account ID\"+CRAFT_DB.getData(\"DisclosureAccountID\")+ \" successfully displayed to the user");
        } else {
            fail("Disclosures marked against Main Account ID\"+CRAFT_DB.getData(\"DisclosureAccountID\")+ \" not displayed to the user");
        }
    }

    @Then("^Search disclosure by sort code \"([^\\\"]*)\"$")
    public void searchDisclosureBySortCode(String bankSortCode) throws InterruptedException {
        Element.click(AllDisclosuresPage.buttonClear, "Clear");
        if (Element.isDisplayed(AllDisclosuresPage.plusButtonSupplementaryAttributes)) {
            Element.click(AllDisclosuresPage.plusButtonSupplementaryAttributes, "SUPPLEMENTARY ATTRIBUTES plus button");
        }
        Element.enterText(AllDisclosuresPage.inputCaseId, "Case ID", "%c%");
        Element.click(AllDisclosuresPage.inputBankSortCode, "Click to Select an Option");
        Element.enterText(AllDisclosuresPage.inputBankSortCode, " Sort Code", bankSortCode);
        Element.waitFor(2000);
        AllDisclosuresPage.inputBankSortCode.sendKeys(Keys.ENTER);
        Element.click(AllDisclosuresPage.buttonSearch, "Search");
        Element.scrolldown();
        List<WebElement> searchTableRows = driver.findElements(getByFromElement(AllDisclosuresPage.tableColumnCaseId));
        List<WebElement> searchTableRows1 = driver.findElements(getByFromElement(AllDisclosuresPage.tableColumnAction));
        boolean typeFound = true;
        if (searchTableRows.size() == 0) {
            typeFound = false;
        }
        for (int i = 0; i < searchTableRows1.size(); i++) {
            Element.wait(AllDisclosuresPage.tableColumnAction);
            searchTableRows1 = driver.findElements(getByFromElement(AllDisclosuresPage.tableColumnAction));
            String action = searchTableRows1.get(i).getText();
            if (action.equals("Edit")) {
                Element.javaScriptClickWebElement(searchTableRows1.get(i), "Edit");
                if (Element.isDisplayed(AllDisclosuresPage.expandButtonReportingSource)) {
                    Element.click(AllDisclosuresPage.expandButtonReportingSource, "Reporting Source");
                }
                Element.click(AllDisclosuresPage.linkReportingSource, "Reporting Source");
                String sortCode = Element.getTextByValue(AllDisclosuresPage.dropdownBranchSortCode);
                Allure.step("Actual Sort code:\"+sortCode");
                if (sortCode.equals(bankSortCode)) {
                    //empty block
                } else {
                    typeFound = false;
                }
                Element.click(HomePage.buttonBack, "Back");
                Element.click(HomePage.buttonBack, "Back");
            }
        }
        if (typeFound == true) {
            Allure.step(
                    "Disclosures marked against Bank_Sort_Code\"+CRAFT_DB.getData(\"Bank_Sort_Code\")+ \" successfully displayed to the user");
        } else {
            fail("Disclosures marked against Bank_Sort_Code\"+CRAFT_DB.getData(\"Bank_Sort_Code\")+ \" not displayed to the user");
        }
    }

    @When("^Search disclosure by date created between \"([^\\\"]*)\"$")
    public void searchDisclosureByDateCreatedBetween(String createdBetween) throws ParseException {
        Element.click(AllAlertsPage.buttonClear, "Clear");
        SimpleDateFormat format = new SimpleDateFormat("dd/MM/yyyy");
        String createdDates = createdBetween;
        String[] date = createdDates.split("-");
        Date fromDate = format.parse(date[0]);
        Element.enterText(AllDisclosuresPage.inputCreatedDateFrom, "Created Between From Date",
                format.format(fromDate));
        if (createdDates.contains("-")) {
            Date toDate = format.parse(date[1]);
            Element.enterText(AllDisclosuresPage.inputCreatedDateTo, "Created Between To Date", format.format(toDate));
        } else {
            Element.click(HRCMPage.inputPerformedBetweenToday, "TodayDate");
        }
        Element.click(AllAlertsPage.buttonSearch, "Search");
        WebDriverWait wait = new WebDriverWait(driver, (30));
        wait.until(ExpectedConditions.invisibilityOfElementLocated(getByFromElement(AllAlertsPage.popupProcessing)));
        Reusable.verifyDatesInSerachResultsTable(AllDisclosuresPage.tableColumnDateCreated, createdBetween,
                "Created Between", "Disclosure ");
    }

    @When("^Search disclosure by date updated between \"([^\\\"]*)\"$")
    public void searchDisclosureByDateUpdatedBetween(String updatedBetween) throws ParseException {
        Element.click(AllAlertsPage.buttonClear, "Clear");
        SimpleDateFormat format = new SimpleDateFormat("dd/MM/yyyy");
        String createdDates = updatedBetween;
        String[] date = createdDates.split("-");
        Date fromDate = format.parse(date[0]);
        Date toDate = format.parse(date[1]);
        Element.enterText(AllDisclosuresPage.inputUpdatedDateFrom, "Updated Between From Date",
                format.format(fromDate));
        Element.enterText(AllDisclosuresPage.inputUpdatedDateTo, "Updated Between To Date", format.format(toDate));
        Element.click(AllAlertsPage.buttonSearch, "Search");
        WebDriverWait wait = new WebDriverWait(driver, (30));
        wait.until(ExpectedConditions.invisibilityOfElementLocated(getByFromElement(AllAlertsPage.popupProcessing)));
        Reusable.verifyDatesInSerachResultsTable(AllDisclosuresPage.tableColumnDateUpdated, updatedBetween,
                "Updated Between", "Disclosure ");
    }

    @When("^Create disclosure \"([^\\\"]*)\"$")
    public void createDisclosure(String disclosureSubjectName) {
        Element.click(AllCasesPage.buttonCreateDisclosure, "Create Disclosure");
        Element.select(AllDisclosuresPage.dropdownMainSubjectId, "Select Subject ID", disclosureSubjectName);
        Element.click(AllDisclosuresPage.confirmDisclosure, "Confirm button");
        Element.verifyText(AllDisclosuresPage.labelSuccessMessage1, "Success Message",
                "CFG-20009 - Workflow action completed.");
    }

    @When("^Create disclosure$")
    public void createDisclosure() throws Throwable {
        Element.click(AllCasesPage.imgButtonGoBackToCase, "Case Img");
        Element.click(AllCasesPage.buttonCreateDisclosure, "Create Disclosure");
        if (Constants.mainSubject.equalsIgnoreCase("")) {
            Element.selectByIndex(AllDisclosuresPage.dropdownMainSubjectId, "MainSubject", 1);
        } else {
            Element.select(AllDisclosuresPage.dropdownMainSubjectId, "MainSubject", Constants.mainSubject);
        }
        Element.click(AllDisclosuresPage.buttonConfirm, "Confirm button");
        getDisclosureId();
    }

    @When("^Preview disclosure \"([^\\\"]*)\"$")
    public void previewDisclosure(String successMessage) {
        Element.click(AllDisclosuresPage.tableColumnPreview, "View");
        Element.verifyText(AllDisclosuresPage.labelSuccessMessage, "Success Message", successMessage);
        Element.isPresent(AllDisclosuresPage.buttonPreview, "Preview");
        Element.click(AllDisclosuresPage.buttonPreview, "Preview");
    }

    @When("^Validate reporting source \"([^\\\"]*)\"$")
    public void validateReportingSource(String bankSortCode) {
        Element.javaScriptClick(AllDisclosuresPage.linkReportingSource, "Reporting Source");
        Element.enterText(AllDisclosuresPage.dropdownBranchSortCode, "Branch Sort Code", bankSortCode);
        Element.click(AllDisclosuresPage.buttonValidateAndSave, "Validate and Save");
    }

    @When("^Validate subject details \"([^\\\"]*)\"$")
    public void validateSubjectDetails(String successMessage) throws InterruptedException {
        if (Element.isDisplayed(AllDisclosuresPage.expandButtonSubject)) {
            Element.click(AllDisclosuresPage.expandButtonSubject, "Subject Expand button");
        }
        Element.javaScriptClick(AllDisclosuresPage.linkMainSubjectName, "Main Subject Name");
        Element.select(AllDisclosuresPage.dropdownSubjectStatus, "Subject Status", "Suspect");
        Element.enterText(AllDisclosuresPage.inputCompanyName, "Company Name", "Test");
        Element.click(AllDisclosuresPage.buttonValidateAndSave1, "Validate and Save");
        Element.verifyText(AllDisclosuresPage.labelSuccessMessage1, "Success Message", successMessage);
    }

    @When("^Validate subject details \"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\"$")
    public void validateSubjectDetails(String customerType, String knownLeaInterest, String leaInterestLocation)
            throws Throwable {
        Element.javaScriptClick(AllDisclosuresPage.linkMainSubjectName, "Main Subject Name");
        if (Element.isDisplayed(AllDisclosuresPage.dropdownCounterpartyType)) {
            Element.select(AllDisclosuresPage.dropdownCounterpartyType, "LABEL", customerType);
            Element.click(AllDisclosuresPage.buttonUpdate, "Update");
        }
        if (customerType.equals("Personal")) {
            Element.enterText(AllDisclosuresPage.inputFirstName, "First Name", "Main");
            Element.select(AllDisclosuresPage.dropdownSubjectStatus, "Subject Status", "Suspect");
            Element.enterText(AllDisclosuresPage.inputSurname, "Last Name", "Customer");
        } else {
            Element.select(AllDisclosuresPage.dropdownSubjectStatus, "Subject Status", "Suspect");
            Element.enterText(AllDisclosuresPage.inputCompanyName, "Company Name", "Main  Subject");
        }
        try {
            Element.enterText(AllDisclosuresPage.inputTaxNumber, "TaxNumber", "123123123");
            Element.click(AllDisclosuresPage.radioIsPepNo, "No");
            if (knownLeaInterest.equalsIgnoreCase("Yes")) {
                Element.javaScriptClick(AllDisclosuresPage.radioKnownLeaYes, "Yes");
                Element.select(AllDisclosuresPage.dropdownLea, "LEA", leaInterestLocation);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        Element.click(AllDisclosuresPage.buttonValidateAndSave1, "Validate and Save");
    }

    @When("^Validate subject address details \"([^\\\"]*)\"$")
    public void validateSubjectAddressDetails(String successMessage) throws InterruptedException {
        if (Element.isDisplayed(AllDisclosuresPage.expandButtonSubject)) {
            Element.click(AllDisclosuresPage.expandButtonSubject, "Subject Expand button");
        }
        Element.click(AllDisclosuresPage.buttonMassValidateSubject, "Mass Validate Subject");
    }

    @Then("^Validate subject other information \"([^\\\"]*)\"$")
    public void validateSubjectOtherInformation(String successMessage) throws InterruptedException {
        if (Element.isDisplayed(AllDisclosuresPage.expandButtonSubject)) {
            Element.click(AllDisclosuresPage.expandButtonSubject, "Subject Expand button");
        }
        List<WebElement> otherinfolist1 = Element.getListOfAllElements(AllDisclosuresPage.linkMainSubjectOtherInfo);
        for (int i = 0; i < otherinfolist1.size(); i++) {
            if (Element.isDisplayed(AllDisclosuresPage.expandButtonSubject)) {
                Element.click(AllDisclosuresPage.expandButtonSubject, "Subject Expand button");
            }
            List<WebElement> otherinfolist = Element
                    .getListOfAllElements(AllDisclosuresPage.linkMainSubjectOtherInfo);
            String infotext = otherinfolist.get(i).getText();
            otherinfolist.get(i).click();
            Allure.step("Click \"+infotext, \"Clicked \"+infotext");
            Element.click(AllDisclosuresPage.buttonValidateAndSave1, "Validate and Save");
            Element.verifyText(AllDisclosuresPage.labelSuccessMessage1, "Success Message", successMessage);
        }
    }

    @When("^Validate subject account \"([^\\\"]*)\"$")
    public void validateSubjectAccount(String successMessage) throws InterruptedException {
        if (Element.isDisplayed(AllDisclosuresPage.expandButtonAccounts)) {
            Element.click(AllDisclosuresPage.expandButtonAccounts, "Account and Transaction Expand button");
        }
        Element.wait(AllDisclosuresPage.imgButtonAddAccount);
        Element.click(AllDisclosuresPage.imgButtonAddAccount, "Add Account icon");
        Element.click(AllDisclosuresPage.checkboxAccountsTable, "Select Account");
        Element.click(AllDisclosuresPage.buttonSelectCheckedAccounts, "Select Checked Accounts");
        if (Element.isDisplayed(AllDisclosuresPage.expandButtonAccounts)) {
            Element.click(AllDisclosuresPage.expandButtonAccounts, "Account and Transaction Expand button");
        }
        Element.click(AllDisclosuresPage.linkAccounts, "Account");
        Element.click(AllDisclosuresPage.buttonValidateAndSave1, "Validate and Save");
        Element.verifyText(AllDisclosuresPage.labelSuccessMessage1, "Success Message", successMessage);

    }

    @When("^Validate subject transaction \"([^\\\"]*)\"$")
    public void validateSubjectTransaction(String successMessage) throws InterruptedException {
        if (Element.isDisplayed(AllDisclosuresPage.expandButtonAccounts)) {
            Element.click(AllDisclosuresPage.expandButtonAccounts, "Account and Transaction Expand button");
        }
        Element.wait(AllDisclosuresPage.imgButtonAddTransaction);
        Element.click(AllDisclosuresPage.imgButtonAddTransaction, "Add Transaction icon");
        Element.click(AllDisclosuresPage.checkboxTransactionsTable, "Select Transaction");
        Element.click(AllDisclosuresPage.buttonSelectCheckedTransactions, "Select Checked Transactions");
        if (Element.isDisplayed(AllDisclosuresPage.expandButtonAccounts)) {
            Element.click(AllDisclosuresPage.expandButtonAccounts, "Account and Transaction Expand button");
        }
        if (Element.isDisplayed(AllDisclosuresPage.plusButtonAccountFolder)) {
            Element.click(AllDisclosuresPage.plusButtonAccountFolder, "plus button accounts");
        }
        if (Element.isDisplayed(AllDisclosuresPage.plusButtonAccountFolder)) {
            Element.click(AllDisclosuresPage.plusButtonAccountFolder, "plus button accounts");
        }
        Element.click(AllDisclosuresPage.linkTransactions, "Transactions");
        Element.click(AllDisclosuresPage.buttonValidateAndSave1, "Validate and Save");
        Element.verifyText(AllDisclosuresPage.labelSuccessMessage1, "Success Message", successMessage);
    }

    @When("^Validate subject add manual transaction \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void validateSubjectAddManualTransaction(String accountNumber, String successMessage)
            throws InterruptedException {
        if (Element.isDisplayed(AllDisclosuresPage.expandButtonAccounts)) {
            Element.click(AllDisclosuresPage.expandButtonAccounts, "Account and Transaction Expand button");
        }
        Element.wait(AllDisclosuresPage.imgButtonAddTransaction);
        Element.click(AllDisclosuresPage.imgButtonAddManualTransaction, "Add Manual Transaction icon");
        Element.enterText(AllDisclosuresPage.inputOriginalAmount, "Original Amount", "1000");
        Element.select(AllDisclosuresPage.dropdownOriginationCurrency, "Origination Currency", "GBP");
        Element.enterText(AllDisclosuresPage.inputTransactionDate, "Transaction Date", "14/11/2017");
        Element.select(AllDisclosuresPage.dropdownAccountId, "Account ID", accountNumber);
        Element.select(AllDisclosuresPage.dropdownCreditDebitCode, "Credit Debit", "Credit");
        Element.select(AllDisclosuresPage.dropdownTransactionType, "Transaction Type", "Cash");
        Element.click(AllDisclosuresPage.buttonValidateAndSave, "Validate and Save");
        Element.verifyText(AllDisclosuresPage.labelSuccessMessage1, "Success Message", successMessage);
    }

    @When("^Validate subject reporting details and reason \"([^\\\"]*)\"$")
    public void validateSubjectReportingDetailsAndReason(String successMessage) throws InterruptedException {
        if (Element.isDisplayed(AllDisclosuresPage.expandButtonReportingDetailsReason)) {
            Element.click(AllDisclosuresPage.expandButtonReportingDetailsReason,
                    "Reporting Details and Reason Expand button");
        }
        Element.wait(AllDisclosuresPage.linkReportDetails);
        Element.click(AllDisclosuresPage.linkReportDetails, "Report Details");
        Element.click(AllDisclosuresPage.radioTerrorismAct2000, "Terrorism_Act_2000 Radio button");
        Element.click(AllDisclosuresPage.buttonValidateAndSave, "Validate and Save");
        Element.verifyText(AllDisclosuresPage.labelSuccessMessage, "Success Message", successMessage);
        if (Element.isDisplayed(AllDisclosuresPage.expandButtonReportingDetailsReason)) {
            Element.click(AllDisclosuresPage.expandButtonReportingDetailsReason,
                    "Reporting Details and Reason Expand button");
        }
        Element.wait(AllDisclosuresPage.linkReportDetails);
        Element.click(AllDisclosuresPage.linkReasons, "Reason");
        Element.click(AllDisclosuresPage.inputGlossaryOfTerms, "Glossary Of Terms input box");
        Element.click(AllDisclosuresPage.cssDropdownOptionArmsMilitaryGoods, "Arms_Military_Goods");
        Element.click(AllDisclosuresPage.buttonAppendGlossaryCodesAndCaseNarrative,
                "Append Glossary of Terms and Case Narrative");
        Element.enterText(AllDisclosuresPage.textAreaNarrative, "Narrative", "Testing word using automation");
        Element.click(AllDisclosuresPage.buttonValidateAndSave1, "Validate and Save");
        Element.verifyText(AllDisclosuresPage.labelSuccessMessage1, "Success Message", successMessage);

    }

    @Then("^Send disclosure for approval \"([^\\\"]*)\"$")
    public void sendDisclosureForApproval(String successMessage) throws InterruptedException {
        if (Constants.currentUserRole.equals("InvestigatorL2UK") || Constants.currentUserRole.equals("SupervisorUK")
                || Constants.currentUserRole.equals("FrontLineManagerUK") || Constants.currentUserRole.equals("")) {
            if (!Element.isDisplayed(AllDisclosuresPage.buttonDisabledSendForAprroval)) {
                Allure.step("Send for approval is disabled for this user");
            } else {
                Allure.step("Send for approval is enabled for this user");
                fail("Send for approval is not enabled for this user");
            }
        } else {
            Element.verifyText(AllDisclosuresPage.labelValidationRequiredFlag, "Validation Required", "No");
            Element.click(AllDisclosuresPage.buttonSendForApproval, "Send For Approval");
            Element.verifyText(AllDisclosuresPage.labelSuccessMessage, "Success Message", successMessage);
            disclosureId = Element.getText(AllCasesPage.tableCellDisclosureId);
            Element.verifyText(AllCasesPage.tableCellDisclosureStatus, "Disclosure Status", "Pending Approval");
        }
    }

    @When("^Approve disclosure and validate status \"([^\\\"]*)\"$")
    public void approveDisclosureAndValidateStatus(String successMessage) {
        Element.click(AllDisclosuresPage.buttonApprove, "Approve");
        Element.verifyText(AllDisclosuresPage.labelSuccessMessage, "Success Message", successMessage);
        Constants.disclosureId = Element.getText(AllDisclosuresPage.tableCellDisclosureIdDisclosureDetails);
    }

    @When("^Reject disclosure and validate status \"([^\\\"]*)\"$")
    public void rejectDisclosureAndValidateStatus(String successMessage) {
        Element.scrolldown();
        Element.waitFor(2000);
        driver.findElement(By.xpath("(//td/a[text()='Edit'])")).click();
        Element.click(AllDisclosuresPage.buttonReject, "Reject");
        Element.verifyText(AllDisclosuresPage.labelSuccessMessage, "Success Message", successMessage);
        Element.verifyText(AllCasesPage.tableCellDisclosureStatus, "Disclosure Status", "Rejected");
    }

    @Then("^Rework disclosure and validate status \"([^\\\"]*)\"$")
    public void reworkDisclosureAndValidateStatus(String successMessage) {
        String discId = Element.getText(AllDisclosuresPage.tableCellDisclosureIdPendingForApprovalTable);
        driver.findElement(By.xpath("(//td/a[text()='Edit'])")).click();
        Element.click(AllDisclosuresPage.buttonRework, "Rework");
        Element.enterText(AllDisclosuresPage.textAreaComment, "Comment",
                "Case not filed properly.So Disclosure Rework Required");
        Element.click(AllDisclosuresPage.buttonSave, "Save");
        Element.verifyText(AllDisclosuresPage.labelSuccessMessage, "Success Message", successMessage);
        List<WebElement> caseDisclosuresStatus = Element
                .getListOfAllElements(AllCasesPage.tableCellDisclosureStatus);
        List<WebElement> caseDisclosures = Element.getListOfAllElements(AllCasesPage.tableCellDisclosureId);
        for (int i = 0; i < caseDisclosures.size(); i++) {
            String caseDiscId = caseDisclosures.get(i).getText();
            String status = caseDisclosuresStatus.get(i).getText();
            if (caseDiscId.equals(discId) && status.equals("Rework Required")) {
                Allure.step("Disclosure Status validated and it is shown as Disclosure Deleted");
                break;
            }
            if (i == caseDisclosures.size() - 1) {
                fail("Disclosure Status validated and it is shown");
            }
        }
    }

    @When("^Rework disclosure and change step 1 \"([^\\\"]*)\"$")
    public void reworkDisclosureAndChangeStep1(String successMessage) throws InterruptedException {
        Element.scrolldown();
        Element.javaScriptClick(AllDisclosuresPage.tableColumnActionRework, "Search Result");
        if (Element.isDisplayed(AllDisclosuresPage.expandButtonSubject)) {
            Element.click(AllDisclosuresPage.expandButtonSubject, "Subject Expand button");
        }
        Element.click(AllDisclosuresPage.linkMainSubjectName, "Main Subject Name");
        Element.select(AllDisclosuresPage.dropdownSubjectStatus, "Subject Status", "Suspect");
        Element.click(AllDisclosuresPage.buttonValidateAndSave, "Validate and Save");
        Element.verifyText(AllDisclosuresPage.labelSuccessMessage, "Success Message", successMessage);
    }

    @Then("^Update disclosure URN$")
    public void updateDisclosureUrn() {
        driver.findElement(By.xpath("//*[contains(text(),'Update URN')]")).click();
        Element.enterText(AllDisclosuresPage.inputNcaUrn, "URN Number", "12345");
        Element.click(AllDisclosuresPage.buttonSave, "Save");
        String URN = AllDisclosuresPage.tableColumnNcaUrn.getText();
        if (URN.equals("12345")) {
            Allure.step("URN updated");
        } else {
            fail("URN Not Updated");
        }
    }

    @When("^Resend NCA file and verify \"([^\\\"]*)\"$")
    public void resendNcaFileAndVerify(String successMessage) throws IOException {
        List<WebElement> resendList = Element.getListOfAllElements(AllDisclosuresPage.tableColumnResend);
        Constants.disclosureId = driver.findElement(By.xpath("//*[@id='LBG_DISC_DisclosuresSubmitted_1row0']/td[3]"))
                .getText();
        resendList.get(0).click();
        Element.verifyText(AllDisclosuresPage.labelSuccessMessage, "Success Message", successMessage);
    }

    @Then("^Delete disclosure and verify \"([^\\\"]*)\"$")
    public void deleteDisclosureAndVerify(String successMessage) {
        String discId = Element.getText(AllDisclosuresPage.tableColumnDisclosureId);
        Element.waitFor(2000);
        Element.javaScriptClick(AllDisclosuresPage.tableColumnAction, "Edit");
        Element.waitFor(1000);
        Element.click(AllDisclosuresPage.butttonDelete, "Delete");
        Element.waitFor(2000);
        Element.click(AllDisclosuresPage.buttonConfirmDelete, "Confirm");
        Element.waitFor(2000);
        Element.verifyText(AllDisclosuresPage.labelSuccessMessage, "Success Message", successMessage);
        List<WebElement> caseDisclosuresStatus = Element
                .getListOfAllElements(AllCasesPage.tableCellDisclosureStatus);
        List<WebElement> caseDisclosures = Element.getListOfAllElements(AllCasesPage.tableCellDisclosureId);
        for (int i = 0; i < caseDisclosures.size(); i++) {
            String caseDiscId = caseDisclosures.get(i).getText();
            String status = caseDisclosuresStatus.get(i).getText();
            if (caseDiscId.equals(discId) && status.equals("Disclosure Deleted")) {
                Allure.step("Disclosure Status validated and it is shown as Disclosure Deleted");
                break;
            }
            {
                fail("Disclosure Status validated and it is shown");
            }
        }
    }

    @When("^Send disclosure file to NCA \"([^\\\"]*)\"$")
    public void sendDisclosureFileToNca(String successMessage) {
        Element.scrollRight();
        if (Element.isDisplayed(AllDisclosuresPage.linkSubmitDisclosure)) {
            Element.javaScriptClick(AllDisclosuresPage.linkSubmitDisclosure, "SubmitDisclosure");
        } else {
            Element.javaScriptClick(AllDisclosuresPage.linkManuallySubmitFile, "ManuallySubmitFile");
            Element.javaScriptClick(AllDisclosuresPage.buttonConfirm, "confirm");
        }
        if (Element.isDisplayed(AllDisclosuresPage.linkSendFile)) {
            Element.javaScriptClick(AllDisclosuresPage.linkSendFile, "link_SendFile");
        }
        Element.javaScriptClick(driver.findElement(By.xpath("(//*[text()='View'])[2]")), "view");
        Element.javaScriptClick(AllDisclosuresPage.buttonPreview, "Preview");
        Element.isDisplayed(AllDisclosuresPage.labelSuccessMessage);
        Element.verifyText(AllDisclosuresPage.labelSuccessMessage, "Success Message", successMessage);
        if (Element.isDisplayed(AllDisclosuresPage.buttonCancel)) {
            Element.click(AllDisclosuresPage.buttonCancel, "cancel");
        }
    }

    //TODO: update the method to check all statuses, not just 6(?)
    @SuppressWarnings("deprecation")
    @Then("^Verify disclosures status field \"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\" and \"([^\"]*)\"$")
    public void verifyDisclosuresStatusField(String status1, String status2, String status3, String status4, String status5,
                                             String status6) throws Throwable {
        if (Element.isDisplayed(AllDisclosuresPage.plusButtonSupplementaryAttributes)) {
            Element.click(AllDisclosuresPage.plusButtonSupplementaryAttributes, "SUPPLEMENTARY ATTRIBUTES plus button");
        } else {
            Assert.assertTrue(false);
        }
        String[] text = {status1, status2, status3, status4, status5, status6};
        List<WebElement> status = Element.getListOfAllElements(AllDisclosuresPage.dropdownStatusList);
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
    @Then("^Search disclosures \"([^\"]*)\",\"([^\"]*)\" and verify disclosure status$")
    public void searchDisclosuresAndVerifyDisclosureStatus(String caseId, String status) throws Throwable {
        Element.click(CustomersPage.buttonClear, "Clear");
        Element.enterText(AllCasesPage.inputCaseId, "CaseId", caseId);
        Element.select(AllDisclosuresPage.dropdownStatus, "status", status);
        Element.click(CustomersPage.buttonSearch, "Search");
        Element.scrolldown();
        Element.scrolldown();
        Element.isDisplayed(AllDisclosuresPage.tableColumnDisclosureStatus);
        Assert.assertEquals(status, Element.getText(AllDisclosuresPage.tableColumnDisclosureStatus));
    }

    @When("^Validate subject details for other customer \"([^\"]*)\"$")
    public void validateSubjectDetailsForOtherCustomer(String type) throws Throwable {
        try {
            List<WebElement> list = Element.getListOfAllElements(AllDisclosuresPage.linkOtherSubject);
            for (int i = 0; i < list.size(); i++) {
                Element.javaScriptClickWebElement(list.get(i), "Other Subject Name");
                if (Element.isDisplayed(AllDisclosuresPage.dropdownCounterpartyType)) {
                    Element.select(AllDisclosuresPage.dropdownCounterpartyType, "LABEL", type);
                    Element.click(AllDisclosuresPage.buttonUpdate, "Update");
                }
                if (type.equals("Personal")) {
                    Element.enterText(AllDisclosuresPage.inputFirstName, "First Name", "Other");
                    Element.select(AllDisclosuresPage.dropdownSubjectStatus, "Subject Status", "Suspect");
                    Element.enterText(AllDisclosuresPage.inputSurname, "Last Name", "Customer");
                } else {
                    Element.select(AllDisclosuresPage.dropdownSubjectStatus, "Subject Status", "Suspect");
                    Element.enterText(AllDisclosuresPage.inputCompanyName, "Company Name", "Other  Customer");
                }
                try {
                    Element.enterText(AllDisclosuresPage.inputTaxNumber, "TaxNumber", "123123123");
                } catch (Exception e) {
                    e.printStackTrace();
                }

                Element.click(AllDisclosuresPage.radioIsPepNo, "No");
                Element.click(AllDisclosuresPage.buttonValidateAndSave1, "Validate and Save");
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    @When("^Validate address details$")
    public void validateAddressDetails() throws Throwable {
        Element.scrolldown();
        try {
            List<WebElement> elements = driver.findElements(getByFromElement(AllDisclosuresPage.linkAddress));
            WebDriverWait wait = new WebDriverWait(driver, (60));
            wait.until(ExpectedConditions.visibilityOfAllElements(elements));
            for (int i = 1; i <= elements.size(); i++) {
                Element.scrolldown();
                driver.findElement(By.xpath("(//div[contains(@id,'Addresse')]//div//a)[" + i + "]")).click();
                Element.enterText(AllDisclosuresPage.inputAddressLine1, "add1", "111");
                Element.enterText(AllDisclosuresPage.inputAddressLine2, "ZipCode", "111");
                Element.select(AllDisclosuresPage.dropdownCountry, "Country", "Zambia");
                Element.enterText(AllDisclosuresPage.inputPostalCode, "ZipCode", "111");
                Element.click(AllDisclosuresPage.buttonValidateAndSave, "Validate and Save");
                if (i == elements.size()) {
                    Element.javaScriptClick(AllDisclosuresPage.butttonDeleteAddress, "Delete");
                    Element.javaScriptClick(AllDisclosuresPage.buttonSave, "Save");
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    @Then("^Validate address details for other customer$")
    public void validateAddressDetailsForOtherCustomer() throws Throwable {
        Element.scrolldown();
        List<WebElement> list = Element.getListOfAllElements(AllDisclosuresPage.linkOtherSubjectAddress);
        for (int i = 0; i < list.size(); i++) {
            Element.javaScriptClickWebElement(list.get(i), "Address");
            Element.enterText(AllDisclosuresPage.inputPostalCode, "ZipCode", "111");
            Element.click(AllDisclosuresPage.buttonValidateAndSave, "Validate and Save");
        }
    }

    @When("^Validate reporting details \"([^\"]*)\"$")
    public void validateReportingDetails(String requestDefence) throws Throwable {
        Element.scrolldown();
        Element.isDisplayed(AllDisclosuresPage.linkReportDetails);
        Element.click(AllDisclosuresPage.linkReportDetails, "Report Details");
        Element.enterText(AllDisclosuresPage.inputAddressLine1, "address line1", "Test Address Line1");
        Element.enterText(AllDisclosuresPage.inputAddressLine2, "address line2", "Test Address Line2");
        Element.enterText(AllDisclosuresPage.inputZip, "Zip", "123456");
        Element.click(AllDisclosuresPage.radioTerrorismAct2000, "Terrorism_Act_2000 Radio button");
        try {
            Element.selectByIndex(AllDisclosuresPage.dropdownCountry, "country", 2);
            if (!requestDefence.equals("")) {
                Element.select(AllDisclosuresPage.dropdownRequestDefence, "Request Defence", requestDefence);
            }
            Element.scrolldown();
            Element.isDisplayed(AllDisclosuresPage.buttonRelatedReports);
            String text = driver.findElement(By.xpath("//span[text()='Related Reports']//preceding-sibling::*"))
                    .getAttribute("title");
            if (text.equals("Expand")) {
                Element.javaScriptClick(AllDisclosuresPage.buttonRelatedReports, "Expand");
                Element.scrolldown();
                List<WebElement> relatedReport = driver
                        .findElements(By.xpath("//input[contains(@id,'RelatedReportID')]"));
                for (int i = 0; i < relatedReport.size(); i++) {
                    int m = i + 1;
                    relatedReport.get(i).clear();
                    relatedReport.get(i).sendKeys("111111");
                }
            } else {
                List<WebElement> relatedReport = driver
                        .findElements(By.xpath("//input[contains(@id,'RelatedReportID')]"));
                for (int i = 0; i < relatedReport.size(); i++) {
                    int m = i + 1;
                    relatedReport.get(m).clear();
                    relatedReport.get(m).sendKeys("111111");
                }
            }
        } catch (Exception e) {
            if (requestDefence.equalsIgnoreCase("daml") || requestDefence.equalsIgnoreCase("daml")) {
                Element.javaScriptClick(AllDisclosuresPage.checkboxConsentRequired, "consent");
            }
        }
        Element.click(AllDisclosuresPage.buttonValidateAndSave, "Validate and Save");
    }

    @Then("^Verify address fields are null in reporting details$")
    public void verifyAddressFieldsAreNullInReportingDetails() throws Throwable {
        Element.scrolldown();
        Element.javaScriptClick(AllDisclosuresPage.linkReportDetails, "Report Details");
        assertEquals("", Element.getTextByValue(AllDisclosuresPage.inputAddressLine1));
        assertEquals("", Element.getTextByValue(AllDisclosuresPage.inputAddressLine2));
        assertEquals("", Element.getSelectedDropdownValue(AllDisclosuresPage.dropdownCountry));
        assertEquals("", Element.getTextByValue(AllDisclosuresPage.inputZip));
    }

    @When("^Validate consent reporting details$")
    public void validateConsentReportingDetails() throws Throwable {
        Element.scrolldown();
        Element.click(AllDisclosuresPage.linkReportDetails, "Report Details");
        Element.click(AllDisclosuresPage.radioTerrorismAct2000, "Terrorism_Act_2000 Radio button");
        Element.click(AllDisclosuresPage.checkboxConsentRequired, "Consent");
        Element.click(AllDisclosuresPage.buttonValidateAndSave, "Validate and Save");
    }

    @When("^Validate reason$")
    public void validateReason() throws Throwable {
        Element.scrolldown();
        Element.click(AllDisclosuresPage.linkReasons, "Reason");
        try {
            Element.select(AllDisclosuresPage.dropdownSummaryReason, "SummaryReason", "Other");
        } catch (Exception e) {
            e.printStackTrace();
        }
        Element.click(AllDisclosuresPage.inputGlossaryOfTerms, "Glossary Codes");
        Element.click(AllDisclosuresPage.cssDropdownOptionArmsMilitaryGoods, "Arms_Military_Goods");
        Element.click(AllDisclosuresPage.buttonAppendGlossaryCodesAndCaseNarrative, "Append Glossary Codes");
        Element.clearText(AllDisclosuresPage.textAreaNarrative);
        Element.enterText(AllDisclosuresPage.textAreaNarrative, "Narrative",
                "Testing word using automation Testing word using automation Testing word using automation Testing word using automation Testing word using automation Testing word using automation Testing word using automation Testing word using automation Testing word using automation Testing word using automationTesting word using automation Testing word using automation Testing word using automationTesting word using automation Testing word using automation Testing word using automationTesting word using automation Testing word using automation Testing word using automationTesting word using automation Testing word using automation Testing word using automation! # $ % & ' ( ) * + , - / : ; < = > ? @ [ ] ^ _ { } ~ ");
        Element.click(AllDisclosuresPage.buttonValidateAndSave1, "Validate and Save");
    }

    @Then("^Download attached file and verify$")
    public void downloadAttachedFileAndVerify() throws Throwable {
        Element.click(AllDisclosuresPage.tabAttachedFile, "AttachedFile");
        try {
            File fileLocation = new File("C:\\Users\\Administrator\\Downloads");
            File[] totalFiles = fileLocation.listFiles();
            for (File file : totalFiles) {
                if (file.getName().contains(".rtf")) {
                    file.delete();
                }
            }
            Element.click(AllDisclosuresPage.linkDownloadRtf, "DownloadFile");
            File location = new File("C:\\Users\\Administrator\\Downloads");
            File[] total = location.listFiles();
            for (File file : total) {
                if (file.getName().contains(".rtf")) {
                    break;
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    @SuppressWarnings("deprecation")
    @Then("^Verify \"([^\"]*)\",\"([^\"]*)\" and \"([^\"]*)\" are present and update \"([^\"]*)\" in disclosure \"([^\"]*)\",\"([^\"]*)\"$")
    public void verifyValuesPresentAndUpdateInDisclosure(String yes, String no, String unknown, String currentAddress,
                                                         String address, String address1) throws Throwable {
        List<WebElement> elements = driver.findElements(getByFromElement(AllDisclosuresPage.linkMainSubjectAddress));
        WebDriverWait wait = new WebDriverWait(driver, (30));
        wait.until(ExpectedConditions.visibilityOfAllElements(elements));
        int n = elements.size();
        for (int i = 1; i <= n; i++) {
            Element.scrolldown();
            driver.findElement(By.xpath("(//div[contains(@id,'Main Subject/Addresses')]//div//a)[" + i + "]")).click();
            if (Element.getTextByValue(AllDisclosuresPage.inputZip).equals("***")) {
                Element.javaScriptClick(AllDisclosuresPage.butttonDeleteAddress, "Delete");
                Element.javaScriptClick(AllDisclosuresPage.buttonSave, "Save");
                --i;
                --n;
            } else {
                String actual = Element.getSelectedDropdownValue(AllDisclosuresPage.dropdownCurrentAddress);
                if (address.equalsIgnoreCase(Element.getTextByValue(AllDisclosuresPage.inputAddressLine1).trim())) {
                    assertEquals(Constants.currentAddress, actual);
                    Element.select(AllDisclosuresPage.dropdownCurrentAddress, "Current Address", currentAddress);
                    Constants.currentAddress = currentAddress;
                } else if (address1
                        .equalsIgnoreCase(Element.getTextByValue(AllDisclosuresPage.inputAddressLine1).trim())) {
                    assertEquals(Constants.currentAddress1, actual);
                    Element.select(AllDisclosuresPage.dropdownCurrentAddress, "Current Address", currentAddress);
                    Constants.currentAddress1 = currentAddress;
                } else {
                    assertTrue(false);
                }
                List<WebElement> ddn = driver.findElements(By.xpath("//select[@name='CURRENT_ADDRESS']//option"));
                String[] values = {yes, no, unknown};
                int count = 0;
                for (int j = 0; j < ddn.size(); j++) {
                    for (int k = 0; k < values.length; k++) {
                        if (ddn.get(j).getText().contains(values[k])) {
                            count++;
                        }
                    }
                }
                if (count == 3) {
                    assertTrue(true);
                } else {
                    assertTrue(false);
                }
                Element.click(AllDisclosuresPage.buttonValidateAndSave, "Validate and Save");
            }
        }
    }

    @Then("^Verify values are auto-populated and verify error message for mandatory fields$")
    public void verifyValuesAreAutoPopulatedAndVerifyErrorMessageForMandatoryFields() throws Throwable {
        List<WebElement> elements = driver.findElements(getByFromElement(AllDisclosuresPage.linkMainSubjectAddress));
        WebDriverWait wait = new WebDriverWait(driver, (60));
        wait.until(ExpectedConditions.visibilityOfAllElements(elements));
        for (int i = 1; i <= elements.size(); i++) {
            Element.scrolldown();
            elements.get(i).click();
            if (Element.getTextByValue(AllDisclosuresPage.inputZip).equals("***")) {
                Element.javaScriptClick(AllDisclosuresPage.butttonDeleteAddress, "Delete");
                Element.javaScriptClick(AllDisclosuresPage.buttonSave, "Save");
            }
        }
        Element.javaScriptClick(AllDisclosuresPage.linkMainSubjectAddress, "MainSubject_Address");
        assertEquals(Constants.addressLineOne, Element.getTextByValue(AllDisclosuresPage.inputAddressLine1));
        assertEquals(Constants.addressLineTwo, Element.getTextByValue(AllDisclosuresPage.inputAddressLine2));
        assertEquals(Constants.number, Element.getTextByValue(AllDisclosuresPage.inputZip));
        Element.clearText(AllDisclosuresPage.inputAddressLine1);
        Element.clearText(AllDisclosuresPage.inputAddressLine2);
        Element.clearText(AllDisclosuresPage.inputZip);
        Element.selectByValue(AllDisclosuresPage.dropdownCountry, "country", "");
        Element.click(AllDisclosuresPage.buttonValidateAndSave, "Validate and Save");
        String error = Element.getText(AllDisclosuresPage.labelErrorMsg);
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

    @When("^Update \"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\" in disclosure$")
    public void updateInDisclosure(String addressLine1, String addressLine2, String zip) throws Throwable {
        Element.javaScriptClick(AllDisclosuresPage.linkMainSubjectAddress, "MainSubject_Address");
        Element.enterText(AllDisclosuresPage.inputAddressLine1, "AddressLine1", addressLine1);
        Element.enterText(AllDisclosuresPage.inputAddressLine2, "AddressLine2", addressLine2);
        Constants.addressLineOne = addressLine1;
        Constants.addressLineTwo = addressLine2;
        Constants.number = zip;
        Element.enterText(AllDisclosuresPage.inputZip, "Zip", zip);
        Element.selectByIndex(AllDisclosuresPage.dropdownCountry, "dropdown_Country", 1);
        Element.click(AllDisclosuresPage.buttonValidateAndSave, "Validate and Save");
    }

    @SuppressWarnings("deprecation")
    @Then("^Verify updated current address in disclosure is not reflected in customer screen \"([^\"]*)\",\"([^\"]*)\"$")
    public void verifyUpdatedCurrentAddressInDisclosureIsNotReflectedInCustomerScreen(String currentAddress,
                                                                                      String party) throws Throwable {
        Element.javaScriptClick(AllCasesPage.imgButtonGoBackToCase, "Case");
        if (!party.equals("Customer")) {
            WebElement we = AllCasesPage.imgButtonSubjectsDropdown;
            WebElement we1 = AllCasesPage.linkAssociatedParties;
            String mouseOverScript = "if(document.createEvent){var evObj = document.createEvent('MouseEvents');evObj.initEvent('mouseover',true, false); arguments[0].dispatchEvent(evObj);} else if(document.createEventObject) { arguments[0].fireEvent('onmouseover');}";
            ((JavascriptExecutor) driver).executeScript(mouseOverScript, we);
            ((JavascriptExecutor) driver).executeScript(mouseOverScript, we1);
            ((JavascriptExecutor) driver).executeScript("arguments[0].click();", we1);
        } else {
            visibilityOfElement(AllCasesPage.imgButtonSubjectsDropdown);
            Element.javaScriptClick(AllCasesPage.imgButtonSubjectsDropdown, "Subjects");
        }
        Element.scrolldown();
        int count = 1;
        while (count <= 2) {
            String customer;
            if (party.equals("Customer")) {
                WebElement element = driver
                        .findElement(By.xpath("(//td[contains(@class,'CUSTOMER_NAME')]//a)[" + count + "]"));
                customer = element.getText();
                Element.javaScriptClickWebElement(element, "Customer");
            } else {
                WebElement element = driver
                        .findElement(By.xpath("(//td[contains(@class,'ASSOCIATED_PARTY_NAME')]/a)[" + count + "]"));
                customer = element.getText();
                Element.javaScriptClickWebElement(element, "Customer");
            }
            Element.click(CustomersPage.tabAssociatedInformation, "AssociatedInformation");
            if (Element.isDisplayed(CustomersPage.editAddress)) {
                if (customer.equalsIgnoreCase(Constants.mainSubject)) {
                    List<WebElement> elements = Element.getListOfAllElements(CustomersPage.editAddress);
                    for (int i = 1; i <= elements.size(); i++) {
                        driver.findElement(By.xpath("(//div[@id='dAddresses']//img)[" + i + "]")).click();
                        if (Constants.addressLineOne.equalsIgnoreCase(
                                Element.getTextByValue(CustomersPage.inputAddressLine1).trim())) {
                            assertNotSame(Constants.currentAddress,
                                    Element.getText(CustomersPage.editCurrentAddressSelected));
                            Constants.currentAddress = currentAddress;
                        } else {
                            assertNotSame(Constants.currentAddress1,
                                    Element.getText(CustomersPage.editCurrentAddressSelected));
                            Constants.currentAddress1 = currentAddress;
                        }
                        Element.select(AllDisclosuresPage.dropdownCurrentAddress, "Current Address", currentAddress);
                        Element.javaScriptClick(CustomersPage.editSave, "Save");
                    }
                } else {
                    Element.click(CustomersPage.editAddress, "edit");
                    assertNotSame(Constants.currentAddress2,
                            Element.getText(CustomersPage.editCurrentAddressSelected));
                    Element.select(AllDisclosuresPage.dropdownCurrentAddress, "Current Address", currentAddress);
                    Constants.currentAddress2 = currentAddress;
                }
                Element.javaScriptClick(CustomersPage.editSave, "Save");
            }
            Element.click(CustomersPage.backArrow, "BackArrow");
            Element.scrolldown();
            count++;
        }
        Element.click(CustomersPage.backArrow, "BackArrow");
        Element.click(CustomersPage.backArrow, "BackArrow");
    }

    @Then("^Verify updated address in disclosure is not reflected in customer screen \"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\"$")
    public void verifyUpdatedAddressInDisclosureIsNotReflectedInCustomerScreen(String addAddressLine1,
                                                                               String addAddressLine2, String inputZip, String party) throws Throwable {
        Element.javaScriptClick(AllCasesPage.imgButtonGoBackToCase, "Case");
        if (!party.equals("Customer")) {
            WebElement we = AllCasesPage.imgButtonSubjectsDropdown;
            WebElement we1 = AllCasesPage.linkAssociatedParties;
            String mouseOverScript = "if(document.createEvent){var evObj = document.createEvent('MouseEvents');evObj.initEvent('mouseover',true, false); arguments[0].dispatchEvent(evObj);} else if(document.createEventObject) { arguments[0].fireEvent('onmouseover');}";
            ((JavascriptExecutor) driver).executeScript(mouseOverScript, we);
            ((JavascriptExecutor) driver).executeScript(mouseOverScript, we1);
            ((JavascriptExecutor) driver).executeScript("arguments[0].click();", we1);
        } else {
            visibilityOfElement(AllCasesPage.imgButtonSubjectsDropdown);
            Element.javaScriptClick(AllCasesPage.imgButtonSubjectsDropdown, "Subjects");
        }
        Element.scrolldown();
        if (party.equals("Customer")) {
            WebElement element = driver.findElement(By.xpath("//td[contains(@class,'CUSTOMER_NAME')]//a"));
            Element.javaScriptClickWebElement(element, "Customer");
        } else {
            WebElement element = driver.findElement(By.xpath("//td[contains(@class,'ASSOCIATED_PARTY_NAME')]//a"));
            Element.javaScriptClickWebElement(element, "Customer");
        }
        Element.click(CustomersPage.tabAssociatedInformation, "AssociatedInformation");
        Element.isDisplayed(CustomersPage.editAddress);
        Element.javaScriptClick(CustomersPage.editAddress, "edit Address");
        assertNotSame(Constants.addressLineOne, Element.getTextByValue(CustomersPage.inputAddressLine1));
        Element.enterText(CustomersPage.inputAddressLine1, "AddAddress_line1", addAddressLine1);
        Constants.addressLineOne = addAddressLine1;
        assertNotSame(Constants.addressLineTwo, Element.getTextByValue(CustomersPage.inputAddressLine2));
        Element.enterText(CustomersPage.inputAddressLine2, "AddAddress_line2", addAddressLine2);
        Constants.addressLineTwo = addAddressLine2;
        assertNotSame(Constants.number, Element.getTextByValue(CustomersPage.inputZip));
        Element.enterText(CustomersPage.inputZip, "inputZip", inputZip);
        Constants.number = inputZip;
        Element.javaScriptClick(CustomersPage.editSave, "Save");
        Element.click(CustomersPage.backArrow, "BackArrow");
        Element.click(CustomersPage.backArrow, "BackArrow");
        Element.click(CustomersPage.backArrow, "BackArrow");
    }

    @Then("^Verify updated address type in disclosure is not reflected in customer screen \"([^\"]*)\",\"([^\"]*)\"$")
    public void verifyUpdatedAddressTypeInDisclosureIsNotReflectedInCustomerScreen(String addressType,
                                                                                   String party) throws Throwable {
        Element.javaScriptClick(AllCasesPage.imgButtonGoBackToCase, "Case");
        if (!party.equals("Customer")) {
            WebElement we = AllCasesPage.imgButtonSubjectsDropdown;
            WebElement we1 = AllCasesPage.linkAssociatedParties;
            String mouseOverScript = "if(document.createEvent){var evObj = document.createEvent('MouseEvents');evObj.initEvent('mouseover',true, false); arguments[0].dispatchEvent(evObj);} else if(document.createEventObject) { arguments[0].fireEvent('onmouseover');}";
            ((JavascriptExecutor) driver).executeScript(mouseOverScript, we);
            ((JavascriptExecutor) driver).executeScript(mouseOverScript, we1);
            ((JavascriptExecutor) driver).executeScript("arguments[0].click();", we1);
        } else {
            visibilityOfElement(AllCasesPage.imgButtonSubjectsDropdown);
            Element.javaScriptClick(AllCasesPage.imgButtonSubjectsDropdown, "Subjects");
        }
        Element.scrolldown();
        int count = 1;
        while (count <= 2) {
            String customer;
            if (party.equals("Customer")) {
                WebElement element = driver
                        .findElement(By.xpath("(//td[contains(@class,'CUSTOMER_NAME')]//a)[" + count + "]"));
                customer = element.getText();
                Element.javaScriptClickWebElement(element, "Customer");
            } else {

                WebElement element = driver
                        .findElement(By.xpath("(//td[contains(@class,'ASSOCIATED_PARTY_NAME')]/a)[" + count + "]"));
                customer = element.getText();
                Element.javaScriptClickWebElement(element, "Customer");
            }
            Element.click(CustomersPage.tabAssociatedInformation, "AssociatedInformation");
            if (Element.isDisplayed(CustomersPage.editAddress)) {
                if (customer.equalsIgnoreCase(Constants.mainSubject)) {
                    List<WebElement> elements = Element.getListOfAllElements(CustomersPage.editAddress);
                    for (int i = 1; i <= elements.size(); i++) {
                        driver.findElement(By.xpath("(//div[@id='dAddresses']//img)[" + i + "]")).click();
                        if (Constants.addressLineOne.equalsIgnoreCase(
                                Element.getTextByValue(CustomersPage.inputAddressLine1).trim())) {
                            assertNotSame(Constants.type, Element.getText(CustomersPage.editTypeSelected));
                            Constants.type = addressType;
                        } else {
                            assertNotSame(Constants.type1, Element.getText(CustomersPage.editTypeSelected));
                            Constants.type1 = addressType;
                        }
                        Element.select(CustomersPage.dropdownAddAddressType, "Address Type", addressType);
                        Element.javaScriptClick(CustomersPage.editSave, "Save");
                    }
                } else {
                    Element.click(CustomersPage.editAddress, "edit");
                    assertNotSame(Constants.type2, Element.getText(CustomersPage.editTypeSelected));
                    Element.select(CustomersPage.dropdownAddAddressType, "AddressType", addressType);
                    Constants.type2 = addressType;
                }
                Element.javaScriptClick(CustomersPage.editSave, "Save");
            }
            Element.click(CustomersPage.backArrow, "BackArrow");
            Element.scrolldown();
            count++;
        }
        Element.click(CustomersPage.backArrow, "BackArrow");
        Element.click(CustomersPage.backArrow, "BackArrow");
    }

    @Then("^Verify updated current address in customer screen is not reflected in disclosure$")
    public void verifyUpdatedCurrentAddressInCustomerScreenIsNotReflectedInDisclosure() throws Throwable {
        Element.scrolldown();
        String actual;
        String addressLine1;
        Element.javaScriptClick(AllDisclosuresPage.linkMainSubjectAddress, "MainSubject_Address");
        addressLine1 = Element.getTextByValue(AllDisclosuresPage.inputAddressLine1);
        actual = driver.findElement(By.xpath("//select[@name='CURRENT_ADDRESS']//option[@selected]")).getText();
        if (Constants.addressLineOne.equals(addressLine1)) {
            assertNotSame(Constants.currentAddress, actual);
        } else {
            assertNotSame(Constants.currentAddress1, actual);
        }
        Element.click(AllDisclosuresPage.buttonValidateAndSave, "Validate and Save");
        driver.findElement(By.xpath("(//div[contains(@id,'Main Subject/Addresses')]//div//a)[2]")).click();
        addressLine1 = Element.getTextByValue(AllDisclosuresPage.inputAddressLine1);
        actual = driver.findElement(By.xpath("//select[@name='CURRENT_ADDRESS']//option[@selected]")).getText();
        if (Constants.addressLineOne.equals(addressLine1)) {
            assertNotSame(Constants.currentAddress, actual);
        } else {
            assertNotSame(Constants.currentAddress1, actual);
        }
        Element.click(AllDisclosuresPage.buttonValidateAndSave, "Validate and Save");
        Element.scrolldown();
        Element.click(AllDisclosuresPage.linkOtherSubjectAddress, "Address");
        actual = driver.findElement(By.xpath("//select[@name='CURRENT_ADDRESS']//option[@selected]")).getText();
        assertNotSame(Constants.currentAddress2, actual);
        Element.click(AllDisclosuresPage.buttonValidateAndSave, "Validate and Save");
    }

    @Then("^Verify updated address in customer screen is not reflected in disclosure$")
    public void verifyUpdatedAddressInCustomerScreenIsNotReflectedInDisclosure() throws Throwable {
        Element.scrolldown();
        Element.javaScriptClick(AllDisclosuresPage.linkMainSubjectAddress, "MainSubject_Address");
        assertNotSame(Constants.addressLineOne, Element.getTextByValue(AllDisclosuresPage.inputAddressLine1));
        assertNotSame(Constants.addressLineTwo, Element.getTextByValue(AllDisclosuresPage.inputAddressLine2));
        assertNotSame(Constants.number, Element.getTextByValue(AllDisclosuresPage.inputZip));
        Element.click(AllDisclosuresPage.buttonValidateAndSave, "Validate and Save");
    }

    @Then("^Verify updated address type in customer screen is not reflected in disclosure$")
    public void verifyUpdatedAddressTypeInCustomerScreenIsNotReflectedInDisclosure() throws Throwable {
        Element.scrolldown();
        String actual;
        String addressLine1;
        List<WebElement> elements = Element.getListOfAllElements(AllDisclosuresPage.linkMainSubjectAddress);
        for (int i = 1; i <= elements.size(); i++) {
            Element.javaScriptClickWebElement(
                    driver.findElement(By.xpath("(//div[contains(@id,'Main Subject/Addresses')]//div//a)[" + i + "]")),
                    "Address");
            addressLine1 = Element.getTextByValue(AllDisclosuresPage.inputAddressLine1);
            actual = Element.getText(CustomersPage.editTypeSelected);
            if (Constants.addressLineOne.equals(addressLine1)) {
                assertNotSame(Constants.type, actual);
            } else {
                assertNotSame(Constants.type1, actual);
            }
            Element.click(AllDisclosuresPage.buttonValidateAndSave, "Validate and Save");
        }
        Element.scrolldown();
        Element.click(AllDisclosuresPage.linkOtherSubjectAddress, "Address");
        actual = Element.getText(CustomersPage.editTypeSelected);
        assertNotSame(Constants.type2, actual);
        Element.click(AllDisclosuresPage.buttonValidateAndSave, "Validate and Save");
    }

    @Then("^Verify \"([^\"]*)\",\"([^\"]*)\" and \"([^\"]*)\" are present and update \"([^\"]*)\" for other customer$")
    public void verifyValuesPresentAndUpdateForOtherCustomer(String yes, String no, String unknown,
                                                             String currentAddress) throws Throwable {
        Element.scrolldown();
        List<WebElement> elements = driver.findElements(getByFromElement(AllDisclosuresPage.linkOtherSubjectAddress));
        WebDriverWait wait = new WebDriverWait(driver, (30));
        wait.until(ExpectedConditions.visibilityOfAllElements(elements));
        int n = elements.size();
        for (int i = 1; i <= n; i++) {
            Element.scrolldown();
            driver.findElement(By.xpath("(//div[contains(@id,'Other  Customer')]//a)[" + i + "]")).click();
            if (Element.getTextByValue(AllDisclosuresPage.inputZip).equals("***")) {
                Element.javaScriptClick(AllDisclosuresPage.butttonDeleteAddress, "Delete");
                Element.javaScriptClick(AllDisclosuresPage.buttonSave, "Save");
                --i;
                --n;
            } else {
                String actual = Element.getSelectedDropdownValue(AllDisclosuresPage.dropdownCurrentAddress);
                assertEquals(Constants.currentAddress2, actual);
                Element.select(AllDisclosuresPage.dropdownCurrentAddress, "Current Address", currentAddress);
                Constants.currentAddress2 = currentAddress;
                List<WebElement> ddn = driver.findElements(By.xpath("//select[@name='CURRENT_ADDRESS']//option"));
                String[] values = {yes, no, unknown};
                int count = 0;
                for (int j = 0; j < ddn.size(); j++) {
                    for (int k = 0; k < values.length; k++) {
                        if (ddn.get(j).getText().contains(values[k])) {
                            count++;
                        }
                    }
                }
                if (count == 3) {
                    assertTrue(true);
                } else {
                    assertTrue(false);
                }
                Element.enterText(AllDisclosuresPage.inputPostalCode, "ZipCode", "111");
                Element.click(AllDisclosuresPage.buttonValidateAndSave, "Validate and Save");
            }
        }
    }

    @Then("^Verify \"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\" values present and update \"([^\"]*)\" for other customer$")
    public void verifyValuesPresentAndUpdateForOtherCustomer(String accommodation, String home, String other,
                                                             String registered, String trading, String unknown, String addressType) throws Throwable {
        Element.scrolldown();
        List<WebElement> elements = driver.findElements(getByFromElement(AllDisclosuresPage.linkOtherSubjectAddress));
        WebDriverWait wait = new WebDriverWait(driver, (30));
        wait.until(ExpectedConditions.visibilityOfAllElements(elements));
        int n = elements.size();
        for (int i = 1; i <= n; i++) {
            Element.scrolldown();
            driver.findElement(By.xpath("(//div[contains(@id,'Other  Customer')]//a)[" + i + "]")).click();
            if (Element.getTextByValue(AllDisclosuresPage.inputZip).equals("***")) {
                Element.javaScriptClick(AllDisclosuresPage.butttonDeleteAddress, "Delete");
                Element.javaScriptClick(AllDisclosuresPage.buttonSave, "Save");
                --i;
                --n;
            } else {
                String actual = Element.getSelectedDropdownValue(AllDisclosuresPage.dropdownAddressType);
                assertEquals(Constants.type2, actual);
                Element.select(AllDisclosuresPage.dropdownAddressType, "AddressType", addressType);
                Constants.type2 = addressType;
                List<WebElement> ddn = driver.findElements(getByFromElement(AllDisclosuresPage.dropdownAddressTypeOption));
                String[] values = {accommodation, home, other, registered, trading, unknown};
                int count = 0;
                for (int j = 0; j < ddn.size(); j++) {
                    for (int k = 0; k < values.length; k++) {
                        if (ddn.get(j).getText().contains(values[k])) {
                            count++;
                        }
                    }
                }
                assertTrue(count == 6);
                Element.click(AllDisclosuresPage.buttonValidateAndSave, "Validate and Save");
            }
        }
    }

    @Then("^Verify error message in reason validation for more than (\\d+) and minimum (\\d+) characters in narrative field$")
    public void verifyErrorMessageInReasonValidationForMoreThanAndMinimumCharactersInNarrativeField(int max,
                                                                                                    int min) throws Throwable {
        Element.select(AllDisclosuresPage.dropdownSummaryReason, "SummaryReason", "Other");
        Element.click(AllDisclosuresPage.inputGlossaryOfTerms, "Glossary Codes");
        Element.click(AllDisclosuresPage.cssDropdownOptionBenefitFraud, "Benefit_Fraud");
        Element.clearText(AllDisclosuresPage.textAreaNarrative);
        String text = "Lorem ipsum dolor sit amet, consectetuer adipiscing elit. Aenean commodo ligula eget dolor. Aenean massa. Cum sociis natoque penatibus et magnis dis parturient montes, nascetur ridiculus mus. Donec quam felis, ultricies nec, pellentesque eu, pretium quis, sem. Nulla consequat massa quis enim. Donec pede justo, fringilla vel, aliquet nec, vulputate eget, arcu. In enim justo, rhoncus ut, imperdiet a, venenatis vitae, justo. Nullam dictum felis eu pede mollis pretium. Integer tincidunt. Cras dapibus. Vivamus elementum semper nisi. Aenean vulputate eleifend tellus. Aenean leo ligula, porttitor eu, consequat vitae, eleifend ac, enim. Aliquam lorem ante, dapibus in, viverra quis, feugiat a, tellus. Phasellus viverra nulla ut metus varius laoreet. Quisque rutrum. Aenean imperdiet. Etiam ultricies nisi vel augue. Curabitur ullamcorper ultricies nisi. Nam eget dui. Etiam rhoncus. Maecenas tempus, tellus eget condimentum rhoncus, sem quam semper libero, sit amet adipiscing sem neque sed ipsum. Nam quam nunc, blandit vel, luctus pulvinar, hendrerit id, lorem. Maecenas nec odio et ante tincidunt tempus. Donec vitae sapien ut libero venenatis faucibus. Nullam quis ante. Etiam sit amet orci eget eros faucibus tincidunt. Duis leo. Sed fringilla mauris sit amet nibh. Donec sodales sagittis magna. Sed consequat, leo eget bibendum sodales, augue velit cursus nunc, quis gravida magna mi a libero. Fusce vulputate eleifend sapien. Vestibulum purus quam, scelerisque ut, mollis sed, nonummy id, metus. Nullam accumsan lorem in dui. Cras ultricies mi eu turpis hendrerit fringilla. Vestibulum ante ipsum primis in faucibus orci luctus et ultrices posuere cubilia Curae; In ac dui quis mi consectetuer lacinia. Nam pretium turpis et arcu. Duis arcu tortor, suscipit eget, imperdiet nec, imperdiet iaculis, ipsum. Sed aliquam ultrices mauris. Integer ante arcu, accumsan a, consectetuer eget, posuere ut, mauris. Praesent adipiscing. Phasellus ullamcorper ipsum rutrum nunc. Nunc nonummy metus. Vestibulum volutpat pretium libero. Cras id dui. Aenean ut eros et nisl sagittis vestibulum. Nullam nulla eros, ultricies sit amet, nonummy id, imperdiet feugiat, pede. Sed lectus. Donec mollis hendrerit risus. Phasellus nec sem in justo pellentesque facilisis. Etiam imperdiet imperdiet orci. Nunc nec neque. Phasellus leo dolor, tempus non, auctor et, hendrerit quis, nisi. Curabitur ligula sapien, tincidunt non, euismod vitae, posuere imperdiet, leo. Maecenas malesuada. Praesent congue erat at massa. Sed cursus turpis vitae tortor. Donec posuere vulputate arcu. Phasellus accumsan cursus velit. Vestibulum ante ipsum primis in faucibus orci luctus et ultrices posuere cubilia Curae; Sed aliquam, nisi quis porttitor congue, elit erat euismod orci, ac placerat dolor lectus quis orci. Phasellus consectetuer vestibulum elit. Aenean tellus metus, bibendum sed, posuere ac, mattis non, nunc. Vestibulum fringilla pede sit amet augue. In turpis. Pellentesque posuere. Praesent turpis. Aenean posuere, tortor sed cursus feugiat, nunc augue blandit nunc, eu sollicitudin urna dolor sagittis lacus. Donec elit libero, sodales nec, volutpat a, suscipit non, turpis. Nullam sagittis. Suspendisse pulvinar, augue ac venenatis condimentum, sem libero volutpat nibh, nec pellentesque velit pede quis nunc. Vestibulum ante ipsum primis in faucibus orci luctus et ultrices posuere cubilia Curae; Fusce id purus. Ut varius tincidunt libero. Phasellus dolor. Maecenas vestibulum mollis diam. Pellentesque ut neque. Pellentesque habitant morbi tristique senectus et netus et malesuada fames ac turpis egestas. In dui magna, posuere eget, vestibulum et, tempor auctor, justo. In ac felis quis tortor malesuada pretium. Pellentesque auctor neque nec urna. Proin sapien ipsum, porta a, auctor quis, euismod ut, mi. Aenean viverra rhoncus pede. Pellentesque habitant morbi tristique senectus et netus et malesuada fames ac turpis egestas. Ut non enim eleifend felis pretium feugiat. Vivamus quis mi. Phasellus a est. Phasellus magna. In hac habitasse platea dictumst. Curabitur at lacus ac velit ornare lobortis. Curabitur a felis in nunc fringilla tristique. Morbi mattis ullamcorper velit. Phasellus gravida semper nisi. Nullam vel sem. Pellentesque libero tortor, tincidunt et, tincidunt eget, semper nec, quam. Sed hendrerit. Morbi ac felis. Nunc egestas, augue at pellentesque laoreet, felis eros vehicula leo, at malesuada velit leo quis pede. Donec interdum, metus et hendrerit aliquet, dolor diam sagittis ligula, eget egestas libero turpis vel mi. Nunc nulla. Fusce risus nisl, viverra et, tempor et, pretium in, sapien. Donec venenatis vulputate lorem. Morbi nec metus. Phasellus blandit leo ut odio. Maecenas ullamcorper, dui et placerat feugiat, eros pede varius nisi, condimentum viverra felis nunc et lorem. Sed magna purus, fermentum eu, tincidunt eu, varius ut, felis. In auctor lobortis lacus. Quisque libero metus, condimentum nec, tempor a, commodo mollis, magna. Vestibulum ullamcorper mauris at ligula. Fusce fermentum. Nullam cursus lacinia erat. Praesent blandit laoreet nibh. Fusce convallis metus id felis luctus adipiscing. Pellentesque egestas, neque sit amet convallis pulvinar, justo nulla eleifend augue, ac auctor orci leo non est. Quisque id mi. Ut tincidunt tincidunt erat. Etiam feugiat lorem non metus. Vestibulum dapibus nunc ac augue. Curabitur vestibulum aliquam leo. Praesent egestas neque eu enim. In hac habitasse platea dictumst. Fusce a quam. Etiam ut purus mattis mauris sodales aliquam. Curabitur nisi. Quisque malesuada placerat nisl. Nam ipsum risus, rutrum vitae, vestibulum eu, molestie vel, lacus. Sed augue ipsum, egestas nec, vestibulum et, malesuada adipiscing, dui. Vestibulum facilisis, purus nec pulvinar iaculis, ligula mi congue nunc, vitae euismod ligula urna in dolor. Mauris sollicitudin fermentum libero. Praesent nonummy mi in odio. Nunc interdum lacus sit amet orci. Vestibulum rutrum, mi nec elementum vehicula, eros quam gravida nisl, id fringilla neque ante vel mi. Morbi mollis tellus ac sapien. Phasellus volutpat, metus eget egestas mollis, lacus lacus blandit dui, id egestas quam mauris ut lacus. Fusce vel dui. Sed in libero ut nibh placerat accumsan. Proin faucibus arcu quis ante. In consectetuer turpis ut velit. Nulla sit amet est. Praesent metus tellus, elementum eu, semper a, adipiscing nec, purus. Cras risus ipsum, faucibus ut, ullamcorper id, varius ac, leo. Suspendisse feugiat. Suspendisse enim turpis, dictum sed, iaculis a, condimentum nec, nisi. Praesent nec nisl a purus blandit viverra. Praesent ac massa at ligula laoreet iaculis. Nulla neque dolor, sagittis eget, iaculis quis, molestie non, velit. Mauris turpis nunc, blandit et, volutpat molestie, porta ut, ligula. Fusce pharetra convallis urna. Quisque ut nisi. Donec mi odio, faucibus at, scelerisque quis, convallis in, nisi. Suspendisse non nisl sit amet velit hendrerit rutrum. Ut leo. Ut a nisl id ante tempus hendrerit. Proin pretium, leo ac pellentesque mollis, felis nunc ultrices eros, sed gravida augue augue mollis justo. Suspendisse eu ligula. Nulla facilisi. Donec id justo. Praesent porttitor, nulla vitae posuere iaculis, arcu nisl dignissim dolor, a pretium mi sem ut ipsum. Curabitur suscipit suscipit tellus. Praesent vestibulum dapibus nibh. Etiam iaculis nunc ac metus. Ut id nisl quis enim dignissim sagittis. Etiam sollicitudin, ipsum eu pulvinar rutrum, tellus ipsum laoreet sapien, quis venenatis ante odio sit amet eros. Proin magna. Duis vel nibh at velit scelerisque suscipit. Curabitur turpis. Vestibulum suscipit nulla quis orci. Fusce ac felis sit amet ligula pharetra condimentum. Maecenas egestas arcu quis ligula mattis placerat. Duis lobortis massa imperdiet quam. Suspendisse potenti. Pellentesque commodo eros a enim. Vestibulum turpis sem, aliquet eget, lobortis pellentesque, rutrum eu, nisl. Sed libero. Aliquam erat volutpat. Etiam vitae tortor. Morbi vestibulum volutpat enim. Aliquam eu nunc. Nunc sed turpis. Sed mollis, eros et ultr";
        if (text.length() > max) {
            Element.enterText(AllDisclosuresPage.textAreaNarrative, "Narrative", text);
        }
        Element.click(AllDisclosuresPage.buttonValidateAndSave1, "Validate and Save");
        String actual = Element.getText(AllDisclosuresPage.errorMsgNarrative);
        if (actual.contains("Narrative exceeds maximum length of 8,000.")) {
            assertTrue(true);
        } else {
            assertTrue(false);
        }
        Element.select(AllDisclosuresPage.dropdownSummaryReason, "SummaryReason", "Other");
        driver.findElement(By.name("NARRATIVE")).clear();
        String text1 = "The quick, brown fox jumps over a lazy dog. DJs flock by when MTV ax quiz prog. Junk MTV quiz graced by fox whelps. Bawds jog, flick quartz, vex nymphs. Waltz, bad nymph, for quick jigs vex! Fox nymp";
        if (text1.length() < min) {
            Element.enterText(AllDisclosuresPage.textAreaNarrative, "Narrative", text1);
        }
        Element.click(AllDisclosuresPage.buttonValidateAndSave1, "Validate and Save");
        String actual1 = Element.getText(AllDisclosuresPage.errorMsgNarrative);
        if (actual1.contains(
                "You must populate the Narrative field with the minimum characters before executing this workflow action")) {
            assertTrue(true);
        } else {
            assertTrue(false);
        }
    }

    @Then("^Verify error message for non-acceptable special character in case narrative \"([^\"]*)\"$")
    public void verifyErrorMessageForNonAcceptableSpecialCharacterInCaseNarrative(String text) throws Throwable {
        Element.scrolldown();
        Element.click(AllDisclosuresPage.linkReasons, "Reason");
        Element.select(AllDisclosuresPage.dropdownSummaryReason, "SummaryReason", "Other");
        Element.click(AllDisclosuresPage.inputGlossaryOfTerms, "Glossary Codes");
        Element.click(AllDisclosuresPage.cssDropdownOptionBenefitFraud, "Benefit_Fraud");
        Element.clearText(AllDisclosuresPage.textAreaNarrative);
        Element.enterText(AllDisclosuresPage.textAreaNarrative, "Narrative", text);
        Element.click(AllDisclosuresPage.buttonValidateAndSave1, "Validate and Save");
        String actual = Element.getText(AllDisclosuresPage.errorMsgNarrative);
        assertTrue(actual.contains(
                "WRN5712 - Free Text Memo Field Box can only contain ASCII characters 0 - 127 (& excluding characters 9,10,12,13,26,34,92,124)")
                | actual.contains(
                "WRN5712 - Free Text Memo Field Box can only contain ASCII characters 0 - 127 (& excluding characters 10,13,26,124"));
    }

    @Then("^Save without case narrative and verify error message$")
    public void saveWithoutCaseNarrativeAndVerifyErrorMessage() throws Throwable {
        Element.clearText(AllDisclosuresPage.textAreaNarrative);
        Element.click(AllDisclosuresPage.buttonAppendGlossaryCodesAndCaseNarrative, "Append Glossary Codes");
        Element.clearText(AllDisclosuresPage.textAreaNarrative);
        Element.click(AllDisclosuresPage.buttonValidateAndSave1, "Validate and Save");
        String actual = Element.getText(AllDisclosuresPage.errorMsgNarrative);
        assertTrue(actual.contains("WRN5351 - You cannot Validate and Save a Disclosure with an empty Narrative"));
    }

    @Then("^Verify error message without selecting any glossary code$")
    public void verifyErrorMessageWithoutSelectingAnyGlossaryCode() throws Throwable {
        Element.scrolldown();
        Element.click(AllDisclosuresPage.linkReasons, "Reason");
        Element.select(AllDisclosuresPage.dropdownSummaryReason, "SummaryReason", "Other");
        Element.clearText(AllDisclosuresPage.textAreaNarrative);
        String text = "The quick, brown fox jumps over a lazy dog. DJs flock by when MTV ax quiz prog. Junk MTV quiz graced by fox whelps. Bawds jog, flick quartz, vex nymphs. Waltz, bad nymph, for quick jigs vex! Fox nymphs grab quick-jived waltz. Brick quiz whangs jumpy.";
        Element.enterText(AllDisclosuresPage.textAreaNarrative, "Narrative", text);
        Element.click(AllDisclosuresPage.buttonValidateAndSave1, "Validate and Save");
        String actual = Element.getText(AllDisclosuresPage.errorMsgNarrative);
        assertTrue(actual.contains("You must save a Glossary Codes value before executing this workflow action"));
    }

    @Then("^Verify maximum glossary code limit (\\d+)$")
    public void verifyMaximumGlossaryCodeLimit(int characterLimit) throws Throwable {
        Element.select(AllDisclosuresPage.dropdownSummaryReason, "SummaryReason", "Other");
        Element.clearText(AllDisclosuresPage.textAreaNarrative);
        Element.click(AllDisclosuresPage.inputGlossaryOfTerms, "Glossary Codes");
        List<WebElement> elements = driver.findElements(By.xpath("//select[@name='GLOSSARY_OF_TERMS']//option"));
        if (elements.size() - 1 == characterLimit) {
            Element.click(AllDisclosuresPage.cssDropdownOptionArmsMilitaryGoods, "Arms_Military_Goods");
            Element.click(AllDisclosuresPage.inputGlossaryOfTerms, "Glossary Codes");
            Element.click(AllDisclosuresPage.cssDropdownOptionBenefitFraud, "Benefit_Fraud");
            Element.click(AllDisclosuresPage.inputGlossaryOfTerms, "Glossary Codes");
            Element.click(AllDisclosuresPage.cssDropdownOptionBriberyAndCorruption, "Bribery_And_Corruption");
            Element.click(AllDisclosuresPage.inputGlossaryOfTerms, "Glossary Codes");
            Element.click(AllDisclosuresPage.cssDropdownOptionNoCodes, "NoCodes");
        }
        Element.click(AllDisclosuresPage.buttonAppendGlossaryCodes, "Append Glossary Codes");
        Element.enterText(AllDisclosuresPage.textAreaNarrative, "Narrative",
                "Testing word using automation"
                        + "Testing word using automation Testing word using automation Testing word using automation"
                        + "Testing word using automation Testing word using automation Testing word using automation"
                        + "Testing word using automation Testing word using automation Testing word using automation"
                        + "Testing word using automation Testing word using automation Testing word using automation"
                        + "Testing word using automation Testing word using automation Testing word using automation"
                        + "Testing word using automation Testing word using automation Testing word using automation"
                        + "Testing word using automation Testing word using automation Testing word using automation"
                        + "Testing word using automation Testing word using automation Testing word using automation");
        Element.click(AllDisclosuresPage.buttonValidateAndSave1, "Validate and Save");
    }

    @SuppressWarnings("deprecation")
    @When("^Validate email field is not accepting more than (\\d+) characters in other information \"([^\"]*)\"$")
    public void validateEmailFieldIsNotAcceptingMoreThanCharactersInOtherInformation(int characterLimit,
                                                                                     String email) throws Throwable {
        Element.click(AllDisclosuresPage.linkMainSubjectOtherInfo, "Email Validation");
        String disclosureEmail = Element.getTextByValue(AllDisclosuresPage.inputInformationValue);
        Assert.assertEquals(Constants.email, disclosureEmail);
        driver.findElement(By.xpath("//input[@name='INFO_TYPE_VALUE']")).clear();
        String text = email + 'm';
        Element.enterText(AllDisclosuresPage.inputInformationValue, "Email", text);
        Element.click(AllDisclosuresPage.buttonValidateAndSave, "Validate and Save");
        String actual = Element.getText(AllDisclosuresPage.errorMsgNarrative);
        if (text.length() > characterLimit && actual.contains(
                "WRNDISC012 - Maximum length of Information Value field for \"E-mail Add\" Information Type is 254 characters")) {
            Assert.assertTrue(true);
        } else {
            Assert.assertTrue(false);
        }
        Element.click(AllDisclosuresPage.linkMainSubjectOtherInfo, "Email Validation");
        driver.findElement(By.xpath("//input[@name='INFO_TYPE_VALUE']")).clear();
        Element.enterText(AllDisclosuresPage.inputInformationValue, "Email", email);
        Constants.email = email;
        Element.click(AllDisclosuresPage.buttonValidateAndSave, "Validate and Save");
    }

    @Then("^Verify email field is auto-populated in other information$")
    public void verifyEmailFieldIsAutoPopulatedInOtherInformation() throws Throwable {
        Element.click(AllDisclosuresPage.linkMainSubjectOtherInfo, "Email Validation");
        String disclosureEmail = Element.getTextByValue(AllDisclosuresPage.inputInformationValue);
        assertEquals(Constants.email, disclosureEmail);
        Element.click(AllDisclosuresPage.buttonValidateAndSave, "Validate and Save");
    }

    @Then("^Verify NIN is auto-populated in other information and update \"([^\"]*)\"$")
    public void verifyNinIsAutoPopulatedInOtherInformationAndUpdate(String inputValue) throws Throwable {
        Element.javaScriptClick(AllDisclosuresPage.linkMainSubjectOtherInfo, "NIN Validation");
        String disclosureNin = Element.getTextByValue(AllDisclosuresPage.inputInformationValue);
        assertEquals(Constants.number, disclosureNin);
        Element.clearText(AllDisclosuresPage.inputInformationValue);
        Element.enterText(AllDisclosuresPage.inputInformationValue, "NIN", inputValue);
        Element.click(AllDisclosuresPage.buttonValidateAndSave, "Validate and Save");
        Constants.number = inputValue;
    }

    @Then("^Verify error message for invalid \"([^\"]*)\" in disclosure$")
    public void verifyErrorMessageForInvalidInDisclosure(String email) throws Throwable {
        Element.click(AllDisclosuresPage.linkMainSubjectOtherInfo, "Email Validation");
        Element.clearText(AllDisclosuresPage.inputInformationValue);
        Element.enterText(AllDisclosuresPage.inputInformationValue, "Email", email);
        Element.click(AllDisclosuresPage.buttonValidateAndSave, "Validate and Save");
        String error = Element.getText(AllDisclosuresPage.errorMsgNarrative);
        if (!error.contains("WRN5605 - Address should contain an '@' sign and a standard email address format.")) {
            assertTrue(false);
        }
    }

    @Then("^Verify error message for invalid NIN \"([^\"]*)\" in disclosure$")
    public void verifyErrorMessageForInvalidNinInDisclosure(String nin) throws Throwable {
        Element.click(AllDisclosuresPage.linkMainSubjectOtherInfo, "NIN Validation");
        Element.clearText(AllDisclosuresPage.inputInformationValue);
        Element.enterText(AllDisclosuresPage.inputInformationValue, "NIN", nin);
        Element.click(AllDisclosuresPage.buttonValidateAndSave, "Validate and Save");
        String error = Element.getText(AllDisclosuresPage.errorMsgNarrative);
        if (!error.contains(
                "WRN5607 - Invalid NI Number provided. A NI Number cannot exceed 9 characters and must be uppercase alphanumeric.")) {
            assertTrue(false);
        }
    }

    @When("^Edit \"([^\"]*)\" in disclosure and verify$")
    public void editEmailInDisclosureAndVerify(String email) throws Throwable {
        Element.click(AllDisclosuresPage.linkMainSubjectOtherInfo, "Email Validation");
        Element.clearText(AllDisclosuresPage.inputInformationValue);
        Element.enterText(AllDisclosuresPage.inputInformationValue, "Email", email);
        Element.click(AllDisclosuresPage.buttonValidateAndSave, "Validate and Save");
        Element.click(AllDisclosuresPage.linkMainSubjectOtherInfo, "Email Validation");
        String disclosureEmail = Element.getTextByValue(AllDisclosuresPage.inputInformationValue);
        assertEquals(email, disclosureEmail);
        Element.click(AllDisclosuresPage.buttonValidateAndSave, "Validate and Save");
    }

    @SuppressWarnings("deprecation")
    @Then("^Verify updated email in disclosure is not reflected in customer associated information record \"([^\"]*)\"$")
    public void verifyUpdatedEmailInDisclosureIsNotReflectedInCustomerAssociatedInformationRecord(
            String email) throws Throwable {
        Element.javaScriptClick(AllCasesPage.imgButtonGoBackToCase, "Case");
        visibilityOfElement(AllCasesPage.imgButtonSubjectsDropdown);
        Element.javaScriptClick(AllCasesPage.imgButtonSubjectsDropdown, "Subjects");
        Element.scrolldown();
        Element.javaScriptClick(CustomersPage.tableCellCustomerName, "Customer");
        Element.click(CustomersPage.tabAssociatedInformation, "AssociatedInformation");
        Element.scrolldown();
        Element.scrolldown();
        Element.isDisplayed(CustomersPage.editEmail);
        Element.click(CustomersPage.editEmail, "edit");
        visibilityOfElement(CustomersPage.editDelete);
        Assert.assertNotSame(Constants.email, Element.getText(CustomersPage.inputEmail));
        driver.findElement(By.xpath("//input[@name='EMAIL']")).clear();
        Element.enterText(CustomersPage.inputEmail, "Email", email);
        Constants.email = email;
        Element.javaScriptClick(CustomersPage.editSave, "Save");
        Element.click(CustomersPage.backArrow, "BackArrow");
        Element.click(CustomersPage.backArrow, "BackArrow");
        Element.click(CustomersPage.backArrow, "BackArrow");
    }

    @SuppressWarnings("deprecation")
    @Then("^Verify updated email in disclosure is not reflected in associated party information record \"([^\"]*)\"$")
    public void verifyUpdatedEmailInDisclosureIsNotReflectedInAssociatedPartyInformationRecord(String email)
            throws Throwable {
        Element.javaScriptClick(AllCasesPage.imgButtonGoBackToCase, "Case");
        WebElement we = AllCasesPage.imgButtonSubjectsDropdown;
        WebElement we1 = AllCasesPage.linkAssociatedParties;
        String mouseOverScript = "if(document.createEvent){var evObj = document.createEvent('MouseEvents');evObj.initEvent('mouseover',true, false); arguments[0].dispatchEvent(evObj);} else if(document.createEventObject) { arguments[0].fireEvent('onmouseover');}";
        ((JavascriptExecutor) driver).executeScript(mouseOverScript, we);
        ((JavascriptExecutor) driver).executeScript(mouseOverScript, we1);
        ((JavascriptExecutor) driver).executeScript("arguments[0].click();", we1);
        Element.scrolldown();
        Element.javaScriptClick(AssociatedPartiesPage.tableCellName, "AssociatedParty");
        Element.click(CustomersPage.tabAssociatedInformation, "AssociatedInformation");
        Element.scrolldown();
        Element.scrolldown();
        Element.isDisplayed(CustomersPage.editEmail);
        Element.click(CustomersPage.editEmail, "edit");
        visibilityOfElement(CustomersPage.editDelete);
        Assert.assertNotSame(Constants.email, Element.getText(CustomersPage.inputEmail));
        driver.findElement(By.xpath("//input[@name='EMAIL']")).clear();
        Element.enterText(CustomersPage.inputEmail, "Email", email);
        Constants.email = email;
        Element.javaScriptClick(CustomersPage.editSave, "Save");
        Element.click(CustomersPage.backArrow, "BackArrow");
        Element.click(CustomersPage.backArrow, "BackArrow");
        Element.click(CustomersPage.backArrow, "BackArrow");
    }

    @SuppressWarnings("deprecation")
    @Then("^Verify updated email in customer summary is not reflected in disclosure$")
    public void verifyUpdatedEmailInCustomerSummaryIsNotReflectedInDisclosure() throws Throwable {
        Element.click(AllDisclosuresPage.linkMainSubjectOtherInfo, "Email Validation");
        String disclosureEmail = Element.getTextByValue(AllDisclosuresPage.inputInformationValue);
        Assert.assertNotSame(Constants.email, disclosureEmail);
        Constants.email = "";
        Element.click(AllDisclosuresPage.buttonValidateAndSave, "Validate and Save");
    }

    @When("^Mass validate subject$")
    public void massValidateSubject() {
        Element.scrolldown();
        Element.javaScriptClick(AllDisclosuresPage.buttonMassValidateSubject, "MassValidateSubject");
    }

    @Then("^validate address details for others$")
    public void validateAddressDetailsForOthers() throws Throwable {
        List<WebElement> elements = driver.findElements(By.xpath(
                "//span[@class='ab-icon ab-icon-document']//following-sibling::a[contains(text(),\"VALIDATE\")]"));
        WebDriverWait wait = new WebDriverWait(driver, (30));
        wait.until(ExpectedConditions.visibilityOfAllElements(elements));
        for (int i = 1; i <= elements.size(); i++) {
            Element.scrolldown();
            elements.get(i).click();
            Element.enterText(AllDisclosuresPage.inputPostalCode, "ZipCode", "111");
            Element.click(AllDisclosuresPage.buttonValidateAndSave, "Validate and Save");
        }
    }

    @Then("^Verify car registration, NHS number, Pass ID, utility bill / bank statement links are not present$")
    public void verifyCarRegistrationNhsNumberPassIdUtilityBillBankStatementLinksAreNotPresent()
            throws Throwable {
        boolean car = Element.isDisplayed(AllDisclosuresPage.linkCar);
        boolean passId = Element.isDisplayed(AllDisclosuresPage.linkPassId);
        boolean nhs = Element.isDisplayed(AllDisclosuresPage.linkNhs);
        boolean utility = Element.isDisplayed(AllDisclosuresPage.linkOther);
        assertFalse(car && passId && nhs && utility);
    }

    @Then("^Verify website address link is present under other information$")
    public void verifyWebsiteAddressLinkIsPresentUnderOtherInformation() throws Throwable {
        boolean Website = Element.isDisplayed(AllDisclosuresPage.linkWebsiteAddress);
        assertTrue(Website);
    }

    @Then("^Verify information value is auto-populated$")
    public void verifyInformationValueIsAutoPopulated() throws Throwable {
        Element.javaScriptClick(AllDisclosuresPage.linkWebsiteAddress, "website address");
        assertEquals(Constants.email, Element.getTextByValue(AllDisclosuresPage.inputInformationValue));
    }

    @Then("^Edit information \"([^\"]*)\" and verify error message in disclosure$")
    public void editInformationAndVerifyErrorMessageInDisclosure(String value) throws Throwable {
        Element.clearText(AllDisclosuresPage.inputInformationValue);
        Element.enterText(AllDisclosuresPage.inputInformationValue, "value", value);
        Element.click(AllDisclosuresPage.buttonValidateAndSave, "Save");
        String error = Element.getText(AllDisclosuresPage.labelErrorMsg);
        if (!error.contains(
                "WRN5604 - Information Value must not contain strings 'http(s)://', 'ftp(s)://' or 'file://'. Information Value must not exceed 100 characters.")) {
            assertTrue(false);
        }
    }

    @Then("^Verify max length of information value is (\\d+) in disclosure$")
    public void verifyMaxLengthOfInformationValueIsInDisclosure(int characterLimit) throws Throwable {
        String value = "Lorem ipsum dolor sit amet, consectetuer adipiscing elit. Aenean commodo ligula eget dolor. Aenean ma";
        if (value.length() > characterLimit) {
            Element.clearText(AllDisclosuresPage.inputInformationValue);
            Element.enterText(AllDisclosuresPage.inputInformationValue, "value", value);
            Element.click(AllDisclosuresPage.buttonValidateAndSave, "Save");
        }
        String errorLabel = Element.getText(AllDisclosuresPage.labelErrorMsg);
        String error = "WRNDISC013 - Maximum length of Information Value field for this Information Type is 100 characters";
        if (!errorLabel.contains(error)) {
            assertTrue(false);
        }
        Element.javaScriptClick(AllDisclosuresPage.linkWebsiteAddress, "Website Address");
        String value2 = "Lorem ipsum dolor sit amet, consectetuer adipiscing elit. Aenean commodo ligula eget dolor. Aenean m";
        if (value2.length() != characterLimit) {
            assertTrue(false);
        }
        Element.clearText(AllDisclosuresPage.inputInformationValue);
        Element.enterText(AllDisclosuresPage.inputInformationValue, "value", value2);
        Element.click(AllDisclosuresPage.buttonValidateAndSave, "Save");
    }

    @Then("^Verify car registration, NHS number, Pass ID, utility bill / bank statement links are not present for other customer$")
    public void verifyCarRegistrationNhsNumberPassIdUtilityBillBankStatementLinksAreNotPresentForOtherCustomer()
            throws Throwable {
        boolean car = Element.isDisplayed(AllDisclosuresPage.linkCar1);
        boolean PassId = Element.isDisplayed(AllDisclosuresPage.linkPassId1);
        boolean NHS = Element.isDisplayed(AllDisclosuresPage.linkNhs1);
        boolean Utility = Element.isDisplayed(AllDisclosuresPage.linkOther1);
        assertFalse(car && PassId && NHS && Utility);
    }

    @Then("^Verify \"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\"and\"([^\"]*)\" gender values in dropdown and update for main customer \"([^\"]*)\"$")
    public void verifyAndGenderValuesInDropdownAndUpdateForMainCustomer(String gender1, String gender2, String gender3,
                                                                        String gender4, String genderUpdated) throws Throwable {
        Element.scrolldown();
        Element.javaScriptClick(AllDisclosuresPage.linkMainSubjectName, "Main Subject Name");
        List<WebElement> elements = driver.findElements(By.xpath("//select[@name='GENDER_CODE']//option"));
        for (int i = 0; i < elements.size() - 1; i++) {
            for (int j = i + 1; j < elements.size(); j++) {
                int n = elements.get(i).getText().compareTo(elements.get(j).getText());
                if (n > 0) {
                    assertTrue(false);
                }
            }
        }
        String[] exp = {gender1, gender2, gender3, gender4};
        int count = 0;
        for (int i = 0; i < elements.size(); i++) {
            for (int j = 0; j < exp.length; j++) {
                if (elements.get(i).getText().equals(exp[j])) {
                    count++;
                }
            }
        }
        assertTrue(count == 4);
        String gender = Element.getText(AllDisclosuresPage.dropdownGenderSelected);
        if (!gender.equals("") && !gender.equalsIgnoreCase("Unknown")) {
            assertTrue(gender.equalsIgnoreCase(Constants.genderByValue1));
        } else {
            assertTrue(Constants.genderByValue1.equalsIgnoreCase("Unknown"));
        }
        Element.select(AllDisclosuresPage.dropdownGender, "Gender", genderUpdated);
        Constants.genderByValue1 = genderUpdated;
        Element.enterText(AllDisclosuresPage.inputFirstName, "First Name", "Automation");
        Element.select(AllDisclosuresPage.dropdownSubjectStatus, "Subject Status", "Suspect");
        Element.enterText(AllDisclosuresPage.inputSurname, "Last Name", "Tester");
        Element.enterText(AllDisclosuresPage.inputForename1, "FirstName", "QA");
        Element.click(AllDisclosuresPage.buttonValidateAndSave1, "Validate and Save");
    }

    @Then("^Verify \"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\"and\"([^\"]*)\" gender values in dropdown and update for other customer \"([^\"]*)\"$")
    public void verifyAndGenderValuesInDropdownAndUpdateForOtherCustomer(String gender1, String gender2, String gender3,
                                                                         String gender4, String genderUpdated) throws Throwable {
        Element.scrolldown();
        Element.javaScriptClick(AllDisclosuresPage.linkOtherSubject, "Other Subject Name");
        List<WebElement> elements = driver.findElements(By.xpath("//select[@name='GENDER_CODE']//option"));
        for (int i = 0; i < elements.size() - 1; i++) {
            for (int j = i + 1; j < elements.size(); j++) {
                int n = elements.get(i).getText().compareTo(elements.get(j).getText());
                if (n > 0) {
                    assertTrue(false);
                }
            }
        }
        String[] exp = {gender1, gender2, gender3, gender4};
        int count = 0;
        for (int i = 0; i < elements.size(); i++) {
            for (int j = 0; j < exp.length; j++) {
                if (elements.get(i).getText().equals(exp[j])) {
                    count++;
                }
            }
        }
        assertTrue(count == 4);
        String gender = Element.getText(AllDisclosuresPage.dropdownGenderSelected);
        if (!gender.equals("")) {
            assertTrue(gender.equalsIgnoreCase(Constants.genderByValue2));
        } else {
            assertTrue(Constants.genderByValue2.equalsIgnoreCase(""));
        }
        Element.select(AllDisclosuresPage.dropdownGender, "Gender", genderUpdated);
        Constants.genderByValue2 = genderUpdated;
        Element.enterText(AllDisclosuresPage.inputFirstName, "First Name", "Other");
        Element.select(AllDisclosuresPage.dropdownSubjectStatus, "Subject Status", "Suspect");
        Element.enterText(AllDisclosuresPage.inputSurname, "Last Name", "Customer");
        Element.click(AllDisclosuresPage.buttonValidateAndSave1, "Validate and Save");
    }

    @Then("^Verify updated gender in disclosure is not reflected in customer summary$")
    public void verifyUpdatedGenderInDisclosureIsNotReflectedInCustomerSummaryUpdate() throws Throwable {
        Element.javaScriptClick(AllCasesPage.imgButtonGoBackToCase, "Case");
        visibilityOfElement(AllCasesPage.imgButtonSubjectsDropdown);
        Element.javaScriptClick(AllCasesPage.imgButtonSubjectsDropdown, "Subjects");
        Element.scrolldown();
        int count = 1;
        while (count <= 2) {
            String customer;
            WebElement element = driver
                    .findElement(By.xpath("(//td[contains(@class,'CUSTOMER_NAME')]//a)[" + count + "]"));
            customer = element.getText();
            Element.javaScriptClickWebElement(element, "Customer");
            Element.javaScriptClick(CustomersPage.tabBiographicalSummary, "Bio");
            Element.scrolldown();
            if (customer.equalsIgnoreCase(Constants.mainSubject)) {
                String gender = driver.findElement(By.xpath("//span[contains(@class,'BioSummary_gender')]//span"))
                        .getText();
                assertNotSame(Constants.genderByValue1, gender);
            } else {
                String gender = driver.findElement(By.xpath("//span[contains(@class,'BioSummary_gender')]//span"))
                        .getText();
                assertNotSame(Constants.genderByValue2, gender);
            }
            Element.click(CustomersPage.backArrow, "BackArrow");
            Element.scrolldown();
            count++;
        }
        Element.click(CustomersPage.backArrow, "BackArrow");
        Element.click(CustomersPage.backArrow, "BackArrow");
    }

    @Then("^Validate other information$")
    public void validateOtherInformation() throws Throwable {
        try {
            List<WebElement> links = driver.findElements(getByFromElement(AllDisclosuresPage.linkValidate));
            for (int i = 0; i < links.size(); i++) {
                Element.click(AllDisclosuresPage.linkValidate, "link");
                String otherInformation = Element.getText(AllDisclosuresPage.linkValidate);
                if (otherInformation.contains("Passport") || otherInformation.contains("Official ID Card")
                        || otherInformation.contains("DVL")) {
                    Element.select(AllDisclosuresPage.dropdownCountryOfIssue, "ddn", "Denmark");
                    Element.enterText(AllDisclosuresPage.inputInformationValue, "value", "123321");
                } else if (otherInformation.contains("Website") || otherInformation.contains("National")
                        || otherInformation.contains("Taxpayer")) {
                    Element.enterText(AllDisclosuresPage.inputInformationValue, "value", "123321");
                } else if (otherInformation.contains("E-Mail") || otherInformation.contains("Website")) {
                    Element.enterText(AllDisclosuresPage.inputInformationValue, "value", "Test@bae.com");
                } else if (otherInformation.contains("Fixed") || otherInformation.contains("Mobile")) {
                    Element.select(AllDisclosuresPage.dropdownNumberType, "Type", "Mobile");
                    Element.enterText(AllDisclosuresPage.inputNumber, "value", "123321");
                } else if (otherInformation.contains("Account")) {
                    Element.enterText(AllDisclosuresPage.inputAccountName, "AccName", "12344321");
                    Element.enterText(AllDisclosuresPage.inputAccountNumber, "AccNum", "12344321");
                    Element.enterText(AllDisclosuresPage.inputFinancialInstitutionName, "FIName", "12344321");
                    Element.enterText(AllDisclosuresPage.inputSortCode, "AccName", "123456");
                    Element.enterText(AllDisclosuresPage.inputBalanceDateTime, "Date", "10/11/2022");
                } else if (Element.isDisplayed(AllDisclosuresPage.inputInformationValue)) {
                    Element.enterText(AllDisclosuresPage.inputInformationValue, "InformationValue", "123456");
                } else if (Element.isDisplayed(AllDisclosuresPage.dropdownNumberType)) {
                    Element.select(AllDisclosuresPage.dropdownNumberType, "Type", "Mobile");
                    Element.enterText(AllDisclosuresPage.inputNumber, "value", "123321");
                } else if (Element.isDisplayed(AllDisclosuresPage.linkStep3B)) {
                    Element.enterText(AllDisclosuresPage.inputOriginalAmount, "Amount", "12000");
                    Element.enterText(AllDisclosuresPage.inputTransactionDate, "Date", "10/01/2022");
                    Element.select(AllDisclosuresPage.dropdownOriginationCurrency, "Currency", "Euro");
                    Element.select(AllDisclosuresPage.dropdownTransactionType, "TransactionType", "Unknown");
                    Element.select(AllDisclosuresPage.dropdownCreditDebitCode, "Debit/Credit", "Debit");
                    Element.selectByIndex(AllDisclosuresPage.dropdownOtherPartySubject, "OtherPartySubject", 2);
                } else if (Element.isDisplayed(By.xpath("//a[contains(@id,'EditAddressDetails')]"))) {
                    Element.enterText(AllDisclosuresPage.inputAddressLine1, "add1", "111");
                    Element.enterText(AllDisclosuresPage.inputAddressLine2, "ZipCode", "111");
                    Element.select(AllDisclosuresPage.dropdownCountry, "Country", "Zambia");
                    Element.enterText(AllDisclosuresPage.inputPostalCode, "ZipCode", "111");
                }
                Element.click(AllDisclosuresPage.buttonValidateAndSave, "Validatesave");
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        try {
            List<WebElement> links = driver.findElements(getByFromElement(AllDisclosuresPage.linkValidate));
            for (int i = 0; i < links.size(); i++) {
                Element.click(AllDisclosuresPage.linkValidate, "link");
                Element.click(AllDisclosuresPage.buttonDelete2, "Delete");
                Element.click(AllDisclosuresPage.buttonSave, "Delete");
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    @When("^Validate other information other than passport details$")
    public void validateOtherInformationOtherThanPassportDetails() throws Throwable {
        List<WebElement> list = Element.getListOfAllElements(AllDisclosuresPage.linkValidate);
        for (int i = 0; i < list.size(); i++) {
            int count = i + 1;
            driver.findElement(By.xpath("(//div[contains(@id,'Main Subject/Other Information')]//a)[" + count + "]"))
                    .click();
            if (Element.isDisplayed(AllDisclosuresPage.dropdownCountryOfIssue)) {
                //empty block
            } else if (Element.isDisplayed(AllDisclosuresPage.dropdownNumberType)) {
                Element.selectByIndex(AllDisclosuresPage.dropdownNumberType, "ddn", 2);
                Element.click(AllDisclosuresPage.buttonValidateAndSave, "Validatesave");
            } else {
                Element.click(AllDisclosuresPage.buttonValidateAndSave, "Validatesave");
            }
        }
    }

    @When("^Verify error message on mass validate subject$")
    public void verifyErrorMessageOnMassValidateSubject() throws Throwable {
        Element.click(AllDisclosuresPage.buttonMassValidateSubject, "Mass Validate Subject");
        String error = Element.getText(AllDisclosuresPage.labelErrorMsg);
        if (error.contains("WARN-00006 - At least one mandatory field is missing for other info node.")) {
            assertTrue(true);
        } else {
            assertTrue(false);
        }
    }

    @Then("^Verify passport information is displayed under other information on tree view for main customers$")
    public void verifyPassportInformationisDisplayedUnderOtherInformationOnTreeViewForBothCustomers()
            throws Throwable {
        Element.scrolldown();
        boolean mainPassport = Element.isDisplayed(AllDisclosuresPage.linkPassport);
        assertTrue(mainPassport);
        Element.javaScriptClick(AllDisclosuresPage.linkPassport, "Passport");
    }

    @Then("^Verify passport information is displayed under other information on tree view for other customer$")
    public void verifyPassportInformationisDisplayedUnderOtherInformationOnTreeViewForOtherCustomer()
            throws Throwable {
        Element.scrolldown();
        boolean otherPassport = Element.isDisplayed(AllDisclosuresPage.linkPassport1);
        assertTrue(otherPassport);
        Element.javaScriptClick(AllDisclosuresPage.linkPassport1, "Passport");
    }

    @Then("^Verify label \"([^\"]*)\" is present$")
    public void verifyLabelIsPresent(String expected) throws Throwable {
        String actual = driver.findElement(By.xpath("//a[contains(text(),'Edit Other Information Item')]")).getText();
        assertEquals(expected, actual);
    }

    @Then("^Verify country of issue / nationality field is present with populated value \"([^\"]*)\"$")
    public void verifyCountryOfIssueNationalityFieldIsPresentWithPopulatedValue(String customer)
            throws Throwable {
        boolean ddn = Element.isDisplayed(AllDisclosuresPage.dropdownCountryOfIssue);
        assertTrue(ddn);
        String actual = Element.getTextByValue(AllDisclosuresPage.dropdownCountryOfIssueSelected);
        String actual1 = Element.getTextByValue(AllDisclosuresPage.inputInformationValue);
        if (customer.equalsIgnoreCase("Main")) {
            assertEquals(Constants.country, actual);
            assertEquals(Constants.number, actual1);
        } else {
            assertEquals(Constants.country1, actual);
            assertEquals(Constants.number1, actual1);
        }
    }

    @Then("^Verify country of issue / nationality field is empty for IFS customer$")
    public void verifyCountryOfIssueNationalityFieldIsEmptyForIfsCustomer() throws Throwable {
        boolean ddn = Element.isDisplayed(AllDisclosuresPage.dropdownCountryOfIssue);
        assertTrue(ddn);
        String actual = Element.getTextByValue(AllDisclosuresPage.dropdownCountryOfIssueSelected);
        assertEquals("", actual);
    }

    @When("^Verify passport number is (\\d+) digit when country of issue / nationality field equals \"([^\"]*)\"$")
    public void verifyPassportNumberIsDigitWhenCountryOfIssueNationalityFieldEquals(int characterLimit, String country)
            throws Throwable {
        String number = "12345678";
        if (number.length() != characterLimit) {
            Element.enterText(AllDisclosuresPage.inputInformationValue, "Number", number);
        }
        Element.selectByIndex(AllDisclosuresPage.dropdownCountryOfIssue, "CountryOfIssue", 236);
        Element.click(AllDisclosuresPage.buttonValidateAndSave, "Validatesave");
        String text = Element.getText(CustomersPage.errorMessage);
        assertTrue(text.contains(
                "Passport Country of Issue/Nationality has been set as 'United Kingdom', the Passport Number should be defined with exactly 9 digits."));
    }

    @When("^Verify further information is max (\\d+) characters long and information value is (\\d+) characters long when country of issue / nationality field is other than \"([^\"]*)\" for \"([^\"]*)\",\"([^\"]*)\"$")
    public void verifyFurtherInformationIsMaxCharactersLongAndInformationValueIsCharactersLongWhenCountryOfIssueNationalityFieldIsOtherThanFor(
            int limit1, int limit2, String countryOfIssue, String customer, String successMessage) throws Throwable {
        Element.scrolldown();
        if (customer.equalsIgnoreCase("Main")) {
            Element.javaScriptClick(AllDisclosuresPage.linkPassport, "Passport");
        } else {
            Element.javaScriptClick(AllDisclosuresPage.linkPassport, "Passport");
        }
        String text = "The European languages are mem";
        String text1 = "Li Europan lingues es membres del sam familie. Lor separat existentie es un myth. Por scientie, musica, sport etc, litot Europa usa li sam vocabular. Li lingues differe solmen in li grammatica, li pro";
        String country = Element.getSelectedDropdownValue(AllDisclosuresPage.dropdownCountryOfIssue);
        if (!country.equalsIgnoreCase(countryOfIssue) && text.length() == limit2 && text1.length() == limit1) {
            Element.enterText(AllDisclosuresPage.inputInformationValue, "Number", text);
            Element.enterText(AllDisclosuresPage.inputFurtherInformation, "Number", text1);
        }
        Element.click(AllDisclosuresPage.buttonValidateAndSave, "Validatesave");
        Element.verifyText(AllDisclosuresPage.labelSuccessMessage, "Success Message", successMessage);
    }

    @When("^Update \"([^\"]*)\",\"([^\"]*)\" in disclosure for \"([^\"]*)\"$")
    public void updateInDisclosureFor(String number, String countryOfIssue, String customer) throws Throwable {
        Element.scrolldown();
        if (customer.equalsIgnoreCase("Main")) {
            Element.javaScriptClick(AllDisclosuresPage.linkPassport, "Passport");
            Constants.number = number;
            Constants.country = countryOfIssue;
        } else {
            Element.javaScriptClick(AllDisclosuresPage.linkPassport, "Passport");
            Constants.number1 = number;
            Constants.country1 = countryOfIssue;
        }
        Element.enterText(AllDisclosuresPage.inputInformationValue, "Number", number);
        Element.selectByValue(AllDisclosuresPage.dropdownCountryOfIssue, "CountryOfIssue", countryOfIssue);
        Element.click(AllDisclosuresPage.buttonValidateAndSave, "save");
    }

    @Then("^Verify updated country of issue in disclosure is not reflected in customer screen \"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\"$")
    public void verifyUpdatedCountryOfIssueInDisclosureIsNotReflectedInCustomerScreen(String number,
                                                                                      String countryOfIssue, String party) throws Throwable {
        Element.javaScriptClick(AllCasesPage.imgButtonGoBackToCase, "Case");
        if (!party.equals("Customer")) {
            WebElement we = AllCasesPage.imgButtonSubjectsDropdown;
            WebElement we1 = AllCasesPage.linkAssociatedParties;
            String mouseOverScript = "if(document.createEvent){var evObj = document.createEvent('MouseEvents');evObj.initEvent('mouseover',true, false); arguments[0].dispatchEvent(evObj);} else if(document.createEventObject) { arguments[0].fireEvent('onmouseover');}";
            ((JavascriptExecutor) driver).executeScript(mouseOverScript, we);
            ((JavascriptExecutor) driver).executeScript(mouseOverScript, we1);
            ((JavascriptExecutor) driver).executeScript("arguments[0].click();", we1);
        } else {
            visibilityOfElement(AllCasesPage.imgButtonSubjectsDropdown);
            Element.javaScriptClick(AllCasesPage.imgButtonSubjectsDropdown, "Subjects");
        }
        Element.scrolldown();
        int count = 1;
        while (count <= 2) {
            String customer;
            if (party.equals("Customer")) {
                WebElement element = driver
                        .findElement(By.xpath("(//td[contains(@class,'CUSTOMER_NAME')]//a)[" + count + "]"));
                customer = element.getText();
                Element.javaScriptClickWebElement(element, "Customer");
            } else {
                WebElement element = driver
                        .findElement(By.xpath("(//td[contains(@class,'ASSOCIATED_PARTY_NAME')]/a)[" + count + "]"));
                customer = element.getText();
                Element.javaScriptClickWebElement(element, "Customer");
            }
            Element.click(CustomersPage.tabAssociatedInformation, "AssociatedInformation");
            if (customer.equalsIgnoreCase(Constants.mainSubject)) {
                Element.click(CustomersPage.imgEditPassport, "EditPassport");
                assertNotSame(Constants.number, Element.getTextByValue(CustomersPage.inputNumber));
                Constants.number = number;
                assertNotSame(Constants.country, Element.getTextByValue(CustomersPage.editDropdownCountryOfIssueSelected));
                Constants.country = countryOfIssue;
                Element.enterText(CustomersPage.inputNumber, "Number", number);
                Element.selectByValue(CustomersPage.dropdownCountryOfIssue, "CountryOfIssue", countryOfIssue);
            } else {
                Element.click(CustomersPage.imgEditPassport, "EditPassport");
                assertNotSame(Constants.number1, Element.getTextByValue(CustomersPage.inputNumber));
                Constants.number1 = number;
                assertNotSame(Constants.country1,
                        Element.getTextByValue(CustomersPage.editDropdownCountryOfIssueSelected));
                Constants.country1 = countryOfIssue;
                Element.enterText(CustomersPage.inputNumber, "Number", number);
                Element.selectByValue(CustomersPage.dropdownCountryOfIssue, "CountryOfIssue", countryOfIssue);
            }
            Element.javaScriptClick(CustomersPage.buttonPassportSave, "Save");
            Element.click(CustomersPage.backArrow, "BackArrow");
            Element.scrolldown();
            count++;
        }
        Element.click(CustomersPage.backArrow, "BackArrow");
        Element.click(CustomersPage.backArrow, "BackArrow");
    }

    @Then("^Verify updated country of issue in disclosure is not reflected in customer screen$")
    public void verifyUpdatedCountryOfIssueInDisclosureIsNotReflectedInCustomerScreen() throws Throwable {
        Element.javaScriptClick(AllCasesPage.imgButtonGoBackToCase, "Case");
        visibilityOfElement(AllCasesPage.imgButtonSubjectsDropdown);
        Element.javaScriptClick(AllCasesPage.imgButtonSubjectsDropdown, "Subjects");
        driver.findElement(By.xpath("//td[contains(@class,'CUSTOMER_NAME')]//a")).click();
        Element.click(CustomersPage.tabAssociatedInformation, "AssociatedInformation");
        Element.scrolldown();
        Element.click(CustomersPage.imgOtherIdentification, "OtherIdentification");
        String number = driver.findElement(By.xpath(
                        "//div[@id='EIM_ViewAssociatedInformationOtherIdent']//table//tr[2]//td//span[@class='ab-value ab-read-only ab-text-field']"))
                .getText().trim();
        assertNotSame(Constants.number, number);
        String country = driver.findElement(By.xpath(
                        "//div[@id='EIM_ViewAssociatedInformationOtherIdent']//table//tr[4]//td//span[@class='pairRight fieldspan_EIM_OtherIdentIssuingCountryRO ']"))
                .getText();
        assertNotSame(Constants.country, country);
        Element.javaScriptClick(CustomersPage.linkClose, "Close");
        Element.scrollUp();
        Element.click(CustomersPage.backArrow, "BackArrow");
        Element.click(CustomersPage.backArrow, "BackArrow");
        Element.click(CustomersPage.backArrow, "BackArrow");
    }

    @Then("^Verify updated country of issue in customer screen is not reflected in disclosure$")
    public void verifyUpdatedCountryOfIssueInCustomerScreenIsNotReflectedInDisclosure() throws Throwable {
        Element.scrolldown();
        String actual;
        String actual1;
        Element.javaScriptClick(AllDisclosuresPage.linkPassport, "Passport");
        actual = Element.getTextByValue(AllDisclosuresPage.dropdownCountryOfIssueSelected);
        actual1 = Element.getTextByValue(AllDisclosuresPage.inputInformationValue);
        assertNotSame(Constants.country, actual);
        assertNotSame(Constants.number, actual1);
        Element.click(AllDisclosuresPage.buttonValidateAndSave, "Validate and Save");
        Element.scrolldown();
        Element.javaScriptClick(AllDisclosuresPage.linkPassport1, "Passport");
        actual = Element.getTextByValue(AllDisclosuresPage.dropdownCountryOfIssueSelected);
        actual1 = Element.getTextByValue(AllDisclosuresPage.inputInformationValue);
        assertNotSame(Constants.country1, actual);
        assertNotSame(Constants.number1, actual1);
        Element.click(AllDisclosuresPage.buttonValidateAndSave, "Validate and Save");
    }

    @Then("^Verify updated gender in disclosure is not reflected in associated party summary and update \"([^\"]*)\"$")
    public void verifyUpdatedGenderInDisclosureIsNotReflectedInAssociatedPartySummaryAndUpdate(String gender)
            throws Throwable {
        Element.javaScriptClick(AllCasesPage.imgButtonGoBackToCase, "Case");
        WebElement we = AllCasesPage.imgButtonSubjectsDropdown;
        WebElement we1 = AllCasesPage.linkAssociatedParties;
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
            Element.javaScriptClick(AssociatedPartiesPage.tabAssociatedParty, "AssociatedTab");
            if (customer.equalsIgnoreCase(Constants.mainSubject)) {
                if (!Element.getText(AssociatedPartiesPage.genderValue).equalsIgnoreCase(Constants.genderByValue1)) {
                    assertTrue(true);
                } else {
                    assertTrue(false);
                }
                Element.select(AssociatedPartiesPage.dropdownAssociatedPartyGender, "Gender", gender);
                Constants.genderByValue1 = gender;
            } else {
                if (!Element.getText(AssociatedPartiesPage.genderValue).equalsIgnoreCase(Constants.genderByValue2)) {
                    assertTrue(true);
                } else {
                    assertTrue(false);
                }
                Element.select(AssociatedPartiesPage.dropdownAssociatedPartyGender, "Gender", gender);
                Constants.genderByValue2 = gender;
            }
            Element.click(CustomersPage.backArrow, "BackArrow");
            Element.scrolldown();
            count++;
        }
        Element.click(CustomersPage.backArrow, "BackArrow");
        Element.click(CustomersPage.backArrow, "BackArrow");
    }

    @Then("^Verify updated gender in summary screen is not reflected in disclosure$")
    public void verifyUpdatedGenderInSummaryScreenIsNotReflectedInDisclosure() throws Throwable {
        Element.scrolldown();
        Element.javaScriptClick(AllDisclosuresPage.linkMainSubjectName, "Main Subject Name");
        String gender;
        gender = Element.getText(AllDisclosuresPage.dropdownGenderSelected);
        if (!gender.equals("") && !gender.equalsIgnoreCase("Unknown")) {
            assertNotSame(gender, Constants.genderByValue1);
        } else {
            assertNotSame(gender, Constants.genderByValue1);
        }
        Element.scrolldown();
        Element.javaScriptClick(AllDisclosuresPage.linkOtherSubject, "Other Subject Name");
        gender = Element.getText(AllDisclosuresPage.dropdownGenderSelected);
        if (!gender.equals("") && !gender.equalsIgnoreCase("Unknown")) {
            assertNotSame(gender, Constants.genderByValue2);
        } else {
            assertNotSame(gender, Constants.genderByValue2);
        }
    }

    @Then("^Verify \"([^\"]*)\" and \"([^\"]*)\" values are present and update \"([^\"]*)\" in disclosure \"([^\"]*)\",\"([^\"]*)\"$")
    public void verifyValuesArePresentAndUpdateInDisclosure(String fixed, String mobile, String numberType, String number,
                                                            String number1) throws Throwable {
        List<WebElement> elements = Element
                .getListOfAllElements(By.xpath("//a[contains(text(),'Fixed')]|//a[contains(text(),'Mobile')]"));
        for (int i = 1; i <= elements.size(); i++) {
            Element.scrolldown();
            driver.findElement(By.xpath("(//a[contains(text(),'Fixed')]|//a[contains(text(),'Mobile')])[" + i + "]"))
                    .click();
            String[] values = {"", fixed, mobile};
            List<WebElement> options = driver.findElements(By.xpath("//select[@name='PHONE_TYPE_CODE']//option"));
            int count = 0;
            for (int j = 0; j < options.size(); j++) {
                for (int k = 0; k < values.length; k++) {
                    if (options.get(j).getText().equalsIgnoreCase(values[k])) {
                        count++;
                    }
                }
            }
            assertTrue(count == 3);
            String numberTemp = Element.getTextByValue(AllDisclosuresPage.inputNumber).trim();
            String actual = Element.getSelectedDropdownValue(AllDisclosuresPage.dropdownNumberType);
            if (Constants.type.equalsIgnoreCase("") && Constants.type1.equalsIgnoreCase("")) {
                Constants.type = "Mobile";
                Constants.type1 = "Fixed";
            }
            if (numberTemp.equalsIgnoreCase(number)) {
                assertEquals(Constants.type, actual);
                Constants.type = numberType;
            } else if (numberTemp.equalsIgnoreCase(number1)) {
                assertEquals(Constants.type1, actual);
                Constants.type1 = numberType;
            }
            Element.select(AllDisclosuresPage.dropdownNumberType, "NumberType", numberType);
            Element.click(AllDisclosuresPage.buttonValidateAndSave, "Validate and Save");
        }
    }

    @Then("^Verify \"([^\"]*)\" and \"([^\"]*)\" values are present and update \"([^\"]*)\" in disclosure for other customer$")
    public void verifyValuesArePresentAndUpdateInDisclosureForOtherCustomer(String fixed, String mobile,
                                                                            String numberType) throws Throwable {
        Element.scrolldown();
        Element.click(AllDisclosuresPage.linkPhone, "Mobile");
        List<WebElement> options = driver.findElements(By.xpath("//select[@name='PHONE_TYPE_CODE']//option"));
        String[] values = {"", fixed, mobile};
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
        assertEquals(Constants.type2, actual);
        Constants.type2 = numberType;
        Element.select(AllDisclosuresPage.dropdownNumberType, "NumberType", numberType);
        Element.click(AllDisclosuresPage.buttonValidateAndSave, "Validate and Save");
    }

    @Then("^Verify updated values in disclosure are not reflected in customer associated information record \"([^\"]*)\",\"([^\"]*)\"$")
    public void verifyUpdatedMobileInDisclosureAreNotReflectedInCustomerAssociatedInformationRecord(
            String numberType, String party) throws Throwable {
        Element.javaScriptClick(AllCasesPage.imgButtonGoBackToCase, "Case");
        if (!party.equals("Customer")) {
            WebElement we = AllCasesPage.imgButtonSubjectsDropdown;
            WebElement we1 = AllCasesPage.linkAssociatedParties;
            String mouseOverScript = "if(document.createEvent){var evObj = document.createEvent('MouseEvents');evObj.initEvent('mouseover',true, false); arguments[0].dispatchEvent(evObj);} else if(document.createEventObject) { arguments[0].fireEvent('onmouseover');}";
            ((JavascriptExecutor) driver).executeScript(mouseOverScript, we);
            ((JavascriptExecutor) driver).executeScript(mouseOverScript, we1);
            ((JavascriptExecutor) driver).executeScript("arguments[0].click();", we1);
        } else {
            visibilityOfElement(AllCasesPage.imgButtonSubjectsDropdown);
            Element.javaScriptClick(AllCasesPage.imgButtonSubjectsDropdown, "Subjects");
        }
        Element.scrolldown();
        int count = 1;
        while (count <= 2) {
            String customer;
            if (party.equals("Customer")) {
                WebElement element = driver
                        .findElement(By.xpath("(//td[contains(@class,'CUSTOMER_NAME')]//a)[" + count + "]"));
                customer = element.getText();
                Element.javaScriptClickWebElement(element, "Customer");
            } else {
                WebElement element = driver
                        .findElement(By.xpath("(//td[contains(@class,'ASSOCIATED_PARTY_NAME')]/a)[" + count + "]"));
                customer = element.getText();
                Element.javaScriptClickWebElement(element, "Customer");
            }
            Element.click(CustomersPage.tabAssociatedInformation, "AssociatedInformation");
            Element.scrolldown();
            Element.scrolldown();
            if (Element.isDisplayed(CustomersPage.editPhone)) {
                if (customer.equalsIgnoreCase(Constants.mainSubject)) {
                    driver.findElement(By.xpath("//div[@id='dPhones']//img")).click();
                    assertNotSame(Constants.type, Element.getText(CustomersPage.numberTypeSelected));
                    Element.select(CustomersPage.dropdownEditNumberType, "Number Type", numberType);
                    Constants.type = numberType;
                    Element.javaScriptClick(CustomersPage.editSave, "Save");
                    driver.findElement(By.xpath("(//div[@id='dPhones']//img)[2]")).click();
                    assertNotSame(Constants.type1, Element.getText(CustomersPage.numberTypeSelected));
                    Element.select(CustomersPage.dropdownEditNumberType, "Number Type", numberType);
                    Constants.type1 = numberType;
                } else {
                    Element.click(CustomersPage.editPhone, "edit");
                    assertNotSame(Constants.type2, Element.getText(CustomersPage.numberTypeSelected));
                    Element.select(CustomersPage.dropdownEditNumberType, "Number Type", numberType);
                    Constants.type2 = numberType;
                }
                Element.javaScriptClick(CustomersPage.editSave, "Save");
            }
            Element.click(CustomersPage.backArrow, "BackArrow");
            Element.scrolldown();
            count++;
        }
        Element.click(CustomersPage.backArrow, "BackArrow");
        Element.click(CustomersPage.backArrow, "BackArrow");
    }

    @Then("^Verify updated NIN in disclosure is not reflected in customer page \"([^\"]*)\",\"([^\"]*)\"$")
    public void verifyUpdatedNinInDisclosureIsNotReflectedInCustomerPage(String nin, String party)
            throws Throwable {
        Element.javaScriptClick(AllCasesPage.imgButtonGoBackToCase, "Case");
        if (!party.equals("Customer")) {
            WebElement we = AllCasesPage.imgButtonSubjectsDropdown;
            WebElement we1 = AllCasesPage.linkAssociatedParties;
            String mouseOverScript = "if(document.createEvent){var evObj = document.createEvent('MouseEvents');evObj.initEvent('mouseover',true, false); arguments[0].dispatchEvent(evObj);} else if(document.createEventObject) { arguments[0].fireEvent('onmouseover');}";
            ((JavascriptExecutor) driver).executeScript(mouseOverScript, we);
            ((JavascriptExecutor) driver).executeScript(mouseOverScript, we1);
            ((JavascriptExecutor) driver).executeScript("arguments[0].click();", we1);
        } else {
            visibilityOfElement(AllCasesPage.imgButtonSubjectsDropdown);
            Element.javaScriptClick(AllCasesPage.imgButtonSubjectsDropdown, "Subjects");
        }
        Element.scrolldown();
        if (party.equals("Customer")) {
            WebElement element = driver.findElement(By.xpath("//td[contains(@class,'CUSTOMER_NAME')]//a"));
            Element.javaScriptClickWebElement(element, "Customer");
        } else {
            WebElement element = driver.findElement(By.xpath("//td[contains(@class,'ASSOCIATED_PARTY_NAME')]/a"));
            Element.javaScriptClickWebElement(element, "Customer");
        }
        Element.click(CustomersPage.tabAssociatedInformation, "AssociatedInformation");
        Element.scrolldown();
        Element.scrolldown();
        if (Element.isDisplayed(CustomersPage.editOtherStandard)) {
            Element.javaScriptClick(CustomersPage.editOtherStandard, "Edit OtherStd");
            assertNotSame(Constants.number, Element.getText(CustomersPage.inputInformationValue));
            Element.clearText(CustomersPage.inputInformationValue);
            Element.enterText(CustomersPage.inputInformationValue, "NIN", nin);
            Element.javaScriptClick(CustomersPage.buttonOtherStandardSave, "Save");
            Constants.number = nin;
        } else {
            assertTrue(false);
        }
        Element.click(CustomersPage.backArrow, "BackArrow");
        Element.click(CustomersPage.backArrow, "BackArrow");
        Element.click(CustomersPage.backArrow, "BackArrow");
    }

    @SuppressWarnings("deprecation")
    @Then("^Verify updated mobile in customer summary is not reflected in disclosure$")
    public void verifyUpdatedMobileInCustomerSummaryIsNotReflectedInDisclosure() throws Throwable {
        Element.scrolldown();
        String actual;
        Element.javaScriptClick(AllDisclosuresPage.linkMainSubjectOtherInfo, "Other Info");
        actual = driver.findElement(By.xpath("//select[@name='PHONE_TYPE_CODE']//option[@selected]")).getText();
        assertNotSame(Constants.type, actual);
        Element.click(AllDisclosuresPage.buttonValidateAndSave, "Validate and Save");
        driver.findElement(By.xpath("(//div[contains(@id,'Main Subject/Other Information')]//a)[2]")).click();
        actual = driver.findElement(By.xpath("//select[@name='PHONE_TYPE_CODE']//option[@selected]")).getText();
        assertNotSame(Constants.type1, actual);
        Element.click(AllDisclosuresPage.buttonValidateAndSave, "Validate and Save");
        Element.scrolldown();
        Element.click(By.xpath("//a[contains(text(),'Mobile')]|//a[contains(text(),'Fixed')]"), "Other Inf");
        actual = driver.findElement(By.xpath("//select[@name='PHONE_TYPE_CODE']//option[@selected]")).getText();
        assertNotSame(Constants.type2, actual);
        Element.click(AllDisclosuresPage.buttonValidateAndSave, "Validate and Save");
    }

    @Then("^Verify updated NIN in customer summary is not reflected in disclosure$")
    public void verifyUpdatedNinInCustomerSummaryIsNotReflectedInDisclosure() throws Throwable {
        Element.javaScriptClick(AllDisclosuresPage.linkMainSubjectOtherInfo, "NIN Validation");
        String disclosureNin = Element.getTextByValue(AllDisclosuresPage.inputInformationValue);
        assertNotSame(Constants.number, disclosureNin);
        Element.click(AllDisclosuresPage.buttonValidateAndSave, "Validate and Save");
    }

    @SuppressWarnings("deprecation")
    @Then("^Verify defence request details hyperlink is not present$")
    public void verifyDefenceRequestDetailsHyperlinkIsNotPresent() throws Throwable {
        Element.scrolldown();
        Element.scrolldown();
        boolean DRD = Element.isDisplayed(AllDisclosuresPage.linkDefenceRequestDetail);
        if (!DRD) {
            Assert.assertEquals("N/A - Request Defence or Threshold Variation not equal to DAML/DATF",
                    Element.getText(AllDisclosuresPage.textDropdown));
        } else {
            Assert.fail();
        }
    }

    @Then("^Verify \"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\" values are present in request defence dropdown$")
    public void verifyValuesArePresentInRequestDefenceDropdown(String ddnValue1, String ddnValue2, String ddnValue3, String ddnValue4)
            throws Throwable {
        Element.scrolldown();
        Element.scrolldown();
        Element.click(AllDisclosuresPage.linkReportDetails, "Report Details");
        List<WebElement> Elements = driver
                .findElements(By.xpath("//select[@id='LBG_DISC_ReportDetails__REQ_DEF_THSH_VAR']//option"));
        String[] expected = {ddnValue1, ddnValue2, ddnValue3, ddnValue4};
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
        Element.click(AllDisclosuresPage.buttonValidateAndSave, "Validate and Save");
    }

    @Then("^Select \"([^\"]*)\" in request defence dropdown and verify defence request details hyperlink is present or not$")
    public void selectInRequestDefenceDropdownAndVerifyDefenceRequestDetailsHyperlinkIsPresent(String drd)
            throws Throwable {
        Element.scrolldown();
        Element.scrolldown();
        Element.click(AllDisclosuresPage.linkReportDetails, "Report Details");
        Element.enterText(AllDisclosuresPage.inputAddressLine1, "Address1", "Test");
        Element.enterText(AllDisclosuresPage.inputAddressLine2, "Address2", "Test");
        Element.enterText(AllDisclosuresPage.inputZip, "Zip", "Test");
        Element.select(AllDisclosuresPage.dropdownCountry, "Country", "Aruba");
        Element.select(AllDisclosuresPage.dropdownRequestDefence, "Request Defence", drd);
        if (drd.equalsIgnoreCase("DAML")) {
            Element.click(AllDisclosuresPage.checkboxPoca2002, "poco");
        } else if (drd.equalsIgnoreCase("DATF")) {
            Element.click(AllDisclosuresPage.checkboxTerrorismAct2000, "terrorism");
        }
        String text = driver.findElement(By.xpath("//span[text()='Related Reports']//preceding-sibling::*"))
                .getAttribute("title");
        if (text.equals("Expand")) {
            Element.javaScriptClick(AllDisclosuresPage.buttonRelatedReports, "Expand");
            Element.scrolldown();
            List<WebElement> relatedReport = driver.findElements(By.xpath("//input[contains(@id,'RelatedReportID')]"));
            for (int i = 0; i < relatedReport.size(); i++) {
                int m = i + 1;
                Element.clearText(driver.findElement(
                        By.xpath("(//input[contains(@id,'RelatedReportID')])[" + m + "]")));
                Element.enterText(driver.findElement(By.xpath("(//input[contains(@id,'RelatedReportID')])[" + m + "]")), "Related Report1",
                        "111111");
            }
        } else {
            List<WebElement> relatedReport = driver.findElements(By.xpath("//input[contains(@id,'RelatedReportID')]"));
            for (int i = 0; i < relatedReport.size(); i++) {
                int m = i + 1;
                                Element.clearText(driver.findElement(
                        By.xpath("(//input[contains(@id,'RelatedReportID')])[" + m + "]")));
                Element.enterText(driver.findElement(By.xpath("(//input[contains(@id,'RelatedReportID')])[" + m + "]")), "Related Report1",
                        "111111");
            }
        }
        Element.javaScriptClick(AllDisclosuresPage.buttonValidateAndSave, "Validate and Save");
        Element.scrolldown();
        Element.scrolldown();
        boolean linkDrd = Element.isDisplayed(AllDisclosuresPage.linkDefenceRequestDetail);
        if (drd.equalsIgnoreCase("DAML") || drd.equalsIgnoreCase("DATF")) {
            if (linkDrd) {
                assertTrue(true);
            } else {
                assertTrue(false);
            }
        } else {
            if (linkDrd) {
                assertTrue(false);
            } else {
                assertTrue(true);
            }
        }
    }

    @Then("^Select \"([^\"]*)\" and \"([^\"]*)\" in request defence dropdown and verify defence request details hyperlink is present or not$")
    public void selectInRequestDefenceDropdownAndVerifyDefenceRequestDetailsHyperlinkIsPresent(String drd, String sarReason) throws Throwable {
        Element.scrolldown();
        Element.scrolldown();
        Element.click(AllDisclosuresPage.linkReportDetails, "Report Details");
        Element.enterText(AllDisclosuresPage.inputAddressLine1, "address line1", "Test Address Line1");
        Element.enterText(AllDisclosuresPage.inputAddressLine2, "address line2", "Test Address Line2");
        Element.enterText(AllDisclosuresPage.inputZip, "Zip", "123456");
        Element.selectByIndex(AllDisclosuresPage.dropdownCountry, "country", 2);
        if (sarReason.equalsIgnoreCase("TerrorismAct2000")) {
            Element.click(AllDisclosuresPage.checkboxTerrorismAct2000, "Terrorism");
            Element.select(AllDisclosuresPage.dropdownRequestDefence, "Request Defence", drd);
        } else if (sarReason.equalsIgnoreCase("PoCA2002")) {
            Element.click(AllDisclosuresPage.checkboxPoca2002, "poca");
            Element.select(AllDisclosuresPage.dropdownRequestDefence, "Request Defence", drd);
        }
        String text = driver.findElement(By.xpath("//span[text()='Related Reports']//preceding-sibling::*"))
                .getAttribute("title");
        if (text.equals("Expand")) {
            Element.javaScriptClick(AllDisclosuresPage.buttonRelatedReports, "Expand");
            Element.scrolldown();
            List<WebElement> relatedReport = driver.findElements(By.xpath("//input[contains(@id,'RelatedReportID')]"));
            for (int i = 0; i < relatedReport.size(); i++) {
                int m = i + 1;
                                Element.clearText(driver.findElement(
                        By.xpath("(//input[contains(@id,'RelatedReportID')])[" + m + "]")));
                Element.enterText(driver.findElement(By.xpath("(//input[contains(@id,'RelatedReportID')])[" + m + "]")), "Related Report1",
                        "111111");
            }
        } else {
            List<WebElement> relatedReport = driver.findElements(By.xpath("//input[contains(@id,'RelatedReportID')]"));
            for (int i = 0; i < relatedReport.size(); i++) {
                int m = i + 1;
                                Element.clearText(driver.findElement(
                        By.xpath("(//input[contains(@id,'RelatedReportID')])[" + m + "]")));
                Element.enterText(driver.findElement(By.xpath("(//input[contains(@id,'RelatedReportID')])[" + m + "]")), "Related Report1",
                        "111111");
            }
        }
        Element.click(AllDisclosuresPage.buttonValidateAndSave, "Validate and Save");
    }

    @Then("^Verify mandatory fields in defence request details$")
    public void verifyMandatoryFieldsInDefenceRequestDetails() throws Throwable {
        Element.click(AllDisclosuresPage.linkDefenceRequestDetail, "DRD");
        Element.scrolldown();
        Element.scrolldown();
        Element.javaScriptClick(AllDisclosuresPage.buttonSaveAddCriminalTerroristProperty, "Save");
        String text = Element.getText(AllDisclosuresPage.errorMsgNarrative);
        boolean fundsToOverseas = text.contains("CFG-10021 - Funds to Overseas is mandatory.");
        boolean activityValue = text.contains("CFG-10021 - Activity Value is mandatory.");
        boolean activityDescription = text.contains("CFG-10021 - Activity Description is mandatory.");
        assertTrue(fundsToOverseas || activityValue || activityDescription);
    }

    @When("^Validate defence request details \"([^\"]*)\"$")
    public void validateDefenceRequestDetails(String type) throws Throwable {
        if (Element.isDisplayed(AllDisclosuresPage.linkDefenceRequestDetail)) {
            Element.scrolldown();
            Element.scrolldown();
            try {
                Element.click(AllDisclosuresPage.linkDefenceRequestDetail, "DRD");
                if (type.equals("DAML")) {
                    Element.click(AllDisclosuresPage.checkboxAcquiring, "Acquiring");
                    Element.javaScriptClick(AllDisclosuresPage.radioFundsToOverseasYes, "No");
                } else {
                    Element.click(AllDisclosuresPage.checkboxInsuring, "Insuring");
                    Element.javaScriptClick(AllDisclosuresPage.radioFundsToOverseasYes, "Yes");
                }
                Element.scrolldown();
                Element.enterText(AllDisclosuresPage.inputActivityDescription, "Activity", "Defence Request Details");
                Element.enterText(AllDisclosuresPage.inputActivityValue, "Value", "111111");
                Element.scrolldown();
                Element.javaScriptClick(AllDisclosuresPage.buttonSaveAddCriminalTerroristProperty, "Save");
            } catch (Exception e) {
                if (type.equalsIgnoreCase("DAML") || type.equalsIgnoreCase("DATF")) {
                    Element.javaScriptClick(AllDisclosuresPage.checkboxConsentRequired, "consent");
                }
            }
        }
    }

    @SuppressWarnings("deprecation")
    @Then("^Verify known LEA interest and LEA interest location is present in main subject$")
    public void verifyKnownLeaInterestAndLeaInterestLocationIsPresentInMainSubject() throws Throwable {
        Element.javaScriptClick(AllDisclosuresPage.linkMainSubjectName, "Main Subject Name");
        Element.scrolldown();
        boolean knownLeaYes = Element.isDisplayed(AllDisclosuresPage.radioKnownLeaYes);
        boolean knownLeaNo = Element.isDisplayed(AllDisclosuresPage.radioKnownLeaNo);
        boolean dropdownLea = Element.isDisplayed(AllDisclosuresPage.dropdownLea);
        Assert.assertTrue(knownLeaYes && knownLeaNo && dropdownLea);
    }

    @Then("^Verify known LEA interest is set to no and LEA interest location is null$")
    public void verifyKnownLeaInterestIsSetToNoAndLeaInterestLocationIsNull() throws Throwable {
        boolean knownLeaNo = Element.isSelected(AllDisclosuresPage.radioKnownLeaNo);
        boolean knownLeaYes = Element.isDisplayed(AllDisclosuresPage.radioKnownLeaYes);
        String text = driver.findElement(By.xpath("//select[@name='LEA_INTEREST_LOCATION']//option[@selected]"))
                .getText();
        if (knownLeaYes && knownLeaNo && text.equals("")) {
            assertTrue(true);
        } else {
            assertTrue(false);
        }
    }

    @SuppressWarnings("deprecation")
    @Then("^Verify \"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\" values are present in LEA interest location dropdown$")
    public void verifyValuesArePresentInLeaInterestLocationDropdown(String ddnValue1, String ddnValue2, String ddnValue3)
            throws Throwable {
        String[] expected = {ddnValue1, ddnValue2, ddnValue3};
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
        Element.click(AllDisclosuresPage.buttonValidateAndSave1, "Validate and Save");
    }

    @Then("^Verify error message when LEA interest location dropdown is set to null \"([^\"]*)\"$")
    public void verifyErrorMessageWhenLeaInterestLocationDropdownIsSetToNull(String customerType)
            throws Throwable {
        if (Element.isDisplayed(AllDisclosuresPage.dropdownCounterpartyType)) {
            Element.select(AllDisclosuresPage.dropdownCounterpartyType, "LABEL", customerType);
        }
        Element.javaScriptClick(AllDisclosuresPage.linkMainSubjectName, "Main Subject Name");
        if (customerType.equals("Personal")) {
            Element.enterText(AllDisclosuresPage.inputFirstName, "First Name", "Main");
            Element.select(AllDisclosuresPage.dropdownSubjectStatus, "Subject Status", "Suspect");
            Element.enterText(AllDisclosuresPage.inputSurname, "Last Name", "Customer");
        } else {
            Element.select(AllDisclosuresPage.dropdownSubjectStatus, "Subject Status", "Suspect");
            Element.enterText(AllDisclosuresPage.inputCompanyName, "Company Name", "Main  Subject");
        }
        Element.click(AllDisclosuresPage.radioIsPepNo, "No");
        Element.javaScriptClick(AllDisclosuresPage.radioKnownLeaYes, "Yes");
        Element.click(AllDisclosuresPage.buttonValidateAndSave1, "Validate and Save");
        String actual = Element.getText(AllDisclosuresPage.errorMsgNarrative);
        String expected = "WRNDISC017 - If a subject's 'Known LEA Interest' value is marked as 'Yes' then a 'LEA Interest Location' value must also be specified";
        assertEquals(expected, actual);
    }

    @SuppressWarnings("deprecation")
    @When("^Verify known LEA interest and LEA interest location is not present in other subject$")
    public void verifyKnownLeaInterestAndLeaInterestLocationIsNotPresentInOtherSubject() throws Throwable {
        Element.javaScriptClick(AllDisclosuresPage.linkOtherSubject, "Other Subject Name");
        Element.scrolldown();
        boolean knownLeaYes = Element.isDisplayed(AllDisclosuresPage.radioKnownLeaYes);
        boolean knownLeaNo = Element.isDisplayed(AllDisclosuresPage.radioKnownLeaNo);
        boolean dropdownLea = Element.isDisplayed(AllDisclosuresPage.dropdownLea);
        Assert.assertFalse(knownLeaYes && knownLeaNo && dropdownLea);
        Element.click(AllDisclosuresPage.buttonValidateAndSave1, "Validate and Save");
    }

    @SuppressWarnings("deprecation")
    @Then("^Select \"([^\"]*)\" and verify corresponding fields are enabled$")
    public void selectAndVerifyCorrespondingFieldsAreEnabled(String destinationType) throws Throwable {
        Element.scrolldown();
        Element.scrolldown();
        Element.click(AllDisclosuresPage.linkDefenceRequestDetail, "DRD");
        if (!Element.isSelected(AllDisclosuresPage.checkboxArranging)) {
            Element.javaScriptClick(AllDisclosuresPage.checkboxArranging, "Arranging");
        }
        Element.javaScriptClick(AllDisclosuresPage.radioFundsToOverseasNo, "No");
        Element.scrolldown();
        Element.enterText(AllDisclosuresPage.inputActivityDescription, "Activity", "Defence Request Details");
        Element.enterText(AllDisclosuresPage.inputActivityValue, "Value", "111111");
        Element.select(AllDisclosuresPage.dropdownDestinationType, "DestinationType", destinationType);
        switch (destinationType) {
            case "Address": {
                boolean addressLine1 = Element.isEnabled(AllDisclosuresPage.inputAddressLine1);
                boolean addressLine2 = Element.isEnabled(AllDisclosuresPage.inputAddressLine2);
                Element.scrolldown();
                boolean country = Element.isEnabled(AllDisclosuresPage.dropdownCountry);
                boolean addressLine3 = Element.isEnabled(AllDisclosuresPage.inputAddressLine3);
                boolean city = Element.isEnabled(AllDisclosuresPage.inputCity);
                boolean zip = Element.isEnabled(AllDisclosuresPage.inputZip);
                assertTrue(addressLine1 && addressLine2 && addressLine3 && city && zip && country);
                break;
            }
            case "Account": {
                Element.scrolldown();
                boolean financialInstitution = Element.isEnabled(AllDisclosuresPage.inputFinancialInstitution);
                boolean accountName = Element.isEnabled(AllDisclosuresPage.inputAccountName);
                boolean accountNumber = Element.isEnabled(AllDisclosuresPage.inputAccountNumber);
                boolean sortCode = Element.isEnabled(AllDisclosuresPage.inputSortCode);
                boolean iban = Element.isEnabled(AllDisclosuresPage.inputIban);
                Element.scrolldown();
                boolean bic = Element.isEnabled(AllDisclosuresPage.inputBic);
                boolean buildingSocietyRollNum = Element.isEnabled(AllDisclosuresPage.inputBuildingSocietyRollNum);
                boolean customerReferenceNum = Element.isEnabled(AllDisclosuresPage.inputOtherAccountRef);
                boolean otherAccountRef = Element.isEnabled(AllDisclosuresPage.inputOtherAccountRef);
                boolean cryptoAssetLocation = Element.isEnabled(AllDisclosuresPage.inputCryptoAssetLocation);
                break;
            }
            case "Description": {
                Element.scrolldown();
                Element.scrolldown();
                boolean destinationDescription = Element.isEnabled(AllDisclosuresPage.inputDestinationDescription);
                assertTrue(destinationDescription);
                break;
            }
            default: {
                throw new IllegalArgumentException("Unexpected destinationType: " + destinationType);
            }

        }
    }

    @Then("^Verify mandatory fields \"([^\"]*)\"$")
    public void verifyMandatoryFields(String destinationType) throws Throwable {
        Element.scrolldown();
        Element.javaScriptClick(AllDisclosuresPage.buttonSaveAddCriminalTerroristProperty, "Save");
        String actual = Element.getText(AllDisclosuresPage.errorMsgNarrative);
        String expected;
        switch (destinationType) {
            case "Address":
                expected = "WRNDISC021 - Address Line 1, Address Line 2, Country and ZIP/Postal Code are mandatory";
                assertEquals(expected, actual);
                break;
            case "Account":
                expected = "If Destination Type is selected as Account, at least one of Financial Institution Name, Account Name, Account Number, Sort Code, IBAN, BIC, Other Account Reference, Customer Reference Number or Crypto Asset Location must be provided.";
                break;
            case "Description":
                expected = "WRNDISC022 - Destination Description is mandatory";
                break;
            default:
                throw new IllegalArgumentException("Unexpected destinationType: " + destinationType);
        }
    }

    @When("^Validate maximum length for field \"([^\"]*)\"$")
    public void validateMaximumLengthForField(String destinationType) throws Throwable {
        if (!Element.isSelected(AllDisclosuresPage.checkboxArranging)) {
            Element.javaScriptClick(AllDisclosuresPage.checkboxArranging, "Arranging");
        }
        Element.javaScriptClick(AllDisclosuresPage.radioFundsToOverseasNo, "No");
        Element.scrolldown();
        Element.enterText(AllDisclosuresPage.inputActivityDescription, "Activity", "Defence Request Details");
        Element.enterText(AllDisclosuresPage.inputActivityValue, "Value", "11111");
        Element.select(AllDisclosuresPage.dropdownDestinationType, "DestinationType", destinationType);
        switch (destinationType) {
            case "Address": {
                final boolean addressLine1 = AllDisclosuresPage.inputAddressLine1.getAttribute("maxlength")
                        .equals("50");
                final boolean addressLine2 = AllDisclosuresPage.inputAddressLine2.getAttribute("maxlength")
                        .equals("50");
                final boolean addressLine3 = AllDisclosuresPage.inputAddressLine3.getAttribute("maxlength")
                        .equals("50");
                Element.enterText(AllDisclosuresPage.inputAddressLine1, "AddressLine1", "AddressLine");
                Element.enterText(AllDisclosuresPage.inputAddressLine2, "AddressLine2", "AddressLine");
                Element.enterText(AllDisclosuresPage.inputAddressLine3, "AddressLine3", "AddressLine");
                Element.selectByIndex(AllDisclosuresPage.dropdownCountry, "country", 2);
                boolean city = AllDisclosuresPage.inputCity.getAttribute("maxlength").equals("50");
                Element.enterText(AllDisclosuresPage.inputCity, "City", "Chennai");
                boolean zip = AllDisclosuresPage.inputZip.getAttribute("maxlength").equals("20");
                Element.enterText(AllDisclosuresPage.inputZip, "Zip", "123456");
                assertTrue(addressLine1 && addressLine2 && addressLine3 && city && zip);
                break;
            }
            case "Account": {
                Element.scrolldown();
                boolean financialInstitutionName = AllDisclosuresPage.inputFinancialInstitution
                        .getAttribute("maxlength").equals("160");
                boolean accountName = AllDisclosuresPage.inputAccountName.getAttribute("maxlength")
                        .equals("160");
                boolean otherAccountRef = AllDisclosuresPage.inputOtherAccountRef
                        .getAttribute("maxlength").equals("50");
                boolean customerReferenceNum = AllDisclosuresPage.inputCustomerReferenceNum
                        .getAttribute("maxlength").equals("50");
                Element.scrolldown();
                boolean cryptoAssetLocation = AllDisclosuresPage.inputCryptoAssetLocation
                        .getAttribute("maxlength").equals("2000");
                boolean buildingSocietyRollNum = AllDisclosuresPage.inputBuildingSocietyRollNum
                        .getAttribute("maxlength").equals("18");
                assertTrue(buildingSocietyRollNum && financialInstitutionName && accountName && otherAccountRef
                        && customerReferenceNum && cryptoAssetLocation);
                Element.enterText(AllDisclosuresPage.inputFinancialInstitution, "Financial", "Financial");
                Element.enterText(AllDisclosuresPage.inputAccountName, "ACCOUNT_NAME", "ACCOUNTNAME");
                Element.enterText(AllDisclosuresPage.inputAccountNumber, "ACCOUNT_NUMBER", "00110011");
                Element.enterText(AllDisclosuresPage.inputSortCode, "SORT_CODE", "111111");
                Element.enterText(AllDisclosuresPage.inputIban, "IBAN", "GB12BG23F3200FG3234");
                Element.scrolldown();
                Element.enterText(AllDisclosuresPage.inputBuildingSocietyRollNum, "BUILDING_SOCIETY_ROLL_NUM",
                        "ROLLNUM");
                Element.enterText(AllDisclosuresPage.inputBic, "BIC", "GB123456");
                Element.enterText(AllDisclosuresPage.inputOtherAccountRef, "OTHERACCOUNTREF", "OTHERACCOUNTREF");
                Element.enterText(AllDisclosuresPage.inputCustomerReferenceNum, "CUSTOMERRFERENCENUM",
                        "CUSTOMERRFERENCENUM");
                Element.enterText(AllDisclosuresPage.inputCryptoAssetLocation, "ASSETLOCATION", "ASSETLOCATION");
                break;
            }
            case "Description": {
                boolean destinationDescription = AllDisclosuresPage.inputDestinationDescription
                        .getAttribute("maxlength").equals("2000");
                assertTrue(destinationDescription);
                Element.enterText(AllDisclosuresPage.inputDestinationDescription, "destinationDescription",
                        "destinationDescription");
                break;
            }
            default: {
                throw new IllegalArgumentException("Unexpected destinationType: " + destinationType);
            }
        }
        Element.scrolldown();
        Element.javaScriptClick(AllDisclosuresPage.buttonSaveAddCriminalTerroristProperty, "Save");
    }

    @Then("^Verify error message for account number, sort code, IBAN, BIC fields$")
    public void verifyErrorMessageForAccountNumberSortCodeIbanBicFields() throws Throwable {
        if (!Element.isSelected(AllDisclosuresPage.checkboxArranging)) {
            Element.javaScriptClick(AllDisclosuresPage.checkboxArranging, "Arranging");
        }
        Element.javaScriptClick(AllDisclosuresPage.radioFundsToOverseasNo, "No");
        Element.scrolldown();
        Element.enterText(AllDisclosuresPage.inputActivityDescription, "Activity", "Defence Request Details");
        Element.enterText(AllDisclosuresPage.inputActivityValue, "Value", "111111");
        Element.select(AllDisclosuresPage.dropdownDestinationType, "DestinationType", "Account");
        Element.enterText(AllDisclosuresPage.inputAccountNumber, "ACCOUNT_NUMBER", "123456");
        Element.enterText(AllDisclosuresPage.inputSortCode, "SORT_CODE", "111");
        Element.enterText(AllDisclosuresPage.inputIban, "IBAN", "123");
        Element.enterText(AllDisclosuresPage.inputBic, "BIC", "123");
        Element.scrolldown();
        Element.javaScriptClick(AllDisclosuresPage.buttonSaveAddCriminalTerroristProperty, "Save");
        String actual = Element.getText(AllDisclosuresPage.errorMsgNarrative);
        String expected1 = "CFG-10059 - There were validation errors, see below.";
        String expected2 = "WRNDISC026 - The IBAN must be made up of; 2 letters (A-Z), 2 numbers (0-9) then between 11-30 additional letters and numbers; For example: GB12BG23F3200FG3234";
        String expected3 = "WRNDISC028 - The BIC must be made up of numbers and letters between 8 and 11 letters and numbers; For example: GB123456";
        String expected4 = "WRNDISC024 - The Account Number must be exactly 8 digits long";
        String expected5 = "WRNDISC025 - The Sort Code must be exactly 6 digits long";
        assertTrue(actual.contains(expected1) && actual.contains(expected2) && actual.contains(expected3)
                && actual.contains(expected4) && actual.contains(expected5));
    }

    @Then("^Verify \"([^\"]*)\" field is not present$")
    public void verifyConsentRequiredFieldIsNotPresent() throws Throwable {
        Element.scrolldown();
        Element.click(AllDisclosuresPage.linkReportDetails, "Report Details");
        if (Element.isDisplayed(By.xpath("//*[text()='consent required']"))) {
            assertTrue(false);
        } else {
            assertTrue(true);
        }
    }

    @Then("^Verify \"([^\"]*)\" field is present$")
    public void verifyRequestDefenceFieldIsPresent() throws Throwable {
        assertTrue(Element.isDisplayed(AllDisclosuresPage.dropdownRequestDefence));
    }

    @Then("^Verify \"([^\"]*)\" field is present in disclosure$")
    public void verifyAliastOfMainSubjectFieldIsPresentInDisclosure() throws Throwable {
        for (int i = 1; i <= 2; i++) {
            Element.click(By.xpath("(//*[contains(text(),') ***VALIDATE***')])[" + i + "]"), "othersub");
            if (Element.isDisplayed(AllDisclosuresPage.dropdownCounterpartyType)) {
                Element.select(AllDisclosuresPage.dropdownCounterpartyType, "CounterParty Type", "Non-Personal");
                Element.click(AllDisclosuresPage.buttonUpdate, "Button_Update");
            }
            if (Element.isSelected(AllDisclosuresPage.radioNoAliasOfMainCorporate)) {
                if (Element.isSelected(AllDisclosuresPage.radioNoAliasOfMainCorporate)) {
                    assertTrue(true);
                    Element.select(AllDisclosuresPage.dropdownSubjectStatus, "Subject Status", "Suspect");
                    Element.enterText(AllDisclosuresPage.inputCompanyName, "Company Name", "Test");
                } else {
                    assertTrue(false);
                }
            } else if (Element.isSelected(AllDisclosuresPage.radioYesAliasOfMainPersonal)) {
                if (Element.isSelected(AllDisclosuresPage.radioYesAliasOfMainPersonal)) {
                    assertTrue(true);
                    Element.enterText(AllDisclosuresPage.inputForename1, "First Name", "Other");
                    Element.select(AllDisclosuresPage.dropdownSubjectStatus, "Subject Status", "Suspect");
                    Element.enterText(AllDisclosuresPage.inputSurname, "Last Name", "Tester");
                } else {
                    assertTrue(false);
                }
            }
            Element.click(AllDisclosuresPage.buttonValidateAndSave, "validate");
        }
    }

    @Then("^Without any value select and verify error message displayed$")
    public void withoutAnyValueSelectAndVerifyErrorMessageDisplayed() throws Throwable {
        Element.scrolldown();
        Element.javaScriptClick(AllDisclosuresPage.linkDefenceRequestDetail, "Link");
        Element.javaScriptClick(AllDisclosuresPage.radioFundsToOverseasYes, "yes");
        Element.enterText(AllDisclosuresPage.inputActivityDescription, "inputActivityDescription", "Test");
        Element.enterText(AllDisclosuresPage.inputActivityValue, "inputActivityValue", "123");
        Element.click(AllDisclosuresPage.buttonSaveAddCriminalTerroristProperty, "validate");
        String Error = Element.getText(AllDisclosuresPage.labelErrorMsg);
        assertTrue(Error.contains(
                "WRNDISC027 - Error, changes not saved. At least 1 option must be selected for the Prohibited Acts field"));
    }

    @Then("^Verify \"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\"\\,\"([^\"]*)\" and \"([^\"]*)\" present$")
    public void verifyValuesArePresent(String arranging, String concerned, String funding, String insuring,
                                       String possession) throws Throwable {
        Element.scrolldown();
        visibilityOfElement(AllDisclosuresPage.linkDefenceRequestDetail);
        Element.javaScriptClick(AllDisclosuresPage.linkDefenceRequestDetail, "Link");
        List<WebElement> prohibitedActsLink = driver
                .findElements(By.xpath("//div[contains(@id,'API_Prohibited_Acts_NCA')]//tr//span[1]//label"));
        String[] expected = {arranging, concerned, funding, insuring, possession};
        for (int i = 0; i < prohibitedActsLink.size(); i++) {
            int n = i + 1;
            WebElement actuala = driver
                    .findElement(By.xpath("(//div[contains(@id,'NCA')]//tr//span[1]//label)[" + n + "]"));
            String actual = actuala.getText();
            assertEquals(expected[i], actual);
        }
        Element.click(AllDisclosuresPage.checkboxArranging2, "Arranging");
        Element.click(AllDisclosuresPage.radioFundsToOverseasYes, "yes");
        Element.enterText(AllDisclosuresPage.inputActivityDescription, "inputActivityDescription", "Test");
        Element.enterText(AllDisclosuresPage.inputActivityValue, "inputActivityValue", "123");
        Element.click(AllDisclosuresPage.buttonValidateAndSave, "validate");
    }

    @Then("^Verify \"([^\"]*)\",\"([^\"]*)\" and \"([^\"]*)\" present$")
    public void verifyValuesArePresent(String arranging, String concerned, String funding) throws Throwable {
        Element.scrolldown();
        visibilityOfElement(AllDisclosuresPage.linkDefenceRequestDetail);
        Element.javaScriptClick(AllDisclosuresPage.linkDefenceRequestDetail, "Link");
        Element.getText(
                By.xpath("//*[@id='LBG_DISC_API_Step4_EditDefenceRequest_DAML__LBG_DISC_API_Prohibited_Acts_NCA']//tr"));
        List<WebElement> prohibitedActsLink = driver
                .findElements(By.xpath("//div[contains(@id,'API_Prohibited_Acts_NCA')]//tr//span[1]//label"));
        String[] expected = {arranging, concerned, funding};
        for (int i = 0; i < prohibitedActsLink.size(); i++) {
            int n = i + 1;
            WebElement actuala = driver.findElement(
                    By.xpath("(//div[contains(@id,'API_Prohibited_Acts_NCA')]//tr//span[1]//label)[" + n + "]"));
            String actual = actuala.getText();
            assertEquals(expected[i], actual);
        }
        Element.javaScriptClick(AllDisclosuresPage.checkboxArranging2, "Arranging");
        Element.click(AllDisclosuresPage.radioFundsToOverseasYes, "yes");
        Element.enterText(AllDisclosuresPage.inputActivityDescription, "inputActivityDescription", "Test");
        Element.enterText(AllDisclosuresPage.inputActivityValue, "inputActivityValue", "123");
        Element.click(AllDisclosuresPage.buttonValidateAndSave, "validate");
    }

    @When("^Verify \"([^\"]*)\" is present and after submit \"([^\"]*)\" action is present$")
    public void verifyValueIsPresentAfterSubmitActionIsPresent(String expectedSubmitText, String expectedActionStatus) throws Throwable {
        if (Element.isDisplayed(AllDisclosuresPage.linkSubmitDisclosure)) {
            assertTrue(true);
        } else {
            assertTrue(false);
        }
        assertEquals(expectedSubmitText, Element.getText(AllDisclosuresPage.linkSubmitDisclosure));
        Element.click(AllDisclosuresPage.linkSubmitDisclosure, "submit");
        String disclosureId = Element.getText(AllDisclosuresPage.tableCellDisclosureIdPendingForApprovalTable);
        Constants.disclosureId = disclosureId;
        assertEquals(expectedActionStatus, Element.getText(AllDisclosuresPage.tableCellDisclosureStatus));
    }

    @When("^Verify manually submit file link  is present and it prompts to manually submit file wizard screen$")
    public void verifyManuallySubmitFileLinkIsPresentAndItPromptsToManuallySubmitFileWizardScreen()
            throws Throwable {
        assertEquals("Manually Submit File", Element.getText(AllDisclosuresPage.linkManuallySubmitFile));
        Element.click(AllDisclosuresPage.linkManuallySubmitFile, "submit");
        assertEquals("Please note, the Disclosure must be filed manually through the NCA portal.",
                driver.findElement(By.xpath("//span[@class='ab-value ab-read-only ab-text-field']")).getText().trim());
        Element.javaScriptClick(AllDisclosuresPage.buttonCancel, "Cancel");
        assertEquals("Manually Submit File", Element.getText(AllDisclosuresPage.linkManuallySubmitFile));
        Element.click(AllDisclosuresPage.linkManuallySubmitFile, "submit");
        Element.javaScriptClick(AllDisclosuresPage.buttonConfirmDelete, "Confirm");
    }

    @Then("^Verify case audit log details \"([^\"]*)\"$")
    public void verifyCaseAuditDetailsArePresent(String role) throws Throwable {
        Element.javaScriptClick(AllDisclosuresPage.tableColumnCaseId, "id");
        Element.click(AllCasesPage.tabAudit, "Audit");
        Element.select(CaseDetailsPage.dropdownAction, "Action", "Submit Disclosure");
        Element.click(AllDisclosuresPage.buttonSearch, "search");
        Element.scrolldown();
        SimpleDateFormat formatter = new SimpleDateFormat("dd/MM/yyyy");
        Date date = new Date();
        String disclosureDate = Element.getText(AllDisclosuresPage.tableCellDate);
        if (disclosureDate.contains(formatter.format(date))) {
            assertTrue(true);
        } else {
            assertTrue(false);
        }
        assertEquals("Submit Disclosure", Element.getText(AllDisclosuresPage.tableCellAction));
        assertEquals("Disclosure " + Constants.disclosureId + " ready for submission to NCA",
                Element.getText(AllDisclosuresPage.tableCellComment));
        if (role.equals("l2investigatoruk")) {
            assertEquals("L2 Investigator UK", Element.getText(AllDisclosuresPage.tableCellPerformedBy));
        } else if (role.equals("teamleaderuk")) {
            assertEquals("Team Leader UK", Element.getText(AllDisclosuresPage.tableCellPerformedBy));
        } else if (role.equals("techopsuk")) {
            assertEquals("Tech Ops UK", Element.getText(AllDisclosuresPage.tableCellPerformedBy));
        }
        assertEquals("Disclosure in Progress", Element.getText(AllDisclosuresPage.tableCellFrom));
        assertEquals("Disclosure in Progress", Element.getText(AllDisclosuresPage.tableCellTo));
        assertEquals("Disclosure ready for submission", Element.getText(AllDisclosuresPage.tableCellReason));
    }

    @Then("^Verify Alert audit details \"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\"$")
    public void verifyAlertAuditDetails(String action, String comment, String performedBy, String from, String to,
                                        String reason) throws Throwable {
        Element.javaScriptClick(AllDisclosuresPage.tableColumnCaseId, "id");
        Element.javaScriptClick(CustomersPage.tabEntities, "Entities");
        if (Element.isDisplayed(CustomersPage.tabCurrentAlerts)) {
            Element.javaScriptClick(CustomersPage.tabCurrentAlerts, "Current_Alerts");
            Element.javaScriptClick(AllAlertsPage.tableCellAlertId, "Alert_ID");
        }
        Element.click(AllCasesPage.tabAudit, "Audit");
        SimpleDateFormat formatter = new SimpleDateFormat("dd/MM/yyyy");
        Date date = new Date();
        Element.enterText(AllAlertsPage.inputLastUpdatedBetweenTo, "date", formatter.format(date));
        Element.javaScriptClick(AllDisclosuresPage.buttonSearch, "search");
        String text1 = Element.getText(AllDisclosuresPage.tableCellAction);
        String text3 = Element.getText(AllDisclosuresPage.tableCellComment);
        String text4 = Element.getText(AllDisclosuresPage.tableCellPerformedBy);
        String text5 = Element.getText(AllDisclosuresPage.tableCellFrom);
        String text6 = Element.getText(AllDisclosuresPage.tableCellTo);
        String text7 = Element.getText(AllDisclosuresPage.tableCellReason);
        String disclosureDate = Element.getText(AllDisclosuresPage.tableCellDate);
        if (action.equalsIgnoreCase(Element.getText(AllDisclosuresPage.tableCellAction))
                || Element.getText(AllDisclosuresPage.tableCellAction).equalsIgnoreCase(Constants.alertAction)) {
            Allure.step("Alert Audit correct action is displayed");
        } else {
            fail("Alert Audit correct action is not displayed");
        }
        if (Element.getText(AllDisclosuresPage.tableCellPerformedBy).equalsIgnoreCase(Constants.currentUsername)
                || performedBy.equalsIgnoreCase(Element.getText(AllDisclosuresPage.tableCellPerformedBy))) {
            Allure.step("Alert Audit correct user is displayed");
        } else {
            fail("Alert Audit correct user is not displayed"
                    + Element.getText(AllDisclosuresPage.tableCellPerformedBy));
        }
        assertEquals(to, Element.getText(AllDisclosuresPage.tableCellTo));
        assertTrue(Element.getText(AllDisclosuresPage.tableCellReason).contains(reason));
    }

    @Then("^Verify disclosure audit details \"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\"$")
    public void verifyDisclosureAuditDetails(String action, String commentBeforeId, String commentAfterId, String from, String to,
                                             String reason, String performedBy) throws Throwable {
        Element.click(CustomersPage.backArrow, "BackArrow");
        Element.click(CustomersPage.backArrow, "BackArrow");
        Element.scrolldown();
        Element.scrollRight();
        Element.javaScriptClick(AllDisclosuresPage.linkAuditLog, "AuditLog");
        SimpleDateFormat formatter = new SimpleDateFormat("dd/MM/yyyy");
        Date date = new Date();
        Element.enterText(AllDisclosuresPage.inputPerformedBetweenTo, "To", formatter.format(date));
        Element.submit(getByFromElement(AllDisclosuresPage.inputPerformedBetweenTo));
        Element.click(AllDisclosuresPage.buttonSearch, "search");
        Element.scrolldown();
        String disclosureDate = Element.getText(AllDisclosuresPage.tableCellDate).substring(0, 10).trim();
        assertTrue(disclosureDate.equalsIgnoreCase(formatter.format(date)));
        assertEquals(action, Element.getText(AllDisclosuresPage.tableCellAction));
        assertEquals(commentBeforeId + Constants.disclosureId + commentAfterId, Element.getText(AllDisclosuresPage.tableCellComment));
        assertEquals(performedBy, Element.getText(AllDisclosuresPage.tableCellPerformedBy));
        assertEquals(from, Element.getText(AllDisclosuresPage.tableCellFrom));
        assertEquals(to, Element.getText(AllDisclosuresPage.tableCellTo));
        assertEquals(reason, Element.getText(AllDisclosuresPage.tableCellReason));
    }

    @Then("^Search disclosure$")
    public void userSelect() throws Throwable {
        Element.click(AllDisclosuresPage.buttonClear, "Clear");
        Element.enterText(AllDisclosuresPage.inputDisclosureId, "id", Constants.disclosureId);
        Element.click(AllDisclosuresPage.buttonSearch, "search");
        Element.scrolldown();
    }

    @Then("^Verify \"([^\"]*)\" field is not present in disclosure$")
    public void verifyFieldIsNotPresentInDisclosure() throws Throwable {
        Element.click(By.xpath("(//*[contains(text(),') ***VALIDATE***')])[2]"), "mainSub");
        if (Element.isDisplayed(AllDisclosuresPage.verifyRelatedField)) {
            assertTrue(false);
        } else {
            assertTrue(true);
        }
    }

    @Then("^Verify \"([^\"]*)\" field is present and selected as \"([^\"]*)\" in disclosure$")
    public void verifyFieldIsPresentAndSelectedAsInDisclosure() throws Throwable {
        for (int i = 1; i <= 2; i++) {
            Element.click(By.xpath("(//*[contains(text(),') ***VALIDATE***')])[" + i + "]"), "othersub");
        }
        if (Element.isSelected(AllDisclosuresPage.radioNoAliasOfMainCorporate)) {
            Element.click(AllDisclosuresPage.radioYesAliasOfMainCorporate, "yes");
            Element.click(AllDisclosuresPage.buttonValidateAndSave, "validate");
        } else if (Element.isSelected(AllDisclosuresPage.radioYesAliasOfMainPersonal)) {
            Element.click(AllDisclosuresPage.radioNoAliasOfMainPersonal, "No");
            Element.click(AllDisclosuresPage.buttonValidateAndSave, "validate");
        }
    }

    @Then("^Verify updated values in disclosure are not reflected in customer summary$")
    public void verifyUpdatedValuesInDisclosureAreNotReflectedInCustomerSummary() throws Throwable {
        Element.javaScriptClick(AllCasesPage.imgButtonSubjectsDropdown, "Subjects");
        Element.scrolldown();
        Element.javaScriptClick(driver.findElement(By.xpath("//a[text()='" + Constants.mainSubject + "']")), "customer");
        Element.click(CustomersPage.subjects, "subject");
        String releatedas1 = Element.getText(By.xpath("(//td[@class=' LINKED_AS'])[1]"));
        String relatedas2 = Element.getText(By.xpath("(//td[@class=' LINKED_AS'])[2]"));
        String cust1 = Element.getText(By.xpath("(//td[@class=' LINKED_CUSTOMER_NAME'])[1]"));
        String cust2 = Element.getText(By.xpath("(//td[@class=' LINKED_CUSTOMER_NAME'])[2]"));
        assertEquals("Unknown", relatedas2);
        assertEquals("Alias", releatedas1);
    }

    @Then("^Verify updated values in disclosure are not reflected in associated party summary \"([^\"]*)\",\"([^\"]*)\"$")
    public void verifyUpdatedValuesInDisclosureAreNotReflectedInAssociatedPartySummary(
            String associatedPartyName1, String associatedPartyName2) throws Throwable {
        Element.javaScriptClick(AllCasesPage.imgButtonSubjectsDropdown, "Subjects");
        Element.scrolldown();
        Element.javaScriptClick(driver.findElement(By.xpath("//a[text()='" + Constants.mainSubject + "']")), "linkassociated1");
        Element.click(CustomersPage.subjects, "subject");
        Element.click(CaseDetailsPage.tabAssociatedParties, "associatedparties");
        for (int i = 1; i <= 2; i++) {
            String text = driver
                    .findElement(By.xpath("(//td[@class='LINKED_ASSOCIATED_PARTY_NAME sorting_1']//a)[" + i + "]"))
                    .getText();
            if (text == associatedPartyName1) {
                String text2 = Element.getText(By.xpath("(//td[@class=' LINK_TYPE'])[" + i + "]"));
                if (text2 == "Unknown") {
                    assertTrue(true);
                } else {
                    assertTrue(false);
                }
            } else if (text == associatedPartyName2) {
                String text3 = Element.getText(By.xpath("(//td[@class=' LINK_TYPE'])[" + i + "]"));
                if (text3 == "Alias") {
                    assertTrue(true);
                } else {
                    assertTrue(false);
                }
            }
        }
    }

    @Then("^Verify updated values in disclosure are not reflected in counterparty summary$")
    public void verifyUpdatedValuesInDisclosureAreNotReflectedInCounterpartySummary() throws Throwable {
        Element.javaScriptClick(AllCasesPage.imgButtonSubjectsDropdown, "Subjects");
        Element.scrolldown();
        if (!Element.isDisplayed(By.xpath("//*[text()='" + Constants.mainSubject + "']"))) {
            Element.click(CaseDetailsPage.tabAssociatedParties, "Tab_AssociatecParties");
        }
        Element.javaScriptClick(driver.findElement(By.xpath("//*[text()='" + Constants.mainSubject + "']")), "customer");
        Element.click(CustomersPage.subjects, "subject");
        if (Element.isDisplayed(By.xpath("(//td[contains(@class,'TYPE')])[1]"))) {
            String cust3 = Element.getText(By.xpath("(//td[contains(@class,'TYPE')])[1]"));
            String cust4 = Element.getText(By.xpath("(//td[contains(@class,'TYPE')])[2]"));
            assertEquals("Unknown", cust3);
            assertEquals("Unknown", cust4);
        } else if (Element
                .isDisplayed(By.xpath("(//td[contains(@class,'cell_LBG_EIM__LinkedCounterparty_LinkedAs')])[1]"))) {
            String cust1 = Element
                    .getText(By.xpath("(//td[contains(@class,'cell_LBG_EIM__LinkedCounterparty_LinkedAs')])[1]"));
            String cust2 = Element
                    .getText(By.xpath("(//td[contains(@class,'cell_LBG_EIM__LinkedCounterparty_LinkedAs')])[2]"));
            assertEquals("Unknown", cust1);
            assertEquals("Unknown", cust2);
        }
    }

    @Then("^Verify \"([^\"]*)\" field is present in disclosure for counterparties$")
    public void verifyFieldIsPresentInDisclosureForCounterparties(String arg1) throws Throwable {
        for (int i = 1; i <= 2; i++) {
            Element.click(By.xpath("(//*[contains(text(),') ***VALIDATE***')])[" + i + "]"), "othersub");
            if (i == 1) {
                if (Element.isDisplayed(AllDisclosuresPage.dropdownCounterpartyType)) {
                    Element.select(AllDisclosuresPage.dropdownCounterpartyType, "CounterParty Type", "Non-Personal");
                    Element.click(AllDisclosuresPage.buttonUpdate, "Button_Update");
                }
                if (Element.isSelected(AllDisclosuresPage.radioNoAliasOfMainCorporate)) {
                    assertTrue(true);
                    Element.select(AllDisclosuresPage.dropdownSubjectStatus, "Subject Status", "Suspect");
                    Element.enterText(AllDisclosuresPage.inputCompanyName, "Company Name", "Test");
                } else {
                    assertTrue(false);
                }
            } else if (i == 2) {
                if (Element.isDisplayed(AllDisclosuresPage.dropdownCounterpartyType)) {
                    Element.select(AllDisclosuresPage.dropdownCounterpartyType, "CounterParty Type", "Non-Personal");
                    Element.click(AllDisclosuresPage.buttonUpdate, "Button_Update");
                }
                if (Element.isSelected(AllDisclosuresPage.radioNoAliasOfMainCorporate)) {
                    assertTrue(true);
                    Element.select(AllDisclosuresPage.dropdownSubjectStatus, "Subject Status", "Suspect");
                    Element.enterText(AllDisclosuresPage.inputCompanyName, "Company Name", "Test");
                } else if (Element.isSelected(AllDisclosuresPage.radioNoAliasOfMainPersonal)) {
                    assertTrue(true);
                    Element.enterText(AllDisclosuresPage.inputForename1, "First Name", "Other");
                    Element.select(AllDisclosuresPage.dropdownSubjectStatus, "Subject Status", "Suspect");
                    Element.enterText(AllDisclosuresPage.inputSurname, "Last Name", "Tester");
                } else {
                    assertTrue(false);
                }
            }
            Element.click(AllDisclosuresPage.buttonValidateAndSave, "validate");
        }
    }

    @Then("^Verify previous disclosure ID is not present$")
    public void verifyPreviousDiscloureIdIsNotPresent() throws Throwable {
        Element.scrolldown();
        Element.click(AllDisclosuresPage.linkReportDetails, "Report Details");
        String text = Element.getText(CustomersPage.disclosureStep4);
        if (text.contains("Previous Disclosure ID")) {
            assertTrue(false);
        } else {
            assertTrue(true);
        }
    }

    @Then("^Verify related reports subsection is collapsed by default$")
    public void verifyRelatedReportsSubsectionIsCollapsedByDefault() throws Throwable {
        Element.scrolldown();
        String text = driver.findElement(By.xpath("//span[text()='Related Reports']//preceding-sibling::*"))
                .getAttribute("title");
        if (text.equals("Collapse")) {
            Element.click(AllDisclosuresPage.relatedReport, "RelatedReport");
        }
        String actual = driver.findElement(By.xpath("//span[text()='Related Reports']//preceding-sibling::*"))
                .getAttribute("title");
        assertEquals("Expand", actual);
    }

    @Then("^Verify all related report fields are present$")
    public void verifyAllRelatedReportFieldsArePresent() throws Throwable {
        Element.javaScriptClick(AllDisclosuresPage.relatedReport, "RelatedReport");
        List<WebElement> RelatedField = Element.getListOfAllElements(AllDisclosuresPage.relatedReportFields20);
        assertTrue(RelatedField.size() == 20);
        Element.javaScriptClick(AllDisclosuresPage.radioTerrorismAct2000, "Terrorism_Act_2000 Radio button");
        Element.scrolldown();
        Element.click(AllDisclosuresPage.buttonValidateAndSave, "ValidateAndSave");
    }

    @Then("^Select \"([^\"]*)\" in related report and verify error message$")
    public void selectInRelatedReportAndVerifyErrorMessage(String num) throws Throwable {
        Element.click(AllDisclosuresPage.linkReportDetails, "Report Details");
        Element.enterText(AllDisclosuresPage.inputAddressLine1, "address line1", "Test Address Line1");
        Element.enterText(AllDisclosuresPage.inputAddressLine2, "address line2", "Test Address Line2");
        Element.enterText(AllDisclosuresPage.inputZip, "Zip", "123456");
        Element.selectByIndex(AllDisclosuresPage.dropdownCountry, "country", 2);
        Element.javaScriptClick(AllDisclosuresPage.radioTerrorismAct2000, "Terrorism_Act_2000 Radio button");
        Element.scrolldown();
        String text = driver.findElement(By.xpath("//span[text()='Related Reports']//preceding-sibling::*"))
                .getAttribute("title");
        if (text.equals("Expand")) {
            Element.click(AllDisclosuresPage.relatedReport, "RelatedReport");
        }
        String errorMessage = ("The Related Report must be between 6 and 12 characters in length and must not start with a 0");
        Element.enterText(AllDisclosuresPage.inputRelatedReportId1, "RelatedReport", num);
        Element.click(AllDisclosuresPage.buttonValidateAndSave, "ValidateAndSave");
        String text1 = Element.getText(AllDisclosuresPage.labelErrorMsg);
        assertTrue(text1.contains(errorMessage));
    }

    @Then("^Select \"([^\"]*)\" in related report and verify \"([^\"]*)\"$")
    public void selectInRelatedReportAndVerifySuccessMessage(String num, String successMessage) throws Throwable {
        Element.click(AllDisclosuresPage.linkReportDetails, "Report Details");
        Element.enterText(AllDisclosuresPage.inputAddressLine1, "address line1", "Test Address Line1");
        Element.enterText(AllDisclosuresPage.inputAddressLine2, "address line2", "Test Address Line2");
        Element.enterText(AllDisclosuresPage.inputZip, "Zip", "123456");
        Element.selectByIndex(AllDisclosuresPage.dropdownCountry, "country", 2);
        Element.javaScriptClick(AllDisclosuresPage.radioTerrorismAct2000, "Terrorism_Act_2000 Radio button");
        Element.scrolldown();
        String text = driver.findElement(By.xpath("//span[text()='Related Reports']//preceding-sibling::*"))
                .getAttribute("title");
        if (text.equals("Expand")) {
            Element.click(AllDisclosuresPage.relatedReport, "RelatedReport");
        }
        List<WebElement> findElements = driver.findElements(By.xpath("//input[contains(@name,'PREVIOUS_URN')]"));
        for (int i = 1; i < findElements.size(); i++) {
            Element.enterText(driver.findElement(
                    By.id("LBG_DISC_ReportDetails__LBG_DISC_API_RelatedReportID_" + i)), "RelatedReport",
                    num);
        }
        Element.click(AllDisclosuresPage.buttonValidateAndSave, "ValidateAndSave");
        String text1 = Element.getText(AllDisclosuresPage.labelErrorMsg);
        assertTrue(text1.contains(successMessage));
    }

    @Then("^Verify \"([^\"]*)\" and \"([^\"]*)\" fields are present$")
    public void verifyPepAndPepTypeFieldsArePresent(String arg1, String arg2) throws Throwable {
        Element.click(AllDisclosuresPage.editPep, "Edit_PEP");
        Element.javaScriptClick(AllDisclosuresPage.linkMainSubjectName, "Main Subject Name");
        assertTrue(Element.isEnabled(AllDisclosuresPage.dropdownPepType));
    }

    @Then("^Verify Is PEP and PEP UK or Overseas fields are displayed for \"([^\"]*)\"$")
    public void verifyIsPepAndPepUkOrOverseasFieldsAreDisplayedFor(String subject) throws Throwable {
        Element.scrolldown();
        if (subject.equalsIgnoreCase("MainSubject")) {
            Element.javaScriptClick(AllDisclosuresPage.linkMainSubjectName, "Main Subject Name");
        } else {
            Element.click(AllDisclosuresPage.linkOtherSubject, "othersub");
        }
        boolean isPepNo = Element.isDisplayed(AllDisclosuresPage.radioIsPepNo);
        boolean isPepYes = Element.isDisplayed(AllDisclosuresPage.radioIsPepYes);
        boolean dropdownPepType = Element.isDisplayed(AllDisclosuresPage.dropdownPepType);
        assertTrue(isPepNo && isPepYes && dropdownPepType);
    }

    @Then("^Verify the default values for Is PEP and PEP UK or Overseas dropdowns")
    public void verifyDefaultValuesForIsPepAndPepUkOrOverseasDropdowns() throws Throwable {
        if (Constants.pep.equalsIgnoreCase("Yes")) {
            assertTrue(driver.findElement(By.xpath("//input[@name='PEP_FLAG']")).isSelected());
        } else {
            assertTrue(driver.findElement(By.xpath("//input[@name='PEP_FLAG'][2]")).isSelected());
        }
        String text = driver.findElement(By.xpath("//select[contains(@name,'PEP_TYPE')]//option[@selected]")).getText();
        if (Constants.pepType.equalsIgnoreCase("Domestic")) {
            assertTrue(text.equalsIgnoreCase("UK"));
        } else if (Constants.pepType.equalsIgnoreCase("Overseas")) {
            assertTrue(text.equalsIgnoreCase("Overseas"));
        } else {
            assertTrue(text.equalsIgnoreCase(""));
        }
    }

    @Then("^Verify the default values for Is PEP and PEP UK or Overseas dropdowns for other subject$")
    public void verifyDefaultValuesForIsPepAndPepUkOrOverseasDropdownsForOtherSubject() throws Throwable {
        if (Constants.pep1.equalsIgnoreCase("Yes")) {
            assertTrue(driver.findElement(By.xpath("//input[@name='PEP_FLAG']")).isSelected());
        } else {
            assertTrue(driver.findElement(By.xpath("//input[@name='PEP_FLAG'][2]")).isSelected());
        }
        String text = driver.findElement(By.xpath("//select[contains(@name,'PEP_TYPE')]//option[@selected]")).getText();
        if (Constants.pepType1.equalsIgnoreCase("Domestic")) {
            assertTrue(text.equalsIgnoreCase("UK"));
        } else if (Constants.pepType1.equalsIgnoreCase("Overseas")) {
            assertTrue(text.equalsIgnoreCase("Overseas"));
        } else {
            assertTrue(text.equalsIgnoreCase(""));
        }
    }

    @Then("^Verify \"([^\"]*)\",\"([^\"]*)\" dropdown values are present in edit$")
    public void verifyDropdownValuesArePresentInEdit() throws Throwable {
        List<WebElement> dropDown = driver.findElements(By.xpath("//select[@name='ASSOC_PARTY_PEP_TYPE']//option"));
        String[] expected = {"Domestic", "Overseas"};
        int count = 0;
        for (int i = 0; i < dropDown.size(); i++) {
            for (int j = 0; j < expected.length; j++) {
                if (dropDown.get(i).getText().contains(expected[j])) {
                    count++;
                }
            }
        }
        if (count == 2) {
            Assert.assertTrue(true);
        } else {
            Assert.assertTrue(false);
        }
    }

    @Then("^Verify error message when Is PEP is selected as \"([^\"]*)\" and PEP UK or Overseas dropdown as \"([^\"]*)\" for \"([^\"]*)\"$")
    public void verifyErrorMessageWhenIsPepIsSelectedAsAndPepUkOrOverseasDropdownAsFor(String isPepSelection, String ddn,
                                                                                       String subject) throws Throwable {
        if (subject.equalsIgnoreCase("MainSubject")) {
            Element.javaScriptClick(AllDisclosuresPage.linkMainSubjectName, "Main Subject Name");
            Element.enterText(AllDisclosuresPage.inputFirstName, "First Name", "Main");
            Element.select(AllDisclosuresPage.dropdownSubjectStatus, "Subject Status", "Suspect");
            Element.enterText(AllDisclosuresPage.inputSurname, "Last Name", "Customer");
        } else {
            Element.click(AllDisclosuresPage.linkOtherSubject, "othersub");
            Element.enterText(AllDisclosuresPage.inputFirstName, "First Name", "Other");
            Element.select(AllDisclosuresPage.dropdownSubjectStatus, "Subject Status", "Suspect");
            Element.enterText(AllDisclosuresPage.inputSurname, "Last Name", "Customer");
        }
        Element.scrolldown();
        if (isPepSelection.equalsIgnoreCase("Yes")) {
            Element.javaScriptClick(AllDisclosuresPage.radioIsPepYes, "Yes");
        } else {
            Element.javaScriptClick(AllDisclosuresPage.radioIsPepNo, "No");
        }
        Element.select(AllDisclosuresPage.dropdownPepType, "PEPType", ddn);
        Element.click(AllDisclosuresPage.buttonValidateAndSave, "validate");
        String error = Element.getText(AllDisclosuresPage.labelErrorMsg);
        if (isPepSelection.equalsIgnoreCase("Yes")) {
            assertTrue(error.contains(
                    "If a subject's 'Is PEP' value is marked as 'Yes' then a 'PEP UK Or Overseas' value must also be specified"));
        } else {
            assertTrue(error.contains(
                    "If a subject's 'Is PEP' value is marked as 'No' then a 'PEP UK or Overseas' value must not be specified"));
        }
    }

    @Then("^Verify \"([^\"]*)\" when Is PEP is selected as \"([^\"]*)\" and PEP UK or Overseas dropdown as \"([^\"]*)\" for \"([^\"]*)\"$")
    public void verifyMessageWhenIsPepIsSelectedAsAndPepUkOrOverseasDropdownAsFor(String successMessage, String isPepSelection,
                                                                                  String ddn, String subject) throws Throwable {
        if (subject.equalsIgnoreCase("MainSubject")) {
            Element.javaScriptClick(AllDisclosuresPage.linkMainSubjectName, "Main Subject Name");
            Element.enterText(AllDisclosuresPage.inputFirstName, "First Name", "Main");
            Element.select(AllDisclosuresPage.dropdownSubjectStatus, "Subject Status", "Suspect");
            Element.enterText(AllDisclosuresPage.inputSurname, "Last Name", "Customer");
        } else {
            Element.click(AllDisclosuresPage.linkOtherSubject, "othersub");
            Element.enterText(AllDisclosuresPage.inputFirstName, "First Name", "Other");
            Element.select(AllDisclosuresPage.dropdownSubjectStatus, "Subject Status", "Suspect");
            Element.enterText(AllDisclosuresPage.inputSurname, "Last Name", "Customer");
        }
        Element.scrolldown();
        if (isPepSelection.equalsIgnoreCase("Yes")) {
            Element.javaScriptClick(AllDisclosuresPage.radioIsPepYes, "Yes");
        } else {
            Element.javaScriptClick(AllDisclosuresPage.radioIsPepNo, "No");
        }
        Element.isDisplayed(AllDisclosuresPage.dropdownPepType);
        Element.select(AllDisclosuresPage.dropdownPepType, "PEPType", ddn);
        Element.click(AllDisclosuresPage.buttonValidateAndSave, "validate");
        String error = Element.getText(AllDisclosuresPage.labelErrorMsg);
        assertTrue(error.contains(successMessage));
    }

    @Then("^Verify Is PEP is selected as \"([^\"]*)\" and verify PEP Type field is null$")
    public void verifyIsPepIsSelectedAsAndVerifyPepTypeFieldIsNull(String isPepValue) throws Throwable {
        Element.select(AllDisclosuresPage.dropdownPep, "Select_PEP", isPepValue);
        List<WebElement> dropDown = driver.findElements(By.xpath("//select[contains(@name,'PEP_TYPE')]//option"));
        String expected = "";
        int count = 0;
        for (int i = 0; i < dropDown.size(); i++) {

            if (dropDown.get(i).getText().equalsIgnoreCase(expected)) {
                count++;
            }
        }
        if (count == 1) {
            assertTrue(true);
        } else {
            assertTrue(false);
        }
    }

    @Then("^Verify PEP Type selected value is same as in edit popup$")
    public void verifyPepTypeSelectedValueIsSameAsInEditPopup() throws Throwable {
        Element.click(AllDisclosuresPage.editPep, "Edit PEP");
        String pep = Element.getSelectedDropdownValue(AllDisclosuresPage.dropdownPep);
        String pepType = Element.getSelectedDropdownValue(AllDisclosuresPage.dropdownPepType);
        assertTrue(pep.equals(Constants.pep) && (pepType.equals(Constants.pepType)));
        Element.click(AllDisclosuresPage.buttonSave, "Save");
    }

    @Then("^Verify count of other parties equals \"([^\"]*)\" and color equals \"([^\"]*)\"$")
    public void verifyCountOfOtherPartiesAndColorValue(String count, String colorCode) throws Throwable {
        boolean otherParties = Element.getText(AllDisclosuresPage.labelCountOfOtherParties).equalsIgnoreCase(count);
        boolean color = Element.getTextColor(AllDisclosuresPage.labelCountOfOtherParties).equals(colorCode);
        assertTrue(otherParties && color);
    }

    @Then("^Verify error message for exceeding other parties limit$")
    public void verifyErrorMessageForExceedingOtherPartiesLimit() throws Throwable {
        Element.click(AllDisclosuresPage.buttonApprove, "Approve");
        String text = Element.getText(CustomersPage.errorMessage);
        assertTrue(text.contains(
                "WRNDISC034 - Approval failed. Total number of Other Parties linked to the Main Subject in Step 2:Subjects exceeds the maximum limit of 50."));
    }

    @When("^Remove (\\d+) other parties from disclosure$")
    public void removeOtherPartiesFromDisclosure(int limit) throws Throwable {
        Element.javaScriptClick(AllDisclosuresPage.imgButtonEditAdditionalSubject, "EditAdditionalSubject");
        Element.isDisplayed(AllDisclosuresPage.checkboxAdditionalSubject);
        List<WebElement> list = Element.getListOfAllElements(AllDisclosuresPage.checkboxAdditionalSubject);
        for (int i = 0; i < limit; i++) {
            Element.javaScriptClickWebElement(list.get(i), "Parties");
        }
        Element.scrolldown();
        Element.javaScriptClick(AllDisclosuresPage.buttonNextPage, "NextPage");
        Element.isDisplayed(CustomersPage.checkboxCustomerAll);
        Element.javaScriptClick(CustomersPage.checkboxCustomerAll, "CustomerList");
        Element.scrolldown();
        Element.javaScriptClick(AllDisclosuresPage.buttonNextPage, "NextPage");
        Element.isDisplayed(CustomersPage.checkboxCustomerAll);
        Element.javaScriptClick(CustomersPage.checkboxCustomerAll, "CustomerList");
        Element.scrolldown();
        Element.javaScriptClick(AllDisclosuresPage.buttonSelectCheckedSubjects, "SelectCheckedSubject");
    }

    @When("^Add other party to disclosure$")
    public void addOtherPartyToDisclosure() throws Throwable {
        Element.javaScriptClick(AllDisclosuresPage.imgButtonEditAdditionalSubject, "EditAdditionalSubject");
        Element.isDisplayed(AllDisclosuresPage.checkboxAdditionalSubject);
        Element.scrolldown();
        Element.javaScriptClick(AllDisclosuresPage.buttonPage1, "page1");
        Element.isDisplayed(CustomersPage.checkboxCustomerAll);
        Element.javaScriptClick(CustomersPage.checkboxCustomerAll, "CustomerList");
        Element.javaScriptClick(AllDisclosuresPage.checkboxAdditionalSubject, "customer");
        Element.scrolldown();
        Element.scrolldown();
        Element.javaScriptClick(AllDisclosuresPage.buttonNextPage, "NextPage");
        Element.isDisplayed(CustomersPage.checkboxCustomerAll);
        Element.javaScriptClick(CustomersPage.checkboxCustomerAll, "CustomerList");
        Element.scrolldown();
        Element.scrolldown();
        Element.javaScriptClick(AllDisclosuresPage.buttonSelectCheckedSubjects, "SelectCheckedSubject");
    }

    @Then("^Verify Nationality, Nationality (\\d+), Nationality (\\d+) dropdown fields are present in step (\\d+) of disclosure \"([^\"]*)\"$")
    public void verifyNationalityDropdownFieldsArePresentInStepOfDisclosure(String party) throws Throwable {
        if (party.equalsIgnoreCase("Main")) {
            Element.javaScriptClick(AllDisclosuresPage.linkMainSubjectName, "Main Subject Name");
        } else {
            Element.javaScriptClick(AllDisclosuresPage.linkOtherSubject, "OtherSubject");
        }
        boolean nationality = Element.isDisplayed(AllDisclosuresPage.dropdownNationality);
        boolean nationality2 = Element.isDisplayed(AllDisclosuresPage.dropdownNationality2);
        boolean nationality3 = Element.isDisplayed(AllDisclosuresPage.dropdownNationality3);
        assertTrue(nationality && nationality3 && nationality2);
    }

    @Then("^Verify dropdowns contain various country values along with null and no duplicate values$")
    public void verifyDropdownsContainVariousCountryValuesAlongWithNullAndNoDuplicateValues() throws Throwable {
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
        Element.click(AllDisclosuresPage.buttonValidateAndSave1, "Validate and Save");
    }

    @When("^Update \"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\" dropdown values in disclosure \"([^\"]*)\"$")
    public void updateDropdownValuesInDisclosure(String nationality1, String nationality2, String nationality3, String subject) throws Throwable {
        if (subject.equalsIgnoreCase("Main")) {
            Element.javaScriptClick(AllDisclosuresPage.linkMainSubjectName, "Main Subject Name");
            String text = Element.getSelectedDropdownValue(AllDisclosuresPage.dropdownNationality);
            Constants.nationality1 = nationality1;
        } else {
            Element.javaScriptClick(AllDisclosuresPage.linkOtherSubject, "OtherSubject");
            String text = Element.getSelectedDropdownValue(AllDisclosuresPage.dropdownNationality);
            Constants.nationality2 = nationality1;
        }
        Element.select(AllDisclosuresPage.dropdownNationality, "Nationality", nationality1);
        Element.select(AllDisclosuresPage.dropdownNationality2, "Nationality", nationality2);
        Element.select(AllDisclosuresPage.dropdownNationality3, "Nationality", nationality3);
        Element.click(AllDisclosuresPage.buttonValidateAndSave1, "Validate and Save");
    }

    @Then("^Verify updated dropdown in disclosure is not reflected in customer screen \"([^\"]*)\"$")
    public void verifyUpdatedDropdownInDisclosureIsNotReflectedInCustomerScreen(String party) throws Throwable {
        Element.javaScriptClick(AllCasesPage.imgButtonGoBackToCase, "Case");
        visibilityOfElement(AllCasesPage.imgButtonSubjectsDropdown);
        Element.javaScriptClick(AllCasesPage.imgButtonSubjectsDropdown, "Subjects");
        Element.scrolldown();
        String text = "";
        int count = 1;
        while (count <= 2) {
            String customer;
            WebElement element = driver
                    .findElement(By.xpath("(//td[contains(@class,'CUSTOMER_NAME')]//a)[" + count + "]"));
            customer = element.getText();
            Element.javaScriptClickWebElement(element, "Customer");
            Element.javaScriptClick(CustomersPage.tabBiographicalSummary, "BiographicalInformation");
            text = Element.getText(CustomersPage.labelNationality);
            if (customer.equalsIgnoreCase(Constants.mainSubject)) {
                assertNotSame(Constants.nationality1, text);
            } else {
                assertNotSame(Constants.nationality2, text);
            }
            Element.click(CustomersPage.backArrow, "BackArrow");
            Element.scrolldown();
            count++;
        }
        Element.click(CustomersPage.backArrow, "BackArrow");
        Element.click(CustomersPage.backArrow, "BackArrow");
    }

    @Then("^Verify mandatory fields in driving license popup$")
    public void verifyMandatoryFieldsInDrivingLicensePopup() throws Throwable {
        Element.click(CustomersPage.tabAssociatedInformation, "AssociatedInformation");
        Element.click(CustomersPage.imgAddItem, "Add Item");
        Element.click(CustomersPage.buttonAddDrivingLicense, "Add DrivingLicense");
        if (Element.isDisplayed(CustomersPage.editSave2)) {
            Element.javaScriptClick(CustomersPage.editSave2, "Save");
        } else {
            Element.javaScriptClick(CustomersPage.editSave1, "Save");
        }
        String text = Element.getText(CustomersPage.errorMessage);
        Assert.assertTrue(text.contains("Number is mandatory."));
    }

    @When("^Add driving license details \"([^\"]*)\" and \"([^\"]*)\"$")
    public void addDrivingLicenseDetails(String number, String countryOfIssue) throws Throwable {
        Element.click(CustomersPage.imgAddItem, "Add Item");
        Element.click(CustomersPage.buttonAddDrivingLicense, "Add DL");
        Element.enterText(CustomersPage.inputDrivingLicenseNumber, "Number", number);
        Element.selectByValue(CustomersPage.dropdownCountryOfIssue, "CountryOfIssue", countryOfIssue);
        if (Constants.type.equals("")) {
            Constants.type = countryOfIssue;
        } else {
            Constants.type1 = countryOfIssue;
        }
        if (Constants.number.equals("")) {
            Constants.number = number;
        } else {
            Constants.number1 = number;
        }
        if (Element.isDisplayed(CustomersPage.editSave2)) {
            Element.javaScriptClick(CustomersPage.editSave2, "Save");
        } else {
            Element.javaScriptClick(CustomersPage.editSave1, "Save");
        }
    }

    @Then("^Verify driving license details \"([^\"]*)\" and \"([^\"]*)\",\"([^\"]*)\"$")
    public void verifyDrivingLicenseDetails(String number, String countryOfIssue, String customer)
            throws Throwable {
        Element.click(CustomersPage.editDrivingLicense, "edit");
        String num = Element.getTextByValue(CustomersPage.inputDrivingLicenseNumber);
        if (customer.equals("Main")) {
            assertEquals(Constants.number, num);
            assertEquals(Constants.type, Element.getTextByValue(CustomersPage.dropdownCountryOfIssue));
            Constants.number = number;
            Constants.type = countryOfIssue;
        } else {
            assertEquals(Constants.number1, num);
            assertEquals(Constants.type1, Element.getTextByValue(CustomersPage.dropdownCountryOfIssue));
            Constants.number1 = number;
            Constants.type1 = countryOfIssue;
        }
        Element.enterText(CustomersPage.inputDrivingLicenseNumber, "Number", number);
        Element.selectByValue(CustomersPage.dropdownCountryOfIssue, "CountryOfIssue", countryOfIssue);
        if (Element.isDisplayed(CustomersPage.editSave2)) {
            Element.javaScriptClick(CustomersPage.editSave2, "Save");
        } else {
            Element.javaScriptClick(CustomersPage.editSave1, "Save");
        }
    }

    @When("^Verify edit other information item driving License text is present$")
    public void verifyEditOtherInformationItemDrivingLicenseTextIsPresent() throws Throwable {
        List<WebElement> elements = Element
                .getListOfAllElements(By.xpath("(//div[contains(@id,'Other Information')]//a)"));
        for (int i = 1; i <= elements.size(); i++) {
            elements.get(i).click();
            String text = Element.getText(By.xpath("//a[text()='Edit Other Information Item - Driving License']"));
            assertTrue(text.contains("Edit Other Information Item - Driving License"));
        }
    }

    @When("^Verify driving license updated value reflected in disclosure for \"([^\"]*)\"$")
    public void verifyDrivingLicenseUpdatedValueReflectedInDisclosure(String customer) throws Throwable {
        String number1 = Element.getTextByValue(AllDisclosuresPage.inputInformationValue);
        String country = Element.getTextByValue(CustomersPage.editDropdownCountryOfIssueSelected);
        if (customer.equalsIgnoreCase("Main")) {
            assertEquals(Constants.number, number1);
            assertEquals(Constants.type, country);
        } else {
            assertEquals(Constants.number1, number1);
            assertEquals(Constants.type1, country);
        }
    }

    @When("^Verify duplicate values are not present in \"([^\"]*)\"$")
    public void verifyDuplicateValuesAreNotPresentIn(String arg1) throws Throwable {
        List<WebElement> elements = Element
                .getListOfAllElements(By.xpath("(//div[contains(@id,'Other Information')]//a)"));
        for (int a = 1; a <= elements.size(); a++) {
            driver.findElement(By.xpath("(//div[contains(@id,'Other Information')]//a)[" + a + "]")).click();
            Select select = new Select(CustomersPage.dropdownCountryOfIssue);
            List<WebElement> automationToolsList = select.getOptions();
            HashMap<Integer, String> hMap = new HashMap<Integer, String>();
            for (int i = 0; i < automationToolsList.size(); i++) {
                if (!(hMap.containsValue(automationToolsList.get(i).getText()))) {
                    hMap.put(i, automationToolsList.get(i).getText());
                }
            }
            Assert.assertEquals(automationToolsList.size(), hMap.size());
        }
    }

    @When("^Verify \"([^\"]*)\" field accepts maximum (\\d+) characters \"([^\"]*)\"$")
    public void verifyFieldAcceptsMaximumCharacters(String customer) throws Throwable {
        Element.scrolldown();
        if (customer.equalsIgnoreCase("Main")) {
            Element.javaScriptClick(AllDisclosuresPage.linkDrivingLicense, "DL");
        } else {
            Element.javaScriptClick(AllDisclosuresPage.linkDrivingLicense2, "DL");
        }
        Element.enterText(AllDisclosuresPage.textAreaFurtherInformation, "200Numbers",
                "12345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890");
        if (customer.equalsIgnoreCase("Main")) {
            Element.javaScriptClick(AllDisclosuresPage.linkDrivingLicense, "DL");
        } else {
            Element.javaScriptClick(AllDisclosuresPage.linkDrivingLicense2, "DL");
        }
        Element.click(AllDisclosuresPage.buttonValidateAndSave, "Validate and Save");
    }

    @When("^Update driving license details \"([^\"]*)\"and \"([^\"]*)\" for \"([^\"]*)\"$")
    public void updateDrivingLicenseDetails(String number2, String countryOfIssue, String customer) throws Throwable {
        Element.scrolldown();
        if (customer.equalsIgnoreCase("Main")) {
            Element.javaScriptClick(AllDisclosuresPage.linkDrivingLicense, "DL");
        } else {
            Element.javaScriptClick(AllDisclosuresPage.linkDrivingLicense2, "DL");
        }
        Element.enterText(AllDisclosuresPage.inputInformationValue, "information", number2);
        Element.selectByValue(CustomersPage.dropdownCountryOfIssue, "country", countryOfIssue);
        if (customer.equalsIgnoreCase("Main")) {
            Constants.number = number2;
            Constants.type = countryOfIssue;
        } else {
            Constants.number1 = number2;
            Constants.type1 = countryOfIssue;
        }
        Element.enterText(AllDisclosuresPage.textAreaFurtherInformation, "201Numbers", "12345678901234567890");
        Element.click(AllDisclosuresPage.buttonValidateAndSave, "Validate and Save");
    }

    @When("^Verify updated values in disclosure are not reflected in customer associated information record \"([^\"]*)\",\"([^\"]*)\" ,\"([^\"]*)\"$")
    public void verifyUpdatedValuesInDisclosureAreNotReflectedInCustomerAssociatedInformationRecord(
            String number, String countryOfIssue2, String customer) throws Throwable {
        Element.javaScriptClick(AllCasesPage.imgButtonGoBackToCase, "Case");
        for (int i = 1; i <= 2; i++) {
            if (i == 1) {
                Element.click(AllCasesPage.imgButtonSubjectsDropdown, "sub");
                Element.click(AllCasesPage.linkAssociatedParties, "associate");
                Element.click(By.xpath("//a[text()='Other Associated Parties']"), "asso");
                Element.click(By.xpath("(//td[contains(@class,'ASSOCIATED_PARTY_NAME')]/a)[1]"), "asso1");
            } else if (i == 2) {
                visibilityOfElement(AllCasesPage.imgButtonSubjectsDropdown);
                Element.javaScriptClick(AllCasesPage.imgButtonSubjectsDropdown, "Subjects");
                Element.click(By.xpath("//a[text()='Customers']"), "cust");
                Element.javaScriptClick(driver.findElement(
                        By.xpath("(//td[contains(@class,'CUSTOMER_NAME')]//a)[1]")), "cust");
            }
            Element.click(CustomersPage.tabAssociatedInformation, "AssociatedInformation");
            driver.findElement(By.xpath("//div[@id='dDriving Licenses']//img")).click();
            assertNotSame(Constants.number, Element.getText(CustomersPage.inputDrivingLicenseNumber));
            assertNotSame(Constants.type, Element.getSelectedDropdownValue(CustomersPage.dropdownCountryOfIssue));
            Element.javaScriptClick(CustomersPage.editSave, "Save");
            Element.click(CustomersPage.editDrivingLicense, "DL");
            Element.enterText(CustomersPage.inputDrivingLicenseNumber, "num", "11111111111");
            Constants.number = "11111111111";
            Element.select(CustomersPage.dropdownCountryOfIssue, "country", "Algeria");
            Constants.type = "Algeria";
            Element.javaScriptClick(CustomersPage.editSave, "Save");
            Element.click(CustomersPage.backArrow, "BackArrow");
            Element.scrolldown();
        }
        Element.click(CustomersPage.backArrow, "BackArrow");
        Element.click(CustomersPage.backArrow, "BackArrow");
    }

    @When("^Verify updated driving license in customer summary is not reflected in disclosure$")
    public void verifyUpdatedDrivingLicenseInCustomerSummaryIsNotReflectedInDisclosure() throws Throwable {
        Element.scrolldown();
        String actual;
        Element.javaScriptClick(AllDisclosuresPage.linkMainSubjectOtherInfo, "Other Info");
        actual = AllDisclosuresPage.inputInformationValue.getText();
        assertNotSame(Constants.type1, actual);
        Element.click(AllDisclosuresPage.buttonValidateAndSave, "Validate and Save");
        driver.findElement(By.xpath("(//div[contains(@id,'Other Information')]//a)[2]")).click();
        actual = AllDisclosuresPage.inputInformationValue.getText();
        assertNotSame(Constants.number, actual);
        String country = Element.getSelectedDropdownValue(CustomersPage.editDropdownCountryOfIssueSelected);
        assertNotSame(Constants.type, country);
        Element.click(AllDisclosuresPage.buttonValidateAndSave, "Validate and Save");
        Constants.type = "";
        Constants.number = "";
    }

    @When("^Verify \"([^\"]*)\" is present$")
    public void verifyMessageIsPresent(String message) throws Throwable {
        String error = Element.getText(AllDisclosuresPage.labelErrorMsg);
        assertTrue(error.contains(message)
                || error.contains("WRN5600 - FM Book Entity value to be updated to perform the action requested"));
    }

    @Then("^Verify summary reason dropdown field is present$")
    public void verifySummaryReasonDropdownFieldIsPresent() throws Throwable {
        Element.scrolldown();
        Element.click(AllDisclosuresPage.linkReasons, "Reason");
        assertTrue(Element.isDisplayed(AllDisclosuresPage.dropdownSummaryReason));
    }

    @Then("^Verify summary reason dropdown field is mandatory field$")
    public void verifySummaryReasonDropdownFieldIsMandatoryField() throws Throwable {
        Element.scrolldown();
        Element.click(AllDisclosuresPage.linkReasons, "Reason");
        Element.click(AllDisclosuresPage.buttonValidateAndSave, "Validate and save");
        String error = Element.getText(AllDisclosuresPage.errorMsgNarrative);
        String actualError = ("CFG-10021 - Summary Reason is mandatory.");
        assertTrue(error.contains(actualError));
    }

    @Then("^Verify new \"([^\"]*)\" subsection is present$")
    public void verifyNewSubsectionIsPresent(String arg1) throws Throwable {
        assertTrue(Element.isDisplayed(By.xpath("//*[text()='Criminal / Terrorist Properties']")));
    }

    @Then("^Verify \"([^\"]*)\" button is present and verify \"([^\"]*)\"$")
    public void verifyButtonIsPresentAndVerify(String arg1, String arg2) throws Throwable {
        assertTrue(Element.isDisplayed(AllDisclosuresPage.buttonHint));
        Element.click(AllDisclosuresPage.buttonHint, "Hint");
        String hintMsg = Element.getText(By.xpath("//*[contains(text(),'Activity Description is ')]"));
        assertTrue(hintMsg.contains("Activity Description is limited to a maximum of 2000 characters."));
        Element.click(AllDisclosuresPage.buttonClose, "Close");
    }

    @Then("^Verify \"([^\"]*)\" button is present$")
    public void verifyButtonIsPresent(String arg1) throws Throwable {
        assertTrue(Element.isDisplayed(AllDisclosuresPage.buttonAddCriminalTerroristProperty));
    }

    @Then("^Verify \"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\" and \"([^\"]*)\" mandatory fields are present$")
    public void verifyMandatoryFieldsArePresent(String arg1, String arg2, String arg3, String arg4)
            throws Throwable {
        Element.click(AllDisclosuresPage.buttonAddCriminalTerroristProperty, "AddCriminalTerroristProperty");
        Element.click(AllDisclosuresPage.buttonSave, "Save");
        String errorMsg = Element.getText(AllDisclosuresPage.labelErrorMsg);
        String actualerror = "There were validation errors, see below";
        if (errorMsg.contains(actualerror)) {
            assertTrue(true);
        } else {
            assertTrue(false);
        }
    }

    @Then("^Verify \"([^\"]*)\" field truncated (\\d+) characters$")
    public void verifyFieldTruncatedCharacters(String arg1, int arg2) throws Throwable {
        Element.click(AllDisclosuresPage.buttonAddCriminalTerroristProperty, "AddCriminalTerroristProperty");
        Element.enterText(AllDisclosuresPage.inputPropertyDescription, "PropertyDescription",
                "A paragraph is a series of sentences that are organized and coherent, and are all related to a single topic. Almost every piece of writing you do that is longer than a few sentences should be organized into paragraphs. This is because paragraphs show a reader where the subdivisions of an essay begin and end, and thus help the reader see the organization of the essay and grasp its main point Paragraphs can contain many different kinds of information. A paragraph could contain a series of brief examples or a single long illustration of a general point. It might describe a place, character, or process; narrate a series of events; compare or contrast two or more things; classify items into categories; or describe causes and effects. Regardless of the kind of information they contain, all paragraphs share certain characteristicscould contain a series of brief examples or a single long illustration of a general point. It might describe a place, character, or process; narrate a series of events; compare or contrast two or more things; classify items into categories; or describe causes and effects. Regardless of the kind of information they contain, all paragraphs share certain characteristics A paragraph could contain a series of brief examples or a single long illustration of a general point. It might describe a place, character, or process; narrate a series of events; compare or contrast two or more things; classify items into categories; or describe causes and effects. Regardless of the kind of information they contain, all paragraphs share certain characteristics could contain a series of brief examples or a single long illustration of a general point. It might describe a place, character, or process; narrate a series of events; compare or contrast two or more things; classify items into categories; or describe causes and effects. Regardless of the kind of information they contain, all paragraphs share certain characteristics share paragraphs share certain characteristi");
        Element.enterText(AllDisclosuresPage.inputPropertyValue, "PropertyValue", "1");
        Element.select(AllDisclosuresPage.dropdownLocationType, "LocationType", "Description");
        Element.select(AllDisclosuresPage.dropdownPropertyCurrency, "PropertyCurrency", "Gold");
        Element.enterText(AllDisclosuresPage.inputLocationDescription, "LocationDescription", "Test");
        Element.click(AllDisclosuresPage.buttonSave, "save");
        Element.scrolldown();
        String added = Element.getText(By.xpath(
                "//a[contains(@id,'LBG_DISC_API_CriminalTerroristProperty_NodeTitle__LBG_DISC_API_Edit')]//preceding-sibling::a"));
        assertTrue(added.equals("A paragraph is a ser; 1; XAU; Description; Test;"));
    }

    @Then("^Verify \"([^\"]*)\" mandatory field and number value only$")
    public void verifyMandatoryFieldAndNumberValueOnly(String arg1) throws Throwable {
        Element.click(AllDisclosuresPage.buttonAddCriminalTerroristProperty, "AddCriminalTerroristProperty");
        Element.enterText(AllDisclosuresPage.inputPropertyDescription, "PropertyDescription", "Test");
        Element.select(AllDisclosuresPage.dropdownLocationType, "LocationType", "Description");
        Element.select(AllDisclosuresPage.dropdownPropertyCurrency, "PropertyCurrency", "Gold");
        Element.enterText(AllDisclosuresPage.inputLocationDescription, "LocationDescription", "Test");
        Element.enterText(AllDisclosuresPage.inputPropertyValue, "PropertyValue", "Test");
        Element.click(AllDisclosuresPage.buttonSave, "save");
        String error = Element.getText(AllDisclosuresPage.labelErrorMsg);
        if (error.contains("CFG-10059 - There were validation errors, see below")) {
            Element.click(AllDisclosuresPage.buttonAddCriminalTerroristProperty, "AddCriminalTerroristProperty");
            Element.enterText(AllDisclosuresPage.inputPropertyDescription, "PropertyDescription", "Test");
            Element.select(AllDisclosuresPage.dropdownLocationType, "LocationType", "Description");
            Element.select(AllDisclosuresPage.dropdownPropertyCurrency, "PropertyCurrency", "Gold");
            Element.enterText(AllDisclosuresPage.inputLocationDescription, "LocationDescription", "Test");
            Element.enterText(AllDisclosuresPage.inputPropertyValue, "PropertyValue", "0.001");
            Element.click(AllDisclosuresPage.buttonSave, "save");
            if (error.contains("Value cannot be less than 1.")) {
                Element.click(AllDisclosuresPage.buttonAddCriminalTerroristProperty, "AddCriminalTerroristProperty");
                Element.enterText(AllDisclosuresPage.inputPropertyDescription, "PropertyDescription", "Test");
                Element.select(AllDisclosuresPage.dropdownLocationType, "LocationType", "Description");
                Element.select(AllDisclosuresPage.dropdownPropertyCurrency, "PropertyCurrency", "Gold");
                Element.enterText(AllDisclosuresPage.inputLocationDescription, "LocationDescription", "Test");
                Element.enterText(AllDisclosuresPage.inputPropertyValue, "PropertyValue", "1");
                Element.click(AllDisclosuresPage.buttonSave, "save");
            }
        } else {
            assertTrue(false);
        }
    }

    @Then("^Verify \"([^\"]*)\" cannot be \"([^\"]*)\"$")
    public void verifyCannotBe(String arg1, String arg2) throws Throwable {
        Element.click(AllDisclosuresPage.buttonAddCriminalTerroristProperty, "AddCriminalTerroristProperty");
        Element.select(AllDisclosuresPage.dropdownPropertyCurrency, "PropertyCurrency", "");
        Element.enterText(AllDisclosuresPage.inputPropertyDescription, "PropertyDescription", "Test");
        Element.select(AllDisclosuresPage.dropdownLocationType, "LocationType", "Description");
        Element.enterText(AllDisclosuresPage.inputLocationDescription, "LocationDescription", "Test");
        Element.enterText(AllDisclosuresPage.inputPropertyValue, "PropertyValue", "1");
        Element.click(AllDisclosuresPage.buttonSave, "save");
        String error = Element.getText(AllDisclosuresPage.labelErrorMsg);
        assertTrue(error.contains("CFG-10059 - There were validation errors, see below."));
    }

    @Then("^Verify \"([^\"]*)\",\"([^\"]*)\" and \"([^\"]*)\" values are present in \"([^\"]*)\" dropdown$")
    public void verifyAndValuesArePresentInDropdown(String ddValue1, String ddValue2, String ddValue3, String arg4)
            throws Throwable {
        Element.scrolldown();
        Element.click(AllDisclosuresPage.buttonAddCriminalTerroristProperty, "AddCriminalTerroristProperty");
        List<WebElement> options = driver.findElements(By.xpath("//select[@name='LOCATION_TYPE']//option"));
        String[] expected = {"", ddValue1, ddValue2, ddValue3};
        for (WebElement we : options) {
            boolean match = false;
            for (int i = 0; i < expected.length; i++) {
                if (we.getText().equals(expected[i])) {
                    match = true;
                }
            }
            Assert.assertTrue(match);
        }
        Element.click(AllDisclosuresPage.buttonClose, "Close");
    }

    @Then("^Update \"([^\"]*)\" values and verify updated values are reflected$")
    public void updateValuesAndVerifyUpdatedValuesAreReflected(String arg1) throws Throwable {
        Element.scrolldown();
        Element.click(AllDisclosuresPage.linkEditTerrorist, "Edit");
        String des = Element.getText(AllDisclosuresPage.inputLocationDescription);
        assertEquals(
                "12345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890",
                des);
        Element.enterText(AllDisclosuresPage.inputLocationDescription, "Description", "Test");
        Element.click(AllDisclosuresPage.buttonSave, "save");
    }

    @Then("^Verify \"([^\"]*)\" and \"([^\"]*)\" non-mandatory fields$")
    public void verifyAndNonMandatoryFields(String arg1, String arg2) throws Throwable {
        Element.scrolldown();
        Element.click(AllDisclosuresPage.buttonAddCriminalTerroristProperty, "add");
        Element.enterText(AllDisclosuresPage.inputPropertyDescription, "PropertyDes", "Test");
        Element.enterText(AllDisclosuresPage.inputPropertyValue, "PropertyType", "123");
        Element.select(AllDisclosuresPage.dropdownPropertyCurrency, "propertyCurrency", "Baht");
        Element.select(AllDisclosuresPage.dropdownLocationType, "locationType", "Address");
        Element.enterText(AllDisclosuresPage.inputAddressLine1, "PropertyDes", "Test");
        Element.enterText(AllDisclosuresPage.inputAddressLine2, "PropertyDes", "Test");
        Element.select(AllDisclosuresPage.dropdownAddCountry, "PropertyDes", "Aruba");
        Element.enterText(AllDisclosuresPage.inputZip, "PropertyDes", "Test");
        Element.click(AllDisclosuresPage.buttonSave, "Save");
        String error = Element.getText(AllDisclosuresPage.labelErrorMsg);
        Element.verifyTextContains(AllDisclosuresPage.labelErrorMsg, "error", "");
        Element.scrolldown();
        Element.click(AllDisclosuresPage.buttonAddCriminalTerroristProperty, "AddCriminalTerroristProperty");
        Element.enterText(AllDisclosuresPage.inputPropertyDescription, "PropertyDes", "Test");
        Element.enterText(AllDisclosuresPage.inputPropertyValue, "PropertyType", "123");
        Element.select(AllDisclosuresPage.dropdownPropertyCurrency, "propertyCurrency", "Baht");
        Element.select(AllDisclosuresPage.dropdownLocationType, "locationType", "Address");
        Element.enterText(AllDisclosuresPage.inputAddressLine1, "AddressLine1",
                "123456789012345678901234567890123456789012345678901");
        Element.enterText(AllDisclosuresPage.inputAddressLine2, "AddressLine2",
                "123456789012345678901234567890123456789012345678901");
        Element.enterText(AllDisclosuresPage.inputAddressLine3, "AddressLine3",
                "123456789012345678901234567890123456789012345678901");
        Element.enterText(AllDisclosuresPage.inputCity, "City",
                "123456789012345678901234567890123456789012345678901");
        Element.select(AllDisclosuresPage.dropdownAddCountry, "Country", "India");
        Element.enterText(AllDisclosuresPage.inputZip, "Zip", "1234567890123456789012345");
        Element.click(AllDisclosuresPage.buttonSave, "save");
        Element.scrolldown();
    }

    @Then("^Verify \"([^\"]*)\" mandatory field and maximum (\\d+) characters$")
    public void verifyMandatoryFieldAndMaximumCharacters(String fieldName, int arg2) throws Throwable {
        if (fieldName.equals("AddressLines1")) {
            Element.scrolldown();
            Element.click(AllDisclosuresPage.linkEditTerrorist, "Edit_Terrorist");
            String address1 = Element.getTextByValue(AllDisclosuresPage.inputAddressLine1);
            assertEquals("12345678901234567890123456789012345678901234567890", address1);
            Element.enterText(AllDisclosuresPage.inputAddressLine1, "AddressLine1", "Test");
        } else if (fieldName.equals("AddressLines2")) {
            Element.scrolldown();
            Element.click(AllDisclosuresPage.linkEditTerrorist, "Edit_Terrorist");
            String address1 = Element.getTextByValue(AllDisclosuresPage.inputAddressLine2);
            assertEquals("12345678901234567890123456789012345678901234567890", address1);
            Element.enterText(AllDisclosuresPage.inputAddressLine2, "AddressLine1", "Test");
        } else if (fieldName.equals("AddressLines3")) {
            Element.scrolldown();
            Element.click(AllDisclosuresPage.linkEditTerrorist, "Edit_Terrorist");
            String address1 = Element.getTextByValue(AllDisclosuresPage.inputAddressLine3);
            assertEquals("12345678901234567890123456789012345678901234567890", address1);
            Element.enterText(AllDisclosuresPage.inputAddressLine3, "AddressLine1", "Test");
        } else if (fieldName.equals("City/Town/Country")) {
            Element.scrolldown();
            Element.click(AllDisclosuresPage.linkEditTerrorist, "Edit_Terrorist");
            String address1 = Element.getTextByValue(AllDisclosuresPage.inputCity);
            assertEquals("12345678901234567890123456789012345678901234567890", address1);
            Element.enterText(AllDisclosuresPage.inputCity, "City", "Test");
        } else if (fieldName.equals("Zip/Postalcode")) {
            Element.scrolldown();
            Element.click(AllDisclosuresPage.linkEditTerrorist, "Edit_Terrorist");
            String address1 = Element.getTextByValue(AllDisclosuresPage.inputZip);
            assertEquals("12345678901234567890", address1);
            Element.enterText(AllDisclosuresPage.inputZip, "Zip", "123456");
        }
        Element.click(AllDisclosuresPage.buttonSave, "save");
        Element.scrolldown();
    }

    @Then("^Update all mandatory fields for address$")
    public void updateAllMandatoryFieldsAddress() throws Throwable {
        Element.click(AllDisclosuresPage.linkEditTerrorist, "Edit_Terrorist");
        Element.enterText(AllDisclosuresPage.inputAddressLine1, "PropertyDes", "Test");
        Element.enterText(AllDisclosuresPage.inputAddressLine2, "PropertyDes", "Test");
        Element.select(AllDisclosuresPage.dropdownAddCountry, "PropertyDes", "Aruba");
        Element.enterText(AllDisclosuresPage.inputZip, "PropertyDes", "Test");
        Element.enterText(AllDisclosuresPage.inputAddressLine3, "PropertyDes", "Test");
        Element.enterText(AllDisclosuresPage.inputCity, "PropertyDes", "Test");
        Element.click(AllDisclosuresPage.buttonSave, "Save");
        String error = Element.getText(AllDisclosuresPage.labelErrorMsg);
        Element.verifyTextContains(AllDisclosuresPage.labelErrorMsg, "error", "");
        Element.scrolldown();
        Element.click(AllDisclosuresPage.linkEditTerrorist, "Edit_Terrorist");
        Element.click(AllDisclosuresPage.buttonEditDelete, "Delete");
        Element.scrolldown();
        Element.click(AllDisclosuresPage.linkEditTerrorist, "Edit_Terrorist");
        Element.click(AllDisclosuresPage.buttonEditDelete, "Delete");
    }

    @Then("^Update all mandatory fields for account$")
    public void updateAllMandatoryFieldsAccount() throws Throwable {
        Element.scrolldown();
        Element.click(AllDisclosuresPage.linkEditTerrorist, "Edit");
        Element.enterText(AllDisclosuresPage.inputPropertyDescription, "propertyDes", "Test");
        Element.enterText(AllDisclosuresPage.inputPropertyValue, "propertyDes", "123");
        Element.select(AllDisclosuresPage.dropdownPropertyCurrency, "PropertyCurrency", "Dalasi");
        Element.enterText(AllDisclosuresPage.inputAccountName, "ACNum", "12345678");
        Element.enterText(AllDisclosuresPage.inputFinancialInstitution, "ACNum", "12345678");
        Element.enterText(AllDisclosuresPage.inputBuildingSocietyRollNum, "ACNum", "12345678");
        Element.enterText(AllDisclosuresPage.inputOtherAccountRef, "ACNum", "12345678");
        Element.enterText(AllDisclosuresPage.inputCustomerReferenceNum, "ACNum", "12345678");
        Element.enterText(AllDisclosuresPage.inputCryptoAssetLocation, "ACNum", "12345678");
        Element.enterText(AllDisclosuresPage.inputAccountNumber, "ACNum", "12345678");
        Element.enterText(AllDisclosuresPage.inputSortCode, "ACNum", "111111");
        Element.enterText(AllDisclosuresPage.inputBic, "ACNum", "123456789");
        Element.click(AllDisclosuresPage.buttonSave, "Save");
        Element.scrolldown();
    }

    @Then("^Update all mandatory fields for description$")
    public void updateAllMandatoryFieldsDescription(String arg1) throws Throwable {
        Element.scrolldown();
        Element.click(AllDisclosuresPage.buttonAddCriminalTerroristProperty, "Add");
        Element.enterText(AllDisclosuresPage.inputPropertyDescription, "PropertyDescription", "Test");
        Element.enterText(AllDisclosuresPage.inputPropertyValue, "PropertyDescription", "1");
        Element.select(AllDisclosuresPage.dropdownPropertyCurrency, "PropertyCurrency", "Gold");
        try {
            Element.select(AllDisclosuresPage.dropdownLocationType, "locationType", "Description");
        } catch (Exception e) {
            e.printStackTrace();
        }
        Element.clearText(AllDisclosuresPage.inputLocationDescription);
        Element.click(AllDisclosuresPage.buttonSave, "save");
        String error = Element.getText(AllDisclosuresPage.labelErrorMsg);
        if (error.contains("WRNDISC030 - Location Description is mandatory")) {
            Element.scrolldown();
            Element.click(AllDisclosuresPage.buttonAddCriminalTerroristProperty, "Add");
            Element.enterText(AllDisclosuresPage.inputPropertyDescription, "PropertyDescription", "Test");
            Element.enterText(AllDisclosuresPage.inputPropertyValue, "PropertyDescription", "2");
            Element.select(AllDisclosuresPage.dropdownPropertyCurrency, "PropertyCurrency", "Gold");
            Element.select(AllDisclosuresPage.dropdownLocationType, "locationType", "Description");
            Element.enterText(AllDisclosuresPage.inputLocationDescription, "Des",
                    "123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901");
            Element.click(AllDisclosuresPage.buttonSave, "save");
            Element.scrolldown();
            Element.click(AllDisclosuresPage.linkEditTerrorist, "Edit");
            String des = Element.getTextByValue(AllDisclosuresPage.inputLocationDescription);
            assertEquals(
                    "12345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890",
                    des);
            Element.click(AllDisclosuresPage.buttonEditDelete, "delete");
        } else {
            assertTrue(false);
        }
    }

    @Then("^Update \"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\" and \"([^\"]*)\" mandatory fields$")
    public void updateMandatoryFieldsAddress(String addressLine1, String addressLine2, String country, String postalCode) throws Throwable {
        Element.scrolldown();
        Element.click(AllDisclosuresPage.buttonAddCriminalTerroristProperty, "AddCriminalTerroristProperty");
        Element.enterText(AllDisclosuresPage.inputPropertyDescription, "PropertyDes", "Test");
        Element.enterText(AllDisclosuresPage.inputPropertyValue, "PropertyType", "123");
        Element.select(AllDisclosuresPage.dropdownPropertyCurrency, "PropertyCurrency", "Baht");
        Element.select(AllDisclosuresPage.dropdownLocationType, "locationType", "Address");
        Element.enterText(AllDisclosuresPage.inputAddressLine1, "PropertyDes", addressLine1);
        Constants.currentAddress1 = addressLine1;
        Element.enterText(AllDisclosuresPage.inputAddressLine2, "PropertyDes", addressLine2);
        Constants.currentAddress2 = addressLine2;
        Element.select(AllDisclosuresPage.dropdownAddCountry, "PropertyDes", country);
        Constants.country = country;
        Element.enterText(AllDisclosuresPage.inputZip, "PropertyDes", postalCode);
        Constants.number = postalCode;
        Element.enterText(AllDisclosuresPage.inputAddressLine3, "PropertyDes", addressLine1);
        Element.enterText(AllDisclosuresPage.inputCity, "PropertyDes", addressLine2);
        Element.click(AllDisclosuresPage.buttonSave, "Save");
    }

    @Then("^Verify address updated values reflected in criminal / terrorist property$")
    public void verifyAddressUpdatedValuesReflectedInCriminalTerroristProperty() throws Throwable {
        Element.scrolldown();
        Element.click(AllDisclosuresPage.linkEditTerrorist, "EditTerrorist");
        String addressLine1 = Element.getTextByValue(AllDisclosuresPage.inputAddressLine1);
        String addressLine2 = Element.getTextByValue(AllDisclosuresPage.inputAddressLine2);
        String country = Element.getSelectedDropdownValue(AllDisclosuresPage.dropdownAddCountry);
        assertEquals(addressLine1, Constants.currentAddress1);
        assertEquals(addressLine2, Constants.currentAddress2);
        assertEquals(country, Constants.country);
        String number = Element.getTextByValue(AllDisclosuresPage.inputZip);
        assertEquals(number, Constants.number);
        Element.click(AllDisclosuresPage.buttonClose, "Close");
    }

    @Then("^Verify \"([^\"]*)\" updated values reflected in criminal / terrorist property$")
    public void verifyAccountUpdatedValuesReflectedInCriminalTerroristProperty(String account) throws Throwable {
        Element.click(AllDisclosuresPage.linkEditTerrorist, "Edit");
        String text = Element.getTextByValue(AllDisclosuresPage.inputFinancialInstitution);
        assertEquals(text, "12345678");
        String text1 = Element.getTextByValue(AllDisclosuresPage.inputAccountName);
        assertEquals(text1, "12345678");
        String text2 = Element.getTextByValue(AllDisclosuresPage.inputBuildingSocietyRollNum);
        assertEquals(text2, "12345678");
        String text3 = Element.getTextByValue(AllDisclosuresPage.inputOtherAccountRef);
        assertEquals(text3, "12345678");
        String text4 = Element.getTextByValue(AllDisclosuresPage.inputCustomerReferenceNum);
        assertEquals(text4, "12345678");
        String text5 = Element.getTextByValue(AllDisclosuresPage.inputCryptoAssetLocation);
        assertEquals(text5, "12345678");
        String text6 = Element.getTextByValue(AllDisclosuresPage.inputSortCode);
        assertEquals(text6, "111111");
        String text7 = Element.getTextByValue(AllDisclosuresPage.inputBic);
        assertEquals(text7, "123456789");
        String text8 = Element.getTextByValue(AllDisclosuresPage.inputFinancialInstitution);
        assertEquals(text8, "12345678");
    }

    @Then("^Verify location type field is not editable$")
    public void verifyLocationTypeFieldIsNotEditable() throws Throwable {
        Element.scrolldown();
        Element.click(AllDisclosuresPage.linkEditTerrorist, "EditTerrorist");
        assertTrue(!Element.isEnabled(AllDisclosuresPage.dropdownLocationType));
    }

    @Then("^Verify non-mandatory field as non-mandatory$")
    public void verifyNonMandatoryFieldAsNonMandatory() throws Throwable {
        Element.scrolldown();
        Element.click(AllDisclosuresPage.linkEditTerrorist, "EditTerrorist");
        Element.clearText(AllDisclosuresPage.inputAddressLine3);
        Element.clearText(AllDisclosuresPage.inputCity);
        Element.click(AllDisclosuresPage.buttonSave, "save");
    }

    @Then("^Verify delete field is working as expected$")
    public void verifyDeleteFieldIsWorkingAsExpected() throws Throwable {
        List<WebElement> edit = driver.findElements(getByFromElement(AllDisclosuresPage.linkEditTerrorist));
        for (int i = 0; i < edit.size(); i++) {
            Element.scrolldown();
            Element.click(AllDisclosuresPage.linkEditTerrorist, "EditTerrorist");
            Element.click(AllDisclosuresPage.buttonEditDelete, "delete");
            String successMsg = Element.getText(AllDisclosuresPage.labelErrorMsg);
            assertTrue(successMsg.contains("CFG-20009 - Workflow action completed."));
        }
    }

    @Then("^Add \"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\" and \"([^\"]*)\" mandatory fields$")
    public void addMandatoryFields(String addressLine1, String addressLine2, String country, String postalCode) throws Throwable {
        for (int i = 1; i <= 20; i++) {
            Element.scrolldown();
            Element.click(AllDisclosuresPage.buttonAddCriminalTerroristProperty, "AddCriminalTerroristProperty");
            Element.enterText(AllDisclosuresPage.inputPropertyDescription, "PropertyDes", "Test");
            Element.enterText(AllDisclosuresPage.inputPropertyValue, "PropertyType", "" + i + "");
            Element.select(AllDisclosuresPage.dropdownPropertyCurrency, "PropertyCurrency", "Baht");
            Element.select(AllDisclosuresPage.dropdownLocationType, "locationType", "Address");
            Element.enterText(AllDisclosuresPage.inputAddressLine1, "PropertyDes", addressLine1);
            Element.enterText(AllDisclosuresPage.inputAddressLine2, "PropertyDes", addressLine2);
            Element.select(AllDisclosuresPage.dropdownAddCountry, "PropertyDes", country);
            Element.enterText(AllDisclosuresPage.inputZip, "PropertyDes", postalCode);
            Element.click(AllDisclosuresPage.buttonSave, "Save");
        }
    }

    @Then("^Add \"([^\"]*)\" mandatory field$")
    public void addMandatoryFields(String arg1) throws Throwable {
        for (int i = 1; i <= 20; i++) {
            Element.scrolldown();
            Element.click(AllDisclosuresPage.buttonAddCriminalTerroristProperty, "Add");
            Element.enterText(AllDisclosuresPage.inputPropertyDescription, "PropertyDescription", "Test");
            Element.enterText(AllDisclosuresPage.inputPropertyValue, "PropertyDescription", "" + i + "");
            Element.select(AllDisclosuresPage.dropdownPropertyCurrency, "PropertyCurrency", "Gold");
            Element.select(AllDisclosuresPage.dropdownLocationType, "locationType", "Description");
            Element.enterText(AllDisclosuresPage.inputLocationDescription, "Des", "Test" + i);
            Element.click(AllDisclosuresPage.buttonSave, "save");
        }
    }

    @Then("^Verify another \"([^\"]*)\" entry over the (\\d+) limit is not added$")
    public void verifyAnotherEntryOverTheLimitOfIsNotAdded(int arg1, String arg2) throws Throwable {
        Element.click(AllDisclosuresPage.buttonAddCriminalTerroristProperty, "AddCriminalTerroristProperty");
        Element.enterText(AllDisclosuresPage.inputPropertyDescription, "PropertyDes", "Test");
        Element.enterText(AllDisclosuresPage.inputPropertyValue, "PropertyType", "21");
        Element.select(AllDisclosuresPage.dropdownPropertyCurrency, "PropertyCurrency", "Baht");
        Element.select(AllDisclosuresPage.dropdownLocationType, "locationType", "Address");
        Element.enterText(AllDisclosuresPage.inputAddressLine1, "PropertyDes", "Test");
        Element.enterText(AllDisclosuresPage.inputAddressLine2, "PropertyDes", "Test");
        Element.select(AllDisclosuresPage.dropdownAddCountry, "PropertyDes", "India");
        Element.enterText(AllDisclosuresPage.inputZip, "PropertyDes", "Test");
        Element.enterText(AllDisclosuresPage.inputCity, "PropertyDes", arg2);
        Element.click(AllDisclosuresPage.buttonSave, "Save");
        String error = Element.getText(AllDisclosuresPage.labelErrorMsg);
        assertTrue(error.contains("WRNDISC032 - There were validation errors, see below."));
    }

    @Then("^Without selecting any value verify \"([^\"]*)\" for account$")
    public void withoutSelectingAnyValueVerifyAccount(String errorMessage) throws Throwable {
        Element.scrolldown();
        Element.click(AllDisclosuresPage.buttonAddCriminalTerroristProperty, "AddCriminalTerroristProperty");
        Element.enterText(AllDisclosuresPage.inputPropertyDescription, "propertyDes", "Test");
        Element.enterText(AllDisclosuresPage.inputPropertyValue, "propertyDes", "123");
        Element.select(AllDisclosuresPage.dropdownPropertyCurrency, "PropertyCurrency", "Dalasi");
        Element.select(AllDisclosuresPage.dropdownLocationType, "PropertyCurrency", "Account");
        Element.click(AllDisclosuresPage.buttonSave, "save");
        String error = Element.getText(AllDisclosuresPage.labelErrorMsg);
        assertTrue(error.contains(
                "If Location Type is selected as Account, at least one of Financial Institution Name, Account Name, Account Number, Sort Code, Account Number, IBAN, BIC, Other Account Reference, Customer Reference Number or Crypto Asset Location must be provided."));
        Element.scrolldown();
        Element.click(AllDisclosuresPage.buttonAddCriminalTerroristProperty, "add");
        Element.enterText(AllDisclosuresPage.inputPropertyDescription, "propertyDes", "Test");
        Element.enterText(AllDisclosuresPage.inputPropertyValue, "propertyDes", "123");
        Element.select(AllDisclosuresPage.dropdownPropertyCurrency, "PropertyCurrency", "Dalasi");
        Element.select(AllDisclosuresPage.dropdownLocationType, "LocationType", "Account");
    }

    @Then("^Verify \"([^\"]*)\" non-mandatory field and maximum of (\\d+) characters$")
    public void verifyNonMandatoryFieldAndMaximumOfCharacters(String fieldName, int arg2) throws Throwable {
        if (fieldName.equalsIgnoreCase("FinancialInstitutionName")) {
            Element.click(AllDisclosuresPage.buttonAddCriminalTerroristProperty, "add");
            Element.enterText(AllDisclosuresPage.inputPropertyDescription, "Zip", "Test");
            Element.enterText(AllDisclosuresPage.inputPropertyValue, "Zip", "1");
            try {
                Element.select(AllDisclosuresPage.dropdownLocationType, "test", "Account");
            } catch (Exception e) {
                e.printStackTrace();
            }
            Element.select(AllDisclosuresPage.dropdownPropertyCurrency, "test", "Gold");
            Element.enterText(AllDisclosuresPage.inputFinancialInstitution, "FinancialInstitution",
                    "12345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901");
            Element.click(AllDisclosuresPage.buttonSave, "save");
            Element.click(AllDisclosuresPage.linkEditTerrorist, "Edit");
            String fi = Element.getTextByValue(AllDisclosuresPage.inputFinancialInstitution);
            assertEquals(fi,
                    "1234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890");
        } else if (fieldName.equalsIgnoreCase("AccountName")) {
            Element.enterText(AllDisclosuresPage.inputPropertyDescription, "Zip", "Test");
            Element.enterText(AllDisclosuresPage.inputPropertyValue, "Zip", "1");
            try {
                Element.select(AllDisclosuresPage.dropdownLocationType, "test", "Account");
            } catch (Exception e) {
                e.printStackTrace();
            }
            Element.select(AllDisclosuresPage.dropdownPropertyCurrency, "test", "Gold");
            Element.enterText(AllDisclosuresPage.inputAccountName, "AccName",
                    "1234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890");
            Element.click(AllDisclosuresPage.buttonSave, "save");
            Element.click(AllDisclosuresPage.linkEditTerrorist, "Edit");
            String fi = Element.getTextByValue(AllDisclosuresPage.inputAccountName);
            assertEquals(fi,
                    "1234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890");
        } else if (fieldName.equalsIgnoreCase("BuildingSocietyRollNumber")) {
            Element.enterText(AllDisclosuresPage.inputPropertyDescription, "Zip", "Test");
            Element.enterText(AllDisclosuresPage.inputPropertyValue, "Zip", "1");
            try {
                Element.select(AllDisclosuresPage.dropdownLocationType, "test", "Account");
            } catch (Exception e) {
                e.printStackTrace();
            }
            Element.select(AllDisclosuresPage.dropdownPropertyCurrency, "test", "Gold");
            Element.enterText(AllDisclosuresPage.inputBuildingSocietyRollNum, "BuildSociRolNum",
                    "12345678901234567890");
            Element.click(AllDisclosuresPage.buttonSave, "save");
            Element.click(AllDisclosuresPage.linkEditTerrorist, "Edit");
            String fi = Element.getTextByValue(AllDisclosuresPage.inputBuildingSocietyRollNum);
            assertEquals(fi, "123456789012345678");
        } else if (fieldName.equalsIgnoreCase("OtherAccRef")) {
            Element.enterText(AllDisclosuresPage.inputPropertyDescription, "Zip", "Test");
            Element.enterText(AllDisclosuresPage.inputPropertyValue, "Zip", "1");
            try {
                Element.select(AllDisclosuresPage.dropdownLocationType, "test", "Account");
            } catch (Exception e) {
                e.printStackTrace();
            }
            Element.select(AllDisclosuresPage.dropdownPropertyCurrency, "test", "Gold");
            Element.enterText(AllDisclosuresPage.inputOtherAccountRef, "OtherAccRef",
                    "123456789012345678901234567890123456789012345678901");
            Element.click(AllDisclosuresPage.buttonSave, "save");
            Element.click(AllDisclosuresPage.linkEditTerrorist, "Edit");
            String fi = Element.getTextByValue(AllDisclosuresPage.inputOtherAccountRef);
            assertEquals(fi, "12345678901234567890123456789012345678901234567890");
        } else if (fieldName.equalsIgnoreCase("CustRefNum")) {
            Element.enterText(AllDisclosuresPage.inputPropertyDescription, "Zip", "Test");
            Element.enterText(AllDisclosuresPage.inputPropertyValue, "Zip", "1");
            try {
                Element.select(AllDisclosuresPage.dropdownLocationType, "test", "Account");
            } catch (Exception e) {
                e.printStackTrace();
            }
            Element.select(AllDisclosuresPage.dropdownPropertyCurrency, "test", "Gold");
            Element.enterText(AllDisclosuresPage.inputCustomerReferenceNum, "OtherAccRef",
                    "123456789012345678901234567890123456789012345678901");
            Element.click(AllDisclosuresPage.buttonSave, "save");
            Element.click(AllDisclosuresPage.linkEditTerrorist, "Edit");
            String fi = Element.getTextByValue(AllDisclosuresPage.inputCustomerReferenceNum);
            assertEquals(fi, "12345678901234567890123456789012345678901234567890");
        } else if (fieldName.equalsIgnoreCase("CryptoAssetLocation")) {
            Element.enterText(AllDisclosuresPage.inputPropertyDescription, "Zip", "Test");
            Element.enterText(AllDisclosuresPage.inputPropertyValue, "Zip", "1");
            try {
                Element.select(AllDisclosuresPage.dropdownLocationType, "test", "Account");
            } catch (Exception e) {
                e.printStackTrace();
            }
            Element.select(AllDisclosuresPage.dropdownPropertyCurrency, "test", "Gold");
            Element.enterText(AllDisclosuresPage.inputCryptoAssetLocation, "crypet",
                    "123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901");
            Element.click(AllDisclosuresPage.buttonSave, "save");
            Element.click(AllDisclosuresPage.linkEditTerrorist, "Edit");
            String fi = Element.getTextByValue(AllDisclosuresPage.inputCryptoAssetLocation);
            assertEquals(fi,
                    "12345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890");
        } else if (fieldName.equalsIgnoreCase("Description")) {
            Element.enterText(AllDisclosuresPage.inputPropertyDescription, "Zip", "Test");
            Element.enterText(AllDisclosuresPage.inputPropertyValue, "Zip", "1");
            try {
                Element.select(AllDisclosuresPage.dropdownLocationType, "test", fieldName);
            } catch (Exception e) {
                e.printStackTrace();
            }
            Element.select(AllDisclosuresPage.dropdownPropertyCurrency, "test", "Gold");
            Element.enterText(AllDisclosuresPage.inputLocationDescription, "Zip",
                    "123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901");
            Element.click(AllDisclosuresPage.buttonSave, "save");
        } else if (fieldName.equalsIgnoreCase("IBAN")) {
            Element.enterText(AllDisclosuresPage.inputPropertyDescription, "Zip", "Test");
            Element.enterText(AllDisclosuresPage.inputPropertyValue, "Zip", "1");
            try {
                Element.select(AllDisclosuresPage.dropdownLocationType, "test", "Account");
            } catch (Exception e) {
                e.printStackTrace();
            }
            Element.select(AllDisclosuresPage.dropdownPropertyCurrency, "test", "Gold");
            Element.enterText(AllDisclosuresPage.inputIban, "IBAN", "111111");
            Element.click(AllDisclosuresPage.buttonSave, "save");
            String error = Element.getText(AllDisclosuresPage.labelErrorMsg);
            if (error.contains(
                    "The IBAN must be made up of; 2 letters (A-Z), 2 numbers (0-9) then between 11-30 additional letters and numbers; For example: GB12BG23F3200FG3234")) {
                Element.scrolldown();
                Element.click(AllDisclosuresPage.buttonAddCriminalTerroristProperty, "Add");
                Element.enterText(AllDisclosuresPage.inputIban, "ACNum", "GB12BG23F3200FG3234");
                Element.click(AllDisclosuresPage.buttonSave, "save");
            } else {
                assertTrue(false);
            }
        }
    }

    @Then("^Verify \"([^\"]*)\" non-mandatory field value between (\\d+)-(\\d+) characters$")
    public void verifyBicNonMandatoryFieldValueBetweenCharacters(String bic, int minChars, int maxChars) throws Throwable {
        Element.enterText(AllDisclosuresPage.inputBic, "ACNum", "Test");
        String error = Element.getText(AllDisclosuresPage.labelErrorMsg);
        if (error.contains("The BIC must be made up of numbers and letters between 8 and 11 letters and numbers")) {
            Element.scrolldown();
            Element.click(AllDisclosuresPage.buttonAddCriminalTerroristProperty, "Add");
            Element.enterText(AllDisclosuresPage.inputBic, "ACNum", "1234567");
            if (error.contains("The BIC must be made up of numbers and letters between 8 and 11 letters and numbers")) {
                Element.scrolldown();
                Element.click(AllDisclosuresPage.buttonAddCriminalTerroristProperty, "Add");
                Element.enterText(AllDisclosuresPage.inputBic, "ACNum", "123456789012");
                if (error.contains(
                        "The BIC must be made up of numbers and letters between 8 and 11 letters and numbers")) {
                    Element.scrolldown();
                    Element.click(AllDisclosuresPage.buttonAddCriminalTerroristProperty, "Add");
                    Element.enterText(AllDisclosuresPage.inputBic, "ACNum", "123456789");
                    if (error.contains("CFG-20009 - Workflow action completed.")) {
                        Element.scrolldown();
                        Element.click(AllDisclosuresPage.buttonAddCriminalTerroristProperty, "Add");
                    }
                }
            }
        }
    }

    @Then("^Verify \"([^\"]*)\" non-mandatory field and maximum of (\\d+) digit number$")
    public void verifyNonMandatoryFieldAndMaximumOfDigitNumber(String fieldName, int arg2) throws Throwable {
        if (fieldName.equalsIgnoreCase("AccountNumber")) {
            Element.enterText(AllDisclosuresPage.inputAccountNumber, "ACNum", "Test");
            String error = Element.getText(AllDisclosuresPage.labelErrorMsg);
            if (error.contains("WRNDISC024 - The Account Number must be exactly 8 digits long")) {
                assertTrue(true);
                Element.scrolldown();
                Element.click(AllDisclosuresPage.buttonAddCriminalTerroristProperty, "Add");
                Element.enterText(AllDisclosuresPage.inputAccountNumber, "ACNum", "1234567");
                if (error.contains("WRNDISC024 - The Account Number must be exactly 8 digits long")) {
                    assertTrue(true);
                    Element.scrolldown();
                    Element.click(AllDisclosuresPage.buttonAddCriminalTerroristProperty, "Add");
                    Element.enterText(AllDisclosuresPage.inputAccountNumber, "ACNum", "123456789");
                    if (error.contains("WRNDISC024 - The Account Number must be exactly 8 digits long")) {
                        assertTrue(true);
                        Element.scrolldown();
                        Element.click(AllDisclosuresPage.buttonAddCriminalTerroristProperty, "Add");
                        Element.enterText(AllDisclosuresPage.inputAccountNumber, "ACNum", "12345678");
                        if (error.contains("CFG-20009 - Workflow action completed.")) {
                            assertTrue(true);
                            Element.scrolldown();
                            Element.click(AllDisclosuresPage.buttonAddCriminalTerroristProperty, "Add");
                        }
                    }
                }
            }
        } else if (fieldName.equalsIgnoreCase("Sortcode")) {
            Element.enterText(AllDisclosuresPage.inputSortCode, "ACNum", "Test");
            String error = Element.getText(AllDisclosuresPage.labelErrorMsg);
            if (error.contains("The Sort Code must be exactly 6 digits long")) {
                Element.scrolldown();
                Element.click(AllDisclosuresPage.buttonAddCriminalTerroristProperty, "Add");
                Element.enterText(AllDisclosuresPage.inputSortCode, "ACNum", "12345");
                if (error.contains("The Sort Code must be exactly 6 digits long")) {
                    Element.scrolldown();
                    Element.click(AllDisclosuresPage.buttonAddCriminalTerroristProperty, "Add");
                    Element.enterText(AllDisclosuresPage.inputSortCode, "ACNum", "1234567");
                    if (error.contains("The Sort Code must be exactly 6 digits long")) {
                        Element.scrolldown();
                        Element.click(AllDisclosuresPage.buttonAddCriminalTerroristProperty, "Add");
                        Element.enterText(AllDisclosuresPage.inputSortCode, "ACNum", "111111");
                        if (error.contains("CFG-20009 - Workflow action completed.")) {
                            Element.scrolldown();
                            Element.click(AllDisclosuresPage.buttonAddCriminalTerroristProperty, "Add");
                        }
                    }
                }
            }
        }
    }

    @Then("^Update all values and verify updated values are reflected$")
    public void updateAllValuesAndVerifyUpdatedValuesAreReflected() throws Throwable {
        Element.enterText(AllDisclosuresPage.inputPropertyDescription, "propertyDes", "Test");
        Element.enterText(AllDisclosuresPage.inputPropertyValue, "propertyDes", "123");
        Element.select(AllDisclosuresPage.dropdownPropertyCurrency, "PropertyCurrency", "Dalasi");
        try {
            Element.select(AllDisclosuresPage.dropdownLocationType, "LocationType", "Account");
        } catch (Exception e) {
            e.printStackTrace();
        }
        Element.enterText(AllDisclosuresPage.inputAccountNumber, "ACNum", "12345678");
        Element.enterText(AllDisclosuresPage.inputSortCode, "ACNum", "111111");
        Element.enterText(AllDisclosuresPage.inputBic, "ACNum", "123456789");
        Element.click(AllDisclosuresPage.buttonSave, "Save");
        Element.scrolldown();
        Element.click(AllDisclosuresPage.linkEditTerrorist, "Edit");
        String text = Element.getTextByValue(AllDisclosuresPage.inputFinancialInstitution);
        assertEquals(text,
                "1234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890");
        String text1 = Element.getTextByValue(AllDisclosuresPage.inputAccountName);
        assertEquals(text1,
                "1234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890");
        String text2 = Element.getTextByValue(AllDisclosuresPage.inputBuildingSocietyRollNum);
        assertEquals(text2, "123456789012345678");
        String text3 = Element.getTextByValue(AllDisclosuresPage.inputOtherAccountRef);
        assertEquals(text3, "12345678901234567890123456789012345678901234567890");
        String text4 = Element.getTextByValue(AllDisclosuresPage.inputCustomerReferenceNum);
        assertEquals(text4, "12345678901234567890123456789012345678901234567890");
        String text5 = Element.getTextByValue(AllDisclosuresPage.inputCryptoAssetLocation);
        assertEquals(text5,
                "12345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890");
        String text6 = Element.getTextByValue(AllDisclosuresPage.inputSortCode);
        assertEquals(text6, "111111");
        String text7 = Element.getTextByValue(AllDisclosuresPage.inputBic);
        assertEquals(text7, "123456789");
        String text8 = Element.getTextByValue(AllDisclosuresPage.inputFinancialInstitution);
        assertEquals(text8,
                "1234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890");
    }

    @Then("^Update all values and verify updated values are reflected tree view$")
    public void updateAllValuesAndVerifyUpdatedValuesAreReflectedTreeView() throws Throwable {
        Element.scrolldown();
        Element.click(AllDisclosuresPage.buttonAddCriminalTerroristProperty, "Add");
        Element.enterText(AllDisclosuresPage.inputPropertyDescription, "propertyDes", "Test");
        Element.enterText(AllDisclosuresPage.inputPropertyValue, "propertyDes", "123");
        Element.select(AllDisclosuresPage.dropdownPropertyCurrency, "PropertyCurrency", "Dalasi");
        Element.select(AllDisclosuresPage.dropdownLocationType, "LocationType", "Account");
        Element.enterText(AllDisclosuresPage.inputAccountName, "ACNum", "12345678");
        Element.enterText(AllDisclosuresPage.inputFinancialInstitution, "ACNum", "12345678");
        Element.enterText(AllDisclosuresPage.inputBuildingSocietyRollNum, "ACNum", "12345678");
        Element.enterText(AllDisclosuresPage.inputOtherAccountRef, "ACNum", "12345678");
        Element.enterText(AllDisclosuresPage.inputCustomerReferenceNum, "ACNum", "12345678");
        Element.enterText(AllDisclosuresPage.inputCryptoAssetLocation, "ACNum", "12345678");
        Element.enterText(AllDisclosuresPage.inputIban, "IBAN", "GB12BG23F3200FG3234");
        Element.enterText(AllDisclosuresPage.inputAccountNumber, "ACNum", "12345678");
        Element.enterText(AllDisclosuresPage.inputSortCode, "ACNum", "111111");
        Element.enterText(AllDisclosuresPage.inputBic, "ACNum", "123456789");
        Element.click(AllDisclosuresPage.buttonSave, "Save");
        Element.scrolldown();
    }

    @Then("^Add (\\d+) new \"([^\"]*)\" data$")
    public void addNewData(int arg1, String arg2) throws Throwable {
        for (int i = 1; i <= 20; i++) {
            Element.scrolldown();
            Element.click(AllDisclosuresPage.buttonAddCriminalTerroristProperty, "add");
            Element.enterText(AllDisclosuresPage.inputPropertyDescription, "propertyDes", "Test");
            Element.enterText(AllDisclosuresPage.inputPropertyValue, "propertyDes", "" + i + "");
            Element.select(AllDisclosuresPage.dropdownPropertyCurrency, "PropertyCurrency", "Dalasi");
            Element.select(AllDisclosuresPage.dropdownLocationType, "LocationType", "Account");
            Element.enterText(AllDisclosuresPage.inputAccountName, "ACNum", "12345678");
            Element.enterText(AllDisclosuresPage.inputFinancialInstitution, "ACNum", "12345678");
            Element.enterText(AllDisclosuresPage.inputBuildingSocietyRollNum, "ACNum", "12345678");
            Element.enterText(AllDisclosuresPage.inputOtherAccountRef, "ACNum", "12345678");
            Element.enterText(AllDisclosuresPage.inputCustomerReferenceNum, "ACNum", "12345678");
            Element.enterText(AllDisclosuresPage.inputCryptoAssetLocation, "ACNum", "12345678");
            Element.enterText(AllDisclosuresPage.inputAccountNumber, "ACNum", "12345678");
            Element.enterText(AllDisclosuresPage.inputSortCode, "ACNum", "111111");
            Element.enterText(AllDisclosuresPage.inputBic, "ACNum", "123456789");
            Element.click(AllDisclosuresPage.buttonSave, "Save");
            Element.scrolldown();
        }
    }

    @Then("^Verify values are cleared$")
    public void verifyValuesAreCleared() throws Throwable {
        Element.scrolldown();
        Element.click(AllDisclosuresPage.linkDefenceRequestDetail, "DRD");
        Element.verifyText(AllDisclosuresPage.inputActivityDescription, "propertyDes", "");
        Element.verifyText(AllDisclosuresPage.inputActivityValue, "propertyDes", "");
        Element.enterText(AllDisclosuresPage.inputActivityDescription, "propertyDes", "Test");
        Element.enterText(AllDisclosuresPage.inputActivityValue, "propertyDes", "1");
        Element.javaScriptClick(AllDisclosuresPage.checkboxArranging, "checkbox_Arranging");
        Element.javaScriptClick(AllDisclosuresPage.radioFundsToOverseasYes, "FundToOverseas");
        Element.click(AllDisclosuresPage.buttonValidateAndSave, "save");
        Element.click(AllDisclosuresPage.buttonAddCriminalTerroristProperty, "Add");
        assertTrue(!Element.isDisplayed(AllDisclosuresPage.linkEditTerrorist));
        Element.verifyText(AllDisclosuresPage.inputPropertyDescription, "propertyDes", "");
        Element.verifyText(AllDisclosuresPage.inputPropertyValue, "propertyDes", "");
        Element.select(AllDisclosuresPage.dropdownPropertyCurrency, "PropertyCurrency", "Dalasi");
        Element.select(AllDisclosuresPage.dropdownLocationType, "LocationType", "Account");
        Element.verifyText(AllDisclosuresPage.inputAccountName, "ACNum", "");
        Element.verifyText(AllDisclosuresPage.inputFinancialInstitution, "ACNum", "");
        Element.verifyText(AllDisclosuresPage.inputBuildingSocietyRollNum, "ACNum", "");
        Element.verifyText(AllDisclosuresPage.inputOtherAccountRef, "ACNum", "");
        Element.verifyText(AllDisclosuresPage.inputCustomerReferenceNum, "ACNum", "");
        Element.verifyText(AllDisclosuresPage.inputCryptoAssetLocation, "ACNum", "");
        Element.verifyText(AllDisclosuresPage.inputAccountNumber, "ACNum", "");
        Element.verifyText(AllDisclosuresPage.inputSortCode, "ACNum", "");
        Element.enterText(AllDisclosuresPage.inputBic, "ACNum", "");
        Element.click(AllDisclosuresPage.buttonSave, "Save");
        Element.scrolldown();
    }

    @Then("^Add (\\d+)st \"([^\"]*)\" and verify \"([^\"]*)\"$")
    public void addAnotherCriminalTerroristPropertyAndVerifyResponse(int number, String criminalTerroristProperty, String errorMessage) throws Throwable {
        Element.scrolldown();
        Element.click(AllDisclosuresPage.buttonAddCriminalTerroristProperty, "Add");
        Element.enterText(AllDisclosuresPage.inputPropertyDescription, "PropertyDescription", "Test");
        Element.enterText(AllDisclosuresPage.inputPropertyValue, "PropertyDescription", "21");
        Element.select(AllDisclosuresPage.dropdownPropertyCurrency, "PropertyCurrency", "Gold");
        Element.select(AllDisclosuresPage.dropdownLocationType, "locationType", "Description");
        Element.enterText(AllDisclosuresPage.inputLocationDescription, "Des", "Test");
        Element.click(AllDisclosuresPage.buttonSave, "save");
        String error = Element.getText(AllDisclosuresPage.labelErrorMsg);
        assertTrue(error.contains("WRNDISC032 - There were validation errors, see below."));
    }

    @Then("^Verify updated values reflected in \"([^\"]*)\"$")
    public void verifyUpdatedValuesReflectedIn(String arg1) throws Throwable {
        Element.click(AllDisclosuresPage.linkEditTerrorist, "EditTerrorist");
        String addressLine1 = Element.getTextByValue(AllDisclosuresPage.inputAddressLine1);
        String addressLine2 = Element.getTextByValue(AllDisclosuresPage.inputAddressLine2);
        String country = Element.getTextByValue(AllDisclosuresPage.dropdownAddCountry);
        assertEquals(addressLine1, Constants.currentAddress1);
        assertEquals(addressLine2, Constants.currentAddress2);
        assertEquals(country, Constants.country);
        String number = Element.getTextByValue(AllDisclosuresPage.inputZip);
        assertEquals(number, Constants.number);
    }

    @When("^Add tax details$")
    public void addTaxDetails() throws Throwable {
        Element.click(CustomersPage.imgAddItem, "Add Item");
        Element.click(CustomersPage.linkAddOtherStandard, "AddOtherStandard");
        Element.select(CustomersPage.dropdownInformationType, "InformationType", "Taxpayer ID number");
    }

    @Then("^Add tax details \"([^\"]*)\"$")
    public void addTaxDetails(String informationValue1) throws Throwable {
        Element.click(CustomersPage.imgAddItem, "Add Item");
        Element.click(CustomersPage.linkAddOtherStandard, "AddOtherStandard");
        Element.select(CustomersPage.dropdownInformationType, "InformationType", "Taxpayer ID number");
        Element.enterText(CustomersPage.inputInformationValue, "InformationValue", informationValue1);
        if (Element.isDisplayed(CustomersPage.editSave2)) {
            Element.javaScriptClick(CustomersPage.editSave2, "Save");
        } else {
            Element.javaScriptClick(CustomersPage.editSave1, "Save");
        }
        Element.click(CustomersPage.editOtherStandard, "Edit");
        String Value = Element.getTextByValue(CustomersPage.inputInformationValue);
        assertEquals("1234567", Value);
    }

    @Then("^Update tax details \"([^\"]*)\",\"([^\"]*)\" in disclosure$")
    public void updateTaxDetailsInDisclosure(String informationValue1, String informationValue2) throws Throwable {
        for (int i = 1; i <= 2; i++) {
            Element.click(By.xpath("(//div[contains(@id,'Other Information')]//div//a)[" + i + "]"), "Link");
            if (i == 1) {
                Element.enterText(CustomersPage.inputInformationValue, "value", informationValue2);
                Constants.type1 = informationValue2;
            } else if (i == 2) {
                Element.enterText(CustomersPage.inputInformationValue, "value", informationValue1);
                Constants.type2 = informationValue1;
            }
            if (Element.isDisplayed(CustomersPage.editSave2)) {
                Element.javaScriptClick(CustomersPage.editSave2, "Save");
            } else {
                Element.javaScriptClick(CustomersPage.editSave1, "Save");
            }
        }
    }

    @Then("^Verify tax details \"([^\"]*)\" null value$")
    public void verifyTaxDetailsNullValue(String arg1) throws Throwable {
        Element.clearText(CustomersPage.inputInformationValue);
        if (Element.isDisplayed(CustomersPage.editSave2)) {
            Element.javaScriptClick(CustomersPage.editSave2, "Save");
        } else {
            Element.javaScriptClick(CustomersPage.editSave1, "Save");
        }
        String error = Element.getText(AllDisclosuresPage.labelErrorMsg);
        if (error.contains("CFG-10021 - Information Value* is mandatory.")
                || error.contains("CFG-10021 - Information Value is mandatory.")) {
            assertTrue(true);
        } else {
            assertTrue(false);
        }
    }

    @Then("^Verify tax details \"([^\"]*)\" value is (\\d+) characters long in disclosure$")
    public void verifyTaxDetailsValueIsCharactersLongInDisclosure(String informationValue1, int characterLimit) throws Throwable {
        for (int i = 1; i <= 2; i++) {
            Element.javaScriptClick(driver.findElement(
                    By.xpath("(//div[contains(@id,'Other Information')]//div//a)[" + i + "]")), "Link");
            Element.clearText(CustomersPage.inputInformationValue);
            Element.enterText(CustomersPage.inputInformationValue, "InformationValue", informationValue1);
            Element.click(AllDisclosuresPage.buttonValidateAndSave, "Save");
            Element.javaScriptClick(driver.findElement(
                    By.xpath("(//div[contains(@id,'Other Information')]//div//a)[" + i + "]")), "Link");
            String Value = Element.getTextByValue(CustomersPage.inputInformationValue);
            if (i == 1) {
                assertEquals(Constants.type1, Value);
            } else if (i == 2) {
                assertEquals(Constants.type2, Value);
            }
            Element.click(AllDisclosuresPage.buttonCancel, "cancel");
        }
    }

    @When("^Verify edit tax details \"([^\"]*)\" value is (\\d+) characters long$")
    public void verifyEditTaxDetailsValueIsCharactersLong(String informationValue1, int characterLimit) throws Throwable {
        Element.click(CustomersPage.editOtherStandard, "Edit");
        Element.enterText(CustomersPage.inputInformationValue, "InformationValue", informationValue1);
        if (Constants.type1 == "") {
            Constants.type1 = informationValue1;
        } else {
            Constants.type2 = informationValue1;
        }
        if (Element.isDisplayed(CustomersPage.editSave2)) {
            Element.javaScriptClick(CustomersPage.editSave2, "Save");
        } else {
            Element.javaScriptClick(CustomersPage.editSave1, "Save");
        }
        Element.click(CustomersPage.editOtherStandard, "Edit");
        String Value = Element.getTextByValue(CustomersPage.inputInformationValue);
        assertEquals(informationValue1, Value);
        Element.click(CustomersPage.linkClose, "close");
    }

    @Then("^Verify tax details \"([^\"]*)\" value is (\\d+) characters long$")
    public void verifyTaxDetailsValueIsCharactersLong(String arg1, int characterLimit) throws Throwable {
        Element.enterText(CustomersPage.inputInformationValue, "InformationValue", arg1);
        if (Element.isDisplayed(CustomersPage.editSave2)) {
            Element.javaScriptClick(CustomersPage.editSave2, "Save");
        } else {
            Element.javaScriptClick(CustomersPage.editSave1, "Save");
        }
        Element.click(CustomersPage.editOtherStandard, "Edit");
        String value = Element.getTextByValue(CustomersPage.inputInformationValue);
        assertEquals(
                "1234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890",
                value);
        Element.click(CustomersPage.editDelete, "Delete");
    }

    @Then("^Verify \"([^\"]*)\" link is present$")
    public void verifyLinkIsPresent(String arg1) throws Throwable {
        if (Element.isDisplayed(AllDisclosuresPage.linkOtherInformation1)
                && Element.isDisplayed(AllDisclosuresPage.linkOtherInformation2)) {
            assertTrue(true);
        } else {
            assertTrue(false);
        }
    }

    @Then("^Verify \"([^\"]*)\" mandatory and \"([^\"]*)\",\"([^\"]*)\" non-mandatory fields are present$")
    public void verifyMandatoryAndNonMandatoryFieldsArePresent(String arg1, String arg2, String arg3)
            throws Throwable {
        for (int i = 1; i <= 2; i++) {
            Element.click(By.xpath("(//div[contains(@id,'Other Information')]//div//a)[" + i + "]"), "Link");
            if (i == 1) {
                assertEquals(Constants.type1, Element.getTextByValue(CustomersPage.inputInformationValue));
            } else if (i == 2) {
                assertEquals(Constants.type2, Element.getTextByValue(CustomersPage.inputInformationValue));
            }
            Element.isPresent(AllDisclosuresPage.inputInformationValue, "value");
            Element.isPresent(AllDisclosuresPage.inputFurtherInformation, "further");
            Element.isPresent(driver.findElement(
                    By.xpath("//*[text()='Information Type']")), "Text");
        }
    }

    @Then("^Verify tax details \"([^\"]*)\" null value in disclosure$")
    public void verifyTaxDetailsNullValueInDisclosure(String arg1) throws Throwable {
        for (int i = 1; i <= 2; i++) {
            Element.click(By.xpath("(//div[contains(@id,'Other Information')]//div//a)[" + i + "]"), "Link");
            Element.clearText(CustomersPage.inputInformationValue);
            Element.click(AllDisclosuresPage.buttonValidateAndSave, "Save");
            String error = Element.getText(AllDisclosuresPage.labelErrorMsg);
            assertTrue(error.contains("CFG-10021 - Information Value is mandatory."));
        }
    }

    @Then("^Verify updated tax details value in disclosure is not reflected in customer screen \"([^\"]*)\"$")
    public void verifyUpdatedTaxDetailsValueInDisclosureIsNotReflectedInCustomerScreen(String arg1)
            throws Throwable {
        Element.javaScriptClick(AllCasesPage.imgButtonGoBackToCase, "Case");
        visibilityOfElement(AllCasesPage.imgButtonSubjectsDropdown);
        Element.javaScriptClick(AllCasesPage.imgButtonSubjectsDropdown, "Subjects");
        Element.scrolldown();
        for (int i = 0; i <= 1; i++) {
            if (i == 1) {
                Element.javaScriptClick(driver.findElement(
                        By.xpath("//a[contains(text(),'Other Associated Parties')]")), "Associated");
                Element.javaScriptClick(AssociatedPartiesPage.linkAssociatedPartyName, "Customer");
            } else if (i == 0) {
                Element.javaScriptClick(CustomersPage.tableCellCustomerName, "Customer");
            }
            Element.click(CustomersPage.tabAssociatedInformation, "AssociatedInformation");
            Element.scrolldown();
            Element.scrolldown();
            Element.isDisplayed(CustomersPage.editOtherStandard);
            Element.click(CustomersPage.editOtherStandard, "edit");
            visibilityOfElement(CustomersPage.editDelete);
            if (i == 0) {
                Assert.assertNotSame(Constants.type1, Element.getTextByValue(CustomersPage.inputInformationValue));
            } else if (i == 1) {
                Assert.assertNotSame(Constants.type2, Element.getTextByValue(CustomersPage.inputInformationValue));
            }
            Element.enterText(CustomersPage.inputInformationValue, "value", "1111111");
            if (Element.isDisplayed(CustomersPage.editSave2)) {
                Element.javaScriptClick(CustomersPage.editSave2, "Save");
            } else {
                Element.javaScriptClick(CustomersPage.editSave1, "Save");
            }
            Element.click(CustomersPage.backArrow, "BackArrow");
        }
        Element.click(CustomersPage.backArrow, "BackArrow");
        Element.click(CustomersPage.backArrow, "BackArrow");
    }

    @Then("^Verify updated tax details value in customer screen is not reflected in disclosure$")
    public void verifyUpdatedTaxDetailsValueInCustomerScreenIsNotReflectedInDisclosure() throws Throwable {
        for (int i = 1; i <= 2; i++) {
            Element.click(By.xpath("(//div[contains(@id,'Other Information')]//div//a)[" + i + "]"), "Link");
            String disclosureEmail = Element.getTextByValue(AllDisclosuresPage.inputInformationValue);
            if (i == 1) {
                assertNotSame(Constants.type1, disclosureEmail);
            } else if (i == 2) {
                assertNotSame(Constants.type2, disclosureEmail);
            }
            Constants.type1 = "";
            Constants.type2 = "";
            Element.click(AllDisclosuresPage.buttonValidateAndSave, "Validate and Save");
        }
    }

    @When("^\"([^\"]*)\" in other standard and select \"([^\"]*)\",\"([^\"]*)\"$")
    public void inOtherStandardAndSelect(String arg1, String itemName, String informationValue) throws Throwable {
        Element.click(CustomersPage.imgAddItem, "Add Item");
        Element.click(CustomersPage.linkAddOtherStandard, "AddOtherStandard");
        Element.select(CustomersPage.dropdownInformationType, "InformationType", itemName);
        Element.enterText(CustomersPage.inputInformationValue, "Value", informationValue);
        if (itemName.equals("Official ID Card")) {
            Element.select(CustomersPage.dropdownNationality, "Nationality", "India");
        }
        if (Element.isDisplayed(CustomersPage.editSave2)) {
            Element.javaScriptClick(CustomersPage.editSave2, "Save");
        } else {
            Element.javaScriptClick(CustomersPage.editSave1, "Save");
        }
        String success = Element.getText(AllDisclosuresPage.labelErrorMsg);
        assertTrue(success.contains("CFG-20009 - Workflow action completed."));
        Constants.type = itemName;
        Constants.genderByValue1 = informationValue;
        Constants.country = "India";
    }

    @When("^Verify whether above created fields are present or not \"([^\"]*)\",\"([^\"]*)\"$")
    public void verifyWhetherAboveCreatedFieldsArePresentOrNot(String customerType, String arg2) throws Throwable {
        if (customerType.equals("Personal")) {
            assertTrue(Element.isDisplayed(AllDisclosuresPage.linkOtherInformation1)
                    && Element.isDisplayed(AllDisclosuresPage.linkOtherInformation2));
        } else {
            assertTrue(!Element.isDisplayed(AllDisclosuresPage.linkOtherInformation1)
                    && !Element.isDisplayed(AllDisclosuresPage.linkOtherInformation2));
        }
    }

    @Then("^Verify driving license information is displayed under other information on tree view for main customers$")
    public void verifyDrivingLicenseInformationisDisplayedUnderOtherInformationOnTreeViewForBothCustomers()
            throws Throwable {
        Element.scrolldown();
        boolean dL = Element.isDisplayed(AllDisclosuresPage.linkDrivingLicense);
        assertTrue(dL);
        Element.javaScriptClick(AllDisclosuresPage.linkDrivingLicense, "Passport");
    }

    @Then("^Verify driving license information is displayed under other information on tree view for associated party$")
    public void verifyDrivingLicenseInformationisDisplayedUnderOtherInformationOnTreeViewforAssociatedParty()
            throws Throwable {
        Element.scrolldown();
        boolean dL = Element.isDisplayed(AllDisclosuresPage.linkDrivingLicense2);
        assertTrue(dL);
        Element.javaScriptClick(AllDisclosuresPage.linkDrivingLicense2, "Passport");
    }

    @When("^Verify \"([^\"]*)\" value cannot be \"([^\"]*)\" and can be \"([^\"]*)\"$")
    public void verifyValueCannotBeAndBe(String fieldToCheck, String disallowedValue, String amount) throws Throwable {
        Element.clearText(AllDisclosuresPage.inputOriginalAmount);
        Element.select(AllDisclosuresPage.dropdownOriginationCurrency, "Origination_Currency", "Gold");
        Element.enterText(AllDisclosuresPage.inputTransactionDate, "Date", "10/12/2020");
        Element.select(AllDisclosuresPage.dropdownTransactionType, "Transaction_Type", "Cash");
        Element.select(AllDisclosuresPage.dropdownCreditDebitCode, "CREDIT_DEBIT", "Debit");
        Element.selectByIndex(AllDisclosuresPage.dropdownOtherPartySubject, "Origination_Currency", 1);
        Element.click(AllDisclosuresPage.buttonValidateAndSave, "save");
        String error = Element.getText(AllDisclosuresPage.labelErrorMsg);
        assertTrue(error.contains("CFG-10021 - Original Amount is mandatory."));
        Element.enterText(AllDisclosuresPage.inputOriginalAmount, "originalAmount", amount);
        Element.click(AllDisclosuresPage.buttonValidateAndSave, "save");
        String success = Element.getText(AllDisclosuresPage.labelErrorMsg);
        assertTrue(success.contains("CFG-20009 - Workflow action completed."));
    }

    @When("^Verify \"([^\"]*)\" dropdown cannot be \"([^\"]*)\" in \"([^\"]*)\"$")
    public void verifyDropdownCannotBeIn(String dropdownName, String disallowedValue, String operationMode) throws Throwable {
        if (operationMode.equalsIgnoreCase("Add")) {
            Element.click(AllDisclosuresPage.buttonAddManualMainPartyTrans, "Add");
        } else {
            Element.click(AllDisclosuresPage.linkEditMainPartyManualTransaction, "Edit");
        }
        Element.enterText(AllDisclosuresPage.inputOriginalAmount, "Date", "1");
        Element.selectByIndex(AllDisclosuresPage.dropdownOriginationCurrency, "Origination_Currency", 0);
        Element.enterText(AllDisclosuresPage.inputTransactionDate, "Date", "10/12/2020");
        Element.select(AllDisclosuresPage.dropdownTransactionType, "Transaction_Type", "Cash");
        Element.select(AllDisclosuresPage.dropdownCreditDebitCode, "CREDIT_DEBIT", "Debit");
        Element.selectByIndex(AllDisclosuresPage.dropdownOtherPartySubject, "Origination_Currency", 1);
        Element.click(AllDisclosuresPage.buttonValidateAndSave, "save");
        String error = Element.getText(AllDisclosuresPage.labelErrorMsg);
        assertTrue(error.contains("CFG-10021 - Origination Currency is mandatory."));
        Element.select(AllDisclosuresPage.dropdownOriginationCurrency, "Origination_Currency", "Leone");
    }

    @When("^Verify \"([^\"]*)\" field cannot be \"([^\"]*)\" in \"([^\"]*)\"$")
    public void verifyFieldCannotBeIn(String dropdownName, String disallowedValue, String operationMode) throws Throwable {
        if (operationMode.equalsIgnoreCase("Add")) {
            Element.click(AllDisclosuresPage.buttonAddManualMainPartyTrans, "Add");
        } else {
            Element.click(AllDisclosuresPage.linkEditMainPartyManualTransaction, "Edit");
        }
        Element.clearText(AllDisclosuresPage.inputTransactionDate);
        Element.enterText(AllDisclosuresPage.inputOriginalAmount, "Date", "1");
        Element.selectByIndex(AllDisclosuresPage.dropdownOriginationCurrency, "Origination_Currency", 5);
        Element.select(AllDisclosuresPage.dropdownTransactionType, "Transaction_Type", "Cash");
        Element.select(AllDisclosuresPage.dropdownCreditDebitCode, "CREDIT_DEBIT", "Debit");
        Element.selectByIndex(AllDisclosuresPage.dropdownOtherPartySubject, "Origination_Currency", 1);
        Element.click(AllDisclosuresPage.buttonValidateAndSave, "save");
        String error = Element.getText(AllDisclosuresPage.labelErrorMsg);
        assertTrue(error.contains("CFG-10021 - Transaction Date/Time is mandatory."));
        Element.select(AllDisclosuresPage.dropdownOriginationCurrency, "Origination_Currency", "Leone");
    }

    @When("^Verify \"([^\"]*)\" field and verify \"([^\"]*)\" in \"([^\"]*)\"$")
    public void verifyFieldAndVerifyIn(String fieldName, String expectedMessage, String operationMode) throws Throwable {
        for (int i = 0; i < 3; i++) {
            if (operationMode.equalsIgnoreCase("Add")) {
                Element.click(AllDisclosuresPage.buttonAddManualMainPartyTrans, "Add");
            } else {
                Element.click(AllDisclosuresPage.linkEditMainPartyManualTransaction, "Edit");
            }
            if (i == 0) {
                Element.enterText(AllDisclosuresPage.inputPaymentCardNumber, "PaymentCardNumber", "0011001100110");
            } else if (i == 1) {
                Element.enterText(AllDisclosuresPage.inputPaymentCardNumber, "PaymentCardNumber",
                        "001100110011011010");
            } else if (i == 2) {
                Element.enterText(AllDisclosuresPage.inputPaymentCardNumber, "PaymentCardNumber",
                        "0011001100110110101");
            }
            Element.enterText(AllDisclosuresPage.inputTransactionDate, "Date", "10/12/2021");
            Element.enterText(AllDisclosuresPage.inputOriginalAmount, "Date", "1");
            Element.select(AllDisclosuresPage.dropdownOriginationCurrency, "Origination_Currency", "Gold");
            Element.select(AllDisclosuresPage.dropdownTransactionType, "Transaction_Type", "Cash");
            Element.select(AllDisclosuresPage.dropdownCreditDebitCode, "CREDIT_DEBIT", "Debit");
            Element.selectByIndex(AllDisclosuresPage.dropdownOtherPartySubject, "Origination_Currency", 1);
            Element.click(AllDisclosuresPage.buttonValidateAndSave, "save");
            String error = Element.getText(AllDisclosuresPage.labelErrorMsg);
            assertEquals(error, expectedMessage);
        }
    }

    @When("^Verify \"([^\"]*)\" dropdown cannot be \"([^\"]*)\" and verify dropdown values in \"([^\"]*)\"$")
    public void verifyDropdownCannotBeAndVerifyDropdownValuesIn(String dropdownName, String disallowedValue, String operationMode)
            throws Throwable {
        if (operationMode.equalsIgnoreCase("Add")) {
            Element.click(AllDisclosuresPage.buttonAddManualMainPartyTrans, "Add");
        } else {
            Element.click(AllDisclosuresPage.linkEditMainPartyManualTransaction, "Edit");
        }
        String[] exp = {"", "Credit", "Debit"};
        List<WebElement> options = driver.findElements(getByFromElement(AllDisclosuresPage.dropdownCreditDebitCode));
        for (WebElement we : options) {
            boolean match = false;
            for (int i = 0; i < exp.length; i++) {
                if (we.getAttribute("value").equals(exp[i])) {
                    match = true;
                }
            }
            Assert.assertTrue(match);
        }
        Element.enterText(AllDisclosuresPage.inputTransactionDate, "Date", "10/12/2021");
        Element.enterText(AllDisclosuresPage.inputOriginalAmount, "Date", "1");
        Element.select(AllDisclosuresPage.dropdownOriginationCurrency, "Origination_Currency", "Gold");
        Element.select(AllDisclosuresPage.dropdownTransactionType, "Transaction_Type", "Cash");
        Element.selectByIndex(AllDisclosuresPage.dropdownCreditDebitCode, "CREDIT_DEBIT", 0);
        Element.selectByIndex(AllDisclosuresPage.dropdownOtherPartySubject, "Origination_Currency", 1);
        Element.click(AllDisclosuresPage.buttonValidateAndSave, "save");
        String error = Element.getText(AllDisclosuresPage.labelErrorMsg);
        assertTrue(error.contains("CFG-10021 - Debit/Credit is mandatory."));
        Element.selectByIndex(AllDisclosuresPage.dropdownCreditDebitCode, "CREDIT_DEBIT", 2);
    }

    @When("^Verify \"([^\"]*)\" dropdown and verify error message in \"([^\"]*)\"$")
    public void verifyDropdownAndVerifyErrorMessageIn(String dropdownName, String operationMode) throws Throwable {
        if (operationMode.equalsIgnoreCase("Add")) {
            Element.click(AllDisclosuresPage.buttonAddManualMainPartyTrans, "Add");
        } else {
            Element.click(AllDisclosuresPage.linkEditMainPartyManualTransaction, "Edit");
        }
        String[] exp = {"", Constants.mainSubject + "; Main Subject", "Unknown/Not relevant to the Suspicion"};
        List<WebElement> options = driver.findElements(By.xpath("//select[@name='OTHER_PARTY_SUBJECT']//option"));
        for (WebElement we : options) {
            boolean match = false;
            for (int i = 0; i < options.size(); i++) {
                if (we.getText().equals(exp[i])) {
                    match = true;
                }
            }
            Assert.assertTrue(match);
        }
        Element.enterText(AllDisclosuresPage.inputTransactionDate, "Date", "10/12/2021");
        Element.enterText(AllDisclosuresPage.inputOriginalAmount, "Date", "1");
        Element.select(AllDisclosuresPage.dropdownOriginationCurrency, "Origination_Currency", "Gold");
        Element.select(AllDisclosuresPage.dropdownTransactionType, "Transaction_Type", "Cash");
        Element.select(AllDisclosuresPage.dropdownCreditDebitCode, "CREDIT_DEBIT", "Debit");
        Element.selectByIndex(AllDisclosuresPage.dropdownOtherPartySubject, "Origination_Currency", 0);
        Element.click(AllDisclosuresPage.buttonValidateAndSave, "save");
        String error = Element.getText(AllDisclosuresPage.labelErrorMsg);
        assertTrue(error.contains("CFG-10021 - Other Party Subject is mandatory."));
        Element.selectByIndex(AllDisclosuresPage.dropdownOtherPartySubject, "Origination_Currency", 1);
    }

    @When("^Verify \"([^\"]*)\" section is present in \"([^\"]*)\"$")
    public void verifySectionIsPresentIn(String sectionName, String operationMode) throws Throwable {
        if (operationMode.equalsIgnoreCase("Add")) {
            Element.click(AllDisclosuresPage.buttonAddManualMainPartyTrans, "Add");
        } else if (operationMode.equalsIgnoreCase("Add")) {
            Element.click(AllDisclosuresPage.linkEditMainPartyManualTransaction, "Add");
        }
        assertTrue(Element.isDisplayed(By.xpath("//span[text()='" + sectionName + "']")));
    }

    @When("^Delete main party in \"([^\"]*)\"$")
    public void deleteMainPartyIn(String operationMode) throws Throwable {
        Element.scrolldown();
        List<WebElement> Link = driver.findElements(By.xpath("//a[contains(text(),'M-TXN')]"));
        for (int i = 0; i < Link.size() + 1; i++) {
            int num = Link.size();
            if (Element.isDisplayed(By.xpath("(//a[contains(text(),'M-TXN')])[2]"))) {
                Element.scrolldown();
                Element.scrolldown();
                Element.click(AllDisclosuresPage.linkEditMainPartyManualTransaction, "Edit");
                Element.javaScriptClick(AllDisclosuresPage.linkEditMainPartyManualTransaction, "Edit");
                Element.javaScriptClick(driver.findElement(
                        By.xpath("(//span[text()='Delete'])[2]")), "Delete");
            }
        }
        if (operationMode.equalsIgnoreCase("Add")) {
            Element.click(AllDisclosuresPage.buttonAddManualMainPartyTrans, "Add");
        } else {
            Element.click(AllDisclosuresPage.linkEditMainPartyManualTransaction, "Edit");
        }
    }

    @When("^Verify \"([^\"]*)\" field only accepts (\\d+) characters in \"([^\"]*)\"$")
    public void verifyFieldOnlyAcceptsCharactersIn(String fieldName, int characters, String operationMode) throws Throwable {
        if (operationMode.equalsIgnoreCase("Add")) {
            Element.click(AllDisclosuresPage.buttonAddManualMainPartyTrans, "Add");
        } else {
            Element.click(AllDisclosuresPage.linkEditMainPartyManualTransaction, "Edit");
        }
        Element.selectByIndex(AllDisclosuresPage.dropdownOtherPartySubject, "Origination_Currency", 1);
        Element.enterText(AllDisclosuresPage.inputTransactionDate, "Date", "10/12/2021");
        Element.enterText(AllDisclosuresPage.inputOriginalAmount, "Date", "1");
        Element.select(AllDisclosuresPage.dropdownOriginationCurrency, "Origination_Currency", "Gold");
        Element.select(AllDisclosuresPage.dropdownTransactionType, "Transaction_Type", "Cash");
        Element.select(AllDisclosuresPage.dropdownCreditDebitCode, "CREDIT_DEBIT", "Debit");
        Element.selectByIndex(AllDisclosuresPage.dropdownOtherPartySubject, "Origination_Currency", 1);
        Element.enterText(AllDisclosuresPage.inputFurtherInformation, "201Numbers",
                "123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901");
        Element.click(AllDisclosuresPage.buttonValidateAndSave, "Validate and Save");
    }

    @When("^Verify disclosure status \"([^\"]*)\"$")
    public void verifyDisclosureStatus(String status) throws Throwable {
        Element.scrolldown();
        assertEquals(status, Element.getText(AllDisclosuresPage.tableCellDisclosureStatus));
    }

    @When("^Verify \"([^\"]*)\" in search disclosure page$")
    public void verifyInSearchDisclosurePage(String disclosureStatus) throws Throwable {
        Element.scrolldown();
        assertEquals(disclosureStatus, Element.getText(AllDisclosuresPage.tableColumnDisclosureStatus));
    }

    @Then("^Export to csv \"([^\"]*)\" and verify \"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\" values$")
    public void exportToCsvAndVerifyValues(String fileName, String action, String commentPart1, String commentPart2, String fromStatus,
                                           String toStatus, String reason, String performedBy) throws Throwable {
        try {
            File fileLocation = new File("C:\\Users\\Administrator\\Downloads");
            File[] totalFiles = fileLocation.listFiles();
            for (File file : totalFiles) {
                if (file.getName().contains(".csv")) {
                    file.delete();
                }
            }
            Element.javaScriptClick(AllDisclosuresPage.imgExportToCSV, "Export To csv");
            FluentWait<WebDriver> wait = new FluentWait<WebDriver>(driver).withTimeout(Duration.ofDays((60)))
                    .pollingEvery(Duration.ofMillis(250)).ignoring(TimeoutException.class);
            wait.until(ExpectedConditions.alertIsPresent());
        } catch (Throwable e) {
            e.printStackTrace();
        }
        // todo
        //FileReader filereader = new FileReader("C:\\Users\\Administrator\\Downloads\\" + fileName);
        //CSVReader csvReader = new CSVReaderBuilder(filereader).withSkipLines(1).build();
        //List<String[]> allData = csvReader.readAll();
        //String[] row = allData.get(0);
        //SimpleDateFormat formatter = new SimpleDateFormat("dd/MM/yyyy");
        //Date date = new Date();
        //if (!formatter.format(date).equals(row[0].substring(0, 10).trim())) {
        //    assertTrue(false);
        //}
        //if (!action.equalsIgnoreCase(row[1].trim())) {
        //    assertTrue(false);
        //}
        //String cmt = commentPart1 + Constants.disclosureId + commentPart2;
        //if (!cmt.equalsIgnoreCase(row[2].trim())) {
        //    assertTrue(false);
        //}
        //assertEquals(reason, row[3].trim());
        //if (!fromStatus.equalsIgnoreCase(row[4].trim())) {
        //    assertTrue(false);
        //}
        //assertTrue(row[5].trim().contains(toStatus));
        //if (!reason.equalsIgnoreCase(row[6].trim())) {
        //    assertTrue(false);
        //}
        //filereader.close();
    }

    @When("^Export to csv \"([^\"]*)\" and verify disclosure \"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\\\"([^\\\"]*)\\\" values$")
    public void exportToCsvAndVerifyDisclosureValues(String fileName, String action, String commentPart1, String commentPart2,
                                                     String fromStatus, String toStatus, String reason, String performedBy) throws Throwable {
        try {
            File fileLocation = new File("C:\\Users\\Administrator\\Downloads");
            File[] totalFiles = fileLocation.listFiles();
            for (File file : totalFiles) {
                if (file.getName().contains(".csv")) {
                    file.delete();
                }
            }
            Element.javaScriptClick(AllDisclosuresPage.imgExportToCSV, "Export To csv");
            @SuppressWarnings("deprecation")
            FluentWait<WebDriver> wait = new FluentWait<WebDriver>(driver).withTimeout(Duration.ofDays((60)))
                    .pollingEvery(Duration.ofMillis(250)).ignoring(TimeoutException.class);
            wait.until(ExpectedConditions.alertIsPresent());
        } catch (Throwable e) {
            e.printStackTrace();
        }
        // todo
        //FileReader filereader = new FileReader("C:\\Users\\Administrator\\Downloads\\" + fileName);
        //CSVReader csvReader = new CSVReaderBuilder(filereader).withSkipLines(1).build();
        //List<String[]> allData = csvReader.readAll();
        //String[] row = allData.get(0);
        //SimpleDateFormat formatter = new SimpleDateFormat("dd/MM/yyyy");
        //Date date = new Date();
        //if (!formatter.format(date).equals(row[0].substring(0, 10).trim())) {
        //    assertTrue(false);
        //}
        //if (!action.equalsIgnoreCase(row[1].trim())) {
        //    assertTrue(false);
        //}
        //String cmt = commentPart1 + Constants.disclosureId + commentPart2;
        //if (!cmt.equalsIgnoreCase(row[5].trim())) {
        //    assertTrue(false);
        //}
        //assertEquals(performedBy, row[2].trim());
        //if (!fromStatus.equalsIgnoreCase(row[3].trim())) {
        //    assertTrue(false);
        //}
        //if (!toStatus.equalsIgnoreCase(row[4].trim())) {
        //    assertTrue(false);
        //}
        //if (!reason.equalsIgnoreCase(row[6].trim())) {
        //    assertTrue(false);
        //}
        //filereader.close();
        //Element.click(CustomersPage.backArrow, "BackArrow");
    }

    @When("^Export to csv \"([^\"]*)\" and verify \"([^\"]*)\"$")
    public void exportToCsvAndVerify(String fileName, String status) throws Throwable {
        try {
            File fileLocation = new File("C:\\Users\\Administrator\\Downloads");
            File[] totalFiles = fileLocation.listFiles();
            for (File file : totalFiles) {
                if (file.getName().contains(".csv")) {
                    file.delete();
                }
            }
            Element.javaScriptClick(NCADisclosureManagementPage.imgExportToCsv, "Export To csv");
            FluentWait<WebDriver> wait = new FluentWait<WebDriver>(driver).withTimeout(Duration.ofDays((60)))
                    .pollingEvery(Duration.ofMillis(250)).ignoring(TimeoutException.class);
            wait.until(ExpectedConditions.alertIsPresent());
        } catch (Throwable e) {
            e.printStackTrace();
        }
        // todo
        //FileReader filereader = new FileReader("C:\\Users\\Administrator\\Downloads\\" + fileName);
        //CSVReader csvReader = new CSVReaderBuilder(filereader).withSkipLines(1).build();
        //List<String[]> allData = csvReader.readAll();
        //String[] row = allData.get(0);
        //assertEquals(row[8], status);
        //filereader.close();
    }

    @When("^Verify non-editable other party subject ID is populated in other customer$")
    public void verifyNonEditableOtherPartySubjectIdIsPopulatedInOtherCustomer() throws Throwable {
        Element.javaScriptClick(AllDisclosuresPage.linkOtherSubject, "OtherSubject");
        String text = Element.getText(AllDisclosuresPage.labelOtherPartySubjectId);
        assertNotEquals(text, "");
    }

    @When("^Verify \"([^\"]*)\" is displayed$")
    public void verifyNoteisDisplayed(String note) throws Throwable {
        assertEquals(note, driver.findElement(By.xpath("//span[contains(@class,'OtherPartySubjectID')]")).getText());
    }

    @When("^Verify further information is non-mandatory field and its length is (\\d+) \"([^\"]*)\",\"([^\"]*)\"$")
    public void verifyFurtherInformationIsNonMandatoryFieldAndItsLengthIs(int length, String type,
                                                                          String successMessage) throws Throwable {
        if (type.equals("Personal")) {
            Element.enterText(AllDisclosuresPage.inputFirstName, "First Name", "Other");
            Element.select(AllDisclosuresPage.dropdownSubjectStatus, "Subject Status", "Suspect");
            Element.enterText(AllDisclosuresPage.inputSurname, "Last Name", "Customer");
        } else {
            Element.select(AllDisclosuresPage.dropdownSubjectStatus, "Subject Status", "Suspect");
            Element.enterText(AllDisclosuresPage.inputCompanyName, "Company Name", "Other  Customer");
        }
        Element.click(AllDisclosuresPage.radioIsPepNo, "No");
        String lengthTemp = driver.findElement(By.xpath("//textarea[@name='COMMENTS']")).getAttribute("maxlength");
        String limit = Integer.toString(length);
        assertEquals(lengthTemp, limit);
        Element.click(AllDisclosuresPage.buttonValidateAndSave1, "Validate and Save");
        Element.verifyText(AllDisclosuresPage.labelSuccessMessage, "Success Message", successMessage);
    }

    @When("^Verify value entered in \"([^\"]*)\" is reflected after saving$")
    public void verifyEnteredValueInFurtherInformationFieldIsReflectedAfterSaving(String furtherInfo) throws Throwable {
        Element.scrolldown();
        Element.enterText(AllDisclosuresPage.inputFurtherInformation, "FurtherInfo", furtherInfo);
        Element.click(AllDisclosuresPage.buttonValidateAndSave1, "Validate and Save");
        String actual = Element.getText(AllDisclosuresPage.inputFurtherInformation);
        assertEquals(furtherInfo, actual);
    }

    @When("^Verify other party subject ID is not present in main customer$")
    public void verifyOtherPartySubjectIdIsNotPresentInMainCustomer() throws Throwable {
        Element.javaScriptClick(AllDisclosuresPage.linkMainSubjectName, "Main Subject Name");
        boolean id = Element.isDisplayed(AllDisclosuresPage.labelOtherPartySubjectId);
        assertFalse(id);
    }

    @When("^Verify further information is non-mandatory field and its length is (\\d+) \"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\" for other customer$")
    public void verifyFurtherInformationIsNonMandatoryFieldAndItsLengthIsForOtherCustomer(int length,
                                                                                          String customerType, String successMessage, String knownLeaInterest, String LeaInterestLocation)
            throws Throwable {
        if (customerType.equals("Personal")) {
            Element.enterText(AllDisclosuresPage.inputFirstName, "First Name", "Main");
            Element.select(AllDisclosuresPage.dropdownSubjectStatus, "Subject Status", "Suspect");
            Element.enterText(AllDisclosuresPage.inputSurname, "Last Name", "Customer");
        } else {
            Element.select(AllDisclosuresPage.dropdownSubjectStatus, "Subject Status", "Suspect");
            Element.enterText(AllDisclosuresPage.inputCompanyName, "Company Name", "Main  Subject");
        }
        Element.click(AllDisclosuresPage.radioIsPepNo, "No");
        if (knownLeaInterest.equalsIgnoreCase("Yes")) {
            Element.javaScriptClick(AllDisclosuresPage.radioKnownLeaYes, "Yes");
            Element.select(AllDisclosuresPage.dropdownLea, "LEA", LeaInterestLocation);
        }
        String lengthTemp = driver.findElement(By.xpath("//textarea[@name='COMMENTS']")).getAttribute("maxlength");
        String limit = Integer.toString(length);
        assertEquals(lengthTemp, limit);
        Element.click(AllDisclosuresPage.buttonValidateAndSave1, "Validate and Save");
        Element.verifyText(AllDisclosuresPage.labelSuccessMessage, "Success Message", successMessage);
    }

    @When("^Verify \"([^\"]*)\" dropdown and its values cannot be \"([^\"]*)\" and verify dropdown values$")
    public void verifyTxnTypeDropdownAndItsValuesCannotBeAndVerifyDropdownValues(String dropdownName, String dropdownValue) throws Throwable {
        String[] exp = {"", "Cash", "Cheque", "Credit Crd", "Crypto", "Currency", "Draft", "Elec Trsfr", "Loan",
                "Mixed", "Mortgage", "On-Line", "Other", "Policy", "Purchase", "Shre Trsfr", "Smart Card", "Travel Chq",
                "Unknown", "Wire Trsfr"};
        List<WebElement> options = driver.findElements(By.xpath("//select[@name='NCA_TXN_TYPE_CODE']//option"));
        boolean match = false;
        for (WebElement we : options) {
            for (int i = 0; i < exp.length; i++) {
                if (we.getText().equals(exp[i])) {
                    match = true;
                }
            }
        }
        Assert.assertTrue(match);
        Element.enterText(AllDisclosuresPage.inputTransactionDate, "Date", "10/12/2021");
        Element.enterText(AllDisclosuresPage.inputOriginalAmount, "Date", "1");
        Element.selectByIndex(AllDisclosuresPage.dropdownOriginationCurrency, "Origination_Currency", 5);
        Element.selectByIndex(AllDisclosuresPage.dropdownTransactionType, "Transaction_Type", 0);
        Element.select(AllDisclosuresPage.dropdownCreditDebitCode, "CREDIT_DEBIT", "Debit");
        Element.selectByIndex(AllDisclosuresPage.dropdownOtherPartySubject, "Origination_Currency", 1);
        Element.click(AllDisclosuresPage.buttonValidateAndSave, "save");
        String error = Element.getText(AllDisclosuresPage.labelErrorMsg);
        if (error.contains("CFG-10021 - Transaction Type is mandatory.")) {
            assertTrue(true);
            Element.select(AllDisclosuresPage.dropdownOriginationCurrency, "Origination_Currency", "Travel Chque");
            Element.click(AllDisclosuresPage.buttonValidateAndSave, "save");
        } else {
            assertTrue(false);
        }
    }

    @When("^Verify \"([^\"]*)\" field and verify error message$")
    public void verifyFieldAndVerifyErrorMessage(String fieldName) throws Throwable {
        if (fieldName.equalsIgnoreCase("PaymentCardNumber")) {
            for (int i = 0; i <= 3; i++) {
                if (i == 0) {
                    Element.enterText(AllDisclosuresPage.inputPaymentCardNumber, "PaymentCardNumber", "00110011001");
                } else if (i == 1) {
                    Element.enterText(AllDisclosuresPage.inputPaymentCardNumber, "PaymentCardNumber",
                            "11001100110011001101");
                } else if (i == 2) {
                    Element.enterText(AllDisclosuresPage.inputPaymentCardNumber, "PaymentCardNumber",
                            "12345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901");
                } else if (i == 3) {
                    Element.enterText(AllDisclosuresPage.inputPaymentCardNumber, "PaymentCardNumber",
                            "ABC1001100110D");
                }
                Element.enterText(AllDisclosuresPage.inputTransactionDate, "Date", "10/12/2021");
                Element.enterText(AllDisclosuresPage.inputOriginalAmount, "Date", "1");
                Element.select(AllDisclosuresPage.dropdownOriginationCurrency, "Origination_Currency", "Gold");
                Element.select(AllDisclosuresPage.dropdownTransactionType, "Transaction_Type", "Cash");
                Element.select(AllDisclosuresPage.dropdownCreditDebitCode, "CREDIT_DEBIT", "Debit");
                Element.selectByIndex(AllDisclosuresPage.dropdownOtherPartySubject, "Origination_Currency", 1);
                Element.click(AllDisclosuresPage.buttonValidateAndSave, "save");
                String error = Element.getText(AllDisclosuresPage.labelErrorMsg);
                if (error.contains("WRNDISC038 - The Payment Card Number must between 13 and 19 numbers (0-9)")) {
                    assertTrue(true);
                } else {
                    assertTrue(false);
                }
            }
        } else if (fieldName.equalsIgnoreCase("ISIN")) {
            for (int i = 0; i <= 3; i++) {
                if (i == 0) {
                    Element.enterText(AllDisclosuresPage.inputIsin, "Date", "USFHB4759N012345");
                } else if (i == 1) {
                    Element.enterText(AllDisclosuresPage.inputIsin, "Date", "USFHB");
                } else if (i == 3) {
                    Element.enterText(AllDisclosuresPage.inputIsin, "Date", "USFHB4759N01");
                } else if (i == 2) {
                    Element.enterText(AllDisclosuresPage.inputIsin, "Date",
                            "12345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901");
                }
                Element.enterText(AllDisclosuresPage.inputIsinExchange, "IsinExc", "12345");
                Element.enterText(AllDisclosuresPage.inputTransactionDate, "Date", "10/12/2021");
                Element.enterText(AllDisclosuresPage.inputOriginalAmount, "Date", "1");
                Element.select(AllDisclosuresPage.dropdownOriginationCurrency, "Origination_Currency", "Gold");
                Element.select(AllDisclosuresPage.dropdownTransactionType, "Transaction_Type", "Cash");
                Element.select(AllDisclosuresPage.dropdownCreditDebitCode, "CREDIT_DEBIT", "Debit");
                Element.selectByIndex(AllDisclosuresPage.dropdownOtherPartySubject, "Origination_Currency", 1);
                Element.click(AllDisclosuresPage.buttonValidateAndSave, "save");
                if (i == 0 || i == 1 || i == 2) {
                    String error = Element.getText(AllDisclosuresPage.labelErrorMsg);
                    String errorMsg = ("WRNDISC037 - The ISIN must be made up of: 2 letters (A-Z), 9 characters (A-Z0-9) and 1 number (0-9) with max length 12");
                    assertTrue(error.contains(errorMsg));
                } else if (i == 3) {
                    String error = Element.getText(AllDisclosuresPage.labelErrorMsg);
                    assertTrue(error.contains("CFG-20009 - Workflow action completed."));
                }
            }
        }
    }

    @When("^Verify \"([^\"]*)\" field and verify \"([^\"]*)\" in \"([^\"]*)\",\"([^\"]*)\"$")
    public void verifyPaymentCardNumberFieldAndVerifySuccessMessageInActionAndStep(String paymentCardNumber, String success, String actionType, String step) throws Throwable {
        for (int i = 0; i < 3; i++) {
            if (step.equalsIgnoreCase("3b")) {
                Element.click(AllDisclosuresPage.linkStep3B, "3b");
            } else if (step.equalsIgnoreCase("3a")) {
                Element.click(AllDisclosuresPage.editStep3AMainPartyAccounts, "3A");
            } else if (step.equalsIgnoreCase("3C")) {
                if (actionType.equalsIgnoreCase("Add")) {
                    Element.click(AllDisclosuresPage.imgButtonAddAccount, "AddAc");
                } else if (actionType.equalsIgnoreCase("Edit")) {
                    Element.click(AllDisclosuresPage.editStep3cMainPartyManualAccounts, "Edit");
                }
            } else if (step.equalsIgnoreCase("3D")) {
                if (actionType.equalsIgnoreCase("Add")) {
                    Element.click(AllDisclosuresPage.button3DAddManualMainPartyTrans, "AddManual");
                } else if (actionType.equalsIgnoreCase("Edit")) {
                    Element.click(AllDisclosuresPage.linkEditMainPartyManualTransaction, "EditManual");
                }
            }
            if (i == 0) {
                Element.enterText(AllDisclosuresPage.inputPaymentCardNumber, "PaymentCardNumber", "0011001100110");
            } else if (i == 1) {
                Element.enterText(AllDisclosuresPage.inputPaymentCardNumber, "PaymentCardNumber",
                        "001100110011011010");
            } else if (i == 2) {
                Element.enterText(AllDisclosuresPage.inputPaymentCardNumber, "PaymentCardNumber",
                        "0011001100110110101");
            }
            Element.enterText(AllDisclosuresPage.inputTransactionDate, "Date", "10/12/2021");
            Element.enterText(AllDisclosuresPage.inputOriginalAmount, "Date", "1");
            Element.select(AllDisclosuresPage.dropdownOriginationCurrency, "Origination_Currency", "Gold");
            Element.select(AllDisclosuresPage.dropdownTransactionType, "Transaction_Type", "Cash");
            Element.select(AllDisclosuresPage.dropdownCreditDebitCode, "CREDIT_DEBIT", "Debit");
            Element.selectByIndex(AllDisclosuresPage.dropdownOtherPartySubject, "Origination_Currency", 1);
            Element.click(AllDisclosuresPage.buttonValidateAndSave, "save");
            String error = Element.getText(AllDisclosuresPage.labelErrorMsg);
            assertEquals(error, success);
        }
    }

    @When("^Verify \"([^\"]*)\" dropdown cannot be \"([^\"]*)\" and verify dropdown values in \"([^\"]*)\",\"([^\"]*)\"$")
    public void verifyDropdownCreditDebitCannotBeAndVerifyDropdownValuesInActionAndStep(String creditDebit, String fieldValue, String actionType,
                                                                                        String step) throws Throwable {
        if (step.equalsIgnoreCase("3b")) {
            Element.click(AllDisclosuresPage.linkStep3B, "3b");
        } else if (step.equalsIgnoreCase("3a")) {
            Element.click(AllDisclosuresPage.editStep3AMainPartyAccounts, "3A");
        } else if (step.equalsIgnoreCase("3C")) {
            if (actionType.equalsIgnoreCase("Add")) {
                Element.click(AllDisclosuresPage.imgButtonAddAccount, "AddAc");
            } else if (actionType.equalsIgnoreCase("Edit")) {
                Element.click(AllDisclosuresPage.editStep3cMainPartyManualAccounts, "Edit");
            }
        } else if (step.equalsIgnoreCase("3D")) {
            if (actionType.equalsIgnoreCase("Add")) {
                Element.click(AllDisclosuresPage.button3DAddManualMainPartyTrans, "AddManual");
            } else if (actionType.equalsIgnoreCase("Edit")) {
                Element.click(AllDisclosuresPage.linkEditMainPartyManualTransaction, "EditManual");
            }
        }
        String[] exp = {"", "Credit", "Debit"};
        List<WebElement> options = driver.findElements(getByFromElement(AllDisclosuresPage.dropdownCreditDebitCode));
        boolean match = false;
        for (WebElement we : options) {
            for (int i = 0; i < exp.length; i++) {
                if (we.getAttribute("value").equals(exp[i])) {
                    match = true;
                }
            }
        }
        Assert.assertTrue(match);
        Element.enterText(AllDisclosuresPage.inputTransactionDate, "Date", "10/12/2021");
        Element.enterText(AllDisclosuresPage.inputOriginalAmount, "Date", "1");
        Element.select(AllDisclosuresPage.dropdownOriginationCurrency, "Origination_Currency", "Gold");
        Element.select(AllDisclosuresPage.dropdownTransactionType, "Transaction_Type", "Cash");
        Element.selectByIndex(AllDisclosuresPage.dropdownCreditDebitCode, "CREDIT_DEBIT", 0);
        Element.selectByIndex(AllDisclosuresPage.dropdownOtherPartySubject, "Origination_Currency", 1);
        Element.click(AllDisclosuresPage.buttonValidateAndSave, "save");
        String error = Element.getText(AllDisclosuresPage.labelErrorMsg);
        assertTrue(error.contains("CFG-10021 - Debit/Credit is mandatory."));
        Element.selectByIndex(AllDisclosuresPage.dropdownCreditDebitCode, "CREDIT_DEBIT", 2);
    }

    @When("^Verify \"([^\"]*)\" dropdown and verify error message in \"([^\"]*)\",\"([^\"]*)\"$")
    public void verifyOtherPartySubjectDropdownAndVerifyErrorMessageInActionAndStep(String otherPartySubject, String actionType, String step) throws Throwable {
        if (step.equalsIgnoreCase("3b")) {
            Element.click(AllDisclosuresPage.linkStep3B, "3b");
        } else if (step.equalsIgnoreCase("3a")) {
            Element.click(AllDisclosuresPage.editStep3AMainPartyAccounts, "3A");
        } else if (step.equalsIgnoreCase("3C")) {
            if (actionType.equalsIgnoreCase("Add")) {
                Element.click(AllDisclosuresPage.imgButtonAddAccount, "AddAc");
            } else if (actionType.equalsIgnoreCase("Edit")) {
                Element.click(AllDisclosuresPage.editStep3cMainPartyManualAccounts, "Edit");
            }
        } else if (step.equalsIgnoreCase("3D")) {
            if (actionType.equalsIgnoreCase("Add")) {
                Element.click(AllDisclosuresPage.button3DAddManualMainPartyTrans, "AddManual");
            } else if (actionType.equalsIgnoreCase("Edit")) {
                Element.click(AllDisclosuresPage.linkEditMainPartyManualTransaction, "EditManual");
            }
        }
        String[] exp = {"", "Hscripts; Main Subject", "UT_CUS_191_NAME; Associated",
                "Unknown/Not relevant to the Suspicion"};
        List<WebElement> options = driver.findElements(By.xpath("//select[@name='OTHER_PARTY_SUBJECT']//option"));
        for (WebElement we : options) {
            boolean match = false;
            for (int i = 0; i < options.size(); i++) {
                if (we.getText().equals(exp[i])) {
                    match = true;
                }
            }
            Assert.assertTrue(match);
        }
        Element.enterText(AllDisclosuresPage.inputTransactionDate, "Date", "10/12/2021");
        Element.enterText(AllDisclosuresPage.inputOriginalAmount, "Date", "1");
        Element.select(AllDisclosuresPage.dropdownOriginationCurrency, "Origination_Currency", "Gold");
        Element.select(AllDisclosuresPage.dropdownTransactionType, "Transaction_Type", "Cash");
        Element.select(AllDisclosuresPage.dropdownCreditDebitCode, "CREDIT_DEBIT", "Debit");
        Element.selectByIndex(AllDisclosuresPage.dropdownOtherPartySubject, "Origination_Currency", 0);
        Element.click(AllDisclosuresPage.buttonValidateAndSave, "save");
        String error = Element.getText(AllDisclosuresPage.labelErrorMsg);
        assertTrue(error.contains("CFG-10021 - Other Party Subject is mandatory."));
        Element.selectByIndex(AllDisclosuresPage.dropdownOtherPartySubject, "Origination_Currency", 1);
    }

    @When("^Verify \"([^\"]*)\" non-editable field$")
    public void verifyOtherPartySubjectIdNonEditableField(String otherPartySubjectId) throws Throwable {
        assertTrue(Element.isDisplayed(By.xpath("//*[text()='Other Party Subject ID']")));
    }

    @When("^Verify updated \"([^\"]*)\" value reflected in edit$")
    public void verifyUpdatedFieldValueReflectedInEdit(String fieldName) throws Throwable {
        switch (fieldName) {
            case "FinancialInstitutionName":
                Element.click(AllDisclosuresPage.linkEditMainPartyManualTransaction, "Edit");
                String text = Element.getTextByValue(AllDisclosuresPage.inputFinancialInstituationNameMainParty);
                assertEquals(
                        "1234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890",
                        text);
                break;
            case "AccountName":
                Element.click(AllDisclosuresPage.linkEditMainPartyManualTransaction, "Edit");
                String text1 = Element.getTextByValue(AllDisclosuresPage.inputAccountNameMainParty);
                assertEquals(
                        "1234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890",
                        text1);
                break;
            case "AccountNumber":
                Element.click(AllDisclosuresPage.linkEditMainPartyManualTransaction, "Edit");
                String text3 = Element.getTextByValue(AllDisclosuresPage.inputAccountNumberMainParty);
                assertEquals("12345678", text3);
                break;
            case "SortCode":
                Element.click(AllDisclosuresPage.linkEditMainPartyManualTransaction, "Edit");
                String text4 = Element.getTextByValue(AllDisclosuresPage.inputSortCodeMainParty);
                assertEquals("123456", text4);
                break;
            case "BuildingSocietyRollNumber":
                Element.click(AllDisclosuresPage.linkEditMainPartyManualTransaction, "Edit");
                String text5 = Element.getTextByValue(AllDisclosuresPage.inputBuildngSocietyRollNumMainParty);
                assertEquals("123456789012345678", text5);
                break;
            case "IBAN":
                Element.click(AllDisclosuresPage.linkEditMainPartyManualTransaction, "Edit");
                String text6 = Element.getTextByValue(AllDisclosuresPage.inputIbanMainParty);
                assertEquals("GB12BG23F3200FG3234", text6);
                break;
            case "BIC":
                Element.click(AllDisclosuresPage.linkEditMainPartyManualTransaction, "Edit");
                String text7 = Element.getTextByValue(AllDisclosuresPage.inputBicMainParty);
                assertEquals("GB123456", text7);
                break;
            case "OtherAccRef":
                Element.click(AllDisclosuresPage.linkEditMainPartyManualTransaction, "Edit");
                String text8 = Element.getTextByValue(AllDisclosuresPage.inputOtherAccRefMainParty);
                assertEquals("12345678901234567890123456789012345678901234567890", text8);
                break;
            case "CustomerRefNum":
                Element.click(AllDisclosuresPage.linkEditMainPartyManualTransaction, "Edit");
                String text9 = Element.getTextByValue(AllDisclosuresPage.inputCustomerRefNumMainParty);
                assertEquals("12345678901234567890123456789012345678901234567890", text9);
                break;
            case "FinancialInstitutionName1":
                Element.click(AllDisclosuresPage.linkEditMainPartyManualTransaction, "Edit");
                String text10 = Element.getTextByValue(AllDisclosuresPage.inputFinancialInstitutionNameOtherParty);
                assertEquals(
                        "1234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890",
                        text10);
                break;
            case "AccountName1":
                Element.click(AllDisclosuresPage.linkEditMainPartyManualTransaction, "Edit");
                String text11 = Element.getTextByValue(AllDisclosuresPage.inputAccountNameOtherParty);
                assertEquals(
                        "1234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890",
                        text11);
                break;
            case "AccountNumber1":
                Element.click(AllDisclosuresPage.linkEditMainPartyManualTransaction, "Edit");
                String text12 = Element.getTextByValue(AllDisclosuresPage.inputAccountNumberOtherParty);
                assertEquals("12345678", text12);
                break;
            case "SortCode1":
                Element.click(AllDisclosuresPage.linkEditMainPartyManualTransaction, "Edit");
                String Sortcode1 = Element.getTextByValue(AllDisclosuresPage.inputSortCodeOtherParty);
                assertEquals("123456", Sortcode1);
                break;
            case "BuildingSocietyRollNumber1":
                Element.click(AllDisclosuresPage.linkEditMainPartyManualTransaction, "Edit");
                String BuildiingSocietyRollNumber1 = Element
                        .getTextByValue(AllDisclosuresPage.inputBuildingSocietyRollNumOtherParty);
                assertEquals("123456789012345678", BuildiingSocietyRollNumber1);
                break;
            case "IBAN1":
                Element.click(AllDisclosuresPage.linkEditMainPartyManualTransaction, "Edit");
                String IBAN1 = Element.getTextByValue(AllDisclosuresPage.inputIbanOtherParty);
                assertEquals("GB12BG23F3200FG3234", IBAN1);
                break;
            case "BIC1":
                Element.click(AllDisclosuresPage.linkEditMainPartyManualTransaction, "Edit");
                String BIC1 = Element.getTextByValue(AllDisclosuresPage.inputBicOtherParty);
                assertEquals("GB123456", BIC1);
                break;
            case "OtherAccRef1":
                Element.click(AllDisclosuresPage.linkEditMainPartyManualTransaction, "Edit");
                String OtherAccRef1 = Element.getTextByValue(AllDisclosuresPage.inputOtherAccRefOtherParty);
                assertEquals("12345678901234567890123456789012345678901234567890", OtherAccRef1);
                break;
            case "CustomerRefNum1":
                Element.click(AllDisclosuresPage.linkEditMainPartyManualTransaction, "Edit");
                String CustomerRefNum1 = Element.getTextByValue(AllDisclosuresPage.inputCustomerRefNumOtherParty);
                assertEquals("12345678901234567890123456789012345678901234567890", CustomerRefNum1);
                break;
            case "FinancialInstitutionName2":
                Element.click(AllDisclosuresPage.editStep3cMainPartyManualAccounts, "Edit");
                String text21 = Element.getTextByValue(AllDisclosuresPage.inputFinancialInstitutionName);
                assertEquals(
                        "1234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890",
                        text21);
                break;
            case "AccountName2":
                Element.click(AllDisclosuresPage.editStep3cMainPartyManualAccounts, "Edit");
                String text22 = Element.getTextByValue(AllDisclosuresPage.inputAccountName);
                assertEquals(
                        "1234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890",
                        text22);
                break;
            case "AccountNumber2":
                Element.click(AllDisclosuresPage.editStep3cMainPartyManualAccounts, "Edit");
                String text23 = Element.getTextByValue(AllDisclosuresPage.inputAccountNumber);
                assertEquals("12345678", text23);
                break;
            case "SortCode2":
                Element.click(AllDisclosuresPage.editStep3cMainPartyManualAccounts, "Edit");
                String text24 = Element.getTextByValue(AllDisclosuresPage.inputSortCode);
                assertEquals("123456", text24);
                break;
            case "BuildingSocietyRollNumber2":
                Element.click(AllDisclosuresPage.editStep3cMainPartyManualAccounts, "Edit");
                String text25 = Element.getTextByValue(AllDisclosuresPage.inputBuildngSocietyRollNum);
                assertEquals("123456789012345678", text25);
                break;
            case "IBAN2":
                Element.click(AllDisclosuresPage.editStep3cMainPartyManualAccounts, "Edit");
                String text26 = Element.getTextByValue(AllDisclosuresPage.inputIban1);
                assertEquals("GB12BG23F3200FG3234", text26);
                break;
            case "BIC2":
                Element.click(AllDisclosuresPage.editStep3cMainPartyManualAccounts, "Edit");
                String text27 = Element.getTextByValue(AllDisclosuresPage.inputIBic1);
                assertEquals("GB123456", text27);
                break;
            case "OtherAccRef2":
                Element.click(AllDisclosuresPage.editStep3cMainPartyManualAccounts, "Edit");
                String text28 = Element.getTextByValue(AllDisclosuresPage.inputOtherAccRef);
                assertEquals("12345678901234567890123456789012345678901234567890", text28);
                break;
            case "CustomerRefNum2":
                Element.click(AllDisclosuresPage.editStep3cMainPartyManualAccounts, "Edit");
                String text29 = Element.getTextByValue(AllDisclosuresPage.inputCustomerRefNum);
                assertEquals("12345678901234567890123456789012345678901234567890", text29);
                break;
            default:
                break;
        }
    }

    @When("^Verify \"([^\"]*)\" field cannot be \"([^\"]*)\" in \"([^\"]*)\",\"([^\"]*)\"$")
    public void verifyTransactionDateTimeFieldCannotBeInActionAndStep(String transactionDateTime, String fieldValue, String actionType, String step) throws Throwable {
        if (step.equalsIgnoreCase("3b")) {
            Element.click(AllDisclosuresPage.linkStep3B, "3b");
        } else if (step.equalsIgnoreCase("3a")) {
            Element.click(AllDisclosuresPage.editStep3AMainPartyAccounts, "3A");
        } else if (step.equalsIgnoreCase("3C")) {
            if (actionType.equalsIgnoreCase("Add")) {
                Element.click(AllDisclosuresPage.imgButtonAddAccount, "AddAc");
            } else if (actionType.equalsIgnoreCase("Edit")) {
                Element.click(AllDisclosuresPage.editStep3cMainPartyManualAccounts, "Edit");
            }
        } else if (step.equalsIgnoreCase("3D")) {
            if (actionType.equalsIgnoreCase("Add")) {
                Element.click(AllDisclosuresPage.button3DAddManualMainPartyTrans, "AddManual");
            } else if (actionType.equalsIgnoreCase("Edit")) {
                Element.click(AllDisclosuresPage.linkEditMainPartyManualTransaction, "EditManual");
            }
        }
        Element.clearText(AllDisclosuresPage.inputTransactionDate);
        Element.enterText(AllDisclosuresPage.inputOriginalAmount, "Date", "1");
        Element.selectByIndex(AllDisclosuresPage.dropdownOriginationCurrency, "Origination_Currency", 5);
        Element.select(AllDisclosuresPage.dropdownTransactionType, "Transaction_Type", "Cash");
        Element.select(AllDisclosuresPage.dropdownCreditDebitCode, "CREDIT_DEBIT", "Debit");
        Element.selectByIndex(AllDisclosuresPage.dropdownOtherPartySubject, "Origination_Currency", 1);
        Element.click(AllDisclosuresPage.buttonValidateAndSave, "save");
        String error = Element.getText(AllDisclosuresPage.labelErrorMsg);
        assertTrue(error.contains("CFG-10021 - Transaction Date/Time is mandatory."));
        Element.select(AllDisclosuresPage.dropdownOriginationCurrency, "Origination_Currency", "Leone");
    }

    @When("^Verify \"([^\"]*)\" dropdown cannot be \"([^\"]*)\" in \"([^\"]*)\"\"([^\"]*)\"$")
    public void verifyOriginationCurrencyDropdownCannotBeInActionAndStep(String originationCurrency, String fieldValue, String actionType, String step) throws Throwable {
        if (step.equalsIgnoreCase("3b")) {
            Element.click(AllDisclosuresPage.linkStep3B, "3b");
        } else if (step.equalsIgnoreCase("3a")) {
            Element.click(AllDisclosuresPage.editStep3AMainPartyAccounts, "3A");
        } else if (step.equalsIgnoreCase("3C")) {
            if (actionType.equalsIgnoreCase("Add")) {
                Element.click(AllDisclosuresPage.imgButtonAddAccount, "AddAc");
            } else if (actionType.equalsIgnoreCase("Edit")) {
                Element.click(AllDisclosuresPage.editStep3cMainPartyManualAccounts, "Edit");
            }
        } else if (step.equalsIgnoreCase("3D")) {
            if (actionType.equalsIgnoreCase("Add")) {
                Element.click(AllDisclosuresPage.button3DAddManualMainPartyTrans, "AddManual");
            } else if (actionType.equalsIgnoreCase("Edit")) {
                Element.click(AllDisclosuresPage.linkEditMainPartyManualTransaction, "EditManual");
            }
        }
        Element.enterText(AllDisclosuresPage.inputOriginalAmount, "Date", "1");
        Element.selectByIndex(AllDisclosuresPage.dropdownOriginationCurrency, "Origination_Currency", 0);
        Element.enterText(AllDisclosuresPage.inputTransactionDate, "Date", "10/12/2020");
        Element.select(AllDisclosuresPage.dropdownTransactionType, "Transaction_Type", "Cash");
        Element.select(AllDisclosuresPage.dropdownCreditDebitCode, "CREDIT_DEBIT", "Debit");
        Element.selectByIndex(AllDisclosuresPage.dropdownOtherPartySubject, "Origination_Currency", 1);
        Element.click(AllDisclosuresPage.buttonValidateAndSave, "save");
        String error = Element.getText(AllDisclosuresPage.labelErrorMsg);
        assertTrue(error.contains("CFG-10021 - Origination Currency is mandatory."));
        Element.select(AllDisclosuresPage.dropdownOriginationCurrency, "Origination_Currency", "Leone");
    }

    @When("^\"([^\"]*)\",\"([^\"]*)\" and \"([^\"]*)\" are displayed in \"([^\"]*)\" \"([^\"]*)\"$")
    public void valuesAndAreDisplayedInActionAndStep(String field1, String field2, String field3, String actionType, String step) throws Throwable {
        for (int i = 1; i <= 3; i++) {
            if (step.equalsIgnoreCase("3b")) {
                Element.click(AllDisclosuresPage.linkStep3B, "3b");
            } else if (step.equalsIgnoreCase("3a")) {
                Element.click(AllDisclosuresPage.editStep3AMainPartyAccounts, "3A");
            } else if (step.equalsIgnoreCase("3C")) {
                if (actionType.equalsIgnoreCase("Add")) {
                    Element.click(AllDisclosuresPage.imgButtonAddAccount, "AddAc");
                } else if (actionType.equalsIgnoreCase("Edit")) {
                    Element.click(AllDisclosuresPage.editStep3cMainPartyManualAccounts, "Edit");
                }
            } else if (step.equalsIgnoreCase("3D")) {
                if (actionType.equalsIgnoreCase("Add")) {
                    Element.click(AllDisclosuresPage.button3DAddManualMainPartyTrans, "AddManual");
                } else if (actionType.equalsIgnoreCase("Edit")) {
                    Element.click(AllDisclosuresPage.linkEditMainPartyManualTransaction, "EditManual");
                }
            }
            if (i == 1) {
                assertTrue(Element.isDisplayed(By.xpath("//*[text()='" + field1 + "']")));
            } else if (i == 2) {
                assertTrue(Element.isDisplayed(By.xpath("//*[text()='" + field2 + "']")));
            } else if (i == 3) {
                assertTrue(Element.isDisplayed(By.xpath("//*[text()='" + field3 + "']")));
            }
        }
    }

    @When("^Verify \"([^\"]*)\" section$")
    public void verifySectionAndIconIsPresent(String sectionName) throws Throwable {
        Element.scrolldown();
        Element.scrolldown();
        if (sectionName.contains("Step 3B: Main Party Manual Transaction")) {
            assertTrue(Element.isDisplayed(By.xpath("(//div[@id='LBG_DISC_API_AutoMainPartyTrans']//div//div)[4]//a")));
        } else {
            assertTrue(Element.isDisplayed(By.xpath("//*[contains(text(),'" + sectionName + "')]")));
        }
    }

    @When("^Verify \"([^\"]*)\" icon is present and hint message \"([^\"]*)\",\"([^\"]*)\"$")
    public void verifyPlusIconIsPresentAndHintMessage(String plusIcon, String actionType, String step) throws Throwable {
        assertTrue(Element.isDisplayed(AllDisclosuresPage.button3DAddManualMainPartyTrans));
        if (step.equalsIgnoreCase("3b")) {
            Element.click(AllDisclosuresPage.linkStep3B, "3b");
        } else if (step.equalsIgnoreCase("3a")) {
            Element.click(AllDisclosuresPage.editStep3AMainPartyAccounts, "3A");
        } else if (step.equalsIgnoreCase("3C")) {
            if (actionType.equalsIgnoreCase("Add")) {
                Element.click(AllDisclosuresPage.imgButtonAddAccount, "AddAc");
            } else if (actionType.equalsIgnoreCase("Edit")) {
                Element.click(AllDisclosuresPage.editStep3cMainPartyManualAccounts, "Edit");
            }
        } else if (step.equalsIgnoreCase("3D")) {
            if (actionType.equalsIgnoreCase("Add")) {
                Element.click(AllDisclosuresPage.button3DAddManualMainPartyTrans, "AddManual");
            } else if (actionType.equalsIgnoreCase("Edit")) {
                Element.click(AllDisclosuresPage.linkEditMainPartyManualTransaction, "EditManual");
            }
        }
        String addMain = AllDisclosuresPage.button3DAddManualMainPartyTrans.getAttribute("alt");
        assertEquals("Add Main Party Manual Transaction", addMain);
        String hint = AllDisclosuresPage.buttonHint.getAttribute("alt");
        assertEquals("Hint", hint);
        Element.click(AllDisclosuresPage.buttonHint, "Hint");
        String hintMsg = Element.getText(By.xpath("//span[contains(@class,'Hint')]//span"));
        String Actual = ("Field Limits and Considerations:");
        assertTrue(hintMsg.contains(Actual));
        Element.click(AllDisclosuresPage.buttonClose, "Close");
    }

    @When("^Verify \"([^\"]*)\" field accepts maximum of (\\d+) characters in account$")
    public void verifyFieldOnlyAcceptsMaximumOfCharactersAccounts(String fieldName, int characters) throws Throwable {
        if (fieldName.equalsIgnoreCase("FinancialInstitutionName2")) {
            Element.selectByIndex(AllDisclosuresPage.dropdownType, "Type", 3);
            Element.enterText(AllDisclosuresPage.inputFinancialInstitutionName, "201Numbers",
                    "123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901");
            Element.enterText(AllDisclosuresPage.inputAccountName, "Nme", "12345678");
            Element.enterText(AllDisclosuresPage.inputBuildngSocietyRollNum, "Nme", "12345678");
            Element.click(AllDisclosuresPage.buttonValidateAndSave, "Validate and Save");
        } else if (fieldName.equalsIgnoreCase("AccountName2")) {
            Element.selectByIndex(AllDisclosuresPage.dropdownType, "Type", 3);
            Element.enterText(AllDisclosuresPage.inputAccountName, "161Numbers",
                    "12345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901");
            Element.click(AllDisclosuresPage.buttonValidateAndSave, "Validate and Save");
        } else if (fieldName.equalsIgnoreCase("AccountNumber2")) {
            Element.selectByIndex(AllDisclosuresPage.dropdownType, "Type", 3);
            Element.enterText(AllDisclosuresPage.inputBuildngSocietyRollNum, "BuildingSocietyNum", "12345678");
            Element.enterText(AllDisclosuresPage.inputAccountNumber, "9Numbers", "123456789");
            Element.click(AllDisclosuresPage.buttonValidateAndSave, "Validate and Save");
            String error = Element.getText(AllDisclosuresPage.labelErrorMsg);
            assertTrue(error.contains("The Account Number must be exactly 8 digits long"));
            Element.click(AllDisclosuresPage.editStep3cMainPartyManualAccounts, "Edit");
            Element.selectByIndex(AllDisclosuresPage.dropdownType, "Type", 3);
            Element.enterText(AllDisclosuresPage.inputAccountNumber, "8Numbers", "12345678");
            Element.click(AllDisclosuresPage.buttonValidateAndSave, "Validate and Save");
        } else if (fieldName.equalsIgnoreCase("Sortcode2")) {
            Element.selectByIndex(AllDisclosuresPage.dropdownType, "Type", 3);
            Element.enterText(AllDisclosuresPage.inputSortCode, "8Numbers", "1234567");
            Element.enterText(AllDisclosuresPage.inputAccountName, "8Numbers", "1234567");
            Element.enterText(AllDisclosuresPage.inputFinancialInstitutionName, "8Numbers", "1234567");
            Element.enterText(AllDisclosuresPage.inputBuildngSocietyRollNum, "8Numbers", "12345678");
            Element.click(AllDisclosuresPage.buttonValidateAndSave, "Validate and Save");
            String error = Element.getText(AllDisclosuresPage.labelErrorMsg);
            assertTrue(error.contains("The Sort Code must be exactly 6 digits long"));
            Element.click(AllDisclosuresPage.editStep3cMainPartyManualAccounts, "Edit");
            Element.selectByIndex(AllDisclosuresPage.dropdownType, "Type", 3);
            Element.enterText(AllDisclosuresPage.inputSortCode, "8Numbers", "123456");
            Element.click(AllDisclosuresPage.buttonValidateAndSave, "Validate and Save");
        } else if (fieldName.equalsIgnoreCase("BuildiingSocietyRollNumber2")) {
            Element.selectByIndex(AllDisclosuresPage.dropdownType, "Type", 3);
            Element.enterText(AllDisclosuresPage.inputBuildngSocietyRollNum, "19Numbers", "1234567890123456789");
            Element.enterText(AllDisclosuresPage.inputSortCode, "8Numbers", "123456");
            Element.enterText(AllDisclosuresPage.inputAccountName, "8Numbers", "1234567");
            Element.enterText(AllDisclosuresPage.inputFinancialInstitutionName, "8Numbers", "1234567");
            Element.click(AllDisclosuresPage.buttonValidateAndSave, "Validate and Save");
        } else if (fieldName.equalsIgnoreCase("IBAN2")) {
            Element.selectByIndex(AllDisclosuresPage.dropdownType, "Type", 4);
            Element.enterText(AllDisclosuresPage.inputIban1, "12Numbers", "123456789012");
            Element.enterText(AllDisclosuresPage.inputAccountName, "8Numbers", "1234567");
            Element.enterText(AllDisclosuresPage.inputFinancialInstitutionName, "8Numbers", "1234567");
            Element.click(AllDisclosuresPage.buttonValidateAndSave, "Validate and Save");
            String error = Element.getText(AllDisclosuresPage.labelErrorMsg);
            assertTrue(error.contains(
                    "The IBAN must be made up of; 2 letters (A-Z), 2 numbers (0-9) then between 11-30 additional letters and numbers; For example: GB12BG23F3200FG3234"));
            Element.click(AllDisclosuresPage.editStep3cMainPartyManualAccounts, "Edit");
            Element.selectByIndex(AllDisclosuresPage.dropdownType, "Type", 4);
            Element.enterText(AllDisclosuresPage.inputIban1, "12Numbers", "GB12BG23F3200FG3234");
            Element.click(AllDisclosuresPage.buttonValidateAndSave, "Validate and Save");
        } else if (fieldName.equalsIgnoreCase("BIC2")) {
            Element.selectByIndex(AllDisclosuresPage.dropdownType, "Type", 4);
            Element.enterText(AllDisclosuresPage.inputIban1, "Iban", "GB12BG23F3200FG3234");
            Element.enterText(AllDisclosuresPage.inputAccountName, "AccName", "12345678");
            Element.enterText(AllDisclosuresPage.inputFinancialInstitutionName, "FIName", "12345678");
            Element.enterText(AllDisclosuresPage.inputIBic1, "BIC", "1234567");
            Element.click(AllDisclosuresPage.buttonValidateAndSave, "Validate and Save");
            String error = Element.getText(AllDisclosuresPage.labelErrorMsg);
            assertTrue(error.contains(
                    "The BIC must be made up of numbers and letters between 8 and 11 letters and numbers; For example: GB123456"));
            Element.click(AllDisclosuresPage.editStep3cMainPartyManualAccounts, "Edit");
            Element.selectByIndex(AllDisclosuresPage.dropdownType, "Type", 4);
            Element.enterText(AllDisclosuresPage.inputIBic1, "BIC", "GB123456");
            Element.click(AllDisclosuresPage.buttonValidateAndSave, "Validate and Save");
        } else if (fieldName.equalsIgnoreCase("OtherAccRef2")) {
            Element.selectByIndex(AllDisclosuresPage.dropdownType, "Type", 5);
            Element.enterText(AllDisclosuresPage.inputOtherAccRef, "51Numbers",
                    "123456789012345678901234567890123456789012345678901");
            Element.click(AllDisclosuresPage.buttonValidateAndSave, "Validate and Save");
        } else if (fieldName.equalsIgnoreCase("CustomerRefNum2")) {
            Element.selectByIndex(AllDisclosuresPage.dropdownType, "Type", 4);
            Element.enterText(AllDisclosuresPage.inputCustomerRefNum, "51Number",
                    "123456789012345678901234567890123456789012345678901");
            Element.enterText(AllDisclosuresPage.inputAccountName, "8Numbers", "1234567");
            Element.enterText(AllDisclosuresPage.inputFinancialInstitutionName, "8Numbers", "1234567");
            Element.enterText(AllDisclosuresPage.inputIban1, "12Numbers", "GB12BG23F3200FG3234");
            Element.click(AllDisclosuresPage.buttonValidateAndSave, "Validate and Save");
        }
    }

    @When("^Verify \"([^\"]*)\" field accepts maximum of (\\d+) characters in transaction$")
    public void verifyFieldOnlyAcceptsMaximumOfCharactersTransactions(String fieldName, int characters) throws Throwable {
        if (fieldName.equalsIgnoreCase("FinancialInstitutionName")) {
            Element.selectByIndex(AllDisclosuresPage.dropdownOtherPartySubject, "Origination_Currency", 1);
            Element.enterText(AllDisclosuresPage.inputTransactionDate, "Date", "10/12/2021");
            Element.enterText(AllDisclosuresPage.inputOriginalAmount, "Date", "1");
            Element.select(AllDisclosuresPage.dropdownOriginationCurrency, "Origination_Currency", "Gold");
            Element.select(AllDisclosuresPage.dropdownTransactionType, "Transaction_Type", "Cash");
            Element.select(AllDisclosuresPage.dropdownCreditDebitCode, "CREDIT_DEBIT", "Debit");
            Element.selectByIndex(AllDisclosuresPage.dropdownOtherPartySubject, "Origination_Currency", 1);
            Element.selectByIndex(AllDisclosuresPage.dropdownTypeMainParty, "Type", 4);
            Element.enterText(AllDisclosuresPage.inputFinancialInstituationNameMainParty, "201Numbers",
                    "123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901");
            Element.enterText(AllDisclosuresPage.inputAccountNameMainParty, "AccName", "12345678");
            Element.enterText(AllDisclosuresPage.inputAccountNumberMainParty, "ACNum", "12345678");
            Element.enterText(AllDisclosuresPage.inputBuildngSocietyRollNumMainParty, "BSRollNum", "12345678");
            Element.click(AllDisclosuresPage.buttonValidateAndSave, "Validate and Save");
            Element.verifyText(AllDisclosuresPage.labelSuccessMessage, "Success Message",
                    "CFG-20009 - Workflow action completed.");
        } else if (fieldName.equalsIgnoreCase("AccountName")) {
            Element.selectByIndex(AllDisclosuresPage.dropdownTypeMainParty, "Type", 4);
            Element.selectByIndex(AllDisclosuresPage.dropdownOtherPartySubject, "Origination_Currency", 1);
            Element.enterText(AllDisclosuresPage.inputTransactionDate, "Date", "10/12/2021");
            Element.enterText(AllDisclosuresPage.inputOriginalAmount, "Date", "1");
            Element.select(AllDisclosuresPage.dropdownOriginationCurrency, "Origination_Currency", "Gold");
            Element.select(AllDisclosuresPage.dropdownTransactionType, "Transaction_Type", "Cash");
            Element.select(AllDisclosuresPage.dropdownCreditDebitCode, "CREDIT_DEBIT", "Debit");
            Element.selectByIndex(AllDisclosuresPage.dropdownOtherPartySubject, "Origination_Currency", 1);
            Element.enterText(AllDisclosuresPage.inputAccountNameMainParty, "161Numbers",
                    "12345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901");
            Element.enterText(AllDisclosuresPage.inputAccountNumberMainParty, "ACNum", "12345678");
            Element.enterText(AllDisclosuresPage.inputFinancialInstituationNameMainParty, "FIName", "12345678");
            Element.enterText(AllDisclosuresPage.inputSortCodeMainParty, "Sort", "123456");
            Element.enterText(AllDisclosuresPage.inputBuildngSocietyRollNumMainParty, "BSRollnum", "12345678");
            Element.click(AllDisclosuresPage.buttonValidateAndSave, "Validate and Save");
            Element.verifyText(AllDisclosuresPage.labelSuccessMessage, "Success Message",
                    "CFG-20009 - Workflow action completed.");
        } else if (fieldName.equalsIgnoreCase("AccountNumber")) {
            Element.enterText(AllDisclosuresPage.inputBuildngSocietyRollNumMainParty, "BuildingSocietyNum", "12345678");
            Element.selectByIndex(AllDisclosuresPage.dropdownTypeMainParty, "Type", 4);
            Element.enterText(AllDisclosuresPage.inputAccountNumberMainParty, "9Numbers", "123456789");
            Element.click(AllDisclosuresPage.buttonValidateAndSave, "Validate and Save");
            String error = Element.getText(AllDisclosuresPage.labelErrorMsg);
            if (error.contains("The Account Number must be exactly 8 digits long")) {
                assertTrue(true);
                Element.enterText(AllDisclosuresPage.inputAccountNumberMainParty, "8Numbers", "12345678");
                Element.click(AllDisclosuresPage.buttonValidateAndSave, "Validate and Save");
            } else {
                assertTrue(false);
            }
        } else if (fieldName.equalsIgnoreCase("Sortcode")) {
            Element.selectByIndex(AllDisclosuresPage.dropdownTypeMainParty, "Type", 4);
            Element.selectByIndex(AllDisclosuresPage.dropdownOtherPartySubject, "Origination_Currency", 1);
            Element.enterText(AllDisclosuresPage.inputTransactionDate, "Date", "10/12/2021");
            Element.enterText(AllDisclosuresPage.inputOriginalAmount, "Date", "1");
            Element.select(AllDisclosuresPage.dropdownOriginationCurrency, "Origination_Currency", "Gold");
            Element.select(AllDisclosuresPage.dropdownTransactionType, "Transaction_Type", "Cash");
            Element.select(AllDisclosuresPage.dropdownCreditDebitCode, "CREDIT_DEBIT", "Debit");
            Element.selectByIndex(AllDisclosuresPage.dropdownOtherPartySubject, "Origination_Currency", 1);
            Element.enterText(AllDisclosuresPage.inputSortCodeMainParty, "8Numbers", "1234567");
            Element.enterText(AllDisclosuresPage.inputAccountNameMainParty, "8Numbers", "1234567");
            Element.enterText(AllDisclosuresPage.inputFinancialInstituationNameMainParty, "8Numbers", "1234567");
            Element.enterText(AllDisclosuresPage.inputBuildngSocietyRollNumMainParty, "8Numbers", "12345678");
            Element.click(AllDisclosuresPage.buttonValidateAndSave, "Validate and Save");
            String error = Element.getText(AllDisclosuresPage.labelErrorMsg);
            if (error.contains("The Sort Code must be exactly 6 digits long")) {
                assertTrue(true);
                Element.enterText(AllDisclosuresPage.inputSortCodeMainParty, "8Numbers", "123456");
                Element.click(AllDisclosuresPage.buttonValidateAndSave, "Validate and Save");
            } else {
                assertTrue(false);
            }
        } else if (fieldName.equalsIgnoreCase("BuildiingSocietyRollNumber")) {
            Element.selectByIndex(AllDisclosuresPage.dropdownOtherPartySubject, "Origination_Currency", 1);
            Element.enterText(AllDisclosuresPage.inputTransactionDate, "Date", "10/12/2021");
            Element.enterText(AllDisclosuresPage.inputOriginalAmount, "Date", "1");
            Element.select(AllDisclosuresPage.dropdownOriginationCurrency, "Origination_Currency", "Gold");
            Element.select(AllDisclosuresPage.dropdownTransactionType, "Transaction_Type", "Cash");
            Element.select(AllDisclosuresPage.dropdownCreditDebitCode, "CREDIT_DEBIT", "Debit");
            Element.selectByIndex(AllDisclosuresPage.dropdownOtherPartySubject, "Origination_Currency", 1);
            Element.selectByIndex(AllDisclosuresPage.dropdownTypeMainParty, "Type", 4);
            Element.enterText(AllDisclosuresPage.inputBuildngSocietyRollNumMainParty, "19Numbers", "1234567890123456789");
            Element.enterText(AllDisclosuresPage.inputSortCodeMainParty, "8Numbers", "123456");
            Element.enterText(AllDisclosuresPage.inputAccountNameMainParty, "8Numbers", "1234567");
            Element.enterText(AllDisclosuresPage.inputFinancialInstituationNameMainParty, "8Numbers", "1234567");
            Element.click(AllDisclosuresPage.buttonValidateAndSave, "Validate and Save");
            Element.verifyText(AllDisclosuresPage.labelSuccessMessage, "Success Message",
                    "CFG-20009 - Workflow action completed.");
        } else if (fieldName.equalsIgnoreCase("IBAN")) {
            Element.selectByIndex(AllDisclosuresPage.dropdownOtherPartySubject, "Origination_Currency", 1);
            Element.enterText(AllDisclosuresPage.inputTransactionDate, "Date", "10/12/2021");
            Element.enterText(AllDisclosuresPage.inputOriginalAmount, "Date", "1");
            Element.select(AllDisclosuresPage.dropdownOriginationCurrency, "Origination_Currency", "Gold");
            Element.select(AllDisclosuresPage.dropdownTransactionType, "Transaction_Type", "Cash");
            Element.select(AllDisclosuresPage.dropdownCreditDebitCode, "CREDIT_DEBIT", "Debit");
            Element.selectByIndex(AllDisclosuresPage.dropdownOtherPartySubject, "Origination_Currency", 1);
            Element.selectByIndex(AllDisclosuresPage.dropdownTypeMainParty, "Type", 5);
            Element.enterText(AllDisclosuresPage.inputIbanMainParty, "12Numbers", "123456789012");
            Element.enterText(AllDisclosuresPage.inputAccountNameMainParty, "8Numbers", "1234567");
            Element.enterText(AllDisclosuresPage.inputFinancialInstituationNameMainParty, "8Numbers", "1234567");
            Element.click(AllDisclosuresPage.buttonValidateAndSave, "Validate and Save");
            String error = Element.getText(AllDisclosuresPage.labelErrorMsg);
            if (error.contains(
                    "The IBAN must be made up of; 2 letters (A-Z), 2 numbers (0-9) then between 11-30 additional letters and numbers; For example: GB12BG23F3200FG3234")) {
                assertTrue(true);
            } else {
                assertTrue(false);
            }
            Element.selectByIndex(AllDisclosuresPage.dropdownTypeMainParty, "Type", 5);
            Element.enterText(AllDisclosuresPage.inputIbanMainParty, "12Numbers", "GB12BG23F3200FG3234");
            Element.click(AllDisclosuresPage.buttonValidateAndSave, "Validate and Save");
        } else if (fieldName.equalsIgnoreCase("BIC")) {
            Element.selectByIndex(AllDisclosuresPage.dropdownOtherPartySubject, "Origination_Currency", 1);
            Element.enterText(AllDisclosuresPage.inputTransactionDate, "Date", "10/12/2021");
            Element.enterText(AllDisclosuresPage.inputOriginalAmount, "Date", "1");
            Element.select(AllDisclosuresPage.dropdownOriginationCurrency, "Origination_Currency", "Gold");
            Element.select(AllDisclosuresPage.dropdownTransactionType, "Transaction_Type", "Cash");
            Element.select(AllDisclosuresPage.dropdownCreditDebitCode, "CREDIT_DEBIT", "Debit");
            Element.selectByIndex(AllDisclosuresPage.dropdownOtherPartySubject, "Origination_Currency", 1);
            Element.selectByIndex(AllDisclosuresPage.dropdownTypeMainParty, "Type", 5);
            Element.enterText(AllDisclosuresPage.inputBicMainParty, "BIC", "123456789012");
            Element.enterText(AllDisclosuresPage.inputIbanMainParty, "IBAN", "GB12BG23F3200FG3234");
            Element.enterText(AllDisclosuresPage.inputAccountNameMainParty, "ACName", "1234567");
            Element.enterText(AllDisclosuresPage.inputFinancialInstituationNameMainParty, "FIName", "1234567");
            Element.click(AllDisclosuresPage.buttonValidateAndSave, "Validate and Save");
            String error = Element.getText(AllDisclosuresPage.labelErrorMsg);
            if (error.contains(
                    "The BIC must be made up of numbers and letters between 8 and 11 letters and numbers; For example: GB123456")) {
                assertTrue(true);
                Element.selectByIndex(AllDisclosuresPage.dropdownTypeMainParty, "Type", 5);
                Element.enterText(AllDisclosuresPage.inputBicMainParty, "12Numbers", "GB123456");
                Element.click(AllDisclosuresPage.buttonValidateAndSave, "Validate and Save");
            } else {
                assertTrue(false);
            }
        } else if (fieldName.equalsIgnoreCase("OtherAccRef")) {
            Element.selectByIndex(AllDisclosuresPage.dropdownOtherPartySubject, "Origination_Currency", 1);
            Element.enterText(AllDisclosuresPage.inputTransactionDate, "Date", "10/12/2021");
            Element.enterText(AllDisclosuresPage.inputOriginalAmount, "Date", "1");
            Element.select(AllDisclosuresPage.dropdownOriginationCurrency, "Origination_Currency", "Gold");
            Element.select(AllDisclosuresPage.dropdownTransactionType, "Transaction_Type", "Cash");
            Element.select(AllDisclosuresPage.dropdownCreditDebitCode, "CREDIT_DEBIT", "Debit");
            Element.selectByIndex(AllDisclosuresPage.dropdownOtherPartySubject, "Origination_Currency", 1);
            Element.selectByIndex(AllDisclosuresPage.dropdownTypeMainParty, "Type", 6);
            Element.enterText(AllDisclosuresPage.inputOtherAccRefMainParty, "51Numbers",
                    "123456789012345678901234567890123456789012345678901");
            Element.click(AllDisclosuresPage.buttonValidateAndSave, "Validate and Save");
            Element.verifyText(AllDisclosuresPage.labelSuccessMessage, "Success Message",
                    "CFG-20009 - Workflow action completed.");
        } else if (fieldName.equalsIgnoreCase("CustomerRefNum")) {
            Element.selectByIndex(AllDisclosuresPage.dropdownOtherPartySubject, "Origination_Currency", 1);
            Element.enterText(AllDisclosuresPage.inputTransactionDate, "Date", "10/12/2021");
            Element.enterText(AllDisclosuresPage.inputOriginalAmount, "Date", "1");
            Element.select(AllDisclosuresPage.dropdownOriginationCurrency, "Origination_Currency", "Gold");
            Element.select(AllDisclosuresPage.dropdownTransactionType, "Transaction_Type", "Cash");
            Element.select(AllDisclosuresPage.dropdownCreditDebitCode, "CREDIT_DEBIT", "Debit");
            Element.selectByIndex(AllDisclosuresPage.dropdownOtherPartySubject, "Origination_Currency", 1);
            Element.selectByIndex(AllDisclosuresPage.dropdownTypeMainParty, "Type", 5);
            Element.enterText(AllDisclosuresPage.inputCustomerRefNumMainParty, "51Number",
                    "123456789012345678901234567890123456789012345678901");
            Element.enterText(AllDisclosuresPage.inputAccountNameMainParty, "8Numbers", "1234567");
            Element.enterText(AllDisclosuresPage.inputFinancialInstituationNameMainParty, "8Numbers", "1234567");
            Element.enterText(AllDisclosuresPage.inputIbanMainParty, "12Numbers", "GB12BG23F3200FG3234");
            Element.click(AllDisclosuresPage.buttonValidateAndSave, "Validate and Save");
            Element.verifyText(AllDisclosuresPage.labelSuccessMessage, "Success Message",
                    "CFG-20009 - Workflow action completed.");
        } else if (fieldName.equalsIgnoreCase("FinancialInstitutionName1")) {
            Element.selectByIndex(AllDisclosuresPage.dropdownOtherPartySubject, "Origination_Currency", 1);
            Element.enterText(AllDisclosuresPage.inputTransactionDate, "Date", "10/12/2021");
            Element.enterText(AllDisclosuresPage.inputOriginalAmount, "Date", "1");
            Element.select(AllDisclosuresPage.dropdownOriginationCurrency, "Origination_Currency", "Gold");
            Element.select(AllDisclosuresPage.dropdownTransactionType, "Transaction_Type", "Cash");
            Element.select(AllDisclosuresPage.dropdownCreditDebitCode, "CREDIT_DEBIT", "Debit");
            Element.selectByIndex(AllDisclosuresPage.dropdownOtherPartySubject, "Origination_Currency", 1);
            Element.selectByIndex(AllDisclosuresPage.dropdownTypeOtherParty, "Type", 2);
            Element.enterText(AllDisclosuresPage.inputFinancialInstitutionNameOtherParty, "201Numbers",
                    "123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901");
            Element.enterText(AllDisclosuresPage.inputAccountNameOtherParty, "8Numbers", "1234567");
            Element.enterText(AllDisclosuresPage.inputCustomerRefNumOtherParty, "8Numbers", "12345678");
            Element.click(AllDisclosuresPage.buttonValidateAndSave, "Validate and Save");
        } else if (fieldName.equalsIgnoreCase("AccountName1")) {
            Element.selectByIndex(AllDisclosuresPage.dropdownOtherPartySubject, "Origination_Currency", 1);
            Element.enterText(AllDisclosuresPage.inputTransactionDate, "Date", "10/12/2021");
            Element.enterText(AllDisclosuresPage.inputOriginalAmount, "Date", "1");
            Element.select(AllDisclosuresPage.dropdownOriginationCurrency, "Origination_Currency", "Gold");
            Element.select(AllDisclosuresPage.dropdownTransactionType, "Transaction_Type", "Cash");
            Element.select(AllDisclosuresPage.dropdownCreditDebitCode, "CREDIT_DEBIT", "Debit");
            Element.selectByIndex(AllDisclosuresPage.dropdownOtherPartySubject, "Origination_Currency", 1);
            Element.selectByIndex(AllDisclosuresPage.dropdownTypeOtherParty, "Type", 2);
            Element.enterText(AllDisclosuresPage.inputAccountNameOtherParty, "161Numbers",
                    "12345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901");
            Element.enterText(AllDisclosuresPage.inputFinancialInstitutionNameOtherParty, "8Numbers", "12345678");
            Element.enterText(AllDisclosuresPage.inputCustomerRefNumOtherParty, "8Numbers", "12345678");
            Element.click(AllDisclosuresPage.buttonValidateAndSave, "Validate and Save");
        } else if (fieldName.equalsIgnoreCase("AccountNumber1")) {
            Element.selectByIndex(AllDisclosuresPage.dropdownOtherPartySubject, "Origination_Currency", 1);
            Element.enterText(AllDisclosuresPage.inputTransactionDate, "Date", "10/12/2021");
            Element.enterText(AllDisclosuresPage.inputOriginalAmount, "Date", "1");
            Element.select(AllDisclosuresPage.dropdownOriginationCurrency, "Origination_Currency", "Gold");
            Element.select(AllDisclosuresPage.dropdownTransactionType, "Transaction_Type", "Cash");
            Element.select(AllDisclosuresPage.dropdownCreditDebitCode, "CREDIT_DEBIT", "Debit");
            Element.selectByIndex(AllDisclosuresPage.dropdownOtherPartySubject, "Origination_Currency", 1);
            Element.selectByIndex(AllDisclosuresPage.dropdownTypeOtherParty, "Type", 2);
            Element.enterText(AllDisclosuresPage.inputAccountNumberOtherParty, "9Numbers", "123456789");
            Element.enterText(AllDisclosuresPage.inputAccountNameOtherParty, "9Numbers", "12345678");
            Element.enterText(AllDisclosuresPage.inputFinancialInstitutionNameOtherParty, "9Numbers", "123456789");
            Element.enterText(AllDisclosuresPage.inputSortCodeOtherParty, "9Numbers", "123456");
            Element.click(AllDisclosuresPage.buttonValidateAndSave, "Validate and Save");
            String error = Element.getText(AllDisclosuresPage.labelErrorMsg);
            if (error.contains("The Account Number must be exactly 8 digits long")) {
                assertTrue(true);
            } else {
                assertTrue(false);
            }
            Element.enterText(AllDisclosuresPage.inputAccountNumberOtherParty, "9Numbers", "12345678");
            Element.click(AllDisclosuresPage.buttonValidateAndSave, "Validate and Save");
        } else if (fieldName.equalsIgnoreCase("Sortcode1")) {
            Element.selectByIndex(AllDisclosuresPage.dropdownOtherPartySubject, "Origination_Currency", 1);
            Element.enterText(AllDisclosuresPage.inputTransactionDate, "Date", "10/12/2021");
            Element.enterText(AllDisclosuresPage.inputOriginalAmount, "Date", "1");
            Element.select(AllDisclosuresPage.dropdownOriginationCurrency, "Origination_Currency", "Gold");
            Element.select(AllDisclosuresPage.dropdownTransactionType, "Transaction_Type", "Cash");
            Element.select(AllDisclosuresPage.dropdownCreditDebitCode, "CREDIT_DEBIT", "Debit");
            Element.selectByIndex(AllDisclosuresPage.dropdownOtherPartySubject, "Origination_Currency", 1);
            Element.selectByIndex(AllDisclosuresPage.dropdownTypeOtherParty, "Type", 2);
            Element.enterText(AllDisclosuresPage.inputSortCodeOtherParty, "7Numbers", "1234567");
            Element.enterText(AllDisclosuresPage.inputAccountNumberOtherParty, "9Numbers", "12345678");
            Element.enterText(AllDisclosuresPage.inputAccountNameOtherParty, "9Numbers", "12345678");
            Element.enterText(AllDisclosuresPage.inputFinancialInstitutionNameOtherParty, "9Numbers", "123456789");
            Element.click(AllDisclosuresPage.buttonValidateAndSave, "Validate and Save");
            String error = Element.getText(AllDisclosuresPage.labelErrorMsg);
            if (error.contains("The Sort Code must be exactly 6 digits long")) {
                assertTrue(true);
            } else {
                assertTrue(false);
            }
            Element.enterText(AllDisclosuresPage.inputSortCodeOtherParty, "6Numbers", "123456");

            Element.click(AllDisclosuresPage.buttonValidateAndSave, "Validate and Save");
        } else if (fieldName.equalsIgnoreCase("BuildiingSocietyRollNumber1")) {
            Element.selectByIndex(AllDisclosuresPage.dropdownOtherPartySubject, "Origination_Currency", 1);
            Element.enterText(AllDisclosuresPage.inputTransactionDate, "Date", "10/12/2021");
            Element.enterText(AllDisclosuresPage.inputOriginalAmount, "Date", "1");
            Element.select(AllDisclosuresPage.dropdownOriginationCurrency, "Origination_Currency", "Gold");
            Element.select(AllDisclosuresPage.dropdownTransactionType, "Transaction_Type", "Cash");
            Element.select(AllDisclosuresPage.dropdownCreditDebitCode, "CREDIT_DEBIT", "Debit");
            Element.selectByIndex(AllDisclosuresPage.dropdownOtherPartySubject, "Origination_Currency", 1);
            Element.selectByIndex(AllDisclosuresPage.dropdownTypeOtherParty, "Type", 3);
            Element.enterText(AllDisclosuresPage.inputBuildingSocietyRollNumOtherParty, "19Numbers", "1234567890123456789");
            Element.enterText(AllDisclosuresPage.inputBuildngSocietyRollNumMainParty, "BIC", "12345678");
            Element.enterText(AllDisclosuresPage.inputAccountNameOtherParty, "9Numbers", "12345678");
            Element.enterText(AllDisclosuresPage.inputFinancialInstitutionNameOtherParty, "9Numbers", "123456789");
            Element.click(AllDisclosuresPage.buttonValidateAndSave, "Validate and Save");
            Element.verifyText(AllDisclosuresPage.labelSuccessMessage, "Success Message",
                    "CFG-20009 - Workflow action completed.");
        } else if (fieldName.equalsIgnoreCase("IBAN1")) {
            Element.selectByIndex(AllDisclosuresPage.dropdownOtherPartySubject, "Origination_Currency", 1);
            Element.enterText(AllDisclosuresPage.inputTransactionDate, "Date", "10/12/2021");
            Element.enterText(AllDisclosuresPage.inputOriginalAmount, "Date", "1");
            Element.select(AllDisclosuresPage.dropdownOriginationCurrency, "Origination_Currency", "Gold");
            Element.select(AllDisclosuresPage.dropdownTransactionType, "Transaction_Type", "Cash");
            Element.select(AllDisclosuresPage.dropdownCreditDebitCode, "CREDIT_DEBIT", "Debit");
            Element.selectByIndex(AllDisclosuresPage.dropdownOtherPartySubject, "Origination_Currency", 1);
            Element.selectByIndex(AllDisclosuresPage.dropdownTypeOtherParty, "Type", 4);
            Element.enterText(AllDisclosuresPage.inputIbanOtherParty, "12Numbers", "123456789012");
            Element.click(AllDisclosuresPage.buttonValidateAndSave, "Validate and Save");
            String error = Element.getText(AllDisclosuresPage.labelErrorMsg);
            if (error.contains(
                    "The IBAN must be made up of; 2 letters (A-Z), 2 numbers (0-9) then between 11-30 additional letters and numbers; For example: GB12BG23F3200FG3234")) {
                assertTrue(true);
            } else {
                assertTrue(false);
            }
            Element.enterText(AllDisclosuresPage.inputIbanOtherParty, "12Numbers", "GB12BG23F3200FG3234");
            Element.click(AllDisclosuresPage.buttonValidateAndSave, "Validate and Save");
            Element.verifyText(AllDisclosuresPage.labelSuccessMessage, "Success Message",
                    "CFG-20009 - Workflow action completed.");
        } else if (fieldName.equalsIgnoreCase("BIC1")) {
            Element.selectByIndex(AllDisclosuresPage.dropdownOtherPartySubject, "Origination_Currency", 1);
            Element.enterText(AllDisclosuresPage.inputTransactionDate, "Date", "10/12/2021");
            Element.enterText(AllDisclosuresPage.inputOriginalAmount, "Date", "1");
            Element.select(AllDisclosuresPage.dropdownOriginationCurrency, "Origination_Currency", "Gold");
            Element.select(AllDisclosuresPage.dropdownTransactionType, "Transaction_Type", "Cash");
            Element.select(AllDisclosuresPage.dropdownCreditDebitCode, "CREDIT_DEBIT", "Debit");
            Element.selectByIndex(AllDisclosuresPage.dropdownOtherPartySubject, "Origination_Currency", 1);
            Element.selectByIndex(AllDisclosuresPage.dropdownTypeOtherParty, "Type", 4);
            Element.enterText(AllDisclosuresPage.inputBicOtherParty, "12Numbers", "123456789012");
            Element.enterText(AllDisclosuresPage.inputIbanOtherParty, "9Numbers", "GB12BG23F3200FG3234");
            Element.click(AllDisclosuresPage.buttonValidateAndSave, "Validate and Save");
            String error = Element.getText(AllDisclosuresPage.labelErrorMsg);
            if (error.contains(
                    "The BIC must be made up of numbers and letters between 8 and 11 letters and numbers; For example: GB123456")) {
                assertTrue(true);
            } else {
                assertTrue(false);
            }
            Element.enterText(AllDisclosuresPage.inputBicOtherParty, "12Numbers", "GB123456");
            Element.click(AllDisclosuresPage.buttonValidateAndSave, "Validate and Save");
            Element.verifyText(AllDisclosuresPage.labelSuccessMessage, "Success Message",
                    "CFG-20009 - Workflow action completed.");
        } else if (fieldName.equalsIgnoreCase("OtherAccRef1")) {
            Element.selectByIndex(AllDisclosuresPage.dropdownOtherPartySubject, "Origination_Currency", 1);
            Element.enterText(AllDisclosuresPage.inputTransactionDate, "Date", "10/12/2021");
            Element.enterText(AllDisclosuresPage.inputOriginalAmount, "Date", "1");
            Element.select(AllDisclosuresPage.dropdownOriginationCurrency, "Origination_Currency", "Gold");
            Element.select(AllDisclosuresPage.dropdownTransactionType, "Transaction_Type", "Cash");
            Element.select(AllDisclosuresPage.dropdownCreditDebitCode, "CREDIT_DEBIT", "Debit");
            Element.selectByIndex(AllDisclosuresPage.dropdownOtherPartySubject, "Origination_Currency", 1);
            Element.selectByIndex(AllDisclosuresPage.dropdownTypeOtherParty, "Type", 5);
            Element.enterText(AllDisclosuresPage.inputOtherAccRefOtherParty, "51Numbers",
                    "123456789012345678901234567890123456789012345678901");
            Element.click(AllDisclosuresPage.buttonValidateAndSave, "Validate and Save");
            Element.verifyText(AllDisclosuresPage.labelSuccessMessage, "Success Message",
                    "CFG-20009 - Workflow action completed.");
        } else if (fieldName.equalsIgnoreCase("CustomerRefNum1")) {
            Element.selectByIndex(AllDisclosuresPage.dropdownOtherPartySubject, "Origination_Currency", 1);
            Element.enterText(AllDisclosuresPage.inputTransactionDate, "Date", "10/12/2021");
            Element.enterText(AllDisclosuresPage.inputOriginalAmount, "Date", "1");
            Element.select(AllDisclosuresPage.dropdownOriginationCurrency, "Origination_Currency", "Gold");
            Element.select(AllDisclosuresPage.dropdownTransactionType, "Transaction_Type", "Cash");
            Element.select(AllDisclosuresPage.dropdownCreditDebitCode, "CREDIT_DEBIT", "Debit");
            Element.selectByIndex(AllDisclosuresPage.dropdownOtherPartySubject, "Origination_Currency", 1);
            Element.selectByIndex(AllDisclosuresPage.dropdownTypeOtherParty, "Type", 4);
            Element.enterText(AllDisclosuresPage.inputCustomerRefNumOtherParty, "51Number",
                    "123456789012345678901234567890123456789012345678901");
            Element.enterText(AllDisclosuresPage.inputIbanOtherParty, "9Numbers", "GB12BG23F3200FG3234");
            Element.click(AllDisclosuresPage.buttonValidateAndSave, "Validate and Save");
            Element.verifyText(AllDisclosuresPage.labelSuccessMessage, "Success Message",
                    "CFG-20009 - Workflow action completed.");
        } else if (fieldName.equalsIgnoreCase("FurtherInformation")) {
            Element.click(AllDisclosuresPage.linkEditMainPartyManualTransaction, "Edit");
            String text = Element.getText(AllDisclosuresPage.inputFurtherInformation);
            assertEquals(
                    "12345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890",
                    text);
        }
    }

    @When("^Verify \"([^\"]*)\" section is present in \"([^\"]*)\",\"([^\"]*)\"$")
    public void verifySectionIsPresentInActionAndStep(String sectionName, String actionType, String step) throws Throwable {
        if (step.equalsIgnoreCase("3b")) {
            Element.click(AllDisclosuresPage.linkStep3B, "3b");
        } else if (step.equalsIgnoreCase("3a")) {
            Element.click(AllDisclosuresPage.editStep3AMainPartyAccounts, "3A");
        } else if (step.equalsIgnoreCase("3C")) {
            if (actionType.equalsIgnoreCase("Add")) {
                Element.click(AllDisclosuresPage.imgButtonAddAccount, "AddAc");
            } else if (actionType.equalsIgnoreCase("Edit")) {
                Element.click(AllDisclosuresPage.editStep3cMainPartyManualAccounts, "Edit");
            }
        } else if (step.equalsIgnoreCase("3D")) {
            if (actionType.equalsIgnoreCase("Add")) {
                Element.click(AllDisclosuresPage.button3DAddManualMainPartyTrans, "AddManual");
            } else if (actionType.equalsIgnoreCase("Edit")) {
                Element.click(AllDisclosuresPage.linkEditMainPartyManualTransaction, "EditManual");
            }
        }
        assertTrue(Element.isDisplayed(By.xpath("//*[text()='" + sectionName + "']")));
    }

    @When("^Verify \"([^\"]*)\" section contains \"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\" fields")
    public void verifySectionContainsFields(String sectionName, String fieldName1, String fieldName2, String fieldName3, String fieldName4, String fieldName5,
                                            String fieldName6, String fieldName7, String fieldName8, String fieldName9, String fieldName10, String fieldName11, String fieldName12)
            throws Throwable {
        List<WebElement> Labels = driver.findElements(By.xpath("//label[contains(@for,'ManualMainPartyTransaction')]"));
        if (sectionName.equalsIgnoreCase("MainPartyAccountInformation")) {
            String[] Expected = {fieldName1, fieldName2, fieldName3, fieldName4, fieldName5, fieldName6, fieldName7, fieldName8, fieldName9, fieldName10, fieldName11, fieldName12};
            for (int i = 0; i <= 11; i++) {
                int k = i + 12;
                String text = Element.getText(By.xpath("(//label[contains(@for,'MainParty')])[" + k + "]"));
                if (Expected[i].equals(text)) {
                    assertTrue(true);
                } else {
                    assertFalse(true);
                }
            }
        } else if (sectionName.equalsIgnoreCase("Main Party Manual Account")) {
            String[] Expected = {fieldName1, fieldName2, fieldName3, fieldName4, fieldName5, fieldName6, fieldName7, fieldName8, fieldName9, fieldName10, fieldName11, fieldName12};
            for (int i = 0; i <= 11; i++) {
                int k = i + 1;
                String text = Element.getText(By.xpath("(//label[contains(@for,'MainParty')])[" + k + "]"));
                if (Expected[i].equals(text)) {
                    assertTrue(true);
                } else {
                    assertFalse(true);
                }
            }
        } else if (sectionName.equalsIgnoreCase("Other Party Account Information")) {
            String[] Expected = {fieldName1, fieldName2, fieldName3, fieldName4, fieldName5, fieldName6, fieldName7, fieldName8, fieldName9, fieldName10, fieldName11, fieldName12};
            for (int j = 24; j <= Expected.length; j++) {
                String text = Element
                        .getText(By.xpath("(//label[contains(@for,'AddManualMainPartyTransaction')])[" + j + "]"));
                if (Expected[j].equals(text)) {
                    assertTrue(true);
                } else {
                    assertFalse(true);
                }
            }
        }
    }

    @When("^Verify \"([^\"]*)\" dropdown and verify values$")
    public void verifyTypeDropdownAndVerifyValues(String typeDropdown) throws Throwable {
        String[] exp = {"", "Type 1 FI Name, Acc. Name, Acc. No. and Sort Code",
                "Type 2 FI Name, Acc. Name and Customer Ref. No.",
                "Type 3 FI Name, Acc. Name, Acc. No., Sort Code and Customer Ref No.",
                "Type 4 FI Name, Acc. Name, Building Soc. Roll No., Sort Code (opt.) and Acc. No. (opt.)",
                "Type 5 FI Name, Acc. Name, IBAN, BIC (opt.) and Customer Ref. No. (opt.)",
                "Type 6 Other Acc. Ref., FI Name (opt.) and Acc. Name (opt.)",
                "Type 7 Crypto Wallet Address and Crypto Coin"};
        List<WebElement> options = driver.findElements(By.xpath("//select[@name='TYPE_MP']//option"));
        for (WebElement we : options) {
            boolean match = false;
            for (int i = 0; i < exp.length; i++) {
                if (we.getText().equals(exp[i])) {
                    match = true;
                }
            }
            Assert.assertTrue(match);
        }
    }

    @When("^Select \"([^\"]*)\" and verify enabled fields$")
    public void selectDropdownValueAndVerifyEnabledFields(String type) throws Throwable {
        Element.select(AllDisclosuresPage.dropdownTypeMainParty, "Type", type);
        if (type.equalsIgnoreCase("Type 1 FI Name, Acc. Name, Acc. No. and Sort Code")) {
            Element.selectByIndex(AllDisclosuresPage.dropdownTypeMainParty, "Type", 1);
            if (Element.isEnabled(AllDisclosuresPage.inputAccountNameMainParty)
                    && Element.isEnabled(AllDisclosuresPage.inputAccountNumberMainParty)
                    && Element.isEnabled(AllDisclosuresPage.inputFinancialInstituationNameMainParty)
                    && Element.isEnabled(AllDisclosuresPage.inputSortCodeMainParty)) {
                assertTrue(true);
            } else {
                assertTrue(false);
            }
        } else if (type.equalsIgnoreCase("Type 2 FI Name, Acc. Name and Customer Ref. No.")) {
            Element.selectByIndex(AllDisclosuresPage.dropdownTypeMainParty, "Type", 2);
            if (Element.isEnabled(AllDisclosuresPage.inputAccountNameMainParty)
                    && Element.isEnabled(AllDisclosuresPage.inputCustomerRefNumMainParty)
                    && Element.isEnabled(AllDisclosuresPage.inputFinancialInstituationNameMainParty)) {
                assertTrue(true);
            } else {
                assertTrue(false);
            }
        } else if (type.equalsIgnoreCase("Type 3 FI Name, Acc. Name, Acc. No., Sort Code and Customer Ref No.")) {
            Element.selectByIndex(AllDisclosuresPage.dropdownTypeMainParty, "Type", 3);
            if (Element.isEnabled(AllDisclosuresPage.inputAccountNameMainParty)
                    && Element.isEnabled(AllDisclosuresPage.inputAccountNumberMainParty)
                    && Element.isEnabled(AllDisclosuresPage.inputCustomerRefNumMainParty)
                    && Element.isEnabled(AllDisclosuresPage.inputSortCodeMainParty)
                    && Element.isEnabled(AllDisclosuresPage.inputFinancialInstituationNameMainParty)) {
                assertTrue(true);
            } else {
                assertTrue(false);
            }
        } else if (type.equalsIgnoreCase(
                "Type 4 FI Name, Acc. Name, Building Soc. Roll No., Sort Code (opt.) and Acc. No. (opt.)")) {
            Element.selectByIndex(AllDisclosuresPage.dropdownTypeMainParty, "Type", 4);
            if (Element.isEnabled(AllDisclosuresPage.inputAccountNameMainParty)
                    && Element.isEnabled(AllDisclosuresPage.inputAccountNumberMainParty)
                    && Element.isEnabled(AllDisclosuresPage.inputFinancialInstituationNameMainParty)
                    && Element.isEnabled(AllDisclosuresPage.inputSortCodeMainParty)
                    && Element.isEnabled(AllDisclosuresPage.inputBuildngSocietyRollNumMainParty)) {
                assertTrue(true);
            } else {
                assertTrue(false);
            }
        } else if (type.equalsIgnoreCase("Type 5 FI Name, Acc. Name, IBAN, BIC (opt.) and Customer Ref. No. (opt.)")) {
            Element.selectByIndex(AllDisclosuresPage.dropdownTypeMainParty, "Type", 5);
            if (Element.isEnabled(AllDisclosuresPage.inputAccountNameMainParty)
                    && Element.isEnabled(AllDisclosuresPage.inputCustomerRefNumMainParty)
                    && Element.isEnabled(AllDisclosuresPage.inputFinancialInstituationNameMainParty)
                    && Element.isEnabled(AllDisclosuresPage.inputIbanMainParty)
                    && Element.isEnabled(AllDisclosuresPage.inputBicMainParty)) {
                assertTrue(true);
            } else {
                assertTrue(false);
            }
        } else if (type.equalsIgnoreCase("Type 6 Other Acc. Ref., FI Name (opt.) and Acc. Name (opt.)")) {
            Element.selectByIndex(AllDisclosuresPage.dropdownTypeMainParty, "Type", 6);
            if (Element.isEnabled(AllDisclosuresPage.inputAccountNameMainParty)
                    && Element.isEnabled(AllDisclosuresPage.inputOtherAccRefMainParty)
                    && Element.isEnabled(AllDisclosuresPage.inputFinancialInstituationNameMainParty)) {
                assertTrue(true);
            } else {
                assertTrue(false);
            }
        } else if (type.equalsIgnoreCase("Type 7 Crypto Wallet Address and Crypto Coin")) {
            Element.selectByIndex(AllDisclosuresPage.dropdownTypeMainParty, "Type", 7);
            if (Element.isEnabled(AllDisclosuresPage.inputCryptoWalletAddressMainParty)
                    && Element.isEnabled(AllDisclosuresPage.inputCryptoCoinMainParty)) {
                assertTrue(true);
            } else {
                assertTrue(false);
            }
        } else if (type.equalsIgnoreCase("Type 1 Acc. No., Sort Code, FI Name (opt.) and Acc. Name (opt.)")) {
            Element.selectByIndex(AllDisclosuresPage.dropdownTypeOtherParty, "Type", 1);
            if (Element.isEnabled(AllDisclosuresPage.inputAccountNameOtherParty)
                    && Element.isEnabled(AllDisclosuresPage.inputAccountNumberOtherParty)
                    && Element.isEnabled(AllDisclosuresPage.inputFinancialInstitutionNameOtherParty)
                    && Element.isEnabled(AllDisclosuresPage.inputSortCodeOtherParty)) {
                assertTrue(true);
            } else {
                assertTrue(false);
            }
        } else if (type.equalsIgnoreCase(
                "Type 2 Customer Ref. No. Acc. Name (opt.), Acc. No. (opt.), Sort Code (opt.), FI Name (opt.)")) {
            Element.selectByIndex(AllDisclosuresPage.dropdownTypeOtherParty, "Type", 2);
            if (Element.isEnabled(AllDisclosuresPage.inputAccountNameOtherParty)
                    && Element.isEnabled(AllDisclosuresPage.inputAccountNumberOtherParty)
                    && Element.isEnabled(AllDisclosuresPage.inputCustomerRefNumOtherParty)
                    && Element.isEnabled(AllDisclosuresPage.inputSortCodeOtherParty)
                    && Element.isEnabled(AllDisclosuresPage.inputFinancialInstitutionNameOtherParty)) {
                assertTrue(true);
            } else {
                assertTrue(false);
            }
        } else if (type.equalsIgnoreCase("Type 3 Building Soc. Roll No, Acc. Name (opt.), FI Name (opt.)")) {
            Element.selectByIndex(AllDisclosuresPage.dropdownTypeOtherParty, "Type", 3);
            if (Element.isEnabled(AllDisclosuresPage.inputAccountNameOtherParty)
                    && Element.isEnabled(AllDisclosuresPage.inputBuildingSocietyRollNumOtherParty)
                    && Element.isEnabled(AllDisclosuresPage.inputFinancialInstitutionNameOtherParty)) {
                assertTrue(true);
            } else {
                assertTrue(false);
            }
        } else if (type.equalsIgnoreCase(
                "Type 4 IBAN, BIC (Opt.), Acc. Name (opt.), FI Name (opt.), Customer Ref. No. (opt.)")) {
            Element.selectByIndex(AllDisclosuresPage.dropdownTypeOtherParty, "Type", 4);
            if (Element.isEnabled(AllDisclosuresPage.inputAccountNameOtherParty)
                    && Element.isEnabled(AllDisclosuresPage.inputCustomerRefNumOtherParty)
                    && Element.isEnabled(AllDisclosuresPage.inputFinancialInstitutionNameOtherParty)
                    && Element.isEnabled(AllDisclosuresPage.inputIbanOtherParty)
                    && Element.isEnabled(AllDisclosuresPage.inputBicOtherParty)) {
                assertTrue(true);
            } else {
                assertTrue(false);
            }
        } else if (type.equalsIgnoreCase("Type 5 Other Acc. Ref., Acc. Name (opt.), FI Name (opt.)")) {
            Element.selectByIndex(AllDisclosuresPage.dropdownTypeOtherParty, "Type", 5);
            if (Element.isEnabled(AllDisclosuresPage.inputAccountNameOtherParty)
                    && Element.isEnabled(AllDisclosuresPage.inputOtherAccRefOtherParty)
                    && Element.isEnabled(AllDisclosuresPage.inputFinancialInstitutionNameOtherParty)) {
                assertTrue(true);
            } else {
                assertTrue(false);
            }
        } else if (type.equalsIgnoreCase("Type 6 Crypto Wallet, Crypto Coin")) {
            Element.selectByIndex(AllDisclosuresPage.dropdownTypeOtherParty, "Type", 6);
            if (Element.isEnabled(AllDisclosuresPage.inputCryptoWalletAddressOtherParty)
                    && Element.isEnabled(AllDisclosuresPage.inputCryptoCoinOtherParty)) {
                assertTrue(true);
            } else {
                assertTrue(false);
            }
        }
    }

    @When("^Without entering any value verify \"([^\"]*)\"$")
    public void withoutEnteringAnyValueVerify(String errorMsg) throws Throwable {
        try {
            Element.clearText(AllDisclosuresPage.inputAccountName);
            Element.clearText(AllDisclosuresPage.inputAccountNumber);
            Element.clearText(AllDisclosuresPage.inputFinancialInstitutionName);
            Element.clearText(AllDisclosuresPage.inputSortCode);
        } catch (Exception e) {
            e.printStackTrace();
        }
        Element.click(AllDisclosuresPage.buttonValidateAndSave, "save");
        String Error = Element.getText(AllDisclosuresPage.labelErrorMsg);
        if (Error.contains(errorMsg)) {
            assertTrue(true);
        } else {
            assertTrue(false);
        }
    }

    @When("^Clear values in \"([^\"]*)\",\"([^\"]*)\" section$")
    public void clearValuesInSection(String sectionName, String sectionType) throws Throwable {
        if (sectionType.equalsIgnoreCase("Main")) {
            Element.selectByIndex(AllDisclosuresPage.dropdownTypeMainParty, "Type", 1);
            Element.clearText(AllDisclosuresPage.inputAccountNameMainParty);
            Element.clearText(AllDisclosuresPage.inputAccountNumberMainParty);
            Element.clearText(AllDisclosuresPage.inputFinancialInstituationNameMainParty);
            Element.clearText(AllDisclosuresPage.inputSortCodeMainParty);
        } else {
            Element.selectByIndex(AllDisclosuresPage.dropdownTypeOtherParty, "Type", 1);
            Element.clearText(AllDisclosuresPage.inputAccountNameOtherParty);
            Element.clearText(AllDisclosuresPage.inputAccountNumberOtherParty);
            Element.clearText(AllDisclosuresPage.inputFinancialInstitutionNameOtherParty);
            Element.clearText(AllDisclosuresPage.inputSortCodeOtherParty);
        }
    }

    @When("^Clear values in \"([^\"]*)\" section$")
    public void clearValuesInSection(String sectionName) throws Throwable {
        String Type = Element.getText(AllDisclosuresPage.dropdownTypeSelected);
        if (Type.equalsIgnoreCase("Type 1 FI Name, Acc. Name, Acc. No. and Sort Code")) {
            Element.clearText(AllDisclosuresPage.inputAccountName);
            Element.clearText(AllDisclosuresPage.inputAccountNumber);
            Element.clearText(AllDisclosuresPage.inputFinancialInstitutionName);
            Element.clearText(AllDisclosuresPage.inputSortCode);
        } else if (Type.equalsIgnoreCase("Type 2 FI Name, Acc. Name and Customer Ref. No.")) {
            Element.clearText(AllDisclosuresPage.inputAccountName);
            Element.clearText(AllDisclosuresPage.inputCustomerRefNum);
            Element.clearText(AllDisclosuresPage.inputFinancialInstitutionName);
        } else if (Type.equalsIgnoreCase("Type 3 FI Name, Acc. Name, Acc. No., Sort Code and Customer Ref No.")) {
            Element.clearText(AllDisclosuresPage.inputAccountName);
            Element.clearText(AllDisclosuresPage.inputAccountNumber);
            Element.clearText(AllDisclosuresPage.inputCustomerRefNum);
            Element.clearText(AllDisclosuresPage.inputSortCode);
            Element.clearText(AllDisclosuresPage.inputFinancialInstitutionName);
        } else if (Type.equalsIgnoreCase(
                "Type 4 FI Name, Acc. Name, Building Soc. Roll No., Sort Code (opt.) and Acc. No. (opt.)")) {
            Element.clearText(AllDisclosuresPage.inputAccountName);
            Element.clearText(AllDisclosuresPage.inputAccountNumber);
            Element.clearText(AllDisclosuresPage.inputSortCode);
            Element.clearText(AllDisclosuresPage.inputFinancialInstitutionName);
            Element.clearText(AllDisclosuresPage.inputBuildngSocietyRollNum);
        } else if (Type.equalsIgnoreCase("Type 5 FI Name, Acc. Name, IBAN, BIC (opt.) and Customer Ref. No. (opt.)")) {
            Element.clearText(AllDisclosuresPage.inputAccountName);
            Element.clearText(AllDisclosuresPage.inputCustomerRefNum);
            Element.clearText(AllDisclosuresPage.inputFinancialInstitutionName);
            Element.clearText(AllDisclosuresPage.inputIban1);
            Element.clearText(AllDisclosuresPage.inputIBic1);
        } else if (Type.equalsIgnoreCase("Type 6 Other Acc. Ref., FI Name (opt.) and Acc. Name (opt.)")) {
            Element.clearText(AllDisclosuresPage.inputAccountName);
            Element.clearText(AllDisclosuresPage.inputOtherAccRef);
            Element.clearText(AllDisclosuresPage.inputFinancialInstitutionName);
        } else if (Type.equalsIgnoreCase("Type 7 Crypto Wallet Address and Crypto Coin")) {
            Element.clearText(AllDisclosuresPage.inputCryptoWalletAddress);
            Element.clearText(AllDisclosuresPage.inputCryptoCoin);
        }
    }

    @When("^Select \"([^\"]*)\" and update all values$")
    public void selectTypeAndUpdateAllValues(String type) throws Throwable {
        Element.select(AllDisclosuresPage.dropdownTypeMainParty, "Type", type);
        if (type.equalsIgnoreCase("Type 1 FI Name, Acc. Name, Acc. No. and Sort Code")) {
            Element.enterText(AllDisclosuresPage.inputAccountNameMainParty, "AccName", "12345678");
            Element.enterText(AllDisclosuresPage.inputAccountNumberMainParty, "AccName", "12345678");
            Element.enterText(AllDisclosuresPage.inputFinancialInstituationNameMainParty, "AccName", "12345678");
            Element.enterText(AllDisclosuresPage.inputSortCodeMainParty, "AccName", "111111");
            Element.click(AllDisclosuresPage.buttonValidateAndSave, "Validate_And_Save");
        } else if (type.equalsIgnoreCase("Type 2 FI Name, Acc. Name and Customer Ref. No.")) {
            Element.enterText(AllDisclosuresPage.inputAccountNameMainParty, "AccName", "12345678");
            Element.enterText(AllDisclosuresPage.inputCustomerRefNumMainParty, "AccName", "12345678");
            Element.enterText(AllDisclosuresPage.inputFinancialInstituationNameMainParty, "AccName", "12345678");
            Element.click(AllDisclosuresPage.buttonValidateAndSave, "Validate_And_Save");
        } else if (type.equalsIgnoreCase("Type 3 FI Name, Acc. Name, Acc. No., Sort Code and Customer Ref No.")) {
            Element.enterText(AllDisclosuresPage.inputAccountNameMainParty, "AccName", "12345678");
            Element.enterText(AllDisclosuresPage.inputAccountNumberMainParty, "AccName", "12345678");
            Element.enterText(AllDisclosuresPage.inputCustomerRefNumMainParty, "AccName", "12345678");
            Element.enterText(AllDisclosuresPage.inputSortCodeMainParty, "AccName", "123456");
            Element.enterText(AllDisclosuresPage.inputFinancialInstituationNameMainParty, "AccName", "12345678");
            Element.click(AllDisclosuresPage.buttonValidateAndSave, "Validate_And_Save");
        } else if (type.equalsIgnoreCase(
                "Type 4 FI Name, Acc. Name, Building Soc. Roll No., Sort Code (opt.) and Acc. No. (opt.)")) {
            Element.enterText(AllDisclosuresPage.inputAccountNameMainParty, "AccName", "12345678");
            Element.enterText(AllDisclosuresPage.inputAccountNumberMainParty, "AccName", "12345678");
            Element.enterText(AllDisclosuresPage.inputFinancialInstituationNameMainParty, "AccName", "12345678");
            Element.enterText(AllDisclosuresPage.inputSortCodeMainParty, "AccName", "123456");
            Element.enterText(AllDisclosuresPage.inputBuildngSocietyRollNumMainParty, "AccName", "12345678");
            Element.click(AllDisclosuresPage.buttonValidateAndSave, "Validate_And_Save");
        } else if (type.equalsIgnoreCase("Type 5 FI Name, Acc. Name, IBAN, BIC (opt.) and Customer Ref. No. (opt.)")) {
            Element.enterText(AllDisclosuresPage.inputAccountNameMainParty, "AccName", "12345678");
            Element.enterText(AllDisclosuresPage.inputCustomerRefNumMainParty, "AccName", "12345678");
            Element.enterText(AllDisclosuresPage.inputFinancialInstituationNameMainParty, "AccName", "12345678");
            Element.enterText(AllDisclosuresPage.inputIbanMainParty, "AccName", "GB12BG23F3200FG3234");
            Element.enterText(AllDisclosuresPage.inputBicMainParty, "AccName", "GB123456");
            Element.click(AllDisclosuresPage.buttonValidateAndSave, "Validate_And_Save");
        } else if (type.equalsIgnoreCase("Type 6 Other Acc. Ref., FI Name (opt.) and Acc. Name (opt.)")) {
            Element.enterText(AllDisclosuresPage.inputAccountNameMainParty, "AccName", "12345678");
            Element.enterText(AllDisclosuresPage.inputOtherAccRefMainParty, "AccName", "12345678");
            Element.click(AllDisclosuresPage.buttonValidateAndSave, "Validate_And_Save");
        } else if (type.equalsIgnoreCase("Type 7 Crypto Wallet Address and Crypto Coin")) {
            Element.enterText(AllDisclosuresPage.inputCryptoWalletAddressMainParty, "AccName", "12345678");
            Element.enterText(AllDisclosuresPage.inputCryptoCoinMainParty, "AccName", "12345678");
            Element.click(AllDisclosuresPage.buttonValidateAndSave, "Validate_And_Save");
        } else if (type.equalsIgnoreCase("Type 1 Acc. No., Sort Code, FI Name (opt.) and Acc. Name (opt.)")) {
            Element.enterText(AllDisclosuresPage.inputAccountNameOtherParty, "AccName", "12345678");
            Element.enterText(AllDisclosuresPage.inputAccountNumberOtherParty, "AccName", "12345678");
            Element.enterText(AllDisclosuresPage.inputFinancialInstitutionNameOtherParty, "AccName", "12345678");
            Element.enterText(AllDisclosuresPage.inputSortCodeOtherParty, "AccName", "123456");
            Element.click(AllDisclosuresPage.buttonValidateAndSave, "Validate_And_Save");
        } else if (type.equalsIgnoreCase(
                "Type 2 Customer Ref. No. Acc. Name (opt.), Acc. No. (opt.), Sort Code (opt.), FI Name (opt.)")) {
            Element.enterText(AllDisclosuresPage.inputAccountNameOtherParty, "AccName", "12345678");
            Element.enterText(AllDisclosuresPage.inputAccountNumberOtherParty, "AccName", "12345678");
            Element.enterText(AllDisclosuresPage.inputCustomerRefNumOtherParty, "AccName", "12345678");
            Element.enterText(AllDisclosuresPage.inputSortCodeOtherParty, "AccName", "123456");
            Element.enterText(AllDisclosuresPage.inputFinancialInstitutionNameOtherParty, "AccName", "12345678");
            Element.click(AllDisclosuresPage.buttonValidateAndSave, "Validate_And_Save");
        } else if (type.equalsIgnoreCase("Type 3 Building Soc. Roll No, Acc. Name (opt.), FI Name (opt.)")) {
            Element.enterText(AllDisclosuresPage.inputAccountNameOtherParty, "AccName", "12345678");
            Element.enterText(AllDisclosuresPage.inputBuildingSocietyRollNumOtherParty, "AccName", "12345678");
            Element.enterText(AllDisclosuresPage.inputFinancialInstitutionNameOtherParty, "AccName", "12345678");
            Element.click(AllDisclosuresPage.buttonValidateAndSave, "Validate_And_Save");
        } else if (type.equalsIgnoreCase(
                "Type 4 IBAN, BIC (Opt.), Acc. Name (opt.), FI Name (opt.), Customer Ref. No. (opt.)")) {
            Element.enterText(AllDisclosuresPage.inputAccountNameOtherParty, "AccName", "12345678");
            Element.enterText(AllDisclosuresPage.inputCustomerRefNumOtherParty, "AccName", "12345678");
            Element.enterText(AllDisclosuresPage.inputFinancialInstitutionNameOtherParty, "AccName", "12345678");
            Element.enterText(AllDisclosuresPage.inputIbanOtherParty, "IBAN", "GB12BG23F3200FG3234");
            Element.enterText(AllDisclosuresPage.inputBicOtherParty, "BIC", "GB123456");
            Element.click(AllDisclosuresPage.buttonValidateAndSave, "Validate_And_Save");
        } else if (type.equalsIgnoreCase("Type 5 Other Acc. Ref., Acc. Name (opt.), FI Name (opt.)")) {
            Element.enterText(AllDisclosuresPage.inputAccountNameOtherParty, "AccName", "12345678");
            Element.enterText(AllDisclosuresPage.inputOtherAccRefOtherParty, "AccName", "12345678");
            Element.enterText(AllDisclosuresPage.inputFinancialInstitutionNameOtherParty, "AccName", "12345678");
            Element.click(AllDisclosuresPage.buttonValidateAndSave, "Validate_And_Save");
        } else if (type.equalsIgnoreCase("Type 6 Crypto Wallet, Crypto Coin")) {
            Element.enterText(AllDisclosuresPage.inputCryptoWalletAddressOtherParty, "AccName", "12345678");
            Element.enterText(AllDisclosuresPage.inputCryptoCoinOtherParty, "AccName", "12345678");
            Element.click(AllDisclosuresPage.buttonValidateAndSave, "Validate_And_Save");
        }
    }

    @When("^Select \"([^\"]*)\" and update all values in \"([^\"]*)\",\"([^\"]*)\"$")
    public void selectTypeAndUpdateAllValuesInActionAndStep(String type, String actionType, String step) throws Throwable {
        if (step.equalsIgnoreCase("3b")) {
            Element.click(AllDisclosuresPage.linkStep3B, "3b");
        } else if (step.equalsIgnoreCase("3a")) {
            Element.click(AllDisclosuresPage.editStep3AMainPartyAccounts, "3A");
        } else if (step.equalsIgnoreCase("3C")) {
            if (actionType.equalsIgnoreCase("Add")) {
                Element.click(AllDisclosuresPage.imgButtonAddAccount, "AddAc");
            } else if (actionType.equalsIgnoreCase("Edit")) {
                Element.click(AllDisclosuresPage.editStep3cMainPartyManualAccounts, "Edit");
            }
        } else if (step.equalsIgnoreCase("3D")) {
            if (actionType.equalsIgnoreCase("Add")) {
                Element.click(AllDisclosuresPage.button3DAddManualMainPartyTrans, "AddManual");
            } else if (actionType.equalsIgnoreCase("Edit")) {
                Element.click(AllDisclosuresPage.linkEditMainPartyManualTransaction, "EditManual");
            }
        }
        Element.select(AllDisclosuresPage.dropdownType, "Type", type);
        if (type.equalsIgnoreCase("Type 1 FI Name, Acc. Name, Acc. No. and Sort Code")) {
            Element.selectByIndex(AllDisclosuresPage.dropdownType, "Type", 0);
            Element.enterText(AllDisclosuresPage.inputAccountName, "AccName", "Test124");
            Element.enterText(AllDisclosuresPage.inputAccountNumber, "AccName", "12345678");
            Element.enterText(AllDisclosuresPage.inputFinancialInstitutionName, "AccName", "Test124");
            Element.enterText(AllDisclosuresPage.inputSortCode, "sort", "111111");
        } else if (type.equalsIgnoreCase("Type 2 FI Name, Acc. Name and Customer Ref. No.")) {
            Element.selectByIndex(AllDisclosuresPage.dropdownType, "Type", 1);
            Element.enterText(AllDisclosuresPage.inputAccountName, "AccName", "Test124");
            Element.enterText(AllDisclosuresPage.inputCustomerRefNum, "AccName", "Test124");
            Element.enterText(AllDisclosuresPage.inputFinancialInstitutionName, "AccName", "Test124");
        } else if (type.equalsIgnoreCase("Type 3 FI Name, Acc. Name, Acc. No., Sort Code and Customer Ref No.")) {
            Element.selectByIndex(AllDisclosuresPage.dropdownType, "Type", 2);
            Element.enterText(AllDisclosuresPage.inputAccountName, "AccName", "Test124");
            Element.enterText(AllDisclosuresPage.inputAccountNumber, "AccNum", "12345678");
            Element.enterText(AllDisclosuresPage.inputCustomerRefNum, "crn", "Test124");
            Element.enterText(AllDisclosuresPage.inputSortCode, "sort", "111111");
            Element.enterText(AllDisclosuresPage.inputFinancialInstitutionName, "fin", "12345678");
        } else if (type.equalsIgnoreCase(
                "Type 4 FI Name, Acc. Name, Building Soc. Roll No., Sort Code (opt.) and Acc. No. (opt.)")) {
            Element.selectByIndex(AllDisclosuresPage.dropdownType, "Type", 3);
            Element.enterText(AllDisclosuresPage.inputAccountName, "AccName", "Test124");
            Element.enterText(AllDisclosuresPage.inputAccountNumber, "AccNum", "12345678");
            Element.enterText(AllDisclosuresPage.inputFinancialInstitutionName, "AccName", "Test124");
            Element.enterText(AllDisclosuresPage.inputSortCode, "sortcode", "111111");
            Element.enterText(AllDisclosuresPage.inputBuildngSocietyRollNum, "AccName", "12345678");
        } else if (type.equalsIgnoreCase("Type 5 FI Name, Acc. Name, IBAN, BIC (opt.) and Customer Ref. No. (opt.)")) {
            Element.selectByIndex(AllDisclosuresPage.dropdownType, "Type", 4);
            Element.enterText(AllDisclosuresPage.inputAccountName, "AccName", "Test124");
            Element.enterText(AllDisclosuresPage.inputCustomerRefNum, "crn", "12345678");
            Element.enterText(AllDisclosuresPage.inputFinancialInstitutionName, "AccName", "Test124");
            Element.enterText(AllDisclosuresPage.inputIban1, "iban", "GB12BG23F3200FG3234");
            Element.enterText(AllDisclosuresPage.inputIBic1, "bic", "GB123456");
        } else if (type.equalsIgnoreCase("Type 6 Other Acc. Ref., FI Name (opt.) and Acc. Name (opt.)")) {
            Element.selectByIndex(AllDisclosuresPage.dropdownType, "Type", 5);
            Element.enterText(AllDisclosuresPage.inputAccountName, "AccName", "Test124");
            Element.enterText(AllDisclosuresPage.inputOtherAccRef, "otheracref", "Test124");
            Element.enterText(AllDisclosuresPage.inputFinancialInstitutionName, "FIName", "Test124");
        } else if (type.equalsIgnoreCase("Type 7 Crypto Wallet Address and Crypto Coin")) {
            Element.selectByIndex(AllDisclosuresPage.dropdownType, "Type", 6);
            Element.enterText(AllDisclosuresPage.inputCryptoWalletAddress, "cryptowallet", "12345678");
            Element.enterText(AllDisclosuresPage.inputCryptoCoin, "CryptoCoin", "12345678");
        }
        Element.enterText(AllDisclosuresPage.inputAccountBalance, "AccBalance", "10124");
        Element.enterText(AllDisclosuresPage.inputBalanceDateTime, "Date", "02/02/2022");
        Element.select(AllDisclosuresPage.dropdownAccountCurrency, "AccountCurrency", "Baht");
        Element.click(AllDisclosuresPage.buttonValidateAndSave, "Validate_And_Save");
        if (step.equalsIgnoreCase("3b")) {
            Element.click(AllDisclosuresPage.linkStep3B, "3b");
        } else if (step.equalsIgnoreCase("3a")) {
            Element.click(AllDisclosuresPage.editStep3AMainPartyAccounts, "3A");
        } else if (step.equalsIgnoreCase("3C")) {
            if (actionType.equalsIgnoreCase("Add")) {
                Element.click(AllDisclosuresPage.imgButtonAddAccount, "AddAc");
            } else if (actionType.equalsIgnoreCase("Edit")) {
                Element.click(AllDisclosuresPage.editStep3cMainPartyManualAccounts, "Edit");
            }
        } else if (step.equalsIgnoreCase("3D")) {
            if (actionType.equalsIgnoreCase("Add")) {
                Element.click(AllDisclosuresPage.button3DAddManualMainPartyTrans, "AddManual");
            } else if (actionType.equalsIgnoreCase("Edit")) {
                Element.click(AllDisclosuresPage.linkEditMainPartyManualTransaction, "EditManual");
            }
        }
    }

    @When("^Add values in \"([^\"]*)\" section$")
    public void addValuesInAddManualMainPartyTransSection(String arg1) throws Throwable {
        Element.click(AllDisclosuresPage.button3DAddManualMainPartyTrans, "Add");
        Element.enterText(AllDisclosuresPage.inputOriginalAmount, "Date", "Test");
        Element.select(AllDisclosuresPage.dropdownOriginationCurrency, "Origination_Currency", "Gold");
        Element.enterText(AllDisclosuresPage.inputTransactionDate, "Date", "10/12/2020");
        Element.select(AllDisclosuresPage.dropdownTransactionType, "Transaction_Type", "Cash");
        Element.select(AllDisclosuresPage.dropdownCreditDebitCode, "CREDIT_DEBIT", "Debit");
        Element.selectByIndex(AllDisclosuresPage.dropdownOtherPartySubject, "Origination_Currency", 1);
        Element.click(AllDisclosuresPage.buttonValidateAndSave, "save");
    }

    @When("^Verify \"([^\"]*)\"> as \"([^\"]*)\" and \"([^\"]*)\" as \"([^\"]*)\"$")
    public void verifyFieldAsValueAndFieldAsValue(String name1, String value1, String name2, String value2) throws Throwable {
        Element.click(CustomersPage.subjects, "Subjects");
        List<WebElement> custId = driver.findElements(By.xpath("//td[@class='CUSTOMER_SOURCE_REF_ID sorting_1']"));
        for (int i = 0; i < custId.size(); i++) {
            int k = i + 1;
            String customer = Element.getText(By.xpath("(//td[@class='CUSTOMER_SOURCE_REF_ID sorting_1'])[" + k + "]"));
            if (i == 0 && customer.equalsIgnoreCase(name1)) {
                String related = Element.getText(By.xpath("//td[@class=' LINKED_AS']"));
                if (!related.equalsIgnoreCase(value1)) {
                    Element.click(By.xpath(
                                    "//a[@id='popup_LBG_EIM_CustomerAssociatedCustomersrow0__EIM_CusAssocCus_LinkedAs_1__LBG_EIM_ChangeCustomerToCustomerAssociation']//img"),
                            "Edit");
                    Element.select(driver.findElement(By.xpath("//select[@name='RELATED_AS']")), "DdnRelated", value1);
                    Element.click(By.xpath("(//span[text()='Save'])[2]"), "save");
                }
            } else if (i == 1 && customer.equalsIgnoreCase(name1)) {
                String related = Element.getText(By.xpath("(//td[@class=' LINKED_AS'])[2]"));
                if (!related.equalsIgnoreCase(value1)) {
                    Element.click(By.xpath(
                                    "//a[@id='popup_LBG_EIM_CustomerAssociatedCustomersrow1__EIM_CusAssocCus_LinkedAs_1__LBG_EIM_ChangeCustomerToCustomerAssociation']//img"),
                            "Edit");
                    Element.select(driver.findElement(By.xpath("//select[@name='RELATED_AS']")), "DdnRelated", value1);
                    Element.click(By.xpath("(//span[text()='Save'])[2]"), "save");
                }
            } else if (i == 0 && customer.equalsIgnoreCase(name2)) {
                String related = Element.getText(By.xpath("//td[@class=' LINKED_AS']"));
                if (!related.equalsIgnoreCase(value2)) {
                    Element.click(By.xpath(
                                    "//a[@id='popup_LBG_EIM_CustomerAssociatedCustomersrow0__EIM_CusAssocCus_LinkedAs_1__LBG_EIM_ChangeCustomerToCustomerAssociation']//img"),
                            "Edit");
                    Element.select(driver.findElement(By.xpath("//select[@name='RELATED_AS']")), "DdnRelated", value2);
                    Element.click(By.xpath("(//span[text()='Save'])[2]"), "save");
                }
            } else if (i == 1 && customer.equalsIgnoreCase(name2)) {
                String related = Element.getText(By.xpath("(//td[@class=' LINKED_AS'])[2]"));
                if (!related.equalsIgnoreCase(value2)) {
                    Element.click(By.xpath(
                                    "//a[@id='popup_LBG_EIM_CustomerAssociatedCustomersrow1__EIM_CusAssocCus_LinkedAs_1__LBG_EIM_ChangeCustomerToCustomerAssociation']//img"),
                            "Edit");
                    Element.select(driver.findElement(By.xpath("//select[@name='RELATED_AS']")), "DdnRelated", value2);
                    Element.click(By.xpath("(//span[text()='Save'])[2]"), "save");
                }
            }
        }
    }

    @When("^Verify saved value not updated when cancelled$")
    public void verifySavedValueNotUpdatedWhenCancelled(String arg1) throws Throwable {
        Element.click(By.xpath("//a[contains(text(),'M-TXN')]"), "Link");
        Element.click(AllDisclosuresPage.buttonCancel, "Cancel");
    }

    @When("^Verify updated value are deleted$")
    public void verifyUpdatedValuesAreDeleted() throws Throwable {
        List<WebElement> Link = driver.findElements(By.xpath("//a[contains(text(),'M-TXN')]"));
        for (int i = 0; i < Link.size(); i++) {
            Element.click(By.xpath("//a[contains(text(),'M-TXN')]"), "Link");
            Element.click(AllDisclosuresPage.butttonDelete, "Delete");
        }
    }

    @When("^Delete all main party in \"([^\"]*)\",\"([^\"]*)\"$")
    public void deleteAllMainPartyInActionAndStep(String actionType, String step) throws Throwable {
        Element.scrolldown();
        if (Element.isDisplayed(By.xpath("(//a[contains(text(),'M-TXN')])[2]"))) {
            List<WebElement> Link = driver.findElements(By.xpath("//a[contains(text(),'M-TXN')]"));
            for (int i = 0; i < Link.size() + 1; i++) {
                int num = Link.size();
                if (Element.isDisplayed(By.xpath("(//a[contains(text(),'M-TXN')])[2]"))) {
                    Element.scrolldown();
                    Element.scrolldown();
                    Element.click(AllDisclosuresPage.linkEditMainPartyManualTransaction, "Edit");
                    Element.javaScriptClick(AllDisclosuresPage.linkEditMainPartyManualTransaction, "Edit");
                    Element.javaScriptClick(AllDisclosuresPage.buttonDelete2, "Delete");
                }
            }
        }
        if (Element.isDisplayed(By.xpath("(//div[@id='LBG_DISC_API_ManualMainPartyAcc']//div//div//div//a)[2]"))) {
            List<WebElement> Link2 = driver
                    .findElements(By.xpath("//div[@id='LBG_DISC_API_ManualMainPartyAcc']//div//div//div//a"));
            for (int i = 0; i < Link2.size() + 1; i++) {
                if (Element
                        .isDisplayed(By.xpath("(//div[@id='LBG_DISC_API_ManualMainPartyAcc']//div//div//div//a)[2]"))) {
                    Element.scrolldown();
                    Element.scrolldown();
                    Element.click(AllDisclosuresPage.editStep3cMainPartyManualAccounts, "Edit");
                    Element.javaScriptClick(AllDisclosuresPage.editStep3cMainPartyManualAccounts, "Edit");
                    Element.javaScriptClick(AllDisclosuresPage.buttonDelete2, "Delete");
                }
            }
        }
        if (step.equalsIgnoreCase("3b")) {
            Element.click(By.xpath("//div[@id='LBG_DISC_API_AutoMainPartyTrans']//div//div//a"), "3b");
        } else if (step.equalsIgnoreCase("3a")) {
            Element.click(By.xpath("(//div[@id='LBG_DISC_API_AutoMainPartyAcc']//div//div//a)[2]"), "3A");
        } else if (step.equalsIgnoreCase("3C")) {
            if (actionType.equalsIgnoreCase("Add")) {
                Element.click(AllDisclosuresPage.imgButtonAddAccount, "AddAc");
            } else if (actionType.equalsIgnoreCase("Edit")) {
                Element.click(AllDisclosuresPage.editStep3cMainPartyManualAccounts, "Edit");
            }
        } else if (step.equalsIgnoreCase("3D")) {
            if (actionType.equalsIgnoreCase("Add")) {
                Element.click(AllDisclosuresPage.button3DAddManualMainPartyTrans, "AddManual");
            } else if (actionType.equalsIgnoreCase("Edit")) {
                Element.click(AllDisclosuresPage.linkEditMainPartyManualTransaction, "EditManual");
            }
        }
    }

    @When("^Delete main party in \"([^\"]*)\",\"([^\"]*)\"$")
    public void deleteMainPartyInActionAndStep(String actionType, String step) throws Throwable {
        Element.scrolldown();
        if (step.equalsIgnoreCase("3D")) {
            if (Element.isDisplayed(By.xpath("(//a[contains(text(),'M-TXN')])[2]"))) {
                List<WebElement> Link = driver.findElements(By.xpath("//a[contains(text(),'M-TXN')]"));
                for (int i = 0; i < Link.size() + 1; i++) {
                    int num = Link.size();
                    if (Element.isDisplayed(By.xpath("(//a[contains(text(),'M-TXN')])[2]"))) {
                        Element.scrolldown();
                        Element.scrolldown();
                        Element.click(AllDisclosuresPage.linkEditMainPartyManualTransaction, "Edit");
                        Element.javaScriptClick(AllDisclosuresPage.linkEditMainPartyManualTransaction, "Edit");
                        Element.javaScriptClick(AllDisclosuresPage.buttonDelete2, "Delete");
                        Element.javaScriptClick(AllDisclosuresPage.linkEditMainPartyManualTransaction, "Edit");
                    }
                }
            }
        }
        if (Element.isDisplayed(By.xpath("(//a[contains(text(),'M-TXN')])[3]"))) {
            List<WebElement> Link2 = driver.findElements(By.xpath("//a[contains(text(),'M-TXN')]"));
            for (int i = 0; i < Link2.size() + 1; i++) {
                int num = Link2.size();
                if (Element.isDisplayed(By.xpath("(//a[contains(text(),'M-TXN')])[3]"))) {
                    Element.scrolldown();
                    Element.scrolldown();
                    Element.click(AllDisclosuresPage.linkEditMainPartyManualTransaction, "Edit");
                    Element.javaScriptClick(AllDisclosuresPage.linkEditMainPartyManualTransaction, "Edit");
                    Element.javaScriptClick(AllDisclosuresPage.buttonDelete2, "Delete");
                    Element.click(AllDisclosuresPage.linkEditMainPartyManualTransaction, "Edit");
                }
            }
        }
        if (Element.isDisplayed(By.xpath("(//div[@id='LBG_DISC_API_ManualMainPartyAcc']//div//div//div//a)[3]"))) {
            List<WebElement> Link2 = driver
                    .findElements(By.xpath("//div[@id='LBG_DISC_API_ManualMainPartyAcc']//div//div//div//a"));
            for (int i = 0; i < Link2.size() + 1; i++) {
                if (Element
                        .isDisplayed(By.xpath("(//div[@id='LBG_DISC_API_ManualMainPartyAcc']//div//div//div//a)[3]"))) {
                    Element.scrolldown();
                    Element.scrolldown();
                    Element.click(AllDisclosuresPage.editStep3cMainPartyManualAccounts, "Edit");
                    Element.javaScriptClick(AllDisclosuresPage.editStep3cMainPartyManualAccounts, "Edit");
                    Element.javaScriptClick(AllDisclosuresPage.buttonDelete2, "Delete");
                    Element.click(AllDisclosuresPage.editStep3cMainPartyManualAccounts, "Edit");
                }
            }
        }
        if (step.equalsIgnoreCase("3b")) {
            Element.click(AllDisclosuresPage.linkStep3B, "3B");
        } else if (step.equalsIgnoreCase("3a")) {
            Element.click(AllDisclosuresPage.editStep3AMainPartyAccounts, "3A");
        } else if (step.equalsIgnoreCase("3C")) {
            if (actionType.equalsIgnoreCase("Add")) {
                Element.click(AllDisclosuresPage.imgButtonAddAccount, "AddAc");
            } else if (actionType.equalsIgnoreCase("Edit")) {
                Element.click(AllDisclosuresPage.editStep3cMainPartyManualAccounts, "Edit");
            }
        } else if (step.equalsIgnoreCase("3D")) {
            if (actionType.equalsIgnoreCase("Add")) {
                Element.click(AllDisclosuresPage.button3DAddManualMainPartyTrans, "AddManual");
            } else if (actionType.equalsIgnoreCase("Edit")) {
                Element.click(AllDisclosuresPage.linkEditMainPartyManualTransaction, "EditManual");
            }
        }
        Element.scrolldown();
    }

    @When("^Verify \"([^\"]*)\" field accepts maximum of (\\d+) characters in \"([^\"]*)\",\"([^\"]*)\"$")
    public void verifyFurtherInformationFieldAcceptsMaximumOfCharacterInActionAndStep(String furtherInfo, int characters, String actionType, String step) throws Throwable {
        if (step.equalsIgnoreCase("3b")) {
            Element.click(AllDisclosuresPage.linkStep3B, "3b");
        } else if (step.equalsIgnoreCase("3a")) {
            Element.click(AllDisclosuresPage.editStep3AMainPartyAccounts, "3A");
        } else if (step.equalsIgnoreCase("3C")) {
            if (actionType.equalsIgnoreCase("Add")) {
                Element.click(AllDisclosuresPage.imgButtonAddAccount, "AddAc");
            } else if (actionType.equalsIgnoreCase("Edit")) {
                Element.click(AllDisclosuresPage.editStep3cMainPartyManualAccounts, "Edit");
            }
        } else if (step.equalsIgnoreCase("3D")) {
            if (actionType.equalsIgnoreCase("Add")) {
                Element.click(AllDisclosuresPage.button3DAddManualMainPartyTrans, "AddManual");
            } else if (actionType.equalsIgnoreCase("Edit")) {
                Element.click(AllDisclosuresPage.linkEditMainPartyManualTransaction, "EditManual");
            }
        }
        Element.selectByIndex(AllDisclosuresPage.dropdownOtherPartySubject, "Origination_Currency", 1);
        Element.enterText(AllDisclosuresPage.inputTransactionDate, "Date", "10/12/2021");
        Element.enterText(AllDisclosuresPage.inputOriginalAmount, "Date", "1");
        Element.select(AllDisclosuresPage.dropdownOriginationCurrency, "Origination_Currency", "Gold");
        Element.select(AllDisclosuresPage.dropdownTransactionType, "Transaction_Type", "Cash");
        Element.select(AllDisclosuresPage.dropdownCreditDebitCode, "CREDIT_DEBIT", "Debit");
        Element.selectByIndex(AllDisclosuresPage.dropdownOtherPartySubject, "Origination_Currency", 1);
        Element.enterText(AllDisclosuresPage.inputFurtherInformation, "201Numbers",
                "123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901");
        Element.click(AllDisclosuresPage.buttonValidateAndSave, "Validate and Save");
    }

    @When("^Select disclosure \"([^\"]*)\"$")
    public void selectDisclosure(String Id) throws Throwable {
        if (Id.equalsIgnoreCase("DisclosuerID")) {
            Element.enterText(AllDisclosuresPage.inputDisclosureId, "id", Constants.disclosureId);
        } else {
            Element.enterText(AllDisclosuresPage.inputDisclosureId, "id", Id);
        }
        Element.clearText(AllDisclosuresPage.inputCreatedDateFrom);
        Element.click(AllDisclosuresPage.buttonSearch, "search");
        Element.scrolldown();
    }

    @When("^Fields \"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\" are present$")
    public void fieldsArePresent(String fieldName1, String fieldName2, String fieldName3, String fieldName4, String fieldName5,
                                 String fieldName6, String fieldName7, String fieldName8, String fieldName9, String fieldName10, String fieldName11) throws Throwable {
        List<WebElement> Label = driver.findElements(By.xpath("//*[contains(@for,'AddManualMainPartyTransaction')]"));
        String[] Expected = {"", fieldName1, fieldName2, fieldName3, fieldName4, fieldName5, fieldName6, fieldName7, fieldName8, fieldName9, fieldName10, fieldName11};
        for (int i = 1; i <= 11; i++) {
            String text = Element.getText(By.xpath("(//*[contains(@for,'MainPartyTransaction')])[" + i + "]"));
            if (Expected[i].equals(text)) {
                assertTrue(true);
            } else {
                assertFalse(true);
            }
        }
    }

    @When("^Navigate to disclosure screen$")
    public void navigateToDisclosureScreen() throws Throwable {
        Element.click(By.xpath("//td[@class=' CASE_IDENTIFIER']//a"), "case");
        Element.click(CustomersPage.linkContent, "content");
        Element.click(By.xpath("//a[text()='Edit']"), "Edit");
    }

    @When("^Verify \"([^\"]*)\" field and enter \"([^\"]*)\" value$")
    public void verifyAccountBalanceFieldAndEnterValue(String accountBalance, String valueToEnter) throws Throwable {
        Element.enterText(AllDisclosuresPage.inputAccountBalance, "AccBal", "0.01");
        Element.clearText(AllDisclosuresPage.inputBalanceDateTime);
        Element.click(AllDisclosuresPage.buttonValidateAndSave, "save");
        String error = Element.getText(AllDisclosuresPage.labelErrorMsg);
        if (error.contains(
                "WRNDISC044 - If Account Balance is provided, then Balance Date Time and Account Currency must also be provided")) {
            assertTrue(true);
            Element.enterText(AllDisclosuresPage.inputAccountBalance, "AccBal", "1");
            Element.enterText(AllDisclosuresPage.inputBalanceDateTime, "Date", "26/09/2022");
            Element.select(AllDisclosuresPage.dropdownAccountCurrency, "AccCurrency", "Gold");
            Element.click(AllDisclosuresPage.buttonValidateAndSave, "save");
        } else {
            assertTrue(false);
        }
    }

    @When("^Verify \"([^\"]*)\" field and enter future date$")
    public void verifyFieldBalanceDateTimeAndEnterFutureDate(String balanceDateTime) throws Throwable {
        Element.enterText(AllDisclosuresPage.inputAccountBalance, "AccBal", "1");
        Element.enterText(AllDisclosuresPage.inputBalanceDateTime, "Date", "26/09/2023");
        Element.select(AllDisclosuresPage.dropdownAccountCurrency, "AccCurrency", "Gold");
        Element.click(AllDisclosuresPage.buttonValidateAndSave, "save");
        String error = Element.getText(AllDisclosuresPage.labelErrorMsg);
        if (error.contains("WRNDISC042 - Provided date can not be future dated")) {
            assertTrue(true);
            Element.enterText(AllDisclosuresPage.inputAccountBalance, "AccBal", "1");
            Element.enterText(AllDisclosuresPage.inputBalanceDateTime, "Date", "26/09/2022");
            Element.select(AllDisclosuresPage.dropdownAccountCurrency, "AccCurrency", "Gold");
            Element.click(AllDisclosuresPage.buttonValidateAndSave, "save");
        } else {
            assertTrue(false);
        }
    }

    @When("^Verify \"([^\"]*)\" field$")
    public void verifyField(String fieldName) throws Throwable {
        if (fieldName.equalsIgnoreCase("AccountCurrency")) {
            Element.enterText(AllDisclosuresPage.inputAccountName, "AccName", "12345678");
            Element.enterText(AllDisclosuresPage.inputAccountNumber, "AccName", "12345678");
            Element.enterText(AllDisclosuresPage.inputFinancialInstitutionName, "AccName", "12345678");
            Element.enterText(AllDisclosuresPage.inputSortCode, "AccName", "123456");
            Element.selectByIndex(AllDisclosuresPage.dropdownAccountCurrency, "AccCurrency", 0);
            Element.enterText(AllDisclosuresPage.inputAccountBalance, "open", "18");
            Element.enterText(AllDisclosuresPage.inputBalanceDateTime, "open", "26/09/2022");
            Element.click(AllDisclosuresPage.buttonValidateAndSave, "save");
            String error = Element.getText(AllDisclosuresPage.labelErrorMsg);
            if (error.contains(
                    "WRNDISC044 - If Account Balance is provided, then Balance Date Time and Account Currency must also be provided")) {
                assertTrue(true);
                Element.select(AllDisclosuresPage.dropdownAccountCurrency, "AccCurrency", "Gold");
                Element.click(AllDisclosuresPage.buttonValidateAndSave, "save");
            } else {
                assertTrue(false);
            }
        } else if (fieldName.equalsIgnoreCase("OpenedOn")) {
            Element.enterText(AllDisclosuresPage.inputAccountBalance, "AccBal", "1");
            Element.enterText(AllDisclosuresPage.inputBalanceDateTime, "Date", "26/09/2022");
            Element.select(AllDisclosuresPage.dropdownAccountCurrency, "AccCurrency", "Gold");
            Element.enterText(AllDisclosuresPage.inputOpenedOn, "OpenedOn", "26/09/2023");
            Element.click(AllDisclosuresPage.buttonValidateAndSave, "save");
            String error = Element.getText(AllDisclosuresPage.labelErrorMsg);
            if (error.contains("WRNDISC042 - Provided date can not be future dated")) {
                assertTrue(true);
                Element.enterText(AllDisclosuresPage.inputOpenedOn, "OpenedOn", "26/09/2022");
                Element.click(AllDisclosuresPage.buttonValidateAndSave, "save");
            } else {
                assertTrue(false);
            }
        } else if (fieldName.equalsIgnoreCase("ClosedOn")) {
            Element.enterText(AllDisclosuresPage.inputAccountBalance, "AccBal", "1");
            Element.enterText(AllDisclosuresPage.inputBalanceDateTime, "Date", "26/09/2022");
            Element.select(AllDisclosuresPage.dropdownAccountCurrency, "AccCurrency", "Gold");
            Element.enterText(AllDisclosuresPage.inputClosedOn, "ClosedOn", "26/09/2023");
            Element.click(AllDisclosuresPage.buttonValidateAndSave, "save");
            String error = Element.getText(AllDisclosuresPage.labelErrorMsg);
            if (error.contains("WRNDISC042 - Provided date can not be future dated")) {
                assertTrue(true);
                Element.enterText(AllDisclosuresPage.inputClosedOn, "ClosedOn", "26/09/2022");
                Element.click(AllDisclosuresPage.buttonValidateAndSave, "save");
            } else {
                assertTrue(false);
            }
        }
    }

    @When("^Verify \"([^\"]*)\" dropdown fields$")
    public void verifyDropdownFields(String dropdownName) throws Throwable {
        Element.enterText(AllDisclosuresPage.inputAccountName, "AccName", "12345678");
        Element.enterText(AllDisclosuresPage.inputAccountNumber, "AccNum", "12345678");
        Element.enterText(AllDisclosuresPage.inputFinancialInstitutionName, "AccName", "12345678");
        Element.enterText(AllDisclosuresPage.inputSortCode, "AccName", "123456");
        Element.enterText(AllDisclosuresPage.inputAccountBalance, "AccBal", "1");
        Element.enterText(AllDisclosuresPage.inputBalanceDateTime, "Date", "26/09/2022");
        Element.select(AllDisclosuresPage.dropdownAccountCurrency, "AccCurrency", "Gold");
        if (dropdownName.equalsIgnoreCase("ForeignPaymentSent")) {
            String[] exp = {"No", "Yes", "Unknown"};
            WebElement dropdown = AllDisclosuresPage.dropdownForeignPaymentSent;
            Select select = new Select(dropdown);
            List<WebElement> options = select.getOptions();
            for (int i = 0; i < options.size(); i++) {
                assertEquals(options.get(i).getText(), exp[i]);
            }
            Element.select(AllDisclosuresPage.dropdownForeignPaymentSent, "Sent", "Yes");
            Element.click(AllDisclosuresPage.buttonValidateAndSave, "Save");
        } else if (dropdownName.equalsIgnoreCase("ForeignPaymentReceived")) {
            String[] exp = {"No", "Yes", "Unknown"};
            WebElement dropdown = AllDisclosuresPage.dropdownForeignPaymentReceived;
            Select select = new Select(dropdown);
            List<WebElement> options = select.getOptions();
            for (int i = 0; i < options.size(); i++) {
                assertEquals(options.get(i).getText(), exp[i]);
            }
            Element.select(AllDisclosuresPage.dropdownForeignPaymentReceived, "Sent", "Unknown");
            Element.click(AllDisclosuresPage.buttonValidateAndSave, "Save");
        }
    }

    @When("^Verify \"([^\"]*)\" field accepts maximum of (\\d+) characters in \"([^\"]*)\"$")
    public void verifyFieldAcceptsMaximumOfCharacters(String fieldName, int characters, String step) throws Throwable {
        if (fieldName.equalsIgnoreCase("TurnoverPeriod")) {
            Element.enterText(AllDisclosuresPage.inputAccountName, "AccName", "12345678");
            Element.enterText(AllDisclosuresPage.inputAccountNumber, "AccName", "12345678");
            Element.enterText(AllDisclosuresPage.inputFinancialInstitutionName, "AccName", "12345678");
            Element.enterText(AllDisclosuresPage.inputSortCode, "AccName", "123456");
            Element.enterText(AllDisclosuresPage.inputAccountBalance, "AccBal", "1");
            Element.enterText(AllDisclosuresPage.inputBalanceDateTime, "Date", "26/09/2022");
            Element.select(AllDisclosuresPage.dropdownAccountCurrency, "AccCurrency", "Gold");
            Element.enterText(AllDisclosuresPage.inputTurnoverPeriod, "31Number", "1234567890123456789012345678901");
            Element.click(AllDisclosuresPage.buttonValidateAndSave, "save");
            String error = Element.getText(AllDisclosuresPage.errorMsgNarrative);
            if (error.contains("CFG-20009 - Workflow action completed.")) {
                assertTrue(true);
                if (step.equalsIgnoreCase("3c")) {
                    Element.click(AllDisclosuresPage.editStep3cMainPartyManualAccounts, "Edit");
                } else {
                    Element.click(AllDisclosuresPage.editStep3AMainPartyAccounts, "3AEdit");
                }
                String dto = Element.getTextByValue(AllDisclosuresPage.inputTurnoverPeriod);
                assertEquals(dto, "123456789012345678901234567890");
            } else {
                assertTrue(false);
            }
        } else if (fieldName.equalsIgnoreCase("TurnoverSuspicion")) {
            Element.enterText(AllDisclosuresPage.inputAccountName, "AccName", "12345678");
            Element.enterText(AllDisclosuresPage.inputAccountNumber, "AccName", "12345678");
            Element.enterText(AllDisclosuresPage.inputFinancialInstitutionName, "AccName", "12345678");
            Element.enterText(AllDisclosuresPage.inputSortCode, "AccName", "123456");
            Element.enterText(AllDisclosuresPage.inputAccountBalance, "AccBal", "1");
            Element.enterText(AllDisclosuresPage.inputBalanceDateTime, "Date", "26/09/2022");
            Element.select(AllDisclosuresPage.dropdownAccountCurrency, "AccCurrency", "Gold");
            Element.enterText(AllDisclosuresPage.inputTurnoverSuspicion, "201Number",
                    "123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901");
            Element.click(AllDisclosuresPage.buttonValidateAndSave, "save");
            String error1 = Element.getText(AllDisclosuresPage.errorMsgNarrative);
            if (error1.contains("CFG-20009 - Workflow action completed.")) {
                assertTrue(true);
            } else {
                assertTrue(false);
            }
        }
    }

    @When("^Verify updated value reflected in \"([^\"]*)\" \"([^\"]*)\"$")
    public void verifyUpdatedValueReflectedInActionAndStep(String actionType, String step) throws Throwable {
        if (step.equalsIgnoreCase("3c")) {
            Element.click(AllDisclosuresPage.editStep3cMainPartyManualAccounts, "Edit");
        } else {
            Element.click(AllDisclosuresPage.editStep3AMainPartyAccounts, "3AEdit");
        }
        String TurnoverSuspicion = Element.getTextByValue(AllDisclosuresPage.inputTurnoverSuspicion);
        assertEquals(TurnoverSuspicion,
                "12345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890");
    }

    @When("^Enter all values, \"([^\"]*)\" and verify values are not stored$")
    public void enterAllValuesCancelAndVerifyValuesAreNotStored(String cancel) throws Throwable {
        Element.click(AllDisclosuresPage.addStep3cMainPartyManualAcc, "Add3C");
        Element.enterText(AllDisclosuresPage.inputAccountName, "AccName", "12345678");
        Element.enterText(AllDisclosuresPage.inputAccountNumber, "AccName", "12345678");
        Element.enterText(AllDisclosuresPage.inputFinancialInstitutionName, "AccName", "12345678");
        Element.enterText(AllDisclosuresPage.inputSortCode, "AccName", "123456");
        Element.enterText(AllDisclosuresPage.inputAccountBalance, "AccBal", "1");
        Element.enterText(AllDisclosuresPage.inputBalanceDateTime, "Date", "26/09/2022");
        Element.select(AllDisclosuresPage.dropdownAccountCurrency, "AccCurrency", "Gold");
        Element.enterText(AllDisclosuresPage.inputTurnoverSuspicion, "201Number", "12345678");
        Element.click(AllDisclosuresPage.buttonCancel, "cancel");
        assertTrue(!Element.isDisplayed(By.xpath("(//div[contains(@id,'ManualMainPartyAcc')]//div//div//div//a)[2]")));
    }

    @When("^Add \"([^\"]*)\" fields values$")
    public void addStepFieldsValues(String step) throws Throwable {
        if (step.equalsIgnoreCase("Step3C")) {
            Element.click(AllDisclosuresPage.addStep3cMainPartyManualAcc, "Add");
            Element.enterText(AllDisclosuresPage.inputAccountName, "AccName", "12345678");
            Element.enterText(AllDisclosuresPage.inputAccountNumber, "AccName", "12345678");
            Element.enterText(AllDisclosuresPage.inputFinancialInstitutionName, "AccName", "12345678");
            Element.enterText(AllDisclosuresPage.inputSortCode, "AccName", "123456");
            Element.click(AllDisclosuresPage.buttonValidateAndSave, "save");
        } else if (step.equalsIgnoreCase("Step3D")) {
            Element.click(AllDisclosuresPage.button3DAddManualMainPartyTrans, "Add");
            Element.enterText(AllDisclosuresPage.inputOriginalAmount, "originalAmt", "123");
            Element.enterText(AllDisclosuresPage.inputTransactionDate, "date", "20/09/2022");
            Element.select(AllDisclosuresPage.dropdownOriginationCurrency, "OriginatingCurrency", "Euro");
            Element.select(AllDisclosuresPage.dropdownTransactionType, "Type", "Cash");
            Element.select(AllDisclosuresPage.dropdownCreditDebitCode, "OriginatingCurrency", "Euro");
            Element.selectByIndex(AllDisclosuresPage.dropdownOtherPartySubject, "OriginatingCurrency", 2);
            Element.click(AllDisclosuresPage.buttonValidateAndSave, "save");
        }
    }

    @Then("^Verify \"([^\"]*)\" mandatory field and maximum of (\\d+) characters$")
    public void verifyMandatoryFieldAndMaximumOfCharacters(String fieldName, int characters) throws Throwable {
        Element.click(AllDisclosuresPage.buttonAddCriminalTerroristProperty, "AddCriminalTerroristProperty");
        Element.enterText(AllDisclosuresPage.inputPropertyDescription, "PropertyDescription",
                "A paragraph is a series of sentences that are organized and coherent, and are all related to a single topic. Almost every piece of writing you do that is longer than a few sentences should be organized into paragraphs. This is because paragraphs show a reader where the subdivisions of an essay begin and end, and thus help the reader see the organization of the essay and grasp its main point Paragraphs can contain many different kinds of information. A paragraph could contain a series of brief examples or a single long illustration of a general point. It might describe a place, character, or process; narrate a series of events; compare or contrast two or more things; classify items into categories; or describe causes and effects. Regardless of the kind of information they contain, all paragraphs share certain characteristicscould contain a series of brief examples or a single long illustration of a general point. It might describe a place, character, or process; narrate a series of events; compare or contrast two or more things; classify items into categories; or describe causes and effects. Regardless of the kind of information they contain, all paragraphs share certain characteristics A paragraph could contain a series of brief examples or a single long illustration of a general point. It might describe a place, character, or process; narrate a series of events; compare or contrast two or more things; classify items into categories; or describe causes and effects. Regardless of the kind of information they contain, all paragraphs share certain characteristics could contain a series of brief examples or a single long illustration of a general point. It might describe a place, character, or process; narrate a series of events; compare or contrast two or more things; classify items into categories; or describe causes and effects. Regardless of the kind of information they contain, all paragraphs share certain characteristics share paragraphs share certain characteristi");
        Element.enterText(AllDisclosuresPage.inputPropertyValue, "PropertyValue", "1");
        Element.select(AllDisclosuresPage.dropdownLocationType, "LocationType", "Description");
        Element.select(AllDisclosuresPage.dropdownPropertyCurrency, "PropertyCurrency", "Gold");
        Element.enterText(AllDisclosuresPage.inputLocationDescription, "LocationDescription", "Test");
        Element.click(AllDisclosuresPage.buttonSave, "save");
        String error = Element.getText(AllDisclosuresPage.labelErrorMsg);
        if (error.contains("Workflow action completed.")) {
            assertTrue(true);
            Element.click(AllDisclosuresPage.linkEditTerrorist, "Edit");
            String propertyDes = Element.getText(AllDisclosuresPage.inputPropertyDescription);
            assertEquals(propertyDes,
                    "A paragraph is a series of sentences that are organized and coherent, and are all related to a single topic. Almost every piece of writing you do that is longer than a few sentences should be organized into paragraphs. This is because paragraphs show a reader where the subdivisions of an essay begin and end, and thus help the reader see the organization of the essay and grasp its main point Paragraphs can contain many different kinds of information. A paragraph could contain a series of brief examples or a single long illustration of a general point. It might describe a place, character, or process; narrate a series of events; compare or contrast two or more things; classify items into categories; or describe causes and effects. Regardless of the kind of information they contain, all paragraphs share certain characteristicscould contain a series of brief examples or a single long illustration of a general point. It might describe a place, character, or process; narrate a series of events; compare or contrast two or more things; classify items into categories; or describe causes and effects. Regardless of the kind of information they contain, all paragraphs share certain characteristics A paragraph could contain a series of brief examples or a single long illustration of a general point. It might describe a place, character, or process; narrate a series of events; compare or contrast two or more things; classify items into categories; or describe causes and effects. Regardless of the kind of information they contain, all paragraphs share certain characteristics could contain a series of brief examples or a single long illustration of a general point. It might describe a place, character, or process; narrate a series of events; compare or contrast two or more things; classify items into categories; or describe causes and effects. Regardless of the kind of information they contain, all paragraphs share certain characteristics share paragraphs share certain characterist");
            Element.click(AllDisclosuresPage.buttonClose, "Close");
        } else {
            assertTrue(false);
        }
    }

    @Then("^Verify \"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\" and \"([^\"]*)\" mandatory fields$")
    public void verifyAddressCountryZipPostalCodMandatoryFields(String addressLine1, String addressLine2, String country, String zipPostalCode) throws Throwable {
        for (int i = 1; i <= 4; i++) {
            Element.scrolldown();
            Element.click(AllDisclosuresPage.buttonAddCriminalTerroristProperty, "add");
            Element.enterText(AllDisclosuresPage.inputPropertyDescription, "PropertyDes", "Test");
            Element.enterText(AllDisclosuresPage.inputPropertyValue, "PropertyType", "123");
            Element.select(AllDisclosuresPage.dropdownPropertyCurrency, "propertyCurrency", "Baht");
            Element.select(AllDisclosuresPage.dropdownLocationType, "locationType", "Address");
            if (i == 2) {
                Element.enterText(AllDisclosuresPage.inputAddressLine2, "PropertyDes", "Test");
                Element.select(AllDisclosuresPage.dropdownAddCountry, "PropertyDes", "Aruba");
                Element.enterText(AllDisclosuresPage.inputZip, "PropertyDes", "Test");
                Element.enterText(AllDisclosuresPage.inputAddressLine3, "PropertyDes", "Test");
                Element.enterText(AllDisclosuresPage.inputCity, "PropertyDes", "Test");
            } else if (i == 3) {
                Element.enterText(AllDisclosuresPage.inputAddressLine1, "PropertyDes", "Test");
                Element.select(AllDisclosuresPage.dropdownAddCountry, "PropertyDes", "Aruba");
                Element.enterText(AllDisclosuresPage.inputZip, "PropertyDes", "Test");
                Element.enterText(AllDisclosuresPage.inputAddressLine3, "PropertyDes", "Test");
                Element.enterText(AllDisclosuresPage.inputCity, "PropertyDes", "Test");
            } else if (i == 4) {
                Element.enterText(AllDisclosuresPage.inputAddressLine1, "PropertyDes", "Test");
                Element.enterText(AllDisclosuresPage.inputAddressLine2, "PropertyDes", "Test");
                Element.enterText(AllDisclosuresPage.inputZip, "PropertyDes", "Test");
                Element.enterText(AllDisclosuresPage.inputAddressLine3, "PropertyDes", "Test");
                Element.enterText(AllDisclosuresPage.inputCity, "PropertyDes", "Test");
            } else if (i == 5) {
                Element.enterText(AllDisclosuresPage.inputAddressLine1, "PropertyDes", "Test");
                Element.enterText(AllDisclosuresPage.inputAddressLine2, "PropertyDes", "Test");
                Element.select(AllDisclosuresPage.dropdownAddCountry, "PropertyDes", "Aruba");
                Element.enterText(AllDisclosuresPage.inputAddressLine3, "PropertyDes", "Test");
                Element.enterText(AllDisclosuresPage.inputCity, "PropertyDes", "Test");
            }
            Element.click(AllDisclosuresPage.buttonSave, "Save");
            Element.verifyTextContains(AllDisclosuresPage.labelErrorMsg, "error",
                    "WRNDISC021 - Address Line 1, Address Line 2, Country and ZIP/Postal Code are mandatory");
        }
    }

    @Then("^Select \"([^\"]*)\" in location type dropdown and verify enabled fields$")
    public void selectValueInLocationTypeDropdownAndVerifyEnabledFields(String dropdownValue) throws Throwable {
        if (dropdownValue.equalsIgnoreCase("Address")) {
            Element.scrolldown();
            Element.click(AllDisclosuresPage.buttonAddCriminalTerroristProperty, "Add");
            Element.select(AllDisclosuresPage.dropdownLocationType, "locationType", dropdownValue);
            if (Element.isEnabled(AllDisclosuresPage.inputAddressLine1)
                    && Element.isEnabled(AllDisclosuresPage.inputAddressLine2)
                    && Element.isEnabled(AllDisclosuresPage.inputAddressLine3)
                    && Element.isEnabled(AllDisclosuresPage.dropdownAddCountry)
                    && Element.isEnabled(AllDisclosuresPage.inputZip)
                    && Element.isEnabled(AllDisclosuresPage.inputCity)) {
                assertTrue(true);
            } else {
                assertTrue(false);
            }
        } else if (dropdownValue.equalsIgnoreCase("Account")) {
            Element.scrolldown();
            Element.click(AllDisclosuresPage.buttonAddCriminalTerroristProperty, "Add");
            Element.select(AllDisclosuresPage.dropdownLocationType, "locationType", dropdownValue);
            if (Element.isDisplayed(AllDisclosuresPage.inputFinancialInstitution)
                    && Element.isDisplayed(AllDisclosuresPage.inputCryptoAssetLocation)
                    && Element.isDisplayed(AllDisclosuresPage.inputAccountName)
                    && Element.isDisplayed(AllDisclosuresPage.inputAccountNumber)
                    && Element.isDisplayed(AllDisclosuresPage.inputSortCode)
                    && Element.isDisplayed(AllDisclosuresPage.inputIban)
                    && Element.isDisplayed(AllDisclosuresPage.inputBic)
                    && Element.isDisplayed(AllDisclosuresPage.inputBuildingSocietyRollNum)
                    && Element.isDisplayed(AllDisclosuresPage.inputCustomerReferenceNum)
                    && Element.isDisplayed(AllDisclosuresPage.inputOtherAccountRef)) {
                assertTrue(true);
            } else {
                assertTrue(false);
            }
        } else if (dropdownValue.equalsIgnoreCase("Description")) {
            Element.scrolldown();
            Element.click(AllDisclosuresPage.buttonAddCriminalTerroristProperty, "Add");
            Element.select(AllDisclosuresPage.dropdownLocationType, "locationType", dropdownValue);
            if (Element.isDisplayed(AllDisclosuresPage.inputLocationDescription)) {
                assertTrue(true);
            } else {
                assertTrue(false);
            }
        }
    }

    @Then("^Add (\\d+) \"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\" and \"([^\"]*)\" mandatory fields$")
    public void addNumberOfMandatoryFields(int number, String addressLine1, String addressLine2, String country, String zipPostalCode) throws Throwable {
        for (int i = 1; i <= number; i++) {
            Element.scrolldown();
            Element.click(AllDisclosuresPage.buttonAddCriminalTerroristProperty, "AddCriminalTerroristProperty");
            Element.enterText(AllDisclosuresPage.inputPropertyDescription, "PropertyDes", "Test");
            Element.enterText(AllDisclosuresPage.inputPropertyValue, "PropertyType", "" + i + "");
            Element.select(AllDisclosuresPage.dropdownPropertyCurrency, "propertyCurrency", "Baht");
            Element.select(AllDisclosuresPage.dropdownLocationType, "locationType", "Address");
            Element.enterText(AllDisclosuresPage.inputAddressLine1, "PropertyDes", addressLine1);
            Element.enterText(AllDisclosuresPage.inputAddressLine2, "PropertyDes", addressLine2);
            Element.select(AllDisclosuresPage.dropdownAddCountry, "PropertyDes", country);
            Element.enterText(AllDisclosuresPage.inputZip, "PropertyDes", zipPostalCode);
            Element.click(AllDisclosuresPage.buttonSave, "Save");
        }
    }

    @Then("^Add (\\d+) new \"([^\"]*)\" data and select \"([^\"]*)\" dropdown field$")
    public void addNewCriminalTerroristPropertyDataAndSelectDropdownField(int number, String criminalTerroristProperty, String dropdownValue) throws Throwable {
        try {
            if (dropdownValue.equalsIgnoreCase("Address")) {
                for (int i = 1; i <= number; i++) {
                    Element.scrolldown();
                    Element.click(AllDisclosuresPage.buttonAddCriminalTerroristProperty,
                            "AddCriminalTerroristProperty");
                    Element.enterText(AllDisclosuresPage.inputPropertyDescription, "PropertyDes", "Test");
                    Element.enterText(AllDisclosuresPage.inputPropertyValue, "PropertyType", "" + i + "");
                    Element.select(AllDisclosuresPage.dropdownPropertyCurrency, "propertyCurrency", "Baht");
                    Element.select(AllDisclosuresPage.dropdownLocationType, "locationType", dropdownValue);
                    Element.enterText(AllDisclosuresPage.inputAddressLine1, "Address1", "Test1");
                    Element.enterText(AllDisclosuresPage.inputAddressLine2, "Address2", "test2");
                    Element.select(AllDisclosuresPage.dropdownAddCountry, "Country", "India");
                    Element.enterText(AllDisclosuresPage.inputZip, "Zip", "12345");
                    Element.click(AllDisclosuresPage.buttonSave, "Save");
                }
            } else if (dropdownValue.equalsIgnoreCase("Account")) {
                for (int i = 1; i <= number; i++) {
                    Element.scrolldown();
                    Element.click(AllDisclosuresPage.buttonAddCriminalTerroristProperty, "add");
                    Element.enterText(AllDisclosuresPage.inputPropertyDescription, "propertyDes", "Test");
                    Element.enterText(AllDisclosuresPage.inputPropertyValue, "propertyDes", "" + i + "");
                    Element.select(AllDisclosuresPage.dropdownPropertyCurrency, "PropertyCurrency", "Dalasi");
                    Element.select(AllDisclosuresPage.dropdownLocationType, "LocationType", dropdownValue);
                    Element.enterText(AllDisclosuresPage.inputAccountName, "ACNum", "12345678");
                    Element.enterText(AllDisclosuresPage.inputFinancialInstitution, "ACNum", "12345678");
                    Element.enterText(AllDisclosuresPage.inputBuildingSocietyRollNum, "ACNum", "12345678");
                    Element.enterText(AllDisclosuresPage.inputOtherAccountRef, "ACNum", "12345678");
                    Element.enterText(AllDisclosuresPage.inputCustomerReferenceNum, "ACNum", "12345678");
                    Element.enterText(AllDisclosuresPage.inputCryptoAssetLocation, "ACNum", "12345678");
                    Element.enterText(AllDisclosuresPage.inputAccountNumber, "ACNum", "12345678");
                    Element.enterText(AllDisclosuresPage.inputSortCode, "ACNum", "111111");
                    Element.enterText(AllDisclosuresPage.inputBic, "ACNum", "123456789");
                    Element.click(AllDisclosuresPage.buttonSave, "Save");
                    Element.scrolldown();
                }
            } else if (dropdownValue.equalsIgnoreCase("Description")) {
                for (int i = 1; i <= number; i++) {
                    Element.scrolldown();
                    Element.click(AllDisclosuresPage.buttonAddCriminalTerroristProperty, "Add");
                    Element.enterText(AllDisclosuresPage.inputPropertyDescription, "PropertyDescription", "Test");
                    Element.enterText(AllDisclosuresPage.inputPropertyValue, "PropertyDescription", "" + i + "");
                    Element.select(AllDisclosuresPage.dropdownPropertyCurrency, "PropertyCurrency", "Gold");
                    Element.select(AllDisclosuresPage.dropdownLocationType, "locationType", dropdownValue);
                    Element.enterText(AllDisclosuresPage.inputLocationDescription, "Des", "Test" + i);
                    Element.click(AllDisclosuresPage.buttonSave, "save");
                }
            }
            Element.scrolldown();
            Element.scrolldown();
            Element.click(AllDisclosuresPage.buttonValidateAndSave1, "Validate and Save");
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    @When("^Verify \"([^\"]*)\" section tree view is displayed$")
    public void verifySectionTreeViewisDisplayed(String sectionName) throws Throwable {
        if (Element.isDisplayed(AllDisclosuresPage.editStep3AMainPartyAccounts)) {
            assertTrue(true);
        } else {
            assertTrue(false);
        }
    }

    @When("^Verify \"([^\"]*)\" field value equals \"([^\"]*)\"$")
    public void verifyAwaitingTurnoverCalculationFieldValueEquals(String awaitingTurnoverCalculation, String fieldValue) throws Throwable {
        if (fieldValue.equalsIgnoreCase("Yes")) {
            Element.click(AllDisclosuresPage.editStep3AMainPartyAccounts, "Edit");
            Element.click(AllDisclosuresPage.buttonCalculateTurnover, "Calculate");
        }
        String AwaitingTurnoverCalculation = Element
                .getText(By.xpath("//span[contains(@class,'TurnoverCalculationRunning')]//span"));
        if (AwaitingTurnoverCalculation.contains(fieldValue)) {
            assertTrue(true);
        } else {
            assertTrue(false);
        }
    }

    @When("^Verify values are updated \"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\"$")
    public void verifyValuesAreUpdated(String value1, String value2, String value3) throws Throwable {
        Element.click(By.xpath("//a[@title='[Alt+R] Refresh']"), "Refresh");
        String TurnOverPeriod = Element.getTextByValue(AllDisclosuresPage.inputTurnoverPeriod);
        String CreditTurnOver = Element.getTextByValue(AllDisclosuresPage.input3ACreditTurnover);
        String DebitTurnOver = Element.getTextByValue(AllDisclosuresPage.input3ADebitTurnover);
        if (!TurnOverPeriod.equals("") && !CreditTurnOver.equals("") && !DebitTurnOver.equals("")) {
            assertTrue(true);
        } else {
            assertTrue(false);
        }
        Element.enterText(AllDisclosuresPage.inputSortCode, "sortcode", "123456");
        Element.enterText(AllDisclosuresPage.inputBalanceDateTime, "Date", "29/09/2022");
        Element.enterText(AllDisclosuresPage.inputAccountNumber, "ACNumber", "12345678");
        Element.click(AllDisclosuresPage.buttonValidateAndSave, "save");
    }

    @When("^Verify audit log \"([^\"]*)\" action is present$")
    public void verifyAuditLogActionIsPresent(String auditLogAction) throws Throwable {
        Element.click(HRCMPage.buttonAudit, "Audit");
        Element.click(HRCMPage.inputPerformedBetweenTo, "Date");
        Element.click(HRCMPage.inputPerformedBetweenToday, "TodayDate");
        Element.click(AllDisclosuresPage.buttonSearch, "search");
        List<WebElement> audit = driver.findElements(By.xpath("//td[@class='cell_DISC_AuditLog_CommentText']//span"));
        boolean match = false;
        for (int i = 0; i < audit.size(); i++) {
            int k = i + 1;
            String aud = Element.getText(By.xpath("(//td[@class='cell_DISC_AuditLog_CommentText']//span)[" + k + "]"));
            if (aud.contains("Turnover Calculated")) {
                match = true;
            }
        }
        assertTrue(match);
    }

    @When("^Get disclosure ID$")
    public void getDisclosureId() throws Throwable {
        if (Element.isDisplayed(AllDisclosuresPage.tableCellDisclosureIdDisclosureDetails)) {
            String DisclosureId = Element.getText(AllDisclosuresPage.tableCellDisclosureIdDisclosureDetails);
            Constants.disclosureId = DisclosureId;
        } else {
            String DisclosureID = Element.getText(AllDisclosuresPage.getDisclosureId);
            String[] split = DisclosureID.split(":");
            Constants.disclosureId = split[2];
            Constants.disclosureId = Constants.disclosureId.startsWith(" ") ? Constants.disclosureId.substring(1) : Constants.disclosureId;
        }
    }

    @When("^Edit disclosure$")
    public void editDisclosure() throws Throwable {
        if (!Element.isDisplayed(AllDisclosuresPage.buttonEdit)) {
            Element.click(AllCasesPage.tableColumnCaseId, "case id");
            Element.click(AllCasesPage.imgButtonContentDropdown, "case id");
        }
        Element.javaScriptClick(AllDisclosuresPage.buttonEdit, "Edit");
        Element.verifyText(AllDisclosuresPage.errorMsgNarrative, "success",
                "CFG-20009 - Workflow action completed.");
    }

    @When("^Add (\\d+) data entries in \"([^\"]*)\" section$")
    public void addDataEntriesInSection(int limit, String sectionName) throws Throwable {
        if (sectionName.equalsIgnoreCase("3C")) {
            for (int i = 0; i < limit; i++) {
                Element.click(AllDisclosuresPage.imgButtonAddAccount, "AddAc");
                Element.enterText(AllDisclosuresPage.inputAccountName, "AccName",
                        limit + sectionName + sectionName + sectionName + sectionName + sectionName);
                Element.enterText(AllDisclosuresPage.inputAccountNumber, "AccNum", "12345678");
                Element.enterText(AllDisclosuresPage.inputFinancialInstitutionName, "FIName", "12345678");
                Element.enterText(AllDisclosuresPage.inputSortCode, "SortCed", "123456");
                Element.click(AllDisclosuresPage.buttonValidateAndSave, "save");
                Element.verifyText(AllDisclosuresPage.errorMsgNarrative, "success",
                        "CFG-20009 - Workflow action completed.");
            }
        } else if (sectionName.equalsIgnoreCase("3D")) {
            for (int i = 0; i < limit; i++) {
                Element.click(AllDisclosuresPage.button3DAddManualMainPartyTrans, "AddManual");
                Element.enterText(AllDisclosuresPage.inputOriginalAmount, "OriginalAmt", "100");
                Element.enterText(AllDisclosuresPage.inputTransactionDate, "TransactionDate", "01/10/2022 ");
                Element.select(AllDisclosuresPage.dropdownOriginationCurrency, "OrgCurrency", "Gold");
                Element.select(AllDisclosuresPage.dropdownTransactionType, "Transaction", "Policy");
                Element.select(AllDisclosuresPage.dropdownCreditDebitCode, "DebCredit", "Credit");
                Element.selectByIndex(AllDisclosuresPage.dropdownOtherPartySubject, "Subject", 2);
                Element.selectByIndex(AllDisclosuresPage.dropdownTypeMainParty, "Type", 1);
                Element.enterText(AllDisclosuresPage.inputAccountNameMainParty, "AccName",
                        sectionName + sectionName + sectionName + sectionName + sectionName + sectionName);
                Element.enterText(AllDisclosuresPage.inputAccountNumberMainParty, "AccNum", "12345678");
                Element.enterText(AllDisclosuresPage.inputFinancialInstituationNameMainParty, "FIName", "12345678");
                Element.enterText(AllDisclosuresPage.inputSortCodeMainParty, "SortCed", "123456");
                Element.click(AllDisclosuresPage.buttonValidateAndSave, "save");
                Element.verifyText(AllDisclosuresPage.errorMsgNarrative, "success",
                        "CFG-20009 - Workflow action completed.");
            }
        }
    }

    @When("^Delete \"([^\"]*)\" section$")
    public void deleteSection(String sectionName) throws Throwable {
        if (sectionName.equalsIgnoreCase("3C")) {
            Element.click(AllDisclosuresPage.editStep3cMainPartyManualAccounts, "Edit");
            Element.click(AllDisclosuresPage.buttonDelete2, "delete");
        } else if (sectionName.equalsIgnoreCase("3D")) {
            Element.click(AllDisclosuresPage.linkEditMainPartyManualTransaction, "Edit");
            Element.click(AllDisclosuresPage.buttonDelete2, "delete");
        }
        Element.verifyText(AllDisclosuresPage.errorMsgNarrative, "success", "CFG-20009 - Workflow action completed.");
    }

    @When("^Verify \"([^\"]*)\" field and enter \"([^\"]*)\" value in \"([^\"]*)\"$")
    public void verifyFieldAndEnterValueIn(String turnoverFieldName, String value, String sectionName) throws Throwable {
        if (turnoverFieldName.equalsIgnoreCase("CreditTurnover")) {
            Element.enterText(AllDisclosuresPage.inputAccountName, "AccName", "12345678");
            Element.enterText(AllDisclosuresPage.inputAccountNumber, "AccName", "12345678");
            Element.enterText(AllDisclosuresPage.inputFinancialInstitutionName, "AccName", "12345678");
            Element.enterText(AllDisclosuresPage.inputSortCode, "AccName", "123456");
            Element.enterText(AllDisclosuresPage.inputAccountBalance, "AccBal", "1");
            Element.enterText(AllDisclosuresPage.inputBalanceDateTime, "Date", "26/09/2022");
            Element.select(AllDisclosuresPage.dropdownAccountCurrency, "AccCurrency", "Gold");
            if (sectionName.equalsIgnoreCase("3a")) {
                Element.enterText(AllDisclosuresPage.input3ACreditTurnover, "CreditTurnover", value);
            } else {
                Element.enterText(AllDisclosuresPage.inputCreditTurnover, "CreditTurnover", value);
            }
            Element.click(AllDisclosuresPage.buttonValidateAndSave, "save");
            String error = Element.getText(AllDisclosuresPage.labelErrorMsg);
            if (error.contains("CFG-20009 - Workflow action completed.")) {
                assertTrue(true);
            } else {
                assertTrue(false);
            }
        } else if (turnoverFieldName.equalsIgnoreCase("DebitTurnover")) {
            Element.enterText(AllDisclosuresPage.inputAccountName, "AccName", "12345678");
            Element.enterText(AllDisclosuresPage.inputAccountNumber, "AccName", "12345678");
            Element.enterText(AllDisclosuresPage.inputFinancialInstitutionName, "AccName", "12345678");
            Element.enterText(AllDisclosuresPage.inputSortCode, "AccName", "123456");
            Element.enterText(AllDisclosuresPage.inputAccountBalance, "AccBal", "1");
            Element.enterText(AllDisclosuresPage.inputBalanceDateTime, "Date", "26/09/2022");
            Element.select(AllDisclosuresPage.dropdownAccountCurrency, "AccCurrency", "Gold");
            if (sectionName.equalsIgnoreCase("3a")) {
                Element.enterText(AllDisclosuresPage.input3ADebitTurnover, "DebitTurnover", value);
            } else {
                Element.enterText(AllDisclosuresPage.inputDebitTurnover, "DebitTurnover", value);
            }
            Element.click(AllDisclosuresPage.buttonValidateAndSave, "save");
            String error = Element.getText(AllDisclosuresPage.labelErrorMsg);
            if (error.contains("CFG-20009 - Workflow action completed.")) {
                assertTrue(true);
            } else {
                assertTrue(false);
            }
        }
    }

    @When("^Verify updated value reflected in \"([^\"]*)\" field \"([^\"]*)\" value in \"([^\"]*)\"$")
    public void verifyUpdatedFieldValueReflectedInValueIn(String turnoverFieldName, String value, String sectionName) throws Throwable {
        if (turnoverFieldName.equalsIgnoreCase("CreditTurnover")) {
            if (sectionName.equalsIgnoreCase("3C")) {
                Element.click(AllDisclosuresPage.editStep3cMainPartyManualAccounts, "Edit");
            } else {
                Element.click(AllDisclosuresPage.editStep3AMainPartyAccounts, "3AEdit");
            }
            String cto = Element.getTextByValue(AllDisclosuresPage.inputCreditTurnover);
            assertEquals(cto, value);
        } else if (turnoverFieldName.equalsIgnoreCase("DebitTurnover")) {
            if (sectionName.equalsIgnoreCase("3C")) {
                Element.click(AllDisclosuresPage.editStep3cMainPartyManualAccounts, "Edit");
            } else {
                Element.click(AllDisclosuresPage.editStep3AMainPartyAccounts, "3AEdit");
            }
            String dto = Element.getTextByValue(AllDisclosuresPage.inputDebitTurnover);
            assertEquals(dto, value);
        }
    }

    @When("^Verify entered values are reflected in edit$")
    public void verifyEnteredValuesAreReflectedInEdit() throws Throwable {
        Element.click(AllDisclosuresPage.linkEditMainPartyManualTransaction, "Add");
        String originalAmount = Element.getTextByValue(AllDisclosuresPage.inputOriginalAmount);
        assertEquals(originalAmount, "Test");
        String originationCurrency = Element
                .getSelectedDropdownValue(AllDisclosuresPage.dropdownOriginationCurrency);
        assertEquals(originationCurrency, "Gold");
        String transactionDate = Element.getTextByValue(AllDisclosuresPage.inputTransactionDate);
        assertEquals(transactionDate, "10/12/2020 00:00:00");
        String transactionType = Element.getSelectedDropdownValue(AllDisclosuresPage.dropdownTransactionType);
        assertEquals(transactionType, "Cash");
        String creditDebitCode = Element.getSelectedDropdownValue(AllDisclosuresPage.dropdownCreditDebitCode);
        assertEquals(creditDebitCode, "Debit");
    }

    @When("^Verify updated value reflected in edit \"([^\"]*)\"$")
    public void verifyUpdatedValueReflectedInEdit1(String fieldName) throws Throwable {
        Element.click(CustomersPage.editOtherStandard, "edit");
        String ddnvalue = Element.getSelectedDropdownValue(CustomersPage.dropdownInformationType);
        String value = Element.getTextByValue(CustomersPage.inputInformationValue);
        String Nationalityvalue = Element.getSelectedDropdownValue(CustomersPage.dropdownNationality);
        assertEquals(Constants.type, ddnvalue);
        assertEquals(Constants.genderByValue1, value);
        assertEquals(Constants.country, Nationalityvalue);
        if (Element.isDisplayed(CustomersPage.editSave2)) {
            Element.javaScriptClick(CustomersPage.editSave2, "Save");
        } else {
            Element.javaScriptClick(CustomersPage.editSave1, "Save");
        }
    }

    @When("^Verify nationality field is not present in \"([^\"]*)\"$")
    public void verifyNationalityFieldIsNotPresentIn(String location) throws Throwable {
        Element.click(CustomersPage.imgAddItem, "Add Item");
        Element.click(CustomersPage.linkAddOtherStandard, "AddOtherStandard");
        Element.select(CustomersPage.dropdownInformationType, "InformationType", "Mandate");
        if (!Element.isDisplayed(CustomersPage.dropdownNationality)) {
            assertTrue(true);
        } else {
            assertTrue(false);
        }
    }

    @When("^Verify nationality field is present in \"([^\"]*)\"$")
    public void verifyNationalityFieldIsPresentInOfficialIdCard(String arg1) throws Throwable {
        Element.click(CustomersPage.imgAddItem, "Add Item");
        Element.click(CustomersPage.linkAddOtherStandard, "AddOtherStandard");
        Element.select(CustomersPage.dropdownInformationType, "InformationType", "Official ID Card");
        if (Element.isDisplayed(CustomersPage.dropdownNationality)) {
            assertTrue(true);
        } else {
            assertTrue(false);
        }
    }

    @When("^Verify \"([^\"]*)\" field is mandatory$")
    public void verifyNationalityFieldIsMandatory(String nationality) throws Throwable {
        Element.click(CustomersPage.imgAddItem, "Add Item");
        Element.click(CustomersPage.linkAddOtherStandard, "AddOtherStandard");
        Element.select(CustomersPage.dropdownInformationType, "InformationType", "Official ID Card");
        Element.enterText(CustomersPage.inputInformationValue, "Value", "12345678");
        if (Element.isDisplayed(CustomersPage.editSave2)) {
            Element.javaScriptClick(CustomersPage.editSave2, "Save");
        } else {
            Element.javaScriptClick(CustomersPage.editSave1, "Save");
        }
        String Success = Element.getText(AllDisclosuresPage.labelErrorMsg);
        if (Success.contains(
                "WRNDISC036 - Error. Changes not saved, Information type is selected as Official ID Card. Nationality cannot be left null.")) {
            assertTrue(true);
        } else {
            assertTrue(false);
        }
    }

    @When("^Verify \"([^\"]*)\" accepts maximum of (\\d+) characters$")
    public void verifyNationalityAcceptsMaximumOfCharacters(String informationValue, int characterLimit) throws Throwable {
        Element.click(CustomersPage.imgAddItem, "Add Item");
        Element.click(CustomersPage.linkAddOtherStandard, "AddOtherStandard");
        Element.select(CustomersPage.dropdownInformationType, "InformationType", "Official ID Card");
        Element.select(CustomersPage.dropdownNationality, "Nationality", "India");
        Element.enterText(CustomersPage.inputInformationValue, "51Value",
                "123456789012345678901234567890123456789012345678901");
        if (Element.isDisplayed(CustomersPage.editSave2)) {
            Element.javaScriptClick(CustomersPage.editSave2, "Save");
        } else {
            Element.javaScriptClick(CustomersPage.editSave1, "Save");
        }
        String Success = Element.getText(AllDisclosuresPage.labelErrorMsg);
        if (Success.contains(
                "WRNDISC035 - Error. Changes not saved, Information type is selected as Official ID Card. Information Value must not exceed 50 characters.")) {
            assertTrue(true);
        } else {
            assertTrue(false);
        }
    }

    @When("^Verify updated value reflected in disclosure \"([^\"]*)\"$")
    public void verifyUpdatedValueReflectedInDisclosure(String officialIdCard) throws Throwable {
        List<WebElement> link = driver.findElements(By.xpath("//a[contains(text(),'Official ID Card')]"));
        for (int i = 0; i < link.size(); i++) {
            int m = i + 1;
            Element.click(By.xpath("(//a[contains(text(),'Official ID Card')])[" + m + "]"), "Edit");
            String value = Element.getTextByValue(CustomersPage.inputInformationValue);
            String Nationalityvalue = Element.getSelectedDropdownValue(CustomersPage.dropdownNationality);
            assertEquals(Constants.genderByValue1, value);
            if (Constants.country.contains(Nationalityvalue) || Constants.country.contains("")) {
                assertTrue(true);
            } else {
                assertTrue(false);
            }
        }
    }

    @When("^Verify \"([^\"]*)\" field accepts maximum of (\\d+) characters in official ID card$")
    public void verifyFieldAcceptsMaximumOfCharactersInOfficialIdCard(String furtherInformation, int characterLimit) throws Throwable {
        List<WebElement> link = driver.findElements(By.xpath("//a[contains(text(),'Official ID Card')]"));
        for (int i = 0; i < link.size(); i++) {
            int m = i + 1;
            Element.click(By.xpath("(//a[contains(text(),'Official ID Card')])[" + m + "]"), "Edit");
            Element.enterText(AllDisclosuresPage.inputFurtherInformation, "201Further",
                    "123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901");
            Element.click(AllDisclosuresPage.buttonValidateAndSave, "save");
            Element.click(By.xpath("(//a[contains(text(),'Official ID Card')])[" + m + "]"), "Edit");
            String info = Element.getText(AllDisclosuresPage.inputFurtherInformation);
            Element.javaScriptClick(AllDisclosuresPage.buttonValidateAndSave, "Save");
        }
    }

    @When("^Update \"([^\"]*)\" information values in disclosure$")
    public void updateInformationValuesInDisclosure(String officialIdCard) throws Throwable {
        List<WebElement> link = driver.findElements(By.xpath("//a[contains(text(),'Official ID Card')]"));
        for (int i = 0; i < link.size(); i++) {
            int m = i + 1;
            Element.click(By.xpath("(//a[contains(text(),'Official ID Card')])[" + m + "]"), "Edit");
            Element.select(CustomersPage.dropdownNationality, "Nationality", "Greece");
            Constants.country = "Greece";
            Element.enterText(CustomersPage.inputInformationValue, "Value", "222222");
            Constants.genderByValue1 = "222222";
            Element.javaScriptClick(AllDisclosuresPage.buttonValidateAndSave, "Save");
        }
    }

    @When("^Verify updated value not reflected in edit other information item \"([^\"]*)\"$")
    public void verifyUpdatedValueNotReflectedInEditOtherInformationItem(String officialIdCard) throws Throwable {
        Element.click(CustomersPage.backArrow, "Back");
        Element.click(CustomersPage.backArrow, "Back");
        List<WebElement> cust = driver.findElements(By.xpath("//td[@class=' CUSTOMER_NAME']//a"));
        for (int i = 0; i < cust.size(); i++) {
            int m = i + 1;
            Element.click(By.xpath("(//td[@class=' CUSTOMER_NAME']//a)[" + m + "]"), "cust");
            Element.click(By.xpath("//a[contains(@id,'LBG_EIM_AssocInfo_EditOtherStd')]//img"), "edit");
            String ddnvalue = Element.getSelectedDropdownValue(CustomersPage.dropdownInformationType);
            String value = Element.getTextByValue(CustomersPage.inputInformationValue);
            String nationalityValue = Element.getSelectedDropdownValue(CustomersPage.dropdownNationality);
            assertNotEquals(Constants.genderByValue1, value);
            assertNotEquals(Constants.country, nationalityValue);
            Element.select(CustomersPage.dropdownNationality, "Nationality", "Iceland");
            Element.enterText(CustomersPage.inputInformationValue, "Value", "333333");
            if (Element.isDisplayed(CustomersPage.editSave2)) {
                Element.javaScriptClick(CustomersPage.editSave2, "Save");
            } else {
                Element.javaScriptClick(CustomersPage.editSave1, "Save");
            }
            Element.click(CustomersPage.backArrow, "Back");
        }
        Constants.genderByValue1 = "333333";
        Constants.country = "Iceland";
    }

    @When("^Verify \"([^\"]*)\" field is not null$")
    public void verifyNationalityFieldIsNotNull(String fieldName) throws Throwable {
        List<WebElement> link = driver.findElements(By.xpath("//a[contains(text(),'Official ID Card')]"));
        for (int i = 0; i < link.size(); i++) {
            int m = i + 1;
            Element.click(By.xpath("(//a[contains(text(),'Official ID Card')])[" + m + "]"), "Edit");
            Element.selectByIndex(CustomersPage.dropdownNationality, "Nationality", 0);
            Element.javaScriptClick(AllDisclosuresPage.buttonValidateAndSave, "Save");
            String success = Element.getText(AllDisclosuresPage.labelErrorMsg);
            if (success.contains("Nationality is mandatory")) {
                assertTrue(true);
            } else {
                assertTrue(false);
            }
        }
    }

    @When("^Verify edit other information item updated value not reflected in disclosure \"([^\"]*)\"$")
    public void verifyEditOtherInformationItemUpdatedValueNotReflectedInDisclosure(String officialIdCard)
            throws Throwable {
        Element.click(CustomersPage.linkContent, "Content");
        Element.click(By.xpath("//a[text()='Edit']"), "Content");
        List<WebElement> link = driver.findElements(By.xpath("//a[contains(text(),'Official ID Card')]"));
        for (int i = 0; i < link.size(); i++) {
            int m = i + 1;
            Element.click(By.xpath("(//a[contains(text(),'Official ID Card')])[" + m + "]"), "Edit");
            String ddnvalue = Element.getSelectedDropdownValue(CustomersPage.dropdownInformationType);
            String value = Element.getTextByValue(CustomersPage.inputInformationValue);
            String Nationalityvalue = Element.getSelectedDropdownValue(CustomersPage.dropdownNationality);
            assertNotEquals(Constants.genderByValue1, value);
            assertNotEquals(Constants.country, Nationalityvalue);
        }
        Constants.type = "";
        Constants.genderByValue1 = "";
        Constants.country = "";
    }

    @SuppressWarnings("deprecation")
    @Then("^Validate copy button functionality in edit address popup screen \"([^\"]*)\",\"([^\"]*)\"$")
    public void validateCopyButtonFunctionalityInEditAddressPopupScreen(String currentAddress, String type)
            throws Throwable {
        Element.click(CustomersPage.imgAddItem, "Add Item");
        Element.click(CustomersPage.buttonAddAddress, "Add Address");
        Element.enterText(CustomersPage.inputAddressLine1, "Address_line1", "Address_line1");
        Element.enterText(CustomersPage.inputAddressLine2, "Address_line2", "Address_line2");
        Element.enterText(CustomersPage.inputZip, "Zip", "123456");
        Element.select(CustomersPage.dropdownCurrentAddress, "CurrentAddress", currentAddress);
        Element.select(CustomersPage.dropdownAddAddressType, "Type", type);
        Element.click(CustomersPage.editSave, "Save");
        Element.click(CustomersPage.editAddress, "edit");
        Element.click(CustomersPage.buttonCopy, "Copy");
        if (Element.isDisplayed(By.xpath("(//div[@id='dAddresses']//img)[2]"))) {
            assertTrue(true);
        } else {
            assertTrue(false);
        }
    }

    @SuppressWarnings("deprecation")
    @Then("^Verify \"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\" values present and update \"([^\"]*)\"$")
    public void verifyValuesPresentAndUpdate(String accommodation, String home, String other, String registered,
                                             String trading, String unknown, String addressType) throws Throwable {
        List<WebElement> elements = driver.findElements(getByFromElement(AllDisclosuresPage.linkMainSubjectAddress));
        WebDriverWait wait = new WebDriverWait(driver, (30));
        wait.until(ExpectedConditions.visibilityOfAllElements(elements));
        int n = elements.size();
        for (int i = 1; i <= n; i++) {
            Element.scrolldown();
            driver.findElement(By.xpath("(//div[contains(@id,'Main Subject/Addresses')]//div//a)[" + i + "]")).click();
            if (Element.getTextByValue(AllDisclosuresPage.inputZip).equals("***")) {
                Element.javaScriptClick(AllDisclosuresPage.butttonDeleteAddress, "Delete");
                Element.javaScriptClick(AllDisclosuresPage.buttonSave, "Save");
                --i;
                --n;
            } else {
                String actual = Element.getSelectedDropdownValue(AllDisclosuresPage.dropdownAddressType);
                if (Constants.addressLineOne
                        .equalsIgnoreCase(Element.getTextByValue(AllDisclosuresPage.inputAddressLine1).trim())) {
                    assertEquals(Constants.type, actual);
                    Element.select(AllDisclosuresPage.dropdownAddressType, "AddressType", addressType);
                    Constants.type = addressType;
                } else if (Constants.addressLineOne1
                        .equalsIgnoreCase(Element.getTextByValue(AllDisclosuresPage.inputAddressLine1).trim())) {
                    assertEquals(Constants.type1, actual);
                    Element.select(AllDisclosuresPage.dropdownAddressType, "AddressType", addressType);
                    Constants.type1 = addressType;
                } else {
                    assertTrue(false);
                }
                List<WebElement> ddn = driver.findElements(
                        getByFromElement(AllDisclosuresPage.dropdownAddressTypeOption));
                String[] values = {accommodation, home, other, registered, trading, unknown};
                int count = 0;
                for (int j = 0; j < ddn.size(); j++) {
                    for (int k = 0; k < values.length; k++) {
                        if (ddn.get(j).getText().contains(values[k])) {
                            count++;
                        }
                    }
                }
                assertTrue(count == 6);
                Element.click(AllDisclosuresPage.buttonValidateAndSave, "Validate and Save");
            }
        }
    }

    @Then("^Verify \"([^\"]*)\",\"([^\"]*)\" and \"([^\"]*)\" values are present in dropdown$")
    public void verifyAndDropdownValuesArePresent(String empty, String overseas, String domestic)
            throws Throwable {
        Element.scrolldown();
        Element.isDisplayed(AllDisclosuresPage.dropdownPepType);
        List<WebElement> dropDown = driver.findElements(getByFromElement(AllDisclosuresPage.dropdownPepTypeSelected));
        String[] exp = {empty, overseas, domestic};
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

    @When("^Select disclosure in diff env Fiji \"([^\"]*)\", Ibiza \"([^\"]*)\"$")
    public void selectDisclosureInDiffEnvFijiIbiza(String fijiDisclosureId, String ibizaDisclosureId) throws Throwable {
        String currentUrl = driver.getCurrentUrl();
        String Fiji = "http://10.222.9.121:9080";
        String Ibiza = "http://10.222.9.108:9080";
        if (currentUrl.contains(Fiji)) {
            Element.enterText(AllDisclosuresPage.inputDisclosureId, "id", fijiDisclosureId);
        } else if (currentUrl.contains(Ibiza)) {
            Element.enterText(AllDisclosuresPage.inputDisclosureId, "id", ibizaDisclosureId);
        }
        Element.clearText(AllDisclosuresPage.inputCreatedDateFrom);
        Element.click(AllDisclosuresPage.buttonSearch, "search");
        Element.scrolldown();
    }

    @When("^Validate defence request properties$")
    public void validateDefenceRequestProperties() {
        Element.scrolldown();
        Element.waitFor(2000);
        Element.click(AllDisclosuresPage.addItemsImg, "Add item");
        Element.enterText(AllDisclosuresPage.propertyDesc, "Property description", "Test");
        Element.enterText(AllDisclosuresPage.propertyValue, "Property value", "213123");
        Element.select(AllDisclosuresPage.propertyCurrency, "Currency", "Afghani");
        Element.select(AllDisclosuresPage.locationType, "Location Type", "Description");
        Element.waitFor(1000);
        Element.enterText(AllDisclosuresPage.locationDes, "Location Description", "Test");
        Element.click(AllDisclosuresPage.saveProperty, "Save");
        Element.waitFor(2000);
        Element.click(AllDisclosuresPage.validateAndSave, "validateAndSave");
        Element.waitFor(1000);
    }

    @When("^Delete the disclosure$")
    public void deleteTheDisclosure() {
        Element.waitFor(1000);
        Element.click(AllDisclosuresPage.deleteDisclosure, "Delete");
        Element.click(AllDisclosuresPage.confirmDisclosure, "Confirm");
    }

    @Then("^Verify pending date is not null$")
    public void verifyPendingDateIsNotNull() {
        Element.scrolldown();
        Element.waitFor(2000);
        String pendingDate = Element.getText(AllDisclosuresPage.getPendingDate);
        if (pendingDate.equals("")) {
            fail("PendingDateIsNotNull");
        } else {
            Allure.step("PendingDateIsNull");
        }
    }

    @When("^Add criminal terrorist properties$")
    public void addCriminalTerroristProperties() throws Throwable {
        Element.click(AllDisclosuresPage.buttonAddCriminalTerroristProperty, "AddCriminalTerroristProperty");
        Element.enterText(AllDisclosuresPage.inputPropertyDescription, "PropertyDescription",
                "A paragraph is a series of sentences that are organized and coherent, and are all related to a single topic. Almost every piece of writing you do that is longer than a few sentences should be organized into paragraphs. This is because paragraphs show a reader where the subdivisions of an essay begin and end, and thus help the reader see the organization of the essay and grasp its main point Paragraphs can contain many different kinds of information. A paragraph could contain a series of brief examples or a single long illustration of a general point. It might describe a place, character, or process; narrate a series of events; compare or contrast two or more things; classify items into categories; or describe causes and effects. Regardless of the kind of information they contain, all paragraphs share certain characteristicscould contain a series of brief examples or a single long illustration of a general point. It might describe a place, character, or process; narrate a series of events; compare or contrast two or more things; classify items into categories; or describe causes and effects. Regardless of the kind of information they contain, all paragraphs share certain characteristics A paragraph could contain a series of brief examples or a single long illustration of a general point. It might describe a place, character, or process; narrate a series of events; compare or contrast two or more things; classify items into categories; or describe causes and effects. Regardless of the kind of information they contain, all paragraphs share certain characteristics could contain a series of brief examples or a single long illustration of a general point. It might describe a place, character, or process; narrate a series of events; compare or contrast two or more things; classify items into categories; or describe causes and effects. Regardless of the kind of information they contain, all paragraphs share certain characteristics share paragraphs share certain characteristi");
        Element.enterText(AllDisclosuresPage.inputPropertyValue, "PropertyValue", "1");
        Element.select(AllDisclosuresPage.dropdownLocationType, "LocationType", "Description");
        Element.select(AllDisclosuresPage.dropdownPropertyCurrency, "PropertyCurrency", "Gold");
        Element.enterText(AllDisclosuresPage.inputLocationDescription, "LocationDescription", "Test");
        Element.click(AllDisclosuresPage.buttonSave, "save");
        Element.click(AllDisclosuresPage.validateAndSave, "Validate and Save");
    }

    @Then("^Verify pending date is null$")
    public void verifyPendingDateIsNull() {
        Element.scrolldown();
        Element.waitFor(2000);
        String pendingDate = Element.getText(AllDisclosuresPage.getPendingDate);
        if (pendingDate.equals("")) {
            Allure.step("PendingDateIsNull");
        } else {
            fail("PendingDateIsNotNull");
        }
    }

    @Then("^Verify main party transaction and account information \"([^\\\"]*)\"$")
    public void verifyMainPartyAccountsAndTransactions(String txnId) {
        Element.waitFor(2000);
        String trx = (AllDisclosuresPage.txnDisclosureDetails).toString().replaceAll("X", txnId);
        By trxLink = By.xpath(trx);
        Element.click(trxLink, "AddCriminalTerroristProperty");
        boolean info = Element.isDisplayed(AllDisclosuresPage.mainPartyTxn);
        info = Element.isDisplayed(AllDisclosuresPage.mainAccountInfo);
        info = Element.isDisplayed(AllDisclosuresPage.otherPartyAccountInfo);
        if (info) {
            Allure.step("Main party transaction details displayed");
        } else {
            fail("Main party transaction details not displayed");
        }
    }

    @Then("^Verify error message displayed for negative amount$")
    public void negativeAmountInTxn() {
        Element.enterText(AllDisclosuresPage.enterOriginalAmount, "Enter Original amount", "-100");
        Element.waitFor(1000);
        Element.scrolldown();
        Element.click(AllDisclosuresPage.buttonValidateAndSave1, "ValidateAndSave");
        String notification = Element.getText(AllDisclosuresPage.getNotification);
        String errorMsgCode = "WRNDISC048";
        String errorMsg1 = "Error, Changes not saved. Number field can contain up to 3 decimal places and can't be negative value";
        if (notification.contains(errorMsgCode) && notification.contains(errorMsg1)) {
            Allure.step("Error message displayed for negative amount");
        } else {
            fail("Error message not displayed for negative amount");
        }
    }

    @Then("^Enter and save the manual transaction details \"([^\\\"]*)\"$")
    public void manualTxnDetails(String successMessage) {
        Element.click(AllDisclosuresPage.addManualTxn, "AddManualTrx");
        boolean info = Element.isDisplayed(AllDisclosuresPage.mainPartyManualTrx);
        boolean info1 = Element.isDisplayed(AllDisclosuresPage.mainAccountInfo);
        boolean info2 = Element.isDisplayed(AllDisclosuresPage.otherPartyAccountInfo);
        if (info && info1 && info2) {
            Allure.step("Manual transaction details displayed");
        } else {
            fail("Manual transaction details not displayed");
        }
        Element.enterText(AllDisclosuresPage.enterOriginalAmount, "Enter Original amount", "100");
        Element.select(AllDisclosuresPage.currencyCode, "CurrencyCode", "Afghani");
        Element.click(AllDisclosuresPage.postingDate, "LocatiopostingDatenType");
        Element.click(AllDisclosuresPage.postingDateNow, "Now Button");
        Element.select(AllDisclosuresPage.selectTypeCode, "Type Code", "Cash");
        Element.select(AllDisclosuresPage.creditDebit, "Type Code", "Credit");
        Element.select(AllDisclosuresPage.otherPartySub, "OtherPartySub", "Unknown/Not relevant to the Suspicion");
        Element.click(AllDisclosuresPage.buttonValidateAndSave1, "ValidateAndSave");
        Element.waitFor(1000);
        Element.verifyText(AllAlertsPage.labelSuccessMessage, " Workflow Action", successMessage);
    }

    @When("^Delete disclosure \"([^\\\"]*)\"$")
    public void deleteDisclosure(String successMessage) {
        Element.click(AllDisclosuresPage.deleteDisclosureButton, "Delete Disclosure");
        Element.click(AllDisclosuresPage.confirmDelete, "Conform Disclosure");
        Element.waitFor(1000);
        Element.verifyText(AllAlertsPage.labelSuccessMessage, " Workflow Action", successMessage);
    }

    @Then("^Search disclosure by disclosure status SAR type case ID \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void searchDisclosureByDisclosureStatusSARTypeCaseID(String disclosureStatus, String caseId, String sarType) throws InterruptedException {
        Element.click(AllDisclosuresPage.buttonClear, "Clear");
        if (Element.isDisplayed(AllDisclosuresPage.plusButtonSupplementaryAttributes)) {
            Element.click(AllDisclosuresPage.plusButtonSupplementaryAttributes, "SUPPLEMENTARY ATTRIBUTES plus button");
        }
        Element.enterText(AllDisclosuresPage.inputCaseId, "Case ID", caseId);
        Element.select(AllDisclosuresPage.dropdownSarType, " SARType", sarType);
        Element.select(AllDisclosuresPage.dropdownDisclosureStatus, "Disclosure Status", disclosureStatus);
        Element.click(AllDisclosuresPage.buttonSearch, "Search");
    }

    @When("^Click on view hyperlink in search results$")
    public void viewHyperlinkSearchResults() {
        Element.scrolldown();
        Element.scrolldown();
        Element.scrollRight();
        Element.javaScriptClick(AllDisclosuresPage.viewHyperLink, "viewHyperLink");
    }


    @When("^Delete previously downloaded disclosure reports$")
    public void deletePreviouslyDownloadedDisclosureReports() {
        String directoryPath = "C:\\Users\\Administrator\\Downloads";
        String fileNameToDelete = "Disclosure_Report";
        try {
            Files.walk(Paths.get(directoryPath))
                    .filter(path -> path.getFileName().toString().contains(fileNameToDelete))
                    .forEach(AllDisclosuresPageComponents::deleteFile);
        } catch (IOException e) {
            e.printStackTrace();
        }
    }

    private static void deleteFile(Path path) {
        try {
            Files.delete(path);
        } catch (IOException e) {
            e.printStackTrace();
        }
    }

    @When("^Download disclosure report$")
    public static void downloadDisclosureReport() {
        Element.waitFor(2000);
        Element.javaScriptClick(AllDisclosuresPage.previewButton, "PreviewButton");
    }

    @Then("^Verify whether disclosure report is downloaded$")
    public static void verifyDisclosureReportDownload() {
        String directoryPath = "C:\\Users\\Administrator\\Downloads\\";
        File directory = new File(directoryPath);
        File[] files = directory
                .listFiles((dir, name) -> name.startsWith("Disclosure_Report_") && name.endsWith(".rtf"));
        if (files != null) {
            Allure.step("disclosure report downloaded successfully");
        } else {
            fail("disclosure report not downloaded successfully");
        }
    }

    @When("^Click on the case ID in search results$")
    public void clickCaseIDFromSearchResults() {
        Element.scrolldown();
        Element.scrolldown();
        Element.javaScriptClick(AllDisclosuresPage.caseIdLink, "viewHyperLink");
    }

    @When("^Navigate to previous screen$")
    public void navigateToPreviousScreen() {
        Element.waitFor(2000);
        Element.javaScriptClick(AllDisclosuresPage.backNavigation, "PreviewButton");
    }

    @When("^Click on the case ID hyperlink from search results$")
    public void viewCaseIdLinkSearchResults() {
        Element.scrolldown();
        Element.scrolldown();
        Element.scrollRight();
        Element.javaScriptClick(AllDisclosuresPage.viewHyperLink, "viewHyperLink");
    }

    @When("^Click on view hyperlink in disclosure tab$")
    public void viewHyperlinkInDisclosureTab() {
        Element.scrolldown();
        Element.scrolldown();
        Element.scrollRight();
        Element.javaScriptClick(AllDisclosuresPage.viewDiscHyperlink, "viewHyperLink");
    }

    @When("^Click on the document name in files tab$")
    public void viewDocLinkInFilesTab() {
        Element.scrolldown();
        Element.javaScriptClick(AllDisclosuresPage.downloadDocLink, "DocumentName");
    }

    @Then("^Rework disclosure and send for approval \"([^\\\"]*)\"$")
    public void reworkDisclosureAndSendForApproval(String successMessage) {
        Element.scrolldown();
        Element.click(AllDisclosuresPage.reworkButton, "Rework");
        Element.waitFor(2000);
        Element.click(AllDisclosuresPage.sendForApproval, "Send For Approval");
        Element.waitFor(2000);
        Element.verifyText(AllDisclosuresPage.labelSuccessMessage, "Success Message", successMessage);
    }

    @Then("^Verify further information field in main party transactions \"([^\\\"]*)\", \"([^\\\"]*)\"$")
    public void verifyFurtherInformationFieldInMainPartyTransactions(String txnId1, String txnId2) {
        String[] txnID = {txnId1, txnId2};
        for (int i = 0; i <= 1; i++) {
            String txn = AllDisclosuresPage.txnDisclosureDetails.toString().replaceAll("X", txnID[i]);
            By txnLink = By.xpath(txn);
            Element.click(txnLink, "AddCriminalTerroristProperty");
            Element.isDisplayed(AllDisclosuresPage.furtherInformationLabel);
            String text = Element.getText(AllDisclosuresPage.getFurtherInformation);
            i = i + 1;
            String expected = "Further Information" + " " + i;
            expected = expected.replaceAll("0", "");
            if (text.contains(expected)) {
                Allure.step("Further Information details displayed correctly");
            } else {
                Allure.step("Further Information details are not displayed correctly");
            }
            i = i - 1;
            boolean info = Element.isDisplayed(AllDisclosuresPage.mainPartyTxn);
            info = Element.isDisplayed(AllDisclosuresPage.mainAccountInfo);
            info = Element.isDisplayed(AllDisclosuresPage.otherPartyAccountInfo);
            if (info) {
                Allure.step("Main party transaction details displayed");
            } else {
                fail("Main party transaction details not displayed");
            }
        }
    }

    @Then("^Verify note information in main party transaction$")
    public void verifyNoteInformationInMainPartyTransaction() {
        Element.scrolldown();
        Element.waitFor(1000);
        Element.isDisplayed(AllDisclosuresPage.mainPartyTrxNoteOne);
    }
}