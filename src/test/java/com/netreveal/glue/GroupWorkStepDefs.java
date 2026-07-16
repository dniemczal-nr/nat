package com.netreveal.glue;

import com.netreveal.pages.AlertDetailsManualPage;
import com.netreveal.pages.AssociatedAlertsPage;
import com.netreveal.pages.menuItems.groupWork.*;
import com.netreveal.pages.menuItems.watchlistManager.MatchExclusion.MatchExclusionPage;
import com.netreveal.pages.other.CaseDetailsPage;
import com.netreveal.pages.other.MinorGroupDetailsPage;
import com.netreveal.support.ScenarioDataContainer;
import com.netreveal.support.SimpleSupport;
import com.netreveal.support.NetRevealDatabase;
import com.netreveal.support.SvnClient;
import com.netreveal.support.Utils;
import com.util.Config;
import io.cucumber.datatable.DataTable;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.testng.Assert;

import java.util.List;
import java.util.Map;

import static com.google.common.truth.Truth.assertThat;
import static com.google.common.truth.Truth.assertWithMessage;

public class GroupWorkStepDefs {
    private static final Logger logger = LogManager.getLogger();
    private AlertDetailsManualPage alertDetailsManualPage;
    private AllAlertsPage allAlertsPage;
    private QueryTeamAlertsPage queryTeamAlertsPage;
    private AllCasesPage allCasesPage;
    private AllMinorGroupsPage allMinorGroupsPage;
    private CaseDetailsPage caseDetailsPage;
    private MinorGroupDetailsPage minorGroupDetailsPage;
    private SimpleSupport simpleSupport;
    private Utils utils;
    private ScenarioDataContainer scenarioDataContainer = ScenarioDataContainer.getInstance();
    private TransactionWorklistPage transactionWorklistPage;
    private TransactionSecondaryStatusPage transactionSecondaryStatusPage;
    private AssociatedAlertsPage associatedAlertsPage;
    private GenericStepDefs genericStepDefs;
    private final SvnClient svnClient = new SvnClient();
    private final NetRevealDatabase netRevealDatabase = NetRevealDatabase.getInstance();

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

    @Then("^I see at least: \"(.*)\" rows in All Alerts section$")
    public void iSeeAtLeastRowsInAllAlertsSection(String rowNumber) {
        assertThat(allAlertsPage.getListOfAlertsSearchResults().size()).isAtLeast(Integer.parseInt(rowNumber));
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
        queryTeamAlertsPage.resetResultView();
        queryTeamAlertsPage.fillQueryAlertsFields(list);
        queryTeamAlertsPage.clickSearch();

    }

