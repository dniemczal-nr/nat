package com.netreveal.glue;

import com.netreveal.support.*;
import com.netreveal.support.helperRecords.*;
import com.util.*;
import io.cucumber.datatable.*;
import io.cucumber.java.en.*;
import org.apache.logging.log4j.*;

import java.io.*;
import java.text.*;
import java.util.*;

import static com.google.common.truth.Truth.*;

public class DatabaseStepDefs {
    private static final Logger logger = LogManager.getLogger();
    private ScenarioDataContainer scenarioDataContainer = ScenarioDataContainer.getInstance();
    private DatabaseDataHandler databaseDataHandler;
    private NetRevealDatabase netRevealDatabase = NetRevealDatabase.initDatabase();
    private TestDataHandler testDataHandler = TestDataHandler.getInstance();
    private Utils utils = new Utils();

    @Given("I get and store NetReveal users data from DB")
    public void iGetAndStoreNetRevealUsersDataFromDb() {
        databaseDataHandler = DatabaseDataHandler.initDatabaseDataHandler();
        databaseDataHandler.storeAllUsersData();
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
        testDataHandler.getAndStoreListOfAtTransactionGroupIdsFromResponseInfo();
        databaseDataHandler = DatabaseDataHandler.initDatabaseDataHandler();
        databaseDataHandler.getFromDbAndStoreAlertsFromAtTransactionGroupIdList(
                scenarioDataContainer.getList("atTransactionGroupIdList"));
    }

    @When("I get from DB and store list of alerts that have been generated from remembered CUSTOMERS file")
    public void iGetFromDbAndStoreListOfAlertsThatHaveBeenGeneratedFromRememberedCustomersFile() {
        String fileName = utils.getVariable("rememberedFileName");
        databaseDataHandler = DatabaseDataHandler.initDatabaseDataHandler();
        databaseDataHandler.getFromDbAndStoreAlertsDataGeneratedInBatchProcessOnDateSpecified(
                testDataHandler.getListOfCustomersIdsFromCustomerFile(fileName), testDataHandler.readLocalFile(
                        Config.getCustomerTestFilesPath() + File.separator
                                + "lastCustomersPutDate.txt"));
    }

    @When("I check if any alerts associated with remembered CustomersIds list still exist in DB")
    public void iGetFromDbAndStoreListOfAlertsAssociatedWithRememberedCustomersIdsListThatHaveEverBeenGenerated() {
        databaseDataHandler = DatabaseDataHandler.initDatabaseDataHandler();
        databaseDataHandler.getFromDbAndStoreAlertsDataGeneratedInBatchProcessOnDateSpecified(
                scenarioDataContainer.getList("rememberedList"), "1999-09-09");
        if (scenarioDataContainer.getAlerts().size() > 0) {
            scenarioDataContainer.putValue("doOldAlertsExists", "yes");
        } else {
            scenarioDataContainer.putValue("doOldAlertsExists", "no");
        }
    }

    @When("I get and store the date of the last QA build from the DB")
    public void iGetAndStoreTheDateOfTheLastQaBuildFromDb() {
        databaseDataHandler = DatabaseDataHandler.initDatabaseDataHandler();
        String date = databaseDataHandler.getDateTimeOfLastQaBuild().substring(0, 16);
        scenarioDataContainer = ScenarioDataContainer.getInstance();
        scenarioDataContainer.putValue("dateOfLastQaBuild", date);
    }

    @When("I check & store CURRENTDAY date in NetReveal DB")
    public void iCheckAndStoreCurrentDayDateInNetRevealDb() {
        databaseDataHandler = DatabaseDataHandler.initDatabaseDataHandler();
        String currentDay = databaseDataHandler.getFromQueryResultFirstValueOfColumn(
                "select CURRENTDAY from calendar_state", "CURRENTDAY");
        logger.info("CURRENTDAY: " + currentDay);
        scenarioDataContainer.putValue("CURRENTDAY", currentDay);
    }

