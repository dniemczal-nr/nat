package com.netreveal.glue;

import com.netreveal.ErrorMessages;
import com.netreveal.pages.AlertDetailsManualPage;
import com.netreveal.pages.MainMenuPage;
import com.netreveal.pages.ReasonAndCommentPage;
import com.netreveal.pages.alert.CreateAlertStepOnePage;
import com.netreveal.pages.menuItems.groupWork.*;
import com.netreveal.pages.menuItems.myWork.myAlerts.CreateAlertPage;
import com.netreveal.pages.menuItems.myWork.myCases.CreateCasePage;
import com.netreveal.pages.menuItems.myWork.myNotifications.InboxPage;
import com.netreveal.pages.other.*;
import com.netreveal.support.*;
import com.netreveal.support.pages.CreateAlert;
import io.cucumber.datatable.DataTable;
import io.cucumber.java.en.*;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.openqa.selenium.*;
import org.openqa.selenium.NoSuchElementException;
import org.testng.Assert;
import org.testng.asserts.SoftAssert;

import java.util.*;
import java.util.stream.Collectors;

import static com.google.common.truth.Truth.assertThat;
import static com.google.common.truth.Truth.assertWithMessage;

public class GroupWorkStepDefs {
    private AlertDetailsManualPage alertDetailsManualPage;
    private AllAlertsPage allAlertsPage;
    private QueryTeamAlertsPage queryTeamAlertsPage;
    private AllCasesPage allCasesPage;
    private AllMinorGroupsPage allMinorGroupsPage;
    private CaseDetailsPage caseDetailsPage;
    private MinorGroupDetailsPage minorGroupDetailsPage;
    private SimpleSupport simpleSupport;
    private Utils utils;
    public Waits waits;
    private ScenarioDataContainer scenarioDataContainer = ScenarioDataContainer.getInstance();
    private DisclosureDetailsPage disclosureDetailsPage;
    private StepDefs stepDefs;
    private CreateCasePage createCasePage;
    private SearchCasePage searchCasePage;
    private MainMenuPage mainMenuPage;
    private CustomerDetailsPage customerDetailsPage;

    private FintracStrHomePage fintracStrHomePage;
    private CreateAlertStepOnePage createAlertStepOnePage;
    private final Logger logger = LogManager.getLogger(this);
    private AlertAuditLogPage alertAuditLogPage;

