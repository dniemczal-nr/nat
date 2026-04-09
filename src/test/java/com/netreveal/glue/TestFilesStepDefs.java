package com.netreveal.glue;

import com.fasterxml.jackson.core.type.TypeReference;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.jcraft.jsch.JSchException;
import com.netreveal.pages.AlertDetailsManualPage;
import com.netreveal.pages.menuItems.groupWork.AllAlertsPage;
import com.netreveal.support.*;
import com.netreveal.support.batchgen.CustomerBatchGenerator;
import com.util.Config;
import io.cucumber.java.en.Given;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;
import io.qameta.allure.Allure;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;

import java.io.File;
import java.io.IOException;
import java.util.HashMap;
import java.util.List;

import static com.google.common.truth.Truth.assertThat;
import static com.google.common.truth.Truth.assertWithMessage;

public class TestFilesStepDefs {

    private static final Logger logger = LogManager.getLogger();
    private AllAlertsPage allAlertsPage;
    private AlertDetailsManualPage alertDetailsManualPage;
    private NetRevealDatabase netRevealDatabase = NetRevealDatabase.getInstance();
    private Utils utils = new Utils();
    private Waits waits = new Waits();
    private RemoteServerOperations remoteServerOperations = RemoteServerOperations.getInstance();
    private TestDataHandler testDataHandler = TestDataHandler.getInstance();
    private DatabaseDataHandler databaseDataHandler = DatabaseDataHandler.getInstance();
    private ScenarioDataContainer scenarioDataContainer = ScenarioDataContainer.getInstance();

    @When("I copy CUSTOMER file {string} and name it using orgUnit {string} and stored endofday date and remember it")
    public void iCopyFileAndNameItUsingOrgunitAndStoredEndofdayDateAndRememberIt(String fileName, String orgUnitCode) {
        String newFileName = fileName.replace("ORGCODE", orgUnitCode).replace("YYYYMMDD",
                scenarioDataContainer.getValue("endofday"));
        testDataHandler.copyFile(EntityType.CUSTOMER, fileName, newFileName);
        scenarioDataContainer.putValue(EntityType.CUSTOMER.getGenericFileDescription(), newFileName);
    }

    @When("I copy file {string} with EntityType {}, name it using stored endofday date and remember it")
    public void iCopyEntityTypeFileNameItUsingStoredEndofdayDateAndRememberIt(String fileName, EntityType entityType) {
        String newFileName = fileName.replaceAll("\\d{8}", scenarioDataContainer.getValue("endofday"));

        testDataHandler.copyFile(entityType, fileName, newFileName);
        scenarioDataContainer.putValue(entityType.getGenericFileDescription(), newFileName);
    }

    @Then("I check WLM Shared mount on \\\"([^\\\"]*)\\\" host$")
    public void iCheckWlmSharedMountOnHost(String host) throws JSchException {
        remoteServerOperations.checkWlmShared(host, 1);
    }

    @Then("I check if configuration is deployed$")
    public void iCheckifConfigIsDeployed() throws JSchException {
        remoteServerOperations.checkIfConfigIsDeployed();
    }

    @Then("I check Application.Log on \\\"([^\\\"]*)\\\" for errors$")
    public void iCheckApplicationLog(String node) throws JSchException {
        remoteServerOperations.checkApplicationLogErrors(node, "check_swiftmt_error.sh");
    }

    @When("I pack all files in {string} local batch directory into Envelope Zip File")
    public void iPackAllFilesInLocalBatchDirectoryIntoEnvelopeZipFile(String directoryName) throws IOException {
        testDataHandler.packAllFilesInTheDirectory(directoryName);
    }

    @When("I rename all files in {string} local batch directory by adding incremented endofday")
    public void iRenameAllFilesInLocalBatchDirectoryByAddingIncrementedEndofday(String directoryName) {
        testDataHandler.renameAllFilesInDirectoryByAddingEnvelopEndOfDayPlusOne(directoryName);
    }

    @When("I rename all files in {string} local batch directory by removing incremented endofday")
    public void iRenameAllFilesInLocalBatchDirectoryByRemovingIncrementedEndofday(String directoryName) {
        testDataHandler.renameAllFilesInDirectoryByRemovingEnvelopEndOfDayPlusOne(directoryName);
    }

    @When("I remove envelope file from {string} local batch directory")
    public void iRemoveEnvelopeFileFromLocalBatchDirectory(String directoryName) {
        testDataHandler.deleteEnvelopeFileFromLocalBatchDirectory(directoryName);
    }

