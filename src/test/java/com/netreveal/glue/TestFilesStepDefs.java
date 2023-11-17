package com.netreveal.glue;

import com.jcraft.jsch.SftpException;
import com.netreveal.pages.AlertDetailsManualPage;
import com.netreveal.pages.menuItems.groupWork.AllAlertsPage;
import com.netreveal.support.*;
import com.util.Config;
import io.cucumber.java.en.Given;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;

import java.io.File;
import java.text.ParseException;
import java.util.List;

import static com.google.common.truth.Truth.assertThat;
import static com.google.common.truth.Truth.assertWithMessage;

public class TestFilesStepDefs {

    private AllAlertsPage allAlertsPage;
    private AlertDetailsManualPage alertDetailsManualPage;
    private NetRevealDatabase netRevealDatabase = NetRevealDatabase.initNetRevealDatabase();
    private Utils utils = Utils.getInstance();
    private Waits waits = new Waits();
    private RemoteServerOperations remoteServerOperations = new RemoteServerOperations();
    private TestDataHandler testDataHandler = TestDataHandler.getInstance();
    private DatabaseDataHandler databaseDataHandler = DatabaseDataHandler.initDatabaseDataHandler();
    private ScenarioDataContainer scenarioDataContainer = ScenarioDataContainer.getInstance();

    @Given("I set connection with {int} BATCH server")
    public void iSetConnectionWithBatchServer(int batchServerNo) {
        remoteServerOperations.setConnection(Config.getBatchServerUserName(batchServerNo),
                Config.getBatchServerHost(batchServerNo), Integer.parseInt(Config.getBatchServerPort(batchServerNo)),
                Config.getBatchServerPrivateKeyLocalPath(batchServerNo));
    }

    @Given("I set connection with IGS server")
    public void iSetConnectionWithBatchServer() {
        remoteServerOperations.setConnection(Config.getIgsServerUserName(),
                Config.getIgsServerHost(), Integer.parseInt(Config.getIgsServerPort()),
                Config.getIgsServerPrivateKeyLocalPath());
    }

    @Given("I set SFTP Channel connection with connected REMOTE server")
    public void iSetSftpChannelConnectionWithBatchServer() {
        remoteServerOperations.setSftpChannelConnection();
    }

    @Then("I disconnect from REMOTE server")
    public void iDisconnectFromRemoteServer() {
        remoteServerOperations.disconnectSession();
    }

    @Then("I disconnect SFTP Channel from REMOTE server")
    public void iDisconnectSftpChannelFromBatchServer() {
        remoteServerOperations.disconnectSftpChannel();
    }

    @When("I put test file {string} with Entity Type {} into a waiting folder")
    public void iPutTestFileWithEntityTypeIntoWaitingFolder(String fileName, EntityType entity) throws SftpException {
        String testFileLocalPath = testDataHandler.getEntityTypeTestFile(entity, fileName).getPath();
        remoteServerOperations.putFileInRemoteDirectory(testFileLocalPath,
                Config.getAcquisitionWaitingFolderOnBatchServerPath());
    }

    @When("I put new created EntityType {} test file into a waiting folder")
    public void iPutNewCreatedTestFileIntoWaitingFolder(EntityType entityType) throws SftpException {
        String testFileLocalPath = testDataHandler.getEntityTypeTestFile(entityType,
                utils.getVariable("newTestFileName")).getPath();
        remoteServerOperations.putFileInRemoteDirectory(testFileLocalPath,
                Config.getAcquisitionWaitingFolderOnBatchServerPath());
    }

    @When("I copy file {string} and name it using orgUnit {string} and stored endofday date and remember it")
    public void iCopyFileAndNameItUsingOrgunitAndStoredEndofdayDateAndRememberIt(String fileName, String orgUnitCode) {
        String newFileName = fileName.replace("ORGCODE", orgUnitCode).replace("YYYYMMDD",
                utils.getVariable("endofday"));
        testDataHandler.copyFile(EntityType.CUSTOMER, fileName, newFileName);
        utils.putVariable("newTestFileName", newFileName);
    }

    @When("I copy file {string}, name it using stored endofday date and remember it")
    public void iCopyFileNameItUsingStoredEndofdayDateAndRememberIt(String fileName) {
        String newFileName = fileName.replace("YYYYMMDD", utils.getVariable("endofday"));
        testDataHandler.copyFile(EntityType.CUSTOMER, fileName, newFileName);
        utils.putVariable("newTestFileName", newFileName);
    }

