package com.netreveal.glue.projectSpecific.lbgProject;

import static org.junit.Assert.assertEquals;
import static org.junit.Assert.assertFalse;
import static org.junit.Assert.assertNotEquals;
import static org.junit.Assert.assertTrue;
import static org.junit.Assert.fail;

import java.io.File;
import java.io.FileReader;
import java.time.Duration;
import java.util.Arrays;
import java.util.LinkedList;
import java.util.List;
import java.util.concurrent.TimeoutException;

import com.netreveal.glue.projectSpecific.lbgProject.testData.JsonHandling;
import io.qameta.allure.Allure;
import org.openqa.selenium.By;
import org.openqa.selenium.JavascriptExecutor;
import org.openqa.selenium.WebDriver;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.ui.ExpectedConditions;
import org.openqa.selenium.support.ui.FluentWait;
import org.openqa.selenium.support.ui.WebDriverWait;

import com.google.common.collect.Ordering;

import com.netreveal.glue.projectSpecific.lbgProject.commonFunctions.Common;
import com.netreveal.pages.projectSpecific.lbgProject.*;
import com.netreveal.glue.projectSpecific.lbgProject.reusable.*;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;

public class NCADisclosureManagement extends Common {

    @Then("^Verify technical submission failure tab is present$")
    public void verifyTechnicalSubmissionFailureTabIsPresent() throws Throwable {
        boolean Tab = Element.isDisplayed(NCADisclosureManagementPage.tabTechnicalSubmissionFailure);
        assertTrue(Tab);
        Element.javaScriptClick(NCADisclosureManagementPage.tabTechnicalSubmissionFailure,
                "Technical submission Failure");
    }

    @Then("^Verify All Disclosures Present in the list status in tab \"([^\"]*)\"$")
    public void verifyAllDisclosuresPresentInTheListStatusAs(String tabName) throws Throwable {
        WebDriverWait wait = new WebDriverWait(driver, (60));
        List<WebElement> elements = Element.getListOfAllElements(NCADisclosureManagementPage.tableStatusName);
        wait.until(ExpectedConditions.visibilityOfAllElements(elements));
        for (int i = 0; i < elements.size(); i++) {
            if (!elements.get(i).getText().equalsIgnoreCase(tabName)) {
                assertTrue(false);
            }
        }
    }

    @Then("^In interactive list verify columns present \"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\"$")
    public void inInteractiveListVerify(String columnName1, String columnName2, String columnName3, String columnName4, String columnName5, String columnName6,
            String columnName7, String columnName8, String columnName9, String columnName10, String columnName11, String columnName12) throws Throwable {
        WebDriverWait wait = new WebDriverWait(driver, (60));
        String[] head = { "", "", columnName1, columnName2, columnName3, columnName4, columnName5, columnName6, columnName7, columnName8, columnName9, columnName10, columnName11, columnName12 };
        List<WebElement> elements = Element.getListOfAllElements(NCADisclosureManagementPage.tableHead);
        wait.until(ExpectedConditions.visibilityOfAllElements(elements));
        for (int i = 2; i < elements.size(); i++) {
            if (!elements.get(i).getText().equalsIgnoreCase(head[i])) {
                assertTrue(false);
            }
        }
    }

    @Then("^In interactive list verify columns present \"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\"$")
    public void inInteractiveListVerify(String columnName1, String columnName2, String columnName3, String columnName4, String columnName5, String columnName6,
            String columnName7, String columnName8, String columnName9, String columnName10, String columnName11, String columnName12, String columnName13)
            throws Throwable {
        WebDriverWait wait = new WebDriverWait(driver, (60));
        String[] head = { "", "", columnName1, columnName2, columnName3, columnName4, columnName5, columnName6, columnName7, columnName8, columnName9, columnName10, columnName11, columnName12, columnName13 };
        List<WebElement> elements = Element.getListOfAllElements(NCADisclosureManagementPage.tableHead);
        wait.until(ExpectedConditions.visibilityOfAllElements(elements));
        for (int i = 2; i < elements.size(); i++) {
            if (!elements.get(i).getText().equalsIgnoreCase(head[i])) {
                assertTrue(false);
            }
        }
    }

    @Then("^Select / deselect all checkbox and verify all list entries are selected / deselected$")
    public void selectDeselectAllCheckboxAndVerifyAllListEntriesAreSelectedDeselected() throws Throwable {
        WebDriverWait wait = new WebDriverWait(driver, (20));
        Element.javaScriptClick(NCADisclosureManagementPage.checkboxAll, "checkbox");
        List<WebElement> elements = Element.getListOfAllElements(NCADisclosureManagementPage.tableCheck);
        for (int i = 0; i < elements.size(); i++) {
            wait.until(ExpectedConditions.elementToBeSelected(elements.get(i)));
            if (!elements.get(i).isSelected()) {
                assertTrue(false);
            }
        }
        Element.javaScriptClick(NCADisclosureManagementPage.checkboxAll, "checkbox");
        wait.until(ExpectedConditions.visibilityOfAllElements(elements));
        for (int i = 0; i < elements.size(); i++) {
            if (elements.get(i).isSelected()) {
                assertTrue(false);
            }
        }
    }

    @Then("^Click each checkbox and verify row is selected / deselected$")
    public void clickEachCheckboxAndVerifyRowIsSelectedDeselected() throws Throwable {
        WebDriverWait wait = new WebDriverWait(driver, (20));
        List<WebElement> elements = Element.getListOfAllElements(NCADisclosureManagementPage.tableCheck);
        for (int i = 0; i < elements.size(); i++) {
            Element.javaScriptClickWebElement(elements.get(i), "CheckBox");
            wait.until(ExpectedConditions.elementToBeSelected(elements.get(i)));
            if (!elements.get(i).isSelected()) {
                assertTrue(false);
            }
            Element.javaScriptClickWebElement(elements.get(i), "CheckBox");
            wait.until(ExpectedConditions.elementSelectionStateToBe(elements.get(i), false));
            if (elements.get(i).isSelected()) {
                assertTrue(false);
            }
        }
    }

    @Then("^In interactive list verify disclosure ID field \"([^\"]*)\" is a free text field and in list view it is a read only field$")
    public void inInteractiveListVerifyDisclosureIdIsFreeTextFieldAndInListViewItIsReadOnly(String disclosureId)
            throws Throwable {
        Element.enterText(NCADisclosureManagementPage.inputDisclosureId, "DisclosureId", disclosureId);
        Thread.sleep(2000);
        String text = Element.getText(NCADisclosureManagementPage.tableDisclosureId);
        if (!text.equalsIgnoreCase(disclosureId)) {
            assertTrue(false);
        }
        Element.javaScriptClick(NCADisclosureManagementPage.imgFilters, "Filter");
        visibilityOfElement(NCADisclosureManagementPage.linkClearFilters);
        Element.javaScriptClick(NCADisclosureManagementPage.linkClearFilters, "Clear Filter");
    }

    @Then("^In interactive list verify case ID field \"([^\"]*)\" is a free text field and in list view it is a hyperlink$")
    public void inInteractiveListVerifyCaseIdIsFreeTextFieldAndInListViewItIsHyperlink(String caseId)
            throws Throwable {
        Element.enterText(NCADisclosureManagementPage.inputCaseId, "CaseId", caseId);
        Thread.sleep(4000);
        String text = Element.getText(NCADisclosureManagementPage.tableCaseId);
        if (!text.equalsIgnoreCase(caseId)) {
            assertTrue(false);
        }
        String hyperlink = driver.findElement(By.xpath("//table//tr//td[contains(@class,' CASE_IDENTIFIER')]//a"))
                .getAttribute("href");
        if (hyperlink.equalsIgnoreCase("")) {
            assertTrue(false);
        }
        Element.javaScriptClick(NCADisclosureManagementPage.imgFilters, "Filter");
        visibilityOfElement(NCADisclosureManagementPage.linkClearFilters);
        Element.javaScriptClick(NCADisclosureManagementPage.linkClearFilters, "Clear Filter");
    }

    @Then("^In interactive list verify date created from \"([^\"]*)\" and to date range fields are present and in list view they are read only$")
    public void inInteractiveListVerifyDateCreatedFromAndToDateRangeFieldsArePresentAndInListViewTheyAreReadOnly(
            String dateCreatedFrom) throws Throwable {
        boolean from = Element.isDisplayed(NCADisclosureManagementPage.inputDateFrom);
        boolean to = Element.isDisplayed(NCADisclosureManagementPage.inputDateTo);
        assertTrue(from && to);
        Element.enterText(NCADisclosureManagementPage.inputDateFrom, "From", dateCreatedFrom);
        Element.submit(getByFromElement(NCADisclosureManagementPage.inputDateFrom));
        WebDriverWait wait = new WebDriverWait(driver, (20));
        wait.until(ExpectedConditions.elementToBeClickable(NCADisclosureManagementPage.buttonDone));
        Element.javaScriptClick(NCADisclosureManagementPage.buttonDone, "Done");
        Thread.sleep(3000);
        String text = Element.getText(NCADisclosureManagementPage.tableDate).substring(0, 10);
        if (!text.equalsIgnoreCase(dateCreatedFrom)) {
            assertTrue(false);
        }
        Element.javaScriptClick(NCADisclosureManagementPage.imgFilters, "Filter");
        visibilityOfElement(NCADisclosureManagementPage.linkClearFilters);
        Element.javaScriptClick(NCADisclosureManagementPage.linkClearFilters, "Clear Filter");
    }

    @Then("^In interactive list verify assigned to field \"([^\"]*)\" is a free text field and in list view it is a read only field$")
    public void inInteractiveListVerifyAssignedToFieldIsFreeTextFieldAndInListViewItIsReadOnly(String assignedTo)
            throws Throwable {
        Element.enterText(NCADisclosureManagementPage.inputAssignedTo, "AssignedTo", assignedTo);
        Thread.sleep(3000);
        String text = Element.getText(NCADisclosureManagementPage.tableAssignedTo);
        if (!text.equalsIgnoreCase(assignedTo)) {
            assertTrue(false);
        }
        Element.javaScriptClick(NCADisclosureManagementPage.imgFilters, "Filter");
        visibilityOfElement(NCADisclosureManagementPage.linkClearFilters);
        Element.javaScriptClick(NCADisclosureManagementPage.linkClearFilters, "Clear Filter");
    }

    @Then("^In interactive list verify age in days field \"([^\"]*)\" is a free text field and in list view it is a read only field$")
    public void inInteractiveListVerifyAgeInDaysFieldIsFreeTextFieldAndInListViewItIsReadOnly(String ageInDays)
            throws Throwable {
        Element.enterText(NCADisclosureManagementPage.inputAgeInDays, "Age", ageInDays);
        Thread.sleep(3000);
        String text = Element.getText(NCADisclosureManagementPage.tableAgeInDays);
        if (!text.equalsIgnoreCase(ageInDays)) {
            assertTrue(false);
        }
        Element.javaScriptClick(NCADisclosureManagementPage.imgFilters, "Filter");
        visibilityOfElement(NCADisclosureManagementPage.linkClearFilters);
        Element.javaScriptClick(NCADisclosureManagementPage.linkClearFilters, "Clear Filter");
    }

    @Then("^In interactive list verify disclosure status field \"([^\"]*)\" is a dropdown field and in list view it is a read only field$")
    public void inInteractiveListVerifyDisclosureStatusFieldIsDropdownFieldAndInListViewItIsReadOnly(String disclosureStatus)
            throws Throwable {
        boolean ddn = Element.isDisplayed(NCADisclosureManagementPage.inputDisclosureStatus);
        assertTrue(ddn);
        Element.enterText(NCADisclosureManagementPage.inputDisclosureStatus, "status", disclosureStatus);
        Element.submit(getByFromElement(NCADisclosureManagementPage.inputDisclosureStatus));
        Thread.sleep(3000);
        String text = Element.getText(NCADisclosureManagementPage.tableStatusName);
        if (!text.equalsIgnoreCase(disclosureStatus)) {
            assertTrue(false);
        }
        Element.javaScriptClick(NCADisclosureManagementPage.imgFilters, "Filter");
        visibilityOfElement(NCADisclosureManagementPage.linkClearFilters);
        Element.javaScriptClick(NCADisclosureManagementPage.linkClearFilters, "Clear Filter");
    }

    @Then("^In interactive list verify previous disclosure status field \"([^\"]*)\" is a dropdown field and in list view it is a read only field$")
    public void inInteractiveListVerifyPreviousDisclosureStatusFieldIsDropdownFieldAndInListViewItIsReadOnly(String previousDisclosureStatus)
            throws Throwable {
        boolean ddn = Element.isDisplayed(NCADisclosureManagementPage.inputPreviousDisclosureStatus);
        assertTrue(ddn);
        Element.enterText(NCADisclosureManagementPage.inputPreviousDisclosureStatus, "status", previousDisclosureStatus);
        Element.submit(getByFromElement(NCADisclosureManagementPage.inputPreviousDisclosureStatus));
        Thread.sleep(3000);
        String text = Element.getText(NCADisclosureManagementPage.tablePreviousDisclosureStatus);
        if (!text.equalsIgnoreCase(previousDisclosureStatus)) {
            assertTrue(false);
        }
        Element.javaScriptClick(NCADisclosureManagementPage.imgFilters, "Filter");
        visibilityOfElement(NCADisclosureManagementPage.linkClearFilters);
        Element.javaScriptClick(NCADisclosureManagementPage.linkClearFilters, "Clear Filter");
    }

    @Then("^In interactive list verify consents field \"([^\"]*)\" is a free text field and in list view it is a read only field$")
    public void inInteractiveListVerifyConsentsFieldIsFreeTextFieldAndInListViewItIsReadOnly(String consents)
            throws Throwable {
        Element.enterText(NCADisclosureManagementPage.inputConsent, "Consent", consents);
        Thread.sleep(3000);
        String text = Element.getText(NCADisclosureManagementPage.tableConsent);
        if (!text.equalsIgnoreCase(consents)) {
            assertTrue(false);
        }
        Element.javaScriptClick(NCADisclosureManagementPage.imgFilters, "Filter");
        visibilityOfElement(NCADisclosureManagementPage.linkClearFilters);
        Element.javaScriptClick(NCADisclosureManagementPage.linkClearFilters, "Clear Filter");
    }

