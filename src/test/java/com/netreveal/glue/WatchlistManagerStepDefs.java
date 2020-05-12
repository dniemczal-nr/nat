package com.netreveal.glue;

import com.netreveal.pages.menuItems.watchlistManager.BusinessAreaProcessingPage;
import com.netreveal.pages.menuItems.watchlistManager.StandardListPage;
import com.netreveal.pages.other.CommonListPage;
import com.netreveal.pages.other.ImportTransformerTypePage;
import com.netreveal.support.DatabaseOperations;
import com.netreveal.support.SimpleSupport;
import cucumber.api.java.en.Then;
import cucumber.api.java.en.When;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;

import java.sql.SQLException;

import static com.google.common.truth.Truth.assertThat;

public class WatchlistManagerStepDefs {

    private BusinessAreaProcessingPage businessAreaProcessingPage;
    private CommonListPage commonListPage;
    private DatabaseOperations databaseOperations;
    private ImportTransformerTypePage importTransformerTypePage;
    private Logger logger = LogManager.getLogger(AdministrationStepDefs.class);
    private SimpleSupport simpleSupport;
    private StandardListPage standardListPage;

    @When("^I select \"(.*)\" from Business Area dropdown on Business Area Processing page$")
    public void iSelectFromBusinessAreaDropdownOnBusinessAreaProcessingPage(String businessAreaOption) {
        businessAreaProcessingPage = BusinessAreaProcessingPage.initBusinessAreaProcessingPage();
        businessAreaProcessingPage.selectBusinessAreaOption(businessAreaOption);
    }

    @When("^I enter \"(.*)\" as Batch Name on Business Area Processing page$")
    public void iEnterAsBatchNameOnBusinessAreaProcessingPage(String batchName) {
        businessAreaProcessingPage = BusinessAreaProcessingPage.initBusinessAreaProcessingPage();
        businessAreaProcessingPage.enterBatchName(batchName);
    }

    @When("^I click on Next button on Business Area Processing page$")
    public void iClickOnNextButtonOnBusinessAreaProcessingPage() {
        businessAreaProcessingPage = BusinessAreaProcessingPage.initBusinessAreaProcessingPage();
        businessAreaProcessingPage.clickNextButton();
    }

    @When("^I click Process! button on Business Area Processing Confirmation page$")
    public void iClickProcessButtonOnBusinessAreaProcessingConfirmationPage() {
        businessAreaProcessingPage = BusinessAreaProcessingPage.initBusinessAreaProcessingPage();
        businessAreaProcessingPage.clickProcessButton();
    }

    @Then("^I assert that workflow action is completed successfully on Business Area Processing Succeeded page$")
    public void iAssertThatWorkflowActionIsCompletedSuccessfullyOnBusinessAreaProcessingSucceededPage() {
        businessAreaProcessingPage = BusinessAreaProcessingPage.initBusinessAreaProcessingPage();
        assertThat(businessAreaProcessingPage.isWorkflowActionCompletedSuccessfully()).isTrue();
    }

    @Then("^I assert that Number of Records for \"(.*)\" is greater than \"(\\d+)\" on Business Area Processing "
            + "Succeeded page$")
    public void iAssertThatNumberOfRecordsForIsGreaterThanOnBusinessAreaProcessingSucceededPage(String batchName,
            int expectedNumberOfRecords) {
        businessAreaProcessingPage = BusinessAreaProcessingPage.initBusinessAreaProcessingPage();
        assertThat(businessAreaProcessingPage.getNumberOfRecordsValueForSelectedBatch(batchName))
                .isGreaterThan(expectedNumberOfRecords);
    }

    @Then("^I assert that Alerting Records for \"(.*)\" is at least \"(\\d+)\" on Business Area Processing "
            + "Succeeded page$")
    public void iAssertThatAlertingRecordsForIsAtLeastOnBusinessAreaProcessingSucceededPage(String batchName,
            int expectedAlertingRecords) {
        businessAreaProcessingPage = BusinessAreaProcessingPage.initBusinessAreaProcessingPage();
        assertThat(businessAreaProcessingPage.getAlertingRecordsValueForSelectedBatch(batchName))
                .isAtLeast(expectedAlertingRecords);
    }

    @Then("^I check if batch processing is not currently running on database$")
    public void iCheckIfBatchProcessingIsNotCurrentlyRunningOnDatabase() throws SQLException {
        databaseOperations = new DatabaseOperations();
        assertThat(databaseOperations.getBatchProcessingStatus()).isEmpty();
    }

    @When("^I wait until \"(.*)\" is no longer processing on Business Area Processing Succeeded page$")
    public void iWaitUntilIsNoLongerProcessingOnBusinessAreaProcessingSucceededPage(String batchName) {
        businessAreaProcessingPage = BusinessAreaProcessingPage.initBusinessAreaProcessingPage();
        businessAreaProcessingPage.waitUntilEndTimeIsVisible(batchName);
    }

    @When("^I click on first list from List section on Standard List Manager page$")
    public void iClickOnFirstListFromListSectionOnStandardListManagerPage() {
        standardListPage = StandardListPage.initStandardListPage();
        standardListPage.clickFistListFromListsSection();
    }

    @When("^I click on Import List button on Common List page$")
    public void iClickOnImportListButtonOnCommonListPage() {
        commonListPage = CommonListPage.initCommonListPage();
        commonListPage.clickImportList();
    }

    @When("^I click on Next button on Import Transformer Type page$")
    public void iClickOnNextButtonOnImportTransformerTypePage() {
        importTransformerTypePage = ImportTransformerTypePage.initImportTransformerTypePage();
        importTransformerTypePage.clickNextButton();
    }

    @Then("^I assert that Entire File Path contains \"(.*)\" caption on Import Transformer Type page$")
    public void iAssertThatEntireFilePathContainsCaptionOnImportTransformerTypePage(String fileUploadCaption) {
        importTransformerTypePage = ImportTransformerTypePage.initImportTransformerTypePage();
        assertThat(importTransformerTypePage.getFileUploadButtonCaption()).contains(fileUploadCaption);
    }
}
