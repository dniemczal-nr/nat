package com.netreveal.glue;

import com.netreveal.support.*;
import com.netreveal.support.helperRecords.Orgunit;
import io.cucumber.datatable.DataTable;
import io.cucumber.java.en.Given;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;

import java.time.LocalDate;
import java.util.HashSet;
import java.util.List;
import java.util.Map;

import static com.google.common.truth.Truth.assertThat;

public class DatabaseStepDefs {
    private final Logger logger = LogManager.getLogger(this);
    private ScenarioDataContainer scenarioDataContainer;
    private DatabaseDataHandler databaseDataHandler;
    private TestDataHandler testDataHandler;

    @When("I save the current timestamp from the database")
    public void iSaveTheCurrentTimestampFromTheDatabase() {
        databaseDataHandler = DatabaseDataHandler.initDatabaseDataHandler();
        CommonDataHolder.getInstance().setCurrentTimestmap(databaseDataHandler.getCurrentDatabaseTimestamp());
    }

    @Given("I get and store NetReveal users data from DB")
    public void iGetAndStoreNetRevealUsersDataFromDb() {
        databaseDataHandler = DatabaseDataHandler.initDatabaseDataHandler();
        databaseDataHandler.storeAllUsersData();
    }

    @Then("I assert that there are new detections present")
    public void iAssertThatThereAreNewDetectionsPresent() {
        databaseDataHandler = DatabaseDataHandler.initDatabaseDataHandler();
        int numberOfNewDetections = databaseDataHandler.getNumberOfNewDetections();
        System.out.println("Number of new detections: " + numberOfNewDetections);
        assertThat(numberOfNewDetections).isAtLeast(1);
    }

    @Given("I get and store example WLM alerts from DB")
    public void iGetAndStoreExampleWlmAlertsFromDb() {
        databaseDataHandler = DatabaseDataHandler.initDatabaseDataHandler();
        databaseDataHandler.storeExampleWlmAlertsData();
    }

    @When("I search in DB and store an Alert Id that meets the following conditions:")
    public void iSearchInDbAndStoreAlertsThatMeetsTheFollowingConditions(DataTable dataTable) {
        List<Map<String, String>> listOfConditionMaps = dataTable.asMaps(String.class, String.class);
        databaseDataHandler = DatabaseDataHandler.initDatabaseDataHandler();
        databaseDataHandler.getAndStoreWlmAlertIdThatMeetsConditions(listOfConditionMaps);
    }

    @When("I get from DB and store list of alerts that have just been generated from RT messages")
    public void iGetFromDbAndStoreListOfAlertsThatHaveJustBeenGeneratedFromRtMessages() {
        scenarioDataContainer = ScenarioDataContainer.getInstance();
        testDataHandler = new TestDataHandler();
        testDataHandler.getAndStoreListOfAtTransactionGroupIdsFromResponseInfo();
        databaseDataHandler = DatabaseDataHandler.initDatabaseDataHandler();
        databaseDataHandler.getFromDbAndStoreAlertsFromAtTransactionGroupIdList(
                scenarioDataContainer.getList("atTransactionGroupIdList"));
    }

    @When("I get from DB and store list of alerts that have been generated on date of last QA build"
          + " from CUSTOMERS file {string}")
    public void iGetFromDbAndStoreListOfAlertsThatHaveBeenGeneratedOnFromCustomersFile() {
        scenarioDataContainer = ScenarioDataContainer.getInstance();
        testDataHandler = new TestDataHandler();
        databaseDataHandler = DatabaseDataHandler.initDatabaseDataHandler();
        String dateOfLastQaBuild = scenarioDataContainer.getValue("dateOfLastQaBuild");
        databaseDataHandler.getFromDbAndStoreAlertsDataGeneratedInBatchProcessOnDateSpecified(
                testDataHandler.getListOfCustomerIdsFromCustomerFile(), dateOfLastQaBuild);
    }