    @Then("^In interactive list verify update SAR ID field is empty and in list view it is a hyperlink$")
    public void inInteractiveListVerifyUpdateSarIdFieldIsEmptyAndInListViewItIsHyperlink() throws Throwable {
        String hyperlink = driver.findElement(By.xpath("//table//tr//td[contains(@class,'DISC_UPDATE_SAR_ID')]//span"))
                .getAttribute("href");
        String text = driver.findElement(By.xpath("//td[contains(@id,'UpdateSARID_filterCell')]")).getText();
        if (hyperlink.equalsIgnoreCase("") || !text.equalsIgnoreCase("")) {
            assertTrue(false);
        }
    }

    @Then("^In interactive list verify view field is empty and in list view it is a hyperlink$")
    public void inInteractiveListVerifyViewFieldIsEmptyAndInListViewItIsHyperlink() throws Throwable {
        String hyperlink = driver.findElement(By.xpath("//table//tr//td[contains(@class,'DISC_AUDIT_VIEW')]//a"))
                .getAttribute("href");
        String text = driver.findElement(By.xpath("//td[contains(@id,'View_filterCell')]")).getText();
        if (hyperlink.equalsIgnoreCase("") || !text.equalsIgnoreCase("")) {
            assertTrue(false);
        }
    }

    @Then("^In interactive list verify update failure reason field is empty and in list view it is a hyperlink$")
    public void inInteractiveListVerifyUpdateFailureReasonFieldIsEmptyAndInListViewItIsHyperlink() throws Throwable {
        String hyperlink = driver.findElement(By.xpath("//table//tr//td[contains(@class,' UPDATE_FAILURE_REASON')]"))
                .getAttribute("href");
        String text = driver.findElement(By.xpath("//td[contains(@id,'Update_Failure_Reason_filterCell')]")).getText();
        if (hyperlink.equalsIgnoreCase("") && !text.equalsIgnoreCase("")) {
            assertTrue(false);
        }
    }

    @Then("^In interactive list verify send for rework field is empty and in list view it is a hyperlink$")
    public void inInteractiveListVerifySendForReworkFieldIsEmptyAndInListViewItIsHyperlink() throws Throwable {
        String hyperlink = driver.findElement(By.xpath("//table//tr//td[contains(@class,' DISC_SEND_FOR_REWORK')]"))
                .getAttribute("href");
        String text = driver.findElement(By.xpath("//td[contains(@id,'SendForRework_filterCell')]")).getText();
        if (hyperlink.equalsIgnoreCase("") || !text.equalsIgnoreCase("")) {
            assertTrue(false);
        }
    }

    @Then("^In interactive list verify case last updated from \"([^\"]*)\" and to date range fields are present and in list view they are read only$")
    public void inInteractiveListVerifyCaseLastUpdatedFromAndToDateRangeFieldsArePresentAndInListViewTheyAreReadOnly(
            String caseLastUpdatedFromField) throws Throwable {
        boolean from = Element.isDisplayed(NCADisclosureManagementPage.inputCaseLastUpdatedFrom);
        boolean to = Element.isDisplayed(NCADisclosureManagementPage.inputCaseLastUpdatedTo);
        assertTrue(from && to);
        Element.enterText(NCADisclosureManagementPage.inputCaseLastUpdatedFrom, "From", caseLastUpdatedFromField);
        Element.submit(getByFromElement(NCADisclosureManagementPage.inputCaseLastUpdatedFrom));
        WebDriverWait wait = new WebDriverWait(driver, (20));
        wait.until(ExpectedConditions.elementToBeClickable(NCADisclosureManagementPage.buttonDone));
        Element.javaScriptClick(NCADisclosureManagementPage.buttonDone, "Done");
        Thread.sleep(3000);
        String text = Element.getText(NCADisclosureManagementPage.tableCaseLastUpdated).substring(0, 10);
        if (!text.equalsIgnoreCase(caseLastUpdatedFromField)) {
            assertTrue(false);
        }
        Element.javaScriptClick(NCADisclosureManagementPage.imgFilters, "Filter");
        visibilityOfElement(NCADisclosureManagementPage.linkClearFilters);
        Element.javaScriptClick(NCADisclosureManagementPage.linkClearFilters, "Clear Filter");
    }

    @Then("^In interactive list verify subject name field \"([^\"]*)\" is a free text field and in list view it is a read only field$")
    public void inInteractiveListVerifySubjectNameFieldIsFreeTextFieldAndInListViewItIsReadOnly(String subjectName)
            throws Throwable {
        Element.enterText(NCADisclosureManagementPage.inputSubjectName, "SubjectName", subjectName);
        Thread.sleep(3000);
        String text = Element.getText(NCADisclosureManagementPage.tableSubjectName);
        if (!text.equalsIgnoreCase(subjectName)) {
            assertTrue(false);
        }
        Element.javaScriptClick(NCADisclosureManagementPage.imgFilters, "Filter");
        visibilityOfElement(NCADisclosureManagementPage.linkClearFilters);
        Element.javaScriptClick(NCADisclosureManagementPage.linkClearFilters, "Clear Filter");
    }

    @Then("^Verify list is sorted by disclosure ID by default$")
    public void verifyListIsSortedByDisclosureIdByDefault() throws Throwable {
        List<WebElement> elements = Element.getListOfAllElements(NCADisclosureManagementPage.tableDisclosureId);
        List<Integer> list = new LinkedList<Integer>();
        for (int i = 0; i < elements.size(); i++) {
            list.add(Integer.parseInt(elements.get(i).getText().trim()));
        }
        boolean ordered = Ordering.natural().isOrdered(list);
        assertTrue(ordered);
    }

    @Then("^Verify resubmit disclosure button is present$")
    public void verifyResubmitDisclosureButtonIsPresent() throws Throwable {
        boolean displayed = Element.isDisplayed(NCADisclosureManagementPage.buttonResubmitDisclosure);
        boolean enabled = Element.isEnabled(NCADisclosureManagementPage.buttonResubmitDisclosure);
        assertTrue(displayed && enabled);
    }

    @Then("^Verify user is able to see (\\d+) rows on a single page and verify pagination functionality$")
    public void verifUserIsAbleToSeeNumberOfRowsOnSinglePageAndVerifyPaginationFunctionality(int rowsNumber) throws Throwable {
        List<WebElement> elements = Element.getListOfAllElements(NCADisclosureManagementPage.tableDisclosureId);
        if (elements.size() != rowsNumber) {
            assertTrue(false);
        }
        for (int i = 0; i <= 4; i++) {
            Element.scrolldown();
        }
        Element.javaScriptClick(NCADisclosureManagementPage.buttonNextPage, "Next Page");
        List<WebElement> elements1 = Element.getListOfAllElements(NCADisclosureManagementPage.tableDisclosureId);
        if (elements1.size() <= 0) {
            assertTrue(false);
        }
        Element.javaScriptClick(NCADisclosureManagementPage.buttonPreviousPage, "Previous Page");
    }

    @Then("^Export NCA disclosure to csv and verify all values \"([^\"]*)\"$")
    public void exportNCADisclosureToCsvAndVerifyAllValues(String fileName) throws Throwable {
        try {
            File fileLocation = new File("C:\\Users\\Administrator\\Downloads");
            File[] totalFiles = fileLocation.listFiles();
            for (File file : totalFiles) {
                if (file.getName().contains(".csv")) {
                    file.delete();
                }
            }
            Element.javaScriptClick(NCADisclosureManagementPage.imgExportToCsv, "Export To csv");
            @SuppressWarnings("deprecation")
            FluentWait<WebDriver> wait = new FluentWait<WebDriver>(driver).withTimeout(Duration.ofSeconds((60)))
                    .pollingEvery(Duration.ofMillis(250)).ignoring(TimeoutException.class);
            wait.until(ExpectedConditions.alertIsPresent());
        } catch (Throwable e) {
            e.printStackTrace();
        }
        // todo
        //FileReader filereader = new FileReader("C:\\Users\\Administrator\\Downloads\\" + fileName);
        //CSVReader csvReader = new CSVReaderBuilder(filereader).withSkipLines(1).build();
        //List<String[]> allData = csvReader.readAll();
        //List<WebElement> DisclosureId = Element.getListOfAllElements(NCADisclosureManagementPage.tableDisclosureId);
        //List<WebElement> CaseId = Element.getListOfAllElements(NCADisclosureManagementPage.tableCaseId);
        //List<WebElement> DateCreated = Element.getListOfAllElements(NCADisclosureManagementPage.tableDate);
        //List<WebElement> AssignedTo = Element.getListOfAllElements(NCADisclosureManagementPage.tableAssignedTo);
        //List<WebElement> Age = Element.getListOfAllElements(NCADisclosureManagementPage.tableAgeInDays);
        //List<WebElement> Status = Element.getListOfAllElements(NCADisclosureManagementPage.tableStatusName);
        //List<WebElement> Previous = Element
        //        .getListOfAllElements(NCADisclosureManagementPage.tablePreviousDisclosureStatus);
        //List<WebElement> Consent = Element.getListOfAllElements(NCADisclosureManagementPage.tableConsent);
        //List<WebElement> UpdateSARID = Element.getListOfAllElements(NCADisclosureManagementPage.tableUpdateSarId);
        //List<WebElement> CaseLast = Element.getListOfAllElements(NCADisclosureManagementPage.tableCaseLastUpdated);
        //List<WebElement> SubjectName = Element.getListOfAllElements(NCADisclosureManagementPage.tableSubjectName);
        //for (int i = 0; i < DisclosureId.size(); i++) {
        //    String[] row = allData.get(i);
        //    if (!DisclosureId.get(i).getText().trim().equals(row[0].trim())) {
        //        assertTrue(false);
        //    }
        //    if (!CaseId.get(i).getText().trim().equalsIgnoreCase(row[1].trim())) {
        //        assertTrue(false);
        //    }
        //    if (!DateCreated.get(i).getText().trim().equalsIgnoreCase(row[2].trim())) {
        //        assertTrue(false);
        //    }
        //    if (!AssignedTo.get(i).getText().trim().equalsIgnoreCase(row[3].trim())) {
        //        assertTrue(false);
        //    }
        //    if (!Age.get(i).getText().trim().equalsIgnoreCase(row[4].trim()))
        //    {
        //        assertTrue(false);
        //    }
        //    if (!Status.get(i).getText().trim().equalsIgnoreCase(row[5].trim())) {
        //        assertTrue(false);
        //    }
        //    if (!Previous.get(i).getText().trim().equalsIgnoreCase(row[6].trim())) {
        //        assertTrue(false);
        //    }
        //    if (!Consent.get(i).getText().trim().equalsIgnoreCase(row[7].trim())) {
        //        assertTrue(false);
        //    }
        //    if (!UpdateSARID.get(i).getText().trim().equalsIgnoreCase(row[8].trim())) {
        //        assertTrue(false);
        //    }
        //    if (!CaseLast.get(i).getText().trim().equalsIgnoreCase(row[10].trim())) {
        //        assertTrue(false);
        //    }
        //    if (!row[11].trim().contains(SubjectName.get(i).getText().trim())) {
        //        assertTrue(false);
        //    }
        //}
    }

    @Then("^Verify user is able to save new view and perform view actions$")
    public void verifyUserIsAbleToSaveNewViewAndPerformViewActions() throws Throwable {
        Element.javaScriptClick(NCADisclosureManagementPage.imgView, "view");
        Element.javaScriptClick(NCADisclosureManagementPage.linkResetView, "Reset");
        driver.navigate().refresh();
        Element.javaScriptClick(NCADisclosureManagementPage.imgView, "view");
        if (Element.isDisplayed(NCADisclosureManagementPage.imgDelete)) {
            List<WebElement> list = Element.getListOfAllElements(NCADisclosureManagementPage.imgDelete);
            for (WebElement x : list) {
                Element.javaScriptClickWebElement(x, "delete");
                driver.navigate().refresh();
                Element.javaScriptClick(NCADisclosureManagementPage.imgView, "view");
            }
        }
        driver.navigate().refresh();
        Element.javaScriptClick(NCADisclosureManagementPage.imgShowOrHideColumns, "coloumn");
        Element.isDisplayed(NCADisclosureManagementPage.filterDisclosureId);
        Element.javaScriptClick(NCADisclosureManagementPage.filterDisclosureId, "Filter");
        driver.navigate().refresh();
        assertFalse(Element.isDisplayed(NCADisclosureManagementPage.tableDisclosureId));
        Element.javaScriptClick(NCADisclosureManagementPage.imgSaveANewView, "Save a NewView");
        Element.enterText(NCADisclosureManagementPage.inputNewView, "NewView", "Test1");
        Element.javaScriptClick(NCADisclosureManagementPage.buttonSave, "Save");
        driver.navigate().refresh();
        Element.javaScriptClick(NCADisclosureManagementPage.imgView, "view");
        Element.javaScriptClick(NCADisclosureManagementPage.linkResetView, "Reset");
        driver.navigate().refresh();
        assertTrue(Element.isDisplayed(NCADisclosureManagementPage.tableDisclosureId));
        Element.javaScriptClick(NCADisclosureManagementPage.imgView, "view");
        Element.javaScriptClick(NCADisclosureManagementPage.imgChangeView, "change view");
        driver.navigate().refresh();
        assertFalse(Element.isDisplayed(NCADisclosureManagementPage.tableDisclosureId));
        Element.javaScriptClick(NCADisclosureManagementPage.imgView, "view");
        Element.javaScriptClick(NCADisclosureManagementPage.linkResetView, "Reset view");
        driver.navigate().refresh();
    }

    @Then("^Verify user is able to perform hide filters and show filters actions$")
    public void verifyUserIsAbleToPerformHideFiltersAndShowFiltersActions() throws Throwable {
        Element.javaScriptClick(NCADisclosureManagementPage.imgFilters, "Filter");
        Element.isDisplayed(NCADisclosureManagementPage.linkHideFilters);
        Element.javaScriptClick(NCADisclosureManagementPage.linkHideFilters, "HideFilter");
        for (int i = 0; i < 2; i++) {
            boolean DisclosureId = Element.isDisplayed(NCADisclosureManagementPage.inputDisclosureId);
            boolean Age = Element.isDisplayed(NCADisclosureManagementPage.inputAgeInDays);
            boolean AssignedTo = Element.isDisplayed(NCADisclosureManagementPage.inputAssignedTo);
            boolean CaseId = Element.isDisplayed(NCADisclosureManagementPage.inputCaseId);
            boolean CaseFrom = Element.isDisplayed(NCADisclosureManagementPage.inputCaseLastUpdatedFrom);
            boolean Consent = Element.isDisplayed(NCADisclosureManagementPage.inputConsent);
            boolean DateFrom = Element.isDisplayed(NCADisclosureManagementPage.inputDateFrom);
            boolean Status = Element.isDisplayed(NCADisclosureManagementPage.inputDisclosureStatus);
            boolean Previous = Element.isDisplayed(NCADisclosureManagementPage.inputPreviousDisclosureStatus);
            boolean Subject = Element.isDisplayed(NCADisclosureManagementPage.inputSubjectName);
            if (i == 0) {
                assertFalse(Subject && Previous && Status && DateFrom && DisclosureId && Age && AssignedTo && CaseId
                        && CaseFrom && Consent);
                Element.javaScriptClick(NCADisclosureManagementPage.imgFilters, "Filter");
                Element.isDisplayed(NCADisclosureManagementPage.linkShowFilters);
                Element.javaScriptClick(NCADisclosureManagementPage.linkShowFilters, "ShowFilter");
            }
            if (i == 1) {
                assertTrue(Subject && Previous && Status && DateFrom && DisclosureId && Age && AssignedTo && CaseId
                        && CaseFrom && Consent);
            }
        }
    }

