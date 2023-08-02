package com.netreveal.glue;

import com.netreveal.pages.AlertDetailsManualPage;
import com.netreveal.pages.menuItems.groupWork.AllAlertsPage;
import com.netreveal.support.*;
import com.util.Config;
import io.cucumber.java.en.Given;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;

import java.io.File;
import java.util.List;

import static com.google.common.truth.Truth.assertThat;


public class TestFilesStepDefs {

    private AllAlertsPage allAlertsPage;
    private AlertDetailsManualPage alertDetailsManualPage;
    private NetRevealDatabase netRevealDatabase = NetRevealDatabase.initNetRevealDatabase();
    private Utils utils = new Utils();
    private Waits waits = new Waits();
    private RemoteServerConnection remoteServerConnection = new RemoteServerConnection();
    private TestDataHandler testDataHandler = new TestDataHandler();
    private ScenarioDataContainer scenarioDataContainer = ScenarioDataContainer.getInstance();
    private DatabaseDataHandler databaseDataHandler;


    @Given("I set connection with {int} BATCH server")
    public void iSetConnectionWithBatchServer(int batchServerNo) {
        remoteServerConnection.setConnection(Config.getBatchServerUserName(batchServerNo),
                Config.getBatchServerHost(batchServerNo), Integer.parseInt(Config.getBatchServerPort(batchServerNo)),
                Config.getBatchServerPrivateKeyLocalPath(batchServerNo));
    }

    @Given("I set SFTP Channel connection with BATCH server")
    public void iSetSftpChannelConnectionWithBatchServer() {
        remoteServerConnection.setSftpChannelConnection();
    }

    @Then("I disconnect from BATCH server")
    public void iDisconnectFromBatchServer() {
        remoteServerConnection.disconnectSession();
    }

    @Then("I disconnect SFTP Channel from BATCH server")
    public void iDisconnectSftpChannelFromBatchServer() {
        remoteServerConnection.disconnectSftpChannel();
    }

    @When("I put test file {string} with Entity Type {} into a waiting folder")
    public void iPutTestFileWithEntityTypeIntoWaitingFolder(String fileName, EntityType entity) {
        String testFileLocalPath = testDataHandler.getEntityTypeTestFile(entity, fileName).getPath();
        remoteServerConnection.putFileInRemoteDirectory(testFileLocalPath,
                Config.getAcquisitionWaitingFolderOnBatchServerPath());
    }

    @When("I put new created EntityType {} test file into a waiting folder")
    public void iPutNewCreatedTestFileIntoWaitingFolder(EntityType entityType) {
        String testFileLocalPath = testDataHandler.getEntityTypeTestFile(entityType,
                utils.getVariable("newTestFileName")).getPath();
        remoteServerConnection.putFileInRemoteDirectory(testFileLocalPath,
                Config.getAcquisitionWaitingFolderOnBatchServerPath());
    }

    @When("I copy file {string} and name it using orgUnit {string} and stored endofday date and remember it")
    public void iCopyFileAndNameItUsingOrgunitAndStoredEndofdayDateAndRememberIt(String fileName, String orgUnitCode) {
        String newFileName = fileName.replace("ORGCODE", orgUnitCode).replace("YYYYMMDD",
                utils.getVariable("endofday"));
        testDataHandler.copyFile(EntityType.CUSTOMER, fileName, newFileName);
        utils.putVariable("newTestFileName", newFileName);
    }

