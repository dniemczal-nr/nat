package com.netreveal.glue;

import com.jcraft.jsch.JSchException;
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
import java.util.Arrays;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

import static com.google.common.truth.Truth.assertThat;
import static com.google.common.truth.Truth.assertWithMessage;

public class TestFilesStepDefs {

    private AllAlertsPage allAlertsPage;
    private AlertDetailsManualPage alertDetailsManualPage;
    private NetRevealDatabase netRevealDatabase = NetRevealDatabase.initDatabase();
    private Utils utils = new Utils();
    private Waits waits = new Waits();
    private RemoteServerOperations remoteServerOperations = new RemoteServerOperations();
    private TestDataHandler testDataHandler = TestDataHandler.getInstance();
    private ScenarioDataContainer scenarioDataContainer = ScenarioDataContainer.getInstance();
    private DatabaseDataHandler databaseDataHandler;


    @Given("I set connection with {int} BATCH server")
    public void iSetConnectionWithBatchServer(int batchServerNo) {
        remoteServerOperations.setConnection(Config.getBatchServerUserName(batchServerNo),
                Config.getBatchServerHost(batchServerNo), Integer.parseInt(Config.getBatchServerPort(batchServerNo)),
                Config.getBatchServerPrivateKeyLocalPath(batchServerNo));
    }

    public String getFilePathByFormat(String filePath) {
        File file = new File(filePath);
        return file.getAbsolutePath();
    }

    @Given("I set connection with App server")
    public void iSetConnectionWithAppServer() {
        remoteServerOperations.setConnection(Config.getAppServerUserName(),
                Config.getAppServerHost(), Integer.parseInt(Config.getAppServerPort()),
                Config.getBatchServerPrivateKeyLocalPath(1));
    }

    @Given("I set SFTP Channel connection with BATCH server")
    public void iSetSftpChannelConnectionWithBatchServer() {
        remoteServerOperations.setSftpChannelConnection();
    }

    @Given("I set SFTP Channel connection with App server")
    public void iSetSftpChannelConnectionWithAppServer() {
        remoteServerOperations.setSftpChannelConnection();
    }

    @Given("I execute {} SQL script via bash")
    public void iExecuteSqlScriptViaBash(int part) throws JSchException {
        remoteServerOperations.executeBashScript(Config.getDBUserName(), part);
    }

    @Then("I check WLM Shared mount on \\\"([^\\\"]*)\\\" host$")
    public void iCheckWlmSharedMountOnHost(String host) throws JSchException {
        remoteServerOperations.checkWlmShared(host);
    }

    @Then("I check if configuration is deployed$")
    public void iCheckifConfigIsDeployed() throws JSchException {
        remoteServerOperations.checkifConfigIsDeployed();
    }

    @Then("I check if kafka processes are present on Batch$")
    public void iCheckIfKafkaProcessesArePresentNnBatch() throws JSchException {
        remoteServerOperations.checkifKafkaWorks();
    }

    @Then("I check if IGS processes are present on Batch$")
    public void iCheckIfIgsProcessesArePresentNnBatch() throws JSchException {
        remoteServerOperations.checkifIgsWorks();
    }

    @Then("I check if pulsar processes are present on Batch$")
    public void iCheckIfPulsarProcessesArePresentNnBatch() throws JSchException {
        remoteServerOperations.checkifNPulsarWorks();
    }

    @Then("I check if norkom processes are present on Batch$")
    public void iCheckIfNorkomProcessesArePresentNnBatch() throws JSchException {
        remoteServerOperations.checkifNorkomWorks();
    }

    @Then("I check if .ear files are deployed on \\\"([^\\\"]*)\\\" host$")
    public void iCheckIfRarFilesAreDeployedOn(String host) throws JSchException {
        remoteServerOperations.checkWlmShared(host);
    }