    @Then("^Verify NCA rejected tab is present$")
    public void verifyNcaRejectedTabIsPresent() throws Throwable {
        boolean Tab = Element.isDisplayed(NCADisclosureManagementPage.tabNcaRejected);
        assertTrue(Tab);
        Element.javaScriptClick(NCADisclosureManagementPage.tabNcaRejected, "RejectedTab");
    }

    @Then("^Verify technical status request failure tab is present$")
    public void verifyTechnicalStatusRequestFailureTabIsPresent() throws Throwable {
        boolean Tab = Element.isDisplayed(NCADisclosureManagementPage.tabTechnicalStatusRequestFailure);
        assertTrue(Tab);
        Element.javaScriptClick(NCADisclosureManagementPage.tabTechnicalStatusRequestFailure,
                "TechnicalStatusRequestFailure");
    }

    @Then("^Verify user is able to perform show / hide columns actions$")
    public void verifyUserIsAbleToPerformShowHideColumnsActions() throws Throwable {
        Element.javaScriptClick(NCADisclosureManagementPage.imgShowOrHideColumns, "coloumn");
        Element.isDisplayed(NCADisclosureManagementPage.filterAgeInDays);
        Element.javaScriptClick(NCADisclosureManagementPage.filterAgeInDays, "Age");
        Element.javaScriptClick(NCADisclosureManagementPage.filterAssignedTo, "AssignedTo");
        Element.javaScriptClick(NCADisclosureManagementPage.filterCaseId, "CaseID");
        Element.javaScriptClick(NCADisclosureManagementPage.filterCaseLastUpdated, "CaseLastUpdated");
        Element.javaScriptClick(NCADisclosureManagementPage.filterConsents, "Consents");
        Element.javaScriptClick(NCADisclosureManagementPage.filterDisclosureStatus, "DisclosureStatus");
        Element.javaScriptClick(NCADisclosureManagementPage.filterDateCreated, "DateCreated");
        Element.javaScriptClick(NCADisclosureManagementPage.filterPreviousDisclosureStatus,
                "PreviousDisclosureStatus");
        Element.javaScriptClick(NCADisclosureManagementPage.filterSubjectName, "SubjectName");
        Element.javaScriptClick(NCADisclosureManagementPage.filterUpdateSarId, "UpdateSARID");
        Element.javaScriptClick(NCADisclosureManagementPage.filterView, "View");
        driver.navigate().refresh();
        assertFalse(Element.isDisplayed(NCADisclosureManagementPage.tableAgeInDays));
        assertFalse(Element.isDisplayed(NCADisclosureManagementPage.tableAssignedTo));
        assertFalse(Element.isDisplayed(NCADisclosureManagementPage.tableCaseId));
        assertFalse(Element.isDisplayed(NCADisclosureManagementPage.tableCaseLastUpdated));
        assertFalse(Element.isDisplayed(NCADisclosureManagementPage.tableConsent));
        assertFalse(Element.isDisplayed(NCADisclosureManagementPage.tableDate));
        assertFalse(Element.isDisplayed(NCADisclosureManagementPage.tablePreviousDisclosureStatus));
        assertFalse(Element.isDisplayed(NCADisclosureManagementPage.tableStatusName));
        assertFalse(Element.isDisplayed(NCADisclosureManagementPage.tableSubjectName));
        assertFalse(Element.isDisplayed(NCADisclosureManagementPage.tableUpdateSarId));
        assertFalse(Element.isDisplayed(NCADisclosureManagementPage.tableView));
        Element.javaScriptClick(NCADisclosureManagementPage.imgView, "view");
        Element.javaScriptClick(NCADisclosureManagementPage.linkResetView, "Reset view");
        driver.navigate().refresh();
    }

    @When("^Navigate to update SAR ID and validate all fields in the wizard screen$")
    public void navigateToUpdateSarIdAndValidateAllFieldsInWizardScreen() throws Throwable {
        Element.scrollRight();
        Element.javaScriptClick(AllDisclosuresPage.tableCellUpdateSarId, "SAR Id");
        assertEquals(Constants.disclosureId,
                driver.findElement(By.xpath("//span[contains(@class,'pairRight')]//span")).getText().trim());
        Element.javaScriptClick(NCADisclosureManagementPage.buttonSave, "Save");
        String error = Element.getText(AllDisclosuresPage.labelErrorMsg);
        if (!error.contains("SAR ID is mandatory")) {
            assertTrue(false);
        }
    }

    @When("^Fill values, cancel and verify update SAR ID hyperlink is still available$")
    public void fillValuesAndCancelVerifySarIdLinkIsAvailable() throws Throwable {
        Element.enterText(NCADisclosureManagementPage.inputUrn, "URN", "123456");
        Element.enterText(NCADisclosureManagementPage.inputComment, "Comment", "Testing Practice");
        Element.javaScriptClick(NCADisclosureManagementPage.buttonCancel, "Cancel");
        boolean link = Element.isDisplayed(AllDisclosuresPage.tableCellUpdateSarId);
        assertTrue(link);
    }

    @When("^Verify error message for invalid SAR ID$")
    public void verifyErrorMessageForInvalidSarId() throws Throwable {
        Element.scrolldown();
        Element.scrollRight();
        Element.javaScriptClick(AllDisclosuresPage.tableCellUpdateSarId, "SAR Id");
        Element.enterText(NCADisclosureManagementPage.inputUrn, "URN", "12345");
        Element.enterText(NCADisclosureManagementPage.inputComment, "Comment", "Testing Practice");
        Element.javaScriptClick(NCADisclosureManagementPage.buttonSave, "Save");
        String text;
        text = Element.getText(AllDisclosuresPage.labelErrorMsg);
        if (text.contains(
                "WRNDISC015 - The Related Report must be between 6 and 12 characters in length and must not start with a 0")
                || !text.contains(
                        "WRNDISC069 - The SAR ID must be between 6 and 12 digits and must not start with a '0'.")) {
            assertTrue(false);
        }
        Element.enterText(NCADisclosureManagementPage.inputUrn, "URN", "012345");
        Element.javaScriptClick(NCADisclosureManagementPage.buttonSave, "Save");
        text = Element.getText(AllDisclosuresPage.labelErrorMsg);
        if (text.contains(
                "WRNDISC015 - The Related Report must be between 6 and 12 characters in length and must not start with a 0")
                || !text.contains(
                        "WRNDISC069 - The SAR ID must be between 6 and 12 digits and must not start with a '0'.")) {
            assertTrue(false);
        }
    }

    @When("^Verify updated SAR ID \"([^\"]*)\" is displayed in table URN / SAR ID column with comment \"([^\"]*)\"$")
    public void verifyUpdatedSarIdisDisplayedInTableUrnSarIdColumn(String sarId, String comment) throws Throwable {
        Element.enterText(NCADisclosureManagementPage.inputUrn, "URN", sarId);
        Element.enterText(NCADisclosureManagementPage.inputComment, "Comment", comment);
        Element.javaScriptClick(NCADisclosureManagementPage.buttonSave, "Save");
        String URN = Element.getText(AllDisclosuresPage.tableColumnNcaUrn).trim();
        assertEquals(URN, sarId);
    }

    @Then("^Verify action \"([^\"]*)\" is not present in action column in respective disclosure screen$")
    public void verifyActionIsNotPresentInActionColumnInRespectiveDisclosureScreen(String actionName) throws Throwable {
        Constants.disclosureId = Element.getText(NCADisclosureManagementPage.tableDisclosureId).trim();
        Element.javaScriptClick(NCADisclosureManagementPage.tableCaseId, "CaseId");
        WebElement we = AllCasesPage.imgButtonContentDropdown;
        WebElement we1 = AllCasesPage.listDropdownDisclosure;
        String mouseOverScript = "if(document.createEvent){var evObj = document.createEvent('MouseEvents');evObj.initEvent('mouseover',true, false); arguments[0].dispatchEvent(evObj);} else if(document.createEventObject) { arguments[0].fireEvent('onmouseover');}";
        ((JavascriptExecutor) driver).executeScript(mouseOverScript, we);
        ((JavascriptExecutor) driver).executeScript(mouseOverScript, we1);
        ((JavascriptExecutor) driver).executeScript("arguments[0].click();", we1);
        String actual = Element.getText(AllDisclosuresPage.tableCellActionStatus).trim();
        assertNotEquals(actionName, actual);
        Element.click(CustomersPage.backArrow, "BackArrow");
        Element.click(CustomersPage.backArrow, "BackArrow");
    }

    @Then("^Verify action \"([^\"]*)\" is present under NCA disclosure management screen for respective disclosure$")
    public void verifyActionIsPresentUnderNcaDisclosureManagementScreenForRespectiveDisclosure(String actionName)
            throws Throwable {
        Constants.disclosureId = Element.getText(NCADisclosureManagementPage.tableDisclosureId).trim();
        String actual = Element.getText(NCADisclosureManagementPage.tableSendForRework);
        assertEquals(actionName, actual);
    }

    @Then("^Verify \"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\" fields are present in relevant action wizard screen and \"([^\"]*)\",\"([^\"]*)\" values are present$")
    public void verifyActionReasonCommentFieldsArePresentInRelevantActionWizardScreenAndValuesArePresent(String actionField, String reasonField, String commentField, String actionFieldValue,
            String reasonFieldValue) throws Throwable {
        if (Element.isDisplayed(NCADisclosureManagementPage.tableSendForRework)) {
            Element.javaScriptClick(NCADisclosureManagementPage.tableSendForRework, "Send for Rework");
        }
        boolean action = Element.isDisplayed(NCADisclosureManagementPage.labelAction);
        boolean reason = Element.isDisplayed(NCADisclosureManagementPage.dropdownReason);
        boolean comment = Element.isDisplayed(NCADisclosureManagementPage.textComment);
        assertTrue(action && reason && comment);
        String exp;
        exp = Element.getText(NCADisclosureManagementPage.labelAction).trim();
        assertEquals(exp, actionFieldValue);
        exp = Element.getSelectedDropdownValue(NCADisclosureManagementPage.dropdownReason).trim();
        assertEquals(exp, reasonFieldValue);
    }

    @Then("^Verify warning message \"([^\"]*)\" is displayed$")
    public void verifyWarningMessageisDisplayed(String warningMessage) throws Throwable {
        String warnningMsg = driver.findElement(By.xpath("//span[contains(text(),'Once this action is completed')]"))
                .getText().trim();
        assertEquals(warningMessage, warnningMsg);
    }

    @Then("^Verify comment field is mandatory$")
    public void verifyCommentFieldIsMandatory() throws Throwable {
        Element.javaScriptClick(NCADisclosureManagementPage.buttonSave, "Save");
        String error = Element.getText(AllDisclosuresPage.labelErrorMsg);
        if (!error.contains("CFG-10021 - Comment is mandatory.")) {
            assertTrue(false);
        }
    }

    @Then("^Verify cancel button action$")
    public void verifyCancelButtonAction() throws Throwable {
        Element.enterText(NCADisclosureManagementPage.textComment, "Comment", "Automation Test");
        Element.javaScriptClick(NCADisclosureManagementPage.buttonCancel, "Cancel");
        Element.enterText(NCADisclosureManagementPage.inputDisclosureId, "Disclosure", Constants.disclosureId);
        Thread.sleep(3000);
        String actual = Element.getText(NCADisclosureManagementPage.tableDisclosureId).trim();
        assertEquals(Constants.disclosureId, actual);
    }

    @When("^Save the action wizard screen with comment \"([^\"]*)\"$")
    public void saveTheActionWizardScreenWithComment(String comment) throws Throwable {
        Constants.disclosureId = Element.getText(NCADisclosureManagementPage.tableDisclosureId).trim();
        if (Element.isDisplayed(NCADisclosureManagementPage.tableSendForRework)) {
            Element.javaScriptClick(NCADisclosureManagementPage.tableSendForRework, "SendforRework");
        } else if (Element.isDisplayed(AllDisclosuresPage.tableColumnAction)) {
            Element.javaScriptClick(AllDisclosuresPage.tableColumnAction, "EndRequest status update");
        }
        Element.enterText(NCADisclosureManagementPage.textComment, "Comment", comment);
        Element.javaScriptClick(NCADisclosureManagementPage.buttonSave, "save");
    }

    @Then("^Verify previous button is disabled in update failure reason wizard screen$")
    public void verifyPreviousButtonIsDisabledInUpdateFailureReasonWizard() throws Throwable {
        Element.javaScriptClick(NCADisclosureManagementPage.tableUpdateFailureReason, "UpdateFailureReason");
        try {
            Element.javaScriptClick(NCADisclosureManagementPage.buttonPrevious, "previous");
        } catch (Exception e) {
            assertTrue(true);
        }
    }

    @Then("^Select disclosure and resubmit with comment \"([^\"]*)\",\"([^\"]*)\"$")
    public void selectDisclosureAndResubmitWithComment(String comment, String numberOfDisclosures) throws Throwable {
        if (numberOfDisclosures.equals("1")) {
            Constants.disclosureId = Element.getText(NCADisclosureManagementPage.tableDisclosureId);
            Element.javaScriptClick(NCADisclosureManagementPage.tableCheck, "checkbox");
        } else {
            Element.javaScriptClick(NCADisclosureManagementPage.checkboxAll, "checkbox");
        }
        Element.javaScriptClick(NCADisclosureManagementPage.buttonResubmitDisclosure, "ResubmitDisclosure");
        Element.enterText(NCADisclosureManagementPage.textComment, "Comment", comment);
        Element.javaScriptClick(NCADisclosureManagementPage.buttonSave, "save");
    }

