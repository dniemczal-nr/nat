package com.netreveal.glue;

import com.netreveal.support.*;
import com.netreveal.support.helperRecords.Orgunit;
import com.util.Config;
import io.cucumber.datatable.DataTable;
import io.cucumber.java.en.Given;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;

import java.io.File;
import java.io.IOException;
import java.sql.SQLException;
import java.util.HashSet;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

import static com.google.common.truth.Truth.*;

public class DatabaseStepDefs {
    private ScenarioDataContainer scenarioDataContainer = ScenarioDataContainer.getInstance();
    private DatabaseDataHandler databaseDataHandler = DatabaseDataHandler.getInstance();
    private TestDataHandler testDataHandler = TestDataHandler.getInstance();
    private Utils utils = new Utils();
    private final Logger logger = LogManager.getLogger(this);

    @Given("I get and store NetReveal users data from DB")
    public void iGetAndStoreNetRevealUsersDataFromDb() {
        databaseDataHandler.storeAllUsersData();
    }

    @Given("I get and store example WLM alerts from DB")
    public void iGetAndStoreExampleWlmAlertsFromDb() {
        databaseDataHandler.storeExampleWlmAlertsData();
    }

    @When("I get and store payment data from DB for \"(.*)\"$")
    public void iGetAndStorePaymentDataFromDB(String query) throws SQLException {
        databaseDataHandler.getPaymentsResults(query);
    }

    @When("I get and validate payment data from DB for {string} and {string} with {string} {string} is {string}")
    public void iGetAndValidatePaymentDataFromDBForAndWithIs(String tableName, String ColumnName, String FilterColumn, String FilterColumnValue,String ExpectedValue) throws SQLException {
        String randomnumber = scenarioDataContainer.getValue("caasResponseInfo").split("-")[0];
        databaseDataHandler.validatePaymentsResults(tableName, ColumnName,FilterColumn,FilterColumnValue.replace("[RND]",randomnumber),ExpectedValue);
    }

    @When("I search in DB and store an AlertCheckEntry Id that meets the following conditions:")
    public void iSearchInDbAndStoreAlertsThatMeetsTheFollowingConditions(DataTable dataTable) {
        List<Map<String, String>> listOfConditionMaps = dataTable.asMaps(String.class, String.class);
        databaseDataHandler.getAndStoreWlmAlertIdThatMeetsConditions(listOfConditionMaps);
    }

    @When("I get from DB and store alerts that have just been generated from RT messages")
    public void iGetFromDbAndStoreListOfAlertsThatHaveJustBeenGeneratedFromRtMessages() {
        testDataHandler.getAndStoreListOfAtTransactionGroupIdsFromResponseInfo();
        databaseDataHandler.getFromDbAndStoreAlertsFromAtTransactionGroupIdList(
                scenarioDataContainer.getList("atTransactionGroupIdList"));
    }

    @Then("I assert that alert is generated based on file AmlDetection_positive.csv")
    public void iAssertThatAlertIsGeneratedBasedOnFileAmlDetectionPositiveCsv() throws IOException {
        databaseDataHandler.checkNumberOfGeneratedAlertsForSmbdForPositiveScenarios();
    }

    @When("I get from DB and store alerts that have just been generated from stored batchwatch "
            + "CUSTOMERS file data")
    public void iGetFromDbAndStoreListOfAlertsThatHaveJustBeenGeneratedFromStoredBatchwatchCustomersFileData() {
        databaseDataHandler.getFromDbAndStoreAlertsDataGeneratedInBatchwatchProcessAfterDate(
                testDataHandler.getListOfCustomersIdsFromStoredBatchwatchCustomersFile(), testDataHandler.readLocalFile(
                        Config.getBatchwatchCustomerTestFilesPath() + File.separator
                                + "lastBatchwatchCustomersPutDate.txt"));
    }

