package com.netreveal.glue;

import com.netreveal.support.*;
import com.netreveal.support.helperRecords.Orgunit;
import com.opencsv.exceptions.CsvValidationException;
import com.util.Config;
import io.cucumber.datatable.DataTable;
import io.cucumber.java.en.Given;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;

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

    @Given("I get and store NetReveal users data from DB")
    public void iGetAndStoreNetRevealUsersDataFromDb() {
        databaseDataHandler.storeAllUsersData();
    }

    @Given("I get and store example WLM alerts from DB")
    public void iGetAndStoreExampleWlmAlertsFromDb() {
        databaseDataHandler.storeExampleWlmAlertsData();
    }

    @When("I insert value into ACCOUNT_MONITORING_LIST table if it is empty")
    public void iInsertValueIntoAccountMonitoringListTableIfItIsEmpty() throws SQLException {
        databaseDataHandler.insertRowIntoAccountMonitoringListIfItIsEmpty();
    }

    @When("I insert value into ACCOUNT_MONITORING_LIST table")
    public void iInsertValueIntoAccountMonitoringListTable() throws SQLException {
        databaseDataHandler.insertRowIntoAccountMonitoringList();
    }

    @Then("I assert that account from current iteration was successfully inserted into ACCOUNT_MONITORING_LIST table")
    public void iAssertThatAccountFromCurrentIterationWasSuccessfullyInsertedIntoAccountMonitoringListTable() {
        assertThat(databaseDataHandler.isCurrentAccountInsertedIntoAccountMonitoringList()).isTrue();
    }

    @When("I insert values into METRO_HRKEYWORDS table if it is empty")
    public void iInsertValuesIntoMetroHrkeywordsTableIfItIsEmpty() throws CsvValidationException, SQLException,
            IOException {
        databaseDataHandler.addEntriesToMetroHrKeywordsIfItIsEmpty();
    }

    @Then("I assert that METRO_HRKEYWORDS table is not empty")
    public void iAssertThatMetroHrkeywordsTableIsNotEmpty() {
        assertThat(databaseDataHandler.isMetroHrKeywordsTableNotEmpty()).isTrue();
    }

    @Then("I assert that txnTypeCode: {string} was added to Transaction Type table")
    public void iAssertThatTxnTypeCodeWasAddedToTransactionTypeTable(String txnTypeCode) {
        assertThat(databaseDataHandler.isTxnTypeCodeAddedToTransactionTypeTable(txnTypeCode)).isTrue();
    }

    @When("I insert txnTypeCode: {string}, txnTypeDesc: {string}, scope: {string}, instrument: {string}, "
            + "region: {string} into Transaction type table if there is no such txnTypeCode")
    public void iInsertTxnTypeCodeTxnTypeDescScopeInstrumentRegionIntoTransactionTypeIfThereIsNoSuchTxnTypeCode(
            String txnTypeCode, String txnTypeDesc, String scope, String instrument, String region)
            throws SQLException {
        databaseDataHandler.insertValuesIntoTransactionTypeTableIfNotAlreadyThere(txnTypeCode, txnTypeDesc, scope,
                instrument, region);
    }

    @When("I insert values prod_src_type_code: {string}, prod_id: {string}, vers_id: {int} "
            + "and prod_src_type_desc: {string} for table Prod_src_type if values are not already there")
    public void iInsertValuesProdSrcTypeCodeProdIdVersIdAndProdSrcTypeDescForTableProdSrcTypeIfValuesAreNotAlreadyThere(
            String prodSrcTypeCode, String prodId, int versId, String prodSrcTypeDesc) throws SQLException {
        databaseDataHandler.insertValuesIntoProductSourceTypeTableIfNotAlreadyThere(prodSrcTypeCode, prodId, versId,
                prodSrcTypeDesc);
    }

    @When("I insert values product_id: {string}, version_id: {int} and product_name: {string} for table Product "
            + "if values are not already there")
    public void iInsertValuesProductIdVersionIdAndProductNameForTableProductIfValuesAreNotAlreadyThere(String productId, int versionId, String productName) throws SQLException {
        databaseDataHandler.insertValuesIntoProductTableIfNotAlreadyThere(productId, versionId, productName);
    }

    @When("I search in DB and store an AlertCheckEntry Id that meets the following conditions:")
    public void iSearchInDbAndStoreAlertsThatMeetsTheFollowingConditions(DataTable dataTable) {
        List<Map<String, String>> listOfConditionMaps = dataTable.asMaps(String.class, String.class);
        databaseDataHandler.getAndStoreWlmAlertIdThatMeetsConditions(listOfConditionMaps);
    }

    @Given("I check if there are no undeleted calendar signals to proceed batch processing")
    public void iCheckIfThereAreNoUndeletedCalendarSignalsToProceedBatchProcessing() {
        assertThat(databaseDataHandler.getNumberUndeletedCalendarSignals()).isEqualTo(0);
    }

    @When("I get from DB and store alerts that have just been generated from RT messages")
    public void iGetFromDbAndStoreListOfAlertsThatHaveJustBeenGeneratedFromRtMessages() {
        testDataHandler.getAndStoreListOfAtTransactionGroupIdsFromResponseInfo();
        databaseDataHandler.getFromDbAndStoreAlertsFromAtTransactionGroupIdList(
                scenarioDataContainer.getList("atTransactionGroupIdList"));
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

    @Then("I assert that there are no detections for SS001 scenario (negative) for ootb customer {string}")
    public void iAssertThatThereAreNoDetectionsForSs001ScenarioNegativeForOotbCustomer(String ootbCustomer) {
        assertThat(databaseDataHandler.checkDetectionsAmountForSs001ScenariosNegative(ootbCustomer)).isTrue();
    }

    @When("I get the Risk Model Currently in Production")
    public void iGetTheRiskModelCurrentlyInProduction() {
        databaseDataHandler.getRiskModelCurrentlyInProduction();
    }

    @When("I get number of configuration currently in Production")
    public void iGetNumberOfConfigurationCurrentlyInProduction() {
        databaseDataHandler.getCddConfigurationCurrentlyInProduction();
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

    @Then("I assert that there are at least one transaction in file {string}")
    public void iAssertThatThereAreAtLeastOneTransactionForScenarioNameWithVariant(String fileName) throws IOException {
        databaseDataHandler.checkTransactionsAmountForScenarioNameAndVariant(fileName);
    }

    @Then("I assert that there is proper amount of transactions for SS001 scenario (negative) for ootb customer {string}")
    public void iAssertThatThereIsProperAmountOfTransactionsForSs001ScenarioNegativeForOotbCustomer(
            String ootbCustomer) {
        assertThat(databaseDataHandler.hasTransactionForSs001ScenarioProperAmount(ootbCustomer)).isTrue();
    }

    @When("I change ready_to_output flag to W for last smbd run")
    public void iChangeReadyToOutputFlagToWForLastSmbdRun() {
        if (databaseDataHandler.getNotSuccessfulSmbdRecords() == 0) {
            databaseDataHandler.updateReadyToOutputFlagForLastSmbdDetection();
        }
    }

    @Then("I assert that alert is generated based on file {string} with positive cases")
    public void iAssertThatAlertIsGeneratedBasedOnFileWithPositiveCases(String fileName) throws IOException {
        databaseDataHandler.checkNumberOfGeneratedAlertsForSmbdForPositiveScenarios(fileName);
    }

    @Then("I assert that alert is not generated based on file AmlDetection_negative.csv")
    public void iAssertThatAlertIsGeneratedBasedOnFileAmlDetectionNegativeCsv() throws IOException {
        databaseDataHandler.checkNumberOfGeneratedAlertsForSmbdForNegativeScenarios();
    }

    @Then("I assert that ready_to_output flag is set to D or N for all records in last smdb run")
    public void iAssertThatReadyToOutputFlagIsSetToDForAllRecordsInLastSmbdRun() {
        assertThat(databaseDataHandler.isReadyToOutputFlagSetToDForAlertTimeBaseNullRecordsInLastSmbdRun()).isTrue();
        assertThat(databaseDataHandler.isReadyToOutputFlagSetToDOrNForAlertTimeBaseNotNullRecordsInLastSmbdRun())
                .isTrue();
    }

    @Then("I assert that alert is not generated for scenario name {string} with variant {string} and customer")
    public void iAssertThatAlertIsNotGeneratedForScenarioNameWithVariantAndCustomer(String scenarioName,
                                                                                 String scenarioVariant) {
        //alert_header table
        assertThat(databaseDataHandler
                .getNumberOfAlertsGeneratedAndLinkedToACustomerForScenarioNameAndVariantOnlyFromLastSmbdRun(
                scenarioName, scenarioVariant)).isEqualTo(0);
    }

    @Then("I assert that aml alerts have correct alert text")
    public void iAssertThatAmlAlertsHaveCorrectAlertText() throws IOException {
        //alert_header table
        databaseDataHandler.compareActualAlertTextWithAlertTextFromAmlDetectionPositiveFile();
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

    @When("^I am getting first aml alert identifier which is not visible on UI")
    public void iAmGettingFirstAmlAlertIdentifierWhichIsNotVisibleOnUi() {
        databaseDataHandler.getFirstAmlAlertNotVisibleOnUiFromAlertHeaderTable();
    }

    @When("^I am getting first aml alert identifier which is visible on UI")
    public void iAmGettingFirstAmlAlertIdentifierWhichIsVisibleOnUi() {
        databaseDataHandler.getFirstAmlAlertVisibleOnUiFromAlertHeaderTable();
    }

    @When("^I update valid flag to Y for aml alerts")
    public void iUpdateValidFlagToYForAmlAlerts() {
        databaseDataHandler.makeAlertsVisibleOnUi();
    }

    @When("^I update first aml alert identifier to be invisible on UI")
    public void iUpdateFirstAmlAlertIdentifierToBeInvisibleOnUi() {
        databaseDataHandler.makeChosenAlertInVisibleOnUi();
    }

    @When("I check & store CURRENTDAY date in NetReveal DB")
    public void iCheckAndStoreCurrentDayDateInNetRevealDb() {
        databaseDataHandler.iCheckAndStoreCurrentDayDateInDb();
    }

    @When("I am getting log message args for running rule with name {string} for today")
    public void iAmGettingLogMessageArgsForRunningRuleWithNameForToday(String ruleName) {
        databaseDataHandler.iAmGettingLogMessageArgsForRunningRuleWithNameForToday(ruleName);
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

    @Then("I assert that AML Operations process with name {string} for endofday and notes {string} has started")
    public void iAssertThatAmlOperationsProcessWithNameForEndofdayAndNotesHasStarted(String processName, String notes) {
        assertThat(databaseDataHandler.getNumberOfAmlOrchProcessesAfterStartingAmlOperation(processName, notes))
                .isAtLeast(1);
    }

    @Then("I assert that AML Operations process with name {string} and notes {string} has started")
    public void iAssertThatAmlOperationsProcessWithNameAndNotesHasStarted(String processName, String notes) {
        assertThat(databaseDataHandler.getNumberOfAmlOrchProcessesAfterStartingAmlOperationWithoutProcessingDate(
                processName, notes)).isAtLeast(1);
    }

    @Then("I assert that AML Orch process with name {string} for endofday has started")
    public void iAssertThatAmlOrchProcessWithNameForEndofdayHasStarted(String processName) {
        assertThat(databaseDataHandler.getNumberOfRowsFromAmlOrchJobTableForProcessNameAndEndofday(processName))
                .isAtLeast(1);
    }

    @Then("I assert that AML Orch process with name {string} and date in format YYYYMMDD {string} has started")
    public void iAssertThatAmlOrchProcessWithNameAndDateInFormatYyyyMmDdHasStarted(String processName, String date) {
        assertThat(databaseDataHandler.getNumberOfRowsFromAmlOrchJobTableForProcessNameAndDate(
                processName, date)).isAtLeast(1);
    }

    @Then("I assert that param value from batch process with name {string} is equal to endofday")
    public void iAssertThatParamValueFromBatchProcessWithNameIsEqualToEndofday(String processName) {
        assertThat(databaseDataHandler.getParamValueFromAcqGroupRunParamForGroupName(processName))
                .isEqualTo(databaseDataHandler.getEndofdayFromCalendarSignal());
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

    @Then("I assert that AML Operations process with name {string} for endofday and notes {string} has finished "
            + "successfully")
    public void iAssertThatAmlOperationProcessWithNameForEndofdayDateInFormatYyyyMmDdHasFinishedSuccessfully(String processName,
                                                                                                     String notes) {
        assertThat(databaseDataHandler.getStatusOfProceededAmlOperationWithProcessNameDateAndNotes(processName, notes))
                .isEqualTo("SUCCEEDED");
    }

    @Then("I assert that entry with given custId {string} from file {string}, metroMessageId {string} "
            + "and sentFlag {string} appeared in MetroCddAdjudication table")
    public void iAssertThatEntryWithGivenCustIdFromFileMessageIdAndFlagSentAppearedInMetroCddAdjudicationTable(
            String custId, String fileName, String metroMessageId, String sentFlag) throws IOException {
        String fullCustId = custId + "-" + testDataHandler.getIterationNumberFromCustomerFile(testDataHandler
                .getCustomerIdFromMessageData(fileName));
        assertThat(databaseDataHandler.getNumberOfRowsFromMetroCddAdjudicationTableWithGivenData(fullCustId,
                metroMessageId, sentFlag)).isEqualTo(1);
    }

    @Then("I assert that AML Operations process with name {string} and notes {string} has finished "
            + "successfully")
    public void iAssertThatAmlOperationProcessWithNameAndNotesHasFinishedSuccessfully(String processName,
                                                                                                     String notes) {
        assertThat(databaseDataHandler.getStatusOfProceededAmlOperationWithProcessNameDateAndNotesWithoutProcessingDate(
                processName, notes)).isEqualTo("SUCCEEDED");
    }

    @Then("I assert that AML Orch process with name {string} for endofday has finished successfully")
    public void iAssertThatAmlOrchProcessWithNameForEndofdayHasFinishedSuccessfully(String processName) {
        assertThat(databaseDataHandler.getStatusOfAmlOrchWithProcessNameAndEndofday(processName)).isEqualTo(
                "SUCCEEDED");
    }

    @Then("I assert that AML Orch process with name {string} and date in format YYYYMMDD {string} has finished successfully")
    public void iAssertThatAmlOrchProcessWithNameAndDateInFormatYyyyMmDdHasFinishedSuccessfully(String processName,
                                                                                                String date) {
        assertThat(databaseDataHandler.getStatusOfAmlOrchWithProcessNameAndDate(processName, date)).isEqualTo(
                "SUCCEEDED");
    }

    @Then("I assert that there is at least one SMBD detection")
    public void iAssertThatThereIsAtLeastOneSmbdDetection() {
        assertThat(databaseDataHandler.getNumberOfSmbdDetections()).isAtLeast(1);
    }

    @When("I store number of smbd detections in scenario data container")
    public void iStoreNumberOfSmbdDetectionsInScenarioDataContainer() {
        databaseDataHandler.storeNumberOfSmbdDetectionsInContainer();
    }

    @When("I store number of AML Alerts in scenario data container")
    public void iStoreNumberOfAmlAlertsInScenarioDataContainer() {
        databaseDataHandler.storeNumberOfAmlAlertsInContainer();
    }

    @Then("I assert that there are new detections to compare with number from container")
    public void iAssertThatThereAreNewDetectionsToCompareWithNumberFromContainer() {
        assertThat(databaseDataHandler.getNumberOfSmbdDetections())
                .isGreaterThan(Integer.parseInt(scenarioDataContainer.getValue("numberOfDetections")));
    }

    @Then("I assert that there are new aml alerts to compare with number from container")
    public void iAssertThatThereAreNewAmlAlertsToCompareWithNumberFromContainer() {
        assertThat(databaseDataHandler.getNumberOfAmlAlerts())
                .isGreaterThan(Integer.parseInt(scenarioDataContainer.getValue("numberOfAmlAlerts")));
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
        String query = String.format("select count(1) as customerCount from customers where customer_id = '%s'", CommonDataHolder.getInstance().getCustomerId());
        String result = databaseDataHandler.executeSelectStatementAndGetSpecificColumnFirstValue(query, "customerCount");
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

    @When("I am getting high score for risk {string} and orgunit {string} for risk model currently in production")
    public void iAmGettingHighScoreForRiskAndOrgunitForRiskModelCurrentlyInProduction(String risk, String orgunit) {
        databaseDataHandler = DatabaseDataHandler.getInstance();
        databaseDataHandler.getHighScoreForRiskAndOrgUnitRiskModelCurrentlyInProduction(risk, orgunit);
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

    @When("I fetch orgunits from the database")
    public void iFetchOrgunitsFromTheDatabase() {
        databaseDataHandler = DatabaseDataHandler.getInstance();
        HashSet<Orgunit> orgunitHashSet = databaseDataHandler.getOrgunits();
        CommonDataHolder.getInstance().setOrgunits(orgunitHashSet);
    }
}