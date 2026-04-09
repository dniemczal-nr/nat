package com.netreveal.glue;

import com.jcraft.jsch.SftpException;
import com.netreveal.pages.AlertDetailsManualPage;
import com.netreveal.pages.menuItems.groupWork.AllAlertsPage;
import com.netreveal.support.*;
import com.util.Config;
import io.cucumber.java.en.Given;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;
import io.qameta.allure.Allure;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;

import java.io.File;

import static com.google.common.truth.Truth.assertThat;
import static com.google.common.truth.Truth.assertWithMessage;

public class RemoteServerStepDefs {

    private AllAlertsPage allAlertsPage;
    private AlertDetailsManualPage alertDetailsManualPage;
    private NetRevealDatabase netRevealDatabase = NetRevealDatabase.getInstance();
    private Utils utils = new Utils();
    private Waits waits = new Waits();
    private static final Logger logger = LogManager.getLogger();
    private RemoteServerOperations remoteServerOperations = RemoteServerOperations.getInstance();
    private TestDataHandler testDataHandler = TestDataHandler.getInstance();
    private DatabaseDataHandler databaseDataHandler = DatabaseDataHandler.getInstance();
    private ScenarioDataContainer scenarioDataContainer = ScenarioDataContainer.getInstance();

    @Given("I set connection with {int} BATCH server")
    public void iSetConnectionWithBatchServer(int batchServerNo) {
        remoteServerOperations.setConnectionUsingSshKey(Config.getBatchServerUserName(batchServerNo),
                Config.getBatchServerHost(batchServerNo), Integer.parseInt(Config.getBatchServerPort(batchServerNo)),
                Config.getServerPrivateKeyLocalPath(batchServerNo));
    }

    @Given("I set connection with {int} BATCH server using username and password")
    public void iSetConnectionWithBatchServerUsingUsernameAndPassword(int batchServerNo) {
        remoteServerOperations.setConnectionUsingPassword(Config.getBatchServerUserName(batchServerNo),
                Config.getBatchServerHost(batchServerNo), Integer.parseInt(Config.getBatchServerPort(batchServerNo)),
                Config.getBatchServerPassword(batchServerNo));
    }

    @Given("I set connection with {int} BATCH server using proper method according to environment")
    public void iSetConnectionWithBatchServerUsingMethodAccordingToEnvironment(int batchServerNo) {
        String connectionMethod = Config.getServerConnectingMethod();
        if (connectionMethod.equals("password")) {
            remoteServerOperations.setConnectionUsingPassword(Config.getBatchServerUserName(batchServerNo),
                    Config.getBatchServerHost(batchServerNo), Integer.parseInt(Config.getBatchServerPort(batchServerNo)),
                    Config.getBatchServerPassword(batchServerNo));
        } else if (connectionMethod.equals("key")) {
            remoteServerOperations.setConnectionUsingSshKey(Config.getBatchServerUserName(batchServerNo),
                    Config.getBatchServerHost(batchServerNo), Integer.parseInt(Config.getBatchServerPort(batchServerNo)),
                    Config.getServerPrivateKeyLocalPath(batchServerNo));
        } else {
            logger.error("Connection method is not specified properly. Use 'serverConnectingMethod' variable"
                    + " in <this_environment>.properties file to specify this.");
        }
    }

    @Given("I set connection with RT server using proper method according to environment")
    public void iSetConnectionWithRtServerUsingMethodAccordingToEnvironment() {
        String connectionMethod = Config.getServerConnectingMethod();
        if (connectionMethod.equals("password")) {
            remoteServerOperations.setConnectionUsingPassword(Config.getRtServerUserName(),
                    Config.getRtServerHost(), Integer.parseInt(Config.getRtServerPort()),
                    Config.getRtServerPassword());
        } else if (connectionMethod.equals("key")) {
            remoteServerOperations.setConnectionUsingSshKey(Config.getRtServerUserName(),
                    Config.getRtServerHost(), Integer.parseInt(Config.getRtServerPort()),
                    Config.getServerPrivateKeyLocalPath(1));
        } else {
            logger.error("Connection method is not specified properly. Use 'serverConnectingMethod' variable"
                    + " in <this_environment>.properties file to specify this.");
        }
    }