    @When("I get from DB and store {string} alerts generated from remembered CUSTOMERS file after date from {string} "
            + "file located in {string} test files directory")
    public void iGetFromDbAndStoreAlertsGeneratedFromRememberedCustomerFileAfterDateFromFileLocatedInTestFilesDirectory(
            String fullOrDelta,
            String saveDateFileName,
            String saveDateFileSource) {
        String saveDateFileSourcePath = testDataHandler.getSpecifiedTestFilesLocalPath(saveDateFileSource);
        String fileName = scenarioDataContainer.getValue("rememberedFileName");
        databaseDataHandler.getFromDbAndStoreAlertsDataGeneratedInBatchProcessAfterDate(
                testDataHandler.getListOfCustomersIdsFromCustomersFile(fileName), testDataHandler.readLocalFile(
                        saveDateFileSourcePath + File.separator + saveDateFileName), fullOrDelta);
    }

    @When("I check if any alerts associated with remembered CustomersIds list still exist in DB")
    public void iGetFromDbAndStoreListOfAlertsAssociatedWithRememberedCustomersIdsListThatHaveEverBeenGenerated() {
        databaseDataHandler.getFromDbAndStoreAlertsDataGeneratedInBatchProcessAfterDate(
                scenarioDataContainer.getList("rememberedList"), "1999-09-09", "delta");
        if (scenarioDataContainer.getAlertCheckEntries().size() > 0) {
            scenarioDataContainer.putValue("doOldAlertsExists", "yes");
        } else {
            scenarioDataContainer.putValue("doOldAlertsExists", "no");
        }
    }

    @Then("I assert that CUSTOMERS required for BATCHWATCH processing exist in DB")
    public void iAssertThatCustomersRequiredForBatchwatchProcessingExistInDb() {
        List<String> customerIdsToFindInDb = testDataHandler.getListOfCustomersIdsFromStoredBatchwatchCustomersFile();
        boolean doExpectedCustomersExistInDb = databaseDataHandler.doExpectedCustomersExistInDb(customerIdsToFindInDb);
        assertWithMessage(scenarioDataContainer.getTestFinalMessage()).that(doExpectedCustomersExistInDb).isTrue();
    }

    @When("I get and store the date of the last QA build from the DB")
    public void iGetFromDbAndStoreTheDateOfTheLastQaBuildFromDb() {
        String date = databaseDataHandler.getDateTimeOfLastQaBuild().substring(0, 16);
        scenarioDataContainer.putValue("dateOfLastQaBuild", date);
    }

    @Then("I check if risk was scored in accordance with Risk Model for customers from {string} CddDetection.csv file")
    public void iCheckIfRiskWasScoredInAccordanceWithRiskModelForCustomersFromCddDetectionCsvFile(String inputType)
            throws IOException {
        databaseDataHandler.checkIfRiskModelWasAssignedCorrectly(inputType);
    }

    @Then("I check if generation of CDD alerts is in accordance with Risk Model for customers from "
            + "{string} CddDetection.csv file")
    public void iCheckIfGenerationOfCddAlertsIsInAccordanceWithRiskModelForCustomersFromCddDetectionCsvFile(
            String inputType) throws IOException {
        databaseDataHandler.checkIfAlertGenerationIsConsistentWithGenerateAlertFlag(inputType);
    }

    @Then("I check if CDD alert was created with correct domain using {string} CddDetection.csv file")
    public void iCheckIfCddAlertWasCreatedWithCorrectDomainUsingCddDetectionCsvFile(String inputType)
            throws IOException {
        databaseDataHandler.checkIfCddAlertWasGeneratedWithCorrectDomain(inputType);
    }

    @When("I get list of customers with generated CDD alerts")
    public void iGetListOfCustomersWithGeneratedCddAlerts() throws IOException {
        databaseDataHandler.addCustomerToListOfCustomersWithCddAlertsList();
    }

    @Then("I check AML detections amount with file {string}")
    public void iCheckAmlDetectionsAmountWithFile(String fileName) throws IOException {
        databaseDataHandler.checkDetectionsAmount(fileName);
    }

    @Then("I assert that there are at least one transaction in file {string}")
    public void iAssertThatThereAreAtLeastOneTransactionForScenarioNameWithVariant(String fileName) throws IOException {
        databaseDataHandler.checkTransactionsAmountForScenarioNameAndVariant(fileName);
    }

