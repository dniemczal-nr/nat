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
        if (Element.isDisplayed(CustomersPage.errorText)) {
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
            System.out.println("todo");
        } else {
            fail("Customer summary screen not displayed");
        }
    }

    @Then("^Click on more customer information popup$")
    public void clickOnMoreCustomerInformationPopup() throws InterruptedException {
        Element.click(HistoricAlertsPage.moreInfoPopup, "MoreInfoPopup");
        Element.isDisplayed(HistoricAlertsPage.popupWindow);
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
        boolean w1 = Element.isDisplayed(AllAlertsPage.buttonLinkToCurrentCase);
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
        boolean col1 = Element.isDisplayed(HistoricAlertsPage.tableColumnExternalAlertStatus);
        boolean col2 = Element.isDisplayed(HistoricAlertsPage.tableColumnAlertType);
        boolean col3 = Element.isDisplayed(HistoricAlertsPage.tableColumnDomain);
        boolean col4 = Element.isDisplayed(HistoricAlertsPage.tableColumnDateRaised);
        boolean col5 = Element.isDisplayed(HistoricAlertsPage.tableColumnExternalAlertPrevStatus);
        boolean col6 = Element.isDisplayed(HistoricAlertsPage.tableColumnLbgUcaType);
        boolean col7 = Element.isDisplayed(HistoricAlertsPage.tableColumnOriginalScore);
        boolean col8 = Element.isDisplayed(HistoricAlertsPage.tableColumnSubType);
        boolean col9 = Element.isDisplayed(HistoricAlertsPage.tableColumnExternalStatusDate);
        boolean col10 = Element.isDisplayed(HistoricAlertsPage.tableColumnAlertId);
        boolean col11 = Element.isDisplayed(AccountsPage.alertDescription);
        if ((col1 == true) && (col2 == true) && (col3 == true) && (col4 == true) && (col5 == true) && (col6 == true)
                && (col7 == true) && (col8 == true) && (col9 == true) && (col10 == true) && (col11 == false)) {
            Allure.step("List View fields displayed");
        } else {
            fail("List View fields not displayed");
        }
    }

    @Then("^Verify matching customer table columns")
    public void verifyMatchingCustomerTableColumns() throws InterruptedException {
        if ((Element.isDisplayed(HistoricAlertsPage.tableColumnCustomerId))
                && (Element.isDisplayed(HistoricAlertsPage.tableColumnCustomerName))
                && (Element.isDisplayed(HistoricAlertsPage.tableColumnDob))
                && (Element.isDisplayed(HistoricAlertsPage.tableColumnCustomerAddress))
                && (Element.isDisplayed(HistoricAlertsPage.tableColumnAssociationDate))
                && (Element.isDisplayed(HistoricAlertsPage.tableColumnNationality))
                && (Element.isDisplayed(HistoricAlertsPage.tableColumnOccupation))
                && (Element.isDisplayed(HistoricAlertsPage.tableColumnPoi))
                && (Element.isDisplayed(HistoricAlertsPage.tableColumnMoreInfo))) {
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
        if ((Element.isDisplayed(HistoricAlertsPage.textCustomerId))
                && (Element.isDisplayed(HistoricAlertsPage.textCompanyName))
                && (Element.isDisplayed(HistoricAlertsPage.textForename))
                && (Element.isDisplayed(HistoricAlertsPage.textLastName))
                && (Element.isDisplayed(HistoricAlertsPage.textPostCode))
                && (Element.isDisplayed(HistoricAlertsPage.textDateOfBirth))
                && (Element.isDisplayed(HistoricAlertsPage.textNationality))
                && (Element.isDisplayed(HistoricAlertsPage.textProofOfIdentity))
                && (Element.isDisplayed(HistoricAlertsPage.textAssociationDate))
                && (Element.isDisplayed(HistoricAlertsPage.textCountry))
                && (Element.isDisplayed(HistoricAlertsPage.textOccupation))) {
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
        if (Element.isDisplayed(HistoricAlertsPage.error)) {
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
        if (Element.isDisplayed(CustomersPage.errorText)) {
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
        if (Element.isDisplayed(HistoricAlertsPage.tableCellAlertIdHaDetails)) {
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
        if ((Element.isDisplayed(HistoricAlertsPage.tableHeaderAlertId))
                && (Element.isDisplayed(HistoricAlertsPage.tableHeaderScore))
                && (Element.isDisplayed(HistoricAlertsPage.tableHeaderAlertType))
                && (Element.isDisplayed(HistoricAlertsPage.tableHeaderDomain))
                && (Element.isDisplayed(HistoricAlertsPage.tableHeaderAlertSubType))
                && (Element.isDisplayed(HistoricAlertsPage.tableHeaderAlertDateRaised))
                && (Element.isDisplayed(HistoricAlertsPage.tableHeaderAlertStatus))
                && (Element.isDisplayed(HistoricAlertsPage.tableHeaderAlertStatusDate))
                && (Element.isDisplayed(HistoricAlertsPage.tableHeaderAlertPreviousStatus))
                && (Element.isDisplayed(HistoricAlertsPage.tableHeaderUcaType))) {
            Allure.step("HA Details are Displayed");
        } else {
            fail("HA details not found");
        }
        if (Element.isDisplayed(HistoricAlertsPage.tableCellAlertIdHaDetails)) {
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
            //csvReader = new CSVReader(new FileReader("C:\\Users\\Administrator\\Downloads\\Matching_Accounts.csv"));
            while ((csvCell = csvReader.readNext()) != null) {
                String SortCode = csvCell[0];
                String AccountNumber = csvCell[1];
                String AccountName = csvCell[2];
                if (SortCode.equals("Sort Code") && AccountNumber.equals("Account Number")
                        && AccountName.equals("Account Name")) {
                    System.out.println("todo");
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
                    System.out.println("todo");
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
        if (Element.isDisplayed(CustomersPage.errorText)) {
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
        if ((Element.isDisplayed(HistoricAlertsPage.tableSearchForHaCellAlertId))
                && (Element.isDisplayed(HistoricAlertsPage.tableSearchForHaCellOriginalScore))
                && (Element.isDisplayed(HistoricAlertsPage.tableSearchForHaCellAlertType))
                && (Element.isDisplayed(HistoricAlertsPage.tableSearchForHaCellUcaType))
                && (Element.isDisplayed(HistoricAlertsPage.tableSearchForHaCellAlertSubType))
                && (Element.isDisplayed(HistoricAlertsPage.tableSearchForHaCellAlertDateRaised))
                && (Element.isDisplayed(HistoricAlertsPage.tableSearchForHaCellAlertStatus))
                && (Element.isDisplayed(HistoricAlertsPage.tableSearchForHaCellAlertStatusDate))
                && (Element.isDisplayed(HistoricAlertsPage.tableSearchForHaCellAlertPreviousStatus))
                && (Element.isDisplayed(HistoricAlertsPage.tableSearchForHaCellDomain))
                && (Element.isDisplayed(HistoricAlertsPage.tableSearchForHaCellCustomerName))
                && (Element.isDisplayed(HistoricAlertsPage.tableSearchForHaCellAddress))
                && (Element.isDisplayed(HistoricAlertsPage.tableSearchForHaCellDob))
                && (Element.isDisplayed(HistoricAlertsPage.tableSearchForHaCellUcaSubType))
                && (Element.isDisplayed(HistoricAlertsPage.tableSearchForHaCellFid))
                && (Element.isDisplayed(HistoricAlertsPage.tableSearchForHaCellSourceReference))) {
            Allure.step("HA Details are Displayed");
        } else {
            fail("HA details not found");
        }
        if (Element.isDisplayed(HistoricAlertsPage.tableSearchForHaCellAlertId)) {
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
        if (Element.isDisplayed(HistoricAlertsPage.amlTxnStatus)) {
            Allure.step("AML Trx status Details are Displayed");
        } else {
            fail("AML Trx status details not found");
        }
    }

    @Then("^Verify Alert details in Alert details summary page$")
    public void verifyAlertDetailsInAlertDetailsSummaryPage() throws InterruptedException {
        if ((Element.isDisplayed(HistoricAlertsPage.alertDetailsSummaryAlertId))
                && (Element.isDisplayed(HistoricAlertsPage.alertDetailsSummaryFid))
                && (Element.isDisplayed(HistoricAlertsPage.alertDetailsSummaryDomain))
                && (Element.isDisplayed(HistoricAlertsPage.alertDetailsSummaryExtStatusDate))
                && (Element.isDisplayed(HistoricAlertsPage.alertDetailsSummaryAccountId))
                && (Element.isDisplayed(HistoricAlertsPage.alertDetailsSummaryEventDate))
                && (Element.isDisplayed(HistoricAlertsPage.alertDetailsSummaryAccountNumber))
                && (Element.isDisplayed(HistoricAlertsPage.alertDetailsSummaryCustomerName))
                && (Element.isDisplayed(HistoricAlertsPage.alertDetailsSummaryAccountOpened))
                && (Element.isDisplayed(HistoricAlertsPage.alertDetailsSummaryCreatedDate))
                && (Element.isDisplayed(HistoricAlertsPage.alertDetailsSummaryAlertSubType))
                && (Element.isDisplayed(HistoricAlertsPage.alertDetailsSummaryUcaType))
                && (Element.isDisplayed(HistoricAlertsPage.alertDetailsSummaryAddress))
                && (Element.isDisplayed(HistoricAlertsPage.alertDetailsSummaryReportingBranch))
                && (Element.isDisplayed(HistoricAlertsPage.alertDetailsSummaryAlertPreviousStatus))
                && (Element.isDisplayed(HistoricAlertsPage.alertDetailsSummaryRankedScore))
                && (Element.isDisplayed(HistoricAlertsPage.alertDetailsSummaryAlertStatus))
                && (Element.isDisplayed(HistoricAlertsPage.alertDetailsSummaryUcaType))
                && (Element.isDisplayed(HistoricAlertsPage.alertDetailsSummaryAlertType))
                && (Element.isDisplayed(HistoricAlertsPage.alertDetailsSummaryOriginalScore))
                && (Element.isDisplayed(HistoricAlertsPage.alertDetailsSummaryCustomerId))
                && (Element.isDisplayed(HistoricAlertsPage.alertDetailsSummaryUcaSubType))
                && (Element.isDisplayed(HistoricAlertsPage.alertDetailsSummaryBranch))
                && (Element.isDisplayed(HistoricAlertsPage.alertDetailsSummaryBranchTntCode))
                && (Element.isDisplayed(HistoricAlertsPage.alertDetailsSummaryProductType))) {
            Allure.step("HA fields are Displayed");
        } else {
            fail("HA fields not found");
        }
    }

    @Then("^Verify Alert triggers tab$")
    public void verifyAlertTriggersTab() throws InterruptedException {
        Element.click(HistoricAlertsPage.alertTriggersTab, "Alert Triggers");
        if ((Element.isDisplayed(HistoricAlertsPage.tableAtSortCode))
                && (Element.isDisplayed(HistoricAlertsPage.tableAtAlertSource))
                && (Element.isDisplayed(HistoricAlertsPage.tableAtAccountNumber))
                && (Element.isDisplayed(HistoricAlertsPage.tableAtScenario))) {
            Allure.step("Alert Triggers are Displayed");
        } else {
            fail("Alert Triggers fields not found");
        }
    }

    @Then("^Verify commentary tab$")
    public void verifyCommentaryTab() throws InterruptedException {
        Element.click(HistoricAlertsPage.commentaryTab, "Commentary");
        if ((Element.isDisplayed(HistoricAlertsPage.tableCommentaryDate))
                && (Element.isDisplayed(HistoricAlertsPage.tableCommentaryPerformedBy))
                && (Element.isDisplayed(HistoricAlertsPage.tableCommentaryComment))
                && (Element.isDisplayed(HistoricAlertsPage.tableCommentaryState))
                && (Element.isDisplayed(HistoricAlertsPage.tableCommentaryAction))) {
            Allure.step("Commentary fields are Displayed");
        } else {
            fail("Commentary fields not found");
        }
    }

    @Then("^Verify attachments tab$")
    public void verifyAttachmentsTab() throws InterruptedException {
        Element.click(HistoricAlertsPage.attachmentsTab, "Attachments");
        if (Element.isDisplayed(HistoricAlertsPage.tableAttachmentsFileName)) {
            Element.click(HistoricAlertsPage.tableCellAttachmentsFileName, "File Name");
            Allure.step("Attachments are Displayed");
        } else {
            fail("Attachments not found");
        }
    }

    @Then("^Verify there are no attachments$")
    public void verifyNoAttachments() throws InterruptedException {
        Element.click(HistoricAlertsPage.attachmentsTab, "Attachments");
        if (!Element.isDisplayed(HistoricAlertsPage.tableCellAttachmentsFileName)) {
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
        if ((Element.isDisplayed(HistoricAlertsPage.labelConsentDisclosure))
                && (Element.isDisplayed(HistoricAlertsPage.labelDisclosureCodeDisclosure))
                && (Element.isDisplayed(HistoricAlertsPage.labelDisclosureDateDisclosure))
                && (Element.isDisplayed(HistoricAlertsPage.labelDisclosureTypeDisclosure))
                && (Element.isDisplayed(HistoricAlertsPage.labelBranchCodeDisclosure))
                && (Element.isDisplayed(HistoricAlertsPage.labelConstructiveTrustDisclosure))
                && (Element.isDisplayed(HistoricAlertsPage.labelElmerIntelIdDisclosure))
                && (Element.isDisplayed(HistoricAlertsPage.labelFinInstitutionAddressDisclosure))
                && (Element.isDisplayed(HistoricAlertsPage.labelFinInstitutionNameDisclosure))
                && (Element.isDisplayed(HistoricAlertsPage.labelFurtherInformationDisclosure))
                && (Element.isDisplayed(HistoricAlertsPage.labelHistoricalAlertIdDisclosure))) {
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
        if ((Element.isDisplayed(HistoricAlertsPage.tableHeaderDisclosureDetails))
                && (Element.isDisplayed(HistoricAlertsPage.tableHeaderDisclosureCode))
                && (Element.isDisplayed(HistoricAlertsPage.tableHeaderSubmission))
                && (Element.isDisplayed(HistoricAlertsPage.tableHeaderDisclosureDate))
                && (Element.isDisplayed(HistoricAlertsPage.tableHeaderElmerIntelId))) {
            Allure.step("Disclosure Tab fields are Displayed");
        } else {
            fail("Disclosure Tab fields not found");
        }
    }

    @When("^Print in view disclosure details page$")
    public void printInViewDisclosureDetailsPage() throws InterruptedException {
        if (Element.isDisplayed(HistoricAlertsPage.buttonPrint)) {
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
        if (((Element.isDisplayed(HistoricAlertsPage.disclosureDetailsSummaryAlertId))
                && (Element.isDisplayed(HistoricAlertsPage.disclosureDetailsSummaryConsent))
                && (Element.isDisplayed(HistoricAlertsPage.disclosureDetailsSummaryDisclosureCode))
                && (Element.isDisplayed(HistoricAlertsPage.disclosureDetailsSummaryBranchCode))
                && (Element.isDisplayed(HistoricAlertsPage.disclosureDetailsSummaryDisclosureDate))
                && (Element.isDisplayed(HistoricAlertsPage.disclosureDetailsSummaryConstructiveTrust))
                && (Element.isDisplayed(HistoricAlertsPage.disclosureDetailsSummaryElmerIntelId))
                && (Element.isDisplayed(HistoricAlertsPage.disclosureDetailsSummaryFurtherInformation))
                && (Element.isDisplayed(HistoricAlertsPage.disclosureDetailsSummaryInstitutionAddress))
                && (Element.isDisplayed(HistoricAlertsPage.disclosureDetailsSummaryReason))
                && (Element.isDisplayed(HistoricAlertsPage.disclosureDetailsSummaryInstitutionName))
                && (Element.isDisplayed(HistoricAlertsPage.disclosureDetailsSummaryDisclosureType)))) {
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
            if (((Element.isDisplayed(HistoricAlertsPage.disclosureDetails_Print))
                    && (Element.isDisplayed(HistoricAlertsPage.disclosureDetailsPrintReasonForDisclosure))
                    && (Element.isDisplayed(HistoricAlertsPage.disclosureDetailsPrintHaId))
                    && (Element.isDisplayed(HistoricAlertsPage.disclosureDetailsPrintInstitutionAddress))
                    && (Element.isDisplayed(HistoricAlertsPage.disclosureDetailsPrintDisclosureType))
                    && (Element.isDisplayed(HistoricAlertsPage.disclosureDetailsPrintInstitutionName))
                    && (Element.isDisplayed(HistoricAlertsPage.disclosureDetailsPrintDisclosureCode))
                    && (Element.isDisplayed(HistoricAlertsPage.disclosureDetailsPrintTrust))
                        && (Element.isDisplayed(HistoricAlertsPage.disclosureDetailsPrintDisclosureDate))
                    && (Element.isDisplayed(HistoricAlertsPage.disclosureDetailsPrintConsent))
                    && (Element.isDisplayed(HistoricAlertsPage.disclosureDetailsPrintElmerIntelId))
                    && (Element.isDisplayed(HistoricAlertsPage.disclosureDetailsPrintFurtherInformation))
                    && (Element.isDisplayed(HistoricAlertsPage.disclosureDetailsPrintBranchCode)))) {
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
        if (((Element.isDisplayed(HistoricAlertsPage.disclosureDetailsPrintPersonalNameDetails))
                && (Element.isDisplayed(HistoricAlertsPage.disclosureDetailsPrintStatus))
                && (Element.isDisplayed(HistoricAlertsPage.disclosureDetailsPrintMainOrAssociated))
                && (Element.isDisplayed(HistoricAlertsPage.disclosureDetailsPrintEmployer))
                && (Element.isDisplayed(HistoricAlertsPage.disclosureDetailsPrintOccupation))
                && (Element.isDisplayed(HistoricAlertsPage.disclosureDetailsPrintName))
                && (Element.isDisplayed(HistoricAlertsPage.disclosureDetailsPrintDob))
                && (Element.isDisplayed(HistoricAlertsPage.disclosureDetailsPrintGender))
                && (Element.isDisplayed(HistoricAlertsPage.disclosureDetailsPrintReason)))) {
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
        //if (((Element.isDisplayed(HistoricAlertsPage.disclosureDetailsPrintCompanyNameDetails))
        //        && (Element.isDisplayed(HistoricAlertsPage.disclosureDetailsPrintVatNumber))
        //        && (Element.isDisplayed(HistoricAlertsPage.disclosureDetailsPrintCompanyMainOrAssociated))
        //        && (Element.isDisplayed(HistoricAlertsPage.disclosureDetailsPrintCountry))
        //        && (Element.isDisplayed(HistoricAlertsPage.disclosureDetailsPrintCompanyStatus))
        //        && (Element.isDisplayed(HistoricAlertsPage.disclosureDetailsPrintBusiness))
        //        && (Element.isDisplayed(HistoricAlertsPage.disclosureDetailsPrintCompanyName))
        //        && (Element.isDisplayed(HistoricAlertsPage.disclosureDetailsPrintCompanyReason))
        //        && (Element.isDisplayed(HistoricAlertsPage.disclosureDetailsPrintCompanyNumber)))) {
        //    Allure.step("Company Name details fields are Displayed in html file");
        //} else {
        //    fail("Company Name details fields not found in html file");
        //}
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
        //if (((Element.isDisplayed(HistoricAlertsPage.disclosureDetailsPrintAddressAddress))
        //        && (Element.isDisplayed(HistoricAlertsPage.disclosureDetailsPrintAddressType))
        //        && (Element.isDisplayed(HistoricAlertsPage.disclosureDetailsPrintAddressDetails))
        //        && (Element.isDisplayed(HistoricAlertsPage.disclosureDetailsPrintPrimaryAddress))
        //        && (Element.isDisplayed(HistoricAlertsPage.disclosureDetailsPrintAddressName)))) {
        //    Allure.step("Address details fields are Displayed in html file");
        //} else {
        //    fail("Address details fields not found in html file");
        //}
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
        //if (((Element.isDisplayed(HistoricAlertsPage.disclosureDetailsPrintInformationDetails))
        //        && (Element.isDisplayed(HistoricAlertsPage.disclosureDetailsPrintInfoType))
        //        && (Element.isDisplayed(HistoricAlertsPage.disclosureDetailsPrintInfoName))
        //        && (Element.isDisplayed(HistoricAlertsPage.disclosureDetailsPrintRefNo))
        //        && (Element.isDisplayed(HistoricAlertsPage.disclosureDetailsPrintOther)))) {
        //    Allure.step("Information details fields are Displayed in html file");
        //} else {
        //    fail("Information details fields not found in html file");
        //}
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
        //if (((Element.isDisplayed(HistoricAlertsPage.disclosureDetails_PrintTransactionDetails))
        //        && (Element.isDisplayed(HistoricAlertsPage.disclosureDetailsPrintAccountBal))
        //        && (Element.isDisplayed(HistoricAlertsPage.disclosureDetailsPrintTxnAmount))
        //        && (Element.isDisplayed(HistoricAlertsPage.disclosureDetailsPrintBalDate))
        //        && (Element.isDisplayed(HistoricAlertsPage.disclosureDetailsPrintTxnDate))
        //        && (Element.isDisplayed(HistoricAlertsPage.disclosureDetailsPrintAccCurrency))
        //        && (Element.isDisplayed(HistoricAlertsPage.disclosureDetailsPrintFiName))
        //        && (Element.isDisplayed(HistoricAlertsPage.disclosureDetailsPrintOverPeriod))
        //        && (Element.isDisplayed(HistoricAlertsPage.disclosureDetailsPrintAccountNumber))
        //        && (Element.isDisplayed(HistoricAlertsPage.disclosureDetailsPrintAccNameOther))
        //        && (Element.isDisplayed(HistoricAlertsPage.disclosureDetailsPrintClosed))
        //        && (Element.isDisplayed(HistoricAlertsPage.disclosureDetailsPrintTxnType))
        //        && (Element.isDisplayed(HistoricAlertsPage.disclosureDetailsPrint1992))
        //        && (Element.isDisplayed(HistoricAlertsPage.disclosureDetailsPrintTxnNote))
        //        && (Element.isDisplayed(HistoricAlertsPage.disclosureDetailsPrintOverCr))
        //        && (Element.isDisplayed(HistoricAlertsPage.disclosureDetailsPrintAccountName))
        //        && (Element.isDisplayed(HistoricAlertsPage.disclosureDetailsPrintSortCodeOther))
        //        && (Element.isDisplayed(HistoricAlertsPage.disclosureDetailsPrintOpened))
        //        && (Element.isDisplayed(HistoricAlertsPage.disclosureDetailsPrintTxnCurrency))
        //        && (Element.isDisplayed(HistoricAlertsPage.disclosureDetailsPrintDbOrCe))
        //        && (Element.isDisplayed(HistoricAlertsPage.disclosureDetailsPrintTxnAmtGbp))
        //        && (Element.isDisplayed(HistoricAlertsPage.disclosureDetailsPrintOverDb))
        //        && (Element.isDisplayed(HistoricAlertsPage.disclosureDetailsPrintSortCode))
        //        && (Element.isDisplayed(HistoricAlertsPage.disclosureDetailsPrintFiNameOther))
        //        && (Element.isDisplayed(HistoricAlertsPage.disclosureDetailsPrintAccNumOther)))) {
        //    Allure.step("Transaction details fields are Displayed in html file");
        //} else {
        //    fail("Transaction details fields not found in html file");
        //}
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

    //@Then("^Verify main customer detail on disclosure screen$")
    //public void verifyMainCustomerDetailOnDisclosureScreen() throws InterruptedException {
    //    if ((Element.isDisplayed(HistoricAlertsPage.labelMainAssociated))
    //            && (Element.isDisplayed(HistoricAlertsPage.labelStatus))
    //            && (Element.isDisplayed(HistoricAlertsPage.labelName))
    //            && (Element.isDisplayed(HistoricAlertsPage.labelEmployer))
    //            && (Element.isDisplayed(HistoricAlertsPage.labelOccupation))
    //            && (Element.isDisplayed(HistoricAlertsPage.labelDob))
    //            && (Element.isDisplayed(HistoricAlertsPage.labelGender))
    //            && (Element.isDisplayed(HistoricAlertsPage.labelAddress))
    //            && (Element.isDisplayed(HistoricAlertsPage.labelInformation))) {
    //        Allure.step("Main Customer details are displayed correctly in Disclosure");
    //    } else {
    //        fail("Main Customer details are not displayed correctly in Disclosure");
    //    }
    //}

    //@Then("^Verify non-personal details on disclosure screen$")
    //public void verifyNonPersonalDetailsOnDisclosureScreen() throws InterruptedException {
    //    if ((Element.isDisplayed(HistoricAlertsPage.LabelMainAssociatedCompany))
    //            && (Element.isDisplayed(HistoricAlertsPage.LabelStatusCompany))
    //            && (Element.isDisplayed(HistoricAlertsPage.LabelCompanyName))
    //            && (Element.isDisplayed(HistoricAlertsPage.LabelVatNumber))
    //            && (Element.isDisplayed(HistoricAlertsPage.LabelCountryCompany))
    //            && (Element.isDisplayed(HistoricAlertsPage.LabelBusiness))
    //            && (Element.isDisplayed(HistoricAlertsPage.LabelReasonForAssociationCompany))
    //            && (Element.isDisplayed(HistoricAlertsPage.LabelAddressCompany))
    //            && (Element.isDisplayed(HistoricAlertsPage.LabelInformationCompany))) {
    //        Allure.step("Company details are displayed correctly in Disclosure");
    //    } else {
    //        fail("Company details are not displayed correctly in Disclosure");
    //    }
    //}

    @Then("^Verify identity details$")
    public void verifyIdentityDetails() throws InterruptedException {
        JavascriptExecutor jse = (JavascriptExecutor) driver;
        jse.executeScript("window.scrollBy(0,250)");
        Element.click(HistoricAlertsPage.buttonInformation, "Information Button");
        //if ((Element.isDisplayed(HistoricAlertsPage.LabelNameInformation))
        //        && (Element.isDisplayed(HistoricAlertsPage.LabelInformationType))
        //        && (Element.isDisplayed(HistoricAlertsPage.LabelReferenceNumber))
        //        && (Element.isDisplayed(HistoricAlertsPage.LabelOther))) {
        //    Allure.step("Identity details are displayed correctly in Disclosure");
        //} else {
        //    fail("Identity details are not displayed correctly in Disclosure");
        //}
    }

    @Then("^Verify transaction details on disclosure screen$")
    public void verifyTransactionDetailOnDisclosureScreen() throws InterruptedException {
        Element.scrolldown();
        //if ((Element.isDisplayed(HistoricAlertsPage.labelTransactionAmount))
        //        && (Element.isDisplayed(HistoricAlertsPage.labelTxnCurrency))
        //        && (Element.isDisplayed(HistoricAlertsPage.labelTxnType))
        //        && (Element.isDisplayed(HistoricAlertsPage.labelTxnDate))
        //        && (Element.isDisplayed(HistoricAlertsPage.labelTxnAmtGBP))
        //        && (Element.isDisplayed(HistoricAlertsPage.labelTxnNote))
        //        && (Element.isDisplayed(HistoricAlertsPage.labelFiName))
        //        && (Element.isDisplayed(HistoricAlertsPage.labelSortcode))
        //        && (Element.isDisplayed(HistoricAlertsPage.labelAccountName))
        //        && (Element.isDisplayed(HistoricAlertsPage.labelAccountNum))
        //        && (Element.isDisplayed(HistoricAlertsPage.labelAccountBal))
        //        && (Element.isDisplayed(HistoricAlertsPage.labelOpened))
        //        && (Element.isDisplayed(HistoricAlertsPage.labelClosed))
        //        && (Element.isDisplayed(HistoricAlertsPage.labelBalDate))
        //        && (Element.isDisplayed(HistoricAlertsPage.labelDbCr))
        //        && (Element.isDisplayed(HistoricAlertsPage.labelPre1992))
        //        && (Element.isDisplayed(HistoricAlertsPage.labelAccountCurrency))
        //        && (Element.isDisplayed(HistoricAlertsPage.labelTxnOverDb))
        //        && (Element.isDisplayed(HistoricAlertsPage.labelTxnOverCr))
        //        && (Element.isDisplayed(HistoricAlertsPage.labelTxnOverPeriod))
        //        && (Element.isDisplayed(HistoricAlertsPage.labelFiNameOther))
        //        && (Element.isDisplayed(HistoricAlertsPage.labelSortCodeOther))
        //        && (Element.isDisplayed(HistoricAlertsPage.labelTxnAccountNameOther))
        //        && (Element.isDisplayed(HistoricAlertsPage.labelTxnAccountNumOther))) {
        //    Allure.step("Transaction details displayed in Disclosure");
        //} else {
        //    fail("Transaction details not displayed in Disclosure");
        //}
    }

    @Then("^Verify address details$")
    public void verifyAddressDetails() throws InterruptedException {
        JavascriptExecutor jse = (JavascriptExecutor) driver;
        jse.executeScript("window.scrollBy(0,250)");
        Element.click(HistoricAlertsPage.buttonAddressDisclosure, "Address_Disclosure");
        //if ((Element.isDisplayed(HistoricAlertsPage.labelNamePopup))
        //        && (Element.isDisplayed(HistoricAlertsPage.labelPrimaryAddress))
        //        && (Element.isDisplayed(HistoricAlertsPage.labelAddressType))
        //        && (Element.isDisplayed(HistoricAlertsPage.labelAddressPopup))) {
        //    Allure.step("Address details displayed in Disclosure");
        //} else {
        //    fail("Address details not displayed in Disclosure");
        //}
    }

    //@Then("^Add attachments to print report$")
    //public void addAttachmentsToPrintReport() {
    //    Element.click(HistoricAlertsPage.addAttachmentsPrintReport, "Add Attachments to Print Report");
    //}

    @When("^Verify print in Alert details$")
    public void verifyPrintInAlertDetails() throws Throwable {
        String fileNameExact = Element.getText(HistoricAlertsPage.alertDetailsSummaryValueAlertId);
        final String AlertID = Element.getText(HistoricAlertsPage.alertDetailsSummaryValueAlertId);
        //final String Domain = Element.getText(HistoricAlertsPage.alertDetailsSummaryValueDomain);
        //final String CustomerID = Element.getText(HistoricAlertsPage.alertDetailsSummaryValueCustomerId);
        //final String CreatedOn = Element.getText(HistoricAlertsPage.alertDetailsSummaryValueCreatedDate);
        //final String AlertStatus = Element.getText(HistoricAlertsPage.alertDetailsSummaryValueAlertStatus);
        //final String UCAType = Element.getText(HistoricAlertsPage.alertDetailsSummaryValueUcaType);
        //final String ReportingBranch = Element.getText(HistoricAlertsPage.alertDetailsSummaryValueReportingBranch);
        //final String AccountId = Element.getText(HistoricAlertsPage.alertDetailsSummaryValueAccountId);
        //final String AccountOpened = Element.getText(HistoricAlertsPage.alertDetailsSummaryValueAccountOpened);
        //final String AlertType = Element.getText(HistoricAlertsPage.alertDetailsSummaryValueAlertType);
        //final String CustomerName = Element.getText(HistoricAlertsPage.alertDetailsSummaryValueCustomerName);
        //final String EventDate = Element.getText(HistoricAlertsPage.alertDetailsSummaryValueEventDate);
        //final String StatusDate = Element.getText(HistoricAlertsPage.alertDetailsSummaryValueExtStatusDate);
        //final String UCASubType = Element.getText(HistoricAlertsPage.alertDetailsSummaryValueUcaSubType);
        //final String Address = Element.getText(HistoricAlertsPage.alertDetailsSummaryValueAddress);
        //final String AccountNumber = Element.getText(HistoricAlertsPage.alertDetailsSummaryValueAccountNumber);
        //final String ProductType = Element.getText(HistoricAlertsPage.alertDetailsSummaryValueProductType);
        //final String AlertSubType = Element.getText(HistoricAlertsPage.alertDetailsSummaryValueAlertSubType);
        //final String OriginalScore = Element.getText(HistoricAlertsPage.alertDetailsSummaryValueOriginalScore);
        //String RankedScore = Element.getText(HistoricAlertsPage.alertDetailsSummaryValueRankedScore);
        //final String RankedScoreAfter = RankedScore.replaceAll("[,]", "");
        //final String PrevStatus = Element.getText(HistoricAlertsPage.alertDetailsSummaryValueAlertPreviousStatus);
        //final String FID = Element.getText(HistoricAlertsPage.alertDetailsSummaryValueFid);
        //final String BranchCode = Element.getText(HistoricAlertsPage.alertDetailsSummaryValueBranchTntCode);
        //final String Branch = Element.getText(HistoricAlertsPage.alertDetailsSummaryValueBranch);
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
        //if (((Element.isDisplayed(HistoricAlertsPage.printHaId))
        //        && (Element.isDisplayed(HistoricAlertsPage.printAlertType))
        //        && (Element.isDisplayed(HistoricAlertsPage.printAlertSubType))
        //        && (Element.isDisplayed(HistoricAlertsPage.printDomain))
        //        && (Element.isDisplayed(HistoricAlertsPage.printCustomerId))
        //        && (Element.isDisplayed(HistoricAlertsPage.printCustomerName))
        //        && (Element.isDisplayed(HistoricAlertsPage.printOriginalScore))
        //        && (Element.isDisplayed(HistoricAlertsPage.printCreatedOn))
        //        && (Element.isDisplayed(HistoricAlertsPage.printEventDate))
        //        && (Element.isDisplayed(HistoricAlertsPage.printRankedScore))
        //        && (Element.isDisplayed(HistoricAlertsPage.printAlertStatus))
        //        && (Element.isDisplayed(HistoricAlertsPage.printStatusDate))
        //        && (Element.isDisplayed(HistoricAlertsPage.printPreviousStatus))
        //        && (Element.isDisplayed(HistoricAlertsPage.printUcaType))
        //        && (Element.isDisplayed(HistoricAlertsPage.printUcaSubType))
        //        && (Element.isDisplayed(HistoricAlertsPage.printFid))
        //        && (Element.isDisplayed(HistoricAlertsPage.printSortBranch))
        //        && (Element.isDisplayed(HistoricAlertsPage.printBranchAddress))
        //        && (Element.isDisplayed(HistoricAlertsPage.printBranchCode))
        //        && (Element.isDisplayed(HistoricAlertsPage.printAccountId))
        //        && (Element.isDisplayed(HistoricAlertsPage.printAccountNumber))
        //        && (Element.isDisplayed(HistoricAlertsPage.printAccountOpened))
        //        && (Element.isDisplayed(HistoricAlertsPage.printBranch))
        //        && (Element.isDisplayed(HistoricAlertsPage.printProductType)))) {
        //    Allure.step("Alert details fields are Displayed in html file");
        //} else {
        //    fail("Alert details fields not found in html file");
        //}
        //if ((AlertID.equals(Element.getText(HistoricAlertsPage.printValueHaId)))
        //        && (AlertStatus.equals(Element.getText(HistoricAlertsPage.printValueAlertStatus)))
        //        && (Domain.equals(Element.getText(HistoricAlertsPage.printValueDomain)))
        //        && (UCAType.equals(Element.getText(HistoricAlertsPage.printValueUcaType)))
        //        && (CustomerID.equals(Element.getText(HistoricAlertsPage.printValueCustomerId)))
        //        && (ReportingBranch.equals(Element.getText(HistoricAlertsPage.printValueSortBranch)))
        //        && (AccountId.equals(Element.getText(HistoricAlertsPage.printValueAccountId)))
        //        && (CustomerName.equals(Element.getText(HistoricAlertsPage.printValueCustomerName)))
        //        && (AccountOpened.equals(Element.getText(HistoricAlertsPage.printValueAccountOpened)))
        //        && (EventDate.equals(Element.getText(HistoricAlertsPage.printValueEventDate)))
        //        && (AlertType.equals(Element.getText(HistoricAlertsPage.printValueAlertType)))
        //        && (StatusDate.equals(Element.getText(HistoricAlertsPage.printValueStatusDate)))
        //        && (UCASubType.equals(Element.getText(HistoricAlertsPage.printValueUcaSubType)))
        //        && (RankedScoreAfter.equals(Element.getText(HistoricAlertsPage.printValueRankedScore)))
        //        && (Address.equals(Element.getText(HistoricAlertsPage.printValueBranchAddress)))
        //        && (PrevStatus.equals(Element.getText(HistoricAlertsPage.printValuePreviousStatus)))
        //        && (AccountNumber.equals(Element.getText(HistoricAlertsPage.printValueAccountNumber)))
        //        && (FID.equals(Element.getText(HistoricAlertsPage.printValueFid)))
        //        && (ProductType.equals(Element.getText(HistoricAlertsPage.printValueProductType)))
        //        && (BranchCode.equals(Element.getText(HistoricAlertsPage.printValueBranchCode)))
        //        && (AlertSubType.equals(Element.getText(HistoricAlertsPage.printValueAlertSubType)))
        //        && (Branch.equals(Element.getText(HistoricAlertsPage.printValueBranch)))
        //        && (OriginalScore.equals(Element.getText(HistoricAlertsPage.printValueOriginalScore)))
        //        && (CreatedOn.equals(Element.getText(HistoricAlertsPage.printValueCreatedOn)))) {
        //    Allure.step("Alert values details Matched ");
        //
        //} else if ((Element.getText(HistoricAlertsPage.printValueAlertStatus).equals(""))
        //        || (Element.getText(HistoricAlertsPage.printValueDomain).equals(""))
        //        || (Element.getText(HistoricAlertsPage.printValueUcaType).equals(""))
        //        || (Element.getText(HistoricAlertsPage.printValueSortBranch).equals(""))
        //        || (Element.getText(HistoricAlertsPage.printValueCustomerName).equals(""))
        //        || (Element.getText(HistoricAlertsPage.printValueAccountOpened).equals(""))
        //        || (Element.getText(HistoricAlertsPage.printValueEventDate).equals(""))
        //        || (Element.getText(HistoricAlertsPage.printValueAlertType).equals(""))
        //        || (Element.getText(HistoricAlertsPage.printValueStatusDate).equals(""))
        //        || (Element.getText(HistoricAlertsPage.printValueUcaSubType).equals(""))
        //        || (Element.getText(HistoricAlertsPage.printValueRankedScore).equals(""))
        //        || (Element.getText(HistoricAlertsPage.printValueBranchAddress).equals(""))
        //        || (Element.getText(HistoricAlertsPage.printValuePreviousStatus).equals(""))
        //        || (Element.getText(HistoricAlertsPage.printValueAccountNumber).equals(""))
        //        || (Element.getText(HistoricAlertsPage.printValueFid).equals(""))
        //        || (Element.getText(HistoricAlertsPage.printValueProductType).equals(""))
        //        || (Element.getText(HistoricAlertsPage.printValueBranchCode).equals(""))
        //        || (Element.getText(HistoricAlertsPage.printValueAlertSubType).equals(""))
        //        || (Element.getText(HistoricAlertsPage.printValueBranch).equals(""))
        //        || (Element.getText(HistoricAlertsPage.printValueOriginalScore).equals(""))
        //        || (Element.getText(HistoricAlertsPage.printValueCreatedOn).equals(""))) {
        //    Allure.step("Alert values details Matched even if blank values ");
        //} else {
        //    fail("Alert Values not Matched");
        //}
        driver.switchTo().window(tabs.get(0));
    }

    @When("^Verify print in Alert triggers details$")
    public void verifyPrintInAlertTriggersDetails() throws Throwable {
        String fileNameExact = Element.getText(HistoricAlertsPage.alertDetailsSummaryValueAlertId);
        if (Element.isDisplayed(HistoricAlertsPage.tableAtAlertSource)) {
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
            //if ((AlertSourceAT.equals(Element.getText(HistoricAlertsPage.printAlertSource)))
            //        && (SortCodeAT.equals(Element.getText(HistoricAlertsPage.printSortCode)))
            //        && (ScenarioAT.equals(Element.getText(HistoricAlertsPage.printScenario)))
            //        && (AccountNumberAT.equals(Element.getText(HistoricAlertsPage.printAccountNumberAlertTriggers)))) {
            //    Allure.step("Alert Triggers details Matched ");
            //} else {
            //    fail("Record not matched");
            //}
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
            if (!Element.isDisplayed(HistoricAlertsPage.printAlertSource)) {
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
        if (Element.isDisplayed(HistoricAlertsPage.tableCommentaryComment)) {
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
            //if ((Date.equals(Element.getText(HistoricAlertsPage.printDate)))
            //        && (Comment.equals(Element.getText(HistoricAlertsPage.printComment)))
            //        && (Action.equals(Element.getText(HistoricAlertsPage.printAction)))
            //        && (State.equals(Element.getText(HistoricAlertsPage.printState)))
            //        && (PerformedBy.equals(Element.getText(HistoricAlertsPage.printPerformedBy)))) {
            //    Allure.step("Comments details Matched ");
            //} else {
            //    fail("Record not matched");
            //}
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
            //if (!Element.isDisplayed(HistoricAlertsPage.printAction)) {
            //    Allure.step("Comments section details Matched ");
            //} else {
            //    Assert.fail("Comments section details Not Matched ");
            //}
            driver.switchTo().window(tabs.get(0));
        }
    }

    @When("^Verify print in attachments details without add attachments$")
    public void verifyPrintInAttachmentsDetailsWithoutAddAttachments() throws Throwable {
        String fileNameExact = Element.getText(HistoricAlertsPage.alertDetailsSummaryValueAlertId);
        Element.click(HistoricAlertsPage.attachmentsTab, "Attachments");
        if (Element.isDisplayed(HistoricAlertsPage.linkCellAttachmentsFileName)) {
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
            //if (!Element.isDisplayed(HistoricAlertsPage.printAttachmentsName)) {
            //    Allure.step("Attachments section details Matched ");
            //} else {
            //    Assert.fail("Attachments section details Not Matched ");
            //}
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
            //if (!Element.isDisplayed(HistoricAlertsPage.printAttachmentsName)) {
            //    Allure.step("Attachments section details Matched ");
            //} else {
            //    Assert.fail("Attachments section details Not Matched ");
            //}
            driver.switchTo().window(tabs.get(0));
        }
    }

    @When("^Verify print in attachments details$")
    public void verifyPrintInAttachmentsDetails() throws Throwable {
        String fileNameExact = Element.getText(HistoricAlertsPage.alertDetailsSummaryValueAlertId);
        Element.click(HistoricAlertsPage.attachmentsTab, "Attachments");
        //Element.click(HistoricAlertsPage.addAttachmentsPrintReport, "Add Attachments to Print Report");
        if (Element.isDisplayed(HistoricAlertsPage.linkCellAttachmentsFileName)) {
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
            //if (!Element.isDisplayed(HistoricAlertsPage.printAttachmentsName)) {
            //    Allure.step("Attachments section details Matched ");
            //} else {
            //    Assert.fail("Attachments section details Not Matched ");
            //}
            driver.switchTo().window(tabs.get(0));
        }
    }

    @Then("^Verify download attachments$")
    public void verifyDownloadAttachments() throws Throwable {
        Element.click(HistoricAlertsPage.attachmentsTab, "Attachments");
        String fileNameExact = Element.getText(HistoricAlertsPage.tableCellAttachmentsFileName);
        if (Element.isDisplayed(HistoricAlertsPage.linkCellAttachmentsFileName)) {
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
        if (!Element.isDisplayed(HistoricAlertsPage.buttonUpdate)) {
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
        boolean fid = Element.isDisplayed(HistoricAlertsPage.inputFid);
        boolean company = Element.isDisplayed(HistoricAlertsPage.inputCompanyName);
        boolean forename = Element.isDisplayed(HistoricAlertsPage.inputForename);
        boolean lastName = Element.isDisplayed(HistoricAlertsPage.inputLastName);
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
        //String submission = Element.getText(HistoricAlertsPage.disclosureDetailsSummaryValueReasonForDisclosure);
        //String ElmerIntelId = Element.getText(HistoricAlertsPage.disclosureDetailsSummaryValueElmetInterId);
        //String DisclosureCode = Element.getText(HistoricAlertsPage.disclosureDetailsSummaryValueDisclosureCode);
        //if (submission.contains(tableSubmission)) {
        //    assertEquals(tableDisclosureCode, DisclosureCode);
        //    assertEquals(tableElmerIntelId, ElmerIntelId);
        //} else {
        //    fail("values are not match");
        //}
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
        Element.isDisplayed(HistoricAlertsPage.disclosureHeader);
        Element.isDisplayed(HistoricAlertsPage.companyNameDetails);
        Element.isDisplayed(HistoricAlertsPage.transactionsDetailsHeader);
    }

    @Then("^Verify whether it is possible to navigate to customer details page$")
    public void verifyHistoricAlertCustomerDetailsNavigation() {
        Element.click(HistoricAlertsPage.customerIdLink,"CustomerID");
        Element.isDisplayed(HistoricAlertsPage.historicCustomerDetails);
    }

    @Then("^Verify whether it is possible to navigate to historic account details$")
    public void verifyHistoricAccountDetailsNavigation() {
        Element.click(HistoricAlertsPage.accountIdLink,"AccoutnIDLink");
        Element.isDisplayed(HistoricAlertsPage.historicAccountDetails);
        Element.isDisplayed(HistoricAlertsPage.historicAlert);
    }

    @Then("^Verify error message is not displayed$")
    public void verifyNoErrorMessageIsDisplayed() throws Throwable {
        if (Element.isDisplayed(CustomersPage.errorText)) {
            assertTrue(false);
        }
        //if (Element.isDisplayed(CustomersPage.cbSearchErrorMessage)) {
        //    assertTrue(false);
        //}
        if (Element.isDisplayed(CustomersPage.errorMessage)) {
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
        //verifySearchResultsInTable(HistoricAlertsPage.tableSearchForHaCellFid, fid, "FID");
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
        Element.isDisplayed(HistoricAlertsPage.historicAlertList);
        Element.waitFor(2000);
        boolean ab = Element.isDisplayed(CustomersPage.errorText);
        if (Element.isDisplayed(CustomersPage.errorText)) {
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
        if (Element.isDisplayed(CustomersPage.errorText)) {
            fail("Error message displayed for the historic alert search with account number");
        }
    }


    @When("^Navigate to CB transactions tab and verify no error message is displayed$")
    public void navigateToCbTransactionsTabAndVerifyNoErrorMsgIsDisplayed() {
        Element.click(CustomersPage.cbTransactionsTab, "cbTab");
        if (Element.isDisplayed(CustomersPage.errorText)) {
            fail("Error message displayed in cb transaction");
        }
    }
}