    @When("I change all RunTimestamp column values using stored endofday in remembered CUSTOMERS file")
    public void iChangeAllRunTimestampColumnValuesUsingStoredEndofdayInRememberedCustomersFile() {
        String rememberedName = utils.getVariable("newTestFileName");
        testDataHandler.copyTestFileChangingAllValuesInSpecifiedColumn(EntityType.CUSTOMER, rememberedName,
                rememberedName, "RunTimestamp", utils.getVariable("endofday")
                        + "111111");
    }

    @When("I change SubjectIds values in remembered CUSTOMERS file if were already entered by Batch Process")
    public void iChangeAllCustSourceUniqueIdAndCustSourceRefIdColumnValuesUsingStoredEndofdayInRememberedCustFile()
            throws Exception {
        String rememberedName = utils.getVariable("newTestFileName");
        testDataHandler.changeSubjectsIdsInCustomerFileIfWereAlreadyUsed(rememberedName,
                "subjectsIdsAlreadyEnteredByBatch.txt");
    }

    @When("I save used SubjectIds from remembered CUSTOMERS file "
            + "to remember them until next QA environment cleaning rebuild")
    public void iSaveUsedSubjectsIdsFromRememberedCustomersFileToRememberThemUntilNextQaEnvironmentCleaningRebuild() {
        String rememberedFileName = utils.getVariable("newTestFileName");
        String content = "";
        if (scenarioDataContainer.getValue("customersFilePutWithSuccess").equals("true")) {
            List<String> subjectsIdsList = testDataHandler.getListOfCustomersIdsFromCustomersFile(rememberedFileName);
            content = utils.getListAsSingleMultilineValue(subjectsIdsList);
        }
        testDataHandler.mergeExistingFileWithNewContent(Config.getCustomerTestFilesPath(),
                "subjectsIdsAlreadyEnteredByBatch.txt", content);
    }

    @When("I clear file that stores CustomersIDs already entered by batch, "
            + "if it is just after new QA build and old alerts do not exist in DB")
    public void iClearFileThatStoresCustomersIdsAlreadyEnteredByBatchIfLastQaBuildWasAfterLastCustomersLoadByBatch() {
        boolean condition1 = testDataHandler.isLastQaBuildDateAfterLastPutCustomersByBatch();
        boolean condition2 = scenarioDataContainer.getValue("doOldAlertsExists").equals("yes");
        if (condition1 && !condition2) {
            testDataHandler.createNewFile(Config.getCustomerTestFilesPath(),
                    "subjectsIdsAlreadyEnteredByBatch.txt", "");
        }

    }

    @When("I put remembered test file with {} Entity Type into waiting folder if it does not exist in Done folder")
    public void iPutRememberedTestFileWithEntityTypeIntoWaitingFolderIfDoesNotExistInDoneFolder(EntityType entityType)
            throws SftpException {
        if (!remoteServerOperations.waitForFileInRemoteDirectory(Config.getAcquisitionDoneFolderOnBatchServerPath(),
                utils.getVariable("newTestFileName"), 1)) {

            String testFileLocalPath = testDataHandler.getEntityTypeTestFile(entityType,
                    utils.getVariable("newTestFileName")).getPath();
            remoteServerOperations.putFileInRemoteDirectory(testFileLocalPath,
                    Config.getAcquisitionWaitingFolderOnBatchServerPath());
            String now = utils.getCurrentDateFormatted("YYYY-MM-dd hh:mm");
            testDataHandler.createNewFile(Config.getCustomerTestFilesPath(),
                    "lastCustomersPutDate.txt", now);
            scenarioDataContainer.putValue("customersFilePutWithSuccess", "true");
        } else {
            scenarioDataContainer.putValue("customersFilePutWithSuccess", "false");
        }
    }

    @When("I put file {string} from {string} local test files into {string} remote server folder")
    public void iPutFileFromLocalTestFilesIntoRemoteServerFolder(String fileName, String localSource,
                                                                 String remoteDestination) throws SftpException {
        fileName = fileName.equals("rememberedWatchlist") ? scenarioDataContainer.getValue("rememberedWatchlist")
                : fileName;
        String sourceFullPath = testDataHandler.getSpecifiedTestFilesLocalPath(localSource) + File.separator + fileName;
        String destinationPath = remoteServerOperations.getSpecifiedRemoteServerPath(remoteDestination);
        remoteServerOperations.putFileInRemoteDirectory(sourceFullPath, destinationPath);
    }

    @When("I wait {int} seconds for a test file {string} in Acquisition Done folder")
    public void iWaitSecondsForATestFileInAcquisitionDoneFolder(int seconds, String fileName) {
        remoteServerOperations.waitForFileInRemoteDirectory(Config.getAcquisitionDoneFolderOnBatchServerPath(),
                fileName, seconds);
    }