    @Then("I assert that alert is generated based on file {string}")
    public void iAssertThatAlertIsGeneratedBasedOnFile(String fileName) throws IOException {
        databaseDataHandler.checkNumberOfGeneratedAlertsForSmbd(fileName);
    }

    @Then("I assert that alert is not generated for scenario name {string} with variant {string} and customer")
    public void iAssertThatAlertIsNotGeneratedForScenarioNameWithVariantAndCustomer(String scenarioName,
                                                                                    String scenarioVariant) {
        //alert_header table
        assertThat(databaseDataHandler
                .getNumberOfAlertsGeneratedAndLinkedToACustomerForScenarioNameAndVariantOnlyFromLastSmbdRun(
                        scenarioName, scenarioVariant)).isEqualTo(0);
    }

    @Then("^I assert that data source check \"(.*)\" is active$")
    public void iAssertThatDataSourceCheckIsActive(String checkName) {
        assertThat(databaseDataHandler.checkIfGivenDataSourceCheckExistInDbAndItIsActive(checkName))
                .isEqualTo(1);
    }

    @Then("^I assert that data source check \"(.*)\" is inactive$")
    public void iAssertThatDataSourceCheckIsInactive(String checkName) {
        assertThat(databaseDataHandler.checkIfGivenDataSourceCheckExistInDbAndItIsActive(checkName))
                .isEqualTo(0);
    }

    @When("I change ww_latest_action_timestamp for closed alert for dpa purposes and set year {int}")
    public void iChangeWwLatestActionTimestampForClosedAlertForDpaPurposesAndSetYear(int year) {
        databaseDataHandler.updateWwLatestActionTimestampForClosedAlert(year);
    }

    @When("I change last_updated_timestamp for deleted associated party for dpa purposes and set year {int}")
    public void iChangeLastUpdatedTimestampForDeletedAssociatedPartyForDpaPurposesAndSetYear(int year) {
        databaseDataHandler.updateLastUpdatedTimestampForDeletedAssociatedParty(year);
    }

    @When("I change closed_timestamp for closed case for dpa purposes and set year {int}")
    public void iChangeClosedTimestampForClosedCaseForDpaPurposesAndSetYear(int year) {
        databaseDataHandler.updateClosedTimestampForClosedCase(year);
    }

    @When("I change latest_action_timestamp for Notification for dpa purposes and set year {int}")
    public void iChangeLatestActionTimestampForNotificationForDpaPurposes(int year) {
        databaseDataHandler.updateLatestActionTimestampForDeletedNotification(year);
    }

    @Then("I assert that there are records to remove for DPA for table {string}")
    public void iAssertThatThereAreRecordsToRemoveForDpaForTable(String tableName) {
        assertThat(databaseDataHandler.checkNumberOfRecordsForDpa(tableName)).isGreaterThan(0);
    }

    @Then("I assert that all records are successfully removed after DPA for table {string}")
    public void iAssertThatAllRecordsAreSuccessfullyRemovedAfterDpaForTable(String tableName) {
        assertThat(databaseDataHandler.checkNumberOfRecordsForDpa(tableName)).isEqualTo(0);
    }

    @When("I change latest_action_timestamp for Task for dpa purposes and set year {int}")
    public void iChangeLatestActionTimestampForTaskForDpaPurposes(int year) {
        databaseDataHandler.updateLatestActionTimestampForDeletedTask(year);
    }

    @When("I change closed_timestamp for closed minor group for dpa purposes and set year {int}")
    public void iChangeClosedTimestampForClosedMinorGroupForDpaPurposesAndSetYear(int year) {
        databaseDataHandler.updateClosedTimestampForClosedMinorGroup(year);
    }

    @Given("I check if there are no undeleted calendar signals to proceed batch processing")
    public void iCheckIfThereAreNoUndeletedCalendarSignalsToProceedBatchProcessing() {
        assertThat(databaseDataHandler.getNumberUndeletedCalendarSignals()).isEqualTo(0);
    }