    @Then("I check if there exists new AML detection process for current ENDOFDAY in amlorch_job_run "
            + "DB table")
    public void iCheckIfThereExistsNewAmlDetectionProcessForCurrentEndofdayInAmlorchJobRunDbTable() {
        databaseDataHandler = DatabaseDataHandler.initDatabaseDataHandler();
        String endOfDayFormatted = utils.getDateFromValueWithoutSeparators(
                scenarioDataContainer.getValue("endofday"));
        String query = "SELECT amr.START_DATE FROM amlorch_job_run amr\n"
                + "WHERE 1=1 \n"
                + "AND to_char(amr.START_DATE, 'YYYY-MM-DD') = '" + endOfDayFormatted + "'\n"
                + "AND amr.STATUS in ('RUNNING', 'SUCCEEDED')\n"
                + "AND amr.DOMAIN_CODE = 'SUSPICIOUS_ACTIVITY'\n"
                + "AND amr.PROCESS_NAME = 'AML_ProcessingAndTagging'";
        int attempts = 300;
        String message = "";
        boolean doesEntryExist = databaseDataHandler.getFromQueryResultFirstValueOfColumn(
                query, "START_DATE") != null;
        while (!doesEntryExist && attempts > 0) {
            utils.waitFor("1");
            doesEntryExist = databaseDataHandler.getFromQueryResultFirstValueOfColumn(
                    query, "START_DATE") != null;
            if (!doesEntryExist) {
                message = "Waiting to find expected entry in amlorch_job_run. " + --attempts
                        + " attempts left.";
                logger.info(message);
            }
        }
        String startDateColumnValue = databaseDataHandler.getFromQueryResultFirstValueOfColumn(
                query, "START_DATE");
        message = "I checked if the entry in amlorch_job_run exists for current ENDOFDAY using the query: \n"
                + query + "\n";
        if (attempts > 0) {
            logger.info(message);
        } else {
            message += "\nThere is no expected entry in amlorch_job_run.\n";
            logger.error(message);
        }
        assertWithMessage(message).that(startDateColumnValue != null).isTrue();
    }

    @When("I get and store START_DATE of last AML detection entry from amlorch_job_run DB table")
    public void iGetLastDateOfEventTimestampFromSmbdDetectionDbTable() throws ParseException {
        databaseDataHandler = DatabaseDataHandler.initDatabaseDataHandler();
        String query = "SELECT amr.START_DATE FROM amlorch_job_run amr\n"
                + "WHERE 1=1 \n"
                + "AND amr.STATUS in ('RUNNING', 'SUCCEEDED')\n"
                + "AND amr.DOMAIN_CODE = 'SUSPICIOUS_ACTIVITY'\n"
                + "AND amr.PROCESS_NAME = 'AML_ProcessingAndTagging'"
                + "ORDER BY amr.CREATED_TIMESTAMP DESC\n"
                + "FETCH FIRST 1 ROWS ONLY";
        String startDate = databaseDataHandler.getFromQueryResultFirstValueOfColumn(query, "START_DATE");
        logger.info("START_DATE of last AML detection entry: '" + startDate + "'\n -> obtained as result of the query:\n"
                + query + "\n");
        startDate = utils.getDateFormatted(startDate, "yyyy-MM-dd");
        scenarioDataContainer.putValue("startDate", startDate);
    }

    @When("I update CURRENTDAY value in calendar_state DB table if the date is earlier than ENDOFDAY date")
    public void iUpdateCurrentdayValueInCalendarStateDbTableIfTheDateIsEarlierThanEndofdayDate() {
        databaseDataHandler = DatabaseDataHandler.initDatabaseDataHandler();
        String endOfDate = scenarioDataContainer.getValue("endofday");
        String endOfDayFormatted = utils.getDateFromValueWithoutSeparators(endOfDate);
        String currentDayFormatted = utils.getDateFromValueWithoutSeparators(scenarioDataContainer.getValue("CURRENTDAY"));
        boolean isCurrentDayEarlierThanEndOfDay = utils.compareTwoStringDates(currentDayFormatted, "yyyy-MM-dd",
                endOfDayFormatted, "yyyy-MM-dd") < 0;
        if (isCurrentDayEarlierThanEndOfDay) {
            databaseDataHandler.updateCurrentdayInDb(endOfDate);
        }
    }

