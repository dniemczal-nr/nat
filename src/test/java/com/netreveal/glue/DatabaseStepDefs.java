package com.netreveal.glue;

import com.netreveal.support.*;
import io.cucumber.datatable.DataTable;
import io.cucumber.java.en.Given;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;

import java.util.List;
import java.util.Map;

//FORBEASTCORE
public class DatabaseStepDefs {
    private ScenarioDataContainer scenarioDataContainer;
    private DatabaseDataGetter databaseDataGetter;
    private TestDataHandler testDataHandler;

    @Given("I get and store NetReveal users data from DB")
    public void iGetAndStoreNetRevealUsersDataFromDb() {
        databaseDataGetter = DatabaseDataGetter.initDatabaseDataGetter();
        databaseDataGetter.storeAllUsersData();
    }

    @Given("I get and store example WLM alerts from DB")
    public void iGetAndStoreExampleWlmAlertsFromDb() {
        databaseDataGetter = DatabaseDataGetter.initDatabaseDataGetter();
        databaseDataGetter.storeExampleWlmAlertsData();
    }

    @When("I search in DB and store an Alert Id that meets the following conditions:")
    public void iSearchInDbAndStoreAlertsThatMeetsTheFollowingConditions(DataTable dataTable) {
        List<Map<String, String>> listOfConditionMaps = dataTable.asMaps(String.class, String.class);
        databaseDataGetter = DatabaseDataGetter.initDatabaseDataGetter();
        databaseDataGetter.getAndStoreWlmAlertIdThatMeetsConditions(listOfConditionMaps);
    }

    @When("I get from DB and store list of alerts that have just been generated from RT messages")
    public void iGetFromDbAndStoreListOfAlertsThatHaveJustBeenGeneratedFromRtMessages() {
        scenarioDataContainer = ScenarioDataContainer.getInstance();
        testDataHandler = new TestDataHandler();
        testDataHandler.getAndStoreListOfAtTransactionGroupIdsFromResponseInfo();
        databaseDataGetter = DatabaseDataGetter.initDatabaseDataGetter();
        databaseDataGetter.getFromDbAndStoreAlertsFromAtTransactionGroupIdList(
                scenarioDataContainer.getList("atTransactionGroupIdList"));
    }

    @When("I get from DB and store list of alerts that have been generated on {string} from CUSTOMERS file {string}")
    public void iGetFromDbAndStoreListOfAlertsThatHaveBeenGeneratedOnFromCustomersFile(String date, String fileName) {
        scenarioDataContainer = ScenarioDataContainer.getInstance();
        testDataHandler = new TestDataHandler();
        databaseDataGetter = DatabaseDataGetter.initDatabaseDataGetter();
        databaseDataGetter.getFromDbAndStoreAlertsDataGeneratedInBatchProcessOnDateSpecified(
                testDataHandler.getListOfCustomerIdsFromCustomerFile(fileName), date);
    }

    @Then("I assert that data for generated Batch alert in DB is consistent with values below:")
    public void iAssertThatDataForGeneratedBatchAlertInDbIsConsistentWithValuesBelow(DataTable dataTable) {
        List<Map<String, String>> listOfValuesMaps = dataTable.asMaps(String.class, String.class);
        testDataHandler = new TestDataHandler();
        databaseDataGetter = DatabaseDataGetter.initDatabaseDataGetter();
        testDataHandler.isExpectedAlertDataAndDataFromDbConsistent(listOfValuesMaps);
    }
}