    @Then("I assert that aml alerts have correct alert text")
    public void iAssertThatAmlAlertsHaveCorrectAlertText() throws IOException {
        //alert_header table
        databaseDataHandler.compareActualAlertTextWithAlertTextFromAmlDetectionPositiveFile();
    }

    @When("I run smbd using database with start timestamp {string} and end timestamp {string} and processName {string}")
    public void iRunSmbdUsingDatabaseWithStartTimestampAndEndTimestampAndProcessName(String startTimestamp, String endTimestamp, String processName) {
        databaseDataHandler.runSmbdUsingDatabaseProvidingStartTimestampEndTimestampAndProcessName(startTimestamp,
                endTimestamp, processName);
    }

    @Then("I assert that smbd run without any errors")
    public void iAssertThatSmbdRunWithoutAnyErrors() {
        assertThat(databaseDataHandler.getNotSuccessfulSmbdRecords()).isEqualTo(0);
    }

    @Given("I assert that WORLDCHECK WATCHLIST has already been imported after the last QA build")
    public void iAssertThatWorldcheckWatchlistHasAlreadyBeenImportedAfterTheLastQaBuild() {
        String qaBuildDate = databaseDataHandler.getDateTimeOfLastQaBuild().substring(0, 16);
        String watchlistImportDate = databaseDataHandler.getLastDateTimeWorldcheckWatchlistWasPut().substring(0, 16);
        boolean result = utils.compareTwoStringDates(watchlistImportDate, "yyyy-MM-dd hh:mm",
                qaBuildDate, "yyyy-MM-dd hh:mm") > 0;
        assertWithMessage("There is no WORLDCHECK list that was imported after last QA build.")
                .that(result).isTrue();
    }

    @When("I check & store CURRENTDAY date in NetReveal DB")
    public void iCheckAndStoreCurrentDayDateInNetRevealDb() {
        databaseDataHandler.iCheckAndStoreCurrentDayDateInDb();
    }

    @Then("I assert that param value from batch process with name {string} is equal to endofday")
    public void iAssertThatParamValueFromBatchProcessWithNameIsEqualToEndofday(String processName) {
        assertThat(databaseDataHandler.getParamValueFromAcqGroupRunParamForGroupName(processName))
                .isEqualTo(databaseDataHandler.getEndofdayFromCalendarSignal());
    }

    //zurichonly
    @When("I run an sql script to change some flags for the purposes of screening process")
    public void iRunSqlScriptToChangeSomeFlagsForThePurposesOfBatchProcessing() {
        databaseDataHandler.changeZurichOrgUnitFlags();
    }

    @Then("I assert that data for generated Batch alert in DB is consistent with values below:")
    public void iAssertThatDataForGeneratedBatchAlertInDbIsConsistentWithValuesBelow(DataTable dataTable) {
        List<Map<String, String>> listOfValuesMaps = dataTable.asMaps(String.class, String.class);
        boolean result = testDataHandler.isExpectedAlertDataAndDataFromDbConsistent(listOfValuesMaps);
        assertWithMessage(scenarioDataContainer.getValue("finalMessage")).that(result).isTrue();
    }

    @Then("I assert that calendar_signal with name {string} has started for the currentday")
    public void iAssertThatCalendarSignalWithNameHasStartedForTheCurrentDay(String calendarSignalName) {
        assertThat(databaseDataHandler.getNumberOfCalendarSignalsWithNameForTheCurrentDay(calendarSignalName))
                .isGreaterThan(0);
    }

    @Then("I assert that calendar_signal with name {string} has not started for the currentday")
    public void iAssertThatCalendarSignalWithNameHasNotStartedForTheCurrentDay(String calendarSignalName) {
        assertThat(databaseDataHandler.getNumberOfCalendarSignalsWithNameForTheCurrentDay(calendarSignalName))
                .isEqualTo(0);
    }

    @Then("I verify data in DB for generated Batch alerts and store results")
    public void iVerifyDataInDbForGeneratedBatchAlertsAndStoreResults()
            throws Exception {
        String fileName = scenarioDataContainer.getValue("rememberedFileName");
        LinkedHashMap<String, String> result = testDataHandler.verifyDbDataOfAllGeneratedBatchAlerts(fileName);
        scenarioDataContainer.putMap(result);
    }