    @When("I add {string} suffix to file with remembered name in Done folder if exists")
    public void iAddSuffixToFileWithRememberedNameInDoneFolderIfExists(String suffix) {
        String doneFolderPath = Config.getAcquisitionDoneFolderOnBatchServerPath();

        if (remoteServerOperations.waitForFileInRemoteDirectory(doneFolderPath,
                utils.getVariable("newTestFileName"), 1)) {
            remoteServerOperations.renameFileInRemoteDirectory(doneFolderPath, utils.getVariable("newTestFileName"),
                    utils.getVariable("newTestFileName") + utils.getTextWithUniqueTimestamp(suffix));
        }
    }

    @When("I wait {int} seconds for new created test file in Acquisition Done folder")
    public void iWaitSecondsForNewCreatedTestFileInAcquisitionDoneFolder(int seconds) {
        remoteServerOperations.waitForFileInRemoteDirectory(Config.getAcquisitionDoneFolderOnBatchServerPath(),
                utils.getVariable("newTestFileName"), seconds);
    }

    @When("^I write Zurich groups names")
    public void iWriteZurichGroupNames() {
        testDataHandler.writeToConsoleZurichGroupsNames();
    }

    @When("I create flag file needed for watchlist files to be processed using {string} aliases file")
    public void iCreateFlagFileNeededForWatchlistFilesToBeProcessed(String nativeAliasesFileName) {
        String path = testDataHandler.getSpecifiedTestFilesLocalPath("WATCHLIST");
        String content = scenarioDataContainer.getValue("rememberedWatchlist") + "~"
                + nativeAliasesFileName + "~4";
        testDataHandler.createNewFile(path, "flag.txt", content);
    }

    @When("I remove test file {string} from Acquisition Done folder if exists")
    public void iRemoveTestFileFromAcquisitionDoneFolderIfExists(String fileName) {
        if (remoteServerOperations.waitForFileInRemoteDirectory(Config.getAcquisitionDoneFolderOnBatchServerPath(),
                fileName, 1)) {
            remoteServerOperations.removeFileFromRemoteDirectory(Config.getAcquisitionDoneFolderOnBatchServerPath(),
                    fileName);
        }
    }

    @When("I remove new created test file from Acquisition Done folder if exists")
    public void iRemoveNewCreatedTestFileFromAcquisitionDoneFolderIfExists() {
        String fileName = utils.getVariable("newTestFileName");
        if (remoteServerOperations.waitForFileInRemoteDirectory(Config.getAcquisitionDoneFolderOnBatchServerPath(),
                fileName, 1)) {
            remoteServerOperations.removeFileFromRemoteDirectory(Config.getAcquisitionDoneFolderOnBatchServerPath(),
                    fileName);
        }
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
        utils.putVariable(columnName, testDataHandler.getColumnValueFromRowOfTestFile(entityType,
                utils.getVariable("newTestFileName"), columnName, rowId));
    }