    @When("I get and store the date of the last QA build from the DB")
    public void iGetFromDbAndStoreTheDateOfTheLastQaBuildFromDb() {
        databaseDataHandler = DatabaseDataHandler.initDatabaseDataHandler();
        String date = databaseDataHandler.getDateOfLastQaBuild().substring(0, 10);
        scenarioDataContainer = ScenarioDataContainer.getInstance();
        scenarioDataContainer.putValue("dateOfLastQaBuild", date);
    }

    @Then("I assert that data for generated Batch alert in DB is consistent with values below:")
    public void iAssertThatDataForGeneratedBatchAlertInDbIsConsistentWithValuesBelow(DataTable dataTable) {
        List<Map<String, String>> listOfValuesMaps = dataTable.asMaps(String.class, String.class);
        testDataHandler = new TestDataHandler();
        databaseDataHandler = DatabaseDataHandler.initDatabaseDataHandler();
        assertThat(testDataHandler.isExpectedAlertDataAndDataFromDbConsistent(listOfValuesMaps)).isTrue();
    }

    @Given("I check the number of full screening signals today and store it")
    public void iCheckTheNumberOfFullScreeningSignalsTodayAndStoreIt() {
        databaseDataHandler = DatabaseDataHandler.initDatabaseDataHandler();
        int batches = databaseDataHandler.getCompletedFullScreeningBatches();
        CommonDataHolder.getInstance().setNumberOfSignals(batches);
        logger.info("Initial number of completed full screening batches: {}", batches);
    }

    @Given("I check the number of delta screening signals from last 12 hours and store it")
    public void iCheckTheNumberOfDeltaScreeningSignalsFromLast12HoursAndStoreIt() {
        databaseDataHandler = DatabaseDataHandler.initDatabaseDataHandler();
        String signals = databaseDataHandler.executeSelectStatementAndGetSpecificColumn(
                """
                        select count(1) as SIGNALS from calendar_signal
                        where signal_group_name = 'WLM Delta'
                        and update_timestamp > current_timestamp - 0.5""", "SIGNALS");
        CommonDataHolder.getInstance().setNumberOfSignals(Integer.parseInt(signals));
        System.out.println("SIGNALS_INITIALLY: " + signals);
    }

    @Then("^I wait to have increased number of deleted full screening signals than stored for \"([^\"]*)\" seconds$")
    public void iWaitToHaveIncreasedNumberOfDeletedFullScreeningSignalsThanStoredForSeconds(String sSeconds) throws Exception {
        Waits waits = new Waits();
        int seconds = Integer.parseInt(sSeconds);

        boolean isFinished = false;
        int completedBatches = 0;

        for (int i = 0; i < seconds && !isFinished; i += 30) {
            waits.waitForSeconds("30");
            databaseDataHandler = DatabaseDataHandler.initDatabaseDataHandler();
            completedBatches = databaseDataHandler.getCompletedFullScreeningBatches();
            isFinished = completedBatches > 0;
            logger.debug("Checking completed batches - Current: {}", completedBatches);
        }

        if (isFinished) {
            logger.info("Full screening batch completed successfully. Number of completed batches: {}",
                    completedBatches);
        } else {
            logger.warn("No completed full screening batches found after {} seconds", seconds);
            throw new Exception("No completed full screening batches found after " + seconds + " seconds");
        }
    }