    @Given("I set connection with UI server using proper method according to environment")
    public void iSetConnectionWithUiServerUsingMethodAccordingToEnvironment() {
        String connectionMethod = Config.getServerConnectingMethod();
        if (connectionMethod.equals("password")) {
            remoteServerOperations.setConnectionUsingPassword(Config.getAppHostUserName(),
                    Config.getAppHostName(), Integer.parseInt(Config.getAppServerPort()),
                    Config.getAppHostUserPassword());
        } else if (connectionMethod.equals("key")) {
            remoteServerOperations.setConnectionUsingSshKey(Config.getAppHostUserName(),
                    Config.getAppHostName(), Integer.parseInt(Config.getAppServerPort()),
                    Config.getServerPrivateKeyLocalPath(1));
        } else {
            logger.error("Connection method is not specified properly. Use 'serverConnectingMethod' variable"
                    + " in <this_environment>.properties file to specify this.");
        }
    }

    @Given("I set connection with SMBD server using proper method according to environment")
    public void iSetConnectionWithSmbdServerUsingMethodAccordingToEnvironment() {
        String connectionMethod = Config.getServerConnectingMethod();
        if (connectionMethod.equals("password")) {
            remoteServerOperations.setConnectionUsingPassword(Config.getSmbdServerUserName(),
                    Config.getSmbdServerHost(), Integer.parseInt(Config.getSmbdServerPort()),
                    Config.getSmbdServerPassword());
        } else if (connectionMethod.equals("key")) {
            remoteServerOperations.setConnectionUsingSshKey(Config.getSmbdServerUserName(),
                    Config.getSmbdServerHost(), Integer.parseInt(Config.getSmbdServerPort()),
                    Config.getServerPrivateKeyLocalPath(1));
        } else {
            logger.error("Connection method is not specified properly. Use 'serverConnectingMethod' variable"
                    + " in <this_environment>.properties file to specify this.");
        }
    }


    @Given("I set connection with SMBD server")
    public void iSetConnectionWithSmbdServer() {
        remoteServerOperations.setConnectionUsingSshKey(Config.getSmbdServerUserName(),
                Config.getSmbdServerHost(), Integer.parseInt(Config.getSmbdServerPort()),
                Config.getSmbdServerPrivateKeyLocalPath());
    }

    @Given("I set SFTP Channel connection with connected REMOTE server")
    public void iSetSftpChannelConnectionWithBatchServer() {
        remoteServerOperations.setSftpChannelConnection();
    }

    @Then("I disconnect from REMOTE server")
    public void iDisconnectFromRemoteServer() {
        remoteServerOperations.disconnectSession();
    }

    @Then("I assert that REMOTE server is running, waiting up to {int} seconds for its response")
    public void iAssertThatRemoteServerIsRunningWaiting(String fileName,
                                                        String remoteDirectoryName,
                                                        int seconds) {
        fileName = fileName.equals("rememberedWatchlist") ? scenarioDataContainer.getValue("rememberedWatchlist")
                : fileName;
        String remoteDirectoryPath = remoteServerOperations.getSpecifiedRemoteServerPath(remoteDirectoryName);

        boolean fileAppeared = remoteServerOperations.waitForFileInRemoteDirectory(remoteDirectoryPath, fileName,
                seconds);
        assertWithMessage("File " + fileName + " does not EXIST.").that(fileAppeared).isTrue();
    }

    @When("I put test file {string} with Entity Type {} into a waiting folder")
    public void iPutTestFileWithEntityTypeIntoWaitingFolder(String fileName, EntityType entity) throws
            SftpException {
        String testFileLocalPath = testDataHandler.getEntityTypeTestFile(entity, fileName).getPath();
        remoteServerOperations.putFileInRemoteDirectory(testFileLocalPath,
                Config.getAcquisitionWaitingFolderOnBatchServerPath());
    }

    @When("I put new created EntityType {} test file into a waiting folder")
    public void iPutNewCreatedTestFileIntoWaitingFolder(EntityType entityType) throws SftpException {
        String testFileLocalPath = testDataHandler.getEntityTypeTestFile(entityType,
                scenarioDataContainer.getValue("newTestFileName")).getPath();
        remoteServerOperations.putFileInRemoteDirectory(testFileLocalPath,
                Config.getAcquisitionWaitingFolderOnBatchServerPath());
    }