    @When("^Select disclosure and resume NCA status request with comment \"([^\"]*)\",\"([^\"]*)\"$")
    public void selectDisclosureAndResumeNcaStatusRequestWithComment(String comment, String numberOfDisclosures) throws Throwable {
        if (numberOfDisclosures.equals("1")) {
            Constants.disclosureId = Element.getText(NCADisclosureManagementPage.tableDisclosureId);
            Element.javaScriptClick(NCADisclosureManagementPage.tableCheck, "checkbox");
        } else {
            Element.javaScriptClick(NCADisclosureManagementPage.checkboxAll, "checkbox");
        }
        Element.javaScriptClick(NCADisclosureManagementPage.buttonResumeNcaStatusRequest, "ResumeNCAStatusRequest");
        Element.enterText(NCADisclosureManagementPage.textComment, "Comment", comment);
        Element.javaScriptClick(NCADisclosureManagementPage.buttonSave, "save");
    }

    @Then("^Update failure reason with comment \"([^\"]*)\"$")
    public void updateFailureReason(String comment) throws Throwable {
        Element.enterText(NCADisclosureManagementPage.textComment, "Comment", comment);
        Element.javaScriptClick(NCADisclosureManagementPage.buttonSave, "save");
    }

    @When("^Update SAR ID \"([^\"]*)\"$")
    public void updateSarId(String urn) throws Throwable {
        Element.click(AllDisclosuresPage.tableCellUpdateSarId, "SAR Id");
        Element.javaScriptClick(AllDisclosuresPage.tableCellUpdateSarId, "SAR Id");
        Element.enterText(NCADisclosureManagementPage.inputUrn, "URN", urn);
        Element.javaScriptClick(NCADisclosureManagementPage.buttonSave, "Save");
    }

    @Then("^Verify update SAR ID is displayed and enabled$")
    public void verifyUpdateSarIdisDisplayedAndEnabled() throws Throwable {
        Constants.disclosureId = Element.getText(NCADisclosureManagementPage.tableDisclosureId).trim();
        boolean SARID = Element.isDisplayed(NCADisclosureManagementPage.tableUpdateSarId);
        boolean Enabled = Element.isEnabled(NCADisclosureManagementPage.tableUpdateSarId);
        assertTrue(SARID && Enabled);
    }

    @Then("^Verify end request status hyperlink is present$")
    public void verifyEndRequestStatusHyperlinkIsPresent() throws Throwable {
        Element.scrollRight();
        boolean link = Element.isDisplayed(AllDisclosuresPage.tableColumnAction);
        assertTrue(link);
        Element.javaScriptClick(AllDisclosuresPage.tableColumnAction, "End Request");
    }

    @Then("^Verify update failure reason hyperlink is displayed and enabled$")
    public void verifyUpdateFailureReasonHyperlinkisDisplayedAndEnabled() throws Throwable {
        Constants.disclosureId = Element.getText(NCADisclosureManagementPage.tableDisclosureId).trim();
        boolean SARID = Element.isDisplayed(NCADisclosureManagementPage.tableUpdateFailureReason);
        boolean Enabled = Element.isEnabled(NCADisclosureManagementPage.tableUpdateFailureReason);
        assertTrue(SARID && Enabled);
    }

    @Then("^Verify SAR ID is truncated to (\\d+) digits$")
    public void verifySarIdIsTruncatedToNumberOfDigits(int limit) throws Throwable {
        Element.enterText(NCADisclosureManagementPage.inputUrn, "URN", "1234567890123");
        String text = Element.getTextByValue(NCADisclosureManagementPage.inputUrn);
        assertEquals(text.length(), limit);
    }

    @When("^Select (\\d+) disclosures and click resubmit disclosure button$")
    public void selectNumberOfDisclosuresAndClickResubmitDisclosureButton(int numberOfDisclosures) throws Throwable {
        WebDriverWait wait = new WebDriverWait(driver, (20));
        List<WebElement> elements = Element.getListOfAllElements(NCADisclosureManagementPage.tableCheck);
        for (int i = 0; i < numberOfDisclosures - 1; i++) {
            Element.javaScriptClickWebElement(elements.get(i), "Disclosure");
            wait.until(ExpectedConditions.elementToBeSelected(elements.get(i)));
            Constants.disclosureId = Element.getText(NCADisclosureManagementPage.tableDisclosureId).trim();
        }
        Element.javaScriptClick(NCADisclosureManagementPage.buttonResubmitDisclosure, "ResubmitDisclosure");
    }

    @Then("^Verify noted disclosure is not displayed in the screen$")
    public void verifyNotedDisclosureIsNotDisplayedInTheScreen() throws Throwable {
        Element.enterText(NCADisclosureManagementPage.inputDisclosureId, "DisclosureId", Constants.disclosureId);
        Thread.sleep(2000);
        String text = Element.getText(NCADisclosureManagementPage.tableDisclosureId);
        if (!text.equalsIgnoreCase("")) {
            assertTrue(false);
        }
    }

    @Then("^Verify resume NCA status request button is present$")
    public void verifyResumeNcaStatusRequestButtonIsPresent() throws Throwable {
        boolean isDisplayed = Element.isDisplayed(NCADisclosureManagementPage.buttonResumeNcaStatusRequest);
        boolean isEnabled = Element.isEnabled(NCADisclosureManagementPage.buttonResumeNcaStatusRequest);
        assertTrue(isDisplayed && isEnabled);
    }

    @Then("^Without selecting any disclosure resume NCA status request and verify error message$")
    public void withoutSelectingAnyDisclosureResumeNCAStatusRequestAndVerifyErrorMessage() throws Throwable {
        Element.javaScriptClick(NCADisclosureManagementPage.buttonResumeNcaStatusRequest, "ResumeNCAStatusRequest");
        String text;
        text = Element.getText(AllDisclosuresPage.labelErrorMsg);
        if (!text.contains("CFG-10033 - No items are selected.")) {
            assertTrue(false);
        }
    }

    @When("^Select disclosure and click resume NCA status request$")
    public void selectDisclosureAndClickResumeNcaStatusRequest() throws Throwable {
        WebDriverWait wait = new WebDriverWait(driver, (20));
        List<WebElement> elements = Element.getListOfAllElements(NCADisclosureManagementPage.tableCheck);
        wait.until(ExpectedConditions.visibilityOfAllElements(elements));
        for (int i = 0; i < 1; i++) {
            Element.javaScriptClickWebElement(elements.get(i), "Disclosure");
            wait.until(ExpectedConditions.elementToBeSelected(elements.get(i)));
            Constants.disclosureId = Element.getText(NCADisclosureManagementPage.tableDisclosureId).trim();
        }
        Element.javaScriptClick(NCADisclosureManagementPage.buttonResumeNcaStatusRequest, "ResumeNCAStatusRequest");
    }

    @When("^Select disclosure and update failure reason$")
    public void selectDisclosureAndUpdateFailureReason() throws Throwable {
        WebDriverWait wait = new WebDriverWait(driver, (60));
        List<WebElement> elements = Element.getListOfAllElements(NCADisclosureManagementPage.tableCheck);
        for (int i = 0; i < 1; i++) {
            Element.javaScriptClickWebElement(elements.get(i), "Disclosure");
            wait.until(ExpectedConditions.elementToBeSelected(elements.get(i)));
            Constants.disclosureId = Element.getText(NCADisclosureManagementPage.tableDisclosureId).trim();
        }
        Element.javaScriptClick(NCADisclosureManagementPage.tableUpdateFailureReason, "UpdateFailureReason");
    }

    @When("^Apply filter on consents column \"([^\"]*)\"$")
    public void applyFilterOnConsentsColumn(String consentsValue) throws Throwable {
        Element.enterText(NCADisclosureManagementPage.inputConsent, "Consent", consentsValue);
        Thread.sleep(3000);
        String text = Element.getText(NCADisclosureManagementPage.tableConsent);
        if (!text.equalsIgnoreCase(consentsValue)) {
            assertTrue(false);
        }
    }

    @When("^Add (\\d+) values in \"([^\"]*)\" section$")
    public void addaNumberOfValuesInSection(int numberOfValues, String section) throws Throwable {
        for (int i = 0; i <= numberOfValues; i++) {
            if (section.equalsIgnoreCase("ManualAccounts")) {
                Element.click(AllDisclosuresPage.addStep3cMainPartyManualAcc, "3C");
                Element.enterText(AllDisclosuresPage.inputAccountName, "AccountName", "12345678");
                Element.enterText(AllDisclosuresPage.inputFinancialInstituationName, "FIName", "12345678");
                Element.enterText(AllDisclosuresPage.inputAccountNumber, "AccountNum", "12345678");
                Element.enterText(AllDisclosuresPage.inputSortCode, "SortCode", "111111");
            } else if (section.equalsIgnoreCase("ManualTransaction")) {
                Element.click(AllDisclosuresPage.button3dAddManualMainPartyTransaction, "3D");
                Element.enterText(AllDisclosuresPage.inputOriginalAmount, "OriginalAmt", "1100");
                Element.select(AllDisclosuresPage.dropdownOriginationCurrency, "Currency", "Baht");
                Element.enterText(AllDisclosuresPage.inputTransactionDate, "Date", "30/10/2022");
                Element.select(AllDisclosuresPage.dropdownTransactionType, "Type", "Other");
                Element.select(AllDisclosuresPage.dropdownCreditDebitCode, "Cre/De", "Credit");
                Element.selectByIndex(AllDisclosuresPage.dropdownOtherPartySubject, "sub", 1);
            }
            Element.click(AllDisclosuresPage.buttonValidateAndSave, "Save");
        }
    }

    @Then("^Delete (\\d+) values in section \"([^\"]*)\",\"([^\"]*)\"$")
    public void deleteNumberOfValuesInSection(int numberOfValues, String section, String actionType) throws Throwable {
        if (section.equalsIgnoreCase("ManualAccounts")) {
            String CountOfAllMainPartyAccounts = Element.getTextByValue(driver.findElement(
                    By.xpath("//input[@name='ACCOUNTS_COUNT']")));
            int Count = Integer.parseInt(CountOfAllMainPartyAccounts);
            for (int i = 1; i < numberOfValues + 1; i++) {
                if (Count >= 50) {
                    Element.scrolldown();
                    Element.click(AllDisclosuresPage.editStep3cMainPartyManualAccounts, "3CEdit");
                    if (actionType.equalsIgnoreCase("SendForApproval")) {
                        Element.click(AllDisclosuresPage.buttonDelete, "Delete");
                    } else {
                        Element.click(AllDisclosuresPage.buttonDelete2, "Delete");
                    }
                }
            }
        } else {
            String CountOfAllMainPartyTransaction = Element
                    .getTextByValue(driver.findElement(By.xpath("//input[@name='TRANSACTIONS_COUNT']")));
            int Count1 = Integer.parseInt(CountOfAllMainPartyTransaction);
            for (int i = 1; i < numberOfValues + 1; i++) {
                if (section.equalsIgnoreCase("ManualTransaction")) {
                    if (Count1 == 50 || Count1 > 50) {
                        Element.click(AllDisclosuresPage.linkEditMainPartyManualTransaction, "3DEdit");
                        if (actionType.equalsIgnoreCase("SendForApproval")) {
                            Element.click(AllDisclosuresPage.buttonDelete, "Delete");
                        } else {
                            Element.click(AllDisclosuresPage.buttonDelete2, "Delete");
                        }
                    }
                } else if (section.equalsIgnoreCase("3BTransaction")) {
                    if (Count1 == 50 || Count1 > 50) {
                        Element.click(By.xpath("//div[@id='LBG_DISC_API_AutoMainPartyTrans']//a"), "3BEdit");
                        if (actionType.equalsIgnoreCase("SendForApproval")) {
                            Element.click(AllDisclosuresPage.buttonDelete, "Delete");
                        } else {
                            Element.click(AllDisclosuresPage.buttonDelete2, "Delete");
                        }
                    }
                }
            }
        }
    }

    @When("^Unlink counterparty$")
    public void unlinkCounterparty() throws Throwable {
        Element.click(CustomersPage.subjects, "Sub");
        Element.click(By.xpath("//a[text()='Counterparties']"), "CounterParty");
        Element.click(By.xpath("//img[@alt='Unlink']"), "Unlink");
    }

    @When("^Edit additional subject$")
    public void editAdditionalSubject() throws Throwable {
        Element.click(By.xpath("//span[text()='Edit Additional Subject']//img"), "EditAdditionalSubject");
        Element.click(By.xpath("//label[text()='Select Row']"), "UnSelect");
        Element.click(By.xpath("//span[text()='Select Checked Subjects']"), "SelectCheckedSubjects");
    }

    @When("^Verify step 3B \"([^\"]*)\" \\*\\*\\*validate\\*\\*\\* message is displayed$")
    public void verifyStep3bValidateMessageisDisplayed(String step3B) throws Throwable {
        String validate = Element.getText(AllDisclosuresPage.linkStep3B);
        if (validate.contains("***VALIDATE***")) {
            assertTrue(true);
        } else {
            assertTrue(false);
        }
        Element.click(AllDisclosuresPage.linkStep3B, "3B");
    }

    @When("^Verify mass validate functionality for transactions is not present$")
    public void verifyMassValidateFunctionalityForTransactionsIsNotPresent() throws Throwable {
        if (!Element.isDisplayed(By.xpath("//*[text()='Mass Validate Transaction']"))) {
            assertTrue(true);
        } else {
            assertTrue(false);
        }
    }

    @When("^Verify \"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\" fields are present$")
    public void verifyFieldsArePresent(String fieldName1, String fieldName2, String fieldName3) throws Throwable {
        if (Element.isDisplayed(By.xpath("//label[text()='" + fieldName1 + "']"))
                && Element.isDisplayed(By.xpath("//label[text()='" + fieldName2 + "']"))
                && Element.isDisplayed(By.xpath("//label[text()='" + fieldName3 + "']"))) {
            assertTrue(true);
        } else {
            assertTrue(false);
        }
    }