    @Then("^I wait to have number of deleted delta signals increased by \"([^\"]*)\" than stored for \"([^\"]*)\" " +
          "seconds$")
    public void iWaitToHaveIncreasedNumberOfDeletedDeltaScreeningSignalsThanStoredForSeconds(String numberOfSignals,
                                                                                             String sSeconds) throws Exception {
        Waits waits = new Waits();
        int seconds = Integer.parseInt(sSeconds);
        String query = """
                select count(1) as SIGNALS from calendar_signal
                where signal_group_name = 'WLM Delta'
                and update_timestamp > current_timestamp - 0.5
                and deleted = 'Y'""";
        databaseDataHandler = DatabaseDataHandler.initDatabaseDataHandler();
        final int previousSignals = CommonDataHolder.getInstance().getNumberOfSignals();
        final int signalsIncrement = Integer.parseInt(numberOfSignals);
        int signals = Integer.parseInt(databaseDataHandler.executeSelectStatementAndGetSpecificColumn(query, "SIGNALS"
        ));
        boolean isFinished = signals == previousSignals + signalsIncrement;
        for (int i = 0; i < seconds && !isFinished; i += 30) {
            waits.waitForSeconds("30");
            databaseDataHandler = DatabaseDataHandler.initDatabaseDataHandler(); // This part is getting re-initialized
            // Because the database connection is closed after each query
            signals = Integer.parseInt(databaseDataHandler.executeSelectStatementAndGetSpecificColumn(query, "SIGNALS"
            ));
            isFinished = signals == previousSignals + signalsIncrement;
        }
        if (isFinished) {
            logger.info("The WLM delta signals have been deleted.");
            logger.info("Number of signals: " + signalsIncrement);
        } else {
            logger.warn("The WLM delta signals have not been deleted, or something went wrong. Marking the feature as" +
                        " failed");
            throw new Exception("Number of deleted WLM calendar signals has not increased.");
        }
    }

    @When("I check the number of models published and assert equal to one")
    public void iCheckTheNumberOfModelsPublishedAndAssertEqualToOne() {
        databaseDataHandler = DatabaseDataHandler.initDatabaseDataHandler();
        String models = databaseDataHandler.executeSelectStatementAndGetSpecificColumn("""
                select count(1) as MODELS from wlm_model
                where status = '-4'""", "MODELS");
        assertThat(models).isEqualTo("1");
    }

    /**
     * Updates case statuses based on the status name (which is a param).
     * This functionality is simpler than for alerts because only one table is affected.
     * Unit tested on 24th January 2025, Netreveal version 9.3
     * In order to use in different projects, codes need to be changed. Also, one may need to ensure that
     * workflow workflow_status code contains unique names for given code prefix.
     *
     * @author konrad.dynowski
     */
    @When("^I update case workflow statuses to \"([^\"]*)\" based on case description$")
    public void iUpdateCaseWorkflowStatusesToBasedOnCaseDescription(String statusName) {
        String updateQuery = """
                UPDATE workflow_workitem
                SET
                    status_id = (
                        SELECT
                            id
                        FROM
                            workflow_statuses
                        WHERE
                                name LIKE '%%%1$s'
                            AND code LIKE 'S_WLM_CA%%'
                    ),
                    status_code = (
                        SELECT
                            code
                        FROM
                            workflow_statuses
                        WHERE
                                name LIKE '%%%1$s'
                            AND code LIKE 'S_WLM_CA%%'
                    ), --status_code from status information query,
                    latest_action_reason_id = '1280'
                WHERE
                    entity_key_num IN (
                        SELECT
                            case_key
                        FROM
                            cases
                        WHERE
                            case_description LIKE '%%%1$s%%'
                )
                """.formatted(statusName);
        System.out.println(updateQuery);
        databaseDataHandler = DatabaseDataHandler.initDatabaseDataHandler();
        databaseDataHandler.executeUpdateStatementAndCommit(updateQuery);
    }

