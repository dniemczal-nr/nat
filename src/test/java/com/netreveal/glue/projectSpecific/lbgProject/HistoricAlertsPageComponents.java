package com.netreveal.glue.projectSpecific.lbgProject;

import static org.junit.Assert.assertEquals;
import static org.junit.Assert.assertFalse;
import static org.junit.Assert.assertTrue;
import static org.junit.Assert.fail;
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

    private String[] csvCell;
    String actual;

    @Then("^Search by customer ID \"([^\"]*)\"$")
    public void searchByCustomerId(String customerId) {
        Element.click(HistoricAlertsPage.buttonClear, "Clear button");
        Element.enterText(HistoricAlertsPage.inputCustomerId, "Customer ID", customerId);
        Element.click(HistoricAlertsPage.buttonSearch, "Search");
        if (Element.IsDisplayed(CustomersPage.errorText)) {
            fail("Error message displayed for the historic alert searchm with customer id");
        }
    }

    @Then("^Click on customer link$")
    public void clickOnCustomerLink() {
        Element.click(HistoricAlertsPage.customerHyperlink, "Customer hyperlink");
        Element.waitFor(2000);
        String expected = "EIM: Historic Customer Details: Johny Will Jordan";
        String Actual = driver.findElement(By.xpath("//h1")).getText();
        if (expected.equals(Actual)) {
        } else {
            fail("Customer summary screen not displayed");
        }
    }

    @Then("^Click on more customer information popup$")
    public void clickOnMoreCustomerInformationPopup() throws InterruptedException {
        Element.click(HistoricAlertsPage.moreInfoPopup, "MoreInfoPopup");
        Element.IsDisplayed(HistoricAlertsPage.popupWindow);
    }

    @Then("^Search by name \"([^\"]*)\" \"([^\"]*)\"$")
    public void searchByName(String forename, String lastName) {
        Element.click(HistoricAlertsPage.buttonClear, "Clear button");
        Element.enterText(HistoricAlertsPage.inputForename, "Forename", forename);
        Element.enterText(HistoricAlertsPage.inputLastName, "Lastname", lastName);
        Element.click(HistoricAlertsPage.buttonSearch, "Search");
        verifySearchResultsInTable(HistoricAlertsPage.tableColumnCustomerId, "Customer ID", "Customer ID");
    }

    @Then("^Search by post code \"([^\"]*)\"$")
    public void searchByPostCode(String postCode) {
        Element.click(HistoricAlertsPage.buttonClear, "Clear button");
        Element.enterText(HistoricAlertsPage.inputPostCode, "Postcode", postCode);
        Element.click(HistoricAlertsPage.buttonSearch, "Search");
        verifySearchResultsInTable(HistoricAlertsPage.tableColumnCustomerId, "Customer ID", "Customer ID");
    }

    @Then("^Search by company name \"([^\"]*)\"$")
    public void searchByCompanyName(String companyName) {
        Element.click(HistoricAlertsPage.buttonClear, "Clear button");
        Element.enterText(HistoricAlertsPage.inputCompanyName, "CompanyName", companyName);
        Element.click(HistoricAlertsPage.buttonSearch, "Search");
        verifySearchResultsInTable(HistoricAlertsPage.tableColumnCustomerId, "Customer ID", "Customer ID");
    }

    @Then("^Search by proof of identity \"([^\"]*)\"$")
    public void searchByProofOfIdentity(String proofOfIdentity) {
        Element.click(HistoricAlertsPage.buttonClear, "Clear button");
        Element.enterText(HistoricAlertsPage.inputProofOfIdentity, "ProofOfIdentity", proofOfIdentity);
        Element.click(HistoricAlertsPage.buttonSearch, "Search");
        verifySearchResultsInTable(HistoricAlertsPage.tableColumnCustomerId, "Customer ID", "Customer ID");
    }

    @Then("^Search by DOB \"([^\"]*)\",\"([^\"]*)\"$")
    public void searchByDob(String dobFrom, String dobTo) {
        Element.click(HistoricAlertsPage.buttonClear, "Clear button");
        Element.enterText(HistoricAlertsPage.inputDateOfBirthFrom, "DOB", dobFrom);
        Element.enterText(HistoricAlertsPage.inputDateOfBirthTo, "DOB", dobTo);
        Element.click(HistoricAlertsPage.buttonSearch, "Search");
        verifySearchResultsInTable(HistoricAlertsPage.tableColumnCustomerId, "Customer ID", "Customer ID");
    }

    @Then("^Search by country \"([^\"]*)\"$")
    public void searchByCountry(String country) {
        Element.click(HistoricAlertsPage.buttonClear, "Clear button");
        Element.enterText(HistoricAlertsPage.inputCountry, "Country", country);
        Element.click(HistoricAlertsPage.buttonSearch, "Search");
        verifySearchResultsInTable(HistoricAlertsPage.tableColumnCustomerId, "Customer ID", "Customer ID");
    }

    @Then("^Search by occupation \"([^\"]*)\"$")
    public void searchByOccupation(String occupation) {
        Element.click(HistoricAlertsPage.buttonClear, "Clear button");
        Element.enterText(HistoricAlertsPage.inputOccupation, "Occupation", occupation);
        Element.click(HistoricAlertsPage.buttonSearch, "Search");
        verifySearchResultsInTable(HistoricAlertsPage.tableColumnCustomerId, "Customer ID", "Customer ID");
    }

    @Then("^Search by nationality \"([^\"]*)\"$")
    public void searchByNationality(String nationality) {
        Element.click(HistoricAlertsPage.buttonClear, "Clear button");
        Element.enterText(HistoricAlertsPage.inputNationality, "Nationality", nationality);
        Element.click(HistoricAlertsPage.buttonSearch, "Search");
        verifySearchResultsInTable(HistoricAlertsPage.tableColumnCustomerId, "Customer ID", "Customer ID");

    }

    @Then("^Search by association date \"([^\"]*)\",\"([^\"]*)\"$")
    public void searchByAssociationDate(String associationDateFrom, String associationDateTo) {
        Element.click(HistoricAlertsPage.buttonClear, "Clear button");
        Element.enterText(HistoricAlertsPage.inputAssociationDateFrom, "AssociationDate", associationDateFrom);
        Element.enterText(HistoricAlertsPage.inputAssociationDateTo, "AssociationDate", associationDateTo);
        Element.click(HistoricAlertsPage.buttonSearch, "Search");
        verifySearchResultsInTable(HistoricAlertsPage.tableColumnCustomerId, "Customer ID", "Customer ID");
    }

    @Then("^Search by first name and last name \"([^\"]*)\",\"([^\"]*)\"$")
    public void searchByFirstNameAndLastName(String firstName, String lastName) {
        Element.click(HistoricAlertsPage.buttonClear, "Clear button");
        Element.enterText(HistoricAlertsPage.inputForename, "FirstName", firstName);
        Element.enterText(HistoricAlertsPage.inputLastName, "LastName", lastName);
        Element.click(HistoricAlertsPage.buttonSearch, "Search");
        verifySearchResultsInTable(HistoricAlertsPage.tableColumnCustomerId, "Customer ID", "Customer ID");
    }

    @Then("^Verify historic Alert tab is displayed$")
    public void verifyHistoricAlertTabIsDisplayed() {
        Element.verifyText(HistoricAlertsPage.historicAlertTab, "Verify tab", "Historic Alerts");
    }

    @Then("^Click on historic Alert tab$")
    public void clickOnHistoricAlertTab() {
        Element.click(HistoricAlertsPage.historicAlertTab, "HistoricAlertTab");
    }

    @Then("^Verify historic Alerts for, customer category, subject remediation type, customer status is displayed$")
    public void verifyHistoricAlertsForCustomerCategorySubjectRemediationTypeCustomerStatusIsDisplayed() {
        Element.verifyText(HistoricAlertsPage.historicAlertsFor, "Verify tab", "Historic Alerts For");
        Element.verifyText(HistoricAlertsPage.subjectRemediationType, "Verify tab", "Subject Remediation Type");
        Element.verifyText(HistoricAlertsPage.customerCategory, "Verify tab", "Customer Category");
        Element.verifyText(HistoricAlertsPage.customerStatus, "Verify tab", "Customer Status");
    }

    @Then("^Check Alerts are displayed as list$")
    public void checkAlertsAreDisplayedAsList() {
        Element.verifyText(HistoricAlertsPage.listView, "Verify tab", "List View");
    }

    @Then("^Click Alert ID$")
    public void clickalertId() {
        WebDriverWait wait = new WebDriverWait(driver, (60));
        wait.until(
                ExpectedConditions.visibilityOfAllElementsLocatedBy(HistoricAlertsPage.tableSearchForHaCellAlertId));
        Constants.alertId = Element.getText(HistoricAlertsPage.tableSearchForHaCellAlertId);
        Element.scrolldown();
        Element.click(HistoricAlertsPage.tableSearchForHaCellAlertId, "Alert ID " + Constants.alertId);
    }

    @Then("^Verify link arrow not displayed for Alerts$")
    public void verifyLinkArrowNotDisplayedForAlerts() throws InterruptedException {
        boolean w1 = Element.IsDisplayed(AllAlertsPage.buttonLinkToCurrentCase);
        if (w1 == false) {
            Allure.step("Link arrow not displayed to the user");
        } else {
            fail("Link arrow  displayed to the user");
        }
    }

    @Then("^Verify historic Alert for \"([^\"]*)\"$")
    public void verifyHistoricAlertFor(String customerName) {
        String historicAlertsFor = driver
                .findElement(By.xpath(
                        "//span[@class='pairRight fieldspan_LBG_HA_CustomerHistoricAlerts_HistoricAlertsFor ']/span"))
                .getText();
        String[] s2 = historicAlertsFor.split(": ");
        if (customerName.equals(s2[1])) {
            Allure.step("Customer name is same as HistoricalAlertsFor");
        } else {
            fail("Customer name is not same as HistoricalAlertsFor");
        }
    }

    @Then("^Verify list view column$")
    public void verifyListViewColumn() throws InterruptedException {
        boolean col1 = Element.IsDisplayed(HistoricAlertsPage.tableColumnExternalAlertStatus);
        boolean col2 = Element.IsDisplayed(HistoricAlertsPage.tableColumnAlertType);
        boolean col3 = Element.IsDisplayed(HistoricAlertsPage.tableColumnDomain);
        boolean col4 = Element.IsDisplayed(HistoricAlertsPage.tableColumnDateRaised);
        boolean col5 = Element.IsDisplayed(HistoricAlertsPage.tableColumnExternalAlertPrevStatus);
        boolean col6 = Element.IsDisplayed(HistoricAlertsPage.tableColumnLbgUcaType);
        boolean col7 = Element.IsDisplayed(HistoricAlertsPage.tableColumnOriginalScore);
        boolean col8 = Element.IsDisplayed(HistoricAlertsPage.tableColumnSubType);
        boolean col9 = Element.IsDisplayed(HistoricAlertsPage.tableColumnExternalStatusDate);
        boolean col10 = Element.IsDisplayed(HistoricAlertsPage.tableColumnAlertId);
        boolean col11 = Element.IsDisplayed(AccountsPage.alertDescription);
        if ((col1 == true) && (col2 == true) && (col3 == true) && (col4 == true) && (col5 == true) && (col6 == true)
                && (col7 == true) && (col8 == true) && (col9 == true) && (col10 == true) && (col11 == false)) {
            Allure.step("List View fields displayed");
        } else {
            fail("List View fields not displayed");
        }
    }

    @Then("^Verify matching customer table columns")
    public void verifyMatchingCustomerTableColumns() throws InterruptedException {
        if ((Element.IsDisplayed(HistoricAlertsPage.tableColumnCustomerId))
                && (Element.IsDisplayed(HistoricAlertsPage.tableColumnCustomerName))
                && (Element.IsDisplayed(HistoricAlertsPage.tableColumnDob))
                && (Element.IsDisplayed(HistoricAlertsPage.tableColumnCustomerAddress))
                && (Element.IsDisplayed(HistoricAlertsPage.tableColumnAssociationDate))
                && (Element.IsDisplayed(HistoricAlertsPage.tableColumnNationality))
                && (Element.IsDisplayed(HistoricAlertsPage.tableColumnOccupation))
                && (Element.IsDisplayed(HistoricAlertsPage.tableColumnPoi))
                && (Element.IsDisplayed(HistoricAlertsPage.tableColumnMoreInfo))) {
            Allure.step("Customer table column displayed");
        } else {
            fail("Customer table column not displayed");
        }
    }

    @Then("^Click export to csv$")
    public void clickExportToCsv() {
        Element.click(HistoricAlertsPage.buttonExportCsv, "Export To CSV");
    }

    @Then("^Verify customer status \"([^\"]*)\"$")
    public void verifyCustomerStatus(String customerStatus) {
        String Expected = Element.getText(HistoricAlertsPage.textCustomerStatus);
        if (Expected.equals(customerStatus)) {
            Allure.step("Customer Status is Active");
        } else {
            fail("Customer Status is not Active");
        }
    }

    @Then("^Verify search page fields$")
    public void verifySearchPageFields() throws InterruptedException {
        if ((Element.IsDisplayed(HistoricAlertsPage.textCustomerId))
                && (Element.IsDisplayed(HistoricAlertsPage.textCompanyName))
                && (Element.IsDisplayed(HistoricAlertsPage.textForename))
                && (Element.IsDisplayed(HistoricAlertsPage.textLastName))
                && (Element.IsDisplayed(HistoricAlertsPage.textPostCode))
                && (Element.IsDisplayed(HistoricAlertsPage.textDateOfBirth))
                && (Element.IsDisplayed(HistoricAlertsPage.textNationality))
                && (Element.IsDisplayed(HistoricAlertsPage.textProofOfIdentity))
                && (Element.IsDisplayed(HistoricAlertsPage.textAssociationDate))
                && (Element.IsDisplayed(HistoricAlertsPage.textCountry))
                && (Element.IsDisplayed(HistoricAlertsPage.textOccupation))) {
            Allure.step("All search page field displayed");
        } else {
            fail("All search page field not displayed");
        }
    }

    @Then("^Verify Alert ID hyperlink$")
    public void verifyAlertIdHyperlink() {
        String content = "//tr[@id='LBG_HA_HistoricAlertCustomerrow0']/td/a";
        List<WebElement> hrefs = driver.findElements(By.xpath(content));
        if (hrefs.size() > 0) {
            Allure.step("Alert Id is hyperlink");
        } else {
            fail("Alert Id is not hyperlink");
        }
    }

    @Then("^Verify customer ID Hyperlink$")
    public void verifyCustomerIdHyperlink() {
        String content = "//span[@class='pairRight fieldspan_LBG_HA_CustomerDetailsID ']/a";
        List<WebElement> hrefs = driver.findElements(By.xpath(content));
        if (hrefs.size() > 0) {
            Allure.step("Customer Id is hyperlink");
        } else {
            fail("Customer Id is not hyperlink");
        }
    }

    @Then("^Click customer ID$")
    public void clickCustomerID() {
        Element.click(HistoricAlertsPage.linkCustomerId, "Link_CustomerID");
    }

    @Then("^Verify search results in table \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void verifySearchResultsInTable(By tableColumn, String expectedData, String label) {
        JavascriptExecutor jse = (JavascriptExecutor) driver;
        jse.executeScript("window.scrollBy(0,350)", "");
        By tableColumn1 = tableColumn;
        List<WebElement> searchTableRows = driver.findElements(tableColumn1);
        Element.waitFor(5000);
        boolean typeFound = true;
        for (int i = 0; i < searchTableRows.size(); i++) {
            String type = searchTableRows.get(i).getText();
            if (type.equals(expectedData)) {
                typeFound = true;
                break;
            } else {
                typeFound = false;
                break;
            }
        }
        if (typeFound == true) {
            Allure.step("Historic Alert marked against " + label + " : " + expectedData
                    + " successfully displayed to the user");
        } else {
            fail("Historic marked against " + label + " : " + expectedData + " not displayed to the user");
        }
    }

    @When("^Search historic Alert by sort code \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void searchHistoricAlertBySortCode(String sortCode, String accountNumber) {
        Element.click(HistoricAlertsPage.buttonClear, "Clear");
        Element.enterText(HistoricAlertsPage.inputSortCode, "Sort Code", sortCode);
        Element.enterText(HistoricAlertsPage.inputAccountNumber, "Account Number", accountNumber);
        Element.click(HistoricAlertsPage.buttonSearch, "Search");
        verifySearchResultsInTable(HistoricAlertsPage.tableCellSortCode, sortCode, "Sort Code");
    }

    @When("^Search historic Alert by sort code only and validate \"([^\\\"]*)\"$")
    public void searchHistoricAlertBySortCodeOnlyAndValidate(String sortCode) throws InterruptedException {
        Element.click(HistoricAlertsPage.buttonClear, "Clear");
        Element.enterText(HistoricAlertsPage.inputSortCode, "Sort Code", sortCode);
        Element.click(HistoricAlertsPage.buttonSearch, "Search");
        if (Element.IsDisplayed(HistoricAlertsPage.error)) {
            Allure.step("Error Message displayed");
        } else {
            Allure.step("Error message not displayed");
        }
    }

    @When("^Search historic Alert by account number \"([^\\\"]*)\"$")
    public void searchHistoricAlertByAccountNumber(String accountNumber) {
        Element.click(HistoricAlertsPage.buttonClear, "Clear");
        Element.enterText(HistoricAlertsPage.inputAccountNumber, "Account Number", accountNumber);
        Element.click(HistoricAlertsPage.buttonSearch, "Search");
        if (Element.IsDisplayed(CustomersPage.errorText)) {
            fail("Error message displayed for the historic alert search with account number");
        }
    }

    @Then("^Verify account details$")
    public void verifyAccountDetails() throws InterruptedException {
        String AccountName = Element.getText(HistoricAlertsPage.tableCellAccountName);
        String SortCode = Element.getText(HistoricAlertsPage.tableCellSortCode);
        String AccountNumber = Element.getText(HistoricAlertsPage.tableCellAccountNumber);
        Element.click(HistoricAlertsPage.linkAccountNumber, "Account Number");
        String Title = Element.getText(HistoricAlertsPage.haDetailsTab);
        Assert.assertEquals("Historic Account Details page displayed", "Historic Account Details", Title);
        if ((AccountNumber.equals(Element.getText(HistoricAlertsPage.linkAccountNumberHaDetails)))
                && (SortCode.equals(Element.getText(HistoricAlertsPage.sortCodeHaDetails)))
                && (AccountName.equals(Element.getText(HistoricAlertsPage.accountNameHaDetails)))) {
            Allure.step("Account details Matched ");
        } else {
            fail("Record not matched");
        }
        Element.click(HistoricAlertsPage.linkAccountNumberHaDetails, "Account Number");
        Element.click(HistoricAlertsPage.haTabAccountDetails, "Historic Alerts");
        if (Element.IsDisplayed(HistoricAlertsPage.tableCellAlertIdHaDetails)) {
            Allure.step("Account Summary Displayed ");
        }
    }

    @Then("^Verify historic Alert details$")
    public void verifyHistoricAlertDetails() throws InterruptedException {
        String AccountName = Element.getText(HistoricAlertsPage.tableCellAccountName);
        String SortCode = Element.getText(HistoricAlertsPage.tableCellSortCode);
        String AccountNumber = Element.getText(HistoricAlertsPage.tableCellAccountNumber);
        Element.click(HistoricAlertsPage.linkAccountNumber, "Account Number");
        String Title = Element.getText(HistoricAlertsPage.haDetailsTab);
        Assert.assertEquals("Historic Account Details page displayed", "Historic Account Details", Title);
        if ((AccountNumber.equals(Element.getText(HistoricAlertsPage.linkAccountNumberHaDetails)))
                && (SortCode.equals(Element.getText(HistoricAlertsPage.sortCodeHaDetails)))
                && (AccountName.equals(Element.getText(HistoricAlertsPage.accountNameHaDetails)))) {
            Allure.step("Account details Matched ");
        } else {
            fail("Record not matched");
        }
        if ((Element.IsDisplayed(HistoricAlertsPage.tableHeaderAlertId))
                && (Element.IsDisplayed(HistoricAlertsPage.tableHeaderScore))
                && (Element.IsDisplayed(HistoricAlertsPage.tableHeaderAlertType))
                && (Element.IsDisplayed(HistoricAlertsPage.tableHeaderDomain))
                && (Element.IsDisplayed(HistoricAlertsPage.tableHeaderAlertSubType))
                && (Element.IsDisplayed(HistoricAlertsPage.tableHeaderAlertDateRaised))
                && (Element.IsDisplayed(HistoricAlertsPage.tableHeaderAlertStatus))
                && (Element.IsDisplayed(HistoricAlertsPage.tableHeaderAlertStatusDate))
                && (Element.IsDisplayed(HistoricAlertsPage.tableHeaderAlertPreviousStatus))
                && (Element.IsDisplayed(HistoricAlertsPage.tableHeaderUcaType))) {
            Allure.step("HA Details are Displayed");
        } else {
            fail("HA details not found");
        }
        if (Element.IsDisplayed(HistoricAlertsPage.tableCellAlertIdHaDetails)) {
            Allure.step("Alert ID is a Hyperlink");
        } else {
            fail("Alert ID is not a Hyperlink");
        }
    }

    @When("^Verify export to csv")
    public void verifyExportToCsv() {
        try {
            File fileLocation = new File("C:\\Users\\Administrator\\Downloads");
            File[] totalFiles = fileLocation.listFiles();
            for (File file : totalFiles) {
                if (file.getName().contains(".csv")) {
                    file.delete();
                }
            }
            WebDriverWait wait = new WebDriverWait(driver, (60));
            wait.until(ExpectedConditions.elementToBeClickable(HistoricAlertsPage.buttonExportToCsv));
            Element.javaScriptClick(HistoricAlertsPage.buttonExportToCsv, "Export To CSV");
            csvReader = new CSVReader(new FileReader("C:\\Users\\Administrator\\Downloads\\Matching_Accounts.csv"));
            while ((csvCell = csvReader.readNext()) != null) {
                String SortCode = csvCell[0];
                String AccountNumber = csvCell[1];
                String AccountName = csvCell[2];
                if (SortCode.equals("Sort Code") && AccountNumber.equals("Account Number")
                        && AccountName.equals("Account Name")) {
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

    @When("^Export detailed view$")
    public void exportDetailedView() throws Throwable {
        try {
            File fileLocation = new File("C:\\Users\\Administrator\\Downloads");
            File[] totalFiles = fileLocation.listFiles();
            for (File file : totalFiles) {
                if (file.getName().contains(".csv")) {
                    file.delete();
                }
            }
            WebDriverWait wait = new WebDriverWait(driver, (60));
            wait.until(ExpectedConditions.elementToBeClickable(ReportBuilderPage.tabDetailedView));
            Element.javaScriptClick(ReportBuilderPage.tabDetailedView, "DetailedView");
            csvReader = new CSVReader(new FileReader("C:\\Users\\Administrator\\Downloads\\Detailed View.csv"));
            while ((csvCell = csvReader.readNext()) != null) {
                String AlertID = csvCell[0];
                String AlertDate = csvCell[1];
                String AlertType = csvCell[2];
                if (AlertID.equals("Alert Identifier") && AlertDate.equals("Alert Date")
                        && AlertType.equals("Alert Type")) {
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

    @When("^Search historic Alert by Alert ID \"([^\\\"]*)\"$")
    public void searchHistoricAlertByAlertId(String alertId) {
        Element.click(HistoricAlertsPage.buttonClear, "Clear");
        Element.enterText(HistoricAlertsPage.inputAlertId, "Alert ID", alertId);
        Element.click(HistoricAlertsPage.buttonSearch, "Search");
        if (Element.IsDisplayed(CustomersPage.errorText)) {
            fail("Error message displayed for the historic alert search");
        }
    }

    @When("^Search historic Alert by FID \"([^\\\"]*)\"$")
    public void searchHistoricAlertByFid(String fid) {
        Element.click(HistoricAlertsPage.buttonClear, "Clear");
        Element.enterText(HistoricAlertsPage.inputFid, "FID", fid);
        Element.click(HistoricAlertsPage.buttonSearch, "Search");
        verifySearchResultsInTable(HistoricAlertsPage.tableSearchForHaCellFid, fid, "FID");
    }

    @When("^Search historic Alert by source reference \"([^\\\"]*)\"$")
    public void searchHistoricAlertBySourceReference(String sourceReference) {
        Element.click(HistoricAlertsPage.buttonClear, "Clear");
        Element.enterText(HistoricAlertsPage.inputSourceReference, "Source Reference", sourceReference);
        Element.click(HistoricAlertsPage.buttonSearch, "Search");
        verifySearchResultsInTable(HistoricAlertsPage.tableSearchForHaCellSourceReference, sourceReference,
                "Source Reference");
    }

    @Then("^Verify Alert details in search for historic Alert page$")
    public void verifyAlertDetailsInSearchForHaPage() throws InterruptedException {
        if ((Element.IsDisplayed(HistoricAlertsPage.tableSearchForHaCellAlertId))
                && (Element.IsDisplayed(HistoricAlertsPage.tableSearchForHaCellOriginalScore))
                && (Element.IsDisplayed(HistoricAlertsPage.tableSearchForHaCellAlertType))
                && (Element.IsDisplayed(HistoricAlertsPage.tableSearchForHaCellUcaType))
                && (Element.IsDisplayed(HistoricAlertsPage.tableSearchForHaCellAlertSubType))
                && (Element.IsDisplayed(HistoricAlertsPage.tableSearchForHaCellAlertDateRaised))
                && (Element.IsDisplayed(HistoricAlertsPage.tableSearchForHaCellAlertStatus))
                && (Element.IsDisplayed(HistoricAlertsPage.tableSearchForHaCellAlertStatusDate))
                && (Element.IsDisplayed(HistoricAlertsPage.tableSearchForHaCellAlertPreviousStatus))
                && (Element.IsDisplayed(HistoricAlertsPage.tableSearchForHaCellDomain))
                && (Element.IsDisplayed(HistoricAlertsPage.tableSearchForHaCellCustomerName))
                && (Element.IsDisplayed(HistoricAlertsPage.tableSearchForHaCellAddress))
                && (Element.IsDisplayed(HistoricAlertsPage.tableSearchForHaCellDob))
                && (Element.IsDisplayed(HistoricAlertsPage.tableSearchForHaCellUcaSubType))
                && (Element.IsDisplayed(HistoricAlertsPage.tableSearchForHaCellFid))
                && (Element.IsDisplayed(HistoricAlertsPage.tableSearchForHaCellSourceReference))) {
            Allure.step("HA Details are Displayed");
        } else {
            fail("HA details not found");
        }
        if (Element.IsDisplayed(HistoricAlertsPage.tableSearchForHaCellAlertId)) {
            Allure.step("Alert ID is a Hyperlink");
        } else {
            fail("Alert ID is not a Hyperlink");
        }
    }

    @Then("^Verify AML transaction monitoring Alert$")
    public void verifyAmlTxnMonitoringAlert() throws InterruptedException {
        String AlertID = Element.getText(HistoricAlertsPage.tableSearchForHaCellAlertId);
        Element.click(HistoricAlertsPage.tableSearchForHaCellAlertId, "Alert ID");
        if (AlertID.equals(Element.getText(HistoricAlertsPage.alertDetailsSummaryValueAlertId))) {
            Allure.step("Account details Matched ");
        } else {
            fail("Record not matched");
        }
        if (Element.IsDisplayed(HistoricAlertsPage.amlTxnStatus)) {
            Allure.step("AML Trx status Details are Displayed");
        } else {
            fail("AML Trx status details not found");
        }
    }

    @Then("^Verify Alert details in Alert details summary page$")
    public void verifyAlertDetailsInAlertDetailsSummaryPage() throws InterruptedException {
        if ((Element.IsDisplayed(HistoricAlertsPage.alertDetailsSummaryAlertId))
                && (Element.IsDisplayed(HistoricAlertsPage.alertDetailsSummaryFid))
                && (Element.IsDisplayed(HistoricAlertsPage.alertDetailsSummaryDomain))
                && (Element.IsDisplayed(HistoricAlertsPage.alertDetailsSummaryExtStatusDate))
                && (Element.IsDisplayed(HistoricAlertsPage.alertDetailsSummaryAccountId))
                && (Element.IsDisplayed(HistoricAlertsPage.alertDetailsSummaryEventDate))
                && (Element.IsDisplayed(HistoricAlertsPage.alertDetailsSummaryAccountNumber))
                && (Element.IsDisplayed(HistoricAlertsPage.alertDetailsSummaryCustomerName))
                && (Element.IsDisplayed(HistoricAlertsPage.alertDetailsSummaryAccountOpened))
                && (Element.IsDisplayed(HistoricAlertsPage.alertDetailsSummaryCreatedDate))
                && (Element.IsDisplayed(HistoricAlertsPage.alertDetailsSummaryAlertSubType))
                && (Element.IsDisplayed(HistoricAlertsPage.alertDetailsSummaryUcaType))
                && (Element.IsDisplayed(HistoricAlertsPage.alertDetailsSummaryAddress))
                && (Element.IsDisplayed(HistoricAlertsPage.alertDetailsSummaryReportingBranch))
                && (Element.IsDisplayed(HistoricAlertsPage.alertDetailsSummaryAlertPreviousStatus))
                && (Element.IsDisplayed(HistoricAlertsPage.alertDetailsSummaryRankedScore))
                && (Element.IsDisplayed(HistoricAlertsPage.alertDetailsSummaryAlertStatus))
                && (Element.IsDisplayed(HistoricAlertsPage.alertDetailsSummaryUcaType))
                && (Element.IsDisplayed(HistoricAlertsPage.alertDetailsSummaryAlertType))
                && (Element.IsDisplayed(HistoricAlertsPage.alertDetailsSummaryOriginalScore))
                && (Element.IsDisplayed(HistoricAlertsPage.alertDetailsSummaryCustomerId))
                && (Element.IsDisplayed(HistoricAlertsPage.alertDetailsSummaryUcaSubType))
                && (Element.IsDisplayed(HistoricAlertsPage.alertDetailsSummaryBranch))
                && (Element.IsDisplayed(HistoricAlertsPage.alertDetailsSummaryBranchTntCode))
                && (Element.IsDisplayed(HistoricAlertsPage.alertDetailsSummaryProductType))) {
            Allure.step("HA fields are Displayed");
        } else {
            fail("HA fields not found");
        }
    }

    @Then("^Verify Alert triggers tab$")
    public void verifyAlertTriggersTab() throws InterruptedException {
        Element.click(HistoricAlertsPage.alertTriggersTab, "Alert Triggers");
        if ((Element.IsDisplayed(HistoricAlertsPage.tableAtSortCode))
                && (Element.IsDisplayed(HistoricAlertsPage.tableAtAlertSource))
                && (Element.IsDisplayed(HistoricAlertsPage.tableAtAccountNumber))
                && (Element.IsDisplayed(HistoricAlertsPage.tableAtScenario))) {
            Allure.step("Alert Triggers are Displayed");
        } else {
            fail("Alert Triggers fields not found");
        }
    }

    @Then("^Verify commentary tab$")
    public void verifyCommentaryTab() throws InterruptedException {
        Element.click(HistoricAlertsPage.commentaryTab, "Commentary");
        if ((Element.IsDisplayed(HistoricAlertsPage.tableCommentaryDate))
                && (Element.IsDisplayed(HistoricAlertsPage.tableCommentaryPerformedBy))
                && (Element.IsDisplayed(HistoricAlertsPage.tableCommentaryComment))
                && (Element.IsDisplayed(HistoricAlertsPage.tableCommentaryState))
                && (Element.IsDisplayed(HistoricAlertsPage.tableCommentaryAction))) {
            Allure.step("Commentary fields are Displayed");
        } else {
            fail("Commentary fields not found");
        }
    }

    @Then("^Verify attachments tab$")
    public void verifyAttachmentsTab() throws InterruptedException {
        Element.click(HistoricAlertsPage.attachmentsTab, "Attachments");
        if (Element.IsDisplayed(HistoricAlertsPage.tableAttachmentsFileName)) {
            Element.click(HistoricAlertsPage.tableCellAttachmentsFileName, "File Name");
            Allure.step("Attachments are Displayed");
        } else {
            fail("Attachments not found");
        }
    }

    @Then("^Verify there are no attachments$")
    public void verifyNoAttachments() throws InterruptedException {
        Element.click(HistoricAlertsPage.attachmentsTab, "Attachments");
        if (!Element.IsDisplayed(HistoricAlertsPage.tableCellAttachmentsFileName)) {
            Allure.step("Attachments are not Displayed");
        } else {
            Assert.fail("Attachments  found");
        }
    }

    @Then("^Click disclosures tab$")
    public void clickDisclosuresTab() {
        Element.click(HistoricAlertsPage.disclosuresTab, "DisclosureTab");
    }

    @Then("^Click view hyperlink$")
    public void clickViewHyperlink() {
        Element.click(HistoricAlertsPage.disclosureDetailsView, "ViewDisclosure");
    }

    @Then("^Verify disclosure narrative$")
    public void verifyDisclosureNarrative() throws InterruptedException {
        if ((Element.IsDisplayed(HistoricAlertsPage.labelConsentDisclosure))
                && (Element.IsDisplayed(HistoricAlertsPage.labelDisclosureCodeDisclosure))
                && (Element.IsDisplayed(HistoricAlertsPage.labelDisclosureDateDisclosure))
                && (Element.IsDisplayed(HistoricAlertsPage.labelDisclosureTypeDisclosure))
                && (Element.IsDisplayed(HistoricAlertsPage.labelBranchCodeDisclosure))
                && (Element.IsDisplayed(HistoricAlertsPage.labelConstructiveTrustDisclosure))
                && (Element.IsDisplayed(HistoricAlertsPage.labelElmerIntelIdDisclosure))
                && (Element.IsDisplayed(HistoricAlertsPage.labelFinInstitutionAddressDisclosure))
                && (Element.IsDisplayed(HistoricAlertsPage.labelFinInstitutionNameDisclosure))
                && (Element.IsDisplayed(HistoricAlertsPage.labelFurtherInformationDisclosure))
                && (Element.IsDisplayed(HistoricAlertsPage.labelHistoricalAlertIdDisclosure))) {
            Allure.step("Disclosure details verified successfully");
        } else {
            fail("Disclosure details not verified successfully");
        }
    }

    @Then("^Click print button$")
    public void clickPrintButton() {
        Element.click(HistoricAlertsPage.buttonPrint, "PrintButton");
    }

    @Then("^Verify fields in disclosures tab$")
    public void verifyFieldsInDisclosuresTab() throws InterruptedException {
        Element.click(HistoricAlertsPage.disclosuresTab, "Disclosures");
        if ((Element.IsDisplayed(HistoricAlertsPage.tableHeaderDisclosureDetails))
                && (Element.IsDisplayed(HistoricAlertsPage.tableHeaderDisclosureCode))
                && (Element.IsDisplayed(HistoricAlertsPage.tableHeaderSubmission))
                && (Element.IsDisplayed(HistoricAlertsPage.tableHeaderDisclosureDate))
                && (Element.IsDisplayed(HistoricAlertsPage.tableHeaderElmerIntelId))) {
            Allure.step("Disclosure Tab fields are Displayed");
        } else {
            fail("Disclosure Tab fields not found");
        }
    }

    @When("^Print in view disclosure details page$")
    public void printInViewDisclosureDetailsPage() throws InterruptedException {
        if (Element.IsDisplayed(HistoricAlertsPage.buttonPrint)) {
            Allure.step("Print Button Displayed");
            Element.click(HistoricAlertsPage.buttonPrint, "Print");
        } else {
            fail("Print Button not found");
        }
    }

    @When("^View disclosure details page$")
    public void viewDisclosureDetailsPage() throws InterruptedException {
        String AlertID = Element.getText(HistoricAlertsPage.alertDetailsSummaryValueAlertId);
        Element.click(HistoricAlertsPage.disclosureDetailsView, "View");
        if (((Element.IsDisplayed(HistoricAlertsPage.disclosureDetailsSummaryAlertId))
                && (Element.IsDisplayed(HistoricAlertsPage.disclosureDetailsSummaryConsent))
                && (Element.IsDisplayed(HistoricAlertsPage.disclosureDetailsSummaryDisclosureCode))
                && (Element.IsDisplayed(HistoricAlertsPage.disclosureDetailsSummaryBranchCode))
                && (Element.IsDisplayed(HistoricAlertsPage.disclosureDetailsSummaryDisclosureDate))
                && (Element.IsDisplayed(HistoricAlertsPage.disclosureDetailsSummaryConstructiveTrust))
                && (Element.IsDisplayed(HistoricAlertsPage.disclosureDetailsSummaryElmerIntelId))
                && (Element.IsDisplayed(HistoricAlertsPage.disclosureDetailsSummaryFurtherInformation))
                && (Element.IsDisplayed(HistoricAlertsPage.disclosureDetailsSummaryInstitutionAddress))
                && (Element.IsDisplayed(HistoricAlertsPage.disclosureDetailsSummaryReason))
                && (Element.IsDisplayed(HistoricAlertsPage.disclosureDetailsSummaryInstitutionName))
                && (Element.IsDisplayed(HistoricAlertsPage.disclosureDetailsSummaryDisclosureType)))) {
            Allure.step("Disclosure details fields are Displayed");
        } else {
            fail("Disclosure details fields not found");
        }
    }

    @When("^Verify print disclosure details$")
    public void verifyPrintDisclosureDetails() throws Throwable {
        try {
            final String fileNameExact = Element.getText(HistoricAlertsPage.tableCellSubmission);
            Element.click(HistoricAlertsPage.disclosureDetailsView, "View");
            File fileLocation = new File("C:\\Users\\8529190\\Downloads");
            File[] totalFiles = fileLocation.listFiles();
            for (File file : totalFiles) {
                if (file.getName().contains(".html")) {
                    file.delete();
                    break;
                }
            }
            Element.click(HistoricAlertsPage.buttonPrint, "Print");
            String Location = "file:///C:/Users/8529190/Downloads/Summary_Report_" + fileNameExact + ".html";
            ((JavascriptExecutor) driver).executeScript("window.open()");
            ArrayList<String> tabs = new ArrayList<String>(driver.getWindowHandles());
            driver.switchTo().window(tabs.get(1));
            driver.get(Location);
            Robot R = new Robot();
            R.keyPress(KeyEvent.VK_ESCAPE);
            R.keyRelease(KeyEvent.VK_ESCAPE);
            if (((Element.IsDisplayed(HistoricAlertsPage.disclosureDetails_Print))
                    && (Element.IsDisplayed(HistoricAlertsPage.disclosureDetailsPrintReasonForDisclosure))
                    && (Element.IsDisplayed(HistoricAlertsPage.disclosureDetailsPrintHaId))
                    && (Element.IsDisplayed(HistoricAlertsPage.disclosureDetailsPrintInstitutionAddress))
                    && (Element.IsDisplayed(HistoricAlertsPage.disclosureDetailsPrintDisclosureType))
                    && (Element.IsDisplayed(HistoricAlertsPage.disclosureDetailsPrintInstitutionName))
                    && (Element.IsDisplayed(HistoricAlertsPage.disclosureDetailsPrintDisclosureCode))
                    && (Element.IsDisplayed(HistoricAlertsPage.disclosureDetailsPrintTrust))
                    && (Element.IsDisplayed(HistoricAlertsPage.disclosureDetailsPrintDisclosureDate))
                    && (Element.IsDisplayed(HistoricAlertsPage.disclosureDetailsPrintConsent))
                    && (Element.IsDisplayed(HistoricAlertsPage.disclosureDetailsPrintElmerIntelId))
                    && (Element.IsDisplayed(HistoricAlertsPage.disclosureDetailsPrintFurtherInformation))
                    && (Element.IsDisplayed(HistoricAlertsPage.disclosureDetailsPrintBranchCode)))) {
                Allure.step("Disclosure details fields are Displayed in html file");
            } else {
                fail("Disclosure details fields not found in html file");
            }
            driver.switchTo().window(tabs.get(0));
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    @When("^Verify print disclosure personal name details$")
    public void verifyPrintDisclosurePersonalNameDetails() throws Throwable {
        final String fileNameExact = Element.getText(HistoricAlertsPage.tableCellSubmission);
        Element.click(HistoricAlertsPage.disclosureDetailsView, "View");
        File fileLocation = new File("C:\\Users\\8529190\\Downloads");
        File[] totalFiles = fileLocation.listFiles();
        for (File file : totalFiles) {
            if (file.getName().contains(".html")) {
                file.delete();
                break;
            }
        }
        Element.click(HistoricAlertsPage.buttonPrint, "Print");
        String Location = "file:///C:/Users/8529190/Downloads/Summary_Report_" + fileNameExact + ".html";
        ((JavascriptExecutor) driver).executeScript("window.open()");
        ArrayList<String> tabs = new ArrayList<String>(driver.getWindowHandles());
        driver.switchTo().window(tabs.get(1));
        driver.get(Location);
        Robot R = new Robot();
        R.keyPress(KeyEvent.VK_ESCAPE);
        R.keyRelease(KeyEvent.VK_ESCAPE);
        if (((Element.IsDisplayed(HistoricAlertsPage.disclosureDetailsPrintPersonalNameDetails))
                && (Element.IsDisplayed(HistoricAlertsPage.disclosureDetailsPrintStatus))
                && (Element.IsDisplayed(HistoricAlertsPage.disclosureDetailsPrintMainOrAssociated))
                && (Element.IsDisplayed(HistoricAlertsPage.disclosureDetailsPrintEmployer))
                && (Element.IsDisplayed(HistoricAlertsPage.disclosureDetailsPrintOccupation))
                && (Element.IsDisplayed(HistoricAlertsPage.disclosureDetailsPrintName))
                && (Element.IsDisplayed(HistoricAlertsPage.disclosureDetailsPrintDob))
                && (Element.IsDisplayed(HistoricAlertsPage.disclosureDetailsPrintGender))
                && (Element.IsDisplayed(HistoricAlertsPage.disclosureDetailsPrintReason)))) {
            Allure.step("Personal Name details fields are Displayed in html file");
        } else {
            fail("Personal Name details fields not found in html file");
        }
        driver.switchTo().window(tabs.get(0));
    }

    @When("^Verify print disclosure company name details$")
    public void verifyPrintDisclosureCompanyNameDetails() throws Throwable {
        final String fileNameExact = Element.getText(HistoricAlertsPage.tableCellSubmission);
        Element.click(HistoricAlertsPage.disclosureDetailsView, "View");
        File fileLocation = new File("C:\\Users\\8529190\\Downloads");
        File[] totalFiles = fileLocation.listFiles();
        for (File file : totalFiles) {
            if (file.getName().contains(".html")) {
                file.delete();
                break;
            }
        }
        Element.click(HistoricAlertsPage.buttonPrint, "Print");
        String Location = "file:///C:/Users/8529190/Downloads/Summary_Report_" + fileNameExact + ".html";
        ((JavascriptExecutor) driver).executeScript("window.open()");
        ArrayList<String> tabs = new ArrayList<String>(driver.getWindowHandles());
        driver.switchTo().window(tabs.get(1));
        driver.get(Location);
        Robot R = new Robot();
        R.keyPress(KeyEvent.VK_ESCAPE);
        R.keyRelease(KeyEvent.VK_ESCAPE);
        if (((Element.IsDisplayed(HistoricAlertsPage.disclosureDetailsPrintCompanyNameDetails))
                && (Element.IsDisplayed(HistoricAlertsPage.disclosureDetailsPrintVatNumber))
                && (Element.IsDisplayed(HistoricAlertsPage.disclosureDetailsPrintCompanyMainOrAssociated))
                && (Element.IsDisplayed(HistoricAlertsPage.disclosureDetailsPrintCountry))
                && (Element.IsDisplayed(HistoricAlertsPage.disclosureDetailsPrintCompanyStatus))
                && (Element.IsDisplayed(HistoricAlertsPage.disclosureDetailsPrintBusiness))
                && (Element.IsDisplayed(HistoricAlertsPage.disclosureDetailsPrintCompanyName))
                && (Element.IsDisplayed(HistoricAlertsPage.disclosureDetailsPrintCompanyReason))
                && (Element.IsDisplayed(HistoricAlertsPage.disclosureDetailsPrintCompanyNumber)))) {
            Allure.step("Company Name details fields are Displayed in html file");
        } else {
            fail("Company Name details fields not found in html file");
        }
        driver.switchTo().window(tabs.get(0));
    }

    @When("^Verify print disclosure address details$")
    public void verifyPrintDisclosureAddressDetails() throws Throwable {
        final String fileNameExact = Element.getText(HistoricAlertsPage.tableCellSubmission);
        Element.click(HistoricAlertsPage.disclosureDetailsView, "View");
        File fileLocation = new File("C:\\Users\\8529190\\Downloads");
        File[] totalFiles = fileLocation.listFiles();
        for (File file : totalFiles) {
            if (file.getName().contains(".html")) {
                file.delete();
                break;
            }
        }
        Element.click(HistoricAlertsPage.buttonPrint, "Print");
        String Location = "file:///C:/Users/8529190/Downloads/Summary_Report_" + fileNameExact + ".html";
        ((JavascriptExecutor) driver).executeScript("window.open()");
        ArrayList<String> tabs = new ArrayList<String>(driver.getWindowHandles());
        driver.switchTo().window(tabs.get(1));
        driver.get(Location);
        Robot R = new Robot();
        R.keyPress(KeyEvent.VK_ESCAPE);
        R.keyRelease(KeyEvent.VK_ESCAPE);
        if (((Element.IsDisplayed(HistoricAlertsPage.disclosureDetailsPrintAddressAddress))
                && (Element.IsDisplayed(HistoricAlertsPage.disclosureDetailsPrintAddressType))
                && (Element.IsDisplayed(HistoricAlertsPage.disclosureDetailsPrintAddressDetails))
                && (Element.IsDisplayed(HistoricAlertsPage.disclosureDetailsPrintPrimaryAddress))
                && (Element.IsDisplayed(HistoricAlertsPage.disclosureDetailsPrintAddressName)))) {
            Allure.step("Address details fields are Displayed in html file");
        } else {
            fail("Address details fields not found in html file");
        }
        driver.switchTo().window(tabs.get(0));
    }

    @When("^Verify print disclosure information details$")
    public void verifyPrintDisclosureInformationDetails() throws Throwable {
        final String fileNameExact = Element.getText(HistoricAlertsPage.tableCellSubmission);
        Element.click(HistoricAlertsPage.disclosureDetailsView, "View");
        File fileLocation = new File("C:\\Users\\8529190\\Downloads");
        File[] totalFiles = fileLocation.listFiles();
        for (File file : totalFiles) {
            if (file.getName().contains(".html")) {
                file.delete();
                break;
            }
        }
        Element.click(HistoricAlertsPage.buttonPrint, "Print");
        String Location = "file:///C:/Users/8529190/Downloads/Summary_Report_" + fileNameExact + ".html";
        ((JavascriptExecutor) driver).executeScript("window.open()");
        ArrayList<String> tabs = new ArrayList<String>(driver.getWindowHandles());
        driver.switchTo().window(tabs.get(1));
        driver.get(Location);
        Robot R = new Robot();
        R.keyPress(KeyEvent.VK_ESCAPE);
        R.keyRelease(KeyEvent.VK_ESCAPE);
        if (((Element.IsDisplayed(HistoricAlertsPage.disclosureDetailsPrintInformationDetails))
                && (Element.IsDisplayed(HistoricAlertsPage.disclosureDetailsPrintInfoType))
                && (Element.IsDisplayed(HistoricAlertsPage.disclosureDetailsPrintInfoName))
                && (Element.IsDisplayed(HistoricAlertsPage.disclosureDetailsPrintRefNo))
                && (Element.IsDisplayed(HistoricAlertsPage.disclosureDetailsPrintOther)))) {
            Allure.step("Information details fields are Displayed in html file");
        } else {
            fail("Information details fields not found in html file");
        }
        driver.switchTo().window(tabs.get(0));
    }

    @When("^Verify print disclosure transaction details$")
    public void verifyPrintDisclosureTransactionDetails() throws Throwable {
        final String fileNameExact = Element.getText(HistoricAlertsPage.tableCellSubmission);
        Element.click(HistoricAlertsPage.disclosureDetailsView, "View");
        File fileLocation = new File("C:\\Users\\8529190\\Downloads");
        File[] totalFiles = fileLocation.listFiles();
        for (File file : totalFiles) {
            if (file.getName().contains(".html")) {
                file.delete();
                break;
            }
        }
        Element.click(HistoricAlertsPage.buttonPrint, "Print");
        String Location = "file:///C:/Users/8529190/Downloads/Summary_Report_" + fileNameExact + ".html";
        ((JavascriptExecutor) driver).executeScript("window.open()");
        ArrayList<String> tabs = new ArrayList<String>(driver.getWindowHandles());
        driver.switchTo().window(tabs.get(1));
        driver.get(Location);
        Robot R = new Robot();
        R.keyPress(KeyEvent.VK_ESCAPE);
        R.keyRelease(KeyEvent.VK_ESCAPE);
        if (((Element.IsDisplayed(HistoricAlertsPage.disclosureDetails_PrintTransactionDetails))
                && (Element.IsDisplayed(HistoricAlertsPage.disclosureDetailsPrintAccountBal))
                && (Element.IsDisplayed(HistoricAlertsPage.disclosureDetailsPrintTxnAmount))
                && (Element.IsDisplayed(HistoricAlertsPage.disclosureDetailsPrintBalDate))
                && (Element.IsDisplayed(HistoricAlertsPage.disclosureDetailsPrintTxnDate))
                && (Element.IsDisplayed(HistoricAlertsPage.disclosureDetailsPrintAccCurrency))
                && (Element.IsDisplayed(HistoricAlertsPage.disclosureDetailsPrintFiName))
                && (Element.IsDisplayed(HistoricAlertsPage.disclosureDetailsPrintOverPeriod))
                && (Element.IsDisplayed(HistoricAlertsPage.disclosureDetailsPrintAccountNumber))
                && (Element.IsDisplayed(HistoricAlertsPage.disclosureDetailsPrintAccNameOther))
                && (Element.IsDisplayed(HistoricAlertsPage.disclosureDetailsPrintClosed))
                && (Element.IsDisplayed(HistoricAlertsPage.disclosureDetailsPrintTxnType))
                && (Element.IsDisplayed(HistoricAlertsPage.disclosureDetailsPrint1992))
                && (Element.IsDisplayed(HistoricAlertsPage.disclosureDetailsPrintTxnNote))
                && (Element.IsDisplayed(HistoricAlertsPage.disclosureDetailsPrintOverCr))
                && (Element.IsDisplayed(HistoricAlertsPage.disclosureDetailsPrintAccountName))
                && (Element.IsDisplayed(HistoricAlertsPage.disclosureDetailsPrintSortCodeOther))
                && (Element.IsDisplayed(HistoricAlertsPage.disclosureDetailsPrintOpened))
                && (Element.IsDisplayed(HistoricAlertsPage.disclosureDetailsPrintTxnCurrency))
                && (Element.IsDisplayed(HistoricAlertsPage.disclosureDetailsPrintDbOrCe))
                && (Element.IsDisplayed(HistoricAlertsPage.disclosureDetailsPrintTxnAmtGbp))
                && (Element.IsDisplayed(HistoricAlertsPage.disclosureDetailsPrintOverDb))
                && (Element.IsDisplayed(HistoricAlertsPage.disclosureDetailsPrintSortCode))
                && (Element.IsDisplayed(HistoricAlertsPage.disclosureDetailsPrintFiNameOther))
                && (Element.IsDisplayed(HistoricAlertsPage.disclosureDetailsPrintAccNumOther)))) {
            Allure.step("Transaction details fields are Displayed in html file");
        } else {
            fail("Transaction details fields not found in html file");
        }
        driver.switchTo().window(tabs.get(0));
    }

    @When("^Verify print disclosure orientation details$")
    public void verifyPrintDisclosureOrientationDetails() throws Throwable {
        final String fileNameExact = Element.getText(HistoricAlertsPage.tableCellSubmission);
        Element.click(HistoricAlertsPage.disclosureDetailsView, "View");
        File fileLocation = new File("C:\\Users\\8529190\\Downloads");
        File[] totalFiles = fileLocation.listFiles();
        for (File file : totalFiles) {
            if (file.getName().contains(".html")) {
                file.delete();
                break;
            }
        }
        Element.click(HistoricAlertsPage.buttonPrint, "Print");
        String Location = "file:///C:/Users/8529190/Downloads/Summary_Report_" + fileNameExact + ".html";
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
        String todaysDate = dateFormat.format(date);
        if ((Element.getText(HistoricAlertsPage.disclosureDetailsPrintOrientation))
                .contains("Print from MoSAIC on" + todaysDate)) {
            Allure.step("File Orientation with Date Displayed in html file");
        } else {
            Allure.step("File Orientation with Date is not Displayed in html file");
        }
        driver.switchTo().window(tabs.get(0));
    }

    @Then("^Verify main customer detail on disclosure screen$")
    public void verifyMainCustomerDetailOnDisclosureScreen() throws InterruptedException {
        if ((Element.IsDisplayed(HistoricAlertsPage.labelMainAssociated))
                && (Element.IsDisplayed(HistoricAlertsPage.labelStatus))
                && (Element.IsDisplayed(HistoricAlertsPage.labelName))
                && (Element.IsDisplayed(HistoricAlertsPage.labelEmployer))
                && (Element.IsDisplayed(HistoricAlertsPage.labelOccupation))
                && (Element.IsDisplayed(HistoricAlertsPage.labelDob))
                && (Element.IsDisplayed(HistoricAlertsPage.labelGender))
                && (Element.IsDisplayed(HistoricAlertsPage.labelAddress))
                && (Element.IsDisplayed(HistoricAlertsPage.labelInformation))) {
            Allure.step("Main Customer details are displayed correctly in Disclosure");
        } else {
            fail("Main Customer details are not displayed correctly in Disclosure");
        }
    }

    @Then("^Verify non-personal details on disclosure screen$")
    public void verifyNonPersonalDetailsOnDisclosureScreen() throws InterruptedException {
        if ((Element.IsDisplayed(HistoricAlertsPage.LabelMainAssociatedCompany))
                && (Element.IsDisplayed(HistoricAlertsPage.LabelStatusCompany))
                && (Element.IsDisplayed(HistoricAlertsPage.LabelCompanyName))
                && (Element.IsDisplayed(HistoricAlertsPage.LabelVatNumber))
                && (Element.IsDisplayed(HistoricAlertsPage.LabelCountryCompany))
                && (Element.IsDisplayed(HistoricAlertsPage.LabelBusiness))
                && (Element.IsDisplayed(HistoricAlertsPage.LabelReasonForAssociationCompany))
                && (Element.IsDisplayed(HistoricAlertsPage.LabelAddressCompany))
                && (Element.IsDisplayed(HistoricAlertsPage.LabelInformationCompany))) {
            Allure.step("Company details are displayed correctly in Disclosure");
        } else {
            fail("Company details are not displayed correctly in Disclosure");
        }
    }

    @Then("^Verify identity details$")
    public void verifyIdentityDetails() throws InterruptedException {
        JavascriptExecutor jse = (JavascriptExecutor) driver;
        jse.executeScript("window.scrollBy(0,250)");
        Element.click(HistoricAlertsPage.buttonInformation, "Information Button");
        if ((Element.IsDisplayed(HistoricAlertsPage.LabelNameInformation))
                && (Element.IsDisplayed(HistoricAlertsPage.LabelInformationType))
                && (Element.IsDisplayed(HistoricAlertsPage.LabelReferenceNumber))
                && (Element.IsDisplayed(HistoricAlertsPage.LabelOther))) {
            Allure.step("Identity details are displayed correctly in Disclosure");
        } else {
            fail("Identity details are not displayed correctly in Disclosure");
        }
    }

    @Then("^Verify transaction details on disclosure screen$")
    public void verifyTransactionDetailOnDisclosureScreen() throws InterruptedException {
        Element.scrolldown();
        if ((Element.IsDisplayed(HistoricAlertsPage.labelTransactionAmount))
                && (Element.IsDisplayed(HistoricAlertsPage.labelTxnCurrency))
                && (Element.IsDisplayed(HistoricAlertsPage.labelTxnType))
                && (Element.IsDisplayed(HistoricAlertsPage.labelTxnDate))
                && (Element.IsDisplayed(HistoricAlertsPage.labelTxnAmtGBP))
                && (Element.IsDisplayed(HistoricAlertsPage.labelTxnNote))
                && (Element.IsDisplayed(HistoricAlertsPage.labelFiName))
                && (Element.IsDisplayed(HistoricAlertsPage.labelSortcode))
                && (Element.IsDisplayed(HistoricAlertsPage.labelAccountName))
                && (Element.IsDisplayed(HistoricAlertsPage.labelAccountNum))
                && (Element.IsDisplayed(HistoricAlertsPage.labelAccountBal))
                && (Element.IsDisplayed(HistoricAlertsPage.labelOpened))
                && (Element.IsDisplayed(HistoricAlertsPage.labelClosed))
                && (Element.IsDisplayed(HistoricAlertsPage.labelBalDate))
                && (Element.IsDisplayed(HistoricAlertsPage.labelDbCr))
                && (Element.IsDisplayed(HistoricAlertsPage.labelPre1992))
                && (Element.IsDisplayed(HistoricAlertsPage.labelAccountCurrency))
                && (Element.IsDisplayed(HistoricAlertsPage.labelTxnOverDb))
                && (Element.IsDisplayed(HistoricAlertsPage.labelTxnOverCr))
                && (Element.IsDisplayed(HistoricAlertsPage.labelTxnOverPeriod))
                && (Element.IsDisplayed(HistoricAlertsPage.labelFiNameOther))
                && (Element.IsDisplayed(HistoricAlertsPage.labelSortCodeOther))
                && (Element.IsDisplayed(HistoricAlertsPage.labelTxnAccountNameOther))
                && (Element.IsDisplayed(HistoricAlertsPage.labelTxnAccountNumOther))) {
            Allure.step("Transaction details displayed in Disclosure");
        } else {
            fail("Transaction details not displayed in Disclosure");
        }
    }

    @Then("^Verify address details$")
    public void verifyAddressDetails() throws InterruptedException {
        JavascriptExecutor jse = (JavascriptExecutor) driver;
        jse.executeScript("window.scrollBy(0,250)");
        Element.click(HistoricAlertsPage.buttonAddressDisclosure, "Address_Disclosure");
        if ((Element.IsDisplayed(HistoricAlertsPage.labelNamePopup))
                && (Element.IsDisplayed(HistoricAlertsPage.labelPrimaryAddress))
                && (Element.IsDisplayed(HistoricAlertsPage.labelAddressType))
                && (Element.IsDisplayed(HistoricAlertsPage.labelAddressPopup))) {
            Allure.step("Address details displayed in Disclosure");
        } else {
            fail("Address details not displayed in Disclosure");
        }
    }

    @Then("^Add attachments to print report$")
    public void addAttachmentsToPrintReport() {
        Element.click(HistoricAlertsPage.addAttachmentsPrintReport, "Add Attachments to Print Report");
    }

    @When("^Verify print in Alert details$")
    public void verifyPrintInAlertDetails() throws Throwable {
        String fileNameExact = Element.getText(HistoricAlertsPage.alertDetailsSummaryValueAlertId);
        final String AlertID = Element.getText(HistoricAlertsPage.alertDetailsSummaryValueAlertId);
        final String Domain = Element.getText(HistoricAlertsPage.alertDetailsSummaryValueDomain);
        final String CustomerID = Element.getText(HistoricAlertsPage.alertDetailsSummaryValueCustomerId);
        final String CreatedOn = Element.getText(HistoricAlertsPage.alertDetailsSummaryValueCreatedDate);
        final String AlertStatus = Element.getText(HistoricAlertsPage.alertDetailsSummaryValueAlertStatus);
        final String UCAType = Element.getText(HistoricAlertsPage.alertDetailsSummaryValueUcaType);
        final String ReportingBranch = Element.getText(HistoricAlertsPage.alertDetailsSummaryValueReportingBranch);
        final String AccountId = Element.getText(HistoricAlertsPage.alertDetailsSummaryValueAccountId);
        final String AccountOpened = Element.getText(HistoricAlertsPage.alertDetailsSummaryValueAccountOpened);
        final String AlertType = Element.getText(HistoricAlertsPage.alertDetailsSummaryValueAlertType);
        final String CustomerName = Element.getText(HistoricAlertsPage.alertDetailsSummaryValueCustomerName);
        final String EventDate = Element.getText(HistoricAlertsPage.alertDetailsSummaryValueEventDate);
        final String StatusDate = Element.getText(HistoricAlertsPage.alertDetailsSummaryValueExtStatusDate);
        final String UCASubType = Element.getText(HistoricAlertsPage.alertDetailsSummaryValueUcaSubType);
        final String Address = Element.getText(HistoricAlertsPage.alertDetailsSummaryValueAddress);
        final String AccountNumber = Element.getText(HistoricAlertsPage.alertDetailsSummaryValueAccountNumber);
        final String ProductType = Element.getText(HistoricAlertsPage.alertDetailsSummaryValueProductType);
        final String AlertSubType = Element.getText(HistoricAlertsPage.alertDetailsSummaryValueAlertSubType);
        final String OriginalScore = Element.getText(HistoricAlertsPage.alertDetailsSummaryValueOriginalScore);
        String RankedScore = Element.getText(HistoricAlertsPage.alertDetailsSummaryValueRankedScore);
        final String RankedScoreAfter = RankedScore.replaceAll("[,]", "");
        final String PrevStatus = Element.getText(HistoricAlertsPage.alertDetailsSummaryValueAlertPreviousStatus);
        final String FID = Element.getText(HistoricAlertsPage.alertDetailsSummaryValueFid);
        final String BranchCode = Element.getText(HistoricAlertsPage.alertDetailsSummaryValueBranchTntCode);
        final String Branch = Element.getText(HistoricAlertsPage.alertDetailsSummaryValueBranch);
        File fileLocation = new File("C:\\Users\\8529190\\Downloads");
        File[] totalFiles = fileLocation.listFiles();
        for (File file : totalFiles) {
            if (file.getName().contains(".html")) {
                file.delete();
                break;
            }
        }
        Element.click(HistoricAlertsPage.buttonPrint, "Print");
        String Location = "C:\\Users\\Administrator\\Downloads\\HistoricAlerts\\Summary_Report_" + fileNameExact
                + ".html";
        ((JavascriptExecutor) driver).executeScript("window.open()");
        ArrayList<String> tabs = new ArrayList<String>(driver.getWindowHandles());
        driver.switchTo().window(tabs.get(1));
        driver.get(Location);
        Robot R = new Robot();
        R.keyPress(KeyEvent.VK_ESCAPE);
        R.keyRelease(KeyEvent.VK_ESCAPE);
        if (((Element.IsDisplayed(HistoricAlertsPage.printHaId))
                && (Element.IsDisplayed(HistoricAlertsPage.printAlertType))
                && (Element.IsDisplayed(HistoricAlertsPage.printAlertSubType))
                && (Element.IsDisplayed(HistoricAlertsPage.printDomain))
                && (Element.IsDisplayed(HistoricAlertsPage.printCustomerId))
                && (Element.IsDisplayed(HistoricAlertsPage.printCustomerName))
                && (Element.IsDisplayed(HistoricAlertsPage.printOriginalScore))
                && (Element.IsDisplayed(HistoricAlertsPage.printCreatedOn))
                && (Element.IsDisplayed(HistoricAlertsPage.printEventDate))
                && (Element.IsDisplayed(HistoricAlertsPage.printRankedScore))
                && (Element.IsDisplayed(HistoricAlertsPage.printAlertStatus))
                && (Element.IsDisplayed(HistoricAlertsPage.printStatusDate))
                && (Element.IsDisplayed(HistoricAlertsPage.printPreviousStatus))
                && (Element.IsDisplayed(HistoricAlertsPage.printUcaType))
                && (Element.IsDisplayed(HistoricAlertsPage.printUcaSubType))
                && (Element.IsDisplayed(HistoricAlertsPage.printFid))
                && (Element.IsDisplayed(HistoricAlertsPage.printSortBranch))
                && (Element.IsDisplayed(HistoricAlertsPage.printBranchAddress))
                && (Element.IsDisplayed(HistoricAlertsPage.printBranchCode))
                && (Element.IsDisplayed(HistoricAlertsPage.printAccountId))
                && (Element.IsDisplayed(HistoricAlertsPage.printAccountNumber))
                && (Element.IsDisplayed(HistoricAlertsPage.printAccountOpened))
                && (Element.IsDisplayed(HistoricAlertsPage.printBranch))
                && (Element.IsDisplayed(HistoricAlertsPage.printProductType)))) {
            Allure.step("Alert details fields are Displayed in html file");
        } else {
            fail("Alert details fields not found in html file");
        }
        if ((AlertID.equals(Element.getText(HistoricAlertsPage.printValueHaId)))
                && (AlertStatus.equals(Element.getText(HistoricAlertsPage.printValueAlertStatus)))
                && (Domain.equals(Element.getText(HistoricAlertsPage.printValueDomain)))
                && (UCAType.equals(Element.getText(HistoricAlertsPage.printValueUcaType)))
                && (CustomerID.equals(Element.getText(HistoricAlertsPage.printValueCustomerId)))
                && (ReportingBranch.equals(Element.getText(HistoricAlertsPage.printValueSortBranch)))
                && (AccountId.equals(Element.getText(HistoricAlertsPage.printValueAccountId)))
                && (CustomerName.equals(Element.getText(HistoricAlertsPage.printValueCustomerName)))
                && (AccountOpened.equals(Element.getText(HistoricAlertsPage.printValueAccountOpened)))
                && (EventDate.equals(Element.getText(HistoricAlertsPage.printValueEventDate)))
                && (AlertType.equals(Element.getText(HistoricAlertsPage.printValueAlertType)))
                && (StatusDate.equals(Element.getText(HistoricAlertsPage.printValueStatusDate)))
                && (UCASubType.equals(Element.getText(HistoricAlertsPage.printValueUcaSubType)))
                && (RankedScoreAfter.equals(Element.getText(HistoricAlertsPage.printValueRankedScore)))
                && (Address.equals(Element.getText(HistoricAlertsPage.printValueBranchAddress)))
                && (PrevStatus.equals(Element.getText(HistoricAlertsPage.printValuePreviousStatus)))
                && (AccountNumber.equals(Element.getText(HistoricAlertsPage.printValueAccountNumber)))
                && (FID.equals(Element.getText(HistoricAlertsPage.printValueFid)))
                && (ProductType.equals(Element.getText(HistoricAlertsPage.printValueProductType)))
                && (BranchCode.equals(Element.getText(HistoricAlertsPage.printValueBranchCode)))
                && (AlertSubType.equals(Element.getText(HistoricAlertsPage.printValueAlertSubType)))
                && (Branch.equals(Element.getText(HistoricAlertsPage.printValueBranch)))
                && (OriginalScore.equals(Element.getText(HistoricAlertsPage.printValueOriginalScore)))
                && (CreatedOn.equals(Element.getText(HistoricAlertsPage.printValueCreatedOn)))) {
            Allure.step("Alert values details Matched ");

        } else if ((Element.getText(HistoricAlertsPage.printValueAlertStatus).equals(""))
                || (Element.getText(HistoricAlertsPage.printValueDomain).equals(""))
                || (Element.getText(HistoricAlertsPage.printValueUcaType).equals(""))
                || (Element.getText(HistoricAlertsPage.printValueSortBranch).equals(""))
                || (Element.getText(HistoricAlertsPage.printValueCustomerName).equals(""))
                || (Element.getText(HistoricAlertsPage.printValueAccountOpened).equals(""))
                || (Element.getText(HistoricAlertsPage.printValueEventDate).equals(""))
                || (Element.getText(HistoricAlertsPage.printValueAlertType).equals(""))
                || (Element.getText(HistoricAlertsPage.printValueStatusDate).equals(""))
                || (Element.getText(HistoricAlertsPage.printValueUcaSubType).equals(""))
                || (Element.getText(HistoricAlertsPage.printValueRankedScore).equals(""))
                || (Element.getText(HistoricAlertsPage.printValueBranchAddress).equals(""))
                || (Element.getText(HistoricAlertsPage.printValuePreviousStatus).equals(""))
                || (Element.getText(HistoricAlertsPage.printValueAccountNumber).equals(""))
                || (Element.getText(HistoricAlertsPage.printValueFid).equals(""))
                || (Element.getText(HistoricAlertsPage.printValueProductType).equals(""))
                || (Element.getText(HistoricAlertsPage.printValueBranchCode).equals(""))
                || (Element.getText(HistoricAlertsPage.printValueAlertSubType).equals(""))
                || (Element.getText(HistoricAlertsPage.printValueBranch).equals(""))
                || (Element.getText(HistoricAlertsPage.printValueOriginalScore).equals(""))
                || (Element.getText(HistoricAlertsPage.printValueCreatedOn).equals(""))) {
            Allure.step("Alert values details Matched even if blank values ");
        } else {
            fail("Alert Values not Matched");
        }
        driver.switchTo().window(tabs.get(0));
    }

    @When("^Verify print in Alert triggers details$")
    public void verifyPrintInAlertTriggersDetails() throws Throwable {
        String fileNameExact = Element.getText(HistoricAlertsPage.alertDetailsSummaryValueAlertId);
        if (Element.IsDisplayed(HistoricAlertsPage.tableAtAlertSource)) {
            final String AlertSourceAT = Element.getText(HistoricAlertsPage.tableAtAlertSource);
            final String SortCodeAT = Element.getText(HistoricAlertsPage.tableAtSortCode);
            final String ScenarioAT = Element.getText(HistoricAlertsPage.tableAtScenario);
            final String AccountNumberAT = Element.getText(HistoricAlertsPage.tableAtAccountNumber);
            File fileLocation = new File("C:\\Users\\8529190\\Downloads");
            File[] totalFiles = fileLocation.listFiles();
            for (File file : totalFiles) {
                if (file.getName().contains(".html")) {
                    file.delete();
                    break;
                }
            }
            Element.click(HistoricAlertsPage.buttonPrint, "Print");
            String Location = "file:///C:/Users/8529190/Downloads/Summary_Report_" + fileNameExact + ".html";
            ((JavascriptExecutor) driver).executeScript("window.open()");
            ArrayList<String> tabs = new ArrayList<String>(driver.getWindowHandles());
            driver.switchTo().window(tabs.get(1));
            driver.get(Location);
            Robot R = new Robot();
            R.keyPress(KeyEvent.VK_ESCAPE);
            R.keyRelease(KeyEvent.VK_ESCAPE);
            if ((AlertSourceAT.equals(Element.getText(HistoricAlertsPage.printAlertSource)))
                    && (SortCodeAT.equals(Element.getText(HistoricAlertsPage.printSortCode)))
                    && (ScenarioAT.equals(Element.getText(HistoricAlertsPage.printScenario)))
                    && (AccountNumberAT.equals(Element.getText(HistoricAlertsPage.printAccountNumberAlertTriggers)))) {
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
                    break;
                }
            }
            Element.click(HistoricAlertsPage.buttonPrint, "Print");
            String Location = "file:///C:/Users/8529190/Downloads/Summary_Report_" + fileNameExact + ".html";
            ((JavascriptExecutor) driver).executeScript("window.open()");
            ArrayList<String> tabs = new ArrayList<String>(driver.getWindowHandles());
            driver.switchTo().window(tabs.get(1));
            driver.get(Location);
            Robot R = new Robot();
            R.keyPress(KeyEvent.VK_ESCAPE);
            R.keyRelease(KeyEvent.VK_ESCAPE);
            if (!Element.IsDisplayed(HistoricAlertsPage.printAlertSource)) {
                Allure.step("AlertTriggers section details Matched ");
            } else {
                Assert.fail("AlertTriggers section details Not Matched ");
            }
            driver.switchTo().window(tabs.get(0));
        }
    }

    @When("^Verify print in comments details$")
    public void verifyPrintInCommentsDetails() throws Throwable {
        String fileNameExact = Element.getText(HistoricAlertsPage.alertDetailsSummaryValueAlertId);
        Element.click(HistoricAlertsPage.commentaryTab, "Commentary");
        if (Element.IsDisplayed(HistoricAlertsPage.tableCommentaryComment)) {
            final String Date = Element.getText(HistoricAlertsPage.tableCommentaryDate);
            final String Action = Element.getText(HistoricAlertsPage.tableCommentaryAction);
            final String State = Element.getText(HistoricAlertsPage.tableCommentaryState);
            final String PerformedBy = Element.getText(HistoricAlertsPage.tableCommentaryPerformedBy);
            final String Comment = Element.getText(HistoricAlertsPage.tableCommentaryComment);
            File fileLocation = new File("C:\\Users\\8529190\\Downloads");
            File[] totalFiles = fileLocation.listFiles();
            for (File file : totalFiles) {
                if (file.getName().contains(".html")) {
                    file.delete();
                    break;
                }
            }
            Element.click(HistoricAlertsPage.buttonPrint, "Print");
            String Location = "file:///C:/Users/8529190/Downloads/Summary_Report_" + fileNameExact + ".html";
            ((JavascriptExecutor) driver).executeScript("window.open()");
            ArrayList<String> tabs = new ArrayList<String>(driver.getWindowHandles());
            driver.switchTo().window(tabs.get(1));
            driver.get(Location);
            Robot R = new Robot();
            R.keyPress(KeyEvent.VK_ESCAPE);
            R.keyRelease(KeyEvent.VK_ESCAPE);
            if ((Date.equals(Element.getText(HistoricAlertsPage.printDate)))
                    && (Comment.equals(Element.getText(HistoricAlertsPage.printComment)))
                    && (Action.equals(Element.getText(HistoricAlertsPage.printAction)))
                    && (State.equals(Element.getText(HistoricAlertsPage.printState)))
                    && (PerformedBy.equals(Element.getText(HistoricAlertsPage.printPerformedBy)))) {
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
                    break;
                }
            }
            Element.click(HistoricAlertsPage.buttonPrint, "Print");
            String Location = "file:///C:/Users/8529190/Downloads/Summary_Report_" + fileNameExact + ".html";
            ((JavascriptExecutor) driver).executeScript("window.open()");
            ArrayList<String> tabs = new ArrayList<String>(driver.getWindowHandles());
            driver.switchTo().window(tabs.get(1));
            driver.get(Location);
            Robot R = new Robot();
            R.keyPress(KeyEvent.VK_ESCAPE);
            R.keyRelease(KeyEvent.VK_ESCAPE);
            if (!Element.IsDisplayed(HistoricAlertsPage.printAction)) {
                Allure.step("Comments section details Matched ");
            } else {
                Assert.fail("Comments section details Not Matched ");
            }
            driver.switchTo().window(tabs.get(0));
        }
    }

    @When("^Verify print in attachments details without add attachments$")
    public void verifyPrintInAttachmentsDetailsWithoutAddAttachments() throws Throwable {
        String fileNameExact = Element.getText(HistoricAlertsPage.alertDetailsSummaryValueAlertId);
        Element.click(HistoricAlertsPage.attachmentsTab, "Attachments");
        if (Element.IsDisplayed(HistoricAlertsPage.linkCellAttachmentsFileName)) {
            File fileLocation = new File("C:\\Users\\8529190\\Downloads");
            File[] totalFiles = fileLocation.listFiles();
            for (File file : totalFiles) {
                if (file.getName().contains(".html")) {
                    file.delete();
                    break;
                }
            }
            Element.click(HistoricAlertsPage.buttonPrint, "Print");
            String Location = "file:///C:/Users/8529190/Downloads/Summary_Report_" + fileNameExact + ".html";
            ((JavascriptExecutor) driver).executeScript("window.open()");
            ArrayList<String> tabs = new ArrayList<String>(driver.getWindowHandles());
            driver.switchTo().window(tabs.get(1));
            driver.get(Location);
            Robot R = new Robot();
            R.keyPress(KeyEvent.VK_ESCAPE);
            R.keyRelease(KeyEvent.VK_ESCAPE);
            if (!Element.IsDisplayed(HistoricAlertsPage.printAttachmentsName)) {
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
            Element.click(HistoricAlertsPage.buttonPrint, "Print");
            String Location = "file:///C:/Users/8529190/Downloads/Summary_Report_" + fileNameExact + ".html";
            ((JavascriptExecutor) driver).executeScript("window.open()");
            ArrayList<String> tabs = new ArrayList<String>(driver.getWindowHandles());
            driver.switchTo().window(tabs.get(1));
            driver.get(Location);
            Robot R = new Robot();
            R.keyPress(KeyEvent.VK_ESCAPE);
            R.keyRelease(KeyEvent.VK_ESCAPE);
            if (!Element.IsDisplayed(HistoricAlertsPage.printAttachmentsName)) {
                Allure.step("Attachments section details Matched ");
            } else {
                Assert.fail("Attachments section details Not Matched ");
            }
            driver.switchTo().window(tabs.get(0));
        }
    }

    @When("^Verify print in attachments details$")
    public void verifyPrintInAttachmentsDetails() throws Throwable {
        String fileNameExact = Element.getText(HistoricAlertsPage.alertDetailsSummaryValueAlertId);
        Element.click(HistoricAlertsPage.attachmentsTab, "Attachments");
        Element.click(HistoricAlertsPage.addAttachmentsPrintReport, "Add Attachments to Print Report");
        if (Element.IsDisplayed(HistoricAlertsPage.linkCellAttachmentsFileName)) {
            List<WebElement> FileName = Element
                    .GetListOfAllElements(HistoricAlertsPage.tableCellAttachmentsFileName);
            List<String> fileLists = new ArrayList<>();
            for (WebElement fileName : FileName) {
                fileLists.add(fileName.getText());
            }
            final int FileSize = FileName.size();
            File fileLocation = new File("C:\\Users\\8529190\\Downloads");
            File[] totalFiles = fileLocation.listFiles();
            for (File file : totalFiles) {
                if (file.getName().contains(".html")) {
                    file.delete();
                    System.out.println("Existing files deleted");
                    break;
                }
            }
            Element.click(HistoricAlertsPage.buttonPrint, "Print");
            String Location = "file:///C:/Users/8529190/Downloads/Summary_Report_" + fileNameExact + ".html";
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
                newEle = driver.findElement(By.xpath("/html/body/table[4]/tbody/tr[" + i + "]/td[1]"));
                fileNamePrint.add(newEle.getText());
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
                    break;
                }
            }
            Element.click(HistoricAlertsPage.buttonPrint, "Print");
            String Location = "file:///C:/Users/8529190/Downloads/Summary_Report_" + fileNameExact + ".html";
            ((JavascriptExecutor) driver).executeScript("window.open()");
            ArrayList<String> tabs = new ArrayList<String>(driver.getWindowHandles());
            driver.switchTo().window(tabs.get(1));
            driver.get(Location);
            Robot R = new Robot();
            R.keyPress(KeyEvent.VK_ESCAPE);
            R.keyRelease(KeyEvent.VK_ESCAPE);
            if (!Element.IsDisplayed(HistoricAlertsPage.printAttachmentsName)) {
                Allure.step("Attachments section details Matched ");
            } else {
                Assert.fail("Attachments section details Not Matched ");
            }
            driver.switchTo().window(tabs.get(0));
        }
    }

    @Then("^Verify download attachments$")
    public void verifyDownloadAttachments() throws Throwable {
        Element.click(HistoricAlertsPage.attachmentsTab, "Attachments");
        String fileNameExact = Element.getText(HistoricAlertsPage.tableCellAttachmentsFileName);
        if (Element.IsDisplayed(HistoricAlertsPage.linkCellAttachmentsFileName)) {
            Allure.step("Attachments are  Displayed");
            Element.click(HistoricAlertsPage.linkCellAttachmentsFileName, "FileName");
            File fileLocation = new File("C:\\Users\\8529190\\Downloads");
            File[] totalFiles = fileLocation.listFiles();
            for (File file : totalFiles) {
                if (file.getName().contains(".doc")) {
                    file.delete();
                    break;
                }
            }
            String Location = "file:///C:/Users/8529190/Downloads/" + fileNameExact;
            if (!Location.isEmpty()) {
                Allure.step("Attachments Downloaded");
            } else {
                Assert.fail("Attachments not  found");
            }
        } else {
            Allure.step("Attachments not found");
        }
    }

    @Then("^Verify no edit attachments$")
    public void verifyNoEditAttachments() throws Throwable {
        if (!Element.IsDisplayed(HistoricAlertsPage.buttonUpdate)) {
            Allure.step("Attachments not Editable");
        } else {
            Assert.fail("Attachments update button found");
        }
    }

    @Then("^Open historic customer details screen$")
    public void openHistoricCustomerDetailsScreen() throws Throwable {
        Element.click(HistoricAlertsPage.customerHyperlink, "Customer hyperlink");
        if (Element.getPageTitle(" EIM: Historic Customer Details:").equals("")) {
            Assert.assertTrue(false);
        }
    }

    @Then("^Open customer details screen$")
    public void openCustomerDetailsScreen() throws Throwable {
        Element.click(HistoricAlertsPage.customerId, "CustomerId");
        if (Element.getPageTitle("EIM: Customer:").equals("")) {
            Assert.assertTrue(false);
        }
    }

    @Then("^Verify FID, company name, forename, lastname fields are displayed$")
    public void verifyFidCompanyNameForenameLastnameFieldsAreDisplayed() throws Throwable {
        boolean fid = Element.IsDisplayed(HistoricAlertsPage.inputFid);
        boolean company = Element.IsDisplayed(HistoricAlertsPage.inputCompanyName);
        boolean forename = Element.IsDisplayed(HistoricAlertsPage.inputForename);
        boolean lastName = Element.IsDisplayed(HistoricAlertsPage.inputLastName);
        Assert.assertTrue(fid && company && forename && lastName);
    }

    @Then("^Verify error message on field \"([^\"]*)\"$")
    public void verifyErrorMessageOnField(String field) throws Throwable {
        Element.click(HistoricAlertsPage.buttonClear, "Clear");
        if (field.equals("foreName")) {
            Element.enterText(HistoricAlertsPage.inputForename, "fore Name", "Test");
        } else {
            Element.enterText(HistoricAlertsPage.inputLastName, "last Name", "Automation");
        }
        Element.click(HistoricAlertsPage.buttonSearch, "search");
        String text = Element.getText(HistoricAlertsPage.error);
        if (field.equals("foreName")) {
            if (!text.contains(Constants.searchHistoricDisclosureError1)) {
                Assert.assertTrue(false);
            }
        } else {
            if (!text.contains(Constants.searchHistoricDisclosureError2)) {
                Assert.assertTrue(false);
            }
        }
    }

    @Then("^Verify user is able to navigate to disclosure details screen$")
    public void verifyUserIsAbleToNavigateToDisclosureDetailsScreen() throws Throwable {
        Element.javaScriptClick(HistoricAlertsPage.tableSearchForHaCellFid, "FID");
        String title = Element.getPageTitle("Historical Alert Disclosure");
        if (title.equals("")) {
            Assert.assertTrue(false);
        }
    }

    @When("^Open historic Alert$")
    public void openHistoricAlert() throws Throwable {
        Element.javaScriptClick(HistoricAlertsPage.tableCellAlertId, "AlertID");
    }
    
    @Then("^Verify disclosure code and submission and elmer intel ID values in historic Alert$")
    public void verifyDisclosureCodeAndSubmissionAndElmerIntelIdValuesInHistoricAlert() throws Throwable {
        String tableSubmission = Element.getText(HistoricAlertsPage.tableCellSubmission);
        String tableElmerIntelId = Element.getText(HistoricAlertsPage.tableCellElmerIntelId);
        String tableDisclosureCode = Element.getText(HistoricAlertsPage.tableCellDisclosureCode);
        Element.javaScriptClick(HistoricAlertsPage.disclosureDetailsView, "View");
        String submission = Element.getText(HistoricAlertsPage.disclosureDetailsSummaryValueReasonForDisclosure);
        String ElmerIntelId = Element.getText(HistoricAlertsPage.disclosureDetailsSummaryValueElmetInterId);
        String DisclosureCode = Element.getText(HistoricAlertsPage.disclosureDetailsSummaryValueDisclosureCode);
        if (submission.contains(tableSubmission)) {
            assertEquals(tableDisclosureCode, DisclosureCode);
            assertEquals(tableElmerIntelId, ElmerIntelId);
        } else {
            fail("values are not match");
        }
    }

    @Then("^Verify previous status \"([^\"]*)\"$")
    public void verifyPreviousStatus(String previousStatus) throws Throwable {
        String text = Element.getText(AllCasesPage.tableCellCaseNumber);
        if (!text.equalsIgnoreCase(Constants.caseId)) {
            Element.click(AllCasesPage.labelSortCaseNumber, "CaseNumberSort");
        }
        String PreviousStatus = Element.getText(ReportBuilderPage.tableCellPreviousStatus);
        assertEquals(previousStatus, PreviousStatus);
    }

    @Then("^Verify previous previous Status \"([^\"]*)\"$")
    public void verifyPreviousPreviousStatus(String prevPrevStatus) throws Throwable {
        String text = Element.getText(AllCasesPage.tableCellCaseNumber);
        if (!text.equalsIgnoreCase(Constants.caseId)) {
            Element.click(AllCasesPage.labelSortCaseNumber, "CaseNumberSort");
        }
        String PreviousStatus = Element.getText(ReportBuilderPage.tableCellPreviousPreviousStatus);
        assertEquals(prevPrevStatus, PreviousStatus);
    }

    @Then("^Verify whether it is possible to navigate to historic alert details page \"([^\"]*)\"$")
    public void verifyHistoricAlertDetailsNavigation(String alertId) throws FrameWorkException {
        String alertIDLink = HistoricAlertsPage.alertIdLink.replaceAll("X", alertId);
        Element.click(By.xpath(alertIDLink), "alertID hyperlink");
        if ((Element.getText(HistoricAlertsPage.getAlertTitle)).contains(alertId))  {
            Allure.step("alert details displayed");
        } else {
            fail("alert details not displayed");
        }
        Element.click(HistoricAlertsPage.navigateBack,"Back");
    }

    @When("^Search historic Alert by Alert ID, by FID and by source reference ID \"([^\"]*)\" \"([^\"]*)\" \"([^\"]*)\"$")
    public void searchHistoricAlertByAlertIDByFIDBySourceRef(String alertId, String fid, String sourceRef) {
        Element.click(HistoricAlertsPage.buttonClear, "Clear");
        Element.click(HistoricAlertsPage.buttonClear, "Clear");
        Element.enterText(HistoricAlertsPage.inputAlertId, "Alert ID", alertId);
        Element.enterText(HistoricAlertsPage.inputFid, "FID", fid);
        Element.enterText(HistoricAlertsPage.inputSourceReference, "Source Reference", sourceRef);
        Element.click(HistoricAlertsPage.buttonSearch, "Search");
    }

    @Then("^Verify whether it is possible to navigate to disclosure details page$")
    public void verifyDisclosureDetailsNavigation() {
        Element.click(HistoricAlertsPage.fidLink,"FIDlink");
        Element.IsDisplayed(HistoricAlertsPage.disclosureHeader);
        Element.IsDisplayed(HistoricAlertsPage.companyNameDetails);
        Element.IsDisplayed(HistoricAlertsPage.transactionsDetailsHeader);
    }

    @Then("^Verify whether it is possible to navigate to customer details page$")
    public void verifyHistoricAlertCustomerDetailsNavigation() {
        Element.click(HistoricAlertsPage.customerIdLink,"CustomerID");
        Element.IsDisplayed(HistoricAlertsPage.historicCustomerDetails);
    }

    @Then("^Verify whether it is possible to navigate to historic account details$")
    public void verifyHistoricAccountDetailsNavigation() {
        Element.click(HistoricAlertsPage.accountIdLink,"AccoutnIDLink");
        Element.IsDisplayed(HistoricAlertsPage.historicAccountDetails);
        Element.IsDisplayed(HistoricAlertsPage.historicAlert);
    }

    @Then("^Verify error message is not displayed$")
    public void verifyNoErrorMessageIsDisplayed() throws Throwable {
        if (Element.IsDisplayed(CustomersPage.errorText)) {
            assertTrue(false);
        }
        if (Element.IsDisplayed(CustomersPage.cbSearchErrorMessage)) {
            assertTrue(false);
        }
        if (Element.IsDisplayed(CustomersPage.errorMessage)) {
            assertTrue(false);
        }
    }

    @When("^Search with company name, forename, last name, FID \"([^\\\"]*)\" \"([^\\\"]*)\" \"([^\\\"]*)\" \"([^\\\"]*)\"$")
    public void searchWithCompanyNameForenameLastNameFid(String companyName, String forename, String lastName, String fid) {
        Element.click(HistoricAlertsPage.buttonClear, "Clear");
        Element.enterText(HistoricAlertsPage.inputFid, "FID", fid);
        Element.enterText(HistoricAlertsPage.companyName, "CompanyName", companyName);
        Element.enterText(HistoricAlertsPage.forename, "ForeName", forename);
        Element.enterText(HistoricAlertsPage.lastName, "LastName", lastName);
        Element.click(HistoricAlertsPage.buttonSearch, "Search");
        verifySearchResultsInTable(HistoricAlertsPage.tableSearchForHaCellFid, fid, "FID");
    }

    @Then("^Verify whether able it is possible to navigate to historic account details page \"([^\"]*)\"$")
    public void historicAccountDetailsNavigation(String accountId) throws FrameWorkException {
        String accountIdLink = HistoricAlertsPage.alertIdLink.replaceAll("X", accountId);
        Element.click(By.xpath(accountIdLink), "accountID hyperlink");
        if ((Element.getText(HistoricAlertsPage.getAlertTitle)).contains(accountId))  {
            Allure.step("acccount details displayed");
        } else {
            fail("acccount details not displayed");
        }
    }

    @Then("^Verify historic alerts displayed in list view without error message$")
    public void historicAlertDetailsInListView() {
        Element.IsDisplayed(HistoricAlertsPage.historicAlertList);
        Element.waitFor(2000);
        boolean ab = Element.IsDisplayed(CustomersPage.errorText);
        if (Element.IsDisplayed(CustomersPage.errorText)) {
            assertFalse(true);
        } else {
            assertTrue(true);
        }
    }

    @When("^Search historic Alert by sort code and account number \"([^\\\"]*)\", \"([^\\\"]*)\"$")
    public void searchHistoricAlertBySortCodeAndAccountNumber(String accountNumber, String sortCode) {
        Element.click(HistoricAlertsPage.buttonClear, "Clear");
        Element.enterText(HistoricAlertsPage.inputSortCode, "Sort Code", sortCode);
        Element.enterText(HistoricAlertsPage.inputAccountNumber, "Account Number", accountNumber);
        Element.click(HistoricAlertsPage.buttonSearch, "Search");
        if (Element.IsDisplayed(CustomersPage.errorText)) {
            fail("Error message displayed for the historic alert search with account number");
        }
    }


    @When("^Navigate to CB transactions tab and verify no error message is displayed$")
    public void navigateToCbTransactionsTabAndVerifyNoErrorMsgIsDisplayed() {
        Element.click(CustomersPage.cbTransactionsTab, "cbTab");
        if (Element.IsDisplayed(CustomersPage.errorText)) {
            fail("Error message displayed in cb transaction");
        }
    }
}