package com.netreveal.glue;

import com.netreveal.support.*;
import io.cucumber.datatable.DataTable;
import io.cucumber.java.en.Given;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;

import java.util.List;
import java.util.Map;

import static com.google.common.truth.Truth.assertThat;

public class DatabaseStepDefs {
    private final Logger logger = LogManager.getLogger(this);
    private ScenarioDataContainer scenarioDataContainer;
    private DatabaseDataHandler databaseDataHandler;
    private TestDataHandler testDataHandler;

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
    public void iGetFromDbAndStoreListOfAlertsThatHaveBeenGeneratedOnFromCustomersFile(String fileName) {
        scenarioDataContainer = ScenarioDataContainer.getInstance();
        testDataHandler = new TestDataHandler();
        databaseDataHandler = DatabaseDataHandler.initDatabaseDataHandler();
        String dateOfLastQaBuild = scenarioDataContainer.getValue("dateOfLastQaBuild");
        databaseDataHandler.getFromDbAndStoreAlertsDataGeneratedInBatchProcessOnDateSpecified(
                testDataHandler.getListOfCustomerIdsFromCustomerFile(fileName), dateOfLastQaBuild);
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
        String signals = databaseDataHandler.executeSelectStatementAndGetSpecificColumn("select count(1) as SIGNALS from calendar_signal\n"
                + "where signal_group_name = 'WLM Full'\n"
                + "and orgunit_code = 'SHARED'\n"
                + "and business_day = (\n"
                + "    select to_char(current_timestamp,'yyyymmdd') from dual\n"
                + ")", "SIGNALS");
        CommonDataHolder.getInstance().setNumberOfSignals(Integer.parseInt(signals));
        System.out.println("SIGNALS_INITIALLY: " + signals);
    }

    @Then("^I wait to have increased number of deleted full screening signals than stored for \"([^\"]*)\" seconds$")
    public void iWaitToHaveIncreasedNumberOfDeletedFullScreeningSignalsThanStoredForSeconds(String sSeconds) throws Exception {
        Waits waits = new Waits();
        int seconds = Integer.parseInt(sSeconds);
        String query = "select count(1) as SIGNALS from calendar_signal\n"
                + "where signal_group_name = 'WLM Full'\n"
                + "and orgunit_code = 'SHARED'\n"
                + "and business_day = (\n"
                + "    select to_char(current_timestamp,'yyyymmdd') from dual\n"
                + ")\n"
                + "and deleted = 'Y'";
        databaseDataHandler = DatabaseDataHandler.initDatabaseDataHandler();
        final int previousSignals = CommonDataHolder.getInstance().getNumberOfSignals();
        int signals = Integer.parseInt(databaseDataHandler.executeSelectStatementAndGetSpecificColumn(query, "SIGNALS"));
        boolean isFinished = signals > previousSignals;
        for (int i = 0; i < seconds && !isFinished; i += 30) {
            waits.waitForSeconds("30");
            signals = Integer.parseInt(databaseDataHandler.executeSelectStatementAndGetSpecificColumn(query, "SIGNALS"));
            isFinished = signals > previousSignals;
        }
        if (isFinished) {
            logger.info("The WLM full signal has been deleted.");
        } else {
            logger.warn("The WLM full signal has not been deleted, or something went wrong. Marking the feature as failed");
            throw new Exception("Number of delted WLM calendar signals has not increased.");
        }
    }
}