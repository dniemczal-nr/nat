package com.netreveal.glue;

import com.netreveal.support.*;
import com.netreveal.support.helperRecords.Orgunit;
import com.util.Config;
import io.cucumber.datatable.DataTable;
import io.cucumber.java.en.Given;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;
import io.qameta.allure.Allure;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;

import java.io.File;
import java.io.IOException;
import java.util.*;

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

    @Given("I check if indexation has ended")
    public void iCheckIfIndexationHasEnded() {
        assertThat(databaseDataHandler.checkIfIndexationEnded()).isTrue();
    }

    @When("I search in DB and store an AlertCheckEntry Id that meets the following conditions:")
    public void iSearchInDbAndStoreAlertsThatMeetsTheFollowingConditions(DataTable dataTable) {
        List<Map<String, String>> listOfConditionMaps = dataTable.asMaps(String.class, String.class);
        databaseDataHandler.getAndStoreWlmAlertIdThatMeetsConditions(listOfConditionMaps);
    }

    @When("I search in DB and store not locked AlertCheckEntry Id that meets the following conditions:")
    public void iSearchInDbAndStoreNotLockedAlertsThatMeetsTheFollowingConditions(DataTable dataTable) {
        List<Map<String, String>> listOfConditionMaps = dataTable.asMaps(String.class, String.class);
        databaseDataHandler.getAndStoreNotLockedAlertIdThatMeetsConditions(listOfConditionMaps);
    }

    @When("I get from DB and store alerts that have just been generated from RT messages")
    public void iGetFromDbAndStoreListOfAlertsThatHaveJustBeenGeneratedFromRtMessages() {
        testDataHandler.getAndStoreListOfAtTransactionGroupIdsFromResponseInfo();
        databaseDataHandler.getFromDbAndStoreAlertsFromAtTransactionGroupIdList(
                scenarioDataContainer.getList("atTransactionGroupIdList"));
    }

    @Then("I assert that alert is generated based on file AmlDetection_positive.csv")
    public void iAssertThatAlertIsGeneratedBasedOnFileAmlDetectionPositiveCsv() throws IOException {
        databaseDataHandler.checkNumberOfGeneratedAlertsForSmbdForPositiveScenarios();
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
        databaseDataHandler.getFromDbAndStoreWlmAlertsDataGeneratedInBatchProcessAfterDate(
                testDataHandler.getListOfCustomersIdsFromCustomersFile(fileName), testDataHandler.readLocalFile(
                        saveDateFileSourcePath + File.separator + saveDateFileName), fullOrDelta);
    }

    @When("I get from DB and store {string} WLM alerts generated from remembered CUSTOMERS file after date from "
            + "{string} file located in {string} test files directory - if initial Batch Acquisition is done")
    public void iGetFromDbAndStoreAlertsGeneratedFromRemCustFileAfterDateFromFileLocInTestFilesDirIfBatchDone(
            String fullOrDelta,
            String saveDateFileName,
            String saveDateFileSource) {
        if (scenarioDataContainer.getValue("acquisitionDone").equals("true")) {
            String saveDateFileSourcePath = testDataHandler.getSpecifiedTestFilesLocalPath(saveDateFileSource);
            String fileName = scenarioDataContainer.getValue("rememberedFileName");
            databaseDataHandler.getFromDbAndStoreWlmAlertsDataGeneratedInBatchProcessAfterDate(
                    testDataHandler.getListOfCustomersIdsFromCustomersFile(fileName), testDataHandler.readLocalFile(
                            saveDateFileSourcePath + File.separator + saveDateFileName), fullOrDelta);
        }
    }

    @When("I get from DB and store {string} WLM alerts generated from remembered CUSTOMERS file after date {string}"
            + " - if initial Batch Acquisition is done")
    public void iGetFromDbAndStoreAlertsGeneratedFromRemCustomersFileAfterDateIfBatchDone(
            String fullOrDelta,
            String afterDate) {
        if (scenarioDataContainer.getValue("acquisitionDone").equals("true")) {
            String fileName = scenarioDataContainer.getValue("rememberedFileName");
            databaseDataHandler.getFromDbAndStoreWlmAlertsDataGeneratedInBatchProcessAfterDate(
                    testDataHandler.getListOfCustomersIdsFromCustomersFile(fileName), afterDate, fullOrDelta);
        }
    }

    @When("I get from DB and store {string} WLM alerts generated from remembered CUSTOMERS file after date from "
            + "{string} file located in {string} test files directory")
    public void iGetFromDbAndStoreAlertsGeneratedFromRemCustomersFileAfterDateFromFileLocInTestFilesDir(
            String fullOrDelta,
            String saveDateFileName,
            String saveDateFileSource) {
        String saveDateFileSourcePath = testDataHandler.getSpecifiedTestFilesLocalPath(saveDateFileSource);
        String fileName = scenarioDataContainer.getValue("rememberedFileName");
        databaseDataHandler.getFromDbAndStoreWlmAlertsDataGeneratedInBatchProcessAfterDate(
                testDataHandler.getListOfCustomersIdsFromCustomersFile(fileName), testDataHandler.readLocalFile(
                        saveDateFileSourcePath + File.separator + saveDateFileName), fullOrDelta);

    }

    @When("I get from DB and store AML alerts generated from remembered CUSTOMERS file after date from "
            + "{string} file located in {string} test files directory")
    public void iGetFromDbAndStoreAmlAlertsGeneratedFromRemCustomersFileAfterDateFromFileLocInTestFilesDir(
            String saveDateFileName,
            String saveDateFileSource) {
        String saveDateFileSourcePath = testDataHandler.getSpecifiedTestFilesLocalPath(saveDateFileSource);
        String fileName = scenarioDataContainer.getValue("rememberedFileName");
        databaseDataHandler.getFromDbAndStoreAmlAlertsDataGeneratedInBatchProcessAfterDate(
                testDataHandler.getListOfCustomersIdsFromCustomersFile(fileName), testDataHandler.readLocalFile(
                        saveDateFileSourcePath + File.separator + saveDateFileName));

    }

    @When("I get from DB and store CDD alerts generated from remembered CUSTOMERS file after date from "
            + "{string} file located in {string} test files directory - if initial Batch Acquisition is done")
    public void iGetFromDbAndStoreCddAlertsGeneratedFromRemCustFileAfterDateFromFileLocInTestFilesDirIfBatchDone(
            String saveDateFileName,
            String saveDateFileSource) {
        if (scenarioDataContainer.getValue("acquisitionDone").equals("true")) {
            String saveDateFileSourcePath = testDataHandler.getSpecifiedTestFilesLocalPath(saveDateFileSource);
            String fileName = scenarioDataContainer.getValue("rememberedFileName");
            databaseDataHandler.getFromDbAndStoreCddAlertsDataGeneratedInBatchProcessAfterDate(
                    testDataHandler.getListOfCustomersIdsFromCustomersFile(fileName), testDataHandler.readLocalFile(
                            saveDateFileSourcePath + File.separator + saveDateFileName));
        }
    }

    @When("I get from DB and store CDD alerts generated from remembered CUSTOMERS file after date from "
            + "{string} file located in {string} test files directory")
    public void iGetFromDbAndStoreCddAlertsGeneratedFromRemCustomersFileAfterDateFromFileLocInTestFilesDir(
            String saveDateFileName,
            String saveDateFileSource) {
        String saveDateFileSourcePath = testDataHandler.getSpecifiedTestFilesLocalPath(saveDateFileSource);
        String fileName = scenarioDataContainer.getValue("rememberedFileName");
        databaseDataHandler.getFromDbAndStoreCddAlertsDataGeneratedInBatchProcessAfterDate(
                testDataHandler.getListOfCustomersIdsFromCustomersFile(fileName), testDataHandler.readLocalFile(
                        saveDateFileSourcePath + File.separator + saveDateFileName));
    }

    @When("I get from DB and store CDD alerts generated from remembered CUSTOMERS file after date {string}"
            + " - if initial Batch Acquisition is done")
    public void iGetFromDbAndStoreCddAlertsGeneratedFromRemCustomersFileAfterDateIfBatchDone(
            String afterDate) {
        if (scenarioDataContainer.getValue("acquisitionDone").equals("true")) {
            String fileName = scenarioDataContainer.getValue("rememberedFileName");
            databaseDataHandler.getFromDbAndStoreCddAlertsDataGeneratedInBatchProcessAfterDate(
                    testDataHandler.getListOfCustomersIdsFromCustomersFile(fileName), afterDate);
        }
    }

    @When("I get from DB and store AML alerts generated from remembered CUSTOMERS file after date {string}"
            + " - if initial Batch Acquisition is done")
    public void iGetFromDbAndStoreAmlAlertsGeneratedFromRemCustomersFileAfterDateIfBatchDone(
            String afterDate) {
        if (scenarioDataContainer.getValue("acquisitionDone").equals("true")) {
            String fileName = scenarioDataContainer.getValue("rememberedFileName");
            databaseDataHandler.getFromDbAndStoreCddAlertsDataGeneratedInBatchProcessAfterDate(
                    testDataHandler.getListOfCustomersIdsFromCustomersFile(fileName), afterDate);
        }
    }

    @When("I clear any alert data previously retrieved from the DB")
    public void iClearAnyAlertDataPreviouslyRetreivedFromDb() {
        scenarioDataContainer.clearAlertCheckEntries();
    }

    @When("I check if any alerts associated with remembered CustomersIds list still exist in DB")
    public void iGetFromDbAndStoreListOfAlertsAssociatedWithRememberedCustomersIdsListThatHaveEverBeenGenerated() {
        databaseDataHandler.getFromDbAndStoreWlmAlertsDataGeneratedInBatchProcessAfterDate(
                scenarioDataContainer.getList("rememberedList"), "1999-09-09", "delta");
        if (scenarioDataContainer.getAlertCheckEntries().size() > 0) {
            scenarioDataContainer.putValue("doOldAlertsExists", "yes");
        } else {
            scenarioDataContainer.putValue("doOldAlertsExists", "no");
        }
    }

    @Then("I wait up to {int} seconds for alerts to appear in the DB - if the initial Batch Acquisition has completed")
    public void iWaitSecondsIfAnyWlmAlertsFromDbAppearedIfInitialBatchAcquisitionIsDone(int maxWaitTimeInSeconds) {
        if (scenarioDataContainer.getValue("acquisitionDone").equals("true")) {

            for (int count = 0; count <= maxWaitTimeInSeconds; count++) {
                int size = 0;
                try {
                    size = (scenarioDataContainer.getAlertCheckEntries() == null) ? 0 : scenarioDataContainer.getAlertCheckEntries().size();
                } catch (Exception e) {
                    size = 0;
                }

                if (size > 0) {
                    break;
                } else {
                    if (count == maxWaitTimeInSeconds) {
                        logger.warn("No Alert Check Entries were found after waiting {} seconds.", maxWaitTimeInSeconds);
                    } else {
                        logger.info("Checking for WLM alerts in DB - attempt No: {}", count);
                        utils.waitFor("1");
                    }
                }
            }

            boolean moreThanZeroEntries = scenarioDataContainer.getAlertCheckEntries() != null
                    && scenarioDataContainer.getAlertCheckEntries().size() > 0;
            String info;
            if (moreThanZeroEntries) {
                info = "There are " + scenarioDataContainer.getAlertCheckEntries().size()
                        + " Alert Entries stored. \n"
                        + " Example SubjectId: " + scenarioDataContainer.getAlertCheckEntries().get(0).getSubjectId()
                        + "\n Example AlertId: " + scenarioDataContainer.getAlertCheckEntries().get(1).getAlertId();
                logger.info(info);
                assertWithMessage(info).that(true).isTrue();
            } else {
                info = "No Alert Check Entries were found after waiting " + maxWaitTimeInSeconds + " seconds.";
                logger.error(info);
                assertWithMessage(info).that(false).isTrue();
            }
            Allure.addAttachment("Alert check details", info);
        } else {
            String info = "Initial batch acquisition probably has not been done.";
            logger.error(info);
            Allure.addAttachment("INFO", info);
            assertWithMessage(info).that(false).isTrue();
        }
    }

    @Then("I wait up to {int} seconds for WLM alerts to appear in the DB")
    public void iWaitSecondsIfAnyWlmAlertsFromDbAppeared(int maxWaitTimeInSeconds) {
        for (int count = 0; count <= maxWaitTimeInSeconds; count++) {
            int size = 0;
            try {
                size = (scenarioDataContainer.getAlertCheckEntries() == null) ? 0 : scenarioDataContainer.getAlertCheckEntries().size();
            } catch (Exception e) {
                size = 0;
            }

            if (size > 0) {
                break;
            } else {
                if (count == maxWaitTimeInSeconds) {
                    logger.warn("No Alert Check Entries were found after waiting {} seconds.", maxWaitTimeInSeconds);
                } else {
                    logger.info("Checking for WLM alerts in DB - attempt No: {}", count);
                    utils.waitFor("1");
                }
            }
        }

        boolean moreThanZeroEntries = scenarioDataContainer.getAlertCheckEntries() != null
                && scenarioDataContainer.getAlertCheckEntries().size() > 0;
        String info;
        if (moreThanZeroEntries) {
            info = "There are " + scenarioDataContainer.getAlertCheckEntries().size()
                    + " Alert Entries stored. \n"
                    + " Example SubjectId: " + scenarioDataContainer.getAlertCheckEntries().get(0).getSubjectId()
                    + "\n Example AlertId: " + scenarioDataContainer.getAlertCheckEntries().get(1).getAlertId();
            logger.info(info);
            assertWithMessage(info).that(true).isTrue();
        } else {
            info = "No Alert Check Entries were found after waiting " + maxWaitTimeInSeconds + " seconds.";
            logger.error(info);
            assertWithMessage(info).that(false).isTrue();
        }
        Allure.addAttachment("Alert check details", info);
    }

    @Then("I wait up to {int} seconds for CDD alerts to appear in the DB - if the initial Batch Acquisition has completed")
    public void iWaitSecondsIfAnyCddAlertsFromDbAppearedIfInitialBatchAcquisitionIsDone(int maxWaitTimeInSeconds) {
        if (scenarioDataContainer.getValue("acquisitionDone").equals("true")) {

            for (int count = 0; count <= maxWaitTimeInSeconds; count++) {
                int size = 0;
                try {
                    size = (scenarioDataContainer.getAlertCheckEntries() == null) ? 0 : scenarioDataContainer.getAlertCheckEntries().size();
                } catch (Exception e) {
                    size = 0;
                }

                if (size > 0) {
                    break;
                } else {
                    if (count == maxWaitTimeInSeconds) {
                        logger.warn("No Alert Check Entries were found after waiting {} seconds.", maxWaitTimeInSeconds);
                    } else {
                        logger.info("Checking for WLM alerts in DB - attempt No: {}", count);
                        utils.waitFor("1");
                    }
                }
            }

            boolean moreThanZeroEntries = scenarioDataContainer.getAlertCheckEntries() != null
                    && scenarioDataContainer.getAlertCheckEntries().size() > 0;
            String info;
            if (moreThanZeroEntries) {
                info = "There are " + scenarioDataContainer.getAlertCheckEntries().size()
                        + " Alert Check Entries stored. \n"
                        + " Example SubjectId: " + scenarioDataContainer.getAlertCheckEntries().get(0).getSubjectId()
                        + "\n Example AlertId: " + scenarioDataContainer.getAlertCheckEntries().get(1).getAlertId();
                logger.info(info);
                assertWithMessage(info).that(true).isTrue();
            } else {
                info = "No Alert Check Entries were found after waiting " + maxWaitTimeInSeconds + " seconds.";
                logger.error(info);
                assertWithMessage(info).that(false).isTrue();
            }
            Allure.addAttachment("Alert check details", info);
        } else {
            String info = "Initial batch acquisition probably has not been done.";
            logger.error(info);
            Allure.addAttachment("INFO", info);
            assertWithMessage(info).that(false).isTrue();
        }
    }

    @Then("I wait up to {int} seconds for CDD alerts to appear in the DB")
    public void iWaitSecondsIfAnyCddAlertsFromDbAppeared(int maxWaitTimeInSeconds) {
        for (int count = 0; count <= maxWaitTimeInSeconds; count++) {
            int size = 0;
            try {
                size = (scenarioDataContainer.getAlertCheckEntries() == null) ? 0 : scenarioDataContainer.getAlertCheckEntries().size();
            } catch (Exception e) {
                size = 0;
            }

            if (size > 0) {
                break;
            } else {
                if (count == maxWaitTimeInSeconds) {
                    logger.warn("No Alert Check Entries were found after waiting {} seconds.", maxWaitTimeInSeconds);
                } else {
                    logger.info("Checking for CDD alerts in DB - attempt No: {}", count);
                    utils.waitFor("1");
                }
            }
        }

        boolean moreThanZeroEntries = scenarioDataContainer.getAlertCheckEntries() != null
                && scenarioDataContainer.getAlertCheckEntries().size() > 0;
        String info;
        if (moreThanZeroEntries) {
            info = "There are " + scenarioDataContainer.getAlertCheckEntries().size()
                    + " Alert Check Entries stored. \n"
                    + " Example SubjectId: " + scenarioDataContainer.getAlertCheckEntries().get(0).getSubjectId()
                    + "\n Example AlertId: " + scenarioDataContainer.getAlertCheckEntries().get(1).getAlertId();
            logger.info(info);
            assertWithMessage(info).that(true).isTrue();
        } else {
            info = "No Alert Check Entries were found after waiting " + maxWaitTimeInSeconds + " seconds.";
            logger.error(info);
            assertWithMessage(info).that(false).isTrue();
        }
        Allure.addAttachment("Alert check details", info);
    }

    @Then("I wait up to {int} seconds for AML alerts to appear in the DB")
    public void iWaitSecondsIfAnyAmlAlertsFromDbAppeared(int maxWaitTimeInSeconds) {
        for (int count = 0; count <= maxWaitTimeInSeconds; count++) {
            int size = 0;
            try {
                size = (scenarioDataContainer.getAlertCheckEntries() == null) ? 0 : scenarioDataContainer.getAlertCheckEntries().size();
            } catch (Exception e) {
                size = 0;
            }

            if (size > 0) {
                break;
            } else {
                if (count == maxWaitTimeInSeconds) {
                    logger.warn("No Alert Check Entries were found after waiting {} seconds.", maxWaitTimeInSeconds);
                } else {
                    logger.info("Checking for AML alerts in DB - attempt No: {}", count);
                    utils.waitFor("1");
                }
            }
        }
    }

    @Then("I check if any WLM alerts from DB are stored - if initial Batch Acquisition is done")
    public void iCheckIfAnyWlmAlertsFromDbAreStoredIfInitialBatchAcquisitionIsDone() {
        if (scenarioDataContainer.getValue("acquisitionDone").equals("true")) {
            boolean moreThanZeroEntries = scenarioDataContainer.getAlertCheckEntries().size() > 0;
            if (moreThanZeroEntries) {
                String info = "There are " + scenarioDataContainer.getAlertCheckEntries().size()
                        + " Alert Check Entries stored. \n"
                        + " Example SubjectId: " + scenarioDataContainer.getAlertCheckEntries().get(0).getSubjectId()
                        + "\n Example AlertId: " + scenarioDataContainer.getAlertCheckEntries().get(1).getAlertId();
                logger.info(info);
                assertWithMessage(info).that(true).isTrue();
            } else {
                String info = "No Alert Check Entries were found";
                logger.error(info);
                assertWithMessage(info).that(false).isTrue();
            }
        } else {
            String info = "Initial batch acquisition probably has not been done.";
            logger.error(info);
            assertWithMessage(info).that(false).isTrue();
        }
    }

    @Then("I assert that CUSTOMERS required for BATCHWATCH processing exist in DB")
    public void iAssertThatCustomersRequiredForBatchwatchProcessingExistInDb() {
        List<String> customerIdsToFindInDb = testDataHandler.getListOfCustomersIdsFromStoredBatchwatchCustomersFile();
        boolean doExpectedCustomersExistInDb = databaseDataHandler.doExpectedCustomersExistInDb(customerIdsToFindInDb);
        assertWithMessage(scenarioDataContainer.getTestFinalMessage()).that(doExpectedCustomersExistInDb).isTrue();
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

    @Then("I assert that there are at least one transaction in file {string}")
    public void iAssertThatThereAreAtLeastOneTransactionForScenarioNameWithVariant(String fileName) throws IOException {
        databaseDataHandler.checkTransactionsAmountForScenarioNameAndVariant(fileName);
    }

    @Then("I assert that alert is generated based on file {string}")
    public void iAssertThatAlertIsGeneratedBasedOnFile(String fileName) throws IOException {
        databaseDataHandler.checkNumberOfGeneratedAlertsForSmbd(fileName);
    }

    @Then("I assert that alert is not generated for scenario name {string} with variant {string} and customer")
    public void iAssertThatAlertIsNotGeneratedForScenarioNameWithVariantAndCustomer(String scenarioName,
                                                                                    String scenarioVariant) {
        //alert_header table
        assertThat(databaseDataHandler
                .getNumberOfAlertsGeneratedAndLinkedToACustomerForScenarioNameAndVariantOnlyFromLastSmbdRun(
                        scenarioName, scenarioVariant)).isEqualTo(0);
    }

    @Given("I check if there are no undeleted calendar signals to proceed batch processing")
    public void iCheckIfThereAreNoUndeletedCalendarSignalsToProceedBatchProcessing() {
        assertThat(databaseDataHandler.getNumberUndeletedCalendarSignals()).isEqualTo(0);
    }

    @Then("I assert that aml alerts have correct alert text")
    public void iAssertThatAmlAlertsHaveCorrectAlertText() throws IOException {
        //alert_header table
        databaseDataHandler.compareActualAlertTextWithAlertTextFromAmlDetectionPositiveFile();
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

    @Given("I assert that WORLDCHECK WATCHLIST has already been imported after the last QA build")
    public void iAssertThatWorldcheckWatchlistHasAlreadyBeenImportedAfterTheLastQaBuild() {
        String qaBuildDate = databaseDataHandler.getDateTimeOfLastQaBuild().substring(0, 16);
        String watchlistImportDate = databaseDataHandler.getLastDateTimeWorldcheckWatchlistWasPut().substring(0, 16);
        boolean result = utils.compareTwoStringDates(watchlistImportDate, "yyyy-MM-dd hh:mm",
                qaBuildDate, "yyyy-MM-dd hh:mm") > 0;
        assertWithMessage("There is no WORLDCHECK list that was imported after last QA build.")
                .that(result).isTrue();
    }

    @Then("I check if the initial {} Batch Acquisition with date saved in {string} has already been done after"
            + " the last QA build")
    public void iCheckIfTheInitialBatchAcquisitionWithDateSavedInHasAlreadyBeenDoneAfterTheLastQaBuild(
            EntityType entityTypeFile, String putDateFileName) {
        String info;
        boolean isAcquisitionDone = !testDataHandler.isLastQaBuildDateAfterLastPutFileByBatch(entityTypeFile,
                putDateFileName);
        if (isAcquisitionDone) {
            scenarioDataContainer.putValue("acquisitionDone", "true");
            info = "Initial Automatic " + entityTypeFile + " Batch Acquisition has already been done "
                    + "after last environment build. ";
        } else {
            info = "Initial Automatic " + entityTypeFile + " Batch Acquisition has NOT been done yet.";
            scenarioDataContainer.putValue("acquisitionDone", "false");
        }
        logger.info(info);
        Allure.addAttachment("Details", info);
    }

    @When("I check CURRENTDAY date in NetReveal DB & store it")
    public void iCheckCurrentDayDateInNetRevealDbAndStoreIt() {
        databaseDataHandler.iCheckAndStoreCurrentDayDateInDb();
    }

    @When("I check ENDOFDAY date in NetReveal DB & store it")
    public void iCheckEndOfDayDateInNetRevealDbAndStoreIt() {
        databaseDataHandler.iCheckAndStoreEndOfDayDateInDb();
    }

    @When("I check last date of {string} process in CALENDAR_SIGNAL table NetReveal DB & store it")
    public void iCheckLastDateOfProcessInNetRevealDbAndStoreIt(String processName) {
        databaseDataHandler.iCheckAndStoreLastDateOfProcessInCalendarSignalInDb(processName);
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
                        + "where signal_group_name = 'WLM Delta' "
                        + "and update_timestamp > current_timestamp - 0.5", "SIGNALS");
    }

    @Then("^I wait to have number of deleted delta signals increased by \"([^\"]*)\" than stored for \"([^\"]*)\" "
            + "seconds$")
    public void iWaitToHaveIncreasedNumberOfDeletedDeltaScreeningSignalsThanStoredForSeconds(String numberOfSignals,
                                                                                             String sSeconds) throws Exception {
        Waits waits = new Waits();
        int seconds = Integer.parseInt(sSeconds);
        String query = "select count(1) as SIGNALS from calendar_signal "
                + "where signal_group_name = 'WLM Delta' "
                + "and update_timestamp > current_timestamp - 0.5 "
                + "and deleted = 'Y'";
        databaseDataHandler = DatabaseDataHandler.getInstance();
        final int previousSignals = CommonDataHolder.getInstance().getNumberOfSignals();
        final int signalsIncrement = Integer.parseInt(numberOfSignals);
        int signals = Integer.parseInt(databaseDataHandler.executeSelectStatementAndGetSpecificColumn(query, "SIGNALS"
        ));
        boolean isFinished = signals == previousSignals + signalsIncrement;
        for (int i = 0; i < seconds && !isFinished; i += 30) {
            waits.waitForSeconds("30");
            signals = Integer.parseInt(databaseDataHandler.executeSelectStatementAndGetSpecificColumn(query, "SIGNALS"
            ));
            isFinished = signals == previousSignals + signalsIncrement;
        }
        if (isFinished) {
            logger.info("The WLM delta signals have been deleted.");
            logger.info("Number of signals: " + signalsIncrement);
        } else {
            logger.warn("The WLM delta signals have not been deleted, or something went wrong. Marking the feature"
                    + " as failed");
            throw new Exception("Number of deleted WLM calendar signals has not increased.");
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
}