    @When("I remove envelope flag file from {string} local batch directory")
    public void iRemoveEnvelopeFlagFileFromLocalBatchDirectory(String directoryName) {
        testDataHandler.deleteEnvelopeFlagFileFromLocalBatchDirectory(directoryName);
    }

    @Then("I check contribution for given check using {string} CddDetection.csv file")
    public void iCheckContributionForGivenCheckUsingCddDetectionCsvFile(String inputType) throws IOException {
        databaseDataHandler.compareCustomerCddContributionUsingCddDetectionCsvFile(inputType);
    }

    @Then("I check text for given check using {string} CddDetection.csv file")
    public void iCheckTextForGivenCheckUsingCddDetectionCsvFile(String inputType) throws IOException {
        databaseDataHandler.compareCustomerCddCheckTextUsingCddDetectionCsvFile(inputType);
    }

    @When("I am changing customer id in xml message for incrementing one in file {string}")
    public void iAmChangingCustomerIdInXmlMessageForIncrementingOneInFile(String fileName) throws IOException {
        testDataHandler.incrementCustomerIdInMessageFile(fileName);
    }

    @When("I am changing ids in batch files for incrementing one in directory {string}")
    public void iAmChangingIdsInBatchFilesForIncrementingOneInDirectory(String directoryName)
            throws IOException {
        testDataHandler.incrementIdsInBatchFiles(directoryName);
    }

    @When("I am changing customer id in {string} cdd detection file for incrementing one")
    public void iAmChangingCustomerIdInCddDetectionFileForIncrementingOne(String inputType) throws IOException {
        testDataHandler.incrementCustomerIdCddDetectionFile(inputType);
    }

    @When("I change timestamp in {string} file in {string} local batch directory for endofday plus one")
    public void iChangeTimestampInFileInLocalBatchDirectoryForEndofdayPlusOne(String fileName, String directoryName) {
        testDataHandler.changeTimestampInFile(fileName, directoryName);
    }

    @When("I change all RunTimestamp column values using stored endofday in remembered EntityType {} file")
    public void iChangeAllRunTimestampColumnValuesUsingStoredEndofdayInRememberedEntityTypeFile(EntityType entityType) {
        String rememberedName = scenarioDataContainer.getValue(entityType.getGenericFileDescription());
        testDataHandler.copyTestFileChangingAllValuesInSpecifiedColumn(entityType, rememberedName,
                rememberedName, "RunTimestamp", scenarioDataContainer.getValue("endofday")
                        + "111111");
    }

    @When("I change all {string} column values adding prefix {string} to them in remembered EntityType {} file")
    public void iChangeAllColumnValuesAddingPrefixToThemInRememberedEntityTypeFile(String columnNameFromFileSpec,
                                                                                   String prefix,
                                                                                   EntityType entityType) {
        String rememberedName = scenarioDataContainer.getValue(entityType.getGenericFileDescription());
        testDataHandler.copyTestFileReplacingSubstringInValueOfSpecifiedColumn(entityType, rememberedName,
                rememberedName, columnNameFromFileSpec, 0, 0, prefix);
    }

    @When("I create as many random {} IDs as rows in {} file {string} and store them as list with name {string}")
    public void iCreateAsManyRandomIdentifiersAsRowsInFileAndStoreThem(EntityType entityTypeOfNewIds,
                                                                       EntityType referenceFileType,
                                                                       String fileName, String listName) {
        String localPath = referenceFileType.getFileLocalPath(fileName);
        int numberOfRowsInReferenceFile = testDataHandler.readLocalFileAndGetNotEmptyRows(localPath).size();
        List<String> listOfRandomIds = testDataHandler.createAndStoreRandomIdsLists(numberOfRowsInReferenceFile,
                entityTypeOfNewIds);
        scenarioDataContainer.putList(listName, listOfRandomIds);
    }

    @When("I change all {string} column values to those in remembered list in remembered EntityType {} file")
    public void iChangeAllColumnValuesToThoseInRememberedEntityTypeFile(
            String columnNameFromFileSpec, EntityType entityType) {
        String rememberedName = scenarioDataContainer.getValue(entityType.getGenericFileDescription());
        List<String> rememberedList = scenarioDataContainer.getList("rememberedList");
        testDataHandler.copyTestFileChangingColumnValuesToThoseInList(entityType, rememberedName, rememberedName,
                columnNameFromFileSpec, rememberedList);
    }

    @When("I set remembered list to {string}")
    public void iSetRememberedListTo(String listName) {
        scenarioDataContainer.putList("rememberedList", scenarioDataContainer.getList(listName));
    }