    @When("I put remembered test file with {} Entity Type into waiting folder if it does not exist in Done folder")
    public void iPutRememberedTestFileWithEntityTypeIntoWaitingFolderIfDoesNotExistInDoneFolder(EntityType entityType) {
        String testFileLocalPath = testDataHandler.getEntityTypeTestFile(entityType,
                scenarioDataContainer.getValue(entityType.getGenericFileDescription())).getPath();
        if (!remoteServerOperations.waitForFileInRemoteDirectory(Config.getAcquisitionDoneFolderOnBatchServerPath(),
                scenarioDataContainer.getValue(entityType.getGenericFileDescription()), 1)) {
            remoteServerOperations.putFileInRemoteDirectory(testFileLocalPath,
                    Config.getAcquisitionWaitingFolderOnBatchServerPath());
            scenarioDataContainer.putValue("filePutWithSuccess", "true");
        } else {
            scenarioDataContainer.putValue("filePutWithSuccess", "false");
            String errorInfo = "File " + testFileLocalPath + " exists in DONE folder.";
            logger.error(errorInfo);
            throw new RuntimeException(errorInfo);
        }
    }

    @When("I put {string} test file with {} Entity Type into waiting folder if it does not exist in Done folder")
    public void iPutRememberedTestFileWithEntityTypeIntoWaitingFolderIfDoesNotExistInDoneFolder(String fileName, EntityType entityType) {
        String newFileName = fileName.replaceAll("\\d{8}", scenarioDataContainer.getValue("endofday"));
        testDataHandler.copyFile(entityType, fileName, newFileName);

        if (!remoteServerOperations.waitForFileInRemoteDirectory(Config.getAcquisitionDoneFolderOnBatchServerPath(),
                scenarioDataContainer.getValue(entityType.getGenericFileDescription()), 1)) {
            String testFileLocalPath = testDataHandler.getEntityTypeTestFile(entityType,
                    scenarioDataContainer.getValue(entityType.getGenericFileDescription())).getPath();
            remoteServerOperations.putFileInRemoteDirectory(testFileLocalPath,
                    Config.getAcquisitionWaitingFolderOnBatchServerPath());
            scenarioDataContainer.putValue("filePutWithSuccess", "true");
        } else {
            scenarioDataContainer.putValue("filePutWithSuccess", "false");
        }
    }

    @When("I put flag test file from directory {string} into a waiting folder")
    public void iPutFlagTestFileFromDirectoryIntoWaitingFolder(String fileName) throws SftpException {
        String testFileLocalPath = testDataHandler.getBatchFlagTestFile(fileName).getPath();
        remoteServerOperations.putFileInRemoteDirectory(testFileLocalPath,
                Config.getAcquisitionWaitingFolderOnBatchServerPath());
        remoteServerOperations.waitForFileInRemoteDirectory(Config.getAcquisitionWaitingFolderOnBatchServerPath(),
                "envelope_" + scenarioDataContainer.getValue("envelopEndofdayPlusOne") + ".zip.flag",
                3);
    }

    @When("I put test file from directory {string} into a waiting folder")
    public void iPutTestFileFromDirectoryIntoWaitingFolder(String directoryName) throws SftpException {
        String testFileLocalPath = testDataHandler.getBatchTestFile(directoryName).getPath();
        remoteServerOperations.putFileInRemoteDirectory(testFileLocalPath,
                Config.getAcquisitionWaitingFolderOnBatchServerPath());
        remoteServerOperations.waitForFileInRemoteDirectory(Config.getAcquisitionWaitingFolderOnBatchServerPath(),
                directoryName, 3);
    }

    @When("I put test file {string} from directory {string} into a waiting folder")
    public void iPutTestFileFromDirectoryIntoWaitingFolder(String fileName, String directoryName) throws SftpException {
        String testFileLocalPath = testDataHandler.getBatchTestFile(directoryName, fileName).getPath();
        remoteServerOperations.putFileInRemoteDirectory(testFileLocalPath,
                Config.getAcquisitionWaitingFolderOnBatchServerPath());
        remoteServerOperations.waitForFileInRemoteDirectory(Config.getAcquisitionWaitingFolderOnBatchServerPath(),
                fileName, 3);
    }

    @When("I remove test file {string} from Acquisition Waiting folder if exists")
    public void iRemoveTestFileFromAcquisitionWaitingFolderIfExists(String fileName) {
        if (remoteServerOperations.waitForFileInRemoteDirectory(Config.getAcquisitionDoneFolderOnBatchServerPath(),
                fileName, 1)) {
            remoteServerOperations.removeFileFromRemoteDirectory(Config.getAcquisitionDoneFolderOnBatchServerPath(),
                    fileName);
            logger.info("'" + fileName + "' file deleted from waiting folder.");
        } else {
            logger.info("There is no '" + fileName + "' file in waiting folder anymore.");
        }
    }

