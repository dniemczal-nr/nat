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
import java.util.HashSet;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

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
                        + "where signal_group_name = 'WLM Full' "
                        + "and update_timestamp > current_timestamp - 0.5 "
                        + "and deleted = 'Y'", "SIGNALS");
        scenarioDataContainer.putValue("baselineDeletedWLMFullSignals", signals);
        logger.info("Stored baseline deleted WLM Full signals: " + signals);
    }

    @Then("^I wait to have number of deleted signals increased by \"([^\"]*)\" than stored for \"([^\"]*)\" "
            + "seconds$")
    public void iWaitToHaveIncreasedNumberOfDeletedDeltaScreeningSignalsThanStoredForSeconds(String numberOfSignals,
                                                                                             String sSeconds) throws Exception {
        Waits waits = new Waits();
        int seconds = Integer.parseInt(sSeconds);
        String query = "select count(1) as SIGNALS from calendar_signal "
                + "where signal_group_name = 'WLM Full' "
                + "and update_timestamp > current_timestamp - 0.5 "
                + "and deleted = 'Y'";
        databaseDataHandler = DatabaseDataHandler.getInstance();

        String baselineSignals = scenarioDataContainer.getValue("baselineDeletedWLMFullSignals");
        if (baselineSignals == null || baselineSignals.isEmpty()) {
            throw new Exception("Baseline deleted WLM Full signals not found. "
                    + "Run step 'I check the number of delta screening signals from last 12 hours and store it' first.");
        }

        final int previousSignals = Integer.parseInt(baselineSignals);
        final int signalsIncrement = Integer.parseInt(numberOfSignals);
        int signals = previousSignals;
        boolean isFinished = signals == previousSignals + signalsIncrement;

        for (int i = 0; i < seconds && !isFinished; i += 60) {
            waits.waitForSeconds("60");
            signals = Integer.parseInt(databaseDataHandler.executeSelectStatementAndGetSpecificColumn(query, "SIGNALS"));
            isFinished = signals == previousSignals + signalsIncrement;
            logger.info("WLM Full deleted signals check: previous=" + previousSignals
                    + ", current=" + signals
                    + ", expected=" + (previousSignals + signalsIncrement));
        }

        if (isFinished) {
            logger.info("The WLM Full signals have been deleted.");
            logger.info("Number of signals: " + signalsIncrement);
        } else {
            logger.warn("The WLM Full signals have not been deleted, or something went wrong. Marking the feature"
                    + " as failed");
            throw new Exception("Number of deleted WLM Full calendar signals has not increased. Previous="
                    + previousSignals + ", current=" + signals + ", expected=" + (previousSignals + signalsIncrement));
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

    @Then("^I execute the following query and get a customer id$")
    public void getCustomerIdWithQuery(String query) {
        databaseDataHandler = DatabaseDataHandler.getInstance();
        String customerId = databaseDataHandler.executeSelectStatementAndGetSpecificColumn(query, "customer_source_ref_id");
        CommonDataHolder.getInstance().setCustomerId(customerId);
        ScenarioDataContainer.getInstance().putValue("customerId", customerId);
        logger.info("Customer ID: " + customerId);
    }

    @Then("^I get the customer's nationalities using the known customer id$")
    public void getCustomerNationalitiesFromCustomerId() {
        databaseDataHandler = DatabaseDataHandler.getInstance();
        String customerId = CommonDataHolder.getInstance().getCustomerId();
        String baseQuery = String.format(
                "SELECT NATIONALITY_CODE, NCA_NATIONALITY_CODE2, NCA_NATIONALITY_CODE3 FROM customers WHERE CUSTOMER_SOURCE_REF_ID = '%s'",
                customerId);

        List<String> nationality1List = databaseDataHandler.executeSelectStatementAndGetColumnAsList(baseQuery, "NATIONALITY_CODE");
        List<String> nationality2List = databaseDataHandler.executeSelectStatementAndGetColumnAsList(baseQuery, "NCA_NATIONALITY_CODE2");
        List<String> nationality3List = databaseDataHandler.executeSelectStatementAndGetColumnAsList(baseQuery, "NCA_NATIONALITY_CODE3");

        String nationality1 = (nationality1List != null && !nationality1List.isEmpty()) ? nationality1List.get(0) : "";
        String nationality2 = (nationality2List != null && !nationality2List.isEmpty()) ? nationality2List.get(0) : "";
        String nationality3 = (nationality3List != null && !nationality3List.isEmpty()) ? nationality3List.get(0) : "";

        ScenarioDataContainer.getInstance().putValue("nationality1", nationality1);
        ScenarioDataContainer.getInstance().putValue("nationality2", nationality2);
        ScenarioDataContainer.getInstance().putValue("nationality3", nationality3);

        logger.info("nationality1: " + nationality1);
        logger.info("nationality2: " + nationality2);
        logger.info("nationality3: " + nationality3);
    }

    @When("^I execute the following query and get a account id$")
    public void getAccountIdWithQuery(String query) {
        // Replace [alertId], [userId], etc. if present
        query = replaceKnownVariables(query);
        databaseDataHandler = DatabaseDataHandler.getInstance();
        String accountId = databaseDataHandler.executeSelectStatementAndGetSpecificColumn(query, "account_source_ref_id");
        ScenarioDataContainer.getInstance().putValue("accountId", accountId);
        CommonDataHolder.getInstance().setAccountId(accountId);
        logger.info("Account ID: " + accountId);
    }

    @When("^I execute the following query and get list of Alert Type Codes$")
    public void getAlertTypeCodeListWithQuery(String query) {
        databaseDataHandler = DatabaseDataHandler.getInstance();
        List<String> alertTypeCodes = databaseDataHandler.executeSelectStatementAndGetColumnAsList(query, "ALERTTYPE_CODE");
        CommonDataHolder.getInstance().setAlertTypeCodeList(alertTypeCodes);
        logger.info("Alert Type Codes: " + alertTypeCodes);
    }

    @Then("I assert that I can see all database values in the table with id {string}")
    public void iAssertThatICanSeeAllDatabaseValuesOnFront(String tableId) {
        List<String> dbValues = CommonDataHolder.getInstance().getAlertTypeCodeList();
        if (dbValues == null) {
            throw new IllegalStateException("Alert Type Codes list is null. Ensure the DB query step was executed.");
        }

        // Fetch and normalize UI values (remove leading/trailing quotes)
        List<String> rawUiValues = utils.getValuesFromTable(tableId);
        List<String> uiValues = rawUiValues.stream()
                .map(s -> s == null ? null : s.replaceAll("^\"|\"$", ""))
                .collect(java.util.stream.Collectors.toList());

        // Normalize DB values as well
        List<String> normalizedDbValues = dbValues.stream()
                .map(s -> s == null ? null : s.replaceAll("^\"|\"$", ""))
                .collect(java.util.stream.Collectors.toList());

        logger.info("DB values: {}", normalizedDbValues);
        logger.info("UI values: {}", uiValues);

        // Log differences
        List<String> missingInUI = new java.util.ArrayList<>(normalizedDbValues);
        missingInUI.removeAll(uiValues);
        if (!missingInUI.isEmpty()) {
            logger.warn("Values present in DB but missing in UI: {}", missingInUI);
        }

        List<String> extraInUI = new java.util.ArrayList<>(uiValues);
        extraInUI.removeAll(normalizedDbValues);
        if (!extraInUI.isEmpty()) {
            logger.warn("Values present in UI but not in DB: {}", extraInUI);
        }

        // Assert all DB values are present in UI
        for (String value : normalizedDbValues) {
            boolean isPresent = uiValues.contains(value);
            logger.info("Comparing value: '{}' in table with id: {} - Present: {}", value, tableId, isPresent);
            assertThat(isPresent).isTrue();
        }
    }

    @Then("^I execute the following query and get list of Alert Type Desc")
    public void getAlertTypeDescListWithQuery(String query) {
        databaseDataHandler = DatabaseDataHandler.getInstance();
        List<String> alertTypeCodes = databaseDataHandler.executeSelectStatementAndGetColumnAsList(query, "ALERTTYPE_DESC");
        logger.info("Values fetched from DB for ALERTTYPE_DESC: {}", alertTypeCodes);
        CommonDataHolder.getInstance().setAlertTypeCodeList(alertTypeCodes);
        logger.info("Alert Type Desc: {}", alertTypeCodes);
    }

    @Then("^I execute the following query and get list of Alert Is Active")
    public void getAlertIsActiveListWithQuery(String query) {
        databaseDataHandler = DatabaseDataHandler.getInstance();
        List<String> alertTypeCodes = databaseDataHandler.executeSelectStatementAndGetColumnAsList(query, "IS_ACTIVE");
        logger.info("Values fetched from DB for IS_ACTIVE: {}", alertTypeCodes);
        CommonDataHolder.getInstance().setAlertTypeCodeList(alertTypeCodes);
        logger.info("IS_ACTIVE: {}", alertTypeCodes);
    }

    @Then("^The remembered customer exists in the table with id \"([^\"]*)\"$")
    public void theRememberedCustomerExistsInTableWithId(String tableId) {
        String customerId = CommonDataHolder.getInstance().getCustomerId();
        List<String> tableValues = utils.getValuesFromTable(tableId);
        boolean isPresent = tableValues.contains(customerId);
        logger.info("Checking if customer {} is present in table with id {}: {}", customerId, tableId, isPresent);
        if (!isPresent) {
            throw new AssertionError(String.format("Customer %s not found in UI table with id %s", customerId, tableId));
        }
    }

    @Then("^I execute the following query and assert data exists in the database$")
    public void assertDataExistsInDatabaseWithQuery(String query) {
        databaseDataHandler = DatabaseDataHandler.getInstance();
        List<Map<String, String>> results = databaseDataHandler.executeSelectStatementAndGetAllRows(query);
        logger.info("Number of rows returned: " + (results != null ? results.size() : 0));
        if (results == null || results.isEmpty()) {
            throw new AssertionError("No data found in the database for the given query: " + query);
        }
    }

    @Then("^I execute the following query and assert at least (\\d+) rows exist in the database$")
    public void assertAtLeastRowsExistInDatabaseWithQuery(int minimumRows, String query) {
        databaseDataHandler = DatabaseDataHandler.getInstance();
        List<Map<String, String>> results = databaseDataHandler.executeSelectStatementAndGetAllRows(query);
        int rowCount = results != null ? results.size() : 0;
        logger.info("Number of rows returned: {} (minimum expected: {})", rowCount, minimumRows);
        if (rowCount < minimumRows) {
            throw new AssertionError("Expected at least " + minimumRows + " rows in the database, but found " + rowCount + " for query: " + query);
        }
    }

    @Then("^The remembered customer has no open alert")
    public void theRememberedCustomerHasNoOpenAlert() {
        databaseDataHandler = DatabaseDataHandler.getInstance();
        String customerId = CommonDataHolder.getInstance().getCustomerId();
        String query = String.format("select count(1) as alertCount from alert_header where subject_id = '%s'", customerId);
        String results = databaseDataHandler.executeSelectStatementAndGetSpecificColumn(query, "alertCount");
        int alertCount = Integer.parseInt(results);
        if (alertCount > 0) {
            throw new AssertionError(String.format("Alerts exist for the customer %s", customerId));
        }
    }

    @When("^I execute the following query and get a profile key$")
    public void getProfilekeyWithQuery(String query) {
        databaseDataHandler = DatabaseDataHandler.getInstance();
        String customerId = databaseDataHandler.executeSelectStatementAndGetSpecificColumn(query, "PROFILEKEY");
        if (customerId == null || customerId.isEmpty()) {
            throw new AssertionError("No customer id found for the given query: " + query);
        }
        CommonDataHolder.getInstance().setCustomerId(customerId);
        scenarioDataContainer.putValue("customerId", customerId); // Add this line
        logger.info("Customer ID: " + customerId);
    }

    @When("^I execute the following query and get an alert id$")
    public void getAlertIdWithQuery(String query) {
        query = replaceKnownVariables(query);
        databaseDataHandler = DatabaseDataHandler.getInstance();
        String alertId = databaseDataHandler.executeSelectStatementAndGetSpecificColumn(
                query, "ALERT_IDENTIFIER");
        ScenarioDataContainer.getInstance().putValue("alertId", alertId);
        logger.info("Alert ID: " + alertId);
    }

    private String replaceKnownVariables(String query) {
        java.util.regex.Matcher matcher = java.util.regex.Pattern.compile("\\[(\\w+)]").matcher(query);
        while (matcher.find()) {
            String key = matcher.group(1);
            String value = ScenarioDataContainer.getInstance().getValue(key);
            if (value == null) {
                throw new RuntimeException("ScenarioDataContainer is missing value for: [" + key + "]");
            }
            query = query.replace("[" + key + "]", value);
        }
        return query;
    }

    @When("^I execute the following query and get a Transaction ID$")
    public void getTransactionIdWithQuery(String query) {
        // Replace [alertId], [userId], etc. if present
        query = replaceKnownVariables(query);

        databaseDataHandler = DatabaseDataHandler.getInstance();
        String transactionId = databaseDataHandler.executeSelectStatementAndGetSpecificColumn(
                query, "SOURCE_TXN_NUM");
        ScenarioDataContainer.getInstance().putValue("transactionId", transactionId);
        logger.info("Transaction ID: " + transactionId);
    }

    @When("^I execute the following query and get a Transaction Description$")
    public void getTransactionDescriptionWithQuery(io.cucumber.datatable.DataTable dataTable) {
        // Get the query string from the DataTable
        String query = dataTable.cell(0, 0);

        // Replace [transactionId] with value from context or wherever you store it
        String transactionId = (String) ScenarioDataContainer.getInstance().getValue("transactionId");
        if (transactionId == null) {
            throw new IllegalStateException("transactionId not found in context!");
        }
        query = query.replace("[transactionId]", transactionId);

        databaseDataHandler = DatabaseDataHandler.getInstance();

        // Execute the query and fetch TRANS_REF_DESC column
        String transactionDescription = databaseDataHandler.executeSelectStatementAndGetSpecificColumn(
                query, "TRANS_REF_DESC");
        ScenarioDataContainer.getInstance().putValue("transactionDescription", transactionDescription);
        logger.info("Transaction Description: " + transactionDescription);
    }

    @When("I remember variable {string} after executing the following query for column {string}:")
    public void rememberVariableAfterExecutingQueryForColumn(String variableName, String columnName, DataTable dataTable) {
        String query = dataTable.cell(0, 0);
        query = replaceKnownVariables(query);
        DatabaseDataHandler databaseDataHandler = DatabaseDataHandler.getInstance();
        String value = databaseDataHandler.executeSelectStatementAndGetSpecificColumn(query, columnName);
        ScenarioDataContainer.getInstance().putValue(variableName, value);
    }

    @Then("^I execute the following query and get a ([^\\s]+)$")
    public void getValueWithQuery(String columnName, String query) {
        databaseDataHandler = DatabaseDataHandler.getInstance();
        String value = databaseDataHandler.executeSelectStatementAndGetSpecificColumn(query, columnName);
        // Store the value using the provided column name as the key (or adapt as needed)
        ScenarioDataContainer.getInstance().putValue(columnName, value);
        logger.info(columnName + ": " + value);
    }

    @Then("^I wait until WLM Full signal for endofday is marked deleted within \"([^\"]*)\" seconds$")
    public void iWaitUntilWLMFullSignalForEndofdayIsMarkedDeletedWithinTimeout(String sSeconds) throws Exception {
        Waits waits = new Waits();
        final int seconds = Integer.parseInt(sSeconds);

        String endOfday = scenarioDataContainer.getValue("endofday");
        if (endOfday == null || endOfday.isEmpty()) {
            throw new Exception("Endofday value not found in scenarioDataContainer!");
        }

        databaseDataHandler = DatabaseDataHandler.getInstance();
        int waited = 0;
        boolean isDeleted = false;

        while (waited < seconds && !isDeleted) {
            String checkQuery = "SELECT DELETED FROM calendar_signal "
                    + "WHERE SIGNAL_GROUP_NAME = 'WLM Full' "
                    + "AND BUSINESS_DAY = '" + endOfday + "'";

            String deletedStatus = null;
            try {
                deletedStatus = databaseDataHandler.executeSelectStatementAndGetSpecificColumn(checkQuery, "DELETED");
            } catch (Exception e) {
                // If no such signal exists yet, it will remain null.
                deletedStatus = null;
            }

            isDeleted = "Y".equalsIgnoreCase(deletedStatus);

            if (isDeleted) {
                logger.info("WLM Full signal for endofday " + endOfday + " is marked as deleted.");
                return;
            }

            waits.waitForSeconds("30");
            waited += 30;
        }

        throw new Exception("WLM Full signal for endofday " + endOfday
                + " was not marked as deleted within " + seconds + " seconds.");
    }

    @Then("^I execute SQL with variables and store result in \"([^\"]+)\"$")
    public void executeSQLWithVariablesAndStoreResult(String columnName, DataTable dataTable) {
        String query = dataTable.cell(0, 0);

        Pattern pattern = Pattern.compile("\\{([^}]+)\\}");
        Matcher matcher = pattern.matcher(query);
        StringBuilder resolvedQuery = new StringBuilder();
        while (matcher.find()) {
            String variableName = matcher.group(1);
            String variableValue = ScenarioDataContainer.getInstance().getValue(variableName);
            if (variableValue == null) {
                variableValue = "";
            }
            matcher.appendReplacement(resolvedQuery, Matcher.quoteReplacement(variableValue));
        }
        matcher.appendTail(resolvedQuery);

        DatabaseDataHandler dbHandler = DatabaseDataHandler.getInstance();
        String value = dbHandler.executeSelectStatementAndGetSpecificColumn(resolvedQuery.toString(), columnName);

        ScenarioDataContainer.getInstance().putValue(columnName, value);
        System.out.println(columnName + ": " + value);
    }

    @Then("^I wait until WLM Full signal for endofday is marked deleted$")
    public void iWaitUntilWLMFullSignalForEndofdayIsMarkedDeleted() throws Exception {
        Waits waits = new Waits();
        final int maxWaitSeconds = 1800; // 30 minutes
        final int intervalSeconds = 60;  // check every 1 minute

        String endOfday = scenarioDataContainer.getValue("endofday");
        if (endOfday == null || endOfday.isEmpty()) {
            throw new Exception("Endofday value not found in scenarioDataContainer!");
        }

        databaseDataHandler = DatabaseDataHandler.getInstance();
        int waited = 0;
        boolean isDeleted = false;

        while (waited < maxWaitSeconds && !isDeleted) {
            String checkQuery = "SELECT DELETED FROM calendar_signal "
                    + "WHERE SIGNAL_GROUP_NAME = 'WLM Full' "
                    + "AND BUSINESS_DAY = '" + endOfday + "'";

            String deletedStatus = null;
            try {
                deletedStatus = databaseDataHandler.executeSelectStatementAndGetSpecificColumn(checkQuery, "DELETED");
            } catch (Exception e) {
                // If no such signal exists yet, it will remain null.
                deletedStatus = null;
            }

            isDeleted = "Y".equalsIgnoreCase(deletedStatus);

            if (isDeleted) {
                logger.info("WLM Full signal for endofday " + endOfday + " is marked as deleted.");
                return;
            }

            waits.waitForSeconds(String.valueOf(intervalSeconds));
            waited += intervalSeconds;
        }

        throw new Exception("WLM Full signal for endofday " + endOfday
                + " was not marked as deleted within 30 minutes.");
    }
}