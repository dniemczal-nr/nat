package com.netreveal.glue;

import com.netreveal.support.*;
import com.netreveal.support.helperRecords.Orgunit;
import com.util.Config;
import io.cucumber.datatable.DataTable;
import io.cucumber.java.en.Given;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;
import org.testng.Assert;

import java.io.File;
import java.sql.SQLException;
import java.util.*;

import static com.google.common.truth.Truth.*;

public class DatabaseStepDefs {
    private ScenarioDataContainer scenarioDataContainer = ScenarioDataContainer.getInstance();
    private DatabaseDataHandler databaseDataHandler = DatabaseDataHandler.getInstance();
    private TestDataHandler testDataHandler = TestDataHandler.getInstance();
    private NetRevealDatabase netRevealDatabase = NetRevealDatabase.getInstance();
    private SvnClient svnClient = new SvnClient();
    private Utils utils = new Utils();

    @Given("I get and store NetReveal users data from DB")
    public void iGetAndStoreNetRevealUsersDataFromDb() {
        databaseDataHandler.storeAllUsersData();
    }

    @Given("I get and store example WLM alerts from DB")
    public void iGetAndStoreExampleWlmAlertsFromDb() {
        databaseDataHandler.storeExampleWlmAlertsData();
    }

    @Given("I get and store snbInformationRequestedFlag")
    public void iGetAndStoreSnbInformationRequestedFlag() {
        databaseDataHandler.takeValueFromDbForStoredAlertId();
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
        String query = String.format("select count(1) as customerCount from customers where customer_id = '%s'", CommonDataHolder.getInstance().getCustomerId());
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
    public void iFetchOrgunitsFromTheDatabase() throws SQLException {
        databaseDataHandler = DatabaseDataHandler.getInstance();
        HashSet<Orgunit> orgunitHashSet = databaseDataHandler.setOrgunits();
        CommonDataHolder.getInstance().setOrgunits(orgunitHashSet);
    }

    @When("I make database query for Country List")
    public void iMakeDatabaseQuery() {
        databaseDataHandler.getCountryList();
    }

    @When("I assert if all alerts are assigned to SNB SSS Main org unit")
    public void iMakeDatabaseQuerySNBM() {
        ArrayList<String> results = databaseDataHandler.getAlertHeaderSNBM();

        Assert.assertNotNull(results, "The database results were null.");

        Boolean allDataValid = results.stream().allMatch(result ->
                result instanceof String && result.equals("1011"));

        Assert.assertTrue(allDataValid, "Not all values from the database query equal '1011'");
    }

    @When("I execute SQL query from file {string} from SVN")
    public void iExecuteSqlQueryFromSvnFile(String fileName) {
        String sqlQuery = svnClient.getFileContentFromSvnRepository(
                Config.getSvnSqlFilesDirectory(), fileName
        );

        if (sqlQuery == null || sqlQuery.trim().isEmpty()) {
            throw new IllegalArgumentException("SQL file '" + fileName + "' is empty or null. Please provide a valid SQL query.");
        }

        if (isSelectQuery(sqlQuery)) {
            netRevealDatabase.loadQueryResultSet(sqlQuery);
        } else {
            // Split multiple SQL statements by semicolon and execute them individually
            executeSqlStatements(sqlQuery);
        }
    }

    @Then("I confirm the indexing of {string} is finished")
    public void iConfirmTheIndexingOfListIsFinished(String listDefinitionName) {
        System.out.println("[DEBUG] iConfirmTheIndexingOfListIsFinished -> listDefinitionName='" + listDefinitionName + "'");
        databaseDataHandler.waitForIndexingFinished(listDefinitionName, 20, 5000);
        System.out.println("[DEBUG] iConfirmTheIndexingOfListIsFinished -> indexing confirmed DONE for '" + listDefinitionName + "'");
    }

    @When("I execute SQL query from file {string} from SVN and store results in {string}")
    public void iExecuteSqlQueryFromSvnFileAndStoreResults(String fileName, String storageName) {
        String sqlQuery = svnClient.getFileContentFromSvnRepository(
                Config.getSvnSqlFilesDirectory(), fileName
        );

        if (sqlQuery == null || sqlQuery.trim().isEmpty()) {
            throw new IllegalArgumentException("SQL file '" + fileName + "' is empty or null. Please provide a valid SQL query.");
        }

        if (isSelectQuery(sqlQuery)) {
            netRevealDatabase.loadQueryResultSet(sqlQuery);
            // Store flag in scenario container to indicate that query results are available
            scenarioDataContainer.putValue(storageName + "_queryExecuted", "true");
        } else {
            throw new IllegalArgumentException("This method requires a SELECT query. Use different method for UPDATE/DELETE queries.");
        }
    }

    @When("I execute SQL query from file {string} from SVN and store the Alert Identifiers")
    public void iExecuteSqlQueryFromSvnFileAndStoreAlertIdentifiers(String fileName) {
        String sqlQuery = svnClient.getFileContentFromSvnRepository(
                Config.getSvnSqlFilesDirectory(), fileName
        );

        if (sqlQuery == null || sqlQuery.trim().isEmpty()) {
            throw new IllegalArgumentException("SQL file '" + fileName + "' is empty or null. Please provide a valid SQL query.");
        }

        if (!isSelectQuery(sqlQuery)) {
            throw new IllegalArgumentException("This step requires a SELECT query returning the ALERT_IDENTIFIER column.");
        }

        netRevealDatabase.loadQueryResultSet(sqlQuery);
        List<String> alertIdentifiers = netRevealDatabase.getSingleColumnValuesFromResultSet("ALERT_IDENTIFIER");

        if (alertIdentifiers == null || alertIdentifiers.isEmpty()) {
            throw new IllegalStateException("Query from file '" + fileName
                    + "' did not return any ALERT_IDENTIFIER values.");
        }

        scenarioDataContainer.putList("alertIdentifiers", alertIdentifiers);
        System.out.println("[INFO] Stored " + alertIdentifiers.size() + " Alert Identifiers from '"
                + fileName + "': " + alertIdentifiers);
    }

    private boolean isSelectQuery(String sqlQuery) {
        // Remove SQL comments and whitespace to identify the first SQL keyword
        String cleanQuery = sqlQuery.replaceAll("(?m)^\\s*--.*$", "") // Remove SQL line comments (--)
                .replaceAll("/\\*.*?\\*/", "")      // Remove SQL block comments (/* */)
                .trim()
                .toUpperCase();

        return cleanQuery.startsWith("SELECT");
    }

    private void executeSqlStatements(String sqlQuery) {
        // Split SQL string by semicolons to obtain individual statements
        String[] statements = sqlQuery.split(";");

        for (String statement : statements) {
            // Remove SQL comments from each statement
            String cleanStatement = statement
                    .replaceAll("(?m)^\\s*--.*$", "")  // Remove SQL line comments (--)
                    .replaceAll("/\\*.*?\\*/", "")      // Remove SQL block comments (/* */)
                    .trim();

            // Skip empty statements after comment removal
            if (!cleanStatement.isEmpty()) {
                databaseDataHandler.executeUpdateStatementAndCommit(cleanStatement);
            }
        }
    }

}