    @When("I remove remembered test file with {} Entity Type from Waiting folder")
    public void iRemoveRememberedTestFileWithEntityTypeFromWaitingFolder(EntityType entityType) {
        String fileName = scenarioDataContainer.getValue(entityType.getGenericFileDescription());
        if (remoteServerOperations.waitForFileInRemoteDirectory(Config.getAcquisitionWaitingFolderOnBatchServerPath(),
                fileName, 1)) {
            remoteServerOperations.removeFileFromRemoteDirectory(Config.getAcquisitionDoneFolderOnBatchServerPath(),
                    fileName);
            scenarioDataContainer.putValue("fileExistedSoWasDeleted", "true");
            logger.info("'" + fileName + "' file deleted from waiting folder.");
        } else {
            scenarioDataContainer.putValue("fileExistedSoWasDeleted", "false");
            logger.info("There is no '" + fileName + "' file in waiting folder anymore.");
        }
    }

    @When("I create flag test file in directory {string}")
    public void iCreateFlagTestFileInDirectory(String directoryName) {
        testDataHandler.createEmptyFlagFile(directoryName);
    }

    @Then("I assert that envelope_.zip.log file is created on waiting folder")
    public void iAssertThatEnvelopeZipLogFileIsCreatedOnWaitingFolder() {
        assertThat(remoteServerOperations.isEnvelopeZipLogFilePresentOnBatchServer()).isTrue();
    }

    @Then("I assert that there is at least {long} MB of free space on the root of the last connected server")
    public void iAssertThatThereIsAtLeastMbOfFreeSpaceOnTheRootOfTheLastConnectedServer(long limitValue) {
        String serverResponse = scenarioDataContainer.getValue("response").trim();
        boolean result = utils.hasEnoughFreeSpaceMb(serverResponse, limitValue);
        assertWithMessage("There is not enough free space on the server. It is expected "
                + limitValue + " MB of free space. Current free space: " + utils.parseMbValueFromConsole(serverResponse)
                + " MB.").that(result).isTrue();
    }

    @Then("I assert that envelope_.zip.flag.log file is created on waiting folder")
    public void iAssertThatEnvelopeFlagZipLogFileIsCreatedOnWaitingFolder() throws SftpException {
        assertThat(remoteServerOperations.isEnvelopeZipFlagLogFilePresentOnBatchServer()).isTrue();
    }

    @When("I put file {string} from {string} local test files into {string} remote server folder")
    public void iPutFileFromLocalTestFilesIntoRemoteServerFolder(String fileName, String localSource,
                                                                 String remoteDestination) throws SftpException {
        if (fileName.contains("remembered:")) {
            fileName = scenarioDataContainer.getValue(fileName.replace("remembered:", ""));
        }
        String sourceFullPath = testDataHandler.getSpecifiedTestFilesLocalPath(localSource) + File.separator + fileName;
        String destinationPath = remoteServerOperations.getSpecifiedRemoteServerPath(remoteDestination);
        remoteServerOperations.putFileInRemoteDirectory(sourceFullPath, destinationPath);
    }

    @When("I wait {int} seconds for a test file {string} in Acquisition Done folder")
    public void iWaitSecondsForATestFileInAcquisitionDoneFolder(int seconds, String fileName) {
        remoteServerOperations.waitForFileInRemoteDirectory(Config.getAcquisitionDoneFolderOnBatchServerPath(),
                fileName, seconds);
    }

    @When("I wait {int} seconds for remembered EntityType {} test file in Acquisition Done folder")
    public void iWaitSecondsForRememberedEntityTypeTestFileInAcquisitionDoneFolder(int seconds, EntityType entityType) {
        String testFileName = scenarioDataContainer.getValue(entityType.getGenericFileDescription());
        assertThat(remoteServerOperations.waitForFileInRemoteDirectory(Config.getAcquisitionDoneFolderOnBatchServerPath(),
                testFileName, seconds));
    }