    @Then("I verify data in DB for generated Batchwatch alerts and store results")
    public void iVerifyDataInDbForGeneratedBatchwatchAlertsAndStoreResults()
            throws Exception {
        LinkedHashMap<String, String> result = testDataHandler.verifyDbDataOfAllGeneratedBatchwatchAlerts();
        scenarioDataContainer.putMap(result);
    }

    @Then("I assert that data for generated Batch alerts in DB is correct")
    public void iAssertThatDataForGeneratedBatchAlertInDbIsCorrect() {
        Map<String, String> result = scenarioDataContainer.getMap();
        assertWithMessage(result.get("finalMessage")).that(Boolean.parseBoolean(result.get("verificationResult")))
                .isTrue();
    }

    @Then("I assert that data for generated Batchwatch alerts from stored file data is correct in DB")
    public void iAssertThatDataForGeneratedBatchwatchAlertsFromStoredFileDataIsCorrectInDb() {
        Map<String, String> result = scenarioDataContainer.getMap();
        assertWithMessage(result.get("finalMessage")).that(Boolean.parseBoolean(result.get("verificationResult")))
                .isTrue();
    }

    @Then("^The remembered customer is present in Customers table")
    public void theRememberedCustomerIsPresentInCustomersTable() {
        databaseDataHandler = DatabaseDataHandler.getInstance();
        String query = String.format("select count(1) as customerCount from customers where customer_id = '%s'",
                CommonDataHolder.getInstance().getCustomerId());
        String result = databaseDataHandler.executeSelectStatementAndGetSpecificColumn(query, "customerCount");
        if (!result.equalsIgnoreCase("1")) {
            throw (new RuntimeException("Customer not in db, or id not unique"));
        }
    }

    @When("^I update workflow statuses to \"([^\"]*)\" for customers of \"([^\"]*)\" orgunit$")
    public void iUpdateWorkflowStatusesToForCustomersOfOrgunit(String status, String ignored) {
        String statusPrefix;
        String statusActive = StatusInformationHelper.getStatusActiveFlag(status);

        if (status.length() >= 3) {
            statusPrefix = status.substring(status.length() - 3);
        } else {
            throw new IllegalArgumentException("Status code is too short");
        }
        databaseDataHandler = DatabaseDataHandler.getInstance();
        String query1 = String.format(
                "UPDATE alert_header "
                        + "SET ww_status_id = ("
                        + "select ID from WORKFLOW_STATUSES where code = '%1$s' and deleted = 'N'"
                        + "), ww_status_code = '%1$s', "
                        + "ww_latest_action_reason_id = ("
                        + "select ID from WORKFLOW_ACTION_REASONS where CODE = 'SRV001'"
                        + "), WW_STATUS_ACTIVE_FLAG = '%3$s' "
                        + "where alert_key in ("
                        + "select alert_key from alert_header where SUBJECT_ID like '%%NAT_W%%%2$s'"
                        + ")", status, statusPrefix, statusActive);
        databaseDataHandler.executeUpdateStatementAndCommit(query1);

        databaseDataHandler = DatabaseDataHandler.getInstance();
        String query2 = String.format(
                "UPDATE WORKFLOW_WORKITEM "
                        + "SET status_id = ("
                        + "select ID from WORKFLOW_STATUSES where code = '%1$s' and deleted = 'N'"
                        + "), status_code = '%1$s', "
                        + "latest_action_reason_id = ("
                        + "select ID from WORKFLOW_ACTION_REASONS where CODE = 'SRV001'"
                        + ") where entity_key_num in ("
                        + "select w.entity_key_num from workflow_workitem w "
                        + "join alert_header ah on w.entity_key_num = ah.alert_key "
                        + "where ah.alert_key in ("
                        + "select alert_key from alert_header where SUBJECT_ID like '%%NAT_W%%%2$s'"
                        + ")"
                        + ") and entity_name = 'WL Alert'", status, statusPrefix);
        databaseDataHandler.executeUpdateStatementAndCommit(query2);

        databaseDataHandler = DatabaseDataHandler.getInstance();
        String query3 = String.format(
                "update alert_reasons SET reason_outcome_id = 'R_WLM_WL_089' where alert_key in ("
                        + "select ar.alert_key from alert_reasons ar "
                        + "join alert_header ah on ar.alert_key = ah.alert_key "
                        + "where ah.alert_key in ("
                        + "select alert_key from alert_header where SUBJECT_ID like '%%NAT_W%%%2$s'"
                        + ")"
                        + ")", status, statusPrefix);
        databaseDataHandler.executeUpdateStatementAndCommit(query3);
    }