    @When("I create EntityType {} random test file with date on CURRENTDAY and store its name")
    public void iCreateEntityTypeRandomTestFileWithDateOnCurrentDayAndStoreItsName(EntityType entityType) {
        String outputFileName = testDataHandler.getNewTestFileName(entityType, utils.getVariable("CURRENTDAY"));
        utils.putVariable("newTestFileName", outputFileName);
        testDataHandler.copyTestFileChangingColumnValueInSpecifiedRow(entityType,
                entityType.getDefaultTestFileName(),
                outputFileName, EntityType.CUSTOMER.getDefaultTestFileIdName(), testDataHandler
                        .generateRandomCustomerId(), "");
        testDataHandler.copyTestFileChangingColumnValueInSpecifiedRow(entityType, outputFileName,
                outputFileName, EntityType.CUSTOMER.getDefaultTestFileIdName(), testDataHandler
                        .generateRandomCustomerId(), "");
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

    @When("I check & store CURRENTDAY date in NetReveal DB")

    public void iCheckAndStoreCurrentDayDateInNetRevealDb() {
        netRevealDatabase.loadSingleQueryResultSet("select CURRENTDAY from calendar_state");
        String currentDay = netRevealDatabase.getSingleColumnValuesFromResultSet("CURRENTDAY").get(0);
        System.out.println("CURRENTDAY: " + currentDay);
        utils.putVariable("CURRENTDAY", currentDay);
    }

    @When("I put new date in endofday file on BATCH server")
    public void iPutNewDateInEndofdayFileOnBatchServer() throws SftpException {
        String filePath = Config.getTestDataAcquisitionFolderPath();
        testDataHandler.createNewFile(filePath, "endofday.txt", utils.getVariable("CURRENTDAY"));
        remoteServerOperations.putFileInRemoteDirectory(filePath + '/' + "endofday.txt",
                Config.getAcquisitionFolderOnBatchServerPath());
    }

    @When("I read and store date from endofday file from BATCH server for orgUnit code: {string}")
    public void iReadDateFromEndofdayFileOnBatchServer(String orgUnitCode) {
        String endOfday = remoteServerOperations.readFileFromRemoteDirectory("endofday" + orgUnitCode + ".txt",
                Config.getAcquisitionFolderOnBatchServerPath());
        utils.putVariable("endofday", endOfday);
    }

    @When("I assert that file {string} appeared in {string} remote server directory waiting up to {int} seconds")
    public void iAssertThatFileAppearedInRemoteServerDirectoryWaitingUpToSeconds(String fileName,
                                                                                 String remoteDirectoryName,
                                                                                 int seconds) {
        fileName = fileName.equals("rememberedWatchlist") ? scenarioDataContainer.getValue("rememberedWatchlist")
                : fileName;
        String remoteDirectoryPath = remoteServerOperations.getSpecifiedRemoteServerPath(remoteDirectoryName);

        boolean fileAppeared = remoteServerOperations.waitForFileInRemoteDirectory(remoteDirectoryPath, fileName,
                seconds);
        assertWithMessage("File " + fileName + " does not EXIST.").that(fileAppeared).isTrue();
    }

    @Then("I assert that file {string} disappeared in {string} remote server directory waiting up to {int} seconds")
    public void iAssertThatFileDisappearedInRemoteServerDirectoryWaitingUpToSeconds(String fileName,
                                                                                    String remoteDirectoryName,
                                                                                    int seconds) {
        String remoteDirectoryPath = remoteServerOperations.getSpecifiedRemoteServerPath(remoteDirectoryName);
        boolean fileDisappeared = remoteServerOperations.waitForFileToDisappearInRemoteDirectory(remoteDirectoryPath,
                fileName, seconds);
        assertWithMessage("File " + fileName + " still EXISTS.").that(fileDisappeared).isTrue();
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

    @When("I create test file {string} with content {string} in {string} test files directory")
    public void iCreateTestFileWithContentInTestFilesDirectory(String fileName, String content,
                                                               String destination) throws ParseException {
        String now = utils.getCurrentDateFormatted("yyyy-MM-dd HH:mm");
        content = content.equals("CURRENT LOCAL TIME") ? now : content;
        content = content.equals("CURRENT DB TIME") ? databaseDataHandler.getAndStoreCurrentTimeFromDb() : content;
        String localTestFilesPath = testDataHandler.getSpecifiedTestFilesLocalPath(destination);
        testDataHandler.createNewFile(localTestFilesPath, fileName, content);
    }

    @When("I get and store as list rows of {string} file from local {string} test files directory")
    public void iGetAndStoreAsListRowsOfFileFromLocalTestFilesDirectory(String fileName, String sourceLocalFolder) {
        String sourceFileLocalPath = testDataHandler.getSpecifiedTestFilesLocalPath(sourceLocalFolder) + File.separator
                + fileName;
        List<String> contentList = testDataHandler.readLocalFileAndGetNotEmptyRows(sourceFileLocalPath);
        scenarioDataContainer.putList("rememberedList", contentList);
    }

    @Then("I remove new created EntityType {} test file")
    public void iRemoveNewCreatedEntityTypeTestFile(EntityType entityType) {
        testDataHandler.removeEntityTypeFileFromLocalDirectory(entityType, utils.getVariable("newTestFileName"));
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
        testDataHandler.createNewFile(path, lastWatchlistNameFile,
                scenarioDataContainer.getValue("rememberedWatchlist"));
    }

    @Then("I assert that selected data for generated RT alert in DB is the same as that in XML RT message sent from "
            + "file {string}")
    public void iAssertThatSelectedDataForGeneratedRtAlertInDbIsTheSameAsThatInXmlRtMessageSent(String fileName)
            throws Exception {
        boolean result = testDataHandler.verifyDbDataOfAllGeneratedRealTimeAlerts(fileName);
        assertWithMessage(scenarioDataContainer.getTestFinalMessage()).that(result).isTrue();
    }

    @Then("I assert that selected data for generated Batch alert"
            + " in the DB is the same as that in the CUSTOMER file {string}")
    public void iAssertThatSelectedDataForGeneratedBatchAlertInDbIsTheSameAsThatInCustomerFile(
            String customerFileName) {
        assertThat(testDataHandler.areGeneratedAlertsInBatchProcessSavedInDbAsExpected(customerFileName,
                "2023-04-05")).isTrue();
    }
}