    @When("I add {string} suffix to file with remembered name in Done folder if exists")
    public void iAddSuffixToFileWithRememberedNameInDoneFolderIfExists(String suffix) {
        String doneFolderPath = Config.getAcquisitionDoneFolderOnBatchServerPath();

        if (remoteServerOperations.waitForFileInRemoteDirectory(doneFolderPath,
                scenarioDataContainer.getValue("newTestFileName"), 1)) {
            remoteServerOperations.renameFileInRemoteDirectory(doneFolderPath,
                    scenarioDataContainer.getValue("newTestFileName"),
                    scenarioDataContainer.getValue("newTestFileName")
                            + utils.getTextWithUniqueTimestamp(suffix));
        }
    }

    @When("I wait {int} seconds for new created test file in Acquisition Done folder")
    public void iWaitSecondsForNewCreatedTestFileInAcquisitionDoneFolder(int seconds) {
        remoteServerOperations.waitForFileInRemoteDirectory(Config.getAcquisitionDoneFolderOnBatchServerPath(),
                scenarioDataContainer.getValue("newTestFileName"), seconds);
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
        String fileName = scenarioDataContainer.getValue("newTestFileName");
        if (remoteServerOperations.waitForFileInRemoteDirectory(Config.getAcquisitionDoneFolderOnBatchServerPath(),
                fileName, 1)) {
            remoteServerOperations.removeFileFromRemoteDirectory(Config.getAcquisitionDoneFolderOnBatchServerPath(),
                    fileName);
        }
    }

    @When("I put new date in endofday file on BATCH server")
    public void iPutNewDateInEndofdayFileOnBatchServer() throws SftpException {
        String filePath = Config.getTestDataAcquisitionFolderPath();
        testDataHandler.createNewTextFile(filePath, "endofday.txt",
                scenarioDataContainer.getValue("endofday"));
        remoteServerOperations.putFileInRemoteDirectory(filePath + '/' + "endofday.txt",
                Config.getAcquisitionFolderOnBatchServerPath());
    }

    @When("I read and store date from endofday file from BATCH server for orgUnit code: {string}")
    public void iReadDateFromEndofdayFileOnBatchServer(String orgUnitCode) {
        String endOfday = remoteServerOperations.readFileFromRemoteDirectory("endofday" + orgUnitCode + ".txt",
                Config.getAcquisitionFolderOnBatchServerPath());
        scenarioDataContainer.putValue("endofday", endOfday.trim());
    }

    @When("I read and store date from endofday file from BATCH server")
    public void iReadDateFromEndofdayFileOnBatchServer() {
        String endOfday = remoteServerOperations.readFileFromRemoteDirectory("endofday.txt",
                Config.getAcquisitionFolderOnBatchServerPath());
        scenarioDataContainer.putValue("endofday", endOfday.trim());
    }

    @When("I read, increment by {int} days and store date from endofday file from BATCH server")
    public void iReadIncrementByDaysAndStoreDateFromEndofdayFileOnBatchServer(int days) {
        String endOfDay = remoteServerOperations.readFileFromRemoteDirectory("endofday.txt",
                Config.getAcquisitionFolderOnBatchServerPath());
        String newEndOfDay = utils.addDaysToDate(endOfDay.trim(), days, "yyyyMMdd");
        scenarioDataContainer.putValue("endofday", newEndOfDay);
    }

    @When("I get and store Client Version from UI server")
    public void iGetAndStoreClientVersionFromUiServer() {
        String fileContent = remoteServerOperations.readFileFromRemoteDirectory("base_config.properties",
                "/opt/NetReveal_UI_1/conf");
        String clientVersion = testDataHandler.extractVersionFromPropertiesContent(fileContent);
        scenarioDataContainer.putValue("clientVersion", clientVersion);
    }

    @When("I change endofday value to stored CURRENTDAY value, increment it by {int} days and store")
    public void iChangeEndofdayValueToStoredCurrentDayValueIncrementItByDaysAndStore(int days) {
        String currentDay = scenarioDataContainer.getValue("CURRENTDAY");
        String newEndOfDay = utils.addDaysToDate(currentDay.trim(), days, "yyyyMMdd");
        scenarioDataContainer.putValue("endofday", newEndOfDay);
    }

