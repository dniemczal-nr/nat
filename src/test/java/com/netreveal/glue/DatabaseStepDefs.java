package com.netreveal.glue;

import com.netreveal.support.*;
import io.cucumber.datatable.DataTable;
import io.cucumber.java.en.Given;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;

import java.text.ParseException;
import java.util.List;
import java.util.Map;

import static com.google.common.truth.Truth.assertThat;

public class DatabaseStepDefs {
    private ScenarioDataContainer scenarioDataContainer;
    private DatabaseDataHandler databaseDataHandler;
    private TestDataHandler testDataHandler;

    @Given("I get and store NetReveal users data from DB")
    public void iGetAndStoreNetRevealUsersDataFromDb() {
        databaseDataHandler = DatabaseDataHandler.initDatabaseDataHandler();
        databaseDataHandler.storeAllUsersData();
    }

    @Then("^I make sure that on DB Timestamps have same value for remembered Alert ID$")
    public void iMakeSureThatOnDbTimestampsHaveSameWalueForRememberedAlertId() {
        databaseDataHandler = DatabaseDataHandler.initDatabaseDataHandler();
        assertThat(databaseDataHandler.checkTimestampsForId()).isTrue();
    }

    @Then("^I make sure that on DB prescreen flag have expected value for remembered customer ID$")
    public void iMakeSureThatNnDBPrescreenFlagHaveExpectedValueForRememberedCustomerId() {
        databaseDataHandler = DatabaseDataHandler.initDatabaseDataHandler();
        assertThat(databaseDataHandler.checkPrescreenFlag()).isTrue();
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

    @When("I look for on DB lookup table with value \"([^\"]*)\" for \"([^\"]*)\" lookup queue$")
    public void iLookForOnDBLookupTableWithValueForLookupQueue(String value ,String queue) {
        databaseDataHandler = DatabaseDataHandler.initDatabaseDataHandler();
        assertThat(databaseDataHandler.checkValuesOnLookupTable(queue).equals(value)).isTrue();
    }

    @When("I see alert on DB with \"([^\"]*)\" customer code and \"([^\"]*)\" flag value and remembered customer$")
    public void iSeeAlertNnDBWithValuesAndRememberedCustomer(String customerCategoryCode, String flag)
            throws InterruptedException {
        databaseDataHandler = DatabaseDataHandler.initDatabaseDataHandler();
        assertThat(databaseDataHandler.checkValuesOnAlertTable(customerCategoryCode,flag)).isTrue();
    }

    @Then("I see alert on DB and check first assign timestamp for remembered customer$")
    public void iSeeAlertOnDBAndCheckFirstAssignTimestampFforRememberedCustomer()
            throws InterruptedException, ParseException {
        databaseDataHandler = DatabaseDataHandler.initDatabaseDataHandler();
        assertThat(databaseDataHandler.checkAssignTimestampOnAlertTable()).isTrue();
    }

    @Then("I see alert on DB and check create timestamp for remembered customer$")
    public void iSeeAlertOnDBAndCheckCreateTimestampFforRememberedCustomer()
            throws InterruptedException, ParseException {
        databaseDataHandler = DatabaseDataHandler.initDatabaseDataHandler();
        assertThat(databaseDataHandler.checkCreateTimestampOnAlertTable()).isTrue();
    }

    @When("I see alert on DB and check close timestamp for remembered customer$")
    public void iSeeAlertOnDBAndCheckCloseFforRememberedCustomer()
            throws InterruptedException, ParseException {
        databaseDataHandler = DatabaseDataHandler.initDatabaseDataHandler();
        assertThat(databaseDataHandler.checkCloseTimestampOnAlertTable()).isTrue();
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

    @Then("I assert that selected values of customer details are present on DB$")
    public void iAssertThatSelectedValuesOfAlertDetailsArePresentOnCustomerDetailsPage() throws ParseException {
        databaseDataHandler = DatabaseDataHandler.initDatabaseDataHandler();
        assertThat(databaseDataHandler.checkKYBFieldsCustomers()).isTrue();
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
}