    @Given("I check if WLM import was successfully ended")
    public void  iIfWlmImportWasSuccessful() throws JSchException, InterruptedException {
        assertThat(remoteServerOperations.checkWlmImportSuccess()).isTrue();
    }

    @Then("I disconnect from BATCH server")
    public void iDisconnectFromBatchServer() {
        remoteServerOperations.disconnectSession();
    }

    @Then("I disconnect SFTP Channel from BATCH server")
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
        String rememberedName = scenarioDataContainer.getValue(entityType.getGenericFileDescription());
        String testFileLocalPath = testDataHandler.getEntityTypeTestFile(entityType,
                rememberedName).getPath();
        remoteServerOperations.putFileInRemoteDirectory(testFileLocalPath,
                Config.getAcquisitionWaitingFolderOnBatchServerPath());
    }

    @When("I copy CUSTOMER file {string} and name it using orgUnit {string} and stored endofday date and remember it")
    public void iCopyFileAndNameItUsingOrgunitAndStoredEndofdayDateAndRememberIt(String fileName, String orgUnitCode) {
        String newFileName = fileName.replace("ORGCODE", orgUnitCode).replace("YYYYMMDD",
                scenarioDataContainer.getValue("endofday"));
        testDataHandler.copyFile(EntityType.CUSTOMER, fileName, newFileName);
        scenarioDataContainer.putValue(EntityType.CUSTOMER.getGenericFileDescription(), newFileName);
    }

    @When("I copy file {string} with EntityType {}, name it using stored endofday date and remember it")
    public void iCopyEntityTypeFileNameItUsingStoredEndofdayDateAndRememberIt(String fileName, EntityType entityType) {
        String newFileName = fileName.replace("YYYYMMDD", scenarioDataContainer.getValue("endofday"));
        testDataHandler.copyFile(entityType, fileName, newFileName);
        scenarioDataContainer.putValue(entityType.getGenericFileDescription(), newFileName);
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

    @When("I change SubjectIds values in remembered CUSTOMERS file if were already entered by Batch Process")
    public void iChangeSubjectIdsValuesInRememberedCustomersFileIfWereAlreadyEnteredByBatchProcess()
            throws Exception {
        String rememberedName = scenarioDataContainer.getValue(EntityType.CUSTOMER.getGenericFileDescription());
        testDataHandler.changeSubjectsIdsInCustomerFileIfWereAlreadyUsed(rememberedName,
                "subjectsIdsAlreadyEnteredByBatch.txt");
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
        String rememberedName = scenarioDataContainer.getValue(entityType.getGenericFileDescription());
        if (!remoteServerOperations.waitForFileInRemoteDirectory(Config.getAcquisitionDoneFolderOnBatchServerPath(),
                rememberedName, 1)) {

            String testFileLocalPath = testDataHandler.getEntityTypeTestFile(entityType,
                    rememberedName).getPath();
            remoteServerOperations.putFileInRemoteDirectory(testFileLocalPath,
                    Config.getAcquisitionWaitingFolderOnBatchServerPath());
            String today = utils.getCurrentDateFormatted("YYYY-MM-dd hh:mm");
            testDataHandler.createNewFile(Config.getCustomerTestFilesPath(),
                    "lastCustomersPutDate.txt", today);
            scenarioDataContainer.putValue("customersFilePutWithSuccess", "true");
        } else {
            scenarioDataContainer.putValue("customersFilePutWithSuccess", "false");
        }
    }

    @When("I put file {string} from {string} local test files into {string} remote server folder")
    public void iPutFileFromLocalTestFilesIntoRemoteServerFolder(String fileName, String localSource,
                                                                 String remoteDestination) throws SftpException {
        String sourceFullPath = testDataHandler.getSpecifiedTestFilesLocalPath(localSource) + File.separator + fileName;
        String destinationPath = remoteServerOperations.getSpecifiedRemoteServerPath(remoteDestination);
        remoteServerOperations.putFileInRemoteDirectory(sourceFullPath, destinationPath);
    }

    @When("I wait {int} seconds for a test file {string} in Acquisition Done folder")
    public void iWaitSecondsForATestFileInAcquisitionDoneFolder(int seconds, String fileName) {
        remoteServerOperations.waitForFileInRemoteDirectory(Config.getAcquisitionDoneFolderOnBatchServerPath(),
                fileName, seconds);
    }

    @When("I add {string} suffix to EntityType {} file with remembered name in Done folder if exists")
    public void iAddSuffixToEntityTypeFileWithRememberedNameInDoneFolderIfExists(String suffix, EntityType entityType) {
        String doneFolderPath = Config.getAcquisitionDoneFolderOnBatchServerPath();
        String rememberedName = scenarioDataContainer.getValue(entityType.getGenericFileDescription());
        if (remoteServerOperations.waitForFileInRemoteDirectory(doneFolderPath,
                rememberedName, 1)) {
            remoteServerOperations.renameFileInRemoteDirectory(doneFolderPath, rememberedName,
                    rememberedName + utils.getTextWithUniqueTimestamp(suffix));
        }
    }

    @When("I wait {int} seconds for new created EntityType {} test file in Acquisition Done folder")
    public void iWaitSecondsForNewCreatedEntityTypeTestFileInAcquisitionDoneFolder(int seconds, EntityType entityType) {
        String rememberedName = scenarioDataContainer.getValue(entityType.getGenericFileDescription());
        remoteServerOperations.waitForFileInRemoteDirectory(Config.getAcquisitionDoneFolderOnBatchServerPath(),
                rememberedName, seconds);
    }

    @When("I remove test file {string} from Acquisition Done folder if exists")
    public void iRemoveTestFileFromAcquisitionDoneFolderIfExists(String fileName) {
        if (remoteServerOperations.waitForFileInRemoteDirectory(Config.getAcquisitionDoneFolderOnBatchServerPath(),
                fileName, 1)) {
            remoteServerOperations.removeFileFromRemoteDirectory(Config.getAcquisitionDoneFolderOnBatchServerPath(),
                    fileName);
        }
    }

    @When("I remove EntityType {} file with the same name as the newly created one from Acquisition Done folder if exists")
    public void iRemoveEntityTypeFileWithTheSameNameAsTheNewlyCreatedOneFromAcquisitionDoneFolderIfExists(
            EntityType entityType) {
        String rememberedName = scenarioDataContainer.getValue(entityType.getGenericFileDescription());
        if (remoteServerOperations.waitForFileInRemoteDirectory(Config.getAcquisitionDoneFolderOnBatchServerPath(),
                rememberedName, 1)) {
            remoteServerOperations.removeFileFromRemoteDirectory(Config.getAcquisitionDoneFolderOnBatchServerPath(),
                    rememberedName);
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
        String rememberedName = scenarioDataContainer.getValue(entityType.getGenericFileDescription());
        utils.putVariable(columnName, testDataHandler.getColumnValueFromRowOfTestFile(entityType,
                rememberedName, columnName, rowId));
    }

    @When("I create EntityType {} random test file with date on CURRENTDAY and store its name")
    public void iCreateEntityTypeRandomTestFileWithDateOnCurrentDayAndStoreItsName(EntityType entityType) {
        String outputFileName = testDataHandler.getNewTestFileName(entityType, utils.getVariable("CURRENTDAY"));
        scenarioDataContainer.putValue(entityType.getGenericFileDescription(), outputFileName);
        testDataHandler.copyTestFileChangingColumnValueInSpecifiedRow(entityType,
                entityType.getDefaultTestFileName(),
                outputFileName, entityType.getDefaultTestFileIdName(),
                entityType.getRandomEntityTypeId(), "");
        testDataHandler.copyTestFileChangingColumnValueInSpecifiedRow(entityType, outputFileName,
                outputFileName, entityType.getDefaultTestFileIdName(),
                entityType.getRandomEntityTypeId(), "");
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

    @When("I put remembered CURRENTDAY in endofday file on BATCH server")
    public void iPutRememberedCurrentdayInEndofdayFileOnBatchServer() throws SftpException {
        String filePath = Config.getTestDataAcquisitionFolderPath();
        testDataHandler.createNewFile(filePath, "endofday.txt",
                scenarioDataContainer.getValue("CURRENTDAY"));
        remoteServerOperations.putFileInRemoteDirectory(filePath + '/' + "endofday.txt",
                Config.getAcquisitionFolderOnBatchServerPath());
    }

    @When("I set date {string} in endofday file on BATCH server")
    public void iSetNewDateInEndofdayFileOnBatchServer(String newDate) throws SftpException {
        String filePath = Config.getTestDataAcquisitionFolderPath();
        testDataHandler.createNewFile(filePath, "endofday.txt", newDate);
        remoteServerOperations.putFileInRemoteDirectory(filePath + '/' + "endofday.txt",
                Config.getAcquisitionFolderOnBatchServerPath());
    }

    @When("I set date to 'remembered date + {int} days' in endofday file on BATCH server and remember new ENDOFDAY")
    public void iSetRememberedDateInEndofdayFileOnBatchServerAsRe(int days) throws SftpException, ParseException {
        String filePath = Config.getTestDataAcquisitionFolderPath();
        String rememberedDate = scenarioDataContainer.getValue("rememberedDate");
        String increasedDate = utils.getDateWithDaysChanged(rememberedDate, "yyyy-MM-dd", days);
        increasedDate = increasedDate.replace("-", "");
        testDataHandler.createNewFile(filePath, "endofday.txt", increasedDate);
        remoteServerOperations.putFileInRemoteDirectory(filePath + '/' + "endofday.txt",
                Config.getAcquisitionFolderOnBatchServerPath());
        scenarioDataContainer.putValue("endofday", increasedDate);
    }

    @When("I set remembered date to {string}")
    public void iSetRememberedDateTo(String rememberedDateName) {
        scenarioDataContainer.putValue("rememberedDate", scenarioDataContainer.getValue(rememberedDateName));
    }

    @When("I read and store date from endofday file from BATCH server for orgUnit code: {string}")
    public void iReadAndStoreDateFromEndofdayFileFromBatchServerForOrgUnitCode(String orgUnitCode) {
        String endOfday = remoteServerOperations.readFileFromRemoteDirectory("endofday" + orgUnitCode + ".txt",
                Config.getAcquisitionFolderOnBatchServerPath());
        scenarioDataContainer.putValue("endofday", endOfday);
    }

    @When("I read and store date from endofday file from BATCH server")
    public void iReadDateFromEndofdayFileOnBatchServer() {
        String endOfday = remoteServerOperations.readFileFromRemoteDirectory("endofday" + ".txt",
                Config.getAcquisitionFolderOnBatchServerPath());
        scenarioDataContainer.putValue("endofday", endOfday);
    }

    @When("I upload WLM config zip file to App server")
    public void iUploadWlmConfigZipFileToAppServer() throws SftpException {
        String fileName = "filtering-config.zip";
        String filepath = getFilePathByFormat("./testFiles/preConfig" + File.separator + fileName);
        remoteServerOperations.putFileInRemoteDirectory(filepath,
                Config.getWlmConfigFolderOnAppServerPath());
        String fileNameLst = "WlmImport.lst";
        String filepathLst = getFilePathByFormat("./testFiles/preConfig" + File.separator + fileNameLst);
        remoteServerOperations.putFileInRemoteDirectory(filepathLst,
                Config.getWlmConfigFolderOnAppServerPath());
        String fileNameFlag = "WlmImport.lst.flag";
        String filepathFlag = getFilePathByFormat("./testFiles/preConfig" + File.separator + fileNameFlag);
        remoteServerOperations.putFileInRemoteDirectory(filepathFlag,
                Config.getWlmConfigFolderOnAppServerPath());
    }

    @When("I upload SQL config files to App server")
    public void iUploadSQLConfigFileToAppServer() throws SftpException {
        List<String> fileNames = Arrays.asList(
                "IDC_35526_INSERT_INTO_LOOKUP_BLOCK_v1.sql",
                "IDC_35526_INSERT_RB_EMAIL_TEMPLATES_v1.sql",
                "IDC_34563_update92_match_type_v1.sql",
                "IDC_34563_cleanup92_v3.sql",
                "IDC_34563_deactivate_CATP_IBLs92_v2.sql",
                "Execute_Beast_SQL.sh",
                "01_CREATE_RBI_H_TABLES_WLM.sql",
                "RBIV9UPGDR-712_Insert_Data_source_Field.sql",
                "IDC_39872_preimport_cleanup92_v1.sql",
                "IDC_39872_postimport_cleanup92_v1.sql"
        );

        String localDirectory = "./testFiles/preConfig";
        String remoteDirectory = "/home/ec2-user";

        for (String fileName : fileNames) {
            String filepath = getFilePathByFormat(localDirectory + File.separator + fileName);
            remoteServerOperations.putFileInRemoteDirectory(filepath, remoteDirectory);
        }
    }

    @When("I get and store RT messages data from file {string}")
    public void iGetAndStoreRtMessagesDataFromFile(String messagesFileName) {
        TestDataHandler testDataHandler = TestDataHandler.getInstance();
        testDataHandler.getAndStoreRtMessagesDataFromFile(messagesFileName);
    }

    @When("I get and store Batchwatch CUSTOMERS data from file {string}")
    public void iGetAndStoreBatchwatchCustomersDataFromFile(String fileName) {
        TestDataHandler testDataHandler = TestDataHandler.getInstance();
        Map<String, Map<String, String>> fileData = testDataHandler.readTestFileWithFirstRowAsHeader(
                Config.getCustomerTestFilesPath(), fileName, ",", "subject_id");
        scenarioDataContainer.putMap("batchwatchFileData", fileData);
    }

    @When("I get and store as list rows of {string} file from local {string} test files directory")
    public void iGetAndStoreAsListRowsOfFileFromLocalTestFilesDirectory(String fileName, String sourceLocalFolder) {
        String sourceFileLocalPath = testDataHandler.getSpecifiedTestFilesLocalPath(sourceLocalFolder) + File.separator
                + fileName;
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

    @Then("I remove new created EntityType {} test file")
    public void iRemoveNewCreatedEntityTypeTestFile(EntityType entityType) {
        String rememberedName = scenarioDataContainer.getValue(entityType.getGenericFileDescription());
        testDataHandler.removeEntityTypeFileFromLocalDirectory(entityType, rememberedName);
    }

    @Then("I assert that selected data for generated RT alert in DB is the same as that in XML RT message sent from "
            + "file {string}")
    public void iAssertThatSelectedDataForGeneratedRtAlertInDbIsTheSameAsThatInXmlRtMessageSentFromF(String fileName)
            throws Exception {
        LinkedHashMap<String, String> result = testDataHandler.verifyDbDataOfAllGeneratedRealTimeAlerts(fileName);
        assertWithMessage(result.get("finalMessage")).that(Boolean.parseBoolean(result.get("verificationResult")))
                .isTrue();
    }

    @Then("I assert that selected data for generated Batch alert"
            + " in the DB is the same as that in the CUSTOMER file {string}")
    public void iAssertThatSelectedDataForGeneratedBatchAlertInDbIsTheSameAsThatInCustomerFile(
            String customerFileName) {
        assertThat(testDataHandler.areGeneratedAlertsInBatchProcessSavedInDbAsExpected(customerFileName,
                "2023-04-05")).isTrue();
    }
}