    @When("I copy file {string} and name it using stored endofday date and remember it")
    public void iCopyFileAndNameItUsingStoredEndofdayDateAndRememberIt(String fileName) {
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

    @When("I verify remembered CUSTOMERS file if its SubjectIds are contained in file {string}")
    public void iVerifyRememberedCustomersFileIfItsSubjectIdsWereAlreadyImportedByBatch(String fileName)
            throws Exception {
        String letter = String.valueOf(testDataHandler.getNextAlphabetLetterFromSpecifiedRange(
                'A', "[N-P]"));
        String rememberedName = utils.getVariable("newTestFileName");
        String contentToCheck = testDataHandler.readLocalFile(Config.getCustomerTestFilesPath()
                + File.separator + fileName);
        List<String> listOfIdsToVerify = testDataHandler.getListOfCustomersIdsFromCustomerFile(rememberedName);
        scenarioDataContainer.putValue("areSubjectsIdsContainedInFile", "false");
        for (String subjectId : listOfIdsToVerify) {
            if (contentToCheck.contains(subjectId)) {
                scenarioDataContainer.putValue("areSubjectsIdsContainedInFile", "true");
            }
        }
    }

    @When("I change all CustomerSourceUniqueId and CustomerSourceRefId columns values in remembered CUSTOMERS file")
    public void iChangeAllCustSourceUniqueIdAndCustSourceRefIdColumnValuesUsingStoredEndofdayInRememberedCustFile() {
        String rememberedName = utils.getVariable("newTestFileName");
        if (scenarioDataContainer.getValue("areSubjectsIdsContainedInFile").equals("true")) {

            testDataHandler.copyTestFileReplacingSubstringInValueOfSpecifiedColumn(EntityType.CUSTOMER, rememberedName,
                    rememberedName, "CustomerSourceUniqueId", 3, 4, "J");
            testDataHandler.copyTestFileReplacingSubstringInValueOfSpecifiedColumn(EntityType.CUSTOMER, rememberedName,
                    rememberedName, "CustomerSourceRefId", 3, 4, "J");
        }
    }

    @When("I save SubjectIds from put remembered CUSTOMERS file "
            + "in file to remember them until next QA environment build")
    public void iSaveSubjectsIdsFromPutRememberedCustomersFileInFileToRememberThemUntilNextQaEnvironmentBuild() {
        String rememberedFileName = utils.getVariable("newTestFileName");
        if (scenarioDataContainer.getValue("customersFilePutWithSuccess").equals("true")) {
            List<String> subjectsIdsList = testDataHandler.getListOfCustomersIdsFromCustomerFile(rememberedFileName);
            StringBuilder content = new StringBuilder();
            for (String subjectId : subjectsIdsList) {
                if (content.toString().equals("")) {
                    content.append(subjectId);
                } else {
                    content.append("\n").append(subjectId);
                }
            }
            testDataHandler.mergeExistingFileWithNewContent(Config.getCustomerTestFilesPath(),
                    "subjectsIdsAlreadyEnteredByBatch.txt", content.toString());
        }
    }

    @When("I clear file that stores CustomersIDs already entered by batch, "
            + "if last QA build was after last Customers load by batch")
    public void iClearFileThatStoresCustomersIdsAlreadyEnteredByBatchIfLastQaBuildWasAfterLastCustomersLoadByBatch() {
        if (testDataHandler.isLastQaBuildDateAfterLastPutCustomersByBatch()) {
            testDataHandler.createNewFile(Config.getCustomerTestFilesPath(),
                    "subjectsIdsAlreadyEnteredByBatch.txt", "");
        }

    }

    @When("I put remembered test file with {} Entity Type into waiting folder if it does not exist in Done folder")
    public void iPutRememberedTestFileWithEntityTypeIntoWaitingFolderIfDoesNotExistInDoneFolder(EntityType entityType) {
        if (!remoteServerConnection.waitForFileInRemoteDirectory(Config.getAcquisitionDoneFolderOnBatchServerPath(),
                utils.getVariable("newTestFileName"), 1)) {

            String testFileLocalPath = testDataHandler.getEntityTypeTestFile(entityType,
                    utils.getVariable("newTestFileName")).getPath();
            remoteServerConnection.putFileInRemoteDirectory(testFileLocalPath,
                    Config.getAcquisitionWaitingFolderOnBatchServerPath());
            String today = utils.getCurrentDateFormatted("YYYY-MM-dd hh:mm");
            testDataHandler.createNewFile(Config.getCustomerTestFilesPath(),
                    "lastCustomersPutDate.txt", today);
            scenarioDataContainer.putValue("customersFilePutWithSuccess", "true");
        } else {
            scenarioDataContainer.putValue("customersFilePutWithSuccess", "false");
        }
    }

    @When("I wait {int} seconds for a test file {string} in Acquisition Done folder")
    public void iWaitSecondsForATestFileInAcquisitionDoneFolder(int seconds, String fileName) {
        remoteServerConnection.waitForFileInRemoteDirectory(Config.getAcquisitionDoneFolderOnBatchServerPath(),
                fileName, seconds);
    }

    @When("I add {string} suffix to file with remembered name in Done folder if exists")
    public void iAddSuffixToFileWithRememberedNameInDoneFolderIfExists(String suffix) {
        String doneFolderPath = Config.getAcquisitionDoneFolderOnBatchServerPath();

        if (remoteServerConnection.waitForFileInRemoteDirectory(doneFolderPath,
                utils.getVariable("newTestFileName"), 1)) {
            remoteServerConnection.renameFileInRemoteDirectory(doneFolderPath, utils.getVariable("newTestFileName"),
                    utils.getVariable("newTestFileName") + utils.getTextWithUniqueTimestamp(suffix));
        }
    }

    @When("I wait {int} seconds for new created test file in Acquisition Done folder")
    public void iWaitSecondsForNewCreatedTestFileInAcquisitionDoneFolder(int seconds) {
        remoteServerConnection.waitForFileInRemoteDirectory(Config.getAcquisitionDoneFolderOnBatchServerPath(),
                utils.getVariable("newTestFileName"), seconds);
    }

    @When("I remove test file {string} from Acquisition Done folder if exists")
    public void iRemoveTestFileFromAcquisitionDoneFolderIfExists(String fileName) {
        if (remoteServerConnection.waitForFileInRemoteDirectory(Config.getAcquisitionDoneFolderOnBatchServerPath(),
                fileName, 1)) {
            remoteServerConnection.removeFileFromRemoteDirectory(Config.getAcquisitionDoneFolderOnBatchServerPath(),
                    fileName);
        }
    }

    @When("I remove new created test file from Acquisition Done folder if exists")
    public void iRemoveNewCreatedTestFileFromAcquisitionDoneFolderIfExists() {
        String fileName = utils.getVariable("newTestFileName");
        if (remoteServerConnection.waitForFileInRemoteDirectory(Config.getAcquisitionDoneFolderOnBatchServerPath(),
                fileName, 1)) {
            remoteServerConnection.removeFileFromRemoteDirectory(Config.getAcquisitionDoneFolderOnBatchServerPath(),
                    fileName);
        }
    }

    @When("I get & store {string} column value from a test file {string} from {string} with EntityType {}")
    public void iGetAndStoreColumnValueFromATestFileWithEntityType(String columnName, String fileName, String rowId,
                                                                   EntityType entityType) {
        utils.putVariable(columnName, testDataHandler.getColumnValueFromSpecifiedRowOfTestFile(entityType, fileName,
                columnName, rowId));
    }

    @When("I get & store {string} column value from row {string} from new created test file with EntityType {}")
    public void iGetAndStoreColumnValueFromNewCreatedTestFileWithEntityType(String columnName, String rowId,
                                                                            EntityType entityType) {
        utils.putVariable(columnName, testDataHandler.getColumnValueFromSpecifiedRowOfTestFile(entityType,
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
        netRevealDatabase.loadQueryResultSet("select CURRENTDAY from calendar_state");
        String currentDay = netRevealDatabase.getSingleColumnValuesFromResultSet("CURRENTDAY").get(0);
        System.out.println("CURRENTDAY: " + currentDay);
        utils.putVariable("CURRENTDAY", currentDay);
    }

    @When("I put new date in endofday file on BATCH server")
    public void iPutNewDateInEndofdayFileOnBatchServer() {
        String filePath = Config.getTestDataAcquisitionFolderPath();
        testDataHandler.createNewFile(filePath, "endofday.txt", utils.getVariable("CURRENTDAY"));
        remoteServerConnection.putFileInRemoteDirectory(filePath + '/' + "endofday.txt",
                Config.getAcquisitionFolderOnBatchServerPath());
    }

    @When("I read and store date from endofday file from BATCH server for orgUnit code: {string}")
    public void iReadDateFromEndofdayFileOnBatchServer(String orgUnitCode) {
        String endOfday = remoteServerConnection.readFileFromRemoteDirectory("endofday" + orgUnitCode + ".txt",
                Config.getAcquisitionFolderOnBatchServerPath());
        utils.putVariable("endofday", endOfday);
    }

    @Then("I remove new created EntityType {} test file")
    public void iRemoveNewCreatedEntityTypeTestFile(EntityType entityType) {
        testDataHandler.removeEntityTypeFileFromLocalDirectory(entityType, utils.getVariable("newTestFileName"));
    }

    @When("I get and store expected RT messages results from file {string}")
    public void iGetAndStoreExpectedRtMessagesResultsFromFile(String messagesFileName) {
        TestDataHandler testDataHandler = new TestDataHandler();
        testDataHandler.getAndStoreExpectedRtMessagesResultsFromFile(messagesFileName);
    }

    @Then("I assert that selected data for generated RT alert in DB is the same as that in XML RT message sent")
    public void iAssertThatSelectedDataForGeneratedRtAlertInDbIsTheSameAsThatInXmlRtMessageSent() throws Exception {
        testDataHandler = new TestDataHandler();
        assertThat(testDataHandler.areGeneratedAlertsFromRtMessagesSavedInDbAsExpected()).isTrue();
    }

    @Then("I assert that selected data for generated Batch alert"
            + " in the DB is the same as that in the XML CUSTOMER file {string}")
    public void iAssertThatSelectedDataForGeneratedBatchAlertInDbIsTheSameAsThatInXmlCustomerFile(
            String customerFileName) {
        testDataHandler = new TestDataHandler();
        assertThat(testDataHandler.areGeneratedAlertsInBatchProcessSavedInDbAsExpected(customerFileName,
                "2023-04-05")).isTrue();
    }
}