    @When("I change endofday value based on the stored ENDOFDAY, CURRENTDAY and date from CALENDAR_SIGNAL and store it")
    public void iChangeEndofdayValueBasedOnStoredCurrentdayAndDateFromCalendarSignalAndStoreIt() {
        String endOfDay = scenarioDataContainer.getValue("ENDOFDAY");
        String currentDay = scenarioDataContainer.getValue("CURRENTDAY");
        String lastProcessCalendarSignalDate = scenarioDataContainer.getValue("lastCalendarSignalDate");
        int lastProcessVsCurrentDay = utils.compareTwoStringDates(lastProcessCalendarSignalDate, "yyyyMMdd",
                currentDay, "yyyyMMdd");
        int currentDayVsEndOfDay = utils.compareTwoStringDates(currentDay, "yyyyMMdd",
                lastProcessCalendarSignalDate, "yyyyMMdd");
        String newEndOfDay = null;
        if (lastProcessVsCurrentDay >= 0) {
            newEndOfDay = utils.addDaysToDate(currentDay.trim(), 1, "yyyyMMdd");
        } else {
            newEndOfDay = currentDay;
        }
        scenarioDataContainer.putValue("endofday", newEndOfDay);
        logger.info("endofday.txt on server is set to: " + newEndOfDay);
    }


    @When("I get file {string} from {string} REMOTE server directory and save it in local {string} test "
            + "files directory")
    public void iGetFileFromRemoteServerDirectoryAndSaveItInLocalTestFilesDirectory(String filename,
                                                                                    String remoteSource,
                                                                                    String localDestination) {
        String sourcePath = remoteServerOperations.getSpecifiedRemoteServerPath(remoteSource);
        String localTestFilesPath = testDataHandler.getSpecifiedTestFilesLocalPath(localDestination);
        String fileContent = remoteServerOperations.readFileFromRemoteDirectory(filename, sourcePath);
        testDataHandler.createNewTextFile(localTestFilesPath, filename, fileContent);
    }

    @When("I assert that file {string} appeared in {string} remote server directory waiting up to {int} seconds")
    public void iAssertThatFileAppearedInRemoteServerDirectoryWaitingUpToSeconds(String fileName,
                                                                                 String remoteDirectoryName,
                                                                                 int seconds) {
        if (fileName.contains("remembered:")) {
            fileName = scenarioDataContainer.getValue(fileName.replace("remembered:", ""));
        }
        String remoteDirectoryPath = remoteServerOperations.getSpecifiedRemoteServerPath(remoteDirectoryName);

        boolean fileAppeared = remoteServerOperations.waitForFileInRemoteDirectory(remoteDirectoryPath, fileName,
                seconds);
        assertWithMessage("File " + fileName + " does not EXIST.").that(fileAppeared).isTrue();
    }

    @Then("I assert that file {string} disappeared in {string} remote server directory waiting up to {int} seconds")
    public void iAssertThatFileDisappearedInRemoteServerDirectoryWaitingUpToSeconds(String fileName,
                                                                                    String remoteDirectoryName,
                                                                                    int seconds) {
        if (fileName.contains("remembered:")) {
            fileName = scenarioDataContainer.getValue(fileName.replace("remembered:", ""));
        }
        String remoteDirectoryPath = remoteServerOperations.getSpecifiedRemoteServerPath(remoteDirectoryName);
        boolean fileDisappeared = remoteServerOperations.waitForFileToDisappearInRemoteDirectory(remoteDirectoryPath,
                fileName, seconds);
        assertWithMessage("File " + fileName + " still EXISTS.").that(fileDisappeared).isTrue();
    }

    @Then("I assert that all required server connections were established")
    public void iAssertThatAllRequiredServerConnectionsWereEstablished() {
        boolean result = true;
        StringBuilder message = new StringBuilder("Established connections: \n");
        if (scenarioDataContainer.getValue("BATCH").equals("connection required")) {
            if (scenarioDataContainer.getValue(Config.getBatchServerHost(1)).equals("connected")) {
                message.append("BATCH: SUCCESS\n");
            } else {
                message.append("BATCH: FAIL\n");
                result = false;
            }
        }
        if (scenarioDataContainer.getValue("RT").equals("connection required")) {
            if (scenarioDataContainer.getValue(Config.getRtServerHost()).equals("connected")) {
                message.append("RT: SUCCESS\n");
            } else {
                message.append("RT: FAIL\n");
                result = false;
            }
        }
        if (scenarioDataContainer.getValue("SMBD").equals("connection required")) {
            if (scenarioDataContainer.getValue(Config.getSmbdServerHost()).equals("connected")) {
                message.append("SMBD: SUCCESS\n");
            } else {
                message.append("SMBD: FAIL\n");
                result = false;
            }
        }
        logger.info(message);
        Allure.addAttachment("Servers connections details", message.toString());
        assertWithMessage(String.valueOf(message)).that(result).isTrue();
    }
}