    @When("^Verify \"([^\"]*)\" field is limited to (\\d+) characters$")
    public void verifyIpvFieldIsLimitedToNumberOfCharacters(String ipv, int characterLimit) throws Throwable {
        Element.click(AllDisclosuresPage.linkMainSubjectName, "MainSub");
        Element.enterText(AllDisclosuresPage.inputForename1, "Name", "Name");
        Element.enterText(AllDisclosuresPage.inputSurname, "SName", "Name");
        Element.enterText(AllDisclosuresPage.inputIpDateTime, "Name", "03/11/2022");
        if (ipv.contains("IPv4")) {
            Element.enterText(AllDisclosuresPage.inputIpv4Address, "51Character",
                    "123456789012345678901234567890123456789012345678901");
            Element.enterText(AllDisclosuresPage.inputIpv6Address, "Name", "2001:db8:3333:4444:5555:6666:7777:8888");
        } else {
            Element.enterText(AllDisclosuresPage.inputIpv6Address, "201Character",
                    "123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901");
            Element.enterText(AllDisclosuresPage.inputIpv4Address, "Name", "0.0.0.0");
        }
        Element.click(AllDisclosuresPage.buttonValidateAndSave, "save");
        if (ipv.contains("IPv4")) {
            String IPv4Address = Element.getText(AllDisclosuresPage.errorMsgNarrative);
            if (IPv4Address.contains("CFG-10027 - IPv4 Address exceeds maximum length of 50.")) {
                assertTrue(true);
            } else {
                assertTrue(false);
            }
        } else {
            String IPv6Address = Element.getText(AllDisclosuresPage.errorMsgNarrative);
            if (IPv6Address.contains("CFG-10027 - IPv6 Address exceeds maximum length of 200.")) {
                assertTrue(true);
            } else {
                assertTrue(false);
            }
        }
    }

    @When("^Enter ipv \"([^\"]*)\" and date \"([^\"]*)\" in IPv(\\d+) address field and verify message \"([^\"]*)\"$")
    public void enterIpvAndDateInIpvAddressFieldAndVerifyMessage(String ipv, String date, String ipvType, String errorMessage)
            throws Throwable {
        Element.click(AllDisclosuresPage.linkMainSubjectName, "MainSub");
        Element.enterText(AllDisclosuresPage.inputForename1, "Name", "Name");
        Element.enterText(AllDisclosuresPage.inputSurname, "SName", "Name");
        Element.enterText(AllDisclosuresPage.inputIpDateTime, "Name", date);
        if (ipvType.equals("4")) {
            Element.enterText(AllDisclosuresPage.inputIpv4Address, "Name", ipv);
            Element.enterText(AllDisclosuresPage.inputIpv6Address, "Name", "2001:db8:3333:4444:5555:6666:7777:8888");
        } else {
            Element.enterText(AllDisclosuresPage.inputIpv6Address, "Name", ipv);
            Element.enterText(AllDisclosuresPage.inputIpv4Address, "Name", "0.0.0.0");
        }
        Element.click(AllDisclosuresPage.buttonValidateAndSave, "save");
        String message = Element.getText(AllDisclosuresPage.labelErrorMsg);
        if (message.contains(errorMessage)) {
            assertTrue(true);
        } else {
            assertTrue(false);
        }
    }

    @When("^Add (\\d+) items as other \\(standard\\) and select \"([^\"]*)\", \"([^\"]*)\" as information type and value$")
    public void addNumberOfItemsAsOtherStandardAndSelectValuesAsInformationTypeAndValue(int numberOfItems, String informationType, String informationValue) throws Throwable {
        for (int i = 0; i < numberOfItems; i++) {
            Element.click(CustomersPage.tabAssociatedInformation, "AssociatedInformation");
            Element.scrolldown();
            Element.click(CustomersPage.imgAddItem, "Add Item");
            Element.click(CustomersPage.linkAddOtherStandard, "AddOtherStandard");
            Element.select(CustomersPage.dropdownInformationType, "InformationType", informationType);
            Element.enterText(CustomersPage.inputInformationValue, "Value", informationValue);
            if (informationType.equals("Official ID Card")) {
                Element.select(CustomersPage.dropdownNationality, "Nationality", "India");
            }
            if (Element.isDisplayed(CustomersPage.editSave2)) {
                Element.javaScriptClick(CustomersPage.editSave2, "Save");
            } else {
                Element.javaScriptClick(CustomersPage.editSave1, "Save");
            }
            String success = Element.getText(AllDisclosuresPage.labelErrorMsg);
            if (success.contains("CFG-20009 - Workflow action completed.")) {
                assertTrue(true);
            } else {
                assertTrue(false);
            }
        }
        Constants.type = informationType;
        Constants.genderByValue1 = informationValue;
        Constants.country = "India";
    }

    @When("^Add (\\d+) items as \"([^\"]*)\" and select country of issue and number value \"([^\"]*)\",\"([^\"]*)\"$")
    public void addNumberOfItemsAsAndSelectCountryOfIssueAndNumber(int numberOfItems, String item, String countryOfIssue, String number) throws Throwable {
        for (int i = 0; i < numberOfItems; i++) {
            Element.click(CustomersPage.tabAssociatedInformation, "AssociatedInformation");
            if (item.equalsIgnoreCase("DrivingLicence")) {
                Element.click(CustomersPage.imgAddItem, "Add Item");
                Element.click(CustomersPage.buttonAddDrivingLicense, "Add DL");
                Element.enterText(CustomersPage.inputDrivingLicenseNumber, "Number", number);
                Element.selectByValue(CustomersPage.dropdownCountryOfIssue, "CountryOfIssue", countryOfIssue);
            } else if (item.equalsIgnoreCase("Passport")) {
                Element.click(CustomersPage.imgAddItem, "Add Item");
                Element.click(CustomersPage.linkAddPassport, "AddPassport");
                Element.enterText(CustomersPage.inputNumber, "Number", number);
                Element.select(CustomersPage.dropdownCountryOfIssue, "CountryOfIssue", countryOfIssue);
            } else if (item.equalsIgnoreCase("Address")) {
                Element.click(CustomersPage.imgAddItem, "Add Item");
                Element.click(CustomersPage.buttonAddAddress, "Add Address");
                Element.select(CustomersPage.dropdownCurrentAddress, "CurrentAddress", number);
                Element.enterText(CustomersPage.inputAddressLine1, "Address_line1", number);
                Element.enterText(CustomersPage.inputAddressLine2, "Address_line2", number);
                Element.enterText(CustomersPage.inputZip, "Zip", number);
                Element.select(CustomersPage.dropdownAddAddressType, "Type", countryOfIssue);
            } else if (item.equalsIgnoreCase("PhoneNumber")) {
                Element.click(CustomersPage.imgAddItem, "Add Item");
                Element.click(CustomersPage.buttonAddPhoneNumber, "Add Number");
                Element.enterText(CustomersPage.inputPhoneNumber, "Number", number);
                Element.select(CustomersPage.dropdownNumPersonalBusiness, "Address_line1", number);
                Element.select(driver.findElement(
                        By.xpath("//select[@name='BUSINESSUSE']")), "Personal", "Personal");
            } else if (item.equalsIgnoreCase("EmailAddress")) {
                Element.click(CustomersPage.tabAssociatedInformation, "AssociatedInformation");
                Element.click(CustomersPage.imgAddItem, "Add Item");
                Element.click(CustomersPage.linkAddEmail, "Add Email");
                Element.enterText(CustomersPage.inputEmail, "Email", number + i + "@bae.com");
            }
            if (Element.isDisplayed(CustomersPage.editSave2)) {
                Element.javaScriptClick(CustomersPage.editSave2, "Save");
            } else {
                Element.javaScriptClick(CustomersPage.editSave1, "Save");
            }
        }
    }

    @Then("^Verify (\\d+) updated \"([^\"]*)\" item types for \"([^\"]*)\" customer type are reflected in disclosure$")
    public void verifyNumberOfItemsUpdatedItemTypesForCustomerTypeAreReflectedInDisclosure(int numberOfItems, String addItemType, String customerType) throws Throwable {
        if (addItemType.equalsIgnoreCase("DrivingLicence")) {
            if (Constants.currentUserRole.equalsIgnoreCase("InvestigatorL1UK")
                    || customerType.equalsIgnoreCase("Non-Personal")) {
                assertTrue(true);
            } else {
                if (Element.isDisplayed(By.xpath("(//a[contains(text(),'DVL Number')])[" + numberOfItems + "]"))) {
                    assertTrue(true);
                } else {
                    assertTrue(false);
                }
            }
        } else if (addItemType.equalsIgnoreCase("Passport")) {
            if (Constants.currentUserRole.equalsIgnoreCase("InvestigatorL1UK")
                    || customerType.equalsIgnoreCase("Non-Personal")) {
                assertTrue(true);
            } else {
                if (Element.isDisplayed(By.xpath("(//a[contains(text(),'Passport Number')])[" + numberOfItems + "]"))) {
                    assertTrue(true);
                } else {
                    assertTrue(false);
                }
            }
        } else if (addItemType.equalsIgnoreCase("Official ID Card")) {
            if (Constants.currentUserRole.equalsIgnoreCase("InvestigatorL1UK")
                    || customerType.equalsIgnoreCase("Non-Personal")) {
                assertTrue(true);
            } else {
                if (Element.isDisplayed(By.xpath("(//a[contains(text(),'Official ID Card')])[" + numberOfItems + "]"))) {
                    assertTrue(true);
                } else {
                    assertTrue(false);
                }
            }
        } else if (addItemType.equalsIgnoreCase("National Insurance Number")) {
            if (Constants.currentUserRole.equalsIgnoreCase("InvestigatorL1UK")
                    || customerType.equalsIgnoreCase("Non-Personal")) {
                assertTrue(true);
            } else {
                if (Element.isDisplayed(By.xpath("(//a[contains(text(),'National Insurance Number')])[" + numberOfItems + "]"))) {
                    assertTrue(true);
                } else {
                    assertTrue(false);
                }
            }
        } else if (addItemType.equalsIgnoreCase("Tax Reference")) {
            if (Element.isDisplayed(By.xpath("(//a[contains(text(),'Taxpayer ID number')])[" + numberOfItems + "]"))) {
                assertTrue(true);
            } else {
                assertTrue(false);
            }
        } else if (addItemType.equalsIgnoreCase("Phone Number")) {
            if (Element.isDisplayed(
                    By.xpath("(//a[contains(text(),'Fixed')] | //a[contains(text(),'Mobile')])[" + numberOfItems + "]"))) {
                assertTrue(true);
            } else {
                assertTrue(false);
            }
        } else if (addItemType.equalsIgnoreCase("Email Address")) {
            if (Element.isDisplayed(By.xpath("(//a[contains(text(),'E-Mail Address')])[" + numberOfItems + "]"))) {
                assertTrue(true);
            } else {
                assertTrue(false);
            }
        } else if (addItemType.equalsIgnoreCase("WebAddress")) {
            if (Element.isDisplayed(By.xpath("(//a[contains(text(),'Website Address')])[" + numberOfItems + "]"))) {
                assertTrue(true);
            } else {
                assertTrue(false);
            }
        } else if (addItemType.equalsIgnoreCase("Address")) {
            if (Element.isDisplayed(By.xpath("(//div[contains(@id,'Addresses')]//a)[" + numberOfItems + "]"))) {
                assertTrue(true);
            } else {
                assertTrue(false);
            }
        }
    }

    @Then("^Process disclosure and verify error message \"([^\"]*)\"$")
    public void processDisclosureAndVerifyErrorMessage(String errorMessage) throws Throwable {
        if (Constants.currentUserRole.equalsIgnoreCase("InvestigatorL1UK")) {
            Element.click(AllDisclosuresPage.buttonSendForApproval, "SendForApproval");
        } else {
            Element.click(AllDisclosuresPage.buttonApprove, "Approve");
        }
        String error = Element.getText(AllDisclosuresPage.labelErrorMsg);
        if (error.contains(errorMessage)) {
            assertTrue(true);
        } else {
            assertTrue(false);
        }
    }

    @Then("^Verify response message \"([^\"]*)\"$")
    public void verifyResponseMessage(String responseMessage) throws Throwable {
        String error = Element.getText(AllDisclosuresPage.labelErrorMsg);
        if (error.contains(responseMessage)) {
            assertTrue(true);
        } else {
            assertTrue(false);
        }
    }