    @When("I save used SubjectIds from remembered CUSTOMERS file "
            + "to remember them until next QA environment cleaning rebuild")
    public void iSaveUsedSubjectsIdsFromRememberedCustomersFileToRememberThemUntilNextQaEnvironmentCleaningRebuild() {
        String rememberedName = scenarioDataContainer.getValue(EntityType.CUSTOMER.getGenericFileDescription());
        String content = "";
        if (scenarioDataContainer.getValue("customersFilePutWithSuccess").equals("true")) {
            List<String> subjectsIdsList = testDataHandler.getListOfCustomersIdsFromCustomerFile(rememberedName);
            content = utils.getListAsSingleMultilineValue(subjectsIdsList);
        }
        testDataHandler.mergeExistingFileWithNewContent(Config.getCustomerTestFilesPath(),
                "subjectsIdsAlreadyEnteredByBatch.txt", content);
    }

    @When("I get & store {string} column value from a test file {string} from {string} with EntityType {}")
    public void iGetAndStoreColumnValueFromATestFileWithEntityType(String columnName, String fileName, String rowId,
                                                                   EntityType entityType) {
        utils.putVariable(columnName, testDataHandler.getColumnValueFromRowOfTestFile(entityType, fileName,
                columnName, rowId));
    }

    @When("I get & store {string} column value from row {string} from new created test file with EntityType {}")
    public void iGetAndStoreColumnValueFromNewCreatedTestFileWithEntityType(String columnName, String rowId,
                                                                            EntityType entityType) {
        scenarioDataContainer.putValue(columnName, testDataHandler.getColumnValueFromRowOfTestFile(entityType,
                scenarioDataContainer.getValue("newTestFileName"), columnName, rowId));
    }

    @When("I create EntityType {} random test file with date on CURRENTDAY and store its name")
    public void iCreateEntityTypeRandomTestFileWithDateOnCurrentDayAndStoreItsName(EntityType entityType) {
        String outputFileName = testDataHandler.getNewTestFileName(entityType,
                scenarioDataContainer.getValue("CURRENTDAY"));
        scenarioDataContainer.putValue("newTestFileName", outputFileName);
        testDataHandler.copyTestFileChangingColumnValueInSpecifiedRow(entityType,
                entityType.getDefaultTestFileName(),
                outputFileName, entityType.getDefaultTestFileIdName(), testDataHandler
                        .generateRandomCustomerId(), "");
        testDataHandler.copyTestFileChangingColumnValueInSpecifiedRow(entityType, outputFileName,
                outputFileName, entityType.getDefaultTestFileIdName(), testDataHandler
                        .generateRandomCustomerId(), "");
    }

    @When("I match EntityType {} default test file with headers from its filespec")
    public void iMatchEntityTypeDefaultTestFileWithHeadersFromItsFilespec(EntityType entityType) {
        testDataHandler.createDefaultEntityTestFileContainingHeaders(entityType,
                entityType.getDefaultTestFileName(), entityType.getDefaultTestFileName()
                        + "_withHeaders.csv");
    }

    @When("I search for an Alert related with stored {string} value in {int} attempts")
    public void iSearchForAnAlertRelatedWithStoredValueInAttempts(String storedValue, int attempts) {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.expandAllSearchFilters();
        String value = utils.getVariable(storedValue);
        switch (storedValue) {
            case "CustomerSourceRefId":
                allAlertsPage.fillDateFromField("01/05/2009");
                allAlertsPage.fillSearchMainCustomerIdField(value);
                allAlertsPage.fillSubTypeField("Sanctions & PEP");
                break;
            default:
                break;
        }
        for (int count = 0; count <= attempts; count++) {
            try {
                allAlertsPage.clickSearch();
                allAlertsPage.selectFirstAvailableAlertWaitingForSeconds(0);
                count = attempts + 1;
            } catch (RuntimeException e) {
                if (count == attempts) {
                    throw new RuntimeException(e.getMessage());
                } else {
                    System.out.println("Searching an alert: - attempt No: " + count);
                }
            }
        }
    }