    @When("I fetch orgunits from the database")
    public void iFetchOrgunitsFromTheDatabase() {
        databaseDataHandler = DatabaseDataHandler.getInstance();
        HashSet<Orgunit> orgunitHashSet = databaseDataHandler.getOrgunits();
        CommonDataHolder.getInstance().setOrgunits(orgunitHashSet);
    }

    @Given("I check the number of delta screening signals from last 12 hours and store it")
    public void iCheckTheNumberOfDeltaScreeningSignalsFromLast12HoursAndStoreIt() {
        String signals = databaseDataHandler.executeSelectStatementAndGetSpecificColumn(
                "select count(1) as SIGNALS from calendar_signal "
                        + "where signal_group_name = 'WLM Delta' "
                        + "and update_timestamp > current_timestamp - 0.5", "SIGNALS");
    }

    @Then("^I wait to have number of deleted delta signals increased by \"([^\"]*)\" than stored for \"([^\"]*)\" "
            + "seconds$")
    public void iWaitToHaveIncreasedNumberOfDeletedDeltaScreeningSignalsThanStoredForSeconds(String numberOfSignals,
                                                                                             String sSeconds) throws Exception {
        Waits waits = new Waits();
        int seconds = Integer.parseInt(sSeconds);
        String query = "select count(1) as SIGNALS from calendar_signal "
                + "where signal_group_name = 'WLM Delta' "
                + "and update_timestamp > current_timestamp - 0.5 "
                + "and deleted = 'Y'";
        databaseDataHandler = DatabaseDataHandler.getInstance();
        final int previousSignals = CommonDataHolder.getInstance().getNumberOfSignals();
        final int signalsIncrement = Integer.parseInt(numberOfSignals);
        int signals = Integer.parseInt(databaseDataHandler.executeSelectStatementAndGetSpecificColumn(query, "SIGNALS"
        ));
        boolean isFinished = signals == previousSignals + signalsIncrement;
        for (int i = 0; i < seconds && !isFinished; i += 30) {
            waits.waitForSeconds("30");
            signals = Integer.parseInt(databaseDataHandler.executeSelectStatementAndGetSpecificColumn(query, "SIGNALS"
            ));
            isFinished = signals == previousSignals + signalsIncrement;
        }
        if (isFinished) {
            logger.info("The WLM delta signals have been deleted.");
            logger.info("Number of signals: " + signalsIncrement);
        } else {
            logger.warn("The WLM delta signals have not been deleted, or something went wrong. Marking the feature"
                    + " as failed");
            throw new Exception("Number of deleted WLM calendar signals has not increased.");
        }
    }

    @Then("^The remembered customer has an open alert")
    public void theRememberedCustomerHasAnOpenAlert() {
        databaseDataHandler = DatabaseDataHandler.getInstance();
        String customerId = CommonDataHolder.getInstance().getCustomerId();
        String query = String.format("select count(1) as alertCount from alert_header where subject_id = '%s'",
                customerId);
        String results = databaseDataHandler.executeSelectStatementAndGetSpecificColumn(query, "alertCount");
        int alertCount = Integer.parseInt(results);
        if (alertCount < 1) {
            throw new AssertionError(String.format("Alerts not generated for the customer %s",
                    CommonDataHolder.getInstance().getCustomerId()));
        }
    }
}