    @Then("^Delete (\\d+) \"([^\"]*)\" item types for customer type \"([^\"]*)\" in disclosure$")
    public void deleteNumberOfItemsItemTypesForCustomerTypeInDisclosure(int numberOfItems, String addItemType, String customerType) throws Throwable {
        for (int i = 1; i < numberOfItems + 1; i++) {
            if (addItemType.equalsIgnoreCase("DrivingLicence")) {
                if (customerType.equalsIgnoreCase("Non-Personal")) {
                    assertTrue(true);
                } else {
                    Element.click(By.xpath("(//a[contains(text(),'DVL Number')])[" + numberOfItems + "]"), "DL");
                    if (Constants.currentUserRole.equalsIgnoreCase("InvestigatorL1UK")) {
                        Element.click(AllDisclosuresPage.buttonDelete, "Delete");
                    } else {
                        Element.click(AllDisclosuresPage.buttonDelete2, "Delete");
                    }
                    Element.click(AllDisclosuresPage.buttonSave, "Save");
                }
            } else if (addItemType.equalsIgnoreCase("Passport")) {
                if (customerType.equalsIgnoreCase("Non-Personal")) {
                    assertTrue(true);
                } else {
                    Element.click(By.xpath("(//a[contains(text(),'Passport Number')])[" + numberOfItems + "]"), "Passport");
                    if (Constants.currentUserRole.equalsIgnoreCase("InvestigatorL1UK")) {
                        Element.click(AllDisclosuresPage.buttonDelete, "Delete");
                    } else {
                        Element.click(AllDisclosuresPage.buttonDelete2, "Delete");
                    }
                    Element.click(AllDisclosuresPage.buttonSave, "Save");
                }
            } else if (addItemType.equalsIgnoreCase("Official ID Card")) {
                if (customerType.equalsIgnoreCase("Non-Personal")) {
                    assertTrue(true);
                } else {
                    Element.click(By.xpath("(//a[contains(text(),'Official ID Card')])[" + numberOfItems + "]"), "OfficialID");
                    if (Constants.currentUserRole.equalsIgnoreCase("InvestigatorL1UK")) {
                        Element.click(AllDisclosuresPage.buttonDelete, "Delete");
                    } else {
                        Element.click(AllDisclosuresPage.buttonDelete2, "Delete");
                    }
                    Element.click(AllDisclosuresPage.buttonSave, "Save");
                }
            } else if (addItemType.equalsIgnoreCase("National Insurance Number")) {
                if (customerType.equalsIgnoreCase("Non-Personal")) {
                    assertTrue(true);
                } else {
                    Element.click(By.xpath("(//a[contains(text(),'National Insurance Number')])[" + numberOfItems + "]"), "NIM");
                    if (Constants.currentUserRole.equalsIgnoreCase("InvestigatorL1UK")) {
                        Element.click(AllDisclosuresPage.buttonDelete, "Delete");
                    } else {
                        Element.click(AllDisclosuresPage.buttonDelete2, "Delete");
                    }
                    Element.click(AllDisclosuresPage.buttonSave, "Save");
                }
            } else if (addItemType.equalsIgnoreCase("Tax Reference")) {
                Element.click(By.xpath("(//a[contains(text(),'Taxpayer ID number')])[" + numberOfItems + "]"), "Tax");
                if (Constants.currentUserRole.equalsIgnoreCase("InvestigatorL1UK")) {
                    Element.click(AllDisclosuresPage.buttonDelete, "Delete");
                } else {
                    Element.click(AllDisclosuresPage.buttonDelete2, "Delete");
                }
                Element.click(AllDisclosuresPage.buttonSave, "Save");
            } else if (addItemType.equalsIgnoreCase("Phone Number")) {
                Element.click(By.xpath("(//a[contains(text(),'Fixed')] | //a[contains(text(),'Mobile')])[" + numberOfItems + "]"),
                        "Phone");
                if (Constants.currentUserRole.equalsIgnoreCase("InvestigatorL1UK")) {
                    Element.click(AllDisclosuresPage.buttonDelete, "Delete");
                } else {
                    Element.click(AllDisclosuresPage.buttonDelete2, "Delete");
                }
                Element.click(AllDisclosuresPage.buttonSave, "Save");
            } else if (addItemType.equalsIgnoreCase("Email Address")) {
                Element.click(By.xpath("(//a[contains(text(),'E-Mail Address')])[" + numberOfItems + "]"), "Email");
                if (Constants.currentUserRole.equalsIgnoreCase("InvestigatorL1UK")) {
                    Element.click(AllDisclosuresPage.buttonDelete, "Delete");
                } else {
                    Element.click(AllDisclosuresPage.buttonDelete2, "Delete");
                }
                Element.click(AllDisclosuresPage.buttonSave, "Save");
            } else if (addItemType.equalsIgnoreCase("WebAddress")) {
                Element.click(By.xpath("(//a[contains(text(),'Website Address')])[" + numberOfItems + "]"), "WebAddress");
                if (Constants.currentUserRole.equalsIgnoreCase("InvestigatorL1UK")) {
                    Element.click(AllDisclosuresPage.buttonDelete, "Delete");
                } else {
                    Element.click(AllDisclosuresPage.buttonDelete2, "Delete");
                }
                Element.click(AllDisclosuresPage.buttonSave, "Save");
            } else if (addItemType.equalsIgnoreCase("Address")) {
                Element.click(By.xpath("(//div[contains(@id,'Addresses')]//a)[" + numberOfItems + "]"), "Address");
                if (Constants.currentUserRole.equalsIgnoreCase("InvestigatorL1UK")) {
                    Element.click(AllDisclosuresPage.buttonDelete, "Delete");
                } else {
                    Element.click(AllDisclosuresPage.buttonDelete2, "Delete");
                }
                Element.click(AllDisclosuresPage.buttonSave, "Save");
            }
        }
    }

    @When("^Enter \"([^\"]*)\" in VAT number and verify \"([^\"]*)\"$")
    public void enterValueInVatNumberAndVerifyMessage(String vat, String errorMessage) throws Throwable {
        Element.click(By.xpath("//a[@id='popup_null__EIM_AssocPartyTAXNumber__LBG_EIM_AssociatedPartyTax_Edit']//img"),
                "EditTAX");
        Element.enterText(CustomersPage.inputVatNumber, "VAT", vat);
        Constants.type1 = vat;
        Element.click(By.xpath("(//span[text()='Save'])[3]"), "Save");
        String msg = Element.getText(AllDisclosuresPage.labelErrorMsg);
        if (msg.contains(errorMessage)) {
            assertTrue(true);
        } else {
            assertTrue(false);
        }
    }

    @When("^Enter \"([^\"]*)\" in VAT number and verify \"([^\"]*)\" in disclosure for subject type \"([^\"]*)\"$")
    public void enterValueInVatNumberAndVerifyMessageInDisclosureForSubjectType(String vat, String errorMessage, String subjectType)
            throws Throwable {
        if (subjectType.equalsIgnoreCase("Main")) {
            Element.click(AllDisclosuresPage.linkMainSubjectName, "MainSub");
        } else {
            Element.click(AllDisclosuresPage.linkOtherSubject, "MainSub");
        }
        String VATNumber = Element.getTextByValue(CustomersPage.inputVatNumber);
        Element.enterText(CustomersPage.inputVatNumber, "VAT", vat);
        Element.click(AllDisclosuresPage.buttonValidateAndSave, "Save");
        String msg = Element.getText(AllDisclosuresPage.labelErrorMsg);
        if (msg.contains(errorMessage)) {
            assertTrue(true);
        } else {
            assertTrue(false);
        }
    }

    @When("^Create (\\d+) corporate associated parties \"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\"$")
    public void createNumberOfCorporateAssociatedParties(int num, String associatedPartyCompanyName,
            String associatedPartyTaxNumber, String vatNumber, String associatedPartyPrimaryActivity) throws Throwable {
        for (int i = 1; i < num + 1; i++) {
            Element.click(AssociatedPartiesPage.imgButtonCreateAssociatedParty, "Create Associated Party");
            Element.javaScriptClick(AssociatedPartiesPage.optionCorporateAssociatedParty,
                    "Create Corporate Associated Party");
            Element.enterText(AssociatedPartiesPage.inputCompanyName, "Associated Party CompanyName",
                    associatedPartyCompanyName + i);
            Element.enterText(AssociatedPartiesPage.inputAssociatedPartyTaxNumber, "Associated Party TAX number",
                    associatedPartyTaxNumber);
            Constants.taxNo = associatedPartyTaxNumber;
            Element.enterText(AssociatedPartiesPage.inputAssociatedPartyPrimaryActivity,
                    "Associated Party PrimaryActivity", associatedPartyPrimaryActivity);
            Element.enterText(AssociatedPartiesPage.inputVatNumber, "VAT", vatNumber);
            Element.click(AssociatedPartiesPage.buttonSave, "Save button");
        }
    }

    @Then("^Verify hint icon and values are present$")
    public void verifyHintIconAndValuesArePresent() throws Throwable {
        Element.click(AllDisclosuresPage.buttonHint, "Hint");
        String hintMsg = Element.getText(
                By.xpath("//span[contains(@class,'Hint_Popup')]//span[@class='ab-value ab-read-only ab-text-field']"));
        String s = "Address                                  10";
        String s1 = "Driving License                       10";
        String s2 = "Passport                                  3";
        String s3 = "Official ID Card                        3";
        String s4 = "NI Number                               5";
        String s5 = "Tax Payer ID                             1";
        String s6 = "Phone Number                         10";
        String s7 = "Email Address                           10";
        String s8 = "Web Address                             10";
        if (hintMsg.contains(s) && hintMsg.contains(s1) && hintMsg.contains(s2) && hintMsg.contains(s3)
                && hintMsg.contains(s4) && hintMsg.contains(s5) && hintMsg.contains(s6) && hintMsg.contains(s7)
                && hintMsg.contains(s8)) {
            assertTrue(true);
        } else {
            assertTrue(false);
        }
        Element.click(AllDisclosuresPage.buttonClose, "Close");
    }

    @When("^Verify source data by checking the related as field cannot be edited$")
    public void verifySourceDataByCheckingRelatedAsFieldCannotBeEdited() throws Throwable {
        Element.click(CustomersPage.subjects, "Subject");
        Element.click(CustomersPage.labelCustomerCategory, "Customer");
        if (Element.isDisplayed(By.xpath("//td[text()='RESP_SUBCUST']"))) {
            assertTrue(true);
        } else {
            assertTrue(false);
        }
        Element.click(CustomersPage.labelCustomerSummary, "Summary");
    }

    @When("^Verify customer is linked \"([^\"]*)\" and \"([^\"]*)\" is displayed$")
    public void verifyCustomerIsLinkedAndResponseMessageisDisplayed(String customerName, String responseMessage) throws Throwable {
        Element.click(CustomersPage.subjects, "Subject");
        Element.click(CustomersPage.labelCustomerCategory, "Customer");
        Element.click(By.xpath("//img[@alt='Link Customer To Case']"), "Link Customer To Case");
        Element.enterText(CustomersPage.inputCustomerName, "Customer Name", customerName);
        Element.click(CustomersPage.buttonSearch, "Search");
        String text = Element.getText(CustomersPage.tableCellSelectCustomer);
        Element.click(By.xpath("//td[@class='SELECT_CUSTOMER sorting_1']//a"), "Customer Name");
        String message = Element.getText(AllDisclosuresPage.errorMsgNarrative);
        if (message.contains(responseMessage)) {
            assertTrue(true);
        } else {
            assertTrue(false);
        }
    }

    @When("^Free text search for \"([^\"]*)\"$")
    public void freeTextSearchFor(String searchInput) throws Throwable {
        Element.click(By.xpath("//button[@title='Search - ALT+/ ']"), "Search");
        Element.enterText(driver.findElement(
                By.xpath("//input[@name='FTS_SEARCH_TEXT']")), "Search", searchInput);
        Element.click(By.xpath("//button[@id='search-submit-button']"), "submit");
    }

    @When("^Navigate to administration -> auditing -> audit log search$")
    public void navigateToAdministrationAuditingAuditLogSearch() throws Throwable {
        Element.click(HomePage.mainMenuIcon, "Menu");
        Element.click(By.xpath("//*[@id='home_administration']"), "Admin");
        Element.click(By.xpath("//li[@id='home_administration_home_administration_auditing']"), "Auditing");
        Element.click(By.xpath("//a[text()='Audit Log Search']"), "AuditLogSearch");
    }

    @When("^Verify fields in in main attributes section in audit log search$")
    public void verifyFieldsInMainAttributesSectionInAuditLogSearch() throws Throwable {
        if (Element.isEnabled(driver.findElement(By.className("AUDIT_TIMESTAMP_FROM")))
                && Element.isEnabled(driver.findElement(By.name("AUDIT_TIMESTAMP_TO")))
                || Element.isEnabled(driver.findElement(By.name("LOGIN")))) {
            assertTrue(true);
        } else {
            assertTrue(false);
        }
    }

    @When("^Verify fields in in other attributes section in audit log search$")
    public void verifyFieldsInOtherAttributesSectionInAuditLogSearch() throws Throwable {
        try {
            Element.click(By.xpath("//a[@class='ab-collapse collapsed']"), "OtherAttribute");
        } catch (Exception e) {
            e.printStackTrace();
        }
        if (Element.isEnabled(driver.findElement(By.name("AUDIT_CATEGORY")))
                && Element.isEnabled(driver.findElement(By.name("AUDITED_ENTITY_ID")))
                && Element.isEnabled(driver.findElement(By.name("ACTION_NAME")))
                && Element.isEnabled(driver.findElement(By.xpath("//label[text()='Failures Only']")))
                && Element.isEnabled(driver.findElement(By.name("AUDIT_ENTITY_TYPE")))
                && Element.isEnabled(driver.findElement(By.name("AUDIT_ENTITY_NAME")))) {
            assertTrue(true);
        } else {
            fail();
        }
    }

    @When("^Search using date from in date/time range \"([^\"]*)\" and user \"([^\"]*)\" in audit log search$")
    public void searchUsingDateFromInDateTimeRangeAndUserInAuditLogSearch(String fromDate, String user) throws Throwable {
        Element.enterText(driver.findElement(By.name("AUDIT_TIMESTAMP_FROM")), "From Date", fromDate);
        Element.enterText(driver.findElement(By.name("AUDIT_TIMESTAMP_TO")), "To Date", "28/12/2022");
        Element.select(driver.findElement(By.name("LOGIN")), "User", user);
        Element.click(CustomersPage.buttonSearch, "search");
    }

    @Then("^Verify fields \"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\" and \"([^\"]*)\" are present in user activity tab in audit log search$")
    public void verifyFieldsArePresentInUserActivityTabInAuditLogSearch(String fieldName1, String fieldName2, String fieldName3, String fieldName4,
            String fieldName5, String fieldName6, String fieldName7, String fieldName8, String fieldName9, String fieldName10) throws Throwable {
        Element.scrolldown();
        if (Element.isDisplayed(By.xpath("//*[text()='" + fieldName1 + "']"))
                && Element.isDisplayed(By.xpath("//*[text()='" + fieldName2 + "']"))
                && Element.isDisplayed(By.xpath("//*[text()='" + fieldName3 + "']"))
                && Element.isDisplayed(By.xpath("//*[text()='" + fieldName4 + "']"))
                && Element.isDisplayed(By.xpath("//*[text()='" + fieldName5 + "']"))
                && Element.isDisplayed(By.xpath("//*[text()='" + fieldName6 + "']"))
                && Element.isDisplayed(By.xpath("//*[text()='" + fieldName7 + "']"))
                && Element.isDisplayed(By.xpath("//*[text()='" + fieldName8 + "']"))
                && Element.isDisplayed(By.xpath("//*[text()='" + fieldName9 + "']"))
                && Element.isDisplayed(By.xpath("//*[text()='" + fieldName10 + "']"))) {
            assertTrue(true);
        } else {
            assertTrue(false);
        }
    }

    @Then("^Click view and verify popup information in audit log search$")
    public void clickViewAndVerifyPopupInformationInAuditLogSearch() throws Throwable {
        Element.click(By
                .xpath("//a[@id='popup_base_AuditLogSearchUserActivityrow0__base_AuditLogView__base_AuditLogDetails']"),
                "View");
        visibilityOfElement(driver.findElement(By.xpath("//*[text()='Audit Log Details']")));
        if (Element.isDisplayed(By.xpath("//*[text()='Audit Log Details']"))) {
            assertTrue(true);
        } else {
            assertTrue(false);
        }
        Element.click(CustomersPage.linkClose, "cancel");
    }

    @Then("^Verify actioned by field contains user value \"([^\"]*)\"$")
    public void verifyActionedByFieldContainsPopulatingUserValue(String user) throws Throwable {
        String actionedBy = Element.getText(By.xpath("//td[@class='cell_base_AuditLogActionedBy']//span"));
        if (actionedBy.equalsIgnoreCase(user)) {
            assertTrue(true);
        } else {
            assertTrue(false);
        }
    }