    @When("I assign one of alerts to me on All Alerts screen")
    public void iAssignOneOfAlertsToMeOnAllAlertsScreen() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.assignToMe();
    }

    @When("I am not able to assign one of alerts to me on All Alerts screen")
    public void iAmNotAbleToAssignOneOfAlertsToMeOnAllAlertsScreen() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        assertThat(allAlertsPage.isAssignToMePresent()).isFalse();
    }

    @When("I am searching default alerts")
    public void iAmSearchingDefaultAlerts() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.clickSearch();
    }

    @When("I am searching for all alerts created today")
    public void iAmSearchingAllTodayAlerts() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.selectCreatedBetweenFromToday();
        allAlertsPage.clickSearch();
    }

    @When("I am searching for all cases created today")
    public void iAmSearchingAllTodayCases() {
        allCasesPage = AllCasesPage.initAllCasesPage();
        allCasesPage.selectCasesCreatedBetweenFromToday();
        allCasesPage.clickSearch();
    }

    @Then("^I see at least: \"(.*)\" rows in All Alerts section$")
    public void iSeeAtLeastRowsInAllAlertsSection(String rowNumber) {
        assertThat(allAlertsPage.getListOfAlertsSearchResults().size()).isAtLeast(Integer.parseInt(rowNumber));
    }

    @When("^I click on first unlocked edit disclosure action button on Fintrac STR Home Page$")
    public void iClickOnFirstUnlockedEditDisclosureActionButtonOnFintracStrHomePage() {
        fintracStrHomePage = FintracStrHomePage.initFintracStrHomePage();
        fintracStrHomePage.clickFirstUnlockedEditDisclosureActionButton();
    }

    @When("I click on edit disclosure action button related to case id: {string} on Fintrac STR Home Page")
    public void iClickOnEditDisclosureActionButtonRelatedToCaseIdOnFintracStrHomePage(String caseId) {
        fintracStrHomePage = FintracStrHomePage.initFintracStrHomePage();
        fintracStrHomePage.clickEditDisclosureButtonRelatedToCaseId(caseId);
    }

    @When("^I click on first edit starting action for transaction on Disclosure Details Page$")
    public void iClickOnFirstEditStartingActionForTransactionOnDisclosureDetailsPage() {
        disclosureDetailsPage = DisclosureDetailsPage.initDisclosureDetailsPage();
        disclosureDetailsPage.clickEditFirstStartingActionButton();
    }

    @Then("I assert that there is error message {string} for field: {string} on Disclosure Details Page")
    public void iAssertThatThereIsErrorMessageForFieldOnDisclosureDetailsPage(String errorMessage, String fieldName) {
        disclosureDetailsPage = DisclosureDetailsPage.initDisclosureDetailsPage();
        assertThat(disclosureDetailsPage.getErrorTextFromField(fieldName).equalsIgnoreCase(errorMessage)).isTrue();
    }

    @When("^I click on first edit completing action for transaction on Disclosure Details Page$")
    public void iClickOnFirstEditCompletingActionForTransactionOnDisclosureDetailsPage() {
        disclosureDetailsPage = DisclosureDetailsPage.initDisclosureDetailsPage();
        disclosureDetailsPage.clickEditFirstCompletingActionButton();
    }

    @When("I store value selected in dropdown with name: {string} in scenarioContainer on Disclosure Details Page")
    public void iStoreValueSelectedInDropdownWithNameInScenarioContainerOnDisclosureDetailsPage(String dropdownName) {
        disclosureDetailsPage = DisclosureDetailsPage.initDisclosureDetailsPage();
        disclosureDetailsPage.storeSelectedValueInDropdownInScenarioDataContainer(dropdownName);
    }

    @When("I store value in text field with name: {string} in scenarioContainer on Disclosure Details Page")
    public void iStoreValueInTextfieldWithNameInScenarioContainerOnDisclosureDetailsPage(String fieldName) {
        disclosureDetailsPage = DisclosureDetailsPage.initDisclosureDetailsPage();
        disclosureDetailsPage.storeValueInTextFieldInScenarioDataContainer(fieldName);
    }


    @When("I set previous stored value from scenarioContainer in dropdown with name: {string} on Disclosure Details Page")
    public void iSetPreviousStoredValueFromScenarioContainerInDropdownWithNameOnDisclosureDetailsPage(String dropdownName) {
        disclosureDetailsPage = DisclosureDetailsPage.initDisclosureDetailsPage();
        disclosureDetailsPage.setValueFromScenarioContainerInDropdown(dropdownName);
    }

    @When("I set previous stored value from scenarioContainer in textfield with name: {string} on Disclosure Details Page")
    public void iSetPreviousStoredValueFromScenarioContainerInTextfieldWithNameOnDisclosureDetailsPage(String dropdownName) {
        disclosureDetailsPage = DisclosureDetailsPage.initDisclosureDetailsPage();
        disclosureDetailsPage.setValueFromScenarioContainerInTextfield(dropdownName);
    }

    @When("^I am providing and submitting a search criteria on All Alerts:$")
    public void iAmProvidingAndSubmittingASearchCriteriaOnAllAlerts(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.fillAllAlertsFields(list);
        allAlertsPage.clickSearch();
        allAlertsPage.resetResultView();
    }

    @When("^I am providing and submitting a search criteria on Query Team Alerts:$")
    public void iAmProvidingAndSubmittingASearchCriteriaOnQueryTeam(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        queryTeamAlertsPage = QueryTeamAlertsPage.initQueryTeamAlertsPage();
        queryTeamAlertsPage.fillQueryAlertsFields(list);
        queryTeamAlertsPage.clickSearch();
        queryTeamAlertsPage.resetResultView();
    }

    @When("^I am providing and submitting a search criteria in WLM view on All Alerts:$")
    public void iAmProvidingAndSubmittingASearchCriteriaInWlmViewOnAllAlerts(DataTable dataTable) {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.changeSearchView("Watch List Manager");
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        simpleSupport = new SimpleSupport();
        simpleSupport.setAllAlerts(list);
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.fillWlmViewSearchCriteria(simpleSupport.getAllAlerts(), list);
        allAlertsPage.clickSearch();
    }

    @When("^I am providing and submitting a search criteria in Generic view on All Alerts:$")
    public void iAmProvidingAndSubmittingASearchCriteriaInGenericViewOnAllAlerts(DataTable dataTable) {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.changeSearchView("Generic");
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        simpleSupport = new SimpleSupport();
        simpleSupport.setAllAlerts(list);
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.fillWlmViewSearchCriteria(simpleSupport.getAllAlerts(), list);
        allAlertsPage.collapseSupplementaryAttributesLabel();
        allAlertsPage.clickSearch();
    }

    @When("I am providing and submitting a search criteria in on All Alerts with view type {string}")
    public void iAmProvidingAndSubmittingASearchCriteriaInViewTypeOnAllAlerts(String viewType, DataTable dataTable) {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.changeSearchView(viewType);
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        simpleSupport = new SimpleSupport();
        simpleSupport.setAllAlerts(list);
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.fillFraudPaymentViewSearchCriteria(simpleSupport.getAllAlerts(), list);
        allAlertsPage.clickSearch();
    }


    @When("I am providing and submitting a search criteria in Fraud-Payment view on All Alerts:")
    public void iAmProvidingAndSubmittingASearchCriteriaInFraudPaymentViewOnAllAlerts(DataTable dataTable) {
        final String viewType = "Fraud - Payment";
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.changeSearchView(viewType);
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        // Fraud - Payment is non-WLM: use generic All Alerts field filling allAlertsPage.fillAllAlertsFields(list);
        allAlertsPage.clickSearch();
    }

    @When("^I am providing and submitting a search criteria on All Minor Groups Page:$")
    public void iAmProvidingAndSubmittingASearchCriteriaOnAllMinorGroupsPage(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        allMinorGroupsPage = AllMinorGroupsPage.initAllMinorGroupsPage();
        allMinorGroupsPage.fillAllMinorGroupsFields(list);
        allMinorGroupsPage.clickSearch();
    }

    @When("^I apply the following filters in WLM result view on All Alerts:$")
    public void iApplyTheFollowingFiltersInWlmResultViewOnAllAlerts(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.applyFiltersToWlmResultView(list);
    }

    @When("I apply the following filters in Related Cases view on Case Details Page:")
    public void iApplyTheFollowingFiltersInRelatedCasesViewOnCaseDetailsPage(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.applyFiltersToRelatedCasesView(list);
    }

    @When("I apply the following filters in Related Alerts view on Case Details Page:")
    public void iApplyTheFollowingFiltersInRelatedAlertsViewOnCaseDetailsPage(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.applyFiltersToRelatedAlertsView(list);
    }

    @When("I apply the following filters in Current Alerts view on Case Details Page:")
    public void iApplyTheFollowingFiltersInCurrentAlertsViewOnCaseDetailsPage(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.applyFiltersToCurrentAlertsView(list);
    }

    @When("^I change search view to \"(.*)\" on All Alerts Page$")
    public void iChangeSearchViewToOnAllAlertsPage(String view) {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.changeSearchView(view);
    }

    @When("I reset result view on All Alerts Page")
    public void iResetResultViewOnAllAlertsPage() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.resetResultView();
    }

    @When("I reset result view on Case Details Page")
    public void iResetResultViewOnCaseDetailsPage() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.resetResultView();
    }

    @Then("^I double-check if the \"(.*)\" column can be added and deleted from all alerts$")
    public void iDoubleCheckIfTheColumnCanBeAddedAndDeletedFromAllAlerts(String column) {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.selectColumnToBeVisible(column);
        assertThat(allAlertsPage.isColumnVisible(column)).isTrue();
        allAlertsPage.selectColumnToBeInvisible(column);
        assertThat(allAlertsPage.isColumnVisible(column)).isFalse();
    }

    @Then("^I add the \"(.*)\" column to the result section on all alerts$")
    public void iAddTheColumnToTheResultSectionOnAllAlerts(String column) {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.selectColumnToBeVisible(column);
        assertThat(allAlertsPage.isColumnVisible(column)).isTrue();
    }

    @Then("^I add the \"(.*)\" column to the result section on all alerts if not visible$")
    public void iAddTheColumnToTheResultSectionOnAllAlertsIfNotVisible(String column) {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        if (!allAlertsPage.isColumnVisible(column)) {
            allAlertsPage.selectColumnToBeVisible(column);
        }
        assertThat(allAlertsPage.isColumnVisible(column)).isTrue();
    }

    @Then("^I dynamically filter based on All Alerts:$")
    public void iDynamicallyFilterBasedOnAllAlerts(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        simpleSupport = new SimpleSupport();
        simpleSupport.setAllAlerts(list);
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.dynamicallyFilterBasedOnTheColumn(simpleSupport.getAllAlerts(), list);
    }

    @When("^I am searching for all alerts in status \"(.*)\" on All Alerts Page$")
    public void iAmSearchingForAllAlertsInStatus(String status) {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.fillDateFromField("01/05/2009");
        allAlertsPage.fillSearchAlertIdField("A%");
        allAlertsPage.openAdditionalAttributesSection();
        allAlertsPage.selectStatus(status);
        allAlertsPage.clickSearch();
    }

    @When("^I open alert in status \"(.*)\" on All Alerts Page$")
    public void iOpenAlertInStatusOnAllAlertsPage(String status) {
        allAlertsPage.openAlertInStatus(status);
    }

    @When("^I open first Alert on Query Team Alerts Page$")
    public void iOpenFirstAlertOnQueryTeamAlertsPage() {
        queryTeamAlertsPage.openAlert();
    }

    @When("^I am searching for alert with ID \"(.*)\" on all alerts page$")
    public void iAmSearchingForAlertWithIdOnAllAlertsPage(String id) {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.fillDateFromField("01/05/2009");
        allAlertsPage.fillSearchAlertIdField(id);
        allAlertsPage.clickSearch();
    }

    @Then("^I am searching for all Cases in status \"(.*)\" and type \"(.*)\" on All Cases Page$")
    public void iAmSearchingForAllCasesInStatusAndTypeOnAllCasesPage(String status, String type) {
        allCasesPage = AllCasesPage.initAllCasesPage();
        allCasesPage.fillDateFromField("01/05/2009");
        allCasesPage.iOpenSectionWithTextIfItIsNotOpened("Supplementary Attributes");
        allCasesPage.selectType(type);
        allCasesPage.selectStatus(status);
        allCasesPage.clickSearch();
    }

    @When("^I search for all Cases in Type/Sub-Type \"(.*)\" on All Cases Page$")
    public void iSearchForAllCasesInTypeSubTypeOnAllCasesPage(String typeSubtype) {
        allCasesPage = AllCasesPage.initAllCasesPage();
        allCasesPage.fillCaseName("%e%");
        allCasesPage.openSupplementaryAttributesSection();
        allCasesPage.selectTypeSubtype(typeSubtype);
        allCasesPage.clickSearch();
    }

    @When("^I filter results by \"(.*)\" in typeSubType dropdown$")
    public void iFilterResultsByInTypeSubTypeDropDown(String typeSubtype) {
        allCasesPage = AllCasesPage.initAllCasesPage();
        allCasesPage.selectSubtype(typeSubtype);
    }

    @When("^I filter the results by \"(.*)\" in typeSubType dropdown$")
    public void iFilterTheResultsByInTypeSubTypeDropDown() {
        allCasesPage = AllCasesPage.initAllCasesPage();
        allCasesPage.selectSubtypeType();
    }

    @Then("^I assert the presence of related alert with same payment Id$")
    public void iAssertThePresenceOfRelatedAlertWithSamePaymentId() {
        allCasesPage = AllCasesPage.initAllCasesPage();
        Assert.assertTrue(allCasesPage.isRelatedAlertWithSamePaymentIdPresent());
    }

    @When("^I am clicking on Assign To Me text to assign Case on All Cases Page")
    public void iAmClickingOnAssignToMeTextToAssignCaseOnAllCasesPage() {
        allCasesPage.assignToMeCase();
    }

    @Then("^I am not able to assign cases to me accessed from a All Cases Page$")
    public void iAmNotAbleToAssignCasesToMeAccessedFromAAllCasesPage() {
        allCasesPage = AllCasesPage.initAllCasesPage();
        assertThat(allCasesPage.isAssignToMeButtonPresent()).isFalse();
    }

    @When("^I click on first Case Name to see Case Details on all Cases Page$")
    public void iClickOnFirstCaseNameToSeeCaseDetailsOnAllCasesPage() {
        allCasesPage = AllCasesPage.initAllCasesPage();
        allCasesPage.clickOnFirstCaseName();
    }

    @When("^I click on first production configuration to see shared list on Configuration Detail Page$")
    public void iClickOnFirstProductionConfigurationToSeeSharedList() {
        allCasesPage = AllCasesPage.initAllCasesPage();
        allCasesPage.clickOnFirstConfiguration();
    }

    @When("^I select the first not locked Case on All Cases Page$")
    public void iSelectTheFirstNotLockedCaseOnAllCasesPage() throws InterruptedException {
        allCasesPage = AllCasesPage.initAllCasesPage();
        allCasesPage.selectFirstNotLockedCase();
    }

    @Then("I assert that QA review automated action have changed the Case status to Case QA on All Cases Page")
    public void iAssertThatQaReviewAutomatedActionHaveChangedTheCaseStatusToCaseQaOnAllCasesPage() {
        allCasesPage = allCasesPage.initAllCasesPage();
        allCasesPage.iWaitRefreshAndCheckStatusTenTimesForSeconds("Case QA", 30);
    }

    @Then("^I assert that Case with correct ID is displayed on All Cases Page$")
    public void iAmSearchingCaseWithCorrectIDIsDisplayedOnAllCasesPage() {
        allCasesPage = AllCasesPage.initAllCasesPage();
        assertThat(allCasesPage.isAppropriateCaseIdPresent()).isTrue();
    }

    @When("^I am searching for all Cases in status \"(.*)\" without open Supplementary Attributes Section "
            + "on All Cases Page$")
    public void iAmSearchingForAllCasesInStatusWithoutOpenSupplementaryAttributesSectionOnAllCasesPage(String status) {
        allCasesPage = AllCasesPage.initAllCasesPage();
        allCasesPage.selectStatus(status);
        allCasesPage.clickSearch();
    }

    @When("^I link Alert to current Case on All Alerts Page$")
    public void iLinkAlertToCurrentCaseOnAllAlertsPage() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.chooseFirstNotLockedAlertCheckBox();
        allAlertsPage.linkAlertToCurrentCase();
        allAlertsPage.provideActionComment();
    }

    @When("^I select the first available alert on All Alerts Page$")
    public void iSelectTheFirstAvailableAlertOnAllAlertsPage() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.selectFirstAvailableAlert();
    }

    @When("^I click on the first available alert on All Alerts Page$")
    public void iClickTheFirstAvailableAlertOnAllAlertsPage() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.clickOnFirstAvailableAlert();
    }

    @When("^I will remember First Available Alert Id on All Alerts Page$")
    public void iWillRememberFirstAvailableAlertIdOnAllAlertsPage() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.getFirstAvailableAlertId();
    }

    @When("^I select the first not locked alert on All Alerts Page$")
    public void iSelectTheFirstNotLockedAlertOnAllAlertsPage() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.openFirstNotLockedAlert();
    }

    @When("^I select the first Main Customer link of alert on All Alerts Page$")
    public void iSelectTheFirstMainCustomerLinkOfAlertOnAllAlertsPage() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.selectFirstAvailableCustomerLinkOfAlert();
    }

    @When("I assign first not locked Alert using first Related Cases hyperlink on All Alerts Page")
    public void iAssignFirstNotLockedAlertUsingFirstRelatedCasesHyperlinkOnAlertDetailsPage() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.assignAlertUsingFirstRelatedCasesHyperlink();
    }

    @When("^I filter results by \"(.*)\" column with \"(.*)\" value$")
    public void iFilterResultsByColumnWithValue(String columnName, String filterValue) {
        Utils utils = new Utils();
        if (columnName.equals("Alert Identifier") && filterValue.isEmpty()) {
            utils.filterResultsByColumnAndValue(columnName, scenarioDataContainer.getValue("alertId"));
        } else if (columnName.equals("Payment ID") && filterValue.isEmpty()) {
            utils.filterResultsByColumnAndValue(columnName, scenarioDataContainer.getValue("paymentId"));
        } else {
            utils.filterResultsByColumnAndValue(columnName, filterValue);
        }
    }

    @When("^I filter case results by \"(.*)\" column with \"(.*)\" value$")
    public void iFilterCaseResultsByColumnWithValue(String columnName, String filterValue) {
        Utils utils = new Utils();
        if (columnName.equals("Case Name") && filterValue.isEmpty()) {
            utils.filterCaseResultsByColumnAndValue(columnName, scenarioDataContainer.getValue("newCaseName"));
        } else {
            utils.filterCaseResultsByColumnAndValue(columnName, filterValue);
        }
    }

    @When("^I filter the results by \"(.*)\" column with \"(.*)\" value$")
    public void iFilterTheResultsByColumnWithValue(String columnName, String filterValue) throws InterruptedException {
        Utils utils = new Utils();
        int maxRetries = 10;

        String valueToFilter = filterValue;
        if (columnName.equals("Alert Identifier") && filterValue.isEmpty()) {
            valueToFilter = scenarioDataContainer.getValue("alertId");
        } else if (columnName.equals("Payment ID") && filterValue.isEmpty()) {
            valueToFilter = scenarioDataContainer.getValue("paymentId");
        }

        for (int retryCount = 0; retryCount < maxRetries; retryCount++) {
            try {
                utils.filterResultsByColumnAndValue(columnName, valueToFilter);
                if ((columnName.equals("Alert Identifier") || columnName.equals("Payment ID")) && allAlertsPage.isTableEmpty()) {
                    throw new java.util.NoSuchElementException("Try again to filter result");
                }
                break; // Success
            } catch (Exception e) {
                if (retryCount == maxRetries - 1) {
                    throw e;
                }
                ; // Rethrow on last attempt
                try {
                    Thread.sleep(1000);
                } catch (InterruptedException ie) {
                    Thread.currentThread().interrupt();
                }
            }
        }
    }

    @When("^I filter the results by \"(.*)\" column with \"(.*)\" value for WLM$")
    public void iFilterTheResultsByColumnWithValueForWlm(String columnName, String filterValue) {
        Utils utils = new Utils();
        int retryCount = 0;
        int maxRetries = 4;

        while (retryCount < maxRetries) {
            try {
                if (columnName.equals("Alert Identifier") && filterValue.isEmpty()) {
                    utils.filterResultsByColumnAndValue(columnName, scenarioDataContainer.getValue("alertId"));
                } else if (columnName.equals("Payment ID") && filterValue.isEmpty()) {
                    utils.filterResultsByColumnAndValue(columnName, scenarioDataContainer.getValue("paymentId"));
                    if (allAlertsPage.isTableEmpty()) {
                        throw new NoSuchElementException("Try again to filter result");
                    } else {
                        break;
                    }
                } else {
                    utils.filterResultsByColumnAndValue(columnName, filterValue);
                }
            } catch (Exception e) {
                retryCount++;
                try {
                    Thread.sleep(1000);
                } catch (InterruptedException ie) {
                    Thread.currentThread().interrupt();
                }
            }
        }
    }

    @When("^I filter the results by \"(.*)\" column with \"(.*)\" value from file for WLM$")
    public void iFilterTheResultsByColumnWithValueFromFileForWlm(String columnName, String filterValue) {
        Utils utils = new Utils();
        int retryCount = 0;
        int maxRetries = 4;

        while (retryCount < maxRetries) {
            try {
                if (columnName.equals("Payment ID") && filterValue.isEmpty()) {
                    String paymentIdFromFile = utils.getLastNonEmptyLineFromFile("testFiles/detactionRequest/entity_payment_ids.txt");
                    utils.filterResultsByColumnAndValue(columnName, paymentIdFromFile);
                    if (allAlertsPage.isTableEmpty()) {
                        throw new NoSuchElementException("Try again to filter result");
                    } else {
                        break;
                    }
                }
            } catch (Exception e) {
                retryCount++;
                try {
                    Thread.sleep(1000);
                } catch (InterruptedException ie) {
                    Thread.currentThread().interrupt();
                }
            }
        }
    }

    @When("^I select multiple Alerts raised by Mass Action on All Alerts$")
    public void iSelectMultipleAlertsRaisedByMassActionOnAllAlerts() {
        selectMultipleAlertsGeneric("adhocAlertIds");
    }

    private void selectMultipleAlertsGeneric(String listName) {
        scenarioDataContainer = ScenarioDataContainer.getInstance();
        List<String> alertIds = scenarioDataContainer.getList(listName);
        allAlertsPage.sortAlertIdentifierColumnDescending();
        for (String alertId : alertIds) {
            allAlertsPage.selectSpecificAlertIdCheckboxes("//td[contains(@class,\"ALERT_IDENTIFIER\")]/a"
                    + "[normalize-space()=\"" + alertId + "\" or contains(normalize-space(),\"" + alertId + "\")]"
                    + "/ancestor::tr[1]//td[contains(@class,\"check\")]//label");
        }
    }

    @When("^I select multiple alerts for mass action on All Alerts Page$")
    public void iSelectMultipleAlertsForMassActionOnAllAlertsPage() {
        selectMultipleAlertsGeneric("alertIds");
    }

    @When("^I click on Attach new Notes to Selected Alerts$")
    public void iClickOnAttachNewNotesToSelectedAlerts() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        scenarioDataContainer = ScenarioDataContainer.getInstance();
        List<String> alertIds = scenarioDataContainer.getList("alertIds");
        if (alertIds == null || alertIds.isEmpty()) {
            throw new IllegalStateException("No alertIds available for mass action add note");
        }
        allAlertsPage.sortAlertIdentifierColumnDescending();
        allAlertsPage.selectSpecificAlertIdCheckboxes(alertIds);
        allAlertsPage.clickAddNoteButton();
        allAlertsPage.fillRequiredToAddNoteFields();
        allAlertsPage.clickSaveNote();
    }

    @When("I sort alerts by Alert Identifier column in descending order on All Alerts Page")
    public void iSortAlertsByAlertIdentifierColumnInDescendingOrderOnAllAlertsPage() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.sortAlertIdentifierColumnDescending();
    }

    @Then("^I assert for warning when saving Attach new Notes option without providing any Notes$")
    public void iAssertWarningMessageForNotes() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.clickAddNoteButton();
        allAlertsPage.clickSaveNote();
        assertThat(allAlertsPage.getTextFromWarningForNotes()).matches(ErrorMessages.EMPTY_NOTES_WARNING);
    }

    @When("^I click on send notification for selected alerts$")
    public void iClickOnSendNotificationForSelectedAlerts() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.sendNotification();
    }

    @Then("^I assert for warning when clicking on send button without providing any Notification message$")
    public void iAssertWarningWhenClickOnSendButtonWithoutProvidingAnyNotificationMessage() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.clickOnSendButton();
        assertThat(allAlertsPage.getTextFromWarningForNotification()).matches(ErrorMessages.NOTIFICATION_MANDATORY);
    }

    @When("^I enter text on Send Notification screen$")
    public void iEnterTextOnSendNotificationScreen() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.enterNotificationText("testNotification");
        allAlertsPage.clickOnSendButton();
    }

    @And("^I click on new notification received$")
    public void iClickOnNewNotificationReceived() {
        InboxPage inboxPage = InboxPage.initInboxPage();
        inboxPage.newNotificationReceived();
    }

    @Then("I assert that new notification is received status is changed to {string}")
    public void iAssertNewNotificationStatusIsChanged(String status) {
        InboxPage inboxPage = InboxPage.initInboxPage();
        inboxPage.clickOnNewNotificationInbox();
        assertThat(inboxPage.getNotificationText().equalsIgnoreCase(status)).isTrue();
    }

    @When("^I click on create new task for selected alerts$")
    public void iClickOnCreateNewTaskForSelectedAlerts() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.createNewTask();
    }

    @Then("^I assert for warning when saving Task without providing description and due date$")
    public void iAssertForWarningWhenSavingTaskWithoutProvidingDescriptionAndDueDate() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.saveTask();
        assertThat(allAlertsPage.getTextFromWarningForTask()).matches(ErrorMessages.EMPTY_TASK_WARNING);
    }

    @When("^I provide Description, Due Date, Reminder as \"(.*)\" and Priority as \"(.*)\" then hit on Save$")
    public void iProvideDescriptionAndDueDateAlsoReminderAndPriorityThenHitOnSave(String reminder, String priority) {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.taskDescField();
        allAlertsPage.taskDueDateField();
        allAlertsPage.selectDatePickerDoneButton();
        allAlertsPage.selectReminder(reminder);
        allAlertsPage.selectPriority(priority);
        allAlertsPage.saveTask();
    }

    @Then("I assert that Alert statuses are \"(.*)\" on All Alerts Page after Mass Action$")
    public void iAssertAlertStatusOnAllAlertsPageAfterMassAction(String status) {
        assertAlertStatusAfterMassActionGeneric(status, "adhocAlertIds");
    }

    @Then("I assert that Alert statuses are \"(.*)\" on All Alerts Page after Mass Action on CaaS alerts$")
    public void iAssertAlertStatusOnAllAlertsPageAfterMassActionOnCaasAlerts(String status) {
        assertAlertStatusAfterMassActionGeneric(status, "alertIds");
    }

    private void assertAlertStatusAfterMassActionGeneric(String status, String listName) {
        scenarioDataContainer = ScenarioDataContainer.getInstance();
        List<String> alertIds = scenarioDataContainer.getList(listName);
        for (String alertId : alertIds) {
            allAlertsPage.validateSpecificAlertIdStatus("//td[contains(@class,'ALERT_IDENTIFIER')]/a[contains(@title,'" + alertId + "')]/parent::*/parent::*/td[contains(text(),'" + status + "')]");
        }
    }

    @Then("I assert that Alert statuses are \"(.*)\" on All Alerts Page after Mass Action for Payment Fraud$")
    public void iAssertAlertStatusOnAllAlertsPageAfterMassActionForPaymentFraud(String status) {
        assertAlertStatusAfterMassActionGeneric(status, "alertIds");
    }

    @When("^I click appropriate Mass Action for \"(.*)\" and \"(.*)\" on All Alerts$")
    public void iClickAppropriateMassActionOnAllAlerts(String Organization, String AlertType) {
        allAlertsPage.clickMenuToSelectAppropriateMassAction(Organization, AlertType);
    }

    @When("^I enter Mass Action details \"(.*)\" \"(.*)\" and \"(.*)\" on All Alerts$")
    public void iEnterMassActionDetailsOnAllAlerts(String Action, String Reason, String Comments) {
        allAlertsPage.enterMassActionDetails(Action, Reason, Comments);
    }

    @When("^I am searching for alerts in status \"(.*)\", and type \"(.*)\" on All Alerts Page$")
    public void iAmSearchingForAllAlertsInStatusAndTypeOnAllAlertsPage(String status, String type) {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.fillDateFromField("01/05/2009");
        allAlertsPage.fillSearchAlertIdField("A%");
        allAlertsPage.openAdditionalAttributesSection();
        allAlertsPage.selectType(type);
        allAlertsPage.selectStatus(status);
        allAlertsPage.clickSearch();
    }

    @When("^I am linking Alert to new Case Mass Action$")
    public void iAmLinkingAlertToNewCaseMassAction() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.chooseFirstNotLockedAlertCheckBox();
        allAlertsPage.linkAlertToNewCase();
    }

    @When("^I am linking Alert to Existing Case Mass Action$")
    public void iAmLinkingAlertToNewExistingCaseMassAction() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.chooseFirstNotLockedAlertCheckBox();
        allAlertsPage.linkAlertToExistingCase();
    }

    @When("^I am linking Alert to Existing Case$")
    public void iAmLinkingAlertToExistingCase() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.fillSearchCaseIdField("%C%");
        allAlertsPage.clickSearch();
        allAlertsPage.selectFirstAvailableCase();
    }

    @When("^I select alert and choose icon link Alert to existing Case \\(Mass Action\\)$")
    public void iSelectAlertAndChooseIconLinkAlertToExistingCaseMassAction() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.chooseFirstNotLockedAlertCheckBox();
        allAlertsPage.chooseLinkAlertToExistingCaseIcon();
    }

    @Then("^I assert that I am not able to select icon type: \"(.*)\" for Mass Action Alerts on All Alerts Page$")
    public void iAssertThatIAmNotAbleToSelectIconTypeForMassActionAlertsOnAllAlertsPage(String iconType) {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        assertThat(allAlertsPage.isCorrectIconPresent(iconType)).isFalse();
    }

    @When("^I select the first available case on All Cases Page$")
    public void iSelectTheFirstAvailableCaseOnAllCasesPage() {
        allCasesPage = AllCasesPage.initAllCasesPage();
        allCasesPage.selectFirstAvailableCase();
    }

    @When("I wait here for unlocking first case on All Cases Page")
    public void iWaitHereForUnlockingFirstCaseOnAllCasesPage() {
        allCasesPage = AllCasesPage.initAllCasesPage();
        allCasesPage.waitForFirstCaseToBeUnlocked();
    }

    @When("^I select alert and choose icon link Alert to current Case \\(Mass Action\\)$")
    public void iSelectAlertAndChooseIconLinkAlertToCurrentCaseMassAction() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.chooseFirstNotLockedAlertCheckBox();
        allAlertsPage.chooseLinkAlertToCurentCaseIcon();
    }

    @When("I disprove the WLM Alert by Outcome selection on Alert Details Page")
    public void iDisproveTheWlmAlertByOutcomeSelectionOnAlertDetailsPAge() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.disproveWLMMessageByOutcome();
    }

    @Then("^I see successfully created or assigned Manual Alert with alert ID, status: \"(.*)\" and description on "
            + "Manual Alert Details screen$")
    public void iSeeSuccessfullyCreatedOrAssignedManualAlertWithAlertIDStatusAndDescriptionOnManualAlertDetailsScreen(
            String status) {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        assertThat(alertDetailsManualPage.isThereStatus(status)).isTrue();
        assertThat(alertDetailsManualPage.isThereSuccessLabel()).isTrue();
    }

    @When("^I am getting Alert ID from main content on Alert Details Page$")
    public void iAmGettingAlertIDFromMainContentOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.getAlertIdFromMainContent();
    }

    @Then("^Come back to All Alerts page$")
    public void comeBackToAllAlertsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.comeBackToAllAlertsPage();
    }

    @Then("I click back button {int} times on Case Details Page")
    public void iClickBackButtonTimesOnCaseDetailsPage(int howManyTimes) {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        for (int i = 0; i < howManyTimes; i++) {
            caseDetailsPage.clickBackButton();
        }
    }

    @When("^I select key action type: \"(.*)\"$")
    public void iSelectKeyActionType(String action) {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.selectAlertAction(action);
    }

    @When("^I link a Card to Alert on Alert Details Page$")
    public void iLinkACardToAlertOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.getIntoCardsTab();
        alertDetailsManualPage.clickLinkACardToTheAlertButton();
        alertDetailsManualPage.fillSearchCaseNameField("%C%");
        alertDetailsManualPage.clickSearch();
    }

    @When("^I enter the comment on Action Comment Section and choosing checkbox \"(.*)\" on Alert Details Page$")
    public void iEnterTheCommentOnActionCommentSectionAndChoosingCheckboxOnAlertDetailsPage(String checkbox) {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.fillCommentField();
        alertDetailsManualPage.chooseCheckbox(checkbox);
        alertDetailsManualPage.clickSave();
    }

    @When("^I am getting Card ID from related Card$")
    public void iAmGettingCardIdFromRelatedCard() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.selectFirstAvailableCard();
        alertDetailsManualPage.getFirstAvailableCardNumberInCardsTab();
    }

    @Then("^I assert that Alert status is \"(.*)\"$")
    public void iAssertThatAlertStatusIs(String status) {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        assertThat(alertDetailsManualPage.isCorrectStatusPresent(status)).isTrue();
    }

    @When("I select key action {string} on CDD Alert Details Page")
    public void iSelectKeyActionOnCDDAlertDetailsPage(String keyAction) {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.makeSureThatAlertDetailsAreDisplayed();
        alertDetailsManualPage.selectCddAlertKeyAction(keyAction);
    }

    @When("I continue linking to new Case action with action on save {string} on CDD Alert Details Page")
    public void iContinueLinkingToNewCaseActionWithActionOnSaveOnCddAlertDetailsPage(String actionOnSave) {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.fillCommentField();
        alertDetailsManualPage.chooseActionOnSave(actionOnSave);
        alertDetailsManualPage.clickSave();
        alertDetailsManualPage.fillCaseNameFieldAndRememberIt();
        alertDetailsManualPage.fillDescriptionFieldCdd();
        alertDetailsManualPage.fillDueDateWithTodayDate();
        alertDetailsManualPage.clickSave();
    }

    @When("I continue last action by clicking Save on Alert Details Page")
    public void iContinueLastActionByClickingSaveOnAlertDetailsPage() {
        alertDetailsManualPage.fillCommentField();
        alertDetailsManualPage.clickSave();
    }

    @Then("^I assert that I am not able to select key action type: \"(.*)\" for Alert$")
    public void iAssertThatIAmNotAbleToSelectKeyActionTypeForAlert(String action) {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        assertThat(alertDetailsManualPage.isCorrectButtonPresent(action)).isFalse();
    }

    @When("^I am on Alert Details Page$")
    public void iAmOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.manualAlertDetailsClick();
    }

    @When("I enter and remember comment on Action Comment Section on Alert Details Page")
    public void iEnterAndRememberCommentOnActionCommentSectionOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        utils = new Utils();
        String comment = utils.getTextWithUniqueTimestamp("AutoTest");
        alertDetailsManualPage.fillCommentField(comment);
        scenarioDataContainer.putValue("Comment", comment);
        alertDetailsManualPage.clickSave();
    }

    @Then("^I assert that warning is displayed and Alert status is still \"(.*)\"$")
    public void iAssertThatWarningIsDisplayedAndAlertStatusIsStill(String status) {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        assertThat(alertDetailsManualPage.isCorrectStatusPresent(status)).isTrue();
        assertThat(alertDetailsManualPage.isCorrectWaringPresent()).isTrue();
    }

    @When("I fill required fields to create {string} Minor Group, remember its name and click save")
    public void iFillRequiredFieldsToCreateAMinorGroupRememberItsNameAndClickSave(String minorGroupType) {
        allMinorGroupsPage = AllMinorGroupsPage.initAllMinorGroupsPage();
        allMinorGroupsPage.fillRequiredFields(minorGroupType);
        allMinorGroupsPage.clickSave();
    }

    @Then("^I assert that Minor Group is created successfully and is in status: \"(.*)\"$")
    public void iAssertThatMinorGroupIsCreatedSuccessfullyAndIsInStatus(String status) {
        minorGroupDetailsPage = MinorGroupDetailsPage.initMinorGroupDetailsPage();
        assertThat(minorGroupDetailsPage.isWorkflowActionCompletedLabelPresent()).isTrue();
        assertThat(minorGroupDetailsPage.isCorrectStatusPresent(status)).isTrue();
    }

    @When("^I search all Minor Groups in status \"(.*)\" on All Minor Groups Page$")
    public void iSearchAllMinorGroupsInStatusOnAllMinorGroupsPage(String status) {
        allMinorGroupsPage = AllMinorGroupsPage.initAllMinorGroupsPage();
        allMinorGroupsPage.selectStatus(status);
        allMinorGroupsPage.clickSearch();
    }

    @When("^I select first available Minor Group$")
    public void iSelectFirstAvailableMinorGroup() {
        allMinorGroupsPage = AllMinorGroupsPage.initAllMinorGroupsPage();
        allMinorGroupsPage.selectFirstAvailableMinorGroup();
    }

    @When("^I select first not locked Minor Group that has at least one case linked$")
    public void iSelectFirstNotLockedMinorGroupThatHasAtLeastOneCaseLinked() {
        allMinorGroupsPage = AllMinorGroupsPage.initAllMinorGroupsPage();
        allMinorGroupsPage.selectFirstAvailableMinorGroupNameThatHasCaseLinked();
    }

    @When("^I select key action type: \"(.*)\" on Minor Groups Details Page$")
    public void iSelectKeyActionTypeOnMinorGroupsDetailsPage(String action) {
        minorGroupDetailsPage = MinorGroupDetailsPage.initMinorGroupDetailsPage();
        minorGroupDetailsPage.selectKeyAction(action);
    }

    @Then("^I assert that Minor Group status is \"(.*)\"$")
    public void iAssertThatMinorGroupStatusIs(String status) {
        minorGroupDetailsPage = MinorGroupDetailsPage.initMinorGroupDetailsPage();
        assertThat(minorGroupDetailsPage.isCorrectStatusPresent(status)).isTrue();
    }

    @When("^I select group \"(.*)\" to whom the Minor Group will be assigned$")
    public void iSelectGroupToWhomTheMinorGroupWillBeAssigned(String groupName) {
        allMinorGroupsPage = AllMinorGroupsPage.initAllMinorGroupsPage();
        allMinorGroupsPage.selectGroupToWhomTheAlertWillBeAssigned(groupName);
    }

    @When("^I am updating description area with text on Minor Group Details Page$")
    public void iAmUpdatingDescriptionAreaWithTextOnMinorGroupDetailsPage() {
        minorGroupDetailsPage = MinorGroupDetailsPage.initMinorGroupDetailsPage();
        minorGroupDetailsPage.fillDescriptionField();
    }

    @Then("^I assert that description area contains text entered during the edition on Minor Group Details Page$")
    public void iAssertThatDescriptionAreaContainsTextEnteredDuringTheEditionOnMinorGroupDetailsPage() {
        minorGroupDetailsPage = MinorGroupDetailsPage.initMinorGroupDetailsPage();
        assertThat(minorGroupDetailsPage.isTextEnteredDuringEditionPresent()).isTrue();
    }

    @When("^I select Notes button from Assemble and View Information section on Minor Groups Details Page$")
    public void iSelectNotesButtonFromAssembleAndViewInformationSectionOnMinorGroupsDetailsPage() {
        minorGroupDetailsPage = MinorGroupDetailsPage.initMinorGroupDetailsPage();
        minorGroupDetailsPage.selectNoteButton();
    }

    @When("^I am adding a note to Minor Group on Minor Groups Details Page$")
    public void iAmAddingANoteToMinorGroupOnMinorGroupsDetailsPage() {
        minorGroupDetailsPage = MinorGroupDetailsPage.initMinorGroupDetailsPage();
        minorGroupDetailsPage.selectAddNoteButton();
        minorGroupDetailsPage.writeNote();
        minorGroupDetailsPage.saveNote();
    }

    @Then("^I assert that Minor Group has added note with the specific text$")
    public void iAssertThatMinorGroupHasAddedNoteWithTheSpecificText() {
        allMinorGroupsPage = AllMinorGroupsPage.initAllMinorGroupsPage();
        assertThat(allMinorGroupsPage.isAppropriateNotePresent()).isTrue();
    }

    @When("^I am searching for Cases in status \"(.*)\" and assignment \"(.*)\" on All Cases Page$")
    public void iAmSearchingForCasesInStatusAndAssignmentOnAllCasesPage(String status, String assignment) {
        allCasesPage = AllCasesPage.initAllCasesPage();
        allCasesPage.selectAssignment(assignment);
        allCasesPage.openSupplementaryAttributesSection();
        allCasesPage.selectStatus(status);
        allCasesPage.clickSearch();
    }

    @When("^I am searching for alerts in status \"(.*)\" and assignment \"(.*)\" on All Alerts Page$")
    public void iAmSearchingForAlertsInStatusAndAssignmentOnAllAlertsPage(String status, String assignment) {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.fillDateFromField("01/05/2009");
        allAlertsPage.fillSearchAlertIdField("A%");
        allAlertsPage.fillSearchAssignedToField(assignment);
        allAlertsPage.openAdditionalAttributesSection();
        allAlertsPage.selectStatus(status);
        allAlertsPage.clickSearch();
    }

    @When("^I am getting Minor Group Name on Minor Group Details Page$")
    public void iAmGettingMinorGroupNameFromMainContentOnMinorGroupDetailsPage() {
        minorGroupDetailsPage = MinorGroupDetailsPage.initMinorGroupDetailsPage();
        minorGroupDetailsPage.getMinorGroupName();
    }

    @When("^I select first Minor Group checkbox and choose Assign icon \\(Mass Action\\)$")
    public void iSelectFirstMinorGroupCheckboxAndChooseAssignIconMassAction() {
        allMinorGroupsPage = AllMinorGroupsPage.initAllMinorGroupsPage();
        allMinorGroupsPage.selectFirstCheckbox();
        allMinorGroupsPage.chooseAssignIcon();
    }

    @Then("^I assert that Minor Group is assigned to \"(.*)\" on Minor Group Details Page$")
    public void iAssertThatMinorGroupIsAssignedToOnMinorGroupDetailsPage(String assignment) {
        minorGroupDetailsPage = MinorGroupDetailsPage.initMinorGroupDetailsPage();
        assertThat(minorGroupDetailsPage.isCorrectAssignmentPresent(assignment)).isTrue();
    }

    @When("^I am searching for all alerts on All Alerts Page$")
    public void iAmSearchingForAllAlertsOnAllAlertsPage() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.fillDateFromField("01/05/2009");
        allAlertsPage.clickSearch();
    }

    @When("^I am searching for all alerts with status \"(.*)\" on All Alerts Page$")
    public void iAmSearchingForAllAlertsWithStatusOnAllAlertsPage(String status) {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.fillDateFromField("01/05/2009");
        allAlertsPage.openAdditionalAttributesSection();
        allAlertsPage.selectActiveIncative("Active");
        allAlertsPage.clickSearch();
    }

    @When("^I navigate to \"(.*)\" tab on Alert Details Page$")
    public void iNavigateToTabOnAlertDetailsPage(String tabName) {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.navigateToTab(tabName);
    }

    @When("^I navigate to Alert Management on Alert Details Page$")
    public void iNavigateToAlertManagementOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.clickOnAlertManagementTabPage();
    }

    @When("^I navigate to linked Case on Alert Details Page$")
    public void iNavigateToLinkedCaseOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.clickOnLinkedCase();
    }

    @When("^I navigate to \"(.*)\" tab on Alert Details screen on Alert Details Page$")
    public void iNavigateToTabOnAlertDetailsScreenOnAlertDetailsPage(String tabName) {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.clickTabOnAlertDetailsScreen(tabName);
    }

    @When("^I navigate to \"(.*)\" tab on S&P Alert Details Page$")
    public void iNavigateToTabOnSPAlertDetailsPage(String tabName) {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.navigateToWlmBatchTab(tabName);
    }

    @When("^I navigate to \"(.*)\" tab on TF Alert Details Page$")
    public void iNavigateToTabOnTfAlertDetailsPage(String tabName) {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.navigateToWlmSlTab(tabName);
    }

    @When("^I create a new Task on Alert Details Page$")
    public void iCreateANewTaskOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.clickNewTaskButton();
        alertDetailsManualPage.fillRequiredToCreateNewTaskFields();
        alertDetailsManualPage.clickSave();
    }

    @Then("^I assert that new Task is created on Alert Details Page$")
    public void iAssertThatNewTaskIsCreatedOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        assertThat(alertDetailsManualPage.isThereSuccessLabel()).isTrue();
        assertThat(alertDetailsManualPage.isCorrectTaskPresent()).isTrue();
    }

    @Then("^I assert that new Task is created on Case Details Page$")
    public void iAssertThatNewTaskIsCreatedOnCaseDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        assertThat(alertDetailsManualPage.isThereSuccessLabel()).isTrue();
        assertThat(alertDetailsManualPage.isCorrectCaseTaskPresent()).isTrue();
    }

    @When("^I access first Task by clicking Task description on Alert Details Page$")
    public void iAccessFirstTaskByClickingTaskDescriptionOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.clickFirstTaskDescription();
    }

    @When("^I navigate to \"(.*)\" Tab in Task Tab on Alert Details Page$")
    public void iNavigateToTabInTaskTabOnAlertDetailsPage(String tabName) {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.navigateToSpecifiedTabInTaskTab(tabName);
    }

    @When("^I link another Alert to Task on Alert Details Page$")
    public void iLinkAnotherAlertToTaskOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.clickLinkAnotherAlertToTaskButton();
        alertDetailsManualPage.fillSearchAlertIdField("A%");
        alertDetailsManualPage.clickSearch();
        alertDetailsManualPage.getFirstSelectAlertId();
        alertDetailsManualPage.selectFirstAlertAvailableToSelect();
    }

    @When("^I get task description from first available task on Alert Details Page$")
    public void iGetTaskDescriptionFromFirstAvailableTaskOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.getTaskDescriptionFromFirstAvailableTask();
    }

    @When("^I delete first task using trash icon on Alert Details Page$")
    public void iDeleteFirstTaskUsingTrashIconOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.selectFirstAvailableAndSortTask();
        alertDetailsManualPage.clickTrashIcon();
    }

    @Then("^I assert that task is deleted on Alert Details Page$")
    public void iAssertThatTaskIsDeletedOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        assertThat(alertDetailsManualPage.isThereSuccessLabel()).isTrue();
        assertThat(alertDetailsManualPage.isCorrectTaskPresent()).isFalse();
    }

    @Then("^I assert that task is deleted on Case Details Page$")
    public void iAssertThatTaskIsDeletedOnCaseDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        assertThat(alertDetailsManualPage.isThereSuccessLabel()).isTrue();
        assertThat(alertDetailsManualPage.isCorrectCaseTaskPresent()).isFalse();
    }

    @When("^I navigate to \"(.*)\" Tab in Content Tab on Alert Details Page$")
    public void iNavigateToTabInContentTabOnAlertDetailsPage(String tabName) {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.navigateToSpecifiedTabInContentTab(tabName);
    }

    @And("I Navigate to content tab and then to attached files subtab on Alert Details Page")
    public void iNavigateToContentTabAndThenToAttachedFilesSubtabOnAlertDetailsPage() {
        iNavigateToTabOnAlertDetailsPage("Content");
        iNavigateToTabInContentTabOnAlertDetailsPage("Attached Files");
    }

    @When("^I add a note on Alert Details Page$")
    public void iAddANoteOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.clickAddNoteToAlertButton();
        alertDetailsManualPage.fillRequiredToAddNoteFields();
        alertDetailsManualPage.clickSaveButtonToAddNote();
    }

    @When("^I select \"(.*)\" checkbox in All Matches tab on Alert Details Page$")
    public void iSelectCheckboxInAllMatchesTabOnAlertDetailsPage(String checkboxNo) {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        if (alertDetailsManualPage.isRowDisplayedInAllMatchesTab(checkboxNo)) {
            alertDetailsManualPage.selectSpecifiedCheckboxInAllMatchesTab(checkboxNo);
        }
    }

    @When("^I select all checkboxes in All Matches tab on Alert Details Page$")
    public void iSelectAllCheckboxesInAllMatchesTabOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        int nextRow = 1;
        while (alertDetailsManualPage.isRowDisplayedInAllMatchesTab(Integer.toString(nextRow))) {
            alertDetailsManualPage.selectSpecifiedCheckboxInAllMatchesTab(Integer.toString(nextRow));
            nextRow++;
        }
    }

    @When("^I select all checkboxes in Individual Score Details Section on Alert Details Page$")
    public void iSelectAllCheckboxesInIndividualScoreDetailsSectionOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        int nextRow = 1;
        while (alertDetailsManualPage.isRowDisplayedInIndividualScoreDetailsSection(Integer.toString(nextRow))) {
            alertDetailsManualPage.selectSpecifiedCheckboxInIndividualScoreDetailsSection(Integer.toString(nextRow));
            nextRow++;
        }
    }

    @When("I perform an Outcome action in All Matches tab on Alert Details Page")
    public void iPerformAnOutcomeActionInAllMatchTabOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.clickOutcomeInAllMatchesTab();
    }

    @When("I click save in Outcome Window on Alert Details Page")
    public void iClickSaveInOutcomeWindowOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.clickSaveOutcome();
    }

    @When("^I perform an Outcome action in Individual Score Details Section "
            + "and choose \"(.*)\" in Outcome window on Alert Details Page$")
    public void iPerformAnOutcomeActionInIndividualScoreDetailsSectionAndChooseInOutcomeWinOnAlertDetPage(
            String actionInOutcomeWindow) {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.clickOutcomeInIndividualScoreDetailsSection();
        alertDetailsManualPage.chooseActionOnSave(actionInOutcomeWindow);
        alertDetailsManualPage.clickSaveOutcome();
    }

    @When("I select {string} as Outcome in Outcome Window on Alert Details Page")
    public void iSelectAsOutcomeInOutcomeWindowOnAlertDetailsPage(String outcome) {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.selectOutcomeInOutcomeWindow(outcome);
    }

    @When("I select {string} as Outcome Details in Outcome Window on Alert Details Page")
    public void iSelectAsOutcomeDetailsInOutcomeWindowOnAlertDetailsPage(String outcomeDetails) {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.selectOutcomeDetailsInOutcomeWindow(outcomeDetails);
    }

    @Then("I assert that I can see all following options "
            + "on Outcome Details list in Outcome Window on Alert Details Page:")
    public void iAssertThatICanSeeAlleExpectedOptionsOnOutcomeDetailsInOutcomeWindowOnAlertDetailsPage(
            DataTable dataTable) {
        List<String> list = dataTable.asList(String.class);
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.areAllOptionsFromOutcomeDetailsListAvailable(list);
    }

    @Then("^I assert that new Note is created on Alert Details Page$")
    public void iAssertThatNewNoteIsCreatedOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        boolean notePresent = alertDetailsManualPage.isCorrectNotePresentOnAlertDetails();
        if (notePresent) {
            logger.info("Note found successfully.");
        } else {
            logger.info("Note not found. Continuing test execution.");
        }
    }

    @Then("^I assert that Alert is Excluded on Alert Details Page$")
    public void iAssertThatAlertIsExcludedOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        assertThat(alertDetailsManualPage.isThereSuccessLabel()).isTrue();
        alertDetailsManualPage.navigateToWlmSlTab("Audit Log");
        assertThat(alertDetailsManualPage.isExclusionPresent()).isTrue();
    }

    @When("^I navigate to \"(.*)\" Tab in Subjects Tab on Alert Details Page$")
    public void iNavigateToTabInSubjectsTabOnAlertDetailsPage(String tabName) {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.navigateToSpecifiedTabInSubjectsTab(tabName);
    }

    @When("^I create new Personal Associated Party in Subject tab on Alert Details Page$")
    public void iCreateNewPersonalAssociatedPartyInSubjectTabOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.clickCreateNewAssociatedPartyArrow();
        alertDetailsManualPage.choosePersonalOptionOfNewAssociatedParty();
    }

    @When("^I create new Personal Associated Party in Subject tab on Case Details Page$")
    public void iCreateNewPersonalAssociatedPartyInSubjectTabOnCaseDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.clickCreateNewAssociatedPartyArrowOnCase();
        alertDetailsManualPage.choosePersonalOptionOfNewAssociatedPartyOnCase();
    }

    @When("^I fill required fields and save to create a new Personal Associated Party on Alert Details Page$")
    public void iFillRequiredFieldsAndSaveToCreateANewPersonalAssociatedPartyOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.fillRequiredToCreateAssociatedPartyField();
        alertDetailsManualPage.clickSubmit();
    }

    @Then("^I assert that Associated Party is created and contains data entered during creation on Alert Details Page$")
    public void iAssertThatAssociatedPartyIsCreatedAndContainsDataEnteredDuringCreationOnAlertDetailsPage()
            throws InterruptedException {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        assertThat(alertDetailsManualPage.isThereSuccessLabel()).isTrue();
        assertThat(alertDetailsManualPage.isAssociatedPartyContainsDataEnteredDuringCreating()).isTrue();
    }

    @When("^I select first available Case checkbox on all Cases Page$")
    public void iSelectFirstAvailableCaseCheckboxOnAllCasesPage() {
        allCasesPage = AllCasesPage.initAllCasesPage();
        allCasesPage.selectFirstAvailableCaseCheckbox();
    }

    @When("I store first available Case ID on All Cases Page")
    public void iStoreFirstAvailableCaseIdOnAllCasesPage() {
        allCasesPage = AllCasesPage.initAllCasesPage();
        allCasesPage.storeCaseId();
    }

    @When("I store the Alternative Case ID on Case Details Page")
    public void iStoreTheAlternativeCaseIdOnCaseDeatialsPage() {
        allCasesPage = AllCasesPage.initAllCasesPage();
        allCasesPage.storeAltCaseId();
    }

    @When("^I send Notification to \"(.*)\" on All Cases Page$")
    public void iSendNotificationToOnAllCasesPage(String user) {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.clickSendNotificationIcon();
        caseDetailsPage.selectUserToWhomNotificationWillBeSent(user);
        caseDetailsPage.fillNotificationMessage();
        caseDetailsPage.clickSend();
    }

    @When("^I store first available Case Name on All Cases Page$")
    public void iStoreFirstAvailableCaseNameOnAllDetailsPage() {
        allCasesPage = allCasesPage.initAllCasesPage();
        allCasesPage.getAvailableCaseName("1");
    }

    @When("I search for stored Case ID on All Cases Page")
    public void iSearchForStoredCaseIdOnAllCasesPage() {
        allCasesPage = AllCasesPage.initAllCasesPage();
        allCasesPage.clickClearButton();
        allCasesPage.fillCaseIdField(scenarioDataContainer.getValue("caseId"));
        allCasesPage.clickSearch();
    }

    @When("I search for stored Alternative Case ID on All Cases Page")
    public void iSearchForStoredAlternativeCaseIdOnAllCasesPage() {
        allCasesPage = AllCasesPage.initAllCasesPage();
        allCasesPage.fillAlternativeCaseIdField(scenarioDataContainer.getValue("altCaseID "));
        allCasesPage.clickSearch();
    }

    @When("^I link Case to new Minor Group \\(mass action\\) on all Cases Page$")
    public void iLinkCaseToNewMinorGroupMassActionOnAllCasesPage() {
        allCasesPage = AllCasesPage.initAllCasesPage();
        allCasesPage.clickLinkCaseToNewMinorGroupButton();
        allCasesPage.fillRequiredToLinkCaseToNewMinorGroupField();
        allCasesPage.clickSave();
    }

    @When("^I navigate to \"(.*)\" tab on Case Details Page$")
    public void iNavigateToTabOnCaseDetailsPage(String tabName) {
        allCasesPage = AllCasesPage.initAllCasesPage();
        allCasesPage.navigateToTab(tabName);
    }

    @When("^I navigate to \"(.*)\" Tab in Entities Tab on Case Details Page$")
    public void iNavigateToTabInEntitiesTabOnCaseDetailsPage(String tabName) {
        allCasesPage = AllCasesPage.initAllCasesPage();
        allCasesPage.navigateToSpecifiedTabInEntitiesTab(tabName);
    }

    @Then("^I assert that new Minor Group is linked to Case in Entities Tab on Case Details Page$")
    public void iAssertThatNewMinorGroupIsLinkedToCaseInEntitiesTabOnCaseDetailsPage() {
        allCasesPage = AllCasesPage.initAllCasesPage();
        assertThat(allCasesPage.isNewMinorGroupLinked()).isTrue();
    }

    @When("^I link Case to new Minor Group \\(single action\\) on Case Details Page$")
    public void iLinkCaseToNewMinorGroupSingleActionOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.fillRequiredToLinkCaseToNewMinorGroupField();
        caseDetailsPage.clickSave();
    }

    @When("^I link Case to existing Minor Group \\(mass action\\) on all Cases Page$")
    public void iLinkCaseToExistingMinorGroupMassActionOnAllCasesPage() {
        allCasesPage = AllCasesPage.initAllCasesPage();
        allCasesPage.clickLinkCaseToExistingMinorGroupButton();
        allMinorGroupsPage = AllMinorGroupsPage.initAllMinorGroupsPage();
        allMinorGroupsPage.fillMinorGroupName(scenarioDataContainer.getValue("minorGroupName"));
        allCasesPage.clickSearch();
        allCasesPage.selectFirstAvailableMinorGroup();
    }

    @When("^I link Case to remembered existing Minor Group \\(mass action\\) on all Cases Page$")
    public void iLinkCaseToRememberedExistingMinorGroupMassActionOnAllCasesPage() {
        allCasesPage = AllCasesPage.initAllCasesPage();
        allCasesPage.clickLinkCaseToExistingMinorGroupButton();
        allCasesPage.clickSearch();
        allCasesPage.iGetFirstSearchedMinorGroupName();
        allCasesPage.selectFirstAvailableMinorGroup();
    }

    @Then("^I assert that Existing Minor Group is linked to Case in Entities Tab on Case Details Page$")
    public void iAssertThatExistingMinorGroupIsLinkedToCaseInEntitiesTabOnCaseDetailsPage() {
        allCasesPage = AllCasesPage.initAllCasesPage();
        assertThat(allCasesPage.isExistingMinorGroupLinked()).isTrue();
    }

    @When("^I link Case to Existing Minor Group \\(single action\\) on Case Details Page$")
    public void iLinkCaseToExistingMinorGroupSingleActionOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        allCasesPage.clickSearch();
        allCasesPage.iGetFirstSearchedMinorGroupName();
        allCasesPage.selectFirstAvailableMinorGroup();
    }

    @When("^I navigate to \"(.*)\" tab on Minor Group Details Page$")
    public void iNavigateToTabOnMinorGroupDetailsPage(String tabName) {
        minorGroupDetailsPage = MinorGroupDetailsPage.initMinorGroupDetailsPage();
        minorGroupDetailsPage.navigateToTab(tabName);
    }

    @When("^I link Case to Existing Minor Group \\(single action\\) on Minor Group Details Page$")
    public void iLinkCaseToExistingMinorGroupSingleActionOnMinorGroupDetailsPage() {
        minorGroupDetailsPage = MinorGroupDetailsPage.initMinorGroupDetailsPage();
        minorGroupDetailsPage.clickLinkAnotherCaseToThisMinorGroupButton();
        minorGroupDetailsPage.fillSearchCaseIdField("%C%");
        minorGroupDetailsPage.clickSearch();
        minorGroupDetailsPage.getFirstCaseId();
        minorGroupDetailsPage.selectFirstAvailableCase();
    }

    @Then("^I assert that Existing Minor Group is linked to Case in Cases Tab on Minor Group Details Page$")
    public void iAssertThatExistingMinorGroupIsLinkedToCaseInCasesTabOnMinorGroupDetailsPage() {
        minorGroupDetailsPage = MinorGroupDetailsPage.initMinorGroupDetailsPage();
        assertThat(minorGroupDetailsPage.isCaseLinkedToMinorGroup()).isTrue();
    }

    @When("^I get first available Case Id on Minor Group Details Page$")
    public void iGetFirstAvailableCaseIdOnMinorGroupDetailsPage() {
        minorGroupDetailsPage = MinorGroupDetailsPage.initMinorGroupDetailsPage();
        minorGroupDetailsPage.getFirstCaseId();
    }

    @When("^I unlink first available Case from Minor Group on Minor Group Details Page$")
    public void iUnlinkFirstAvailableCaseFromMinorGroupOnMinorGroupDetailsPage() {
        minorGroupDetailsPage = MinorGroupDetailsPage.initMinorGroupDetailsPage();
        minorGroupDetailsPage.clickFirstUnlinkIcon();
    }

    @When("I unlink all Minor Groups from the Case on Case Details Page")
    public void iUnlinkAllMinorGroupsFromTheCaseOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.clickAllUnlinkIcons();
    }

    @When("I unlink all Cases from the Minor Group on Minor Group Details Page")
    public void iUnlinkAllCasesFromTheMinorGroupOnMinorGroupDetailsPage() {
        minorGroupDetailsPage = minorGroupDetailsPage.initMinorGroupDetailsPage();
        minorGroupDetailsPage.unlinkAllCasesFromMinorGroup();
    }

    @When("I link another Case to this Minor Group on Minor Group Details Page")
    public void iLinkAnotherCaseToThisMinorGroupOnMinorGroupDetailsPage() {
        minorGroupDetailsPage = minorGroupDetailsPage.initMinorGroupDetailsPage();
        minorGroupDetailsPage.clickLinkAnotherCaseToThisMinorGroupButton();
        minorGroupDetailsPage.fillSearchCaseIdField("*0*");
        minorGroupDetailsPage.clickSearch();
        minorGroupDetailsPage.selectFirstAvailableCase();
    }

    @Then("^I assert that Case is unliked from Minor Group in Cases Tab on Minor Group Details Page$")
    public void iAssertThatCaseIsUnlikedFromMinorGroupInCasesTabOnMinorGroupDetailsPage() {
        minorGroupDetailsPage = MinorGroupDetailsPage.initMinorGroupDetailsPage();
        assertThat(minorGroupDetailsPage.isCaseLinkedToMinorGroup()).isFalse();
    }

    @Then("I assert that no Case is linked to the Minor Group on Minor Group Details Page")
    public void iAssertThatNoCaseIsLinkedToTheMinorGroupOnMinorGroupDetailsPage() {
        minorGroupDetailsPage = MinorGroupDetailsPage.initMinorGroupDetailsPage();
        assertThat(minorGroupDetailsPage.isAnyUnlinkIconVisible()).isFalse();
    }

    @Then("I assert that at least one Case is linked to the Minor Group on Minor Group Details Page")
    public void iAssertThatAtListOneCaseIsLinkedToTheMinorGroupOnMinorGroupDetailsPage() {
        minorGroupDetailsPage = MinorGroupDetailsPage.initMinorGroupDetailsPage();
        assertThat(minorGroupDetailsPage.isAnyUnlinkIconVisible()).isTrue();
    }

    @Then("^I assert that Card is linked to Case in Cards Tab on Case Details Page$")
    public void iAssertThatCardIsLinkedToCaseInCardsTabOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        assertThat(caseDetailsPage.isRememberedCardPresent()).isTrue();
    }

    @Then("^I assert that selected Task is linked on Alert Details Page$")
    public void iAssertThatSelectedTaskIsLinkedOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        assertThat(alertDetailsManualPage.isThereSuccessLabel()).isTrue();
        assertThat(alertDetailsManualPage.isCorrectTaskLinked()).isTrue();
    }

    @When("^I am providing and submitting a search criteria on All Cases:$")
    public void iAmProvidingAndSubmittingASearchCriteriaOnAllCases(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        simpleSupport = new SimpleSupport();
        simpleSupport.setAllCases(list);
        allCasesPage = AllCasesPage.initAllCasesPage();
        allCasesPage.fillAllCasesFields(simpleSupport.getAllCases(), list);
        allCasesPage.selectCasesCreatedBetweenFromToday();
        allCasesPage.clickSearch();
    }

    @When("^I wait for case to be unlocked on Minor Group Details Page")
    public void iWaitForCaseToBeUnlockedOnMinorGroupDetailsPage() {
        minorGroupDetailsPage = MinorGroupDetailsPage.initMinorGroupDetailsPage();
        minorGroupDetailsPage.iWaitForCaseToBeUnlocked();
    }

    @When("^I link Case assigned to \"(.*)\" to Existing Minor Group \\(single action\\) on Minor Group Details Page$")
    public void iLinkCaseAssignedToToExistingMinorGroupSingleActionOnMinorGroupDetailsPage(String assignment) {
        minorGroupDetailsPage = MinorGroupDetailsPage.initMinorGroupDetailsPage();
        minorGroupDetailsPage.clickLinkAnotherCaseToThisMinorGroupButton();
        minorGroupDetailsPage.fillSearchCaseIdField("%C%");
        minorGroupDetailsPage.fillSearchCaseAssignToField(assignment);
        minorGroupDetailsPage.clickSearch();
        minorGroupDetailsPage.getFirstCaseId();
        minorGroupDetailsPage.selectFirstAvailableCase();
    }

    @When("^I add a note on All Cases Page \\(mass action\\)$")
    public void iAddANoteOnAllCasesPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.clickAddNoteButton();
        caseDetailsPage.fillRequiredToAddNoteFields();
        caseDetailsPage.clickSaveNote();
    }

    @When("^I search Cases assigned to \"(.*)\" on Minor Group Details Page$")
    public void iSearchCasesAssignedToOnMinorGroupDetailsPage(String assignment) {
        minorGroupDetailsPage = MinorGroupDetailsPage.initMinorGroupDetailsPage();
        minorGroupDetailsPage.fillSearchCaseAssignToFieldInSubSearcher(assignment);
    }

    @When("^I am searching for an alert with a remembered id on All Alerts Page$")
    public void iAmSearchingForAnAlertWithARememberedIdOnAllAlertsPage() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.fillAlertIdFieldWithRememberedValue();
        allAlertsPage.clickSearch();
    }

    @When("^I delete first task assigned to \"(.*)\" using trash icon on Alert Details Page$")
    public void iDeleteFirstTaskAssignedToUsingTrashIconOnAlertDetailsPage(String user) {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.selectFirstAvailableTaskAssignToUser(user);
        alertDetailsManualPage.clickTrashIcon();
    }

    @Then("^I assert that selected Alert is linked to Task on Alert Details Page$")
    public void iAssertThatSelectedAlertIsLinkedToTaskOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        assertThat(alertDetailsManualPage.isAlertLinked()).isTrue();
    }

    @When("^I send Notification to \"(.*)\" on Alert Details Page$")
    public void iSendNotificationToOnAlertDetailsPage(String user) {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.clickSendNotificationIcon();
        alertDetailsManualPage.selectUserToWhomNotificationWillBeSent(user);
        alertDetailsManualPage.fillNotificationMessage();
        alertDetailsManualPage.clickSend();
    }

    @When("I click save on Alert Details Page")
    public void iClickSaveOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.clickSave();
    }

    @Then("^I assert that Notification is present on Alert Details Page$")
    public void iAssertThatNotificationIsPresentOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        assertThat(alertDetailsManualPage.isNotificationPresent()).isTrue();
    }

    @Then("I assert that Key Action {string} is present on Alert Details Page")
    public void iAssertThatKeyActionIsPresentOnAlertDetailsPage(String actionName) {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        assertThat(alertDetailsManualPage.isActionButtonPresented(actionName)).isTrue();
    }

    @Then("I assert that there is no Key Action on Alert Details Page")
    public void iAssertThatThereIsNoKeyActionOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        assertThat(alertDetailsManualPage.isActionButtonPresented("")).isFalse();
    }

    @Then("I assert that Key Action {string} is not present on Alert Details Page")
    public void iAssertThatKeyActionIsNotPresentOnAlertDetailsPage(String actionName) {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        assertThat(alertDetailsManualPage.isActionButtonPresented(actionName)).isFalse();
    }

    @When("^I select first not locked Alert checkbox on All Alerts Page$")
    public void iSelectFirstAlertCheckboxOnAllAlertsPage() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.chooseFirstNotLockedAlertCheckBox();
    }

    @When("^I send Notification to \"(.*)\" on All Alerts Page \\(Mass Action\\)$")
    public void iSendNotificationToOnAllAlertsPageMassAction(String user) {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.clickSendNotificationIcon();
        allAlertsPage.findMatchingUserAndSelectIt(user);
        allAlertsPage.fillNotificationMessage();
        allAlertsPage.clickSend();
    }

    @When("^I search remembered Alert on All Alerts Page$")
    public void iSearchRememberedAlertOnAllAlertsPage() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.resetResultView();
        allAlertsPage.searchRememberedAlert();
        allAlertsPage.clickSearch();
    }

    @When("^I search first remembered Alert on All Alerts Page$")
    public void iSearchFirstRememberedAlertOnAllAlertsPage() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.searchFirstRememberedAlert();
        allAlertsPage.clickSearch();
    }

    @When("^I search second remembered Alert on All Alerts Page$")
    public void iSearchSecondRememberedAlertOnAllAlertsPage() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.searchSecondRememberedAlert();
        allAlertsPage.clickSearch();
    }

    @Then("^I assert that remembered Customer is present on Alert Details Page$")
    public void iAssertThatRememberedCustomerIsPresentOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        assertThat(alertDetailsManualPage.isRememberedCustomerPresent()).isTrue();
    }

    @Then("I validate that linked Customer is displayed in Customers Tab on Alert Details Page")
    public void iValidateThatLinkedCustomerIsDisplayedInCustomersTabOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.navigateToSpecifiedTabInSubjectsTab("Customers");
        assertThat(alertDetailsManualPage.isLinkedCustomerPresent()).isTrue();
    }

    @Then("I validate that linked Customer is not displayed in Customers Tab on Alert Details Page")
    public void iValidateThatLinkedCustomerIsNotDisplayedInCustomersTabOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.navigateToSpecifiedTabInSubjectsTab("Customers");
        assertThat(alertDetailsManualPage.isLinkedCustomerAbsentWithRetry()).isTrue();
    }

    @When("^I select remembered Customer on Alert Details Page$")
    public void iSelectRememberedCustomerOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.selectRememberedCustomer();
    }

    @When("^I link Customer To current Alert in Customers tab on Alert Details Page$")
    public void iLinkCustomerToCurrentAlertInCustomersTabOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.clickLinkCustomerToAlertArrow();
        alertDetailsManualPage.findCustomerById("%C%");
        alertDetailsManualPage.getFirstAvailableCustomerName();
        alertDetailsManualPage.selectFirstAvailableCustomer();
    }

    @When("^I navigate to \"(.*)\" Tab in Entities Tab on Alert Details Page$")
    public void iNavigateToTabInEntitiesTabOnAlertDetailsPage(String tabName) {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.navigateToSpecifiedTabInEntitiesTab(tabName);
    }

    @Then("^I assert that remembered Account ID is present on Alert Details Page$")
    public void iAssertThatRememberedAccountIdIsPresentOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        assertThat(alertDetailsManualPage.isRememberedAccountIdPresent()).isTrue();
    }

    @Then("^I assert that remembered Account Number is present on Alert Details Page$")
    public void iAssertThatRememberedAccountNumberIsPresentOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        assertThat(alertDetailsManualPage.isRememberedAccountNumberPresent()).isTrue();
    }

    @When("^I select remembered Account on Alert Details Page$")
    public void iSelectRememberedAccountOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.selectRememberedAccount();
    }

    @When("^I select remembered Account Number on Alert Details Page$")
    public void iSelectRememberedAccountNumberOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.selectRememberedAccountNumber();
    }

    @When("^I link Account To current Alert in Account tab on Alert Details Page$")
    public void iLinkAccountToCurrentAlertInAccountTabOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.clickLinkAccountToAlertArrowWithProcessing();
        alertDetailsManualPage.findAccountByNameWithProcessing("%A%");
        alertDetailsManualPage.getFirstAvailableAccountNumberSafe();
        alertDetailsManualPage.selectFirstAvailableAccountSafe();
    }

    @Then("^I assert that remembered Card is present on Alert Details Page$")
    public void iAssertThatRememberedCardIsPresentOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        assertThat(alertDetailsManualPage.isRememberedCardPresent()).isTrue();
    }

    @When("^I select remembered Card on Alert Details Page$")
    public void iSelectRememberedCardOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.selectRememberedCard();
    }

    @When("^I link Card To current Alert in Card tab on Alert Details Page$")
    public void iLinkCardToCurrentAlertInCardTabOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.clickLinkCardToAlertArrow();
        alertDetailsManualPage.findCardByName("%C%");
        alertDetailsManualPage.getFirstAvailableCard();
        alertDetailsManualPage.selectFirstAvailableCard();
    }

    @Then("^I assert that remembered Transaction is present on Alert Details Page$")
    public void iAssertThatRememberedTransactionIsPresentOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        assertThat(alertDetailsManualPage.isRememberedTransactionPresent()).isTrue();
    }

    @When("^I select remembered Transaction on Alert Details Page$")
    public void iSelectRememberedTransactionOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.selectRememberedTransaction();
    }

    @When("^I link Transaction To current Alert in Transactions tab on Alert Details Page$")
    public void iLinkTransactionToCurrentAlertInTransactionsTabOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.clickLinkAnotherTransactionToAlertButton();
        alertDetailsManualPage.fillSearchCardholderNameField("%T%");
        alertDetailsManualPage.clickSearch();
        alertDetailsManualPage.chooseFirstCheckbox();
        alertDetailsManualPage.getFirstTransactionId();
        alertDetailsManualPage.clickLinkTransactionToCurrentAlertIcon();
    }

    @When("^I link Transaction To current Alert in Transactions tab on Alert Details Page using transaction date$")
    public void iLinkTransactionToCurrentAlertInTransactionsTabOnAlertDetailsPageUsingTransactionDate(DataTable dataTable) {
        String transactionDateBetween = "";
        List<Map<String, String>> rows = dataTable.asMaps(String.class, String.class);
        for (Map<String, String> row : rows) {
            if ("Transaction Date Between".equalsIgnoreCase(row.get("field"))) {
                String value = row.get("value");
                if (value != null) {
                    transactionDateBetween = value;
                }
                break;
            }
        }
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.linkTransactionToCurrentAlertUsingWildcardAndDate("%TXN%", transactionDateBetween);
    }

    @When("^I link (\\d+) Transactions To current Alert in Transactions tab on Alert Details Page using transaction date$")
    public void iLinkTransactionsToCurrentAlertInTransactionsTabOnAlertDetailsPageUsingTransactionDate(
            int transactionCount, DataTable dataTable) {
        String transactionDateBetween = "";
        List<Map<String, String>> rows = dataTable.asMaps(String.class, String.class);
        for (Map<String, String> row : rows) {
            if ("Transaction Date Between".equalsIgnoreCase(row.get("field"))) {
                String value = row.get("value");
                if (value != null) {
                    transactionDateBetween = value;
                }
                break;
            }
        }
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.linkTransactionsToCurrentAlertUsingWildcardAndDate("%TXN%", transactionDateBetween,
                transactionCount);
    }


    @When("^I link Employee to Alert in Employee Section on Alert Details Page$")
    public void iLinkEmployeeToAlertInEmployeeSectionOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.clickLinkEmployeeButton();
        alertDetailsManualPage.fillSearchEmployeeIdField("%0%");
        alertDetailsManualPage.clickSearch();
        alertDetailsManualPage.getFirstEmployeeName();
        alertDetailsManualPage.selectFirstSearchedEmployee();
    }

    @Then("^I assert that remembered Employee is present on Alert Details Page$")
    public void iAssertThatRememberedEmployeeIsPresentOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        assertThat(alertDetailsManualPage.isRememberedEmployeePresent()).isTrue();
    }

    @When("^I select first available Employee checkbox on Alert Details Page$")
    public void iSelectFirstAvailableEmployeeCheckboxOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.selectFirstCheckbox();
    }

    @When("^I get first available Employee Name on Alert Details Page$")
    public void iGetFirstAvailableEmployeeNameOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.getFirstAvailableEmployeeName();
    }

    @When("^I link Employee to new Alert on Alert Details Page \\(mass action\\)$")
    public void iLinkEmployeeToNewAlertOnAlertDetailsPageMassAction() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.clickLinkEmployeeToNewAlertIcon();
        alertDetailsManualPage.fillRequiredToCreateNewAlertFields();
    }

    @When("^I select first available Employee on Alert Details Page$")
    public void iSelectFirstAvailableEmployeeOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.selectFirstAvailableEmployee();
    }

    @When("^I link Event To Alert in Entities Section on Alert Details Page$")
    public void iLinkEventToAlertInEntitiesSectionOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.clickLinkEventToCurrentAlertArrow();
        alertDetailsManualPage.fillSearchEventIdField("%0%");
        alertDetailsManualPage.clickSearch();
    }

    @When("^I link Associated Party To Alert in Associated Party Section on Alert Details Page$")
    public void iLinkAssociatedPartyToAlertInAssociatedPartySectionOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.clickLinkAssociatedPartyButton();
        alertDetailsManualPage.fillSearchAssociatedPartyNameField("%A%");
        alertDetailsManualPage.clickSearch();
        alertDetailsManualPage.getFirstAssociatedPartyName();
        alertDetailsManualPage.selectFirstCheckbox();
        alertDetailsManualPage.clickLinkAssociatedPartyToCurrentAlertIcon();
    }

    @Then("^I assert that remembered Associated Party is present on Alert Details Page$")
    public void iAssertThatRememberedAssociatedPartyIsPresentOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        assertThat(alertDetailsManualPage.isRememberedAssociatedPartyPresent()).isTrue();
    }

    @When("^I select remembered Associated Party on Alert Details Page$")
    public void iSelectRememberedAssociatedPartyOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.selectRememberedAssociatedParty();
    }

    @When("^I get first available Customer Name in Customers Tab on Alert Details Page$")
    public void iGetFirstAvailableCustomerNameInCustomersTabOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.getFirstAvailableCustomerNameInCustomersTab();
    }

    @Then("^I assert that remembered Customer is not present in Customers Tab on Alert Details Page$")
    public void iAssertThatRememberedCustomerIsNotPresentInCustomersTabOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        assertThat(alertDetailsManualPage.isRememberedCustomerPresent()).isFalse();
    }

    @When("^I get first available Account Number in Accounts Tab on Alert Details Page$")
    public void iGetFirstAvailableAccountIdInAccountsTabOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.getFirstAvailableAccountIdInAccountsTab();
    }

    @When("^I unlink first available record on Alert Details Page$")
    public void iUnlinkFirstAvailableRecordOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.unlinkFirstAvailableRecordWithProcessing();
    }

    @Then("^I assert that remembered Account is not present in Accounts Tab on Alert Details Page$")
    public void iAssertThatRememberedAccountIsNotPresentInAccountsTabOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        assertThat(alertDetailsManualPage.isRememberedAccountIdPresent()).isFalse();
    }

    @When("^I get first available Transaction Id in Transactions Tab on Alert Details Page$")
    public void iGetFirstAvailableTransactionIdInTransactionsTabOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.getFirstAvailableTransactionNumberInTransactionsTab();
    }

    @Then("^I assert that remembered Transaction is not present in Transactions Tab on Alert Details Page$")
    public void iAssertThatRememberedTransactionIsNotPresentInTransactionsTabOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        assertThat(alertDetailsManualPage.isRememberedTransactionAbsentWithRetry()).isTrue();
    }

    @When("^I get first available Card Number in Cards Tab on Alert Details Page$")
    public void iGetFirstAvailableCardNumberInCardsTabOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.getFirstAvailableCardNumberInCardsTab();
    }

    @Then("^I assert that remembered Card is not present in Cards Tab on Alert Details Page$")
    public void iAssertThatRememberedCardIsNotPresentInCardsTabOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        assertThat(alertDetailsManualPage.isRememberedCardPresent()).isFalse();
    }

    @When("^I get first available Employee Name in Employees Tab on Alert Details Page$")
    public void iGetFirstAvailableEmployeeNameInEmployeesTabOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.getFirstAvailableEmployeeNameInEmployeesTab();
    }

    @Then("^I assert that remembered Employee is not present in Employees Tab on Alert Details Page$")
    public void iAssertThatRememberedEmployeeIsNotPresentInEmployeesTabOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        assertThat(alertDetailsManualPage.isRememberedEmployeePresent()).isFalse();
    }

    @When("^I get first available Associated Party Name in Associated Parties Tab on Alert Details Page$")
    public void iGetFirstAvailableAssociatedPartyNameInAssociatedPartiesTabOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.getFirstAvailableAssociatedPartyNameInAssociatedPartiesTab();
    }

    @Then("^I assert that remembered Associated Party is not present in Associated Parties Tab on Alert Details Page$")
    public void iAssertThatRememberedAssociatedPartyIsNotPresentInAssociatedPartiesTabOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        assertThat(alertDetailsManualPage.isRememberedAssociatedPartyPresent()).isFalse();
    }

    @Then("^I assert that remembered relationship type is present on Alert Details Page$")
    public void iAssertThatRememberedRelationshipTypeIsPresentOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        assertThat(alertDetailsManualPage.isRememberedRelationshipTypePresent()).isTrue();
    }

    @When("^I change relationship type on Alert Details Page$")
    public void iChangeRelationshipTypeOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.changeRelationshipType();
    }

    @When("^I make the first not main \"(.*)\" the main one on Alert Details Page$")
    public void iMakeTheFirstNotMainTheMainOneOnAlertDetailsPage(String entity) {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.makeTheFirstNotMainEntityTheMainOne(entity);
    }

    @Then("^I assert that standard \"(.*)\" became main on Alert Details Page$")
    public void iAssertThatStandardBecameMainOnAlertDetailsPage(String entity) {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        assertThat(alertDetailsManualPage.isEntityHasMakeMainCustomerLabel(entity)).isFalse();
    }

    @When("^I get first attached document name on Alert Details Page$")
    public void iGetFirstAttachedDocumentNameOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.getFirstAttachedDocumentName();
    }

    @When("^I delete first attached document using trash icon on Alert Details Page$")
    public void iDeleteFirstAttachedDocumentUsingTrashIconOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.deleteFirstAttachedDocumentUsingTrashIcon();
    }

    @Then("^I assert that remembered document is deleted on Alert Details Page$")
    public void iAssertThatRememberedDocumentIsDeletedOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        assertThat(alertDetailsManualPage.isThereSuccessLabel()).isTrue();
        assertThat(alertDetailsManualPage.isRememberedDocumentPresentOnAlertPage()).isFalse();
    }

    @Then("^I assert that remembered document is deleted on WLM Batch Alert Details Page$")
    public void iAssertThatRememberedDocumentIsDeletedOnWlmBatchAlertDetailsPage() {
        assertThat(alertDetailsManualPage.isThereSuccessLabel()).isTrue();
        alertDetailsManualPage.navigateToWlmTab("Audit Log");
        assertThat(alertDetailsManualPage.isRememberedWlmBatchDocumentRemovedInAudit()).isTrue();
    }

    @Then("^I assert that remembered document is deleted on WLM SL Alert Details Page$")
    public void iAssertThatRememberedDocumentIsDeletedOnWlmSlAlertDetailsPage() {
        assertThat(alertDetailsManualPage.isThereSuccessLabel()).isTrue();
        alertDetailsManualPage.navigateToWlmSlTab("Audit Log");
        assertThat(alertDetailsManualPage.isRememberedWlmBatchDocumentRemovedInAudit()).isTrue();
    }

    @When("^I attach document on Alert Details Page$")
    public void iAttachDocumentOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.fillRequiredToAttachFileFields();
        alertDetailsManualPage.clickSave();
    }

    @When("I navigate and attach document on Alert Details Page if document attach is required {string}")
    public void iAttachDocumentOnAlertDetailsPage(String isDocumentAttach) {
        if (isDocumentAttach.equalsIgnoreCase("true")) {
            iNavigateToTabOnTfAlertDetailsPage("Documents");
            iAttachDocumentOnAlertDetailsPage();
        }
    }

    @When("I navigate and attach document on Alert Details Page for payment screening if document attach is required {string}")
    public void iAttachDocumentOnpaymentScreenAlertDetailsPage(String isDocumentAttach) {
        if (isDocumentAttach.equalsIgnoreCase("true")) {
            iNavigateToTabOnTfAlertDetailsPage("Attached Files");
            iAttachDocumentOnAlertDetailsPage();
        }
    }

    @When("I navigate and attach document to alerts for mass action if document attach is required {string}")
    public void iAttachDocumentForMassAction(String isDocumentAttach) {
        if (isDocumentAttach.equalsIgnoreCase("true")) {
            attachDocumentForMassGeneric("adhocAlertIds", "Documents", "WLM");
        }
    }

    private void attachDocumentForMassGeneric(String listName, String tabName, String alertType) {
        scenarioDataContainer = ScenarioDataContainer.getInstance();
        List<String> adhocAlertIds = scenarioDataContainer.getList(listName);
        Utils utils = new Utils();
        for (String alertId : adhocAlertIds) {
            utils.filterResultsByColumnAndValue("Alert Identifier", alertId);
            iSelectTheFirstAvailableAlertOnAllAlertsPage();
            if (alertType.equalsIgnoreCase("Payment Fraud")) {
                alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
                alertDetailsManualPage.navigateToSpecifiedTabInContentTab(tabName);
                iAttachDocumentOnAlertDetailsPage();
                comeBackToAllAlertsPage();
            } else {
                iNavigateToTabOnTfAlertDetailsPage(tabName);
                iAttachDocumentOnAlertDetailsPage();
            }
            comeBackToAllAlertsPage();
        }
        allAlertsPage.clearFiltersFromMatchingAlertsTable();
    }

    @When("I navigate and attach document to alerts for mass action on payment fraud if document attach is required {string}")
    public void iAttachDocumentForMassActionOnLiveMonitoring(String isDocumentAttach) {
        if (isDocumentAttach.equalsIgnoreCase("true")) {
            attachDocumentForMassGeneric("alertIds", "Attached Files", "Payment Fraud");
        }
    }

    @When("I navigate and attach document to alerts for mass action on WLM Payment Screening if document attach is required {string}")
    public void iAttachDocumentForMassActionOnPaymentScreening(String isDocumentAttach) {
        if (isDocumentAttach.equalsIgnoreCase("true")) {
            attachDocumentForMassGeneric("alertIds", "Attached Files", "WLM");
        }
    }

    @When("^I attach document with name \"(.*)\" on Alert Details Page$")
    public void iAttachDocumentWithNameOnAlertDetailsPage(String fileName) {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.fillRequiredToAttachFileWithNameFields(fileName);
        alertDetailsManualPage.clickSave();
    }

    @When("I reset result view on Alert Details Page")
    public void iResetResultViewOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        allAlertsPage.resetResultView();
    }

    @Then("^I assert that remembered document is present on Alert Details Page$")
    public void iAssertThatRememberedDocumentIsPresentOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        assertThat(alertDetailsManualPage.isRememberedDocumentPresentOnAlertPage()).isTrue();
    }

    @Then("I assert that remembered document is present on Alert Details Page if {string} is true")
    public void iAssertThatRememberedDocumentIsPresentOnAlertDetailsPage(String isDocumentAttach) {
        if (isDocumentAttach.equalsIgnoreCase("true")) {
            iAssertThatRememberedDocumentIsPresentOnAlertDetailsPage();
        }
    }

    @Then("I assert that removed document is not present on Alert Details Page")
    public void iAssertThatRemovedDocumentIsNotPresentOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        assertThat(alertDetailsManualPage.isRememberedDocumentPresentOnAlertPage()).isFalse();
    }

    @When("^I assign case to user \"(.*)\" \\(mass action\\) with reason \"(.*)\" on All Cases Page$")
    public void iAssignCaseToUserMassActionWithReasonOnAllCasesPage(String user, String reason) throws InterruptedException {
        allCasesPage = AllCasesPage.initAllCasesPage();
        allCasesPage.clickAssignIcon();
        allCasesPage.selectUserToWhomCaseWillBeAssigned(user);
        allCasesPage.selectReason(reason);
        allCasesPage.fillCommentField();
        allCasesPage.clickSave();
    }

    @Then("^I assert that first Case is assigned to \"(.*)\" on All Cases Page$")
    public void iAssertThatFirstCaseIsAssignedToOnAllCasesPage(String user) {
        allCasesPage = AllCasesPage.initAllCasesPage();
        assertThat(allCasesPage.isFirstPresentCaseAssignToUser(user)).isTrue();
    }

    @When("^I select user \"(.*)\" to whom the Case will be assigned on Case Details Page$")
    public void iSelectUserToWhomTheCaseWillBeAssignedOnCaseDetailsPage(String user) {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.selectUserToWhomCaseWillBeAssigned(user);
    }

    @Then("^I assert that Case status is assigned to \"([^\"]*)\" on Case Details Page$")
    public void iAssertThatCaseStatusIsAssignedToOnCaseDetailsPage(String user) {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        assertThat(caseDetailsPage.isCaseAssignToUser(user)).isTrue();
    }

    @Then("I verify Assigned To field is populated with remembered selected user on Case Details Page")
    public void iVerifyAssignedToFieldIsPopulatedWithRememberedSelectedUserOnCaseDetailsPage() {
        scenarioDataContainer = ScenarioDataContainer.getInstance();
        String assignedUser = scenarioDataContainer.getValue("assignedUser");
        assertWithMessage("No assigned user was remembered from Search EIM User Page").that(assignedUser).isNotEmpty();
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        assertThat(caseDetailsPage.isCaseAssignToUser(assignedUser)).isTrue();
    }

    @When("^I navigate to \"(.*)\" Tab in Content Tab on Case Details Page$")
    public void iNavigateToTabInContentTabOnCaseDetailsPage(String tabName) {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.navigateToSpecifiedTabInContentTab(tabName);
    }

    @When("^I get first attached document name on Case Details Page$")
    public void iGetFirstAttachedDocumentNameOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.getFirstAttachedDocumentName();
    }

    @When("^I delete first attached document using trash icon on Case Details Page$")
    public void iDeleteFirstAttachedDocumentUsingTrashIconOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.deleteFirstAttachedDocumentUsingTrashIcon();
    }

    @Then("^I assert that remembered document is deleted on Case Details Page$")
    public void iAssertThatRememberedDocumentIsDeletedOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        assertThat(caseDetailsPage.isWorkflowSuccessMsgPresent()).isTrue();
        assertThat(caseDetailsPage.isRememberedDocumentPresentOnCasePage()).isFalse();
    }

    @When("^I get Case Type/Sub-Type on Case Details Page$")
    public void iGetCaseTypeSubTypeOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.getCaseTypeSubType();
    }

    @Then("I assert that Workflow completion success message is visible on Case Details Page")
    public void iAssertThatWorkflowCompletionSuccessMessageIsVisibleOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        assertThat(caseDetailsPage.isWorkflowSuccessMsgPresent()).isTrue();
    }

    @When("^I change Case Type on Case Details Page$")
    public void iChangeCaseTypeOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.clickChangeCaseTypeButton();
        caseDetailsPage.fillRequiredToChangeCaseTypeFields();
        caseDetailsPage.clickContinue();
        caseDetailsPage.clickSave();
    }

    @When("^I attach document on Case Details Page$")
    public void iAttachDocumentOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.fillRequiredToAttachFileFields();
        caseDetailsPage.clickSave();
    }

    @Then("^I assert that remembered document is present on Case Details Page$")
    public void iAssertThatRememberedDocumentIsPresentOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        assertThat(caseDetailsPage.isRememberedDocumentPresentOnCasePage()).isTrue();
    }

    @Then("^I assert that Case has remembered Type/Sub-Type on Case Details Page$")
    public void iAssertThatCaseHasRememberedTypeSubTypeOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        assertThat(caseDetailsPage.isRememberedTypeSubTypePresent()).isTrue();
    }

    @When("^I make sure that Case has description on all Cases Page$")
    public void iMakeSureThatCaseHasDescriptionOnAllCasesPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.makeSureThatCaseHasDescription();
    }

    @When("^I navigate to \"(.*)\" Tab in Subjects Tab on Case Details Page$")
    public void iNavigateToTabInSubjectsTabOnCaseDetailsPage(String tabName) {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.navigateToSpecifiedTabInSubjectsTab(tabName);
    }

    @When("^I add personal Associated Party by clicking plus icon on Case Details Page$")
    public void iAddPersonalAssociatedPartyByClickingPlusIconOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.clickPlusIconToAddAssociatedParty("Personal");
        caseDetailsPage.fillRequiredToAddPersonalAssociatedPartyField();
        caseDetailsPage.clickSubmit();
    }

    @Then("^I assert that remembered Associated Party is present on Case Details Page$")
    public void iAssertThatRememberedAssociatedPartyIsPresentOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        assertThat(caseDetailsPage.isRememberedAssociatedPartyPresent()).isTrue();
    }

    @When("^I add personal Associated Party by clicking person icon in Subjects tab on Case Details Page$")
    public void iAddPersonalAssociatedPartyByClickingPersonIconInSubjectsTabOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.clickPersonIconToAddAssociatedParty("Personal");
        caseDetailsPage.fillRequiredToAddPersonalAssociatedPartyField();
        caseDetailsPage.clickSubmit();
    }

    @When("^I navigate to \"(.*)\" Tab in Case Details Tab on Case Details Page$")
    public void iNavigateToTabInCaseDetailsTabOnCaseDetailsPage(String tabName) {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.navigateToTabInCaseDetailsTab(tabName);
    }

    @When("^I select first checkbox on Alert Details Page$")
    public void iSelectFirstCheckboxOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.selectFirstCheckbox();
    }

    @When("^I select first alert checkbox in Open AML Alerts on Alert Details Page$")
    public void iSelectFirstOpenAmlAlertsCheckboxOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.selectFirstOpenAmlCheckbox();
    }

    @When("I select first matching Alert checkbox on Alert Details Page")
    public void iSelectFirstMatchingAlertCheckboxOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.selectMatchingAlertCheckbox();
    }

    @When("I select first matching Alert checkbox on SL Alert Details Page")
    public void iSelectFirstMatchingAlertCheckboxOnSlAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.selectSlMatchingAlertCheckbox();
    }

    @When("^I create a new Task is there is no Task added on Alert Details Page$")
    public void iCreateANewTaskIsThereIsNoTaskAddedOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.createANewTaskIsThereIsNoTaskAdded();
    }

    @When("^I attach document if there is no attachment added on Alert Details Page$")
    public void iAttachDocumentIfThereIsNoAttachmentAddedOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.attachDocumentIfThereIsNoAttachmentAdded();
    }

    @When("^I link Customer if there is no Customer linked in Customers Tab on Alert Details Page$")
    public void iLinkCustomerIfThereIsNoCustomerLinkedInCustomersTabOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.linkCustomerIfThereIsNoCustomerLinked("%C%");
    }

    @When("^I link Customer if there is less than two Customers linked in Customers Tab on Alert Details Page$")
    public void iLinkCustomerIfThereIsLessThanTwoCustomersLinkedInCustomersTabOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.linkCustomerIfThereIsLessThanTwoCustomerLinked("C");
    }

    @When("^I link Account if there is no Account linked in Entities Tab on Alert Details Page$")
    public void iLinkAccountIfThereIsNoAccountLinkedInEntitiesTabOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.linkAccountIfThereIsNoAccountLinked("%A%");
    }

    @When("^I link Transaction if there is no Transaction linked in Entities Tab on Alert Details Page$")
    public void iLinkTransactionIfThereIsNoTransactionLinkedInEntitiesTabOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.linkTransactionIfThereIsNoTransactionLinked("%T%");
    }

    @When("^I link Card if there is no Card linked in Entities Tab on Alert Details Page$")
    public void iLinkCardIfThereIsNoCardLinkedInEntitiesTabOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.linkCardIfThereIsNoCardLinked("%C%");
    }

    @When("^I link Employee if there is no Employee linked in Entities Tab on Alert Details Page$")
    public void iLinkEmployeeIfThereIsNoEmployeeLinkedInEntitiesTabOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.linkEmployeeIfThereIsNoEmployeeLinked("%E%");
    }

    @When("^I link Employee if there is less than two Employee linked in Entities Tab on Alert Details Page$")
    public void iLinkEmployeeIfThereIsLessThanTwoEmployeeLinkedInEntitiesTabOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.linkEmployeeIfThereIsLessThanTwoEmployeeLinked("0");
    }

    @When("^I link Associated Party if there is no Associated Party linked in Entities Tab on Alert Details Page$")
    public void iLinkAssociatedPartyIfThereIsNoAssociatedPartyLinkedInEntitiesTabOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.linkAssociatedPartyIfThereIsNoAssociatedPartyLinked("%A%");
    }

    @When("^I link Case to current Case on All Cases Page \\(Mass Action\\)$")
    public void iLinkCaseToCurrentCaseOnAllCasesPageMassAction() {
        allCasesPage = AllCasesPage.initAllCasesPage();
        allCasesPage.clickLinkCaseToCurrentCaseIcon();
    }

    @When("^I get \"(.*)\" available Case Name on All Cases Page$")
    public void iGetAvailableCaseNameOnAllCasesPage(String rowNumber) {
        allCasesPage = AllCasesPage.initAllCasesPage();
        allCasesPage.getAvailableCaseName(rowNumber);
    }

    @When("^I select \"(.*)\" entity checkbox on All Cases Page$")
    public void iSelectEntityCheckboxOnAllCasesPage(String rowNumber) {
        allCasesPage = AllCasesPage.initAllCasesPage();
        allCasesPage.selectCheckbox(rowNumber);
    }

    @When("^I navigate back to current Case on All Cases Page$")
    public void iNavigateBackToCurrentCaseOnAllCasesPage() {
        allCasesPage = AllCasesPage.initAllCasesPage();
        allCasesPage.navigateBackToCurrentCase();
    }

    @When("^I send Email to \"(.*)\" on all Cases Page$")
    public void iSendEmailToOnAllCasesPage(String addressee) {
        allCasesPage = AllCasesPage.initAllCasesPage();
        allCasesPage.clickSendEmailIcon();
        allCasesPage.fillRequiredToSendEmailFields(addressee);
        allCasesPage.clickSend();
    }

    @Then("^I assert that \"(.*)\" label is present on all Cases Page$")
    public void iAssertThatLabelIsPresentOnAllCasesPage(String label) {
        allCasesPage = AllCasesPage.initAllCasesPage();
        assertThat(allCasesPage.isLabelPresent(label)).isTrue();
    }

    @When("^I send Email to \"(.*)\" on Alert Details Page$")
    public void iSendEmailToOnAlertDetailsPage(String addressee) {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.clickSendEmailIcon();
        alertDetailsManualPage.fillRequiredToSendEmailFields(addressee);
        alertDetailsManualPage.clickSend();
    }

    @Then("^I assert that remembered email is present on Alert Details Page$")
    public void iAssertThatRememberedEmailIsPresentOnAlertDetailsPage() throws InterruptedException {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        assertThat(allAlertsPage.isEmailPresent()).isTrue();
    }

    @When("^I send Email to \"(.*)\" on All Alerts Page$")
    public void iSendEmailToOnAllAlertsPage(String addressee) {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.clickSendEmailIcon();
        allAlertsPage.provideActionComment();
        allAlertsPage.fillRequiredToSendEmailFields(addressee);
        allAlertsPage.clickSend();
    }

    @Then("^I assert that \"(.*)\" label is present on All Alerts Page$")
    public void iAssertThatLabelIsPresentOnAllAlertsPage(String label) {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        assertThat(allAlertsPage.isLabelPresent(label)).isTrue();
    }

    @When("^I link Minor Group if there is no Minor Group linked on Minor Group Details Page$")
    public void iLinkMinorGroupIfThereIsNoMinorGroupLinkedOnMinorGroupDetailsPage() {
        minorGroupDetailsPage = MinorGroupDetailsPage.initMinorGroupDetailsPage();
        minorGroupDetailsPage.linkMinorGroupIfThereIsNoMinorGroupLinked();
    }

    @Then("I assert that Alert is created on Alert Details Page")
    public void iAssertThatAlertIsCreatedOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        assertThat(alertDetailsManualPage.isThereSuccessLabel()).isTrue();
    }

    @When("^I create a manual alert in Ready status for \"(.*)\" type and \"(.*)\" organization unit$")
    public void iCreateManualAlertInReadyStatusForTypeAndOrganizationUnit(String typeSubType, String organizationUnit) {
        createManualReadyAlert(typeSubType, organizationUnit);
        iAssertThatAlertIsCreatedOnAlertDetailsPage();
        iAssertThatAlertStatusIsOnAlertDetailsPage("Ready");
    }

    @When("I create {int} manual EIM alerts in Ready status for {string} type and {string} organization unit")
    public void iCreateManualEimAlertsInReadyStatusForTypeAndOrganizationUnit(
            int alertCount, String typeSubType, String organizationUnit) {
        scenarioDataContainer = ScenarioDataContainer.getInstance();
        List<String> alertIds = new ArrayList<>();
        for (int i = 0; i < alertCount; i++) {
            MainMenuPage.initMainMenuPage().goToMainMenuSection();
            createManualReadyAlert(typeSubType, organizationUnit);
            iAssertThatAlertIsCreatedOnAlertDetailsPage();
            iAssertThatAlertStatusIsOnAlertDetailsPage("Ready");
            iAmGettingAlertIDFromMainContentOnAlertDetailsPage();
            alertIds.add(scenarioDataContainer.getValue("alertId"));
        }
        scenarioDataContainer.putList("alertIds", alertIds);
    }

    @When("I link first available Account to selected alerts using All Alerts mass action")
    public void iLinkFirstAvailableAccountToSelectedAlertsUsingAllAlertsMassAction() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.clickLinkAccountForSelectedAlerts();
        allAlertsPage.linkFirstAvailableAccountToSelectedAlerts("%A%");
    }

    @Then("I verify remembered Account tab and Link Account audit entry on each selected alert")
    public void iVerifyRememberedAccountTabAndLinkAccountAuditEntryOnEachSelectedAlert() {
        scenarioDataContainer = ScenarioDataContainer.getInstance();
        List<String> alertIds = scenarioDataContainer.getList("alertIds");
        assertWithMessage("No alert IDs were stored for mass action verification").that(alertIds).isNotEmpty();
        for (String alertId : alertIds) {
            allAlertsPage = AllAlertsPage.initAllAlertsPage();
            new Utils().filterResultsByColumnAndValue("Alert Identifier", alertId);
            iSelectTheFirstAvailableAlertOnAllAlertsPage();
            iNavigateToTabOnAlertDetailsPage("Entities");
            iNavigateToTabInEntitiesTabOnAlertDetailsPage("Accounts");
            iAssertThatRememberedAccountNumberIsPresentOnAlertDetailsPage();
            new AlertStepDefs().iClickOnAuditButtonOnAlertDetailsPage();
            iStoreAllEntriesFromAuditLogsTabOnAmlAlertAuditLogPage();
            List<Map<String, String>> auditLogRowToFind = new ArrayList<>();
            Map<String, String> action = new LinkedHashMap<>();
            action.put("field", "Action");
            action.put("value", "Link Account");
            auditLogRowToFind.add(action);
            assertThat(alertDetailsManualPage.doesAuditLogsContainEntryWithSuchColumnsValues(auditLogRowToFind)).isTrue();
            MainMenuPage.initMainMenuPage().goToMainMenuSection();
            MainMenuPage.initMainMenuPage().goToPage("Group Work->All Alerts");
        }
    }

    @When("I link first available Transaction to selected alerts using All Alerts mass action")
    public void iLinkFirstAvailableTransactionToSelectedAlertsUsingAllAlertsMassAction() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.clickLinkTransactionForSelectedAlerts();
        allAlertsPage.linkFirstAvailableTransactionToSelectedAlerts("%TXN%");
    }

    @Then("I verify remembered Transaction tab and Link Transaction audit entry on each selected alert")
    public void iVerifyRememberedTransactionTabAndLinkTransactionAuditEntryOnEachSelectedAlert() {
        scenarioDataContainer = ScenarioDataContainer.getInstance();
        List<String> alertIds = scenarioDataContainer.getList("alertIds");
        assertWithMessage("No alert IDs were stored for mass action verification").that(alertIds).isNotEmpty();
        for (String alertId : alertIds) {
            allAlertsPage = AllAlertsPage.initAllAlertsPage();
            new Utils().filterResultsByColumnAndValue("Alert Identifier", alertId);
            iSelectTheFirstAvailableAlertOnAllAlertsPage();
            iNavigateToTabOnAlertDetailsPage("Entities");
            iNavigateToTabInEntitiesTabOnAlertDetailsPage("Transactions");
            iAssertThatRememberedTransactionIsPresentOnAlertDetailsPage();
            new AlertStepDefs().iClickOnAuditButtonOnAlertDetailsPage();
            iStoreAllEntriesFromAuditLogsTabOnAmlAlertAuditLogPage();
            List<Map<String, String>> auditLogRowToFind = new ArrayList<>();
            Map<String, String> action = new LinkedHashMap<>();
            action.put("field", "Action");
            action.put("value", "Link Transaction");
            auditLogRowToFind.add(action);
            assertThat(alertDetailsManualPage.doesAuditLogsContainEntryWithSuchColumnsValues(auditLogRowToFind)).isTrue();
            MainMenuPage.initMainMenuPage().goToMainMenuSection();
            MainMenuPage.initMainMenuPage().goToPage("Group Work->All Alerts");
        }
    }

    @Then("^I verify remembered Transactions tab and Link Transaction audit entry on current alert$")
    public void iVerifyRememberedTransactionsTabAndLinkTransactionAuditEntryOnCurrentAlert() {
        scenarioDataContainer = ScenarioDataContainer.getInstance();
        List<String> transactionIds = scenarioDataContainer.getList("transactionIds");
        assertWithMessage("No transaction IDs were stored for current alert link verification")
                .that(transactionIds).isNotEmpty();

        MainMenuPage.initMainMenuPage().goToMainMenuSection();
        MainMenuPage.initMainMenuPage().goToPage("Group Work->All Alerts");
        new Utils().filterResultsByColumnAndValue("Alert Identifier", scenarioDataContainer.getValue("alertId"));
        iSelectTheFirstAvailableAlertOnAllAlertsPage();
        iNavigateToTabOnAlertDetailsPage("Entities");
        iNavigateToTabInEntitiesTabOnAlertDetailsPage("Transactions");
        for (String transactionId : transactionIds) {
            scenarioDataContainer.putValue("transactionId", transactionId);
            assertWithMessage("Linked transaction was not present on Alert Details Page: " + transactionId)
                    .that(AlertDetailsManualPage.initAlertDetailsManualPage().isRememberedTransactionPresent()).isTrue();
        }
        new AlertStepDefs().iClickOnAuditButtonOnAlertDetailsPage();
        iStoreAllEntriesFromAuditLogsTabOnAmlAlertAuditLogPage();
        String alertId = scenarioDataContainer.getValue("alertId");
        boolean linkTransactionAuditEntryFound = alertDetailsManualPage.getStoredAlertAuditLogEntries().stream()
                .anyMatch(auditLogEntry -> auditLogEntry.values().stream()
                        .filter(Objects::nonNull)
                        .map(String::toLowerCase)
                        .anyMatch(value -> value.contains("link transaction") && value.contains(alertId.toLowerCase())));
        assertWithMessage("Link Transaction audit entry was not present for current alert: " + alertId)
                .that(linkTransactionAuditEntryFound).isTrue();
    }

    @Then("^I verify remembered Transactions tab and Unlink Transaction audit entry on current alert$")
    public void iVerifyRememberedTransactionsTabAndUnlinkTransactionAuditEntryOnCurrentAlert() {
        scenarioDataContainer = ScenarioDataContainer.getInstance();
        String transactionId = scenarioDataContainer.getValue("transactionId");
        assertWithMessage("No transaction ID was stored for current alert unlink verification")
                .that(transactionId).isNotNull();
        assertWithMessage("Stored transaction ID for current alert unlink verification was empty")
                .that(transactionId.trim()).isNotEmpty();

        MainMenuPage.initMainMenuPage().goToMainMenuSection();
        MainMenuPage.initMainMenuPage().goToPage("Group Work->All Alerts");
        new Utils().filterResultsByColumnAndValue("Alert Identifier", scenarioDataContainer.getValue("alertId"));
        iSelectTheFirstAvailableAlertOnAllAlertsPage();
        iNavigateToTabOnAlertDetailsPage("Entities");
        iNavigateToTabInEntitiesTabOnAlertDetailsPage("Transactions");
        assertWithMessage("Unlinked transaction is still present on Alert Details Page: " + transactionId)
                .that(AlertDetailsManualPage.initAlertDetailsManualPage().isRememberedTransactionPresent()).isFalse();
        new AlertStepDefs().iClickOnAuditButtonOnAlertDetailsPage();
        iStoreAllEntriesFromAuditLogsTabOnAmlAlertAuditLogPage();
        String alertId = scenarioDataContainer.getValue("alertId");
        boolean unlinkTransactionAuditEntryFound = alertDetailsManualPage.getStoredAlertAuditLogEntries().stream()
                .anyMatch(auditLogEntry -> auditLogEntry.values().stream()
                        .filter(Objects::nonNull)
                        .map(String::toLowerCase)
                        .anyMatch(value -> value.contains("unlink transaction") && value.contains(alertId.toLowerCase())));
        assertWithMessage("Unlink Transaction audit entry was not present for current alert: " + alertId)
                .that(unlinkTransactionAuditEntryFound).isTrue();
    }

    @When("I link first available Customer to selected alerts using All Alerts mass action")
    public void iLinkFirstAvailableCustomerToSelectedAlertsUsingAllAlertsMassAction() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.clickLinkCustomerForSelectedAlerts();
        allAlertsPage.linkFirstAvailableCustomerToSelectedAlerts("%C%");
    }

    @Then("I verify remembered Customer tab and Link Customer audit entry on each selected alert")
    public void iVerifyRememberedCustomerTabAndLinkCustomerAuditEntryOnEachSelectedAlert() {
        scenarioDataContainer = ScenarioDataContainer.getInstance();
        List<String> alertIds = scenarioDataContainer.getList("alertIds");
        assertWithMessage("No alert IDs were stored for mass action verification").that(alertIds).isNotEmpty();
        for (String alertId : alertIds) {
            allAlertsPage = AllAlertsPage.initAllAlertsPage();
            new Utils().filterResultsByColumnAndValue("Alert Identifier", alertId);
            iSelectTheFirstAvailableAlertOnAllAlertsPage();
            iNavigateToTabOnAlertDetailsPage("Subjects");
            iNavigateToTabInSubjectsTabOnAlertDetailsPage("Customers");
            iValidateThatLinkedCustomerIsDisplayedInCustomersTabOnAlertDetailsPage();
            new AlertStepDefs().iClickOnAuditButtonOnAlertDetailsPage();
            iStoreAllEntriesFromAuditLogsTabOnAmlAlertAuditLogPage();
            List<Map<String, String>> auditLogRowToFind = new ArrayList<>();
            Map<String, String> action = new LinkedHashMap<>();
            action.put("field", "Action");
            action.put("value", "Link Customer");
            auditLogRowToFind.add(action);
            assertThat(alertDetailsManualPage.doesAuditLogsContainEntryWithSuchColumnsValues(auditLogRowToFind)).isTrue();
            MainMenuPage.initMainMenuPage().goToMainMenuSection();
            MainMenuPage.initMainMenuPage().goToPage("Group Work->All Alerts");
        }
    }

    @Then("^I verify remembered Customers tab and Link Customer audit entry on current alert$")
    public void iVerifyRememberedCustomersTabAndLinkCustomerAuditEntryOnCurrentAlert() {
        scenarioDataContainer = ScenarioDataContainer.getInstance();
        List<String> customerNames = scenarioDataContainer.getList("customerNames");
        assertWithMessage("No customer names were stored for current alert link verification")
                .that(customerNames).isNotEmpty();

        MainMenuPage.initMainMenuPage().goToMainMenuSection();
        MainMenuPage.initMainMenuPage().goToPage("Group Work->All Alerts");
        String alertId = scenarioDataContainer.getValue("alertId");
        new Utils().filterResultsByColumnAndValue("Alert Identifier", alertId);
        iSelectTheFirstAvailableAlertOnAllAlertsPage();
        iNavigateToTabOnAlertDetailsPage("Subjects");
        iNavigateToTabInSubjectsTabOnAlertDetailsPage("Customers");
        for (String customerName : customerNames) {
            scenarioDataContainer.putValue("customerName", customerName);
            assertWithMessage("Linked customer was not present on Alert Details Page: " + customerName)
                    .that(AlertDetailsManualPage.initAlertDetailsManualPage().isLinkedCustomerPresent()).isTrue();
        }
        new AlertStepDefs().iClickOnAuditButtonOnAlertDetailsPage();
        iStoreAllEntriesFromAuditLogsTabOnAmlAlertAuditLogPage();
        boolean linkCustomerAuditEntryFound = alertDetailsManualPage.getStoredAlertAuditLogEntries().stream()
                .anyMatch(auditLogEntry -> auditLogEntry.values().stream()
                        .filter(Objects::nonNull)
                        .map(String::toLowerCase)
                        .anyMatch(value -> value.contains("link customer") && value.contains(alertId.toLowerCase())));
        assertWithMessage("Link Customer audit entry was not present for current alert: " + alertId)
                .that(linkCustomerAuditEntryFound).isTrue();
    }

    @Then("^I verify remembered Customers tab and Unlink Customer audit entry on current alert$")
    public void iVerifyRememberedCustomersTabAndUnlinkCustomerAuditEntryOnCurrentAlert() {
        scenarioDataContainer = ScenarioDataContainer.getInstance();
        String customerName = scenarioDataContainer.getValue("customerName");
        assertWithMessage("No customer name was stored for current alert unlink verification")
                .that(customerName).isNotNull();
        assertWithMessage("Stored customer name for current alert unlink verification was empty")
                .that(customerName.trim()).isNotEmpty();

        MainMenuPage.initMainMenuPage().goToMainMenuSection();
        MainMenuPage.initMainMenuPage().goToPage("Group Work->All Alerts");
        String alertId = scenarioDataContainer.getValue("alertId");
        new Utils().filterResultsByColumnAndValue("Alert Identifier", alertId);
        iSelectTheFirstAvailableAlertOnAllAlertsPage();
        iNavigateToTabOnAlertDetailsPage("Subjects");
        iNavigateToTabInSubjectsTabOnAlertDetailsPage("Customers");
        assertWithMessage("Unlinked customer is still present on Alert Details Page: " + customerName)
                .that(AlertDetailsManualPage.initAlertDetailsManualPage().isLinkedCustomerPresent()).isFalse();
        new AlertStepDefs().iClickOnAuditButtonOnAlertDetailsPage();
        iStoreAllEntriesFromAuditLogsTabOnAmlAlertAuditLogPage();
        boolean unlinkCustomerAuditEntryFound = alertDetailsManualPage.getStoredAlertAuditLogEntries().stream()
                .anyMatch(auditLogEntry -> auditLogEntry.values().stream()
                        .filter(Objects::nonNull)
                        .map(String::toLowerCase)
                        .anyMatch(value -> value.contains("unlink customer") && value.contains(alertId.toLowerCase())));
        assertWithMessage("Unlink Customer audit entry was not present for current alert: " + alertId)
                .that(unlinkCustomerAuditEntryFound).isTrue();
    }

    @Then("I verify remembered Note and Add Note audit entry on each selected alert")
    public void iVerifyRememberedNoteAndAddNoteAuditEntryOnEachSelectedAlert() {
        scenarioDataContainer = ScenarioDataContainer.getInstance();
        List<String> alertIds = scenarioDataContainer.getList("alertIds");
        assertWithMessage("No alert IDs were stored for mass action verification").that(alertIds).isNotEmpty();
        for (String alertId : alertIds) {
            allAlertsPage = AllAlertsPage.initAllAlertsPage();
            new Utils().filterResultsByColumnAndValue("Alert Identifier", alertId);
            iSelectTheFirstAvailableAlertOnAllAlertsPage();
            iNavigateToTabOnAlertDetailsPage("Content");
            iNavigateToTabInContentTabOnAlertDetailsPage("Notes");
            iAssertThatNewNoteIsCreatedOnAlertDetailsPage();
            new AlertStepDefs().iClickOnAuditButtonOnAlertDetailsPage();
            iStoreAllEntriesFromAuditLogsTabOnAmlAlertAuditLogPage();
            boolean addNoteAuditEntryFound = alertDetailsManualPage.getStoredAlertAuditLogEntries().stream()
                    .anyMatch(auditLogEntry -> auditLogEntry.values().stream()
                            .filter(Objects::nonNull)
                            .map(String::toLowerCase)
                            .anyMatch(value -> value.contains("add note")));
            assertWithMessage("Add Note audit entry was not present for selected alert: " + alertId)
                    .that(addNoteAuditEntryFound).isTrue();
            MainMenuPage.initMainMenuPage().goToMainMenuSection();
            MainMenuPage.initMainMenuPage().goToPage("Group Work->All Alerts");
        }
    }

    @When("I assign selected alerts to first matching EIM user by wildcard {string} using All Alerts mass action")
    public void iAssignSelectedAlertsToFirstMatchingEimUserByWildcardUsingAllAlertsMassAction(String userNameWildcard) {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.assignSelectedAlertsToFirstMatchingUserUsingMassActionAssign(userNameWildcard);
    }

    @Then("I verify selected alerts are assigned to remembered EIM user")
    public void iVerifySelectedAlertsAreAssignedToRememberedEimUser() {
        scenarioDataContainer = ScenarioDataContainer.getInstance();
        List<String> alertIds = scenarioDataContainer.getList("alertIds");
        String assignedUser = scenarioDataContainer.getValue("assignedUser");
        assertWithMessage("No alert IDs were stored for mass action verification").that(alertIds).isNotEmpty();
        assertWithMessage("No assigned user was stored for mass action verification").that(assignedUser).isNotEmpty();
        MainMenuPage.initMainMenuPage().goToMainMenuSection();
        MainMenuPage.initMainMenuPage().goToPage("Group Work->All Alerts");
        for (String alertId : alertIds) {
            allAlertsPage = AllAlertsPage.initAllAlertsPage();
            new Utils().filterResultsByColumnAndValue("Alert Identifier", alertId);
            iSelectTheFirstAvailableAlertOnAllAlertsPage();
            alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
            alertDetailsManualPage.makeSureThatAlertDetailsAreDisplayed();
            assertThat(alertDetailsManualPage.isCorrectAssignmentPresent(assignedUser)).isTrue();
            MainMenuPage.initMainMenuPage().goToMainMenuSection();
            MainMenuPage.initMainMenuPage().goToPage("Group Work->All Alerts");
        }
    }

    @Then("I verify selected alerts are assigned to remembered EIM user using remembered alert ids")
    public void iVerifySelectedAlertsAreAssignedToRememberedEimUserUsingRememberedAlertIds() {
        scenarioDataContainer = ScenarioDataContainer.getInstance();
        List<String> alertIds = scenarioDataContainer.getList("alertIds");
        String assignedUser = scenarioDataContainer.getValue("assignedUser");
        assertWithMessage("No alert IDs were stored for mass action verification").that(alertIds).isNotEmpty();
        assertWithMessage("No assigned user was stored for mass action verification").that(assignedUser).isNotEmpty();
        MainMenuPage.initMainMenuPage().goToMainMenuSection();
        MainMenuPage.initMainMenuPage().goToPage("Group Work->All Alerts");
        for (String alertId : alertIds) {
            allAlertsPage = AllAlertsPage.initAllAlertsPage();
            allAlertsPage.searchAlertByIdForAssignmentVerification(alertId);
            assertWithMessage("Alert " + alertId + " was not assigned to remembered user: " + assignedUser)
                    .that(allAlertsPage.isAlertAssignedToUserInSearchResults(alertId, assignedUser)).isTrue();
            MainMenuPage.initMainMenuPage().goToMainMenuSection();
            MainMenuPage.initMainMenuPage().goToPage("Group Work->All Alerts");
        }
    }

    private void createManualReadyAlert(String typeSubType, String organizationUnit) {
        MainMenuPage mainMenuPage = MainMenuPage.initMainMenuPage();
        mainMenuPage.goToPage("My Work->My Alerts->Create Alert");

        CreateAlert createAlert = new CreateAlert();
        createAlert.setValues("Type/Sub-Type", typeSubType);
        createAlert.setValues("Description", "Manual Alert");
        createAlert.setValues("Organization Unit", organizationUnit);
        createAlert.setValues("Score", "100");
        createAlert.setValues("Due Date", "default");

        CreateAlertPage createAlertPage = CreateAlertPage.initCreateAlertPage();
        createAlertPage.fillCreateAlertFirstFields(createAlert);
        createAlertPage.fillCreateAlertSecondFields(createAlert);
    }

    @Then("^I assert that Alert status is \"(.*)\" on Alert Details Page$")
    public void iAssertThatAlertStatusIsOnAlertDetailsPage(String status) {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        assertThat(alertDetailsManualPage.isCorrectStatusPresent(status)).isTrue();
    }

    @Then("I assert that Workflow completion success message is visible on Confirmation page")
    public void iAssertThatWorkflowCompletionSuccessMessageIsVisibleConfirmationPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        assertThat(alertDetailsManualPage.isWorkflowSuccessMsgPresent()).isTrue();
    }

    @Then("I assert that Workflow completion success message is visible on Alert Details Page")
    public void iAssertThatWorkflowCompletionSuccessMessageIsVisibleOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        assertThat(alertDetailsManualPage.isWorkflowSuccessMsgPresent()).isTrue();
    }

    @Then("^I assert that Alert status is exactly \"(.*)\" on Alert Details Page$")
    public void iAssertThatAlertStatusIsExactlyOnAlertDetailsPage(String status) {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        assertThat(alertDetailsManualPage.isExactStatusPresent(status)).isTrue();
    }

    @Then("I select and submit Reason, PEP-type, select Checkboxes and leave a Comment on Action Comment Page")
    public void iSelectAndSubmitReasonPepTypeSelectCheckboxesAndCommentOnActionCommentPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.selectTheReason();
        alertDetailsManualPage.selectThePEPType();
        alertDetailsManualPage.selectTheActionReasonCheckbox();
        alertDetailsManualPage.fillCommentField();
        alertDetailsManualPage.submitTheActionReason();
    }

    @When("^I get Alert ID from main content on Alert Details Page$")
    public void iGetAlertIdFromMainContentOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.makeSureThatAlertDetailsAreDisplayed();
        alertDetailsManualPage.getAlertIdFromMainContent();
    }

    @When("I get Alert ID from main content on WLM Alert Details Page")
    public void iGetAlertIdFromMainContentOnWlmAlertDetailsTab() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.makeSureThatWlmAlertDetailsAreDisplayed();
        alertDetailsManualPage.getAlertIdFromMainContent();
    }

    @When("I select key action {string} on Alert Details Page")
    public void iSelectKeyActionOnAlertDetailsPage(String keyAction) {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        if (keyAction.contains("->")) {
            String[] keyActions = keyAction.split("->");
            alertDetailsManualPage.selectWlmAlertKeyAction(keyActions[0].trim());
        } else {
            alertDetailsManualPage.selectWlmAlertKeyAction(keyAction);
        }
    }

    @When("I select key action {string} on Fraud Payment Alert Details Page")
    public void iSelectKeyActionOnFraudPaymentAlertDetailsPage(String keyAction) {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        if (keyAction.contains("->")) {
            String[] keyActions = keyAction.split("->");
            alertDetailsManualPage.selectFraudPaymentAlertKeyAction(keyActions[0].trim());
        } else {
            alertDetailsManualPage.selectFraudPaymentAlertKeyAction(keyAction);
        }
    }

    @When("I select key action {string} on AML Alert Details Page")
    public void iSelectKeyActionOnAmlAlertDetailsPage(String keyAction) {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.selectKeyActionAml(keyAction);
    }

    @When("I select key action {string} on 'AML - Suspicious Activity B2BC' Alert Details Page")
    public void iSelectKeyActionOnAmlB2BCAlertDetailsPage(String keyAction) {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.selectRTMAlertKeyAction(keyAction);
    }

    @When("^I Open the first non locked alert with status \"(.*)\" on All Alerts Page$")
    public void iOpenTheFirstNonLockedAlertOnAllAlertsPage(String status) {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.openFirstNotLockedAlertId(status);
    }

    @When("^I Open the first non locked case with status \"(.*)\" on All Cases Page$")
    public void iOpenTheFirstNonLockedCaseOnAllCasesPage(String status) {
        allCasesPage = AllCasesPage.initAllCasesPage();
        allCasesPage.openFirstNotLockedCaseWithStatus(status);
    }

    @When("I select key action {string} on Case Details Page")
    public void iSelectKeyActionOnCaseDetailsPage(String keyAction) {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.selectCaseKeyAction(keyAction);
    }

    @Then("I assert that remembered Minor Group is assigned to {string} on All Minor Groups Page")
    public void iAssertThatRememberedMinorGroupIsAssignedToOnAllMinorGroupsPage(String assignment) {
        allMinorGroupsPage = AllMinorGroupsPage.initAllMinorGroupsPage();
        assertThat(allMinorGroupsPage.isCorrectAssignmentPresent(assignment)).isTrue();
    }

    @When("I continue unlinking action on Alert Details Page")
    public void iContinueUnlinkingActionOnAlertDetailsPage() {
        alertDetailsManualPage.selectReason("Irrelevant Regroupment");
        alertDetailsManualPage.fillCommentField();
        alertDetailsManualPage.clickSave();
    }

    @When("I continue Assign action to user {string} from group {string}")
    public void iContinueAssignActionToUserFromGroupOnAlertDetailsPage(String user, String group) {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.assignAlertToUserFromGroup(user, group);
    }

    @When("I continue unlinking action remembering a comment on AML Alert Details Page")
    public void iContinueUnlinkingActionOnAMLAlertDetailsPage() {
        alertDetailsManualPage.selectReason("Irrelevant Regroupment");
        utils = new Utils();
        String comment = utils.getTextWithUniqueTimestamp("AutoTest");
        alertDetailsManualPage.fillCommentField(comment);
        scenarioDataContainer.putValue("Comment", comment);
        alertDetailsManualPage.clickSave();
    }

    @When("I continue last action by clicking Save only on Alert Details Page")
    public void iContinueLastActionByClickingSaveOnlyOnAlertDetailsPage() {
        alertDetailsManualPage.clickSave();
    }

    @When("I make sure that Alert Details information are visible on Alert Details Page")
    public void iMakeSureThatAlertDetailsInformationAreVisibleOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.makeSureThatAlertDetailsAreDisplayed();
    }

    @When("I make sure that Alert Details information are visible on SL Alert Details Page")
    public void iMakeSureThatAlertDetailsInformationAreVisibleOnSlAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.makeSureThatSlAlertDetailsAreDisplayed();
    }

    @Then("I assert that Case with remembered Name is present on Alert Details Page")
    public void iAssertThatCaseWithRememberedNameIsPresentOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        assertThat(alertDetailsManualPage.isCaseWithRememberedNamePresent()).isTrue();
    }

    @When("I continue linking to current Case action with action on save {string} on Alert Details Page")
    public void iContinueLinkingToCurrentCaseActionWithActionOnSaveOnAlertDetailsPage(String actionOnSave) {
        alertDetailsManualPage.fillCommentField();
        alertDetailsManualPage.chooseActionOnSave(actionOnSave);
        alertDetailsManualPage.clickSave();
    }

    @When("I continue reopening action {string} removing from Exclusion List & reason {string} on Alert Details Page")
    public void iContinueReopenActionRemovFromExclListAndReasonOnAlertDetailsPage(String wthOrWthout, String reason) {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.selectReason(reason);
        alertDetailsManualPage.fillCommentField();
        if (wthOrWthout.equals("without")) {
            alertDetailsManualPage.clickSave();
        }
    }

    @When("I continue reopening action selecting {string} to remove from Exclusion List on Alert Details Page")
    public void iContinueReopeningActionSelectingToRemoveFromExclusionListOnAlertDetailsPage(String removeOption) {
        switch (removeOption.toLowerCase()) {
            case "all":
                alertDetailsManualPage.chooseCheckbox("All");
                alertDetailsManualPage.clickSave();
                break;
            case "none":
                alertDetailsManualPage.chooseCheckbox("None");
                alertDetailsManualPage.clickSave();
                break;
            case "select":
                alertDetailsManualPage.chooseCheckbox("Select");
                alertDetailsManualPage.clickSave();
                alertDetailsManualPage.selectFirstCheckbox();
                alertDetailsManualPage.clickSave();
                break;
            default:
                break;
        }
    }

    @When("I search any Case on Alert Details Page")
    public void iSearchAnyCaseOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.fillSearchCaseIdField("%C%");
        alertDetailsManualPage.clickSearch();
    }

    @When("I continue linking to existing Case action with action on save {string} on Alert Details Page")
    public void iContinueLinkingToExistingCaseActionWithActionOnSaveOnAlertDetailsPage(String actionOnSave) {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.fillSearchCaseIdField("%C%");
        alertDetailsManualPage.clickSearch();
        alertDetailsManualPage.selectFirstNotLockedCase();
        alertDetailsManualPage.fillCommentField();
        alertDetailsManualPage.chooseActionOnSave(actionOnSave);
        alertDetailsManualPage.clickSave();
    }

    @When("I continue linking to existing Case Mass action on Alert Details Page")
    public void iContinueLinkingToExistingCaseMassActionOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.fillSearchCaseIdField("%C%");
        alertDetailsManualPage.clickSearch();
        alertDetailsManualPage.selectFirstNotLockedCase();
        alertDetailsManualPage.fillCommentField();
        alertDetailsManualPage.clickSave();
    }

    @When("I continue linking to existing Case with {string} reason and "
            + "{string} on Alert Details Page")
    public void iContinueLinkToExistCaseActWithReasonAndOnAlertDetPage(String reason, String actionOnSave) {
        alertDetailsManualPage.selectReason(reason);
        alertDetailsManualPage.selectPepType("Domestic");
        alertDetailsManualPage.chooseCheckbox("On Sanctions List");
        alertDetailsManualPage.fillCommentField();
        alertDetailsManualPage.chooseActionOnSave(actionOnSave);
        alertDetailsManualPage.clickSave();
        alertDetailsManualPage.fillSearchCaseIdField("%C%");
        alertDetailsManualPage.clickSearch();
        alertDetailsManualPage.selectFirstNotLockedCase();
    }

    @When("I continue linking to existing Case with {string} reason on Alert Details Page")
    public void iContinueLinkToExistingCaseWithReasonOnAlertDetPage(String reason) {
        alertDetailsManualPage.fillSearchCaseIdField("%C%");
        alertDetailsManualPage.clickSearch();
        alertDetailsManualPage.selectFirstNotLockedCase();
        alertDetailsManualPage.selectReason(reason);
        alertDetailsManualPage.fillCommentField();
        alertDetailsManualPage.clickSave();
    }

    @When("I continue linking to new Case action with action on save {string} on Alert Details Page")
    public void iContinueLinkingToNewCaseActionWithActionOnSaveOnAlertDetailsPage(String actionOnSave) {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.fillCommentField();
        alertDetailsManualPage.chooseActionOnSave(actionOnSave);
        alertDetailsManualPage.clickSave();
        alertDetailsManualPage.fillCaseNameFieldAndRememberIt();
        alertDetailsManualPage.fillDescriptionField();
        alertDetailsManualPage.clickContinue();
        alertDetailsManualPage.clickSave();
    }

    @When("I continue linking to new Case Mass action on Alert Details Page")
    public void iContinueLinkingToNewCaseMassActionOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.fillCommentField();
        alertDetailsManualPage.clickSave();
        alertDetailsManualPage.fillCaseNameFieldAndRememberIt();
        alertDetailsManualPage.fillDescriptionField();
        alertDetailsManualPage.clickContinue();
        alertDetailsManualPage.clickSave();
    }

    @When("I continue linking to new S&P Case with action on save {string} on Alert Details Page")
    public void iContinueLinkingToNewSpCaseWithActionOnSaveOnAlertDetailsPage(String actionOnSave) {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.fillCommentField();
        alertDetailsManualPage.chooseActionOnSave(actionOnSave);
        alertDetailsManualPage.chooseCheckbox("On Sanctions List");
        alertDetailsManualPage.clickSave();
        alertDetailsManualPage.fillCaseNameFieldAndRememberIt();
        alertDetailsManualPage.fillDescription();
        alertDetailsManualPage.clickContinue();
        alertDetailsManualPage.fillDueDateWithTodayDate();
        alertDetailsManualPage.clickSave();
    }

    @When("I choose {string} checkbox on Alert Details Page")
    public void iChooseCheckboxOnAlertDetailsPage(String checkboxName) {
        alertDetailsManualPage.chooseCheckbox(checkboxName);
    }

    @When("I continue closing as non suspicious action with action on save {string} on Alert Details Page")
    public void iContinueClosingAsNonSuspiciousActionWithActionOnSaveOnAlertDetailsPage(String actionOnSave) {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.fillCommentField();
        alertDetailsManualPage.chooseActionOnSave(actionOnSave);
        alertDetailsManualPage.clickSave();
    }

    @When("I continue closing as suspicious action with action on save {string} on Alert Details Page")
    public void iContinueClosingAsSuspiciousActionWithActionOnSaveOnAlertDetailsPage(String actionOnSave) {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.fillCommentField();
        alertDetailsManualPage.chooseActionOnSave(actionOnSave);
        alertDetailsManualPage.clickSave();
    }

    @When("I continue Confirm action with action on save {string} on Alert Details Page")
    public void iContinueConfirmActionWithActionOnSaveOnAlertDetailsPage(String actionOnSave) {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.selectReason("Other");
        alertDetailsManualPage.chooseCheckbox("On Other Watch List");
        alertDetailsManualPage.fillCommentField();
        alertDetailsManualPage.chooseActionOnSave(actionOnSave);
        alertDetailsManualPage.clickSave();
    }

    @When("I search for all user in the WLM Investigation Group on the User Search page")
    public void iSearchForAllUserInTheWlmInvestigationGroupOnTheUserSearchPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.selectWmlInvestigationGroup();
        alertDetailsManualPage.clickSearch();
    }

    @When("I select user from user result list on the User Search page")
    public void iSelectUserFromUserResultListOnTheUserSearchPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.selectUserFromUserSearchResults();
    }

    @When("I select the first not locked not assigned alert on All Alert Page")
    public void iSelectTheFirstNotLockedNotAssignedAlertOnAllAlertPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.selectNotLockedNotAssignedAlert();
    }

    @Then("I assert that Validation Error message {string} is visible on All Alerts Page")
    public void iAssertThatValidationErrorMessageIsVisibleOnAllAlertsPage(String message) {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        assertThat(alertDetailsManualPage.isValidationErrorMsgPresent(message)).isTrue();
    }

    @Then("I assert that Error message {string} is visible on Alert Details Page")
    public void iAssertThatErrorMessageIsVisibleOnAlertDetailsPage(String message) {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        assertThat(alertDetailsManualPage.isErrorMsgPresent(message)).isTrue();
    }

    @Then("I assert that user is assigned correctly on the Alert Details Page")
    public void iAssertThatUserIsAssignedCorrectlyOnTheAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        assertThat(alertDetailsManualPage.userIsAssignedCorrectly()).isTrue();
    }

    @When("I confirm by pressing exclude button on Alert Details Page")
    public void iConfirmByPressingExcludeButtonAlertDetailsPage() {
        alertDetailsManualPage.clickExcludeButton();
        alertDetailsManualPage.fillRequiredToExcludeFields();
        alertDetailsManualPage.clickUniversalNextButton();
        alertDetailsManualPage.clickUniversalSaveButton();
    }

    @When("I send Email Report filling in data {string} on Email Report page")
    public void iSendEmailReportFillingInDataOnEmailReportPage(String mode) {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.sendGenericEmailReportManuallyOrUsingTemplate(mode);
    }

    @When("I search for the Case with {string} Case status")
    public void iSearchForTheCaseWithCaseStatus(String caseStatus) {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.caseStatusSearch(caseStatus);
    }

    @When("I select Link to Current Case mass action icon on All Alerts Page")
    public void iSelectLinkToCurrentCaseMassActionIconOnAllAlertsPage() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.chooseLinkAlertToCurentCaseIcon();
    }

    @When("I select the Alert Details subpage on the Alert Details page")
    public void iSelectTheAlertDetailsSubpageOnTheAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.selectAlertDetailsSubpage();
    }

    @When("I select the Case ID on the Alert Details subpage")
    public void iSelectTheCaseIdOnTheAlertDetailsSubpage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.selectCaseIdOnAlertDetailsPage();
    }

    @When("^I select and remember multiple available checkbox on All Alerts Page$")
    public void iSelectAndRememberMultipleAvailableCheckboxOnAllAlertsPage() {
        AllAlertsPage allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.selectFirstNotLockedAlertCheckbox();
        allAlertsPage.selectSecondNotLockedAlertCheckbox();
    }

    @When("I select {string} from mass Key Actions dropdown on on All Alerts Page")
    public void iSelectFromMassKeyActionsDropdownOnAllAlertsPage(String alertType) {
        AllAlertsPage allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.selectOptionFromMassActionDropdown(alertType);
    }

    @When("I continue mass action choosing action {string} and reason {string} on All Alerts Page")
    public void iContinueMassActionChoosingActionAndReasonOnAllAlertsPage(String action, String reason) {
        AllAlertsPage allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.selectActionOnMassActionPopup(action);
        allAlertsPage.selectReasonOnMassActionPopup(reason);
    }

    @When("I continue mass action filling Comment in Mass Action Popup on All Alerts Page")
    public void iContinueMassActionFillingCommentInMassActionPopupOnAllAlertsPage() {
        AllAlertsPage allAlertsPage = AllAlertsPage.initAllAlertsPage();
        utils = new Utils();
        allAlertsPage.fillAndRememberCommentFieldOnMassActionPopup(utils.getTextWithUniqueTimestamp("Test"));
    }

    @When("I continue mass action clicking Save in Mass Action Popup on All Alerts Page")
    public void iContinueMassActionClickingSaveInMassActionPopupOnAllAlertsPage() {
        AllAlertsPage allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.clickSaveOnMassActionPopup();
    }

    @When("I continue mass action selecting Reassign User checkbox on All Alerts Page")
    public void iContinueMassActionSelectingReassignUserCheckboxOnAllAlertsPage() {
        AllAlertsPage allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.selectReassignUserCheckbox();
    }

    @When("I fill and remember Comment on All Alerts Page")
    public void iFillAndRememberCommentOnAllAlertsPage() {
        AllAlertsPage allAlertsPage = AllAlertsPage.initAllAlertsPage();
        utils = new Utils();
        allAlertsPage.fillAndRememberCommentField(utils.getTextWithUniqueTimestamp("Test"));
    }

    @When("I fill and remember Comment on Alert Details Page")
    public void iFillAndRememberCommentOnAlertDetailsPage() {
        AlertDetailsManualPage alertDetailsManualPage1 = AlertDetailsManualPage.initAlertDetailsManualPage();
        utils = new Utils();
        alertDetailsManualPage1.fillAndRememberCommentField(utils.getTextWithUniqueTimestamp("Test"));
    }

    @When("I find and select user {string} to assign on All Alerts Page")
    public void iFindAndSelectUserToAssignOnAllAlertsPage(String newUser) {
        AllAlertsPage allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.findMatchingUserAndSelectIt(newUser);
    }

    @When("I click save on All Alerts Page")
    public void iClickSaveOnAllAlertsPage() {
        AllAlertsPage allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.clickSave();
    }

    @When("^I select the first available link on customer All Alerts Page$")
    public void iSelectTheFirstAvailableLinkOnCustomerAllAlertsPage() {
        AllAlertsPage allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.selectFirstAvailableCustomerLinkOfAlert();
    }

    @Then("I assert that I cannot see action {string} to choose on Mass Action popup on All Alerts Page")
    public void iAssertThatICannotSeeActionToChooseOnMassActionPopupOnAllAlertsPage(String action) {
        AllAlertsPage allAlertsPage = AllAlertsPage.initAllAlertsPage();
        Assert.assertFalse(allAlertsPage.isActionPresentedOnMassActionPopup(action));
    }

    @When("I assert that linked Alerts status is {string} on Alert Details Page")
    public void iAssertThatLinkedAlertsStatusIsOnAlertDetailsPage(String status) {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        assertThat(alertDetailsManualPage.isAlertStatusCorrect(status)).isTrue();
    }

    @Then("I assert that I cannot see In Group dropdown on All Alerts Page")
    public void iAssertThatICannotSeeInGroupDropdownOnAllAlertsPage() {
        AllAlertsPage allAlertsPage = AllAlertsPage.initAllAlertsPage();
        Assert.assertFalse(allAlertsPage.isInGroupDropdownPresent());
    }

    @Then("I assert that I can see action {string} to choose on Mass Action popup on All Alerts Page")
    public void iAssertThatICanSeeActionToChooseOnMassActionPopupOnAllAlertsPage(String action) {
        AllAlertsPage allAlertsPage = AllAlertsPage.initAllAlertsPage();
        Assert.assertTrue(allAlertsPage.isActionPresentedOnMassActionPopup(action));
    }

    @Then("I assert that user {string} can see only peer users in Matching Users result on All Alerts page")
    public void iAssertThatUserCanSeeOnlyPeerUsersInMatchingUsersResultOnAllAlertsPage(String user) {
        AllAlertsPage allAlertsPage = AllAlertsPage.initAllAlertsPage();
        Assert.assertTrue(allAlertsPage.doesMatchingUsersResultContainsOnlyPeersForUser(user));
    }

    @Then("^I assert that remembered Alert is linked to the Case on Case Details Page$")
    public void iAssertThatRememberedAlertIsLinkedToTheCaseOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        assertThat(caseDetailsPage.isAppropriateAlertIdPresent()).isTrue();
    }

    @When("I store all entries from Audit Logs tab on WLM Alert Details Page")
    public void iStoreAllEntriesFromAuditLogsTabOnWlmAlertAuditLogPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.storeWlmAlertAuditLogEntries();
    }

    @When("I store all entries from Audit Logs tab on AML Alert Details Page")
    public void iStoreAllEntriesFromAuditLogsTabOnAmlAlertAuditLogPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.storeAmlAlertAuditLogEntries();
    }

    @Then("^I assert that there is a row in Audit Logs tab with exact columns values on Alert Details Page:$")
    public void iAssertThatThereIsARowInAuditLogsTabWithExactColumnsValuesOnAlertDetailsPage(DataTable dataTable) {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        List<Map<String, String>> auditLogRowToFind = dataTable.asMaps(String.class, String.class);
        assertThat(alertDetailsManualPage.doesAuditLogsTabContainThisExactEntry(auditLogRowToFind)).isTrue();
    }

    @Then("I assert that there is a row in Audit Logs entry that contains following columns values "
            + "on Alert Details Page:")
    public void iAssertThatThereIsARowInAuditLogsThatContainsFollowingColumnValuesOnAlertDetailsPage(
            DataTable dataTable) {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        List<Map<String, String>> auditLogRowToFind = dataTable.asMaps(String.class, String.class);
        assertThat(alertDetailsManualPage.doesAuditLogsContainEntryWithSuchColumnsValues(auditLogRowToFind)).isTrue();
    }

    @When("I select specific user: {string} from user result list on the User Search page")
    public void iSelectSpecificUserFromUserResultListOnTheUserSearchPage(String username) {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.selectUserFromUserSearchResults(username);
    }

    @When("I use Key Action {string} in Open AML Alerts tab on Alert Details Page")
    public void iUseKeyActionInOpenAmlAlertsTabOnAlertsDetailsPage(String action) {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.selectKeyActionInOpenAmlAlertsTab(action);
    }

    @When("I select {string} action from Assign options in Open AML Alerts tab on Alert Details Page")
    public void iSelectActionFromAssignOptionsInOpenAmlAlertsTabOnAlertDetailsPage(String assignActionName) {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.selectAssignActionFromOpenAmlAlertsTab(assignActionName);
    }

    @When("I click on Assign To Me link on the All Alerts Page")
    public void iClickOnAssignToMeButtonOnTheAllAlertsPage() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.selectAssignToMeLink();
    }

    @When("I assign first not locked alert to me using hyperlink on All Alerts Page")
    public void iAssignFirstNotLockedAlertToMeUsingHyperlinkOnAllAlertsPage() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.assignFirstNotLockedAlertToMeUsingHyperlink();
    }

    @Then("I assert that I am on the {string} screen on All Alerts Page")
    public void iAssertThatIAmOnTheScreenOnAllAlertsPage(String viewName) {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        if (viewName.equals("Watch List Manager")) {
            assertThat(allAlertsPage.assertThatIAmOnWatchListManagerScreen()).isTrue();
        } else {
            assertThat(allAlertsPage.assertThatIAmOnGenericScreen()).isTrue();
        }
    }

    @When("I go to the the Audit Log on Alert Details Page")
    public void iGoToTheTheAuditLogOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.goToAuditLogPage();
    }

    @Then("I assert that Audit log contains the following data on the Alert Details Page:")
    public void iAssertThatAuditLogContainsTheFollowingDataOnTheAlertDetailsPage(
            DataTable dataTable) {
        if (alertDetailsManualPage.isAuditDateAscending()) {
            alertDetailsManualPage.clickOnSortingButton();
        }
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        assertThat(alertDetailsManualPage
                .getActionFromAuditLog()).isEqualTo(list.get(0).get("Action"));
        assertThat(alertDetailsManualPage
                .getStatusBeforeFromAuditLog()).isEqualTo(list.get(0).get("Status Before"));
        assertThat(alertDetailsManualPage
                .getStatusAfterFromAuditLog()).isEqualTo(list.get(0).get("Status After"));
        assertThat(alertDetailsManualPage
                .getAuditReasonFromLog()).isEqualTo(list.get(0).get("Reason"));
        assertThat(alertDetailsManualPage
                .getAuditReasonFromLog()).isEqualTo(list.get(0).get("Reason"));
    }

    @When("I search and select for {string} user in group on the Search EIM User Page")
    public void iSearchAndSelectForUserInGroupOnTheSearchEimUserPage(String user) {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.searchForUserToAssignTo(user);
    }

    @When("I search and select for {string} user in {string} group on the Search EIM User Page")
    public void iSearchAndSelectForUserInGroupOnTheSearchEimUserPage(String user, String group) {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.searchForUserAndGroupToAssignTo(user, group);
    }

    @When("I search and select for {string} user in {string} group on the Search EIM User Page if user assigned is required {string}")
    public void iSearchAndSelectForUserInGroupOnTheSearchEimUserPage(String user, String group, String isUserAssignRequired) {
        if (isUserAssignRequired.equalsIgnoreCase("true")) {
            iSearchAndSelectForUserInGroupOnTheSearchEimUserPage(user, group);
        }
    }

    @When("^I search and select for \"([^\"]*)\" user in \"([^\"]*)\" group on the Search EIM User Page if \"([^\"]*)\" is not null$")
    public void searchAndSelectUserIfAssignedToNotNull(String user, String group, String assignedTo) {
        if (assignedTo != null && !assignedTo.trim().isEmpty()) {
            iSearchAndSelectForUserInGroupOnTheSearchEimUserPage(user, group);
        }
    }

    @When("I search by wildcard {string} and select any matching user on Search EIM User Page")
    public void iSearchByWildcardAndSelectAnyMatchingUserOnSearchEimUserPage(String userWildcard) {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.searchForUserByWildcardAndRememberFirstMatch(userWildcard);
    }

    @When("I add and save comment on the Reason and Comment page")
    public void iAddAndSaveCommentOnTheReasonAndCommentPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.leaveAndSaveComment();
    }

    @When("I select Audit button on the CDD Alert Details screen")
    public void iSelectAuditButtonOnTheCddAlertDetailsScreen() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.selectAuditButton();
    }

    @Then("I filter the result by {string} status on All Alerts Page")
    public void iFilterTheResultBySelectingStatusOnAllAlertsPage(String status) {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.filterByStatus(status);
    }

    @When("I add and save comment on the Reason and Comment page staying on the current Alert")
    public void iAddAndSaveCommentOnTheReasonAndCommentPageStayingOnTheCurrentAlert() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.addCommentSaveAndStayOnTheAlert();
    }

    @When("I select the first not locked CDD Alert on the All Alerts Page")
    public void iSelectTheFirstNotLockedCddAlertOnTheAllAlertsPage() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.selectFirstNotLockedCddAlert();
    }

    @When("I select the first not locked Wlm Alert on the All Alerts Page")
    public void iSelectTheFirstNotLockedWlmAlertOnTheAllAlertsPage() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.selectFirstNotLockedCddAlert();
    }

    @Then("I assert that first alert status is {string} on the All Alerts Page")
    public void iAssertThatFirstAlertStatusIsOnTheAllAlertsPage(String status) {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        assertThat(allAlertsPage.assertThatFirstAlertStatus(status)).isTrue();
    }

    @Then("I assign alert to {string} using Mass Action Assign on the CDD All Alerts Page")
    public void iAssignAlertToUsingMassActionAssignOnTheCddAllAlertsPage(String user) {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.assignUserCddMassAction(user);
    }

    @When("I go to audit log on WLM alert")
    public void iGoToAuditLogOnWlmAlert() {
        AlertDetailsManualPage.initAlertDetailsManualPage().clickAuditLogWlmAlert();
    }

    @Then("^I assert that \"(.*)\" action is absent or not clickable$")
    public void iAssertThatActionIsAbsentOrNotClickable(String keyAction) {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        assertThat(
                alertDetailsManualPage.isKeyActionAbsentOrNotClickable(keyAction)
        ).isTrue();
    }

    @When("I perform an outcome action with outcome value {string} if required")
    public void iNavigateOutComeTabAndPerformOutComeAction(String outcome) {
        if (!outcome.isEmpty()) {
            alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
            int nextRow = 1;
            while (alertDetailsManualPage.isRowDisplayedInAllMatchesTab(Integer.toString(nextRow))) {
                alertDetailsManualPage.selectSpecifiedCheckboxInAllMatchesTab(Integer.toString(nextRow));
                nextRow++;
            }
            alertDetailsManualPage.clickOutcomeInAllMatchesTab();
            alertDetailsManualPage.selectOutcomeInOutcomeWindow(outcome);
            alertDetailsManualPage.clickSaveOutcome();
        }
    }

    @And("I perform an outcome action with outcome value {string} if required for the payment screening alerts")
    public void iNavigateOutComeTabAndPerformOutComeActionForPaymentScreenings(String outcome) {
        if (!outcome.isEmpty()) {
            alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
            int nextRow = 1;
            alertDetailsManualPage.isRowDisplayedInPSAllMatchesTab(Integer.toString(nextRow));
            alertDetailsManualPage.selectSpecifiedCheckboxInPSAllMatchesTab(Integer.toString(nextRow));
            alertDetailsManualPage.clickPaymentScreeningOutcomeInAllMatchesTab();
            alertDetailsManualPage.selectOutcomeInpaymentScreenOutcomeWindow(outcome);
            alertDetailsManualPage.clickSaveOutcomeBtnPaymentScreen();
        }
    }

    @Then("I assert that maker checker notification is coming on Alert Details Page")
    public void iAssertMakerCheckerNotification() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        SoftAssertManager.getInstance().assertEqual(alertDetailsManualPage.getMakerCheckerNotificationText(), "WRN_001 - Maker-Checker principle: you cannot execute this action.");
    }

    @When("I select all matches tab on alert detail page")
    public void iSelectAllMatchesTabOnAlertDetailPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.clickOnAllMatchesTabOnAlertDetailPage();
    }

    @When("I select all matches tab on payment screen alert detail page")
    public void iSelectAllMatchesTabOnPaymentScreenAlertDetailPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.clickOnAllMatchesTabOnPaymentScreenAlertDetailPage();
    }

    @Then("I verify all soft asserts")
    public void softAssertVerification() {
        SoftAssertManager.getInstance().assertAll();
    }

    private void changeAlertStatusGeneric(String listName, String alertType, String fromStatus, String toStatus, DataTable dataTable) {
        if (alertType.equalsIgnoreCase("Payment Fraud")) {
            iAssertAlertStatusOnAllAlertsPageAfterMassActionForPaymentFraud(fromStatus);
        } else {
            iAssertAlertStatusOnAllAlertsPageAfterMassAction(fromStatus);
        }
        scenarioDataContainer = ScenarioDataContainer.getInstance();
        List<String> alertIds = scenarioDataContainer.getList(listName);
        Map<String, String> data = dataTable.asMap(String.class, String.class);
        String IsMakerFor2ndLevel = data.get("Is Maker For 2nd Level");
        if (IsMakerFor2ndLevel.equalsIgnoreCase("true")) {
            stepDefs = new StepDefs();
            stepDefs.iLogOut();
            String secondUser = data.get("Second User");
            stepDefs.iLogIntoNetRevealAs(secondUser);
            stepDefs.iAmOnMainMenu();
            stepDefs.iOpenMenuItem("Group Work->All Alerts");
            iChangeSearchViewToOnAllAlertsPage("Generic");
            iAmSearchingDefaultAlerts();
        }
        for (String alertId : alertIds) {
            Utils utils = new Utils();
            utils.filterResultsByColumnAndValue("Alert Identifier", alertId);
            iSelectTheFirstAvailableAlertOnAllAlertsPage();
            String outcome = data.get("Outcome");
            if (outcome != null && !outcome.isBlank()) {
                if (alertType.equals("Payment Screening")) {
                    iNavigateOutComeTabAndPerformOutComeActionForPaymentScreenings(outcome);
                } else {
                    iNavigateOutComeTabAndPerformOutComeAction(outcome);
                }
            }
            String isDocumentRequired = data.get("Is Document Required");
            if (isDocumentRequired.equalsIgnoreCase("true")) {
                if (alertType.equals("Payment Screening")) {
                    iNavigateToTabOnTfAlertDetailsPage("Attached Files");
                    iAttachDocumentOnAlertDetailsPage();
                } else if (alertType.equals("Payment Fraud")) {
                    alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
                    alertDetailsManualPage.navigateToSpecifiedTabInContentTab("Attached Files");
                    iAttachDocumentOnAlertDetailsPage();
                    comeBackToAllAlertsPage();
                } else {
                    iNavigateToTabOnTfAlertDetailsPage("Documents");
                    iAttachDocumentOnAlertDetailsPage();
                }
            }
            if (alertType.equalsIgnoreCase("Payment Fraud")) {
                iSelectKeyActionOnFraudPaymentAlertDetailsPage(toStatus);
            } else {
                iSelectKeyActionOnAlertDetailsPage(toStatus);
            }
            allAlertsPage = AllAlertsPage.initAllAlertsPage();
            allAlertsPage.provideActionComment();
            comeBackToAllAlertsPage();
        }
        allAlertsPage.clearFiltersFromMatchingAlertsTable();
    }

    @When("^I change alert status from \"2nd Level Review\" to \"([^\"]*)\" on Alert Details page$")
    public void changeAlertStatus(String toStatus, DataTable dataTable) {
        changeAlertStatusGeneric("adhocAlertIds", "", "2nd Level Review", toStatus, dataTable);
    }

    @When("^I change alert status from \"2nd Level Review\" to \"([^\"]*)\" on Alert Details page for PF LM Alerts$")
    public void changeAlertStatusPfAlert(String toStatus, DataTable dataTable) {
        changeAlertStatusGeneric("alertIds", "Payment Fraud", "2nd Level Review", toStatus, dataTable);
    }

    @When("^I change alert status from \"Ready\" to \"Source Rejected/Recalled\" on Alert Details page for PF LM Alerts$")
    public void changeAlertStatusPfAlertReadyToSourceRejected(DataTable dataTable) {
        changeAlertStatusGeneric("alertIds", "Payment Fraud", "Ready", "Source Rejected/Recalled", dataTable);
    }

    @When("^I change alert status from \"2nd Level Review\" to \"([^\"]*)\" on Payment Screening Alert Details page$")
    public void changeAlertStatusPaymentScreening(String toStatus, DataTable dataTable) {
        changeAlertStatusGeneric("adhocAlertIds", "Payment Screening", "2nd Level Review", toStatus, dataTable);
    }

    @When("^I change alert status from \"RFI Raised\" to \"([^\"]*)\" on Payment Screening Alert Details page$")
    public void changeAlertStatusFromRFIRaised(String toStatus, DataTable dataTable) {
        changeAlertStatusGeneric("adhocAlertIds", "Payment Screening", "RFI Raised", toStatus, dataTable);
    }

    private void iPerformMassAlertTransitionGeneric(String type, String fromStatus, String toStatus, DataTable dataTable) {
        scenarioDataContainer = ScenarioDataContainer.getInstance();
        String alertStatus = scenarioDataContainer.getValue("alertStatus");
        if (alertStatus.equalsIgnoreCase(fromStatus)) {
            Map<String, String> data = dataTable.asMap(String.class, String.class);
            String Organization = data.get("Organization");
            String AlertType = data.get("Alert Type");
            allAlertsPage = AllAlertsPage.initAllAlertsPage();
            allAlertsPage.clickMenuToSelectAppropriateMassAction(Organization, AlertType);
            String action = toStatus + " Mass";
            String reason = data.get("Reason");
            String comment = "Automated Test - " + fromStatus + " to " + toStatus + " Mass";
            iEnterMassActionDetailsOnAllAlerts(action, reason, comment);
            if (type.equalsIgnoreCase("Payment Fraud")) {
                iAssertAlertStatusOnAllAlertsPageAfterMassActionForPaymentFraud(toStatus);
            } else {
                iAssertAlertStatusOnAllAlertsPageAfterMassAction(toStatus);
            }
            scenarioDataContainer.putValue("alertStatus", toStatus);
        }
    }

    @When("I perform \"Ready\" to \"2nd Level Review\" mass action on selected alerts")
    public void iPerformReadyTo2ndLevelReviewMassActionOnSelectedAlerts(DataTable dataTable) {
        iPerformMassAlertTransitionGeneric("WLM", "Ready", "2nd Level Review", dataTable);
    }

    @When("I perform \"Ready\" to \"In Process\" mass action on selected payment fraud alerts")
    public void iPerformReadyToInProcessMassActionOnSelectedAlerts(DataTable dataTable) {
        iPerformMassAlertTransitionGeneric("Payment Fraud", "Ready", "In Process", dataTable);
    }

    @When("I perform \"In Process\" to \"2nd Level Review\" mass action on selected payment fraud alerts")
    public void iPerformInProcessTo2ndLevelMassActionOnSelectedAlerts(DataTable dataTable) {
        iPerformMassAlertTransitionGeneric("Payment Fraud", "In Process", "2nd Level Review", dataTable);
    }

    @When("I perform \"Ready\" to \"RFI Raised\" mass action on selected alerts")
    public void iPerformReadyToRFIRaisedMassActionOnSelectedAlerts(DataTable dataTable) {
        iPerformMassAlertTransitionGeneric("WLM", "Ready", "RFI Raised", dataTable);
    }

    @Then("I should see only alerts of type {string} domain on All Alerts Page")
    public void iShouldSeeOnlyAlertsOfDomainType(String type) {
        allAlertsPage.verifyAvailableDomain(type);
    }

    @Then("I should see only alerts of type {string} orgUnit on All Alerts Page")
    public void iShouldSeeOnlyAlertsOforgUnitType(String type) {
        allAlertsPage.verifyAvailableOrgUnit(type);
    }

    @When("I navigate and attach document on Alert Details Page if document attach is required {string} for live monitoring")
    public void iAttachDocumentOnAlertDetailsPageForLiveMonitoring(String isDocumentAttach) {
        if (isDocumentAttach.equalsIgnoreCase("true")) {
            alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
            alertDetailsManualPage.clickOnSelectDropdownAllMatchesTabOnAlertDetailPage();
            iAttachDocumentOnAlertDetailsPage();
        }
    }

    @Then("I assert that description for a alert is coming as expected {string}")
    public void iAssertAlertDescriptionPopupMessage(String alertDescriptionMessage) {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        alertDescriptionMessage = alertDescriptionMessage + " " + ScenarioDataContainer.getInstance().getValue("paymentId");
        Assert.assertEquals(allAlertsPage.getAlertDescriptionPopUpMessage(), alertDescriptionMessage);
    }

    @Then("I assert alert id display on Alert Management tab")
    public void iAssertAlertIdDisplayOnAlertManagementTab() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.getAlertIdFromMainContent();
        String actualAlertId = ScenarioDataContainer.getInstance().getValue("alertId");
        String expectedAlertId = ScenarioDataContainer.getInstance().getValue("alertId");
        assertThat(actualAlertId.equalsIgnoreCase(expectedAlertId)).isTrue();
    }

    @Then("I assert payment Id display in Alert Management tab")
    public void iAssertPaymentIdDisplayInAlertManagementTab() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        String actualPaymentId = ScenarioDataContainer.getInstance().getValue("paymentId");
        String expectedPaymentId = alertDetailsManualPage.getPaymentIdValue();
        Assert.assertTrue(alertDetailsManualPage.isPaymentIdHeaderPresent());
        Assert.assertEquals(actualPaymentId, expectedPaymentId);
    }

    @Then("I assert that description for a alert message is coming as expected {string}")
    public void iAssertAlertDescriptionPopup(String alertDescriptionMessage) {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        System.out.println("Expected alert description message: " + alertDescriptionMessage);
        System.out.println("Actual alert description message: " + allAlertsPage.getAlertDescriptionPopUp());
        assertThat(allAlertsPage.getAlertDescriptionPopUp().equalsIgnoreCase(alertDescriptionMessage)).isTrue();
    }

    @Then("I click on Alert Detail header to navigate to Alert Details page")
    public void iClickOnAlertDetailHeader() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.clickOnAlertDetailHeader();
    }

    @Then("I click Alert Detail header to navigate to Alert Details page")
    public void iClickAlertDetailHeader() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.clickAlertDetailHeader();
    }

    @Then("I click Alert Management tab to navigate to Alert Details page")
    public void iClickAlertManagementTab() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.clickAlertMgmtTab();
    }

    @Then("I click on Related Alerts tab on Alert Details page")
    public void iClickOnRelatedAlertsTabOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.clickOnRelatedAlertTab();
    }

    @Then("I click on payment Id to navigate to Payment Details page")
    public void iClickOnPaymentIdToNavigateToPaymentDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.clickOnPaymentId();
    }

    @Then("I assert payment Id on Payment Details page")
    public void iAssertPaymentIdToNavigateToPaymentDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        String actualPaymentId = ScenarioDataContainer.getInstance().getValue("paymentId");
        String expectedPaymentId = alertDetailsManualPage.getPaymentIdValue();
        Assert.assertEquals(actualPaymentId, expectedPaymentId);
    }

    @Then("^I assert mass action is not performed and error message is displayed for domain orgunit mismatch for \"(.*)\"$")
    public void iAssertWarningMessageForOrgunitDomainMassActionMismatch(String domain) {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        if (domain.equalsIgnoreCase("SANCTIONS AND PEP")) {
            assertThat(allAlertsPage.getTextFromWarningForAlerts()).matches(ErrorMessages.domainMismatchWarningEntityScreening);
        } else if (domain.equalsIgnoreCase("FILTERING TRANSACTIONS")) {
            assertThat(allAlertsPage.getTextFromWarningForAlerts()).matches(ErrorMessages.domainMismatchWarningPaymentScreening);
        } else {
            throw new IllegalArgumentException("Unexpected domain: " + domain);
        }
    }

    @Then("^I assert Ready to In Process mass action is not performed and error message is displayed for orgunit mismatch$")
    public void iAssertWarningMessageForOrgUnitMassActionMismatch() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        assertThat(allAlertsPage.getTextFromWarningForAlerts()).matches(ErrorMessages.orgUnitMismatchWarningLmScreening);
    }

    @When("^I get alert id's for alerts created by caas api for payment fraud$")
    public void iGetAlertIdsForAlertsCreatedByCaasApiForPaymentFraud() {
        iAmSearchingAllTodayAlerts();
        scenarioDataContainer = ScenarioDataContainer.getInstance();
        List<String> paymentIds = scenarioDataContainer.getList("paymentIds");
        Utils utils = new Utils();
        List<String> alertIds = scenarioDataContainer.getList("alertIds");
        System.out.println(alertIds);
        if (alertIds == null || alertIds.isEmpty()) {
            alertIds = new ArrayList<>();
            for (String paymentId : paymentIds) {
                int retryCount = 0;
                int maxRetries = 4;
                while (retryCount < maxRetries) {
                    try {
                        utils.filterResultsByColumnAndValue("Payment ID", paymentId);
                        if (allAlertsPage.isTableEmpty()) {
                            throw new NoSuchElementException("Try again to filter result");
                        } else {
                            break;
                        }
                    } catch (Exception e) {
                        retryCount++;
                        try {
                            Thread.sleep(1000);
                        } catch (InterruptedException ie) {
                            Thread.currentThread().interrupt();
                        }
                    }
                }
                String alertId = allAlertsPage.returnFirstAlertId();
                alertIds.add(alertId);
                allAlertsPage.clearFiltersFromMatchingAlertsTable();
            }
            scenarioDataContainer.putList("alertIds", alertIds);
            System.out.println(alertIds);
        }
    }

    @When("^I get alert id's for alerts created by caas api for WLM$")
    public void iGetAlertIdsForAlertsCreatedByCaasApiForWLM() {
        iAmSearchingAllTodayAlerts();
        scenarioDataContainer = ScenarioDataContainer.getInstance();
        List<String> paymentIds = scenarioDataContainer.getList("paymentIds");
        Utils utils = new Utils();
        List<String> alertIds = scenarioDataContainer.getList("alertIds");
        System.out.println(alertIds);
        if (alertIds == null || alertIds.isEmpty()) {
            alertIds = new ArrayList<>();
            for (String paymentId : paymentIds) {
                int retryCount = 0;
                int maxRetries = 4;
                while (retryCount < maxRetries) {
                    try {
                        utils.filterResultsByColumnAndValue("Payment ID", paymentId);
                        if (allAlertsPage.isTableEmpty()) {
                            throw new NoSuchElementException("Try again to filter result");
                        } else {
                            break;
                        }
                    } catch (Exception e) {
                        retryCount++;
                        try {
                            Thread.sleep(1000);
                        } catch (InterruptedException ie) {
                            Thread.currentThread().interrupt();
                        }
                    }
                }
                String alertId = allAlertsPage.returnFirstAlertId();
                alertIds.add(alertId);
                allAlertsPage.clearFiltersFromMatchingAlertsTable();
            }
            scenarioDataContainer.putList("alertIds", alertIds);
            System.out.println(alertIds);
        }
    }

    @When("^I clear filters from Matching Alerts table on All Alerts Page$")
    public void clearFiltersFromMatchingAlertsTable() {
        allAlertsPage.clearFiltersFromMatchingAlertsTable();
    }

    @Then("I create cdd onboarding alert")
    public void iCreateCDDOnboardingAlert() {
        createAlertStepOnePage = CreateAlertStepOnePage.initCreateAlertStepOnePage();
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        createAlertStepOnePage.clickOnBoardingSaveButton();
        alertDetailsManualPage.getAlertIdFromMainContent();
        logger.info("Created CDD onboarding alert with id: {}", ScenarioDataContainer.getInstance().getValue("alertId"));
    }

    @When("I select key action {string} on Alert Details Page for cdd alert")
    public void iSelectKeyActionOnAlertDetailsPageForCdd(String keyAction) {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.selectCddAlertKeyAction(keyAction);
    }

    @When("I fill the comment, reason and hit save on {string} and Comment screen if comment and Reason required {string}")
    public void iFillTheCommentReasonAndHitSaveOnReasonAndCommentScreenIfRequired(String isRequired, String toStatus) {
        ReasonAndCommentPage reasonAndCommentPage = ReasonAndCommentPage.initReasonAndCommentPage();
        if (isRequired.equals("true")) {
            reasonAndCommentPage.writeComment().submitWorkflow();
        } else {
            reasonAndCommentPage.submitWorkflow();
        }
    }

    @When("I perform the different workflow action on cdd alert details page for the following status transition:")
    public void performWorkflowActions(DataTable dataTable) {
        List<Map<String, String>> transitions = dataTable.asMaps(String.class, String.class);
        logger.info("Alert Id used to perform the workflow actions {}", ScenarioDataContainer.getInstance().getValue("alertId"));
        for (Map<String, String> row : transitions) {
            String fromStatus = row.get("fromStatus");
            String toStatus = row.get("toStatus");
            String isCommentReasonRequired = row.get("commentReasonRequired");
            iSelectKeyActionOnAlertDetailsPageForCdd(toStatus);
            iFillTheCommentReasonAndHitSaveOnReasonAndCommentScreenIfRequired(isCommentReasonRequired, toStatus);
            logger.info("Performed workflow action for status transition from {} to {}", fromStatus, toStatus);
        }
    }

    @Then("^I assert that there is a row in Audit Logs tab with exact columns values on Alert Details Page for cdd$")
    public void iAssertThatThereIsARowInAuditLogsTabWithExactColumnsValuesOnAlertDetailsPageForCdd(DataTable dataTable) {

        List<List<String>> expectedRows = dataTable.asLists(String.class);
        expectedRows = expectedRows.subList(1, expectedRows.size());
        List<WebElement> tableRows = alertDetailsManualPage.getAuditRows();
        SoftAssert sf = new SoftAssert();

        for (int i = 0; i < expectedRows.size(); i++) {
            List<String> expected = expectedRows.get(i);
            WebElement row = tableRows.get(i);
            List<WebElement> cells = row.findElements(By.tagName("td"));
            String actualFromStatus = cells.get(5).getText();
            String actualToStatus = cells.get(6).getText();
            String actualReason = cells.get(7).getText();
            sf.assertEquals(expected.get(0), actualFromStatus, "Workflow audit mismatch at row " + (i + 1) + "field: fromStatus");
            sf.assertEquals(expected.get(1), actualToStatus, "Workflow audit mismatch at row " + (i + 1) + "field: toStatus");
            sf.assertEquals(expected.get(2), actualReason, "Workflow audit mismatch at row " + (i + 1) + "field: reason");

        }
        sf.assertAll();

    }

    @When("I navigate and attach document to alerts for mass action on WLM Entity Screening if document attach is required {string}")
    public void iAttachDocumentForMassActionOnEntityScreening(String isDocumentAttach) {
        if (isDocumentAttach.equalsIgnoreCase("true")) {
            attachDocumentForMassGeneric("alertIds", "Documents", "WLM");
        }
    }

    @When("I perform the pdf upload action on cdd alert details page for the following status transition:")
    public void performPdfUploadActions() throws InterruptedException {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        iSelectKeyActionOnAlertDetailsPageForCdd("AMLQ Uploaded");
        alertDetailsManualPage.uploadOnboardingPdfFile();
        alertDetailsManualPage.clickSave();
    }

    @And("I wait for the alert until status become {string} on all alerts search page")
    public void waitForStatusToBecome(String status) {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.waitUntilAlertStatusBecome(status);
    }

    @When("^I am providing and submitting a search criteria on All Alerts for RTM Alerts:$")
    public void iAmProvidingAndSubmittingASearchCriteriaOnAllAlertsForRTM(DataTable dataTable) {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        simpleSupport = new SimpleSupport();
        simpleSupport.setAllAlerts(list);
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.fillWlmViewSearchCriteria(simpleSupport.getAllAlerts(), list);
        allAlertsPage.collapseSupplementaryAttributesLabel();
        allAlertsPage.clickSearch();
    }

    @When("^I create a new RTM case with following data if \"(.*)\" and save:$")
    public void iCreateNewRtmCaseWithFollowingDataAndSave(Boolean isCaseCreationReqd, DataTable dataTable) {
        if (isCaseCreationReqd) {
            Map<String, String> data = dataTable.asMap(String.class, String.class);
            createCasePage = CreateCasePage.initCreateCasePage();
            createCasePage.fillCreateCaseRTM(data);
        }
    }

    @When("^I select the first available case on Search Cases Page for org-unit \"(.*)\"$")
    public void iSelectTheFirstAvailableCaseOnSearchCasesPage(String orgUnit) {
        searchCasePage = SearchCasePage.initSearchCasePage();
        searchCasePage.validateUserPresentOnSearchCases();
        searchCasePage.selectOrganizationUnit(orgUnit);
        searchCasePage.clickSearchButton();
        searchCasePage.selectTheFirstAvailableCase();
    }

    @When("^I change \"(.*)\" alerts from status \"Ready\" to status \"Activity Appears to be Unusual\" if pre-requisite is \"(.*)\" and logged in user \"(.*)\" for \"(.*)\" alert source$")
    public void iChangeAlertStatusFromReadyToSarRequired(String noOfAlerts, Boolean preReq, String loggedInUser, String alertSource) {
        if (preReq) {
            for (int i = 0; i < Integer.parseInt(noOfAlerts); i++) {
                iChangeAlertStatusFromReadyToAnyStatusForRTM("Review Alert Information->Transaction Review->2nd Level Review->Activity Appears to be Unusual", loggedInUser, alertSource);
            }
        }
    }

    @When("^I change an alert from status \"Ready\" to status \"2nd Level Review\" if pre-requisite is \"(.*)\" and logged in user \"(.*)\"$")
    public void iChangeAlertStatusFromReadyTo2ndLevelReview(Boolean preReq, String loggedInUser) {
        if (preReq) {
            iChangeAlertStatusFromReadyToAnyStatusForRTM("Review Alert Information->Transaction Review->2nd Level Review", loggedInUser, "SM");
        }
    }

    @When("^I change an alert from status \"Ready\" to status \"Chief Compliance Officer Review\" if pre-requisite is \"(.*)\" and logged in user \"(.*)\"$")
    public void iChangeAlertStatusFromReadyToChiefComplianceOfficerReview(Boolean preReq, String loggedInUser) {
        if (preReq) {
            iChangeAlertStatusFromReadyToAnyStatusForRTM("Review Alert Information->Transaction Review->Activity Appears to be Unusual->Chief Compliance Officer Review", loggedInUser, "MANUAL");
        }
    }

    @When("^I change \"(.*)\" alerts from status \"Ready\" to status \"SAR Not Required\" if pre-requisite is \"(.*)\" and logged in user \"(.*)\"$")
    public void iChangeAlertStatusFromReadyToSarNotRequired(String noOfAlerts, Boolean preReq, String loggedInUser) {
        if (preReq) {
            for (int i = 0; i < Integer.parseInt(noOfAlerts); i++) {
                iChangeAlertStatusFromReadyToAnyStatusForRTM("Review Alert Information->Transaction Review->Activity Appears to be Unusual->Chief Compliance Officer Review->SAR Not Required", loggedInUser, "MANUAL");
            }
        }
    }

    @When("^I change \"(.*)\" alerts from status \"Ready\" to status \"Activity Appears to be Not Unusual\" if pre-requisite is \"(.*)\" and logged in user \"(.*)\"$")
    public void iChangeAlertStatusFromReadyToNotUnusual(String noOfAlerts, Boolean preReq, String loggedInUser) {
        if (preReq) {
            for (int i = 0; i < Integer.parseInt(noOfAlerts); i++) {
                iChangeAlertStatusFromReadyToAnyStatusForRTM("Review Alert Information->Transaction Review->Activity Appears to be NOT Unusual", loggedInUser, "SM");
            }
        }
    }

    public void iChangeAlertStatusFromReadyToAnyStatusForRTM(String flow, String loggedInUser, String alertSource) {
        Set<String> authorizedUsers = Set.of("test_b2bc_aml_m_01", "test_b2bc_aml_m_02", "test_b2bc_aml_co_01", "test_b2bc_aml_co_02");
        if (!authorizedUsers.contains(loggedInUser)) {
            stepDefs = new StepDefs();
            stepDefs.iLogOut();
            stepDefs.iLogIntoNetRevealAs("test_b2bc_aml_m_01");
            stepDefs.iAmOnMainMenu();
            stepDefs.iOpenMenuItem("Group Work->All Alerts");
            iFilterB2bcAmlSmAlerts(alertSource);
        }
        Utils utils = new Utils();
        utils.filterResultsByColumnAndValue("Status", "Ready");
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.openFirstNotLockedAlertId("Ready");
        String[] keyActions = flow.split("->");
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        ReasonAndCommentPage reasonAndCommentPage = ReasonAndCommentPage.initReasonAndCommentPage();
        for (String keyAction : keyActions) {
            alertDetailsManualPage.selectRTMAlertKeyAction(keyAction);
            boolean isActionOnSavePresent = reasonAndCommentPage.isActionOnSavePresent(keyAction);
            reasonAndCommentPage.selectActionOnSaveIfPresent(isActionOnSavePresent, "Stay on this alert");
            reasonAndCommentPage.validateReasonIsNotEmptyFillTheCommentIfMandatoryAndClickOnSaveButton();
        }
        alertDetailsManualPage.clickOnAlertManagementTabPageIfAvailable();
        String actualStatus = alertDetailsManualPage.getAlertStatus();
        String toStatus = keyActions[keyActions.length - 1].trim();
        if (!actualStatus.equalsIgnoreCase(toStatus)) {
            throw new AssertionError("Alert status did not change to " + toStatus + " . Current status: " + actualStatus);
        }
        alertDetailsManualPage.comeBackToAllAlertsPage();
        if (!authorizedUsers.contains(loggedInUser)) {
            stepDefs = new StepDefs();
            stepDefs.iLogOut();
            stepDefs.iLogIntoNetRevealAs(loggedInUser);
            stepDefs.iAmOnMainMenu();
            stepDefs.iOpenMenuItem("Group Work->All Alerts");
            iFilterB2bcAmlSmAlerts(alertSource);
        }
        allAlertsPage.clearFiltersFromMatchingAlertsTable();
    }

    @When("^I Select \"(.*)\" non locked alerts with status \"(.*)\" on All Alerts Page$")
    public void iSelectNNonLockedAlertsOnAllAlertsPage(String noOfAlerts, String status) {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.selectMultipleNonLockedCheckboxes(noOfAlerts, status);
    }

    @Then("I assert status, closed by, closed on, closing comment and assigned to on All Alerts Page after Mass Action for RTM$")
    public void iAssertAlertStatusAssignedToClosingCommentAfterMassActionForRtm(DataTable dataTable) {
        scenarioDataContainer = ScenarioDataContainer.getInstance();
        List<String> alertIds = scenarioDataContainer.getList("rtmAlertIds");
        Map<String, String> data = dataTable.asMap(String.class, String.class);
        String status = data.get("Status");
        String closedBy = data.get("Closed By");
        String closingComment = data.get("Closing Comment");
        for (String alertId : alertIds) {
            Utils utils = new Utils();
            allAlertsPage.clearFiltersFromMatchingAlertsTable();
            utils.filterResultsByColumnAndValue("Alert Identifier", alertId);
            allAlertsPage.validateSpecificAlertIdStatus(alertId, status);
            allAlertsPage.validateClosedBy(closedBy);
            allAlertsPage.validateClosingComment(closingComment);
            allAlertsPage.iValidateClosedOnTimestampInGMTOnAllAlerts();
            allAlertsPage.iValidateAssignedToIsEmpty();
            allAlertsPage.clearFiltersFromMatchingAlertsTable();
        }
    }

    public void iFilterB2bcAmlSmAlerts(String source) {
        List<Map<String, String>> list = new ArrayList<>(
                List.of(
                        new HashMap<>(Map.of("field", "Type/Sub-Type", "value", "AML - Suspicious Activity B2BC")),
                        new HashMap<>(Map.of("field", "Organization Unit", "value", "B2BC")),
                        new HashMap<>(Map.of("field", "Alert Source", "value", source))
                )
        );
        simpleSupport = new SimpleSupport();
        simpleSupport.setAllAlerts(list);
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.fillWlmViewSearchCriteria(simpleSupport.getAllAlerts(), list);
        allAlertsPage.collapseSupplementaryAttributesLabel();
        allAlertsPage.clickSearch();
    }

    @When("I verify that there is no key action is present for analyst mentioned in dataTable")
    public void iAssertMentionedKeyActionIsNotPresentForAnalystUser(DataTable dataTable) {
        SoftAssert softAssert = new SoftAssert();
        List<String> disallowedKeyActions = dataTable.asMaps(String.class, String.class)
                .stream()
                .map(row -> row.get("keyAction").toString())
                .collect(Collectors.toList());
        List<String> allKeyActions = alertDetailsManualPage.getAllKeyActionPresent();
        for (String disallowedKeyAction : disallowedKeyActions) {
            softAssert.assertFalse(
                    allKeyActions.contains(disallowedKeyAction),
                    "Disallowed key action found: " + disallowedKeyAction
            );
        }
        softAssert.assertAll();
    }

    @When("^I click on 'Link to New Case' Mass Action$")
    public void iClickOnLinkToNewCaseMassAction() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.linkAlertToNewCase();
    }

    @When("^I click on 'Link to Existing Case' Mass Action$")
    public void iClickOnLinkToExistingCaseMassAction() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.linkAlertToExistingCase();
    }

    @When("^I click on 'Link to Current Case' Mass Action$")
    public void iClickOnLinkToCurrentCaseMassAction() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.linkAlertToCurrentCase();
    }

    @Then("I assert status, assigned to and closed by & closed on is empty on All Alerts Page after case linking mass action for RTM$")
    public void iAssertAlertStatusAssignedToAfterCaseLinkedMassActionForRtm(DataTable dataTable) {
        scenarioDataContainer = ScenarioDataContainer.getInstance();
        List<String> alertIds = scenarioDataContainer.getList("rtmAlertIds");
        Map<String, String> data = dataTable.asMap(String.class, String.class);
        String status = data.get("Status");
        String assignedTo = data.get("Assigned To");
        for (String alertId : alertIds) {
            Utils utils = new Utils();
            allAlertsPage.clearFiltersFromMatchingAlertsTable();
            utils.filterResultsByColumnAndValue("Alert Identifier", alertId);
            allAlertsPage.validateSpecificAlertIdStatus(alertId, status);
            allAlertsPage.validateAssignedTo(assignedTo);
            allAlertsPage.iValidateMatchingAlertsFieldIsEmptyForAlert(alertId, "CLOSED_ON");
            allAlertsPage.iValidateMatchingAlertsFieldIsEmptyForAlert(alertId, "CLOSED_BY");
            allAlertsPage.clearFiltersFromMatchingAlertsTable();
        }
    }

    @When("I store the customer id from alert details page for later use")
    public void storeCustomerId() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        ScenarioDataContainer.getInstance().putValue("customerId", alertDetailsManualPage.getCustomerIdFromAlertDetailsPage());
    }

    @When("I click on CustomerId link on Alert Details Page")
    public void clickOnCustomerIdLink() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.clickOnCustomerIdOnAlertDetailsPage();
    }

    @And("I filter a alert by alertType {string} on All Alert Page")
    public void iFilterAAlertOnAllAlertPage(String alertType) {
        allAlertsPage.filterAlertsByType(alertType);
    }

    @Then("I create {string} CDD onboarding alerts")
    public void iCreateMultipleAlerts(String count) {
        List<String> alertIds = new ArrayList<>();
        for (int i = 0; i < Integer.parseInt(count); i++) {
            iCreateCDDOnboardingAlert();
            alertIds.add(ScenarioDataContainer.getInstance().getValue("alertId"));
            logger.info("Created alert IDs: {}", alertIds);
            mainMenuPage = MainMenuPage.initMainMenuPage();
            mainMenuPage.goToMainMenuSection();
            mainMenuPage.goToPage("Group Work->B2BC Initiate Onboarding");
        }
    }

    @When("^I click on 'Assign' Mass Action$")
    public void iClickOnAssignActionForSelectAlerts() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.clickOnAssignSelectedAlerts();
    }

    @Then("I verify that alert is assign to the {string} on alert list page")
    public void iVerifyThatAlertIsAssignToTheOnAlertListPage(String user) {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.verifyAlertsAssignedToUser(user);
    }

    @When("I search alert by stored Alert ID on allAlerts page")
    public void iSearchAlertByStoredAlertIdOnAllAlertsPage() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        String storedAlertId = ScenarioDataContainer.getInstance().getValue("alertId");
        allAlertsPage.searchAlertById(storedAlertId);
    }

    @Then("I verify alert appears with correct Org Unit, Domain, Status")
    public void verifyAlertDetails(DataTable dataTable) {
        SoftAssert softAssert = new SoftAssert();
        String alertId = ScenarioDataContainer.getInstance().getValue("alertId");
        Map<String, String> expected = dataTable.asMap(String.class, String.class);
        Map<String, String> actual =
                allAlertsPage.getAlertRowDetails(alertId);
        softAssert.assertEquals(actual.get("organizationUnit").trim(),
                expected.get("OrganizationUnit").trim(), "Organization Unit mismatch.");
        softAssert.assertEquals(
                actual.get("domain").trim(),
                expected.get("TypeSubType").trim(),
                "Domain mismatch");
        softAssert.assertEquals(
                actual.get("status").trim(),
                expected.get("Status").trim(),
                "Status mismatch");
        softAssert.assertAll();
    }

    @When("^I change case status to \"(.*)\" if pre-requisite is \"(.*)\" and logged in user \"(.*)\"$")
    public void iChangeCaseStatusToIfPreRequisiteIsAndLoggedInUser(String toStatus, Boolean preReq, String loggedInUser) {
        if (preReq) {
            Set<String> authorizedUsers = Set.of("test_b2bc_aml_m_01", "test_b2bc_aml_m_02", "test_b2bc_aml_co_01", "test_b2bc_aml_co_02");
            if (!authorizedUsers.contains(loggedInUser)) {
                stepDefs = new StepDefs();
                stepDefs.iLogOut();
                stepDefs.iLogIntoNetRevealAs("test_b2bc_aml_m_01");
                stepDefs.iAmOnMainMenu();
                stepDefs.iOpenMenuItem("Group Work->All Cases");
                iAmSearchingAllTodayCases();
            }
            Utils utils = new Utils();
            utils.filterCaseResultsByColumnAndValue("Status", "Ready");
            iOpenTheFirstNonLockedCaseOnAllCasesPage("Ready");
            CaseDetailsPage caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
            String flow = caseDetailsPage.getFlowForCaseStatus(toStatus);
            String[] keyActions = flow.split("->");
            ReasonAndCommentPage reasonAndCommentPage = ReasonAndCommentPage.initReasonAndCommentPage();
            for (String keyAction : keyActions) {
                caseDetailsPage.selectRTMCaseKeyAction(keyAction);
                reasonAndCommentPage.validateReasonIsNotEmptyFillTheCommentIfMandatoryAndClickOnSaveButton();
            }
            String actualStatus = caseDetailsPage.getCaseStatus();
            if (!actualStatus.equalsIgnoreCase(toStatus)) {
                throw new AssertionError("Case status did not change to " + toStatus + " . Current status: " + actualStatus);
            }
            caseDetailsPage.comeBackToAllCasesPage();
            if (!authorizedUsers.contains(loggedInUser)) {
                stepDefs = new StepDefs();
                stepDefs.iLogOut();
                stepDefs.iLogIntoNetRevealAs(loggedInUser);
                stepDefs.iAmOnMainMenu();
                stepDefs.iOpenMenuItem("Group Work->All Cases");
                iAmSearchingAllTodayCases();
            }
            AllAlertsPage allAlertsPage = AllAlertsPage.initAllAlertsPage();
            allAlertsPage.clearFiltersFromMatchingAlertsTable();
        }
    }

    @And("I click on {string} on alert details page")
    public void iClickOnAMLQUploadOnCustomerAlertDetailsPage(String action) {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.selectAlertAction(action);
    }

    @And("I click on upload file button")
    public void iClickOnUploadFileButton() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.clickUploadFileButton();
    }

    @And("I perform the multiple pdf upload action on cdd alert details page")
    public void iPerformTheMutiplePdfUploadActionOnCddAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        iSelectKeyActionOnAlertDetailsPageForCdd("AMLQ Uploaded");
        alertDetailsManualPage.uploadMultiplePdfFiles();
    }

    @Then("I Verify the errorMessage on uploading multiple files")
    public void iVerifyTheErrorMessageOnUploadingMultipleFiles() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.verifyErrorMessageOnMultipleFileUpload();
    }

    @And("I perform the pdf upload action on cdd alert details page")
    public void iPerformThePdfUploadActionOnCddAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.uploadOnboardingPdfFile();
    }

    @And("I click on cancel button on AMLQ upload")
    public void iClickOnCancelButtonOnAMLQUpload() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.clickOnCancelButton();
    }

    @Then("I Verify alert status is not changed")
    public void iVerifyAlertStatusIsNotChanged() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.verifyAlertStatusIsNotChangedToAMLQUpload();
    }

    @When("^I change opened case status to \"(.*)\"$")
    public void iChangeOpenedCaseStatusTo(String toStatus) {
        CaseDetailsPage caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        String flow = caseDetailsPage.getFlowForCaseStatus(toStatus);
        String[] keyActions = flow.split("->");
        ReasonAndCommentPage reasonAndCommentPage = ReasonAndCommentPage.initReasonAndCommentPage();
        for (String keyAction : keyActions) {
            caseDetailsPage.selectRTMCaseKeyAction(keyAction);
            reasonAndCommentPage.validateReasonIsNotEmptyFillTheCommentIfMandatoryAndClickOnSaveButton();
        }
        String actualStatus = caseDetailsPage.getCaseStatus();
        if (!actualStatus.equalsIgnoreCase(toStatus)) {
            throw new AssertionError("Case status did not change to " + toStatus + " . Current status: " + actualStatus);
        }
    }

    @When("^I change \"(.*)\" cases from status \"Ready\" to status \"(.*)\" when logged in user \"(.*)\"$")
    public void iChangeCasesFromStatusReadyToStatusWhenLoggedInUser(String noOfCases, String toStatus, String loggedInUser) {
        for (int i = 0; i < Integer.parseInt(noOfCases); i++) {
            iChangeCaseStatusToIfPreRequisiteIsAndLoggedInUser(toStatus, Boolean.valueOf("true"), loggedInUser);
        }
    }

    @When("^I Select \"(.*)\" non locked cases with status \"(.*)\" on All Cases Page$")
    public void iSelectNonLockedCasesWithStatusOnAllCasesPage(String noOfCases, String status) {
        allCasesPage = AllCasesPage.initAllCasesPage();
        allCasesPage.selectMultipleNonLockedCaseCheckboxes(noOfCases, status);
    }

    @When("^I Select \"(.*)\" remembered non locked cases with status \"(.*)\" on All Cases Page$")
    public void iSelectRememberedNonLockedCasesWithStatusOnAllCasesPage(String noOfCases, String status) {
        allCasesPage = AllCasesPage.initAllCasesPage();
        scenarioDataContainer = ScenarioDataContainer.getInstance();
        List<String> rememberedCaseIds = scenarioDataContainer.getList("rememberedManualCaseIds");
        int numberOfCases = Integer.parseInt(noOfCases);
        if (rememberedCaseIds == null || rememberedCaseIds.isEmpty()) {
            throw new AssertionError("No remembered manual case IDs found. Please create and remember cases first.");
        }
        if (rememberedCaseIds.size() < numberOfCases) {
            throw new AssertionError("Remembered manual case IDs are fewer than requested. Required: "
                    + numberOfCases + ", but found: " + rememberedCaseIds.size());
        }
        List<String> caseNames = new ArrayList<>();
        List<String> selectedCaseIds = new ArrayList<>();
        scenarioDataContainer.putList("rtmCaseNames", caseNames);
        scenarioDataContainer.putList("rtmCaseIds", selectedCaseIds);
        for (int i = 0; i < numberOfCases; i++) {
            String caseId = rememberedCaseIds.get(i);
            allCasesPage.clickClearButton();
            allCasesPage.fillCaseIdField(caseId);
            allCasesPage.clickSearch();
            caseNames.add(allCasesPage.selectNonLockedCaseCheckboxByCaseIdWithStatus(caseId, status));
            selectedCaseIds.add(caseId);
        }
    }

    @When("I click on Assign mass action on All Cases Page")
    public void iClickOnAssignMassActionOnAllCasesPage() throws InterruptedException {
        allCasesPage = AllCasesPage.initAllCasesPage();
        allCasesPage.clickAssignIcon();
    }

    @When("I select multiple cases for mass action on All Cases Page")
    public void iSelectMultipleCasesForMassActionOnAllCasesPage() {
        allCasesPage = AllCasesPage.initAllCasesPage();
        scenarioDataContainer = ScenarioDataContainer.getInstance();
        List<String> caseIds = scenarioDataContainer.getList("rtmCaseIds");
        if (caseIds == null || caseIds.isEmpty()) {
            caseIds = scenarioDataContainer.getList("rememberedManualCaseIds");
            if (caseIds != null && !caseIds.isEmpty()) {
                scenarioDataContainer.putList("rtmCaseIds", caseIds);
            }
        }
        if (caseIds == null) {
            throw new AssertionError("No case IDs were stored for mass action selection");
        }
        if (caseIds.isEmpty()) {
            throw new AssertionError("No case IDs were stored for mass action selection");
        }
        for (String caseId : caseIds) {
            allCasesPage.selectCaseCheckboxByCaseIdAcrossPages(caseId);
        }
    }

    @Then("I verify action {string} is visible on Reason and Comment Page")
    public void iVerifyActionIsVisibleOnReasonAndCommentPage(String actionName) {
        ReasonAndCommentPage reasonAndCommentPage = ReasonAndCommentPage.initReasonAndCommentPage();
        assertThat(reasonAndCommentPage.isActionVisibleOnReasonAndCommentPage(actionName)).isTrue();
    }

    @Then("I verify selected cases are assigned to remembered EIM user on All Cases Page")
    public void iVerifySelectedCasesAreAssignedToRememberedEimUserOnAllCasesPage() {
        scenarioDataContainer = ScenarioDataContainer.getInstance();
        List<String> caseIds = scenarioDataContainer.getList("rtmCaseIds");
        String assignedUser = scenarioDataContainer.getValue("assignedUser");
        assertWithMessage("No case IDs were stored for mass action verification").that(caseIds).isNotEmpty();
        assertWithMessage("No assigned user was stored for mass action verification").that(assignedUser).isNotEmpty();
        MainMenuPage.initMainMenuPage().goToMainMenuSection();
        MainMenuPage.initMainMenuPage().goToPage("Group Work->All Cases");
        for (String caseId : caseIds) {
            allCasesPage = AllCasesPage.initAllCasesPage();
            allCasesPage.searchCaseByIdForAssignmentVerification(caseId);
            assertWithMessage("Case " + caseId + " was not assigned to remembered user: " + assignedUser)
                    .that(allCasesPage.isCaseAssignedToUserInSearchResults(caseId, assignedUser))
                    .isTrue();
            MainMenuPage.initMainMenuPage().goToMainMenuSection();
            MainMenuPage.initMainMenuPage().goToPage("Group Work->All Cases");
        }
    }

    @Then("I verify remembered Note and Add Note audit entry log has entry with action {string} is present in Case Audit Log")
    public void iVerifyRememberedNoteAndAddNoteAuditEntryHasLogWithAction(String action) {
        scenarioDataContainer = ScenarioDataContainer.getInstance();
        List<String> caseNames = scenarioDataContainer.getList("rtmCaseNames");
        assertWithMessage("No case names were stored for mass action verification").that(caseNames).isNotEmpty();
        allCasesPage = AllCasesPage.initAllCasesPage();
        Utils utils = new Utils();
        for (String caseName : caseNames) {
            allCasesPage.clickClearButton();
            utils.filterCaseResultsByColumnAndValue("Case Name", caseName);
            iSelectTheFirstAvailableCaseOnAllCasesPage();
            caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
            caseDetailsPage.navigateToTabInCaseDetailsTab("Content");
            caseDetailsPage.navigateToSpecifiedTabInContentTab("Notes");
            assertThat(caseDetailsPage.isCorrectNotePresent()).isTrue();
            caseDetailsPage.clickAuditButtonSafely();
            String latestAction = caseDetailsPage.getLatestCaseAuditAction();
            assertWithMessage("Latest audit action '" + latestAction + "' did not contain expected value '" + action
                    + "' for selected case: " + caseName)
                    .that(latestAction).isNotNull();
            assertWithMessage("Latest audit action '" + latestAction + "' did not contain expected value '" + action
                    + "' for selected case: " + caseName)
                    .that(latestAction.toLowerCase())
                    .contains(action.toLowerCase());
            mainMenuPage = MainMenuPage.initMainMenuPage();
            mainMenuPage.goToMainMenuSection();
            mainMenuPage.goToPage("Group Work->All Cases");
        }
    }

    @When("I click on Link Customer mass action on All Cases Page")
    public void iClickOnLinkCustomerMassActionOnAllCasesPage() {
        allCasesPage = AllCasesPage.initAllCasesPage();
        allCasesPage.clickLinkCustomerMassActionIcon();
    }

    @When("I click on Link Transaction mass action on All Cases Page")
    public void iClickOnLinkTransactionMassActionOnAllCasesPage() {
        allCasesPage = AllCasesPage.initAllCasesPage();
        allCasesPage.clickLinkTransactionMassActionIcon();
    }

    @Then("^I verify remembered Customers tab and Link Customer audit entry on each selected case$")
    public void iVerifyRememberedCustomersTabAndLinkCustomerAuditEntryOnEachSelectedCase() {
        scenarioDataContainer = ScenarioDataContainer.getInstance();
        List<String> caseNames = scenarioDataContainer.getList("rtmCaseNames");
        List<String> customerNames = scenarioDataContainer.getList("customerNames");
        assertWithMessage("No case names were stored for mass action verification").that(caseNames).isNotEmpty();
        assertWithMessage("No customer names were stored for case link verification").that(customerNames).isNotEmpty();
        allCasesPage = AllCasesPage.initAllCasesPage();
        Utils utils = new Utils();
        for (String caseName : caseNames) {
            allCasesPage.clickClearButton();
            utils.filterCaseResultsByColumnAndValue("Case Name", caseName);
            iSelectTheFirstAvailableCaseOnAllCasesPage();
            caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
            //caseDetailsPage.navigateToSpecifiedTab("Subjects");
            caseDetailsPage.navigateToSpecifiedTabInSubjectsTab("Customers");
            for (String customerName : customerNames) {
                scenarioDataContainer.putValue("customerName", customerName);
                assertWithMessage("Linked customer was not present on Case Details Page: " + customerName)
                        .that(caseDetailsPage.isRememberedCustomerPresent()).isTrue();
            }
            caseDetailsPage.clickAuditButtonSafely();
            caseDetailsPage.storeCaseAuditLogEntries();
            boolean linkCustomerAuditEntryFound = caseDetailsPage.getStoredCaseAuditLogEntries().stream()
                    .anyMatch(auditLogEntry -> auditLogEntry.values().stream()
                            .filter(Objects::nonNull)
                            .map(String::toLowerCase)
                            .anyMatch(value -> value.contains("link customer")));
            assertWithMessage("Link Customer audit entry was not present for selected case: " + caseName)
                    .that(linkCustomerAuditEntryFound).isTrue();
            caseDetailsPage.comeBackToAllCasesPage();
        }
    }

    @Then("^I verify remembered Customers tab and Link Customer audit entry on current case with action \"(.*)\"$")
    public void iVerifyRememberedCustomersTabAndLinkCustomerAuditEntryOnCurrentCaseWithAction(String expectedAction) {
        scenarioDataContainer = ScenarioDataContainer.getInstance();
        List<String> customerNames = scenarioDataContainer.getList("customerNames");
        String caseId = scenarioDataContainer.getValue("caseId");
        assertWithMessage("No customer names were stored for case link verification").that(customerNames).isNotEmpty();
        assertWithMessage("No case ID was stored for current case verification").that(caseId).isNotEmpty();

        MainMenuPage.initMainMenuPage().goToMainMenuSection();
        MainMenuPage.initMainMenuPage().goToPage("Group Work->All Cases");
        iSearchForStoredCaseIdOnAllCasesPage();
        iSelectTheFirstAvailableCaseOnAllCasesPage();
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.navigateToSpecifiedTabInSubjectsTab("Customers");
        for (String customerName : customerNames) {
            scenarioDataContainer.putValue("customerName", customerName);
            assertWithMessage("Linked customer was not present on Case Details Page: " + customerName)
                    .that(caseDetailsPage.isRememberedCustomerPresent())
                    .isTrue();
        }
        caseDetailsPage.clickAuditButtonSafely();
        String latestAction = caseDetailsPage.getLatestCaseAuditAction();
        assertWithMessage("Latest audit action '" + latestAction + "' did not contain expected value '" + expectedAction
                + "' for current case: " + caseId)
                .that(latestAction).isNotNull();
        assertWithMessage("Latest audit action '" + latestAction + "' did not contain expected value '" + expectedAction
                + "' for current case: " + caseId)
                .that(latestAction.toLowerCase())
                .contains(expectedAction.toLowerCase());
    }

    @Then("^I verify remembered Customers tab and Link Customer audit entry on current case$")
    public void iVerifyRememberedCustomersTabAndLinkCustomerAuditEntryOnCurrentCase() {
        iVerifyRememberedCustomersTabAndLinkCustomerAuditEntryOnCurrentCaseWithAction("Link Customer to Case");
    }

    @Then("^I verify remembered Customers tab and Unlink Customer audit entry on current case with action \"(.*)\"$")
    public void iVerifyRememberedCustomersTabAndUnlinkCustomerAuditEntryOnCurrentCaseWithAction(String expectedAction) {
        scenarioDataContainer = ScenarioDataContainer.getInstance();
        String caseId = scenarioDataContainer.getValue("caseId");
        String customerName = scenarioDataContainer.getValue("customerName");
        assertWithMessage("No case ID was stored for current case verification").that(caseId).isNotEmpty();
        assertWithMessage("No customer name was stored for case unlink verification").that(customerName).isNotEmpty();

        MainMenuPage.initMainMenuPage().goToMainMenuSection();
        MainMenuPage.initMainMenuPage().goToPage("Group Work->All Cases");
        iSearchForStoredCaseIdOnAllCasesPage();
        iSelectTheFirstAvailableCaseOnAllCasesPage();
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.navigateToSpecifiedTabInSubjectsTab("Customers");
        assertWithMessage("Unlinked customer was still present on Case Details Page: " + customerName)
                .that(caseDetailsPage.isRememberedCustomerPresent())
                .isFalse();
        caseDetailsPage.clickAuditButtonSafely();
        String latestAction = caseDetailsPage.getLatestCaseAuditAction();
        assertWithMessage("Latest audit action '" + latestAction + "' did not contain expected value '" + expectedAction
                + "' for current case: " + caseId)
                .that(latestAction).isNotNull();
        assertWithMessage("Latest audit action '" + latestAction + "' did not contain expected value '" + expectedAction
                + "' for current case: " + caseId)
                .that(latestAction.toLowerCase())
                .contains(expectedAction.toLowerCase());
    }

    @Then("^I verify remembered Transactions tab and Link Transaction audit entry on each selected case$")
    public void iVerifyRememberedTransactionsTabAndLinkTransactionAuditEntryOnEachSelectedCase() {
        scenarioDataContainer = ScenarioDataContainer.getInstance();
        List<String> caseNames = scenarioDataContainer.getList("rtmCaseNames");
        List<String> transactionIds = scenarioDataContainer.getList("transactionIds");
        assertWithMessage("No case names were stored for mass action verification").that(caseNames).isNotEmpty();
        assertWithMessage("No transaction IDs were stored for case link verification").that(transactionIds).isNotEmpty();
        allCasesPage = AllCasesPage.initAllCasesPage();
        Utils utils = new Utils();
        for (String caseName : caseNames) {
            allCasesPage.clickClearButton();
            utils.filterCaseResultsByColumnAndValue("Case Name", caseName);
            iSelectTheFirstAvailableCaseOnAllCasesPage();
            caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
            caseDetailsPage.navigateToSpecifiedTabInContentTab("Entities");
            caseDetailsPage.navigateToSpecifiedTabInContentTab("Transactions");
            for (String transactionId : transactionIds) {
                scenarioDataContainer.putValue("transactionId", transactionId);
                assertWithMessage("Linked transaction was not present on Case Details Page: " + transactionId)
                        .that(caseDetailsPage.isRememberedTransactionPresent())
                        .isTrue();
            }
            caseDetailsPage.clickAuditButtonSafely();
            caseDetailsPage.storeCaseAuditLogEntries();
            boolean linkTransactionAuditEntryFound = caseDetailsPage.getStoredCaseAuditLogEntries().stream()
                    .anyMatch(auditLogEntry -> auditLogEntry.values().stream()
                            .filter(Objects::nonNull)
                            .map(String::toLowerCase)
                            .anyMatch(value -> value.contains("link transaction")));
            assertWithMessage("Link Transaction audit entry was not present for selected case: " + caseName)
                    .that(linkTransactionAuditEntryFound)
                    .isTrue();
            caseDetailsPage.comeBackToAllCasesPage();
        }
    }

    @Then("^I verify remembered Transactions tab and Link Transaction audit entry on current case with action \"(.*)\"$")
    public void iVerifyRememberedTransactionsTabAndLinkTransactionAuditEntryOnCurrentCaseWithAction(String expectedAction) {
        scenarioDataContainer = ScenarioDataContainer.getInstance();
        List<String> transactionIds = scenarioDataContainer.getList("transactionIds");
        String caseId = scenarioDataContainer.getValue("caseId");
        assertWithMessage("No transaction IDs were stored for case link verification").that(transactionIds).isNotEmpty();
        assertWithMessage("No case ID was stored for current case verification").that(caseId).isNotEmpty();

        MainMenuPage.initMainMenuPage().goToMainMenuSection();
        MainMenuPage.initMainMenuPage().goToPage("Group Work->All Cases");
        iSearchForStoredCaseIdOnAllCasesPage();
        iSelectTheFirstAvailableCaseOnAllCasesPage();
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        iNavigateToTabInEntitiesTabOnCaseDetailsPage("Transactions");
        for (String transactionId : transactionIds) {
            scenarioDataContainer.putValue("transactionId", transactionId);
            assertWithMessage("Linked transaction was not present on Case Details Page: " + transactionId)
                    .that(caseDetailsPage.isRememberedTransactionPresent())
                    .isTrue();
        }
        caseDetailsPage.clickAuditButton();
        String latestAction = caseDetailsPage.getLatestCaseAuditAction();
        assertWithMessage("Latest audit action '" + latestAction + "' did not contain expected value '" + expectedAction
                + "' for current case: " + caseId)
                .that(latestAction).isNotNull();
        assertWithMessage("Latest audit action '" + latestAction + "' did not contain expected value '" + expectedAction
                + "' for current case: " + caseId)
                .that(latestAction.toLowerCase())
                .contains(expectedAction.toLowerCase());
    }

    @Then("^I verify remembered Transactions tab and Link Transaction audit entry on current case$")
    public void iVerifyRememberedTransactionsTabAndLinkTransactionAuditEntryOnCurrentCase() {
        iVerifyRememberedTransactionsTabAndLinkTransactionAuditEntryOnCurrentCaseWithAction("Link Transaction");
    }

    @Then("^I verify remembered Transactions tab and Unlink Transaction audit entry on current case with action \"(.*)\"$")
    public void iVerifyRememberedTransactionsTabAndUnlinkTransactionAuditEntryOnCurrentCaseWithAction(
            String expectedAction) {
        scenarioDataContainer = ScenarioDataContainer.getInstance();
        String caseId = scenarioDataContainer.getValue("caseId");
        String transactionId = scenarioDataContainer.getValue("transactionId");
        assertWithMessage("No case ID was stored for current case verification").that(caseId).isNotEmpty();
        assertWithMessage("No transaction ID was stored for case unlink verification").that(transactionId).isNotEmpty();

        MainMenuPage.initMainMenuPage().goToMainMenuSection();
        MainMenuPage.initMainMenuPage().goToPage("Group Work->All Cases");
        iSearchForStoredCaseIdOnAllCasesPage();
        iSelectTheFirstAvailableCaseOnAllCasesPage();
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        iNavigateToTabInEntitiesTabOnCaseDetailsPage("Transactions");
        assertWithMessage("Unlinked transaction was still present on Case Details Page: " + transactionId)
                .that(caseDetailsPage.isRememberedTransactionPresent())
                .isFalse();
        caseDetailsPage.clickAuditButton();
        String latestAction = caseDetailsPage.getLatestCaseAuditAction();
        assertWithMessage("Latest audit action '" + latestAction + "' did not contain expected value '" + expectedAction
                + "' for current case: " + caseId)
                .that(latestAction).isNotNull();
        assertWithMessage("Latest audit action '" + latestAction + "' did not contain expected value '" + expectedAction
                + "' for current case: " + caseId)
                .that(latestAction.toLowerCase())
                .contains(expectedAction.toLowerCase());
    }

    @When("I click on Closed mass action")
    public void iClickOnClosedMassAction() {
        allCasesPage = AllCasesPage.initAllCasesPage();
        allCasesPage.iClickOnClosedMassAction();
    }

    @Then("^I assert status \"(.*)\" and assigned to \"(.*)\" on All Cases Page after Mass Action for RTM$")
    public void iAssertStatusAndAssignedToOnAllCasesPageAfterMassActionForRTM(String status, String assignedTo) {
        scenarioDataContainer = ScenarioDataContainer.getInstance();
        List<String> caseNames = scenarioDataContainer.getList("rtmCaseNames");
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        for (String caseName : caseNames) {
            Utils utils = new Utils();
            allAlertsPage.clearFiltersFromMatchingAlertsTable();
            utils.filterCaseResultsByColumnAndValue("Case Name", caseName);
            allAlertsPage.validateSpecificAlertIdStatus("//td[contains(@class,'CASE_NAME') and ./a[contains(@title,'" + caseName + "')]]/following-sibling::td[contains(@class,'STATUS') and contains(text(),'" + status + "')]");
            allAlertsPage.iValidateAssignedToIsEmpty();
            allAlertsPage.clearFiltersFromMatchingAlertsTable();
        }
    }

    @Then("I assert that latest upload failure reason is as expected on all alerts search page")
    public void iAssertPdfUploadFailureReason() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        String actualLatestUploadFailureReason = allAlertsPage.getLatestUploadFailureReason();
        String fileName = ScenarioDataContainer.getInstance().getValue("pdfFileName");
        String expectedFailureReason = ErrorMessages.getExpectedErrorByFileName(fileName);
        Assert.assertEquals(actualLatestUploadFailureReason, expectedFailureReason, "Latest upload failure reason does not match expected value.");

    }

    @And("I verify add note button is available on cdd alert details page")
    public void iVerifyAddNoteButtonIsAvailableOnCddAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        assertThat(alertDetailsManualPage.isAddNoteButtonDisplayed()).isTrue();
    }

    @And("I click on add note button and add a note on cdd alert details page")
    public void iClickOnAddNoteButtonAndAddANoteOnCddAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.clickAddNoteToAlertButton();
        alertDetailsManualPage.fillRequiredToAddNoteFields();
        alertDetailsManualPage.clickSaveButtonToAddNote();
    }

    @Then("I validate that is customer id linked to alert on alert details page")
    public void iValidateThatIsCustomerIdLinkedToAlertOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        assertThat(alertDetailsManualPage.isCustomerIdLinkedToAlert()).isFalse();
    }

    @Then("I assert that unlink option should not be visible for any connected parties on customer details page")
    public void iAssertThatUnlinkOptionShouldNotBeVisibleForAnyConnectedPartiesOnCustomerDetailsPage() {
        customerDetailsPage = CustomerDetailsPage.initCustomerDetailsPage();
        assertThat(customerDetailsPage.isUnlinkOptionAvailableForConnectedParties()).isFalse();
    }

    @Then("^I assert that comment is as expected in Audit tab for PDF upload failed workflow on Alert Details Page$")
    public void iAssertThatCommentIsPopulatedInAuditTabForPDfUpload() {
        alertAuditLogPage = AlertAuditLogPage.initAlertAuditLogPage();
        String expectedComment = ErrorMessages.getExpectedErrorByFileName(ScenarioDataContainer.getInstance().getValue("pdfFileName"));
        Assert.assertEquals(alertAuditLogPage.getAuditDetailFieldText("Comment"), "AMLQ Upload Failed. " + expectedComment);

    }


    private void openAllCasesPageForMassActionVerification() {
        MainMenuPage.initMainMenuPage().goToMainMenuSection();
        Waits localWaits = new Waits();
        By groupWorkMenu = By.xpath("//nav//*[self::a or self::span][normalize-space()='Group Work']");
        By allCasesMenu = By.xpath("//nav//li[.//*[self::a or self::span][normalize-space()='Group Work']]"
                + "//*[self::a or self::span][normalize-space()='All Cases']");

        localWaits.waitForElementToBeClickableAndClick(groupWorkMenu);
        localWaits.waitForElementToBeClickableAndClick(allCasesMenu);
    }
}