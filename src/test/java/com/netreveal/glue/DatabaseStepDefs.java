package com.netreveal.glue;

import com.netreveal.support.*;
import io.cucumber.datatable.DataTable;
import io.cucumber.java.en.Given;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;

import java.util.List;
import java.util.Map;

import static com.google.common.truth.Truth.assertThat;

//FORBEASTCORE
public class DatabaseStepDefs {
    private ScenarioDataContainer scenarioDataContainer;
    private DatabaseDataHandler databaseDataHandler;
    private TestDataHandler testDataHandler;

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
        testDataHandler = new TestDataHandler();
        testDataHandler.getAndStoreListOfAtTransactionGroupIdsFromResponseInfo();
        databaseDataHandler = DatabaseDataHandler.initDatabaseDataHandler();
        databaseDataHandler.getFromDbAndStoreAlertsFromAtTransactionGroupIdList(
                scenarioDataContainer.getList("atTransactionGroupIdList"));
    }

    @When("I get from DB and store list of alerts that have been generated on {string} from CUSTOMERS file {string}")
    public void iGetFromDbAndStoreListOfAlertsThatHaveBeenGeneratedOnFromCustomersFile(String date, String fileName) {
        scenarioDataContainer = ScenarioDataContainer.getInstance();
        testDataHandler = new TestDataHandler();
        databaseDataHandler = DatabaseDataHandler.initDatabaseDataHandler();
        databaseDataHandler.getFromDbAndStoreAlertsDataGeneratedInBatchProcessOnDateSpecified(
                testDataHandler.getListOfCustomerIdsFromCustomerFile(fileName), date);
    }

    @When("I run an sql script to change some flags for the purposes of batch processing")
    public void iRunSqlScriptToChangeSomeFlagsForThePurposesOfBatchProcessing() {
        databaseDataHandler = DatabaseDataHandler.initDatabaseDataHandler();
        databaseDataHandler.changeZurichOrgUnitFlags();
    }

    @Then("I assert that data for generated Batch alert in DB is consistent with values below:")
    public void iAssertThatDataForGeneratedBatchAlertInDbIsConsistentWithValuesBelow(DataTable dataTable) {
        List<Map<String, String>> listOfValuesMaps = dataTable.asMaps(String.class, String.class);
        testDataHandler = new TestDataHandler();
        databaseDataHandler = DatabaseDataHandler.initDatabaseDataHandler();
        assertThat(testDataHandler.isExpectedAlertDataAndDataFromDbConsistent(listOfValuesMaps)).isTrue();
    }

    @Then("I assert that zurich OrgUnit flags are properly changed in DB")
    public void iAssertThatZurichOrgUnitFlagsAreProperlyChangedInDb() {
        assertThat(databaseDataHandler.isExampleZurichOrgUnitFlagSetToYes()).isTrue();
    }
}