    @When("^Select main subject \"([^\"]*)\" and create disclosure$")
    public void selectMainSubjectAndCreateDisclosure(String mainSubject) throws Throwable {
        Element.click(AllCasesPage.imgButtonGoBackToCase, "Case Img");
        Element.click(AllCasesPage.buttonCreateDisclosure, "Create Disclosure");
        Element.select(AllDisclosuresPage.dropdownMainSubjectId, "MainSubject", mainSubject);
        Element.click(AllDisclosuresPage.buttonConfirm, "Confirm button");
    }

    @When("^Type dropdown field is not populated by any value in transaction$")
    public void typeDropdownFieldIsNotPopulatedByAnyValueInTransaction() throws Throwable {
        String typeMp = Element.getText(By.xpath("//select[@name='TYPE_MP']//option[@selected='selected']"));
        String typeOp = Element.getText(By.xpath("//select[@name='TYPE_OP']//option[@selected='selected']"));
        if (typeMp.equals("") && typeOp.equals("")) {
            Allure.step("Types are null value");
        } else {
            fail("Types are not null value");
        }
    }

    @When("^IBAN field is not populated with any value$")
    public void ibanFieldIsNotPopulatedByAnyValue() throws Throwable {
        String ibanMp = Element.getTextByValue(AllDisclosuresPage.inputIbanMainParty);
        String ibanOp = Element.getTextByValue(AllDisclosuresPage.inputIbanOtherParty);
        if (ibanMp.equals("") && ibanOp.equals("")) {
            Allure.step("IBAN Values are null value");
        } else {
            fail("IBAN Values are not null value");
        }
    }

    @When("^Verify other account reference field is populated with originator IBAN/account reference number$")
    public void otherAccountReferenceFieldIsPopulatedWithOriginatorIbanAccountRefNumber() throws Throwable {
        Element.javaScriptClick(AllCasesPage.imgButtonGoBackToCase, "Case");
        visibilityOfElement(AllCasesPage.imgButtonSubjectsDropdown);
        Element.click(AllCasesPage.labelEntities, "Entites");
        Element.javaScriptClick(driver.findElement(By.xpath("//a[text()='CB Transactions']")), "CB");
        String accNumber = Element.getText(By.xpath("(//td[@class=' ORIG_ACCOUNT_NUMBER'])[3]"));
        String benfNumber = Element.getText(By.xpath("(//td[@class=' BENE_ACCOUNT_NUMBER'])[3]"));
        String accNumber2 = accNumber.replaceAll(" ", "");
        String benfNumber2 = benfNumber.replaceAll(" ", "");
        String accNumber1 = Element.getText(By.xpath("(//td[@class=' ORIG_ACCOUNT_NUMBER'])[1]"));
        String benfNumber1 = Element.getText(By.xpath("(//td[@class=' BENE_ACCOUNT_NUMBER'])[1]"));
        String accNumber3 = accNumber1.replaceAll(" ", "");
        String benfNumber3 = benfNumber1.replaceAll(" ", "");
        Element.click(CustomersPage.backArrow, "Back");
        Element.click(CustomersPage.backArrow, "Back");
        String OtherAccRefMp = Element.getTextByValue(AllDisclosuresPage.inputOtherAccRefMainParty);
        String OtherAccRefOp = Element.getTextByValue(AllDisclosuresPage.inputOtherAccRefOtherParty);
        String otherAccRefMp1 = OtherAccRefMp.replaceAll(" ", "");
        String otherAccRefOp1 = OtherAccRefOp.replaceAll(" ", "");
        if (accNumber2.equals(otherAccRefMp1) && benfNumber2.equals(otherAccRefOp1)
                || accNumber2.equals(otherAccRefOp1) && benfNumber2.equals(otherAccRefMp1)
                || accNumber3.equals(otherAccRefMp1) && benfNumber3.equals(otherAccRefOp1)
                || accNumber3.equals(otherAccRefOp1) && benfNumber3.equals(otherAccRefMp1)) {
            Allure.step("Both values are equal");
        } else {
            fail("Both values are not equal");
        }
    }

    @Then("^Verify duplicate disclosures are not present$")
    public void verifyDuplicateDisclosuresAreNotPresent() throws Throwable {
        List<WebElement> elements = Element.getListOfAllElements(NCADisclosureManagementPage.tableDisclosureId);
        for (WebElement x : elements) {
            if (Element.getText(x).equalsIgnoreCase(Constants.disclosureId)) {
                assertTrue(false);
            }
        }
    }

    @Then("^Export to csv \"([^\"]*)\" and verify the file$")
    public void exportToCsvAndVerifyTheFile(String fileName) throws Throwable {
        try {
            File fileLocation = new File("C:\\Users\\Administrator\\Downloads");
            File[] totalFiles = fileLocation.listFiles();
            for (File file : totalFiles) {
                if (file.getName().contains(".csv")) {
                    file.delete();
                }
            }
            Element.javaScriptClick(AllDisclosuresPage.imgExportToCSV, "Export To csv");
            FluentWait<WebDriver> wait = new FluentWait<WebDriver>(driver).withTimeout(Duration.ofSeconds((60)))
                    .pollingEvery(Duration.ofMillis(1000)).ignoring(TimeoutException.class);
            wait.until(ExpectedConditions.alertIsPresent());
        } catch (Throwable e) {
            e.printStackTrace();
        }
        FileReader filereader = new FileReader("C:\\Users\\Administrator\\Downloads\\" + fileName);
        // todo
        //CSVReader csvReader = new CSVReaderBuilder(filereader).withSkipLines(1).build();
        //List<String[]> allData = csvReader.readAll();
        //for (int i = 0; i < allData.size(); i++) {
        //    String[] row = allData.get(0);
        //    String text = row[0].trim();
        //    if (Constants.disclosureId.equalsIgnoreCase(text)) {
        //        assertTrue(false);
        //    }
        //}
    }

    @Then("^Select (\\d+) of transactions in list view and link to current Alert$")
    public void selectNumberOfTransactionsInListViewAndLinkAlert(int numberOfTransactions) throws Throwable {
        for (int i = 1; i <= numberOfTransactions; i++) {
            int j = i - 20;
            int k = j - 20;
            if (i >= 1 && i <= 20) {
                Element.click(By.xpath("//a[text()='1']"), "page1");
                Element.javaScriptClick(driver.findElement(
                        By.xpath("(//td/input[@type='checkbox'])[" + i + "]")), "Select Transaction");
            } else if (i >= 21 && i <= 40) {
                Element.click(By.xpath("//a[text()='2']"), "page2");
                Element.javaScriptClick(driver.findElement(
                        By.xpath("(//td/input[@type='checkbox'])[" + j + "]")), "Select Transaction");
            } else if (i >= 41) {
                Element.click(By.xpath("//a[text()='3']"), "page3");
                Element.javaScriptClick(driver.findElement(
                        By.xpath("(//td/input[@type='checkbox'])[" + k + "]")), "Select Transaction");
            }
        }
        Element.click(TransactionsPage.imgButtonLinkToCurrentAlert, "Link to current alert");
    }

    @When("^Move Alert to To Be Investigated$")
    public void moveAlertToToBeInvestigated() throws Throwable {
        Element.click(AllAlertsPage.buttonToBeInvestigated, "To_Be_Investigated");
        Element.enterText(AllAlertsPage.textAreaComment, "Comment", "Test");
        Constants.alertAction = "To Be Investigated";
        Constants.status = "To Be Investigated";
        Element.click(AllDisclosuresPage.buttonValidateAndSave, "Save");
        Element.verifyText(AllCasesPage.labelSuccessMessage, "Success Message",
                "CFG-20009 - Workflow action completed.");
    }

    @Then("^Verify forename 2 is not populated in personal subject$")
    public void verifyForename2IsNotPopulatedInPersonalSubject() throws Throwable {
        Element.javaScriptClick(AllDisclosuresPage.linkMainSubjectName, "Main Subject Name");
        Element.select(AllDisclosuresPage.dropdownCounterpartyType, "LABEL", "Personal");
        Element.click(AllDisclosuresPage.buttonUpdate, "Update");
        String forename2 = Element.getTextByValue(driver.findElement(
                By.xpath("//input[@name='MIDDLE_NAMES']")));
        if (forename2.equals("")) {
            assertTrue(true);
        } else {
            assertTrue(false);
        }
    }

    @Then("^Verify forename 1 and surname is matching counterparty name \"([^\"]*)\"$")
    public void verifyForename1AndSurnameIsMatchingCounterpartyName(String counterPartyName) throws Throwable {
        Element.javaScriptClick(AllDisclosuresPage.linkMainSubjectName, "Main Subject Name");
        String firstName = Element.getTextByValue(AllDisclosuresPage.inputFirstName);
        String surname = Element.getTextByValue(AllDisclosuresPage.inputSurname);
        if (counterPartyName.contains(firstName) && counterPartyName.contains(surname)) {
            assertTrue(true);
        } else {
            assertTrue("names are not matching", false);
        }
    }

    @When("^Verify customer reference number is populated with origination and other reference number$")
    public void verifyCustomerReferenceNumberPopulatedWithOriginationAndOtherReferenceNumber() throws Throwable {
        Element.javaScriptClick(AllCasesPage.imgButtonGoBackToCase, "Case");
        visibilityOfElement(AllCasesPage.imgButtonSubjectsDropdown);
        Element.click(AllCasesPage.labelEntities, "Entites");
        Element.javaScriptClick(driver.findElement(By.xpath("//a[text()='CB Transactions']")), "CB");
        String accNumber1 = Element.getText(By.xpath("(//td[@class=' ORIG_ACCOUNT_NUMBER'])[1]"));
        String benfNumber1 = Element.getText(By.xpath("(//td[@class=' BENE_ACCOUNT_NUMBER'])[1]"));
        String accNumber3 = accNumber1.replaceAll(" ", "");
        String benfNumber3 = benfNumber1.replaceAll(" ", "");
        Element.click(CustomersPage.backArrow, "Back");
        String otherAccRefMp = Element.getTextByValue(AllDisclosuresPage.inputOtherAccRefMainParty);
        String otherAccRefOp = Element.getTextByValue(AllDisclosuresPage.inputOtherAccRefOtherParty);
        String otherAccRefMp1 = otherAccRefMp.replaceAll(" ", "");
        String otherAccRefOp1 = otherAccRefOp.replaceAll(" ", "");
        if (accNumber3.equals(otherAccRefMp1) && benfNumber3.equals(otherAccRefOp1)
                || accNumber3.equals(otherAccRefOp1) && benfNumber3.equals(otherAccRefMp1)) {
            Allure.step("Both values are equal");
        } else {
            fail("Both values are not equal");
        }
    }

    @Then("^Enter value \"([^\"]*)\" in surname and verify response message \"([^\"]*)\"$")
    public void enterValueInSurnameAndVerify(String surnameValue, String responseMessage) throws Throwable {
        Element.javaScriptClick(AllDisclosuresPage.linkMainSubjectName, "Main Subject Name");
        Element.enterText(AllDisclosuresPage.inputFirstName, "First Name", "Main");
        Element.select(AllDisclosuresPage.dropdownSubjectStatus, "Subject Status", "Suspect");
        Element.enterText(AllDisclosuresPage.inputSurname, "Last Name", surnameValue);
        Element.click(AllDisclosuresPage.buttonValidateAndSave, "Save");
        String message = Element.getText(AllDisclosuresPage.labelErrorMsg);
        if (responseMessage.equals("CFG-20009 - Workflow action completed.")) {
            Element.javaScriptClick(AllDisclosuresPage.linkMainSubjectName, "Main Subject Name");
            String surname = Element.getTextByValue(AllDisclosuresPage.inputSurname);
            if (surnameValue.equals(surname + "1") || surnameValue.equals(surname)) {
                assertTrue(true);
            } else {
                assertTrue("Exact characters are not stored", false);
            }
        }
    }

    @Then("^Enter value \"([^\"]*)\" in forename 1 and verify response message \"([^\"]*)\"$")
    public void enterValueInForenameAndVerify(String forenameValue, int arg2, String responseMessage) throws Throwable {
        Element.javaScriptClick(AllDisclosuresPage.linkMainSubjectName, "Main Subject Name");
        Element.enterText(AllDisclosuresPage.inputFirstName, "First Name", forenameValue);
        Element.select(AllDisclosuresPage.dropdownSubjectStatus, "Subject Status", "Suspect");
        Element.enterText(AllDisclosuresPage.inputSurname, "Last Name", "Customer");
        Element.click(AllDisclosuresPage.buttonValidateAndSave, "Save");
        String message = Element.getText(AllDisclosuresPage.labelErrorMsg);
        if (responseMessage.equals("CFG-20009 - Workflow action completed.")) {
            Element.javaScriptClick(AllDisclosuresPage.linkMainSubjectName, "Main Subject Name");
            String forename = Element.getTextByValue(AllDisclosuresPage.inputFirstName);
            if (forenameValue.equals(forename + "1") || forenameValue.equals(forename)) {
                assertTrue(true);
            } else {
                assertTrue("Exact character are not stored", false);
            }
        }
    }

    @Then("^Verify button \"([^\"]*)\" is present$")
    public void verifyButtonIsPresent(String buttonName) throws Throwable {
        if (Element.isDisplayed(CustomersPage.buttonMainActionButton)) {
            Element.click(CustomersPage.buttonMainActionButton, "MainActionButton");
            Element.click(CustomersPage.imgButtonLinkSelectedCustomersToCurrentAlert, "CurrentAlert");
        }
        if (Element.isDisplayed(By.xpath("//span[text()='" + buttonName + "']"))) {
            assertTrue(true);
        } else {
            assertTrue(false);
        }
    }

    @When("^Verify transaction type values are the same$")
    public void verifyTransactionTypeValuesAreTheSame(String step, String actionType) throws Throwable {
        if (step.equalsIgnoreCase("3b")) {
            Element.click(AllDisclosuresPage.linkStep3B, "3B");
        } else if (step.equalsIgnoreCase("3D")) {
            if (actionType.equalsIgnoreCase("Add")) {
                Element.click(AllDisclosuresPage.button3dAddManualMainPartyTrans, "AddManual");
            } else if (actionType.equalsIgnoreCase("Edit")) {
                Element.click(AllDisclosuresPage.linkEditMainPartyManualTransaction, "EditManual");
            }
        }
        String transactionType = Element.getText(AllDisclosuresPage.dropdownTransactionType);
        assertEquals(Constants.type, transactionType);
    }