    @Then("I assert that I can click searched alert")
    public void iAssertThatICanClickSearchedAlert() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.openFirstNotLockedAlert();
    }

    @Then("I assert that the alert has {string} status")
    public void iAssertThatAlertHasStatus(String status) {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.isCorrectStatusPresent(status);
    }

    @When("I set remembered date to {string}")
    public void iSetRememberedDateTo(String rememberedDateName) {
        scenarioDataContainer.putValue("rememberedDate", scenarioDataContainer.getValue(rememberedDateName));
    }

    @When("I get and store RT messages data from file {string}")
    public void iGetAndStoreRtMessagesDataFromFile(String messagesFileName) {
        TestDataHandler testDataHandler = TestDataHandler.getInstance();
        testDataHandler.getAndStoreRtMessagesDataFromFile(messagesFileName);
    }

    @When("I get and store Batchwatch CUSTOMERS data from file {string}")
    public void iGetAndStoreBatchwatchCustomersDataFromFile(String fileName) {
        TestDataHandler testDataHandler = TestDataHandler.getInstance();
        testDataHandler.getAndStoreBatchwatchFileData(fileName);
    }

    @When("I get and store as list rows of {string} file from local {string} test files directory")
    public void iGetAndStoreAsListRowsOfFileFromLocalTestFilesDirectory(String fileName, String sourceLocalFolder) {
        String sourceFileLocalPath = testDataHandler.getSpecifiedTestFilesLocalPath(sourceLocalFolder)
                + File.separator + fileName;
        List<String> contentList = testDataHandler.readLocalFileAndGetNotEmptyRows(sourceFileLocalPath);
        scenarioDataContainer.putList("rememberedList", contentList);
    }

    @Given("I assert that file {string} with EntityType {} has as many not empty rows as file {string} "
            + "with EntityType {}")
    public void iAssertThatFileWithEntityTypeHasTheSameAmountOfNotEmptyRowsAsFileWithEntityType(
            String fileName1, EntityType entityType1, String fileName2, EntityType entityType2) {
        String path1 = entityType1.getFileLocalPath(fileName1);
        String path2 = entityType2.getFileLocalPath(fileName2);
        assertWithMessage("Files do not have equal number of rows.")
                .that(testDataHandler.doFilesHaveTheSameAmountOfNotEmptyRows(path1, path2)).isTrue();
    }

    @When("I change all RunTimestamp column values using stored endofday in remembered CUSTOMERS file")
    public void iChangeAllRunTimestampColumnValuesUsingStoredEndofdayInRememberedCustomersFile() {
        String rememberedName = scenarioDataContainer.getValue("newTestFileName");
        testDataHandler.copyTestFileChangingAllValuesInSpecifiedColumn(EntityType.CUSTOMER, rememberedName,
                rememberedName, "RunTimestamp", scenarioDataContainer.getValue("endofday")
                        + "111111");
    }

    @When("I change SubjectIds values in remembered CUSTOMERS file if were already entered by Batch Process")
    public void iChangeAllCustSourceUniqueIdAndCustSourceRefIdColumnValuesUsingStoredEndofdayInRememberedCustFile()
            throws Exception {
        String rememberedName = scenarioDataContainer.getValue("newTestFileName");
        testDataHandler.changeSubjectsIdsInCustomerFileIfWereAlreadyUsed(rememberedName,
                "subjectsIdsAlreadyEnteredByBatch.txt");
    }

    @When("I change SubjectIds values in remembered CUSTOMERS file")
    public void iChangeSubjectIdsValuesInRememberedCustomersFile()
            throws Exception {
        String rememberedName = scenarioDataContainer.getValue("newTestFileName");
        testDataHandler.changeSubjectsIdsChangingTheirLastTwoDigits(rememberedName);
    }

    @When("I clear file that stores CustomersIDs already entered by batch, "
            + "if it is just after new QA build and old alerts do not exist in DB")
    public void iClearFileThatStoresCustomersIdsAlreadyEnteredByBatchIfLastQaBuildWasAfterLastCustomersLoadByBatch() {
        boolean condition1 = testDataHandler.isLastQaBuildDateAfterLastPutFileByBatch(EntityType.CUSTOMER,
                "lastCustomersPutDate.txt");
        boolean condition2 = scenarioDataContainer.getValue("doOldAlertsExists").equals("yes");
        if (condition1 && !condition2) {
            testDataHandler.createNewTextFile(Config.getCustomerTestFilesPath(),
                    "subjectsIdsAlreadyEnteredByBatch.txt", "");
        }
    }

    @When("I write Zurich groups names")
    public void iWriteZurichGroupNames() {
        testDataHandler.writeToConsoleZurichGroupsNames();
    }

    @When("^I remove Zurich groups names")
    public void iRemoveZurichGroupNames() {
        testDataHandler.removeZurichGroupsNames();
    }

    @When("I create flag file needed for watchlist files to be processed using {string} aliases file")
    public void iCreateFlagFileNeededForWatchlistFilesToBeProcessed(String nativeAliasesFileName) {
        String path = testDataHandler.getSpecifiedTestFilesLocalPath("WATCHLIST");
        String content = scenarioDataContainer.getValue("rememberedWatchlist") + "~"
                + nativeAliasesFileName + "~4";
        testDataHandler.createNewTextFile(path, "flag.txt", content);
    }

    @When("I replace {string} with {string} in file {string} from local {string} test files directory")
    public void iReplaceWithInFileFromLocalTestFilesDirectory(String oldSequence,
                                                              String newSequence,
                                                              String filename,
                                                              String localDirectory) {
        String localTestFilesPath = testDataHandler.getSpecifiedTestFilesLocalPath(localDirectory);
        testDataHandler.replaceSequenceInLocalFile(localTestFilesPath, filename, oldSequence, newSequence);
    }

    @When("I replace {string} with proper endofday in file {string} from local {string} test files directory")
    public void iReplaceWithProperEndofdayInFileFromLocalTestFilesDirectory(String oldSequence,
                                                                            String filename,
                                                                            String localDirectory) {
        String localTestFilesPath = testDataHandler.getSpecifiedTestFilesLocalPath(localDirectory);
        testDataHandler.replaceSequenceInLocalFile(localTestFilesPath, filename, oldSequence,
                scenarioDataContainer.getValue("endofday"));
    }

    @When("I set time in {string} file that CRON detection job should start in {int} minutes")
    public void iSetTimeInFileThatCronDetectionJobShouldStartInMinutes(String cronScheduleConfigFileName, int minutes) {
        String cronConfigFolderPath = testDataHandler.getSpecifiedTestFilesLocalPath("WATCHLIST");
        String currentCronSchedule = testDataHandler.getCronTriggerSchedule(cronConfigFolderPath
                + File.separator + cronScheduleConfigFileName);
        String newCronSchedule = testDataHandler.getCronTriggerExpressionThatStartsInMinutes(minutes);
        testDataHandler.replaceSequenceInLocalFile(cronConfigFolderPath, cronScheduleConfigFileName,
                currentCronSchedule, newCronSchedule);
    }

    @When("I wait for {int} minutes to elapse after the set CRON trigger time stored in file {string}")
    public void iWaitForMinutesToElapseAfterTheSetCronTriggerTimeSavedInFile(int minutes,
                                                                             String cronTriggerTimeFileName) {
        String cronTriggerTime = testDataHandler.readLocalFile(
                testDataHandler.getSpecifiedTestFilesLocalPath("WATCHLIST")
                        + File.separator + cronTriggerTimeFileName);
        cronTriggerTime = utils.getStringDateChanged(cronTriggerTime, "yyyy-MM-dd HH:mm", "minute", minutes);
        utils.waitUntilDatetime(cronTriggerTime);
    }

    @When("I store remembered CRON schedule datetime in file {string} in {string} test files directory")
    public void iStoreRememberedCronScheduleDatetimeInFile(String lastSetCronScheduleDatetimeFile, String destination) {
        String localTestFilesPath = testDataHandler.getSpecifiedTestFilesLocalPath(destination);
        String rememberedCroneDatetime = scenarioDataContainer.getValue("newCronDatetime");
        testDataHandler.createNewTextFile(localTestFilesPath, lastSetCronScheduleDatetimeFile, rememberedCroneDatetime);
    }

    @When("I store current UTC datetime in file {string} in {string} test files directory")
    public void iStoreCurrentUtcDatetimeInFile(String datetimeFileName, String destination) {
        String localTestFilesPath = testDataHandler.getSpecifiedTestFilesLocalPath(destination);
        String now = databaseDataHandler.getAndStoreCurrentUtcDateTimeFromDb();
        testDataHandler.createNewTextFile(localTestFilesPath, datetimeFileName, now);
    }

    @When("I store current local datetime in file {string} in {string} test files directory")
    public void iStoreCurrentLocalDatetimeInFile(String datetimeFileName, String destination) {
        String localTestFilesPath = testDataHandler.getSpecifiedTestFilesLocalPath(destination);
        String now = utils.getCurrentDateFormatted("YYYY-MM-dd HH:mm:ss");
        testDataHandler.createNewTextFile(localTestFilesPath, datetimeFileName, now);
    }

    @When("I create test file {string} with content {string} in {string} test files directory")
    public void iCreateTestFileWithContentInTestFilesDirectory(String fileName, String content,
                                                               String destination) {
        String now = utils.getCurrentDateFormatted("yyyy-MM-dd HH:mm");
        content = content.equals("CURRENT LOCAL TIME") ? now : content;
        content = content.equals("CURRENT DB TIME") ? databaseDataHandler.getAndStoreCurrentUtcDateTimeFromDb() : content;
        String localTestFilesPath = testDataHandler.getSpecifiedTestFilesLocalPath(destination);
        testDataHandler.createNewTextFile(localTestFilesPath, fileName, content);
    }

    @When("If batch acquisition failed set file {string} with content {string} in {string} test files directory")
    public void ifBatchAcqFailedSetTestFileWithContentInTestFilesDirectory(String fileName, String content,
                                                                           String destination) {
        if (scenarioDataContainer.getValue("fileExistedSoWasDeleted").equals("true")) {
            String now = utils.getCurrentDateFormatted("yyyy-MM-dd HH:mm");
            content = content.equals("CURRENT LOCAL TIME") ? now : content;
            content = content.equals("CURRENT DB TIME") ? databaseDataHandler.getAndStoreCurrentUtcDateTimeFromDb() : content;
            String localTestFilesPath = testDataHandler.getSpecifiedTestFilesLocalPath(destination);
            testDataHandler.createNewTextFile(localTestFilesPath, fileName, content);
            logger.warn("Batch Acquisition FAILED - file " + fileName + "is set to value: " + content);
        } else {
            logger.warn("Batch Acquisition SUCCEEDED - file value " + fileName + " has not been changed.");
        }
    }

    @When("I create flag file {string} with content {string} in {string} test files directory if scenarioDataContainer "
            + "value {string} is {string}")
    public void iCreateTestFileWithContentInTestFilesDirectoryIfScenarioDataContainerValueIs(String fileName,
                                                                                             String content,
                                                                                             String destination,
                                                                                             String containerName,
                                                                                             String containerValue) {
        if (scenarioDataContainer.getValue(containerName).equals(containerValue)) {
            String now = utils.getCurrentDateFormatted("yyyy-MM-dd HH:mm");
            content = content.equals("CURRENT DB TIME")
                    ? databaseDataHandler.getAndStoreCurrentUtcDateTimeFromDb() : content;
            content = content.equals("CURRENT LOCAL TIME") ? now : content;
            String localTestFilesPath = testDataHandler.getSpecifiedTestFilesLocalPath(destination);
            testDataHandler.createNewTextFile(localTestFilesPath, fileName, content);
            String msg = ">>> Flag file created: " + fileName + " <<<";
            Allure.addAttachment("details", msg);
            logger.info(msg);
        }
    }

    @When("I save {string} HashMap from Scenario Container to file {string} and store in {string} test files directory")
    public void iSaveHashMapFromScenarioContainerToFileAndStoreInTestFilesDirectory(String mapName,
                                                                                    String fileName,
                                                                                    String destination)
            throws IOException {
        HashMap<String, String> map = scenarioDataContainer.getMap(mapName);
        String localTestFilesPath = testDataHandler.getSpecifiedTestFilesLocalPath(destination);
        File file = new File(localTestFilesPath, fileName);
        ObjectMapper objectMapper = new ObjectMapper();
        objectMapper.writerWithDefaultPrettyPrinter().writeValue(file, map);
        logger.info(">>> File created: " + file.getAbsolutePath() + " <<<");
    }

    @When("I read HashMap from file {string} in {string} test files directory and store as {string}")
    public void iReadHashMapFromFileInTestFIlesDirectoryAndStoreAs(String fileName,
                                                                   String source,
                                                                   String newMapName) throws IOException {
        String localTestFilesPath = testDataHandler.getSpecifiedTestFilesLocalPath(source);
        File file = new File(localTestFilesPath, fileName);
        ObjectMapper objectMapper = new ObjectMapper();
        HashMap<String, String> map = objectMapper.readValue(
                file,
                new TypeReference<HashMap<String, String>>() {
                }
        );
        scenarioDataContainer.putMap(newMapName, map);
        logger.info(">>> HashMap loaded from file: " + file.getAbsolutePath() + " <<<");
    }

    @When("I delete file {string} from {string} test files directory")
    public void iDeleteFileFromTestFilesDirectory(String fileName,
                                                  String destination) {
        String localTestFilesPath = testDataHandler.getSpecifiedTestFilesLocalPath(destination);
        testDataHandler.removeFileFromLocalDirectory(fileName, localTestFilesPath);
    }

    @When("I create new {string} directory with timestamp added in {string} test files directory")
    public void iCreateNewDirectoryInTestFilesDirectory(String directoryName, String destination) {
        String now = utils.getCurrentDateFormatted("yyyyMMddHHmm");
        directoryName += "_" + now;
        String localTestFilesPath = testDataHandler.getSpecifiedTestFilesLocalPath(destination);
        testDataHandler.createNewLocalDirectory(localTestFilesPath, directoryName);
        scenarioDataContainer.putValue("currentDirectoryName", directoryName);
    }

    @When("I create new {string} directory in {string} test files directory if it does not exist")
    public void iCreateNewDirectoryInTestFilesDirectoryIfItDoesNotExist(String directoryName, String destination) {
        if (directoryName.equals("environment_name")) {
            directoryName = Config.getAppTestEnvironment();
        }
        String localTestFilesPath = testDataHandler.getSpecifiedTestFilesLocalPath(destination);
        String localFolderPath = localTestFilesPath + File.separator + directoryName;
        if (!testDataHandler.doesLocalFileOrFolderExist(localFolderPath)) {
            testDataHandler.createNewLocalDirectory(localTestFilesPath, directoryName);
        } else {
            logger.info("Directory '" + directoryName + "' already exists in destination local directory. "
                    + "New folder have not been created. ");
        }
    }

    @Then("I remove new created EntityType {} test file")
    public void iRemoveNewCreatedEntityTypeTestFile(EntityType entityType) {
        testDataHandler.removeEntityTypeFileFromLocalDirectory(entityType, scenarioDataContainer.getValue(
                "newTestFileName"));
    }

    @When("I read {string} file to decide whether {string} list or {string} list should be put in the system")
    public void iReadFileToDecideWhetherListOrListShouldBePlacedInTheSystem(String lastWatchlistNameFile,
                                                                            String watchlistName1,
                                                                            String watchlistName2) {
        String fullPath = testDataHandler.getSpecifiedTestFilesLocalPath("WATCHLIST")
                + File.separator + lastWatchlistNameFile;
        String lastWatchlistName = testDataHandler.readLocalFile(fullPath).trim();
        scenarioDataContainer.putValue("rememberedWatchlist", lastWatchlistName.equals(watchlistName1)
                ? watchlistName2 : watchlistName1);
    }

    @When("I save remembered watchlist name to {string} file")
    public void iSaveRememberedWatchlistNameToFile(String lastWatchlistNameFile) {
        String path = testDataHandler.getSpecifiedTestFilesLocalPath("WATCHLIST");
        testDataHandler.createNewTextFile(path, lastWatchlistNameFile,
                scenarioDataContainer.getValue("rememberedWatchlist"));
    }

    @When("I save stored alerts in csv file with {string} name, put it locally in {string} test files and "
            + "remember as {string}")
    public void iSaveStoredAlertsInFileWithForHistoricalPurposesArrangeItsColumnsAndRememberAs(String fileName,
                                                                                               String destination,
                                                                                               String rememberAs) {
        String separator = ";";
        String finalFileName = utils.getTextWithUniqueTimestamp(fileName) + "v00" + ".csv";
        String finalFileContent = testDataHandler.getAlertListAsCsvContent(
                scenarioDataContainer.getAlertCheckEntries(), separator);
        String path = testDataHandler.getSpecifiedTestFilesLocalPath(destination);
        if (finalFileContent == null) {
            testDataHandler.createNewTextFile(path, finalFileName, "ALERTS NOT FOUND IN DB");
        } else {
            testDataHandler.createNewTextFile(path, finalFileName, finalFileContent);
            String[] newColumnsOrder = {"autoTestId", "sourceSystem", "alertId", "subjectId", "watchlistIndex",
                    "subjectName", "listName", "checkName", "matchScore", "matchReason", "allMatchData", "testStatus"};
            testDataHandler.setFileColumnsOrderTo(path, finalFileName, separator, "autoTestId", newColumnsOrder);
        }
        scenarioDataContainer.putValue(rememberAs, finalFileName);
    }

    @Then("I assert that the CAT files batch acquisition process worked successfully")
    public void iAssertThatCatFilesBatchAcquisitionProcessWorkedSuccessfully() {
        boolean result = scenarioDataContainer.getValue("fileExistedSoWasDeleted").equals("false");
        assertWithMessage("CAT files were put into waiting folder, but was not processed in "
                + scenarioDataContainer.getValue("waitingTime") + " so were removed from waiting folder. "
                + " You can try again.").that(result).isTrue();
    }

    @Then("I assert that selected data for generated RT alert in DB is the same as that in XML messages file")
    public void iAssertThatSelectedDataForGeneratedRtAlertInDbIsTheSameAsThatInXmlRtMessageSent() {
        boolean result = Boolean.parseBoolean(scenarioDataContainer.getValue("rtAlertsResult"));
        assertWithMessage("RT alerts data is not as expected.").that(result).isTrue();
    }

    @Then("I verify data in DB for RT alerts generated from file {string} and store results")
    public void iVerifyDataInDbForGeneratedRtAlertsAndStoreResults(String fileName)
            throws Exception {
        boolean result = testDataHandler.verifyDbDataOfAllGeneratedRealTimeAlerts(fileName);
        scenarioDataContainer.putValue("rtAlertsResult", Boolean.toString(result));
    }

    @Then("I assert that selected data for generated Batch alert"
            + " in the DB is the same as that in the CUSTOMER file {string}")
    public void iAssertThatSelectedDataForGeneratedBatchAlertInDbIsTheSameAsThatInCustomerFile(
            String customerFileName) {
        assertThat(testDataHandler.areGeneratedAlertsInBatchProcessSavedInDbAsExpected(customerFileName,
                "2023-04-05")).isTrue();
    }

    @When("I remember just used CUSTOMER file as {string}")
    public void iRememberJustUsedCustomerFileAs(String keyToRemember) {
        scenarioDataContainer.putValue(keyToRemember, scenarioDataContainer.getValue("newTestFileName"));
    }

    @When("I remember string value as {string} with key {string}")
    public void iRememberStringValueAsWithKey(String value, String keyToRemember) {
        scenarioDataContainer.putValue(keyToRemember, value);
    }

    @When("^I create a customer with \"([^\"]*)\" from template, for \"([^\"]*)\", edit it with \"([^\"]*)\" and put "
            + "it into the file$")
    public void iCreateACustomerWithFromTemplateEditItWithAndPutItIntoTheFile(String prefix, String orgunit,
                                                                              String edit) {
        CustomerBatchGenerator batchGenerator = new CustomerBatchGenerator(Config.getCustomersTemplateBatch());
        batchGenerator.generateRowFromTemplate(edit);
        batchGenerator.pseudoRandomiseIdAndName(prefix);
        batchGenerator.editFieldBySMName("ORGUNITCODE", orgunit);
        CommonDataHolder.getInstance().setOrgUnit(orgunit);
        String row = batchGenerator.buildRow();
        CommonDataHolder.getInstance().appendToCustomers(row);
    }

    @When("^I create customers file \"([^\"]*)\" and save it$")
    public void iCreateCustomersAAndSaveIt(String fileName) {
        testDataHandler.createNewTextFile(".", fileName, CommonDataHolder.getInstance().getCustomersBatch());
    }

    @When("^I insert file \"([^\"]*)\" from \"([^\"]*)\" with correct end of day into \"([^\"]*)\" orgunit directory")
    public void iInsertFileFromWithCorrectEndofdayIntoOrgunitDirectory(String filename, String filepath,
                                                                       String orgunit) {
        String outputPath = filepath + filename.replace("YYYYMMDD", utils.getVariable("endofday"));
        testDataHandler.copyExplicitFile(filepath + filename, outputPath);
        remoteServerOperations.putFileInRemoteDirectory(outputPath,
                Config.getAcquisitionWaitingFolderOnBatchServerPath().replace("80026", orgunit));
        File fileToRemove = new File(outputPath);
        fileToRemove.delete();
    }

    @When("^I delete the file \"([^\"]*)\" from \"([^\"]*)\"$")
    public void iDeleteTheFileFrom(String name, String filename) {
        testDataHandler.removeFileFromLocalDirectory(filename, name);
    }

    @Given("I set connection with BATCH server")
    public void iSetConnectionWithBatchServer() {
        remoteServerOperations.setConnectionUsingSshKey(Config.getBatchServerUserName(1), Config.getBatchServerHost(1),
                Integer.parseInt(Config.getBatchServerPort(1)), Config.getServerPrivateKeyLocalPath(1));
    }

    @Given("I set SFTP Channel connection with BATCH server")
    public void iSetSftpChannelConnectionWithBatchServer() {
        remoteServerOperations.setSftpChannelConnection();
    }

    @When("^I copy file \"([^\"]*)\" into remote directory \"([^\"]*)\"$")
    public void iCopyFileIntoRemoteDirectory(String inputFile, String outputPath) {
        remoteServerOperations.putFileInRemoteDirectory(inputFile, outputPath);
    }

    @When("^I create empty CCL file \"([^\"]*)\" and save it$")
    public void iCreateAnEmptyCCLFileAndSaveIt(String filename) {
        testDataHandler.createNewFile(".", filename, "\n");
    }

    @When("I remove test file {string} from {string} local folder if exists")
    public void iRemoveTestFileFromAcquisitionDoneFolderIfExists(String fileName) {
        if (remoteServerOperations.waitForFileInRemoteDirectory(Config.getAcquisitionDoneFolderOnBatchServerPath(),
                fileName, 1)) {
            remoteServerOperations.removeFileFromRemoteDirectory(Config.getAcquisitionDoneFolderOnBatchServerPath(),
                    fileName);
        }
    }

    @Given("I check if flag file exists in {string} local files directory and write info: {string} "
            + "to be shown as step in Allure Report")
    public void iCheckIfFlag() {
        //todo
    }
}