    @When("^I am providing and submitting a search criteria in WLM view on All Alerts:$")
    public void iAmProvidingAndSubmittingASearchCriteriaInWlmViewOnAllAlerts(DataTable dataTable) {
        final long tStart = System.nanoTime();

        long s0 = System.nanoTime();
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        long s1 = System.nanoTime();
        System.out.println("PERF: initAllAlertsPage took " + ((s1 - s0) / 1_000_000) + " ms");

        long s2 = System.nanoTime();
        allAlertsPage.applyViewClearAndReset("Watch List Manager");
        long s3 = System.nanoTime();
        System.out.println("PERF: applyViewClearAndReset took " + ((s3 - s2) / 1_000_000) + " ms");

        long s4 = System.nanoTime();
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        long s5 = System.nanoTime();
        System.out.println("PERF: dataTable.asMaps parsing took " + ((s5 - s4) / 1_000_000) + " ms");

        long s6 = System.nanoTime();
        if (simpleSupport == null) {
            simpleSupport = new SimpleSupport();
        }
        simpleSupport.setAllAlerts(list);
        long s7 = System.nanoTime();
        System.out.println("PERF: simpleSupport.setAllAlerts took " + ((s7 - s6) / 1_000_000) + " ms");

        long s8 = System.nanoTime();
        allAlertsPage.fillWlmViewSearchCriteriaFaster(simpleSupport.getAllAlerts(), list);
        long s9 = System.nanoTime();
        System.out.println("PERF: fillWlmViewSearchCriteriaFaster took " + ((s9 - s8) / 1_000_000) + " ms");

        long s10 = System.nanoTime();
        allAlertsPage.clickSearch();
        long s11 = System.nanoTime();
        System.out.println("PERF: clickSearch took " + ((s11 - s10) / 1_000_000) + " ms");

        long tEnd = System.nanoTime();
        System.out.println("PERF: Total WLM step took " + ((tEnd - tStart) / 1_000_000) + " ms");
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

    @When("^I apply the following search criteria on Transaction Worklist Page:$")
    public void iApplyTheFollowingCriteriaTransactionWorklist(DataTable dataTable) {
        final long stepStartTime = System.currentTimeMillis();
        logger.info("Step Definition: Starting applyCriteriaToTransactionWorklist");

        transactionWorklistPage = TransactionWorklistPage.initTransactionWorklistPage();
        long initTime = System.currentTimeMillis() - stepStartTime;
        logger.info("PERF: TransactionWorklistPage.init took {} ms", initTime);

        // First, maximize TRANSACTION WORKLIST PARAMETERS section
        long maximiseStartTime = System.currentTimeMillis();
        try {
            transactionWorklistPage.iMaximiseSection();
            long maximiseDuration = System.currentTimeMillis() - maximiseStartTime;
            logger.info("PERF: iMaximiseSection took {} ms", maximiseDuration);
        } catch (Throwable e) {
            logger.error("Error maximizing Transaction Worklist Parameters section", e);
        }

        long criteriaStartTime = System.currentTimeMillis();
        final List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        long parseDuration = System.currentTimeMillis() - criteriaStartTime;
        logger.info("PERF: dataTable parsing took {} ms", parseDuration);

        simpleSupport = new SimpleSupport();
        simpleSupport.setAllTransactions(list);

        long applyStartTime = System.currentTimeMillis();
        transactionWorklistPage.applyCriteriaToTransactionWorklist(simpleSupport.getAllTransactions(), list);
        long applyDuration = System.currentTimeMillis() - applyStartTime;
        logger.info("PERF: applyCriteriaToTransactionWorklist took {} ms", applyDuration);

        long searchStartTime = System.currentTimeMillis();
        transactionWorklistPage.clickSearch();
        long searchDuration = System.currentTimeMillis() - searchStartTime;
        logger.info("PERF: clickSearch took {} ms", searchDuration);

        long totalDuration = System.currentTimeMillis() - stepStartTime;
        logger.info("PERF: ========== TOTAL SEARCH CRITERIA STEP: {} ms ==========", totalDuration);
        logger.info("  Init: {} ms, Maximise: {}, Parse: {} ms, Apply: {} ms, Search: {} ms",
                initTime, "N/A", parseDuration, applyDuration, searchDuration);
    }

    @When("^I apply the following filters on Transaction Worklist Page:$")
    public void iApplyTheFollowingFiltersTransactionWorklist(DataTable dataTable) {
        final long stepStartTime = System.currentTimeMillis();
        logger.info("Step Definition: Starting applyFiltersToTransactionWorklist");

        // First ensure Message Id column is visible
        long columnStartTime = System.currentTimeMillis();
        try {
            iAddTheColumnToTheResultSectionOnTransactionWorklistIfNotVisible("Message Id");
            long columnDuration = System.currentTimeMillis() - columnStartTime;
            logger.info("PERF: Ensure Message Id column visible took {} ms", columnDuration);
        } catch (Exception e) {
            logger.warn("Could not ensure Message Id column visibility: {}", e.getMessage());
            long columnDuration = System.currentTimeMillis() - columnStartTime;
            logger.info("PERF: Ensure Message Id column visible took {} ms (with error)", columnDuration);
        }

        long initStartTime = System.currentTimeMillis();
        final List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        long parseDuration = System.currentTimeMillis() - initStartTime;
        logger.info("PERF: dataTable parsing took {} ms", parseDuration);

        long pageInitTime = System.currentTimeMillis();
        transactionWorklistPage = TransactionWorklistPage.initTransactionWorklistPage();
        long pageInitDuration = System.currentTimeMillis() - pageInitTime;
        logger.info("PERF: TransactionWorklistPage.init took {} ms", pageInitDuration);

        long filterStartTime = System.currentTimeMillis();
        transactionWorklistPage.applyFiltersToTransactionWorklist(list);
        long filterDuration = System.currentTimeMillis() - filterStartTime;
        logger.info("PERF: applyFiltersToTransactionWorklist took {} ms", filterDuration);

        long totalDuration = System.currentTimeMillis() - stepStartTime;
        logger.info("PERF: ========== TOTAL FILTERS STEP: {} ms ==========", totalDuration);
        logger.info("  Column Check: {} ms, Parse: {} ms, PageInit: {} ms, Filters: {} ms",
                System.currentTimeMillis() - columnStartTime, parseDuration, pageInitDuration, filterDuration);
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

    @Then("^I double-check if the \"(.*)\" column can be added and deleted from Transaction Worklist page$")
    public void iDoubleCheckIfTheColumnCanBeAddedAndDeletedFromTransactionWorklist(String column) {
        transactionWorklistPage = TransactionWorklistPage.initTransactionWorklistPage();
        transactionWorklistPage.selectColumnToBeVisible(column);
        assertThat(transactionWorklistPage.isColumnVisible(column)).isTrue();
        transactionWorklistPage.selectColumnToBeInvisible(column);
        assertThat(transactionWorklistPage.isColumnVisible(column)).isFalse();
    }

    @Then("^I add the \"(.*)\" column to the result section on all alerts$")
    public void iAddTheColumnToTheResultSectionOnAllAlerts(String column) {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.selectColumnToBeVisible(column);
        assertThat(allAlertsPage.isColumnVisible(column)).isTrue();
    }

    @Then("^I add the \"(.*)\" column to the result section on Transaction Worklist if not visible$")
    public void iAddTheColumnToTheResultSectionOnTransactionWorklistIfNotVisible(String column) {
        final long startTime = System.currentTimeMillis();
        transactionWorklistPage = TransactionWorklistPage.initTransactionWorklistPage();

        // Check visibility
        boolean isVisible = transactionWorklistPage.isColumnVisible(column);
        if (!isVisible) {
            logger.info("[addColumnIfNotVisible] Column '{}' not visible, attempting to add it", column);
            transactionWorklistPage.selectColumnToBeVisible(column);
            
            // After making the column visible, wait a bit for the DOM to update
            // then retry visibility checks with backoff
            int maxRetries = 3;
            int retryDelayMs = 100;
            
            for (int attempt = 1; attempt <= maxRetries; attempt++) {
                try {
                    Thread.sleep(retryDelayMs);
                    if (transactionWorklistPage.isColumnVisible(column)) {
                        isVisible = true;
                        logger.info("[addColumnIfNotVisible] Column '{}' found visible on attempt {}", column, attempt);
                        break;
                    }
                    logger.debug("[addColumnIfNotVisible] Column '{}' still not visible, retrying... (attempt {})", column, attempt);
                    retryDelayMs *= 2; // exponential backoff
                } catch (InterruptedException e) {
                    Thread.currentThread().interrupt();
                    logger.warn("[addColumnIfNotVisible] Thread interrupted during visibility check");
                }
            }
        }

        // Final verification
        if (!isVisible) {
            long elapsedMs = System.currentTimeMillis() - startTime;
            throw new AssertionError("Column '" + column + "' is not visible after " + elapsedMs + "ms");
        }
        
        long elapsedMs = System.currentTimeMillis() - startTime;
        logger.info("[addColumnIfNotVisible] Column '{}' verified visible (confirmed in {} ms total)", column, elapsedMs);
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

    @When("^I open first Alert on Transaction Worklist Page$")
    public void iOpenFirstAlertOnTransactionWorklistPage() {
        transactionWorklistPage.openFirstAlert();
    }

    @When("^I open first Alert on Recorded Match Exclusions Page$")
    public void iOpenFirstAlertOnRecordedMatchExclusionsPage() {
        MatchExclusionPage matchExclusionPage = MatchExclusionPage.initMatchExclusionPage();
        matchExclusionPage.openFirstAlert();
    }

    @When("^I open Alert number \"(.*)\" on Transaction Worklist Page$")
    public void iOpenAlertNumberOnTransactionWorklistPage(String alertNumber) {
        transactionWorklistPage = TransactionWorklistPage.initTransactionWorklistPage();
        transactionWorklistPage.openAlert(alertNumber);
    }

    @When("^I open Alert number \"(.*)\" on Associated Alerts Page$")
    public void iOpenAlertNumberOnAssociatedAlertsPage(String alertNumber) {
        associatedAlertsPage = AssociatedAlertsPage.initAssociatedAlertsPage();
        try {
            associatedAlertsPage.openAlertByRow(Integer.parseInt(alertNumber.trim()));
        } catch (NumberFormatException e) {
            throw new AssertionError("Invalid alert number on Associated Alerts Page: '" + alertNumber + "'", e);
        }
    }

    @When("^I open Alert with \"(.*)\" value in Detection Check column$")
    public void iOpenAlertWithValueInDetectionCheckColumn(String detectionCheck) {
        associatedAlertsPage = AssociatedAlertsPage.initAssociatedAlertsPage();
        associatedAlertsPage.openAlertByDetectionCheck(detectionCheck);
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

    @When("^I am clicking on Assign To Me text to assign Case on All Cases Page$")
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

    @When("^I select the second available alert on All Alerts Page$")
    public void iSelectTheSecondAvailableAlertOnAllAlertsPage() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.selectSecondAvailableAlert();
    }

    @When("^I will remember First Available Alert Id on All Alerts Page$")
    public void iWillRememberFirstAvailableAlertIdOnAllAlertsPage() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        String firstAlertId = allAlertsPage.getFirstAvailableAlertId();
        ScenarioDataContainer.getInstance().putValue("FIRST_ALERT_ID", firstAlertId);
    }

    @When("I select multiple checkboxes and remember alert ids on the All Alerts Page")
    public void iSelectMultipleCheckboxesAndRememberAlertIds() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.selectFirstNotLockedAlertCheckbox();
        allAlertsPage.selectSecondNotLockedAlertCheckbox();
        String firstId = allAlertsPage.scenarioDataContainer.getValue("firstAvailableNotLockedAlertId");
        String secondId = allAlertsPage.scenarioDataContainer.getValue("secondAvailableNotLockedAlertId");
        System.out.println("Selected alert IDs: " + firstId + ", " + secondId);
    }

    @When("I select checkboxes for alerts with values in column {string} and remember their ids")
    public void iSelectCheckboxesForAlertsAndRememberIds(String columnClass, List<String> cellValues) {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.selectCheckboxesForAlertsAndRememberIds(columnClass, cellValues);
    }

    @When("^I will remember Second Available Alert Id on All Alerts Page$")
    public void iWillRememberSecondAvailableAlertIdOnAllAlertsPage() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        String secondAlertId = allAlertsPage.getSecondAvailableAlertId();
        ScenarioDataContainer.getInstance().putValue("SECOND_ALERT_ID", secondAlertId);
    }