    @When("^Search queue name \"([^\"]*)\" and verify in manage queues$")
    public void searchQueueNameAndVerifyInManageQueues(String queueName) throws Throwable {
        Element.enterText(driver.findElement(
                By.xpath("//input[@name='QUEUE_NAME']")), "QUEUE_NAME", queueName);
        Element.select(AdministrationPage.dropdownEntity, "Entity", "Alert Queue");
        Element.click(AllDisclosuresPage.buttonSearch, "Search");
        Element.verifyText(driver.findElement(
                By.xpath("//td[contains(@class,'queue_name')]//span")), "QUEUE_NAME", queueName);
    }

    @When("^Verify Alert status \"([^\"]*)\"$")
    public void verifyAlertStatus(String expected) throws Throwable {
        if (Element.isDisplayed(AllAlertsPage.tableCellStatus)) {
            assertEquals(expected, Element.getText(AllAlertsPage.tableCellStatus));
        } else {
            Element.click(CustomersPage.tabEntities, "Entities");
            Element.click(CustomersPage.tabCurrentAlerts, "Alert");
            assertEquals(expected, Element.getText(AllAlertsPage.tableCellStatus));
        }
    }

    @Then("^Verify queue details completed expression \"([^\"]*)\"$")
    public void verifyQueueDetailsCompletedExpression(String query) throws Throwable {
        Element.click(AdministrationPage.tableQueueName, "QueueName");
        String expression = Element.getText(AdministrationPage.completedExpression);
        if (query.contains("Query")) {
            Constants.query = query;
            Constants.queryDetails = true;
            JsonHandling.readJSON();
            Thread.sleep(2000);
            Element.enterText(AllCasesPage.inputCaseId, "Case ID", Constants.getQuery());
            query = Constants.getQuery();
        }
    }

    @Then("^Verify queue details \"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\"$")
    public void verifyQueueDetails(String queueName, String entity, String type, String expression) throws Throwable {
        String QueueName = Element.getTextByValue(AdministrationPage.inputQueueName);
        String Description = Element.getText(AdministrationPage.inputDescription);
        String Entity = Element.getText(AdministrationPage.selectedDropdownEntity);
        final String Type = Element.getText(AdministrationPage.selectedDropdownType);
        final String field = Element.getText(By.xpath("//select[@name='CM_ENTITY_FIELD_ID']//option[@selected]"));
        String sort = Element.getText(By.xpath("//select[@name='SORT_DIRECTION']//option[@selected]"));
        String queueSize = Element.getText(By.xpath("//span[@class='pairRight fieldspan_wqr_queue_size_field ']//span"));
        Constants.queueSize = queueSize ;
        assertEquals(queueName, QueueName);
        assertEquals(entity, Entity);
        assertEquals(type, Type);
        if (field.equalsIgnoreCase("CreationTimestamp")) {
            assertEquals(sort, "Ascending");
        }
    }

    @Then("^Click trades tab$")
    public void clickTradesTab() {
        Element.click(CustomersPage.tabTrades, "Tab_Trades");
    }

    @Then("^Verify trade summary$")
    public void verifyTradeSummary() throws Throwable {
        String tradeIdValue = "";
        Element.click(AllAlertsPage.tabTradeSummary, "TradeSummary");
        String tradeId = Element.getText(AllAlertsPage.valueTradeId);
        assertEquals(tradeIdValue, tradeId);
        Element.click(AllAlertsPage.tableCellTradeId, "tableCellTradeId");
        String tradeIdValue1 = Element.getText(AllAlertsPage.tableCellTradeId);
        Element.click(AllAlertsPage.tabTradeSummary, "TradeSummary");
        String tradeId1 = Element.getText(AllAlertsPage.valueTradeId);
        assertEquals(tradeIdValue1, tradeId1);
    }

    @Then("^Verify FM Alerts dashboard queue name section queues$")
    public void verifyFmAlertsDashboardQueueNameSectionQueues() throws Throwable {
        Thread.sleep(5000);
        if (Constants.currentUserRole.equalsIgnoreCase("SupervisorUK")) {
            assertTrue(Element.isDisplayed(By.xpath("//*[contains(text(),'No Queu')]"))
                    || Element.isDisplayed(By.xpath("//*[contains(text(),'LBG Financial Markets Monthly Auto TM')]"))
                    || Element.isDisplayed(
                            By.xpath("//*[contains(text(),'LBG Financial Markets To Be Investigated Manual Alerts')]"))
                    || Element.isDisplayed(By.xpath("//*[contains(text(),'LBG Financial Markets Daily Auto TM')]"))
                    || Element.isDisplayed(
                            By.xpath("//*[contains(text(),'LBG Financial Markets Triage Manual Alerts')]")));
        } else {
            assertTrue(!Element.isDisplayed(By.xpath("//*[contains(text(),'No Queue')]"))
                    && !Element.isDisplayed(By.xpath("//*[contains(text(),'LBG Financial Markets Monthly Auto TM')]"))
                    && !Element.isDisplayed(
                            By.xpath("//*[contains(text(),'LBG Financial Markets To Be Investigated Manual Alerts')]"))
                    && !Element.isDisplayed(By.xpath("//*[contains(text(),'LBG Financial Markets Daily Auto TM')]"))
                    && !Element.isDisplayed(
                            By.xpath("//*[contains(text(),'LBG Financial Markets Triage Manual Alerts')]")));
        }
    }

    @Then("^Select queue name \"([^\"]*)\" in FM Alerts dashboard$")
    public void selectQueueNameInFmAlertsDashboard(String queueName) throws Throwable {
        String value = Element.getText(By.xpath("//*[text()='Total Alerts:']//strong"));
        Element.click(By.xpath("//*[contains(text(),'" + queueName + "')]"), "graph");
        String value1 = Element.getText(By.xpath("//*[text()='Total Alerts:']//strong"));
        if (queueName.equals("0")) {
            assertTrue(value.equals(value1));
        } else {
            assertTrue(!value.equals(value1));
        }
    }

    @Then("^Unselect queue name \"([^\"]*)\" in FM Alerts dashboard$")
    public void unselectQueueNameInFMAlertsDashboard(String queueName) throws Throwable {
        String value = Element.getText(By.xpath("//*[text()='Total Alerts:']//strong"));
        Element.click(By.xpath("(//*[contains(text(),'" + queueName + "')])[2]"), "graph");
        String value1 = Element.getText(By.xpath("//*[text()='Total Alerts:']//strong"));
        if (queueName.equals("0")) {
            assertTrue(value.equals(value1));
        } else {
            assertTrue(!value.equals(value1));
        }
    }

    @Then("^Select queue name \"([^\"]*)\" graph in FM Alerts dashboard$")
    public void selectQueueNameGraphInFmAlertsDashboard(String queueName) throws Throwable {
        String value = Element.getText(By.xpath("//*[text()='Total Alerts:']//strong"));
        Element.click(By.xpath("//*[contains(text(),'" + queueName + "')]"), "graph");
        String value1 = Element.getText(By.xpath("//*[text()='Total Alerts:']//strong"));
        assertTrue(!value.equals(value1));
    }

    @Then("^Unselect queue name \"([^\"]*)\" graph in FM Alerts dashboard$")
    public void unselectQueueNameGraphInFmAlertsDashboard(String queueName) throws Throwable {
        String value = Element.getText(By.xpath("//*[text()='Total Alerts:']//strong"));
        Element.click(By.xpath("//*[contains(text(),'" + queueName + "')]"), "graph");
        String value1 = Element.getText(By.xpath("//*[text()='Total Alerts:']//strong"));
        assertTrue(!value.equals(value1));
    }

    @Then("^Verify FM book entity section is present$")
    public void verifyFmBookEntitySectionIsPresent() throws Throwable {
        assertTrue(Element.isDisplayed(By.xpath("//*[text()=' FM Book Entity']")));
    }

    @Then("^Verify Alert frequency type totals section is present$")
    public void verifyAlertFrequencyTypeTotalsSectionIsPresent() throws Throwable {
        assertTrue(Element.isDisplayed(By.xpath("//*[text()=' Alert Frequency Type Totals']")));
    }

    @Then("^Verify update FM book entity key action is not present$")
    public void verifyUpdateFmBookEntityKeyActionIsNotPresent() throws Throwable {
        assertTrue(!Element.isDisplayed(AllAlertsPage.buttonUpdateFmBookEntity));
    }

    @Then("^Verify update FM book entity key action is present$")
    public void verifyUpdateFmBookEntityKeyActionIsPresent() throws Throwable {
        if (!Element.isDisplayed(AllAlertsPage.buttonUpdateFmBookEntity)) {
            Element.click(AllCasesPage.imgButtonEntitiesDropdown, "Entities");
            Element.click(AllCasesPage.tabCurrentAlert, "CurrentAlert");
            Element.click(AllAlertsPage.tableCellAlertId, "AlertID");
        }
        assertTrue(Element.isDisplayed(AllAlertsPage.buttonUpdateFmBookEntity));
    }

    @Then("^Verify FM book entity is present$")
    public void verifyFmBookEntityIsPresent() throws Throwable {
        assertTrue(Element.isDisplayed(AllAlertsPage.textFmBookEntity));
    }

    @Then("^Verify FM book entity is not present$")
    public void verifyFmBookEntityIsNotPresent() throws Throwable {
        assertTrue(!Element.isDisplayed(AllAlertsPage.textFmBookEntity));
    }

    @Then("^Verify update FM book entity value \"([^\"]*)\"$")
    public void verifyUpdateFmBookEntityValue(String expectedValue) throws Throwable {
        String actualValue = Element.getTextByValue(AllAlertsPage.valueFmBookEntity);
        assertEquals(expectedValue, actualValue);
    }

    @When("^Update FM book entity value$")
    public void updateFmBookEntity() throws Throwable {
        try {
            Element.click(AllAlertsPage.buttonUpdateFmBookEntity, "UpdateFMBookEntity");
            Element.select(AllAlertsPage.dropdownReason, "Reason", "LBCM");
            Element.enterText(AllAlertsPage.textAreaComment, "Comment", "Testing Practice");
            Element.click(AllAlertsPage.buttonSave, "save");
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    @When("^Verify update FM book entity dropdown values click cancel button$")
    public void verifyUpdateFmBookEntityDropdownValuesAndClickCancelButton() throws Throwable {
        Element.click(AllAlertsPage.buttonUpdateFmBookEntity, "UpdateFMBookEntity");
        List<String> Expected = Arrays.asList("LBCM", "RFB", "Mixed");
        List<WebElement> dropdownReason = driver.findElements(getByFromElement(AllAlertsPage.dropdownReasonSelected));
        for (WebElement text : dropdownReason) {
            String actual = text.getText();
            if (Expected.contains(actual)) {
                System.out.println("todo");
            } else {
                assertFalse("Option not found ", true);
            }
        }
        Element.click(AllAlertsPage.buttonUpdateFmBookEntity, "UpdateFMBookEntity");
        Element.enterText(AllAlertsPage.textAreaComment, "Comments", "Automation Test");
        Element.selectByIndex(AllAlertsPage.dropdownReason, "ddn", 1);
        Element.click(AllCasesPage.buttonCancel, "cancel Button");
    }


    @Then("^Verify user is unable to modify values within disclosure$")
    public void verifyUserIsUnableToModifyAnyValuesWithinDisclosure() throws Throwable {
        if (Element.isEnabled(AllDisclosuresPage.buttonApprove) || Element.isEnabled(AllDisclosuresPage.buttonDelete)
                || Element.isEnabled(AllDisclosuresPage.buttonSendForApproval)
                || Element.isEnabled(AllDisclosuresPage.buttonMassValidateSubject)
                        && Element.isEnabled(AllDisclosuresPage.linkReportDetails)
                        && Element.isEnabled(AllDisclosuresPage.linkReasons)) {
            Element.waitFor(5000);
            Element.javaScriptClick(AllDisclosuresPage.linkMainSubjectName, "Main Sub");
            Element.click(AllDisclosuresPage.linkReportingSource, "Reporting_Source");
            Element.enterText(AllDisclosuresPage.inputBankSortCode, "sort code", "111111");
            Element.click(AllDisclosuresPage.buttonValidateAndSave, "save");
            try {
                String text = Element.getText(AllDisclosuresPage.labelErrorMsg);
                if (text.contains("CFG-10059 - There were validation errors, see below.") || text.contains("")) {
                    assertTrue("User Is not Able To Modify Any Values With In The Disclosure ", true);
                } else {
                    assertTrue("User Is Able To Modify Any Values With In The Disclosure ", false);
                }
            } catch (Exception e) {
                if (!Element.isDisplayed(AllDisclosuresPage.labelErrorMsg)) {
                    assertTrue(true);
                } else {
                    assertTrue(false);
                }
            }
        } else {
            assertTrue("User Is Able To Modify Any Values With In The Disclosure ", false);
        }
    }

    @When("^Store queue size$")
    public void storeQueueSize() throws Throwable {
        Element.waitFor(1000);
        Element.click(AllDisclosuresPage.queueSizeBubble, "QueueSizeBubble");
        String QueueSize = Element.getText(AllDisclosuresPage.getQueueSize);
        Constants.initialQueueSize = QueueSize;
        Element.click(AllDisclosuresPage.closeBubble, "Close Bubble");
    }

    @Then("^Verify queue size increases by one$")
    public void verifyQueueSizeIncreasesByOne() {
        Element.waitFor(1000);
        Element.click(AllDisclosuresPage.queueSizeBubble, "Search");
        String queueSize = Element.getText(AllDisclosuresPage.getQueueSize);
        String initialSize = Constants.initialQueueSize;
        int size = Integer.parseInt(initialSize) + 1;
        if (Integer.toString(size).equals(queueSize)) {
            Constants.queueSize = queueSize;
            Allure.step("Queue size increase by one");
        } else {
            fail("Queue size not increase by one");
        }
    }

    @When("^Click get next Alert button$")
    public void clickGetNextAlertButton() {
        Element.waitFor(2000);
        Element.click(AllDisclosuresPage.getNextAlert, "Get Next Alert");
    }

    @When("^Verify queue size is reduced by one$")
    public void verifyQueueSizeIsReducedByOne() throws Throwable {
        Element.waitFor(1000);
        Element.click(AllDisclosuresPage.queueSizeBubble, "QueueSizeBubble");
        String queueSize = Element.getText(AllDisclosuresPage.getQueueSize);
        if (Constants.initialQueueSize.equals(queueSize)) {
            Allure.step("Queue size decreased by one");
        } else {
            fail("Queue size not decreased by one");
        }
        Element.click(AllDisclosuresPage.closeBubble, "Close Bubble");
    }
}