    @Then("I assert that data for generated Batch alert in DB is consistent with values below:")
    public void iAssertThatDataForGeneratedBatchAlertInDbIsConsistentWithValuesBelow(DataTable dataTable) {
        List<Map<String, String>> listOfValuesMaps = dataTable.asMaps(String.class, String.class);
        boolean result = testDataHandler.isExpectedAlertDataAndDataFromDbConsistent(listOfValuesMaps);
        assertWithMessage(scenarioDataContainer.getValue("finalMessage")).that(result).isTrue();
    }

    @Then("I assert that data for generated Batch alerts in DB is correct")
    public void iAssertThatDataForGeneratedBatchAlertInDbIsCorrect()
            throws Exception {
        String fileName = utils.getVariable("rememberedFileName");
        LinkedHashMap<String, String> result = testDataHandler.verifyDbDataOfAllGeneratedBatchAlerts(fileName);
        assertWithMessage(result.get("finalMessage")).that(Boolean.parseBoolean(result.get("verificationResult")))
                .isTrue();
    }

    @Then("^The remembered customer is present in Customers table")
    public void theRememberedCustomerIsPresentInCustomersTable() {
        databaseDataHandler = DatabaseDataHandler.initDatabaseDataHandler();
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
            System.out.println(statusPrefix);
        } else {
            throw new IllegalArgumentException("Status code is too short");
        }
        databaseDataHandler = DatabaseDataHandler.initDatabaseDataHandler();
        String query1 = String.format(
                "UPDATE alert_header " +
                        "SET ww_status_id = (" +
                        "select ID from WORKFLOW_STATUSES where code = '%1$s' and deleted = 'N'" +
                        "), ww_status_code = '%1$s', " +
                        "ww_latest_action_reason_id = (" +
                        "select ID from WORKFLOW_ACTION_REASONS where CODE = 'SRV001'" +
                        "), WW_STATUS_ACTIVE_FLAG = '%3$s' " +
                        "where alert_key in (" +
                        "select alert_key from alert_header where SUBJECT_ID like '%%NAT_W%%%2$s'" +
                        ")", status, statusPrefix, statusActive);
        databaseDataHandler.executeUpdateStatementAndCommit(query1);

        databaseDataHandler = DatabaseDataHandler.initDatabaseDataHandler();
        String query2 = String.format(
                "UPDATE WORKFLOW_WORKITEM " +
                        "SET status_id = (" +
                        "select ID from WORKFLOW_STATUSES where code = '%1$s' and deleted = 'N'" +
                        "), status_code = '%1$s', " +
                        "latest_action_reason_id = (" +
                        "select ID from WORKFLOW_ACTION_REASONS where CODE = 'SRV001'" +
                        ") where entity_key_num in (" +
                        "select w.entity_key_num from workflow_workitem w " +
                        "join alert_header ah on w.entity_key_num = ah.alert_key " +
                        "where ah.alert_key in (" +
                        "select alert_key from alert_header where SUBJECT_ID like '%%NAT_W%%%2$s'" +
                        ")" +
                        ") and entity_name = 'WL Alert'", status, statusPrefix);
        databaseDataHandler.executeUpdateStatementAndCommit(query2);

        databaseDataHandler = DatabaseDataHandler.initDatabaseDataHandler();
        String query3 = String.format(
                "update alert_reasons SET reason_outcome_id = 'R_WLM_WL_089' where alert_key in (" +
                        "select ar.alert_key from alert_reasons ar " +
                        "join alert_header ah on ar.alert_key = ah.alert_key " +
                        "where ah.alert_key in (" +
                        "select alert_key from alert_header where SUBJECT_ID like '%%NAT_W%%%2$s'" +
                        ")" +
                        ")", status, statusPrefix);
        databaseDataHandler.executeUpdateStatementAndCommit(query3);
    }

    @When("I fetch orgunits from the database")
    public void iFetchOrgunitsFromTheDatabase() {
        databaseDataHandler = DatabaseDataHandler.initDatabaseDataHandler();
        HashSet<Orgunit> orgunitHashSet = databaseDataHandler.getOrgunits();
        CommonDataHolder.getInstance().setOrgunits(orgunitHashSet);
    }
}