    @When("^I select the first not locked alert on All Alerts Page$")
    public void iSelectTheFirstNotLockedAlertOnAllAlertsPage() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.openFirstNotLockedAlert();
    }

    @When("^I 'Assign to me' the first not locked alert on All Alerts Page$")
    public void iAssigntoMeTheFirstNotLockedAlertOnAllAlertsPage() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.assignFirstUnlockedAlertToMe();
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
        final long startTime = System.currentTimeMillis();
        logger.info("Step Definition: Starting filter by column '{}' with value '{}'", columnName, filterValue);

        Utils utils = new Utils();
        utils.filterResultsByColumnAndValue(columnName, filterValue);

        long totalDuration = System.currentTimeMillis() - startTime;
        logger.info("Step Definition: Filter operation completed in {} ms", totalDuration);
    }

    @When("^I clear filtering in \"(.*)\" column$")
    public void iClearResultsByColumnWithValue(String columnName) {
        Utils utils = new Utils();
        utils.clearFilterByColumn(columnName);
    }

    @When("^I filter results by following criteria$")
    public void iFilterResultsByFollowingCriteria(DataTable dataTable) {
        List<Map<String, String>> criteria = dataTable.asMaps(String.class, String.class);
        Utils utils = new Utils();
        for (Map<String, String> row : criteria) {
            String field = row.get("column");
            String value = row.get("value");
            if ("remembered".equalsIgnoreCase(value)) {
                value = scenarioDataContainer.getValue(field);
            }
            utils.filterResultsByColumnAndValue(field, value);
        }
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
        assertWithMessage("ERROR INFO: Newly added note not found").that(
                alertDetailsManualPage.isCorrectNotePresent()).isTrue();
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
        allCasesPage.clickSearch();
    }

    @When("^I wait for case to be unlocked on Minor Group Details Page$")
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

    @When("^I am searching for an alert with a remembered id on Query Team Alerts Page$")
    public void iAmSearchingForAnAlertWithARememberedIdOnQueryTeamPage() {
        queryTeamAlertsPage = QueryTeamAlertsPage.initQueryTeamAlertsPage();
        queryTeamAlertsPage.fillAlertIdFieldWithRememberedValue();
        queryTeamAlertsPage.clickSearch();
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

    @When("I search remembered Alert on All Alerts Page")
    public void iSearchRememberedAlertOnAllAlertsPage() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.searchRememberedAlert();
        allAlertsPage.clickSearch();
    }

    @When("I search remembered Alert number {int} on All Alerts Page")
    public void iSearchRememberedAlertNumberOnAllAlertsPage(int alertIndex) {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.searchRememberedAlertByIndex(alertIndex);
        allAlertsPage.clickSearch();
    }

    @When("I search remembered Alert by Message ID on All Alerts Page")
    public void iSearchRememberedMessageIdOnAllAlertsPage() throws Throwable {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.resetResultView();
        allAlertsPage.iMaximiseLinkedToSection();
        allAlertsPage.searchRememberedAlertByMessageId();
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
        alertDetailsManualPage.clickLinkAccountToAlertArrow();
        alertDetailsManualPage.findAccountByName("%A%");
        alertDetailsManualPage.getFirstAvailableAccountNumber();
        alertDetailsManualPage.selectFirstAvailableAccount();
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
        alertDetailsManualPage.unlinkFirstAvailableRecord();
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
        assertThat(alertDetailsManualPage.isRememberedTransactionPresent()).isFalse();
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
        alertDetailsManualPage.getAlertIdFromMainContent();
    }

    @When("^I get Message ID from main content on Alert Details Page$")
    public void iGetMessageIdFromMainContentOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.makeSureThatAlertDetailsAreDisplayed();
        alertDetailsManualPage.getMessageIdFromMainContent();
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
        alertDetailsManualPage.selectWlmAlertKeyAction(keyAction);
    }

    @When("I select key action {string} on AML Alert Details Page")
    public void iSelectKeyActionOnAmlAlertDetailsPage(String keyAction) {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.selectKeyActionAml(keyAction);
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

    @Then("I assert that no Validation Error message is visible on All Alerts Page")
    public void iAssertThatNoValidationErrorMessageIsVisibleOnAllAlertsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        assertThat(alertDetailsManualPage.isAnyErrorMsgPresent()).isTrue();
    }

    @Then("I assert that Error message {string} is visible on Alert Details Page")
    public void iAssertThatErrorMessageIsVisibleOnAlertDetailsPage(String message) {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        assertThat(alertDetailsManualPage.isErrorMsgPresent(message)).isTrue();
    }

    @Then("I assert that no Error message is visible on Alert Details Page")
    public void iAssertThatNoErrorMessageIsVisibleOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        assertThat(alertDetailsManualPage.isAnyErrorMsgPresent()).isFalse();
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

    @When("I click on Assign To Me link on the All Alerts Page for not locked alert")
    public void iClickOnNotLockedAssignToMeButtonOnTheAllAlertsPage() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.selectAssignToMeLink();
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

    @When("I select the first Wlm Alert on the Query Alerts Search Page")
    public void iSelectTheFirstNotLockedWlmAlertOnTheQueryAlertsSearchPage() {
        queryTeamAlertsPage = QueryTeamAlertsPage.initQueryTeamAlertsPage();
        queryTeamAlertsPage.selectAlert();
    }

    @When("^I search for the remembered transaction ID in the Message Id field on Query Team Alerts Page$")
    public void searchForRememberedTransactionIdInMessageIdQueryTeamAlertsPage() {
        queryTeamAlertsPage.insertRememberedTransactionIdIntoMessageId();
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

    @Then("^I assert that button with name: \"(.*)\" is greyed out")
    public void iAssertThatSaveButtonIsGreyedOut(String buttonName) {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        assertThat(
                alertDetailsManualPage.isButtonGreyedOut(buttonName)
        ).isTrue();
    }

    @Then("^I assert that save button with id: \"(.*)\" is not greyed out")
    public void iAssertThatSaveButtonIsNotGreyedOut(String id) {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        assertThat(
                alertDetailsManualPage.isButtonGreyedOut(id)
        ).isFalse();
    }

    @When("^I open first Active Transaction on Transaction Worklist Page$")
    public void iOpenFirstTransactionOnTransactionWorklistPage() {
        TransactionWorklistPage transactionWorklistPage = new TransactionWorklistPage();
        transactionWorklistPage.openTransactionNew();
    }

    @When("^I get first available Transactions Id on Transaction Worklist Page$")
    public void iGetFirstAvailableTransactionsIdOnTransactionWorklistPage() {
        TransactionWorklistPage transactionWorklistPage = TransactionWorklistPage.initTransactionWorklistPage();
        transactionWorklistPage.getFirstAvailableTransactionId();
    }

    @When("^I search remembered transaction ID on Transaction Secondary Status Page$")
    public void iSearchRememberedTransactionIdOnTransactionSecondaryStatusPage() {
        transactionSecondaryStatusPage = TransactionSecondaryStatusPage.initTransactionSecondaryStatusPage();
        transactionSecondaryStatusPage.searchByRememberedTransactionId();
    }

    @When("^I open first Active Transaction on Transaction Secondary Status Page$")
    public void iOpenFirstActiveTransactionOnTransactionSecondaryStatusPage() {
        transactionSecondaryStatusPage = TransactionSecondaryStatusPage.initTransactionSecondaryStatusPage();
        transactionSecondaryStatusPage.openFirstAssociatedAlerts();
    }

    @Then("^I assert that remembered transaction secondary status is \"(.*)\" on Transaction Secondary Status Page$")
    public void iAssertThatRememberedTransactionSecondaryStatusIsOnTransactionSecondaryStatusPage(String expectedStatus) {
        transactionSecondaryStatusPage = TransactionSecondaryStatusPage.initTransactionSecondaryStatusPage();
        assertWithMessage("Transaction secondary status for the remembered transaction did not match")
                .that(transactionSecondaryStatusPage.isStatusPresentForRememberedTransaction(expectedStatus))
                .isTrue();
    }

    @Then("^I assert that Transaction Secondary Status for Compliance and Payment Ops Domains is \"(.*)\" on Transaction Secondary Status Page$")
    public void iAssertThatRememberedTransactionSecondaryStatusForCompliancePaymentOpsDomainsIsOnTransactionSecondaryStatusPage(String expectedStatus) {
        transactionSecondaryStatusPage = TransactionSecondaryStatusPage.initTransactionSecondaryStatusPage();
        assertWithMessage("Transaction secondary status (Compliance and Payment Ops Domains) "
                + "for the remembered transaction did not match")
                .that(transactionSecondaryStatusPage.isCompOpsStatusPresentForRememberedTransaction(expectedStatus))
                .isTrue();
    }


    @When("^I should see \"(.*)\" in the \"(.*)\" column$")
    public void iShouldSeeValueInColumn(String expectedValue, String columnName) {
        Utils utils = new Utils();
        boolean isPresent = utils.isColumnValuePresent(columnName, expectedValue);
        Assert.assertTrue(isPresent, "Expected to find value '" + expectedValue + "' in column '" + columnName + "', but did not.");
    }

    @When("I execute New To Reject workflow {int} times with:")
    public void iExecuteNewToRejectWorkflowNTimesWith(int count, DataTable dataTable) {
        Map<String, String> row = dataTable.asMaps().get(0);
        String investigatorGroup = row.get("Alert Domain Investigator Group");
        String supervisorGroup = row.get("Alert Domain Supervisor Group");

        List<Map<String, String>> criteria = AllAlertsPage.buildNewToRejectSearchCriteria(
                row.get("Alert Domain"), row.get("dataSource"));

        for (int i = 0; i < count; i++) {
            logger.info("New To Reject workflow - iteration {}/{}", i + 1, count);
            alertDetailsManualPage = AllAlertsPage.findUnlockedNewAlert(criteria, i == 0, i + 1);
            alertDetailsManualPage.executeNewToRejectActions(investigatorGroup, supervisorGroup, i + 1);
            logger.info("New To Reject workflow - iteration {}/{} PASSED", i + 1, count);
            if (i < count - 1) {
                alertDetailsManualPage.comeBackToAllAlertsPage();
            }
        }
    }

    @When("I execute New To Reject workflow {int} times for the stored Alert Identifiers")
    public void iExecuteNewToRejectWorkflowForStoredAlertIdentifiers(int times) {
        runNewToRejectForStoredAlertIdentifiers(times);
    }

    @When("I execute New To Reject workflow for all the stored Alert Identifiers")
    public void iExecuteNewToRejectWorkflowForAllStoredAlertIdentifiers() {
        // 0 (or any non-positive value) means: process every stored Alert Identifier.
        runNewToRejectForStoredAlertIdentifiers(0);
    }

    private void runNewToRejectForStoredAlertIdentifiers(int times) {
        List<String> alertIdentifiers = scenarioDataContainer.getList("alertIdentifiers");
        if (alertIdentifiers == null || alertIdentifiers.isEmpty()) {
            throw new IllegalStateException("No stored Alert Identifiers found. "
                    + "Run the 'I execute SQL query from file ... and store the Alert Identifiers' step first.");
        }

        int available = alertIdentifiers.size();
        // times <= 0 means "process all available alerts" (effectively unlimited).
        int total = (times <= 0) ? available : Math.min(times, available);
        if (times > available) {
            logger.warn("Requested {} executions but only {} Alert Identifiers are available. "
                    + "Processing all {} available alerts.", times, available, available);
        }

        for (int i = 0; i < total; i++) {
            String alertId = alertIdentifiers.get(i);
            logger.info("New To Reject workflow - Alert Identifier '{}' ({}/{})", alertId, i + 1, total);

            List<Map<String, String>> criteria = AllAlertsPage.buildRejectSearchCriteriaByAlertId(alertId);
            alertDetailsManualPage = AllAlertsPage.findUnlockedNewAlert(criteria, i == 0, i + 1);
            // Groups are auto-selected per alert domain / key action (first available group in the dropdown).
            alertDetailsManualPage.executeNewToRejectActions(null, null, i + 1);

            logger.info("New To Reject workflow - Alert Identifier '{}' ({}/{}) PASSED", alertId, i + 1, total);
            if (i < total - 1) {
                alertDetailsManualPage.comeBackToAllAlertsPage();
            }
        }
    }

    @When("I execute SQL query from file {string} from SVN and run New To Reject workflow looping {int} times")
    public void iLoopSqlQueryAndNewToRejectWorkflow(String fileName, int maxLoops) {
        int batch = 0;
        int totalProcessed = 0;
        List<String> previousBatch = null;

        // maxLoops <= 0 means: keep looping until the query returns no more alerts (whole pool).
        while (maxLoops <= 0 || batch < maxLoops) {
            batch++;
            List<String> alertIdentifiers = fetchAlertIdentifiersFromSqlFile(fileName);

            if (alertIdentifiers.isEmpty()) {
                logger.info("Loop finished: query '{}' returned no more alerts after {} batch(es), "
                        + "{} alert(s) processed in total.", fileName, batch - 1, totalProcessed);
                break;
            }

            // Safety guard: if the query keeps returning exactly the same alerts, the workflow is not
            // moving them out of the result set - stop to avoid an infinite loop.
            if (alertIdentifiers.equals(previousBatch)) {
                logger.warn("Loop stopped: query '{}' returned the same {} alert(s) as the previous batch, "
                        + "which means no progress was made. Processed {} alert(s) in total.",
                        fileName, alertIdentifiers.size(), totalProcessed);
                break;
            }
            previousBatch = alertIdentifiers;

            logger.info("Batch {}{}: fetched {} Alert Identifier(s) from '{}'",
                    batch, (maxLoops > 0 ? "/" + maxLoops : ""), alertIdentifiers.size(), fileName);

            for (int i = 0; i < alertIdentifiers.size(); i++) {
                String alertId = alertIdentifiers.get(i);
                totalProcessed++;
                logger.info("Batch {} - New To Reject workflow for Alert Identifier '{}' "
                        + "({}/{} in this batch, {} total)",
                        batch, alertId, i + 1, alertIdentifiers.size(), totalProcessed);

                List<Map<String, String>> criteria = AllAlertsPage.buildRejectSearchCriteriaByAlertId(alertId);
                alertDetailsManualPage = AllAlertsPage.findUnlockedNewAlert(criteria, i == 0, totalProcessed);
                // Groups are auto-selected per alert domain / key action (first available group in the dropdown).
                alertDetailsManualPage.executeNewToRejectActions(null, null, totalProcessed);
                // Always return to All Alerts so the next search (or the next query batch) starts cleanly.
                alertDetailsManualPage.comeBackToAllAlertsPage();
            }
        }
    }

    private List<String> fetchAlertIdentifiersFromSqlFile(String fileName) {
        String sqlQuery = svnClient.getFileContentFromSvnRepository(Config.getSvnSqlFilesDirectory(), fileName);
        if (sqlQuery == null || sqlQuery.trim().isEmpty()) {
            throw new IllegalArgumentException("SQL file '" + fileName
                    + "' is empty or null. Please provide a valid SELECT query.");
        }

        // Oracle JDBC executeQuery() does not accept a trailing semicolon (ORA-00933),
        // so strip any trailing semicolons / whitespace before running the query.
        sqlQuery = sqlQuery.trim();
        while (sqlQuery.endsWith(";")) {
            sqlQuery = sqlQuery.substring(0, sqlQuery.length() - 1).trim();
        }

        netRevealDatabase.loadQueryResultSet(sqlQuery);
        List<String> alertIdentifiers = netRevealDatabase.getSingleColumnValuesFromResultSet("ALERT_IDENTIFIER");
        if (alertIdentifiers == null) {
            return new java.util.ArrayList<>();
        }

        // Keep the latest batch available for any subsequent step that relies on the stored list.
        scenarioDataContainer.putList("alertIdentifiers", alertIdentifiers);
        return alertIdentifiers;
    }

    @When("I execute New To Release workflow {int} times with:")
    public void iExecuteNewToReleaseWorkflowNTimesWith(int count, DataTable dataTable) {
        Map<String, String> row = dataTable.asMaps().get(0);
        String investigatorGroup = row.get("Alert Domain Investigator Group");
        String supervisorGroup = row.get("Alert Domain Supervisor Group");

        List<Map<String, String>> criteria = AllAlertsPage.buildNewToReleaseSearchCriteria(
                row.get("Alert Domain"), row.get("dataSource"));

        for (int i = 0; i < count; i++) {
            logger.info("New To Release workflow - iteration {}/{}", i + 1, count);
            alertDetailsManualPage = AllAlertsPage.findUnlockedNewAlert(criteria, i == 0, i + 1);
            alertDetailsManualPage.executeNewToReleaseActions(investigatorGroup, supervisorGroup, i + 1);
            logger.info("New To Release workflow - iteration {}/{} PASSED", i + 1, count);
            if (i < count - 1) {
                alertDetailsManualPage.comeBackToAllAlertsPage();
            }
        }
    }

    @Then("^I see value: \"([^\"]*)\" in column: \"([^\"]*)\" in row: \"([^\"]*)\" in section name: \"(All Transactions|Active Transactions)\" on Transaction Worklist Page$")
    public void iSeeValueInColumnInRowInTransactionWorklistSection(String expectedValue, String columnName, String rowNumber, String sectionName) {
        transactionWorklistPage = TransactionWorklistPage.initTransactionWorklistPage();
        transactionWorklistPage.verifyValueInColumnAndRow(expectedValue, columnName, Integer.parseInt(rowNumber), sectionName);
    }
}