    @When("^I update workflow statuses to \"([^\"]*)\" for customers of \"([^\"]*)\" orgunit$")
    public void iUpdateWorkflowStatusesToForCustomersOfOrgunit(String status, String ignored) {
        String statusPrefix;
        String statusActive = StatusInformationHelper.getStatusActiveFlag(status);

        if (status.length() >= 3) {
            statusPrefix = status.substring(status.length() - 3);
            System.out.println(statusPrefix);
        } else {
            throw new IllegalArgumentException("Status code is too short");
        }
        databaseDataHandler = DatabaseDataHandler.initDatabaseDataHandler();
        String query1 = """
                UPDATE
                    alert_header
                SET
                    ww_status_id = (
                        select
                            ID
                        from
                            WORKFLOW_STATUSES
                        where
                            code = '%1$s'
                            and deleted = 'N'
                    ),
                    ww_status_code = '%1$s',
                    ww_latest_action_reason_id = (
                        select
                            ID
                        from
                            WORKFLOW_ACTION_REASONS
                        where
                            CODE = 'SRV001'
                    ),
                    WW_STATUS_ACTIVE_FLAG = '%3$s'
                where
                    alert_key in (
                        select
                            alert_key
                        from
                            alert_header
                        where
                            SUBJECT_ID like '%%NAT_W%%%2$s'
                    )""".formatted(status, statusPrefix, statusActive);
        databaseDataHandler.executeUpdateStatementAndCommit(query1);

        databaseDataHandler = DatabaseDataHandler.initDatabaseDataHandler();
        String query2 = """
                UPDATE
                    WORKFLOW_WORKITEM
                SET
                    status_id = (
                        select
                            ID
                        from
                            WORKFLOW_STATUSES
                        where
                            code = '%1$s'
                            and deleted = 'N'
                    ),
                    status_code = '%1$s',
                    latest_action_reason_id = (
                        select
                            ID
                        from
                            WORKFLOW_ACTION_REASONS
                        where
                            CODE = 'SRV001'
                    )
                where
                    entity_key_num in (
                        select
                            w.entity_key_num
                        from
                            workflow_workitem w
                            join alert_header ah on w.entity_key_num = ah.alert_key
                        where
                            ah.alert_key in (
                                select
                                    alert_key
                                from
                                    alert_header
                                where
                                    SUBJECT_ID like '%%NAT_W%%%2$s'
                            )
                    )
                    and entity_name = 'WL Alert'""".formatted(status, statusPrefix);
        databaseDataHandler.executeUpdateStatementAndCommit(query2);

        databaseDataHandler = DatabaseDataHandler.initDatabaseDataHandler();
        String query3 = """
                update
                    alert_reasons
                SET
                    reason_outcome_id = 'R_WLM_WL_089'
                where
                    alert_key in (
                        select
                            ar.alert_key
                        from
                            alert_reasons ar
                            join alert_header ah on ar.alert_key = ah.alert_key
                        where
                            ah.alert_key in (
                                select
                                    alert_key
                                from
                                    alert_header
                                where
                                    SUBJECT_ID like '%%NAT_W%%%2$s'
                            )
                    )""".formatted(status, statusPrefix);
        databaseDataHandler.executeUpdateStatementAndCommit(query3);
    }

    @When("^I update workflow statuses to \"([^\"]*)\" for transactions with 57_bic pointing to it$")
    public void iUpdateWorkflowStatusesToForTransactionsWith57bicPointingToIt(String status) {
        String startString = status.substring(status.length() - 3);
        String statusActive = StatusInformationHelper.getStatusActiveFlag(status);
        databaseDataHandler = DatabaseDataHandler.initDatabaseDataHandler();
        String query1 = """
                UPDATE
                    alert_header
                SET
                    ww_status_id = (
                        select
                            ID
                        from
                            WORKFLOW_STATUSES
                        where
                            code = '%1$s'
                            and deleted = 'N'
                    ),
                    ww_status_code = '%1$s',
                    ww_latest_action_reason_id = (
                        select
                            ID
                        from
                            WORKFLOW_ACTION_REASONS
                        where
                            CODE = 'SRV001'
                    ),
                    WW_STATUS_ACTIVE_FLAG = '%3$s'
                where
                    alert_key in (
                        select
                            tw.alert_key
                        from
                            transaction_worklist tw
                        where
                            tw.at_txn_57_bic like '%2$s%%'
                    )""".formatted(status, startString, statusActive);
        databaseDataHandler.executeUpdateStatementAndCommit(query1);
        databaseDataHandler = DatabaseDataHandler.initDatabaseDataHandler();

        String query2 = """
                UPDATE
                    WORKFLOW_WORKITEM
                SET
                    status_id = (
                        select
                            ID
                        from
                            WORKFLOW_STATUSES
                        where
                            code = '%1$s'
                            and deleted = 'N'
                    ),
                    status_code = '%1$s',
                    latest_action_reason_id = (
                        select
                            ID
                        from
                            WORKFLOW_ACTION_REASONS
                        where
                            CODE = 'SRV001'
                    )
                where
                    entity_key_num in (
                        select
                            w.entity_key_num
                        from
                            workflow_workitem w
                            join alert_header ah on w.entity_key_num = ah.alert_key
                        where
                            alert_key in (
                                select
                                    alert_key
                                from
                                    transaction_worklist
                                where
                                    at_txn_57_bic like '%2$s%%'
                            )
                    )
                    and entity_name = 'WL Alert'""".formatted(status, startString);
        databaseDataHandler.executeUpdateStatementAndCommit(query2);

        databaseDataHandler = DatabaseDataHandler.initDatabaseDataHandler();
        String query3 = """
                update
                    alert_reasons
                SET
                    reason_outcome_id = 'R_WLM_WL_089'
                where
                    alert_key in (
                        select
                            ar.alert_key
                        from
                            alert_reasons ar
                            join alert_header ah on ar.alert_key = ah.alert_key
                        where
                            ah.alert_key in (
                                select
                                    alert_key
                                from
                                    transaction_worklist
                                where
                                    at_txn_57_bic like '%2$s%%'
                            )
                    )""".formatted(status, startString);
        databaseDataHandler.executeUpdateStatementAndCommit(query3);
    }

