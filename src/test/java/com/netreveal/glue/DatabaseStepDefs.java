package com.netreveal.glue;

import com.netreveal.support.*;
import com.util.Config;
import io.cucumber.datatable.DataTable;
import io.cucumber.java.en.Given;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;

import java.io.File;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

import static com.google.common.truth.Truth.assertThat;
import static com.google.common.truth.Truth.assertWithMessage;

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

    @When("I search in DB and store an Alert Id that meets the following conditions:")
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

    //zurichonly
    @Then("I assert that zurich OrgUnit flags are properly changed in DB")
    public void iAssertThatZurichOrgUnitFlagsAreProperlyChangedInDb() {
        assertThat(databaseDataHandler.isExampleZurichOrgUnitFlagSetToYes()).isTrue();
    }
}