    @When("I fetch orgunits from the database")
    public void iFetchOrgunitsFromTheDatabase() {
        databaseDataHandler = DatabaseDataHandler.initDatabaseDataHandler();
        HashSet<Orgunit> orgunitHashSet = databaseDataHandler.getOrgunits();
        CommonDataHolder.getInstance().setOrgunits(orgunitHashSet);
    }

    @Then("^I assert that \"(.*)\" has value \"(.*)\" in column \"(.*)\" in CUSTOMERS table$")
    public void iAssertThatColumnContainValueCustomers(String customer, String value, String column) {
        databaseDataHandler = DatabaseDataHandler.initDatabaseDataHandler();
        String query = String.format("SELECT %s FROM CUSTOMERS WHERE CUSTOMER_ID LIKE '%s\\_%%' ESCAPE '\\'", column, customer);
        System.out.println(query);
        String result = databaseDataHandler.executeSelectStatementAndGetSpecificColumn(query, column);
        assertThat(result).contains(value);
    }

    @Then("^I assert that \"(.*)\" has value \"(.*)\" in column \"(.*)\" in ACCOUNTS table$")
    public void iAssertThatColumnContainValueAccounts(String account, String value, String column) {
        databaseDataHandler = DatabaseDataHandler.initDatabaseDataHandler();
        String query = String.format("SELECT %s FROM ACCOUNTS WHERE ACCOUNT_ID LIKE '%s\\_%%' ESCAPE '\\'", column, account);
        System.out.println(query);
        String result = databaseDataHandler.executeSelectStatementAndGetSpecificColumn(query, column);
        if ("SYSDATE".equalsIgnoreCase(value)) {
            String datePart = result.substring(0, 10);
            LocalDate dbDate = LocalDate.parse(datePart);
            LocalDate today = LocalDate.now();
            if (!dbDate.equals(today)) {
                throw new AssertionError(
                        String.format(
                                "Expected %s to be today's date (%s) but was %s", column, today, dbDate));
            }
        } else if ("EMPTY".equalsIgnoreCase(value)) {
            if (result != null && !result.trim().isEmpty()) {
                throw new AssertionError(
                        String.format("Expected %s to be empty but was '%s'", column, result));
            }
        } else {
            assertThat(result).contains(value);
        }
    }

    @Then("^I assert that record with \"(.*)\" in column \"(.*)\" has value \"(.*)\" in column \"(.*)\" in \"(.*)\" " +
          "table$")
    public void iAssertThatColumnContainValueInTable(String keyValue, String keyColumn, String expectedValue,
                                                     String column, String table) {
        databaseDataHandler = DatabaseDataHandler.initDatabaseDataHandler();
        String query = String.format("SELECT %s FROM %s WHERE %s LIKE '%s\\_%%' ESCAPE '\\'", column, table, keyColumn, keyValue);
        System.out.println(query);
        String result = databaseDataHandler.executeSelectStatementAndGetSpecificColumn(query, column);
        if ("SYSDATE".equalsIgnoreCase(expectedValue)) {
            if (result == null || result.trim().isEmpty()) {
                throw new AssertionError(String.format("Expected %s to have SYSDATE but was null/empty", column));
            }
            String datePart = result.substring(0, 10);
            LocalDate dbDate = LocalDate.parse(datePart);
            LocalDate today = LocalDate.now();
            if (!dbDate.equals(today)) {
                throw new AssertionError(
                        String.format("Expected %s to be today's date (%s) but was %s", column, today, dbDate)
                );
            }
        } else if ("EMPTY".equalsIgnoreCase(expectedValue)) {
            if (result != null && !result.trim().isEmpty()) {
                throw new AssertionError(
                        String.format("Expected %s to be empty but was '%s'", column, result));
            }
        } else {
            assertThat(result).contains(expectedValue);
        }
    }

    @Given("^The \"(.*)\" is present in \"(.*)\" column in  \"(.*)\" table")
    public void theValueIsPresentInTable(String value, String column, String table) throws Exception {
        databaseDataHandler = DatabaseDataHandler.initDatabaseDataHandler();
        String query = String.format("select count(1) as valueCount from %s where %s LIKE '%s\\_%%' ESCAPE '\\'", table, column,
                value);
        String result = databaseDataHandler.executeSelectStatementAndGetSpecificColumn(query, "valueCount");
        System.out.println(query);
        if (!result.equalsIgnoreCase("1")) {
            throw new Exception(
                    String.format(
                            "Expected exactly 1 record for value '%s' in column '%s' in table '%s', but got %s",
                            value, column, table, result));
        }

    }

    @Given("^The \"(.*)\" is not present in \"(.*)\" column in \"(.*)\" table$")
    public void theRecordIsNotPresentInAnyTable(String keyValue, String keyColumn, String table) throws Exception {
        databaseDataHandler = DatabaseDataHandler.initDatabaseDataHandler();
        String query = String.format("select count(1) as valueCount from %s where %s LIKE '%s\\_%%' ESCAPE '\\'", table, keyColumn,
                keyValue);
        String result = databaseDataHandler.executeSelectStatementAndGetSpecificColumn(query, "valueCount");
        System.out.println(query);
        if (!result.equalsIgnoreCase("0")) {
            throw (new Exception("Value exist in db!"));
        }
    }

    // -----------------------------------------------------------------------
    // GEP-69 – fingerprint coverage (logic lives in Gep69FingerprintSupport)
    // -----------------------------------------------------------------------

    private final Gep69FingerprintSupport gep69 = new Gep69FingerprintSupport();

    @When("I remember GEP-69 fingerprint state for cases")
    public void iRememberGep69FingerprintStateForCases(List<String> caseKeys) {
        gep69.rememberStateForCases(caseKeys);
    }

    @When("I remember all GEP-69 negative case fingerprint states")
    public void iRememberAllGep69NegativeCaseFingerprintStates() {
        gep69.rememberAllNegativeStates();
    }

    @When("I remember all GEP-69 positive case fingerprint states")
    public void iRememberAllGep69PositiveCaseFingerprintStates() {
        gep69.rememberAllPositiveStates();
    }

    @Then("GEP-69 positive cases have updated fingerprint, rescore flag and timestamp")
    public void gep69PositiveCasesHaveUpdatedFingerprintRescoreFlagAndTimestamp(List<String> caseKeys) {
        gep69.assertPositiveCases(caseKeys, CommonDataHolder.getInstance().getCurrentTimestmap());
    }

    @Then("all GEP-69 positive cases have updated fingerprint, rescore flag and timestamp")
    public void allGep69PositiveCasesHaveUpdatedFingerprintRescoreFlagAndTimestamp() {
        gep69.assertAllPositiveCases(CommonDataHolder.getInstance().getCurrentTimestmap());
    }

    @Then("all GEP-69 negative cases keep fingerprint and rescore markers unchanged")
    public void allGep69NegativeCasesKeepFingerprintAndRescoreMarkersUnchanged() {
        gep69.assertAllNegativeCases(CommonDataHolder.getInstance().getCurrentTimestmap());
    }

}
