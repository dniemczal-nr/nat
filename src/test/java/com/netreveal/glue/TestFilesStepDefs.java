package com.netreveal.glue;

import com.netreveal.pages.AlertDetailsManualPage;
import com.netreveal.pages.menuItems.groupWork.AllAlertsPage;
import com.netreveal.pages.other.CaseDetailsPage;
import com.netreveal.support.*;
import com.netreveal.support.batchgen.AccountsBatchGenerator;
import com.netreveal.support.batchgen.CustomerBatchGenerator;
import com.netreveal.support.DatabaseDataHandler;
import com.util.Config;
import io.cucumber.java.en.And;
import io.cucumber.java.en.Given;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;
import io.cucumber.datatable.DataTable;
import org.apache.logging.log4j.LogManager;

import java.io.File;
import java.util.Arrays;
import java.util.ArrayList;
import java.util.List;
import org.testng.Assert;

import static com.google.common.truth.Truth.assertThat;

public class TestFilesStepDefs {

    private final NetRevealDatabase netRevealDatabase = NetRevealDatabase.initNetRevealDatabase();
    private final Utils utils = new Utils();
    private final Waits waits = new Waits();
    private String latestExportTimestamp;
    private final RemoteServerConnection remoteServerConnection = new RemoteServerConnection();
    private AllAlertsPage allAlertsPage;
    private TestDataHandler testDataHandler = new TestDataHandler();


    @Given("I set connection with BATCH server")
    public void iSetConnectionWithBatchServer() {
        remoteServerConnection.setConnection(Config.getBatchServerUserName(), Config.getBatchServerHost(),
                Integer.parseInt(Config.getBatchServerPort()), Config.getBatchServerPrivateKeyLocalPath());
    }

    @Given("I set connection with SMBD server")
    public void iSetConnectionWithSmbdServer() {
        remoteServerConnection.setConnection(Config.getSmbdServerUserName(), Config.getSmbdServerHost(),
                Integer.parseInt(Config.getSmbdServerPort()), Config.getSmbdServerPrivateKeyLocalPath());
    }

    @Given("I set SFTP Channel connection with BATCH server")
    public void iSetSftpChannelConnectionWithBatchServer() {
        remoteServerConnection.setSftpChannelConnection();
    }

    @Given("I set SFTP Channel connection with SMBD server")
    public void iSetSFTPChannelConnectionWithSMBDServer() {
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
        String testFileLocalPath = testDataHandler.getEntityTypeTestFile(entityType, utils.getVariable(
                "newTestFileName")).getPath();
        remoteServerConnection.putFileInRemoteDirectory(testFileLocalPath,
                Config.getAcquisitionWaitingFolderOnBatchServerPath());
    }

    @When("I copy file {string} and name it using orgUnit {string} and stored endofday date and remember it")
    public void iCopyFileAndNameItUsingOrgunitAndStoredEndofdayDateAndRememberIt(String fileName, String orgUnitCode) {
        String newFileName = fileName.replace("ORGCODE", orgUnitCode).replace("YYYYMMDD", utils.getVariable("endofday"
        ));
        testDataHandler.copyFile(EntityType.CUSTOMER, fileName, newFileName);
        utils.putVariable("newTestFileName", newFileName);
    }

    @When("I copy file {string} and name it using stored endofday date and remember it")
    public void iCopyFileAndNameItUsingStoredEndofdayDateAndRememberIt(String fileName) {
        String newFileName = fileName.replace("YYYYMMDD", utils.getVariable("endofday"));
        testDataHandler.copyFile(EntityType.CUSTOMER, fileName, newFileName);
        utils.putVariable("newTestFileName", newFileName);
    }

    @SuppressWarnings("ResultOfMethodCallIgnored")
    @When("^I insert file \"([^\"]*)\" from \"([^\"]*)\" with correct end of day into \"([^\"]*)\" orgunit directory")
    public void iInsertFileFromWithCorrectEndofdayIntoOrgunitDirectory(String filename, String filepath,
                                                                       String orgunit) {
        String outputPath = filepath + filename.replace("YYYYMMDD", utils.getVariable("endofday"));
        testDataHandler.copyExplicitFile(filepath + filename, outputPath);
        remoteServerConnection.putFileInRemoteDirectory(outputPath,
                Config.getAcquisitionWaitingFolderOnBatchServerPath().replace("80026", orgunit));
        File fileToRemove = new File(outputPath);
        fileToRemove.delete();
    }

    @When("^I insert file \"([^\"]*)\" from \"([^\"]*)\" with correct end of day into default orgunit directory$")
    public void iInsertFileFromWithCorrectEndofdayIntoDefaultOrgunitDirectory(String filename, String filepath) {
        String outputPath = filepath + filename.replace("YYYYMMDD", utils.getVariable("endofday"));
        testDataHandler.copyExplicitFile(filepath + filename, outputPath);
        remoteServerConnection.putFileInRemoteDirectory(outputPath,
                Config.getAcquisitionWaitingFolderOnBatchServerPath());
        File fileToRemove = new File(outputPath);
        boolean ignored = fileToRemove.delete();
    }

    @When("^I insert file \"([^\"]*)\" as \"([^\"]*)\" with correct end of day into default orgunit directory$")
    public void iInsertFileAsWithCorrectEndofdayIntoDefaultOrgunitDirectory(String sourcePath, String targetFileName) {
        String resolvedSourcePath = sourcePath.replace("YYYYMMDD", utils.getVariable("endofday"));
        String resolvedTargetFileName = targetFileName.replace("YYYYMMDD", utils.getVariable("endofday"));

        int sourceLastSlash = resolvedSourcePath.lastIndexOf('/');
        String sourceDirectory = sourceLastSlash >= 0 ? resolvedSourcePath.substring(0, sourceLastSlash + 1) : "";
        String tempRenamedPath = sourceDirectory + resolvedTargetFileName;

        testDataHandler.copyExplicitFile(resolvedSourcePath, tempRenamedPath);
        remoteServerConnection.putFileInRemoteDirectory(tempRenamedPath,
                Config.getAcquisitionWaitingFolderOnBatchServerPath());

        File fileToRemove = new File(tempRenamedPath);
        boolean ignored = fileToRemove.delete();
    }

    @When("^I batch ingest file \"([^\"]*)\"$")
    public void iBatchIngestFile(String sourcePath) {
        utils.batchIngest(sourcePath);
    }

    @When("^I batch ingest file \"([^\"]*)\" as \"([^\"]*)\"$")
    public void iBatchIngestFileAs(String sourcePath, String targetFileName) {
        utils.batchIngest(sourcePath, targetFileName);
    }

    @When("^I insert files with correct end of day into default orgunit directory$")
    public void iInsertFilesWithCorrectEndOfDayIntoDefaultOrgunitDirectory(List<String> pathnames) {
        for (String path : pathnames) {
            String tempPath = path.replace("YYYYMMDD", utils.getVariable("endofday"));
            testDataHandler.copyExplicitFile(path, tempPath);
            remoteServerConnection.putFileInRemoteDirectory(tempPath,
                    Config.getAcquisitionWaitingFolderOnBatchServerPath());
            var ignored = new File(path.replace("YYYYMMDD", utils.getVariable("endofday"))).delete();
        }
    }

    @When("^I insert file \"([^\"]*)\" from \"([^\"]*)\" with correct end of day into \"([^\"]*)\" SMBD directory")
    public void iInsertFileFromWithCorrectEndofdayIntoSmbdDirectory(String filename, String filepath, String orgunit) {
        String outputPath = filepath + filename;
        testDataHandler.copyExplicitFile(filepath + filename, outputPath);
        remoteServerConnection.putFileInRemoteDirectory(outputPath, Config.getSmbdTransactionDirectory().replace(
                "80026", orgunit));
    }

    @When("I put remembered test file with {} Entity Type into waiting folder if it does not exist in Done folder")
    public void iPutRememberedTestFileWithEntityTypeIntoWaitingFolderIfDoesNotExistInDoneFolder(EntityType entityType) {
        if (!remoteServerConnection.doesTxtFileWithIdenticalContentExistInRemoteDirectory(Config.getCustomerTestFilesPath() + "/" + utils.getVariable("newTestFileName"), Config.getAcquisitionDoneFolderOnBatchServerPath())) {
            String testFileLocalPath = testDataHandler.getEntityTypeTestFile(entityType, utils.getVariable(
                    "newTestFileName")).getPath();
            remoteServerConnection.putFileInRemoteDirectory(testFileLocalPath,
                    Config.getAcquisitionWaitingFolderOnBatchServerPath());
        }
    }

    @When("I put remembered test file with {} Entity Type into waiting folder")
    public void iPutRememberedTestFileWithEntityTypeIntoWaitingFolder(EntityType entityType) {
        String testFileLocalPath = testDataHandler.getEntityTypeTestFile(entityType, utils.getVariable(
                "newTestFileName")).getPath();
        remoteServerConnection.putFileInRemoteDirectory(testFileLocalPath,
                Config.getAcquisitionWaitingFolderOnBatchServerPath());
    }

    @Then("I assert that remembered test file with CUSTOMER Entity Type is in done folder")
    public void iAssertThatRememberedTestFileWithCustomerEntityTypeIsInDoneFolder() throws Exception {
        boolean isInDone = false;
        for (int i = 0; i < 3; i++) {
            if (remoteServerConnection.doesTxtFileWithIdenticalNameExistInRemoteDirectory(Config.getCustomerTestFilesPath() + "/" + utils.getVariable("newTestFileName"), Config.getAcquisitionDoneFolderOnBatchServerPath())) {
                isInDone = true;
                break;
            }
            waits.waitForSeconds("30");
        }

        if (!isInDone) {
            throw new Exception("The file is not in done after three trials separated by 30s delay");
        }
    }


    @Then("I assert that remembered test file with CUSTOMER Entity Type is not in bad folder")
    public void iAssertThatRememberedTestFileWithCustomerEntityTypeIsNotInBadFolder() throws Exception {
        boolean isInBad =
                remoteServerConnection.doesTxtFileWithIdenticalNameExistInRemoteDirectory(Config.getCustomerTestFilesPath() + "/" + utils.getVariable("newTestFileName"), Config.getAcquisitionBadFolderOnBatchServerPath());

        if (isInBad) {
            throw new Exception("The file is in bad after acquisition");
        }
    }

    @When("I wait {int} seconds for a test file {string} in Acquisition Done folder")
    public void iWaitSecondsForATestFileInAcquisitionDoneFolder(int seconds, String fileName) {
        remoteServerConnection.waitForFileInRemoteDirectory(Config.getAcquisitionDoneFolderOnBatchServerPath(),
                fileName, seconds);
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

    @When("I remove file with the same name as the newly created one from Acquisition Done folder if exists")
    public void iRemoveFileWithTheSameNameAsTheNewlyCreatedOneFromAcquisitionDoneFolderIfExists() {
        String fileName = utils.getVariable("newTestFileName");
        if (remoteServerConnection.waitForFileInRemoteDirectory(Config.getAcquisitionDoneFolderOnBatchServerPath(),
                fileName, 1)) {
            remoteServerConnection.removeFileFromRemoteDirectory(Config.getAcquisitionDoneFolderOnBatchServerPath(),
                    fileName);
        }
    }

    @When("I get & store {string} column value from a test file {string} from row {int} with EntityType {}")
    public void iGetAndStoreColumnValueFromATestFileFromRowWithEntityType(String columnName) {
        utils.putVariable(columnName, testDataHandler.getColumnValueFromTestFileRow(utils.getVariable(
                "newTestFileName")));
    }

    @When("I get & store {string} column value from row {int} from new created test file with EntityType {}")
    public void iGetAndStoreColumnValueFromNewCreatedTestFileWithEntityType(String columnName) {
        utils.putVariable(columnName, testDataHandler.getColumnValueFromTestFileRow(utils.getVariable(
                "newTestFileName")));
    }

    @When("I create EntityType {} random test file with date on CURRENTDAY and store its name")
    public void iCreateEntityTypeRandomTestFileWithDateOnCurrentDayAndStoreItsName(EntityType entityType) {
        String outputFileName = testDataHandler.getNewTestFileName(entityType, utils.getVariable("CURRENTDAY"));
        utils.putVariable("newTestFileName", outputFileName);
        testDataHandler.copyTestFileRowChangingColumnValueInSpecifiedRow();
        testDataHandler.copyTestFileRowChangingColumnValueInSpecifiedRow();
    }

    @When("I change all RunTimestamp column values using stored endofday in remembered CUSTOMERS file")
    public void iChangeAllRunTimestampColumnValuesUsingStoredEndofdayInRememberedCustomersFile() {
        String rememberedName = utils.getVariable("newTestFileName");
        testDataHandler.copyTestFileChangingAllValuesInSpecifiedColumn(EntityType.CUSTOMER, rememberedName,
                rememberedName, "RunTimestamp", utils.getVariable("endofday") + "111111");
    }

    @When("I search for an Alert related with stored {string} value in {int} attempts")
    public void iSearchForAnAlertRelatedWithStoredValueInAttempts(String storedValue, int attempts) {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.expandAllSearchFilters();
        String value = utils.getVariable(storedValue);
        if (storedValue.equals("CustomerSourceRefId")) {
            allAlertsPage.fillDateFromField("01/05/2009");
            allAlertsPage.fillSearchSubjectIdField(value);
            allAlertsPage.fillSubTypeField("Sanctions & PEP");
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
        AlertDetailsManualPage alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.isCorrectStatusPresent(status);
    }

    @When("I check & store CURRENTDAY date in NetReveal DB")
    public void iCheckAndStoreCurrentDayDateInNetRevealDb() {
        netRevealDatabase.loadQueryResultSet("select CURRENTDAY from calendar_state");
        String currentDay = netRevealDatabase.getSingleColumnValuesFromResultSet("CURRENTDAY").get(0);
        netRevealDatabase.closeConnection();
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
        String endofday = remoteServerConnection.readFileFromRemoteDirectory("endofday" + orgUnitCode + ".txt",
                Config.getAcquisitionFolderOnBatchServerPath() + orgUnitCode);
        utils.putVariable("endofday", endofday);
    }

    @When("^I read and store date from endofday file from BATCH server for default orgunit$")
    public void iReadDateFromEndofdayFileOnBatchServerForDefaultOrgunit() {
        String endofday = remoteServerConnection.readFileFromRemoteDirectory("endofday.txt",
                Config.getAcquisitionFolderOnBatchServerPath());
        utils.putVariable("endofday", endofday);
    }

    @Then("I remove new created EntityType {} test file")
    public void iRemoveNewCreatedEntityTypeTestFile(EntityType entityType) {
        testDataHandler.removeEntityTypeFileFromLocalDirectory(entityType, utils.getVariable("newTestFileName"));
    }

    @When("I get and store expected RT messages results from file {string}")
    public void iGetAndStoreExpectedRtMessagesResultsFromFile() {
        TestDataHandler testDataHandler = new TestDataHandler();
        testDataHandler.getAndStoreExpectedRtMessagesResultsFromFile();
    }

    @Then("I assert that selected data for generated RT alert in DB is the same as that in XML RT message sent")
    public void iAssertThatSelectedDataForGeneratedRtAlertInDbIsTheSameAsThatInXmlRtMessageSent() throws Exception {
        testDataHandler = new TestDataHandler();
        assertThat(testDataHandler.areGeneratedAlertsFromRtMessagesSavedInDbAsExpected()).isTrue();
    }

    @Then("I assert that selected data for generated Batch alert in the DB is the same as that in the XML CUSTOMER " +
          "file {string}")
    public void iAssertThatSelectedDataForGeneratedBatchAlertInDbIsTheSameAsThatInXmlCustomerFile(String customerFileName) {
        testDataHandler = new TestDataHandler();
        assertThat(testDataHandler.areGeneratedAlertsInBatchProcessSavedInDbAsExpected(customerFileName)).isTrue();
    }

    @When("^I create customers file \"([^\"]*)\" and save it$")
    public void iCreateCustomersAAndSaveIt(String fileName) {
        testDataHandler.createNewFile(".", fileName, CommonDataHolder.getInstance().getCustomersBatch());
    }

    @When("^I create accounts file \"([^\"]*)\" and save it$")
    public void iCreateAccountsAAndSaveIt(String fileName) {
        testDataHandler.createNewFile(".", fileName, CommonDataHolder.getInstance().getAccounts());
    }

    @When("^I create CAL file \"([^\"]*)\" and save it$")
    public void iCreateCALFileAndSaveIt(String fileName) {
        testDataHandler.createNewFile(".", fileName, CommonDataHolder.getInstance().getCusAccLink());
    }

    @When("^I create empty CCL file \"([^\"]*)\" and save it$")
    public void iCreateAnEmptyCCLFileAndSaveIt(String filename) {
        testDataHandler.createNewFile(".", filename, "\n");
    }

    @When("^I create a customer with \"([^\"]*)\" from template, for \"([^\"]*)\", edit it with \"([^\"]*)\" and put " +
          "it into the file$")
    public void iCreateACustomerWithFromTemplateEditItWithAndPutItIntoTheFile(String prefix, String orgunit,
                                                                              String edit) {
        CustomerBatchGenerator batchGenerator = new CustomerBatchGenerator(Config.getCustomersTemplateBatch());
        batchGenerator.generateRowFromTemplate(edit);
        batchGenerator.randomizeIds(prefix);
        batchGenerator.editFieldBySMName("ORGUNITCODE", orgunit);
        CommonDataHolder.getInstance().setOrgUnit(orgunit);
        String row = batchGenerator.buildRow();
        CommonDataHolder.getInstance().appendToCustomers(row);
    }

    @When("^I delete the file \"([^\"]*)\" from \"([^\"]*)\"$")
    public void iDeleteTheFileFrom(String name, String filename) {
        testDataHandler.removeFileFromLocalDirectory(filename, name);
    }

    @When("^I create an account with \"([^\"]*)\" from template, edit it with \"([^\"]*)\"$")
    public void iCreateAnAccountWithFromTemplateEditItWith(String suffix, String edit) {
        AccountsBatchGenerator batchGenerator = new AccountsBatchGenerator(Config.getAccountsTemplateBatch());
        batchGenerator.createAccountForHeldCustomer(edit, suffix);
    }

    @When("^I copy file \"([^\"]*)\" into remote directory \"([^\"]*)\"$")
    public void iCopyFileIntoRemoteDirectory(String inputFile, String outputPath) {
        LogManager.getLogger().info("Copying file: '%s' into remote directory: '%s'".formatted(inputFile, outputPath));
        if (inputFile.contains("definition.properties")) {
            LogManager.getLogger().info("Creating backup of definition.properties file before copying the new one.");
            remoteServerConnection.createBackupFileInRemoteDirectory(outputPath + "/definition.properties");
        }
        remoteServerConnection.putFileInRemoteDirectory(inputFile, outputPath);
    }

    @Then("^I save the alert ID in the file \"([^\"]*)\"$")
    public void iSaveTheAlertIDInTheFile(String filename) {
        String content;
        var page = AlertDetailsManualPage.initAlertDetailsManualPage();
        page.clickOnAlertManagementTabPage();
        content = page.getAlertIdFromAlertManagement();
        testDataHandler.createNewFile(".", filename, content);
    }

    @Then("^I save the case ID in the file \"([^\"]*)\"$")
    public void iSaveTheCaseIdInTheFile(String filename) {
        String content = CaseDetailsPage.initCaseDetailsPage().getCaseIdFromMainContent();
        testDataHandler.createNewFile("", filename, content);
    }

    @Then("^I save the alert ID and status in the file \"([^\"]*)\"$")
    public void iSaveTheAlertIDAndStatusInTheFile(String filename) {
        var page = AlertDetailsManualPage.initAlertDetailsManualPage();
        var content = page.getAlertIdFromAlertManagement() + "\n" + page.getAlertStatus();
        testDataHandler.createNewFile(filename, content);
    }

    @Then("^I read the alert ID from the file \"([^\"]*)\"$")
    public void iReadTheAlertIDFromTheFile(String filename) {
        String alert = testDataHandler.readLocalFile(filename);
        CommonDataHolder.getInstance().setFirstAlertId(alert);
    }

    @Then("^I read the alert ID and status from the file \"([^\"]*)\"$")
    public void iReadTheAlertIDandStatusFromTheFile(String filename) {
        String[] alertAttributes = testDataHandler.readLocalFile("." + filename).split("\n");
        var holder = CommonDataHolder.getInstance();
        try {
            holder.setFirstAlertId(alertAttributes[0]);
            holder.setAlertStatus(alertAttributes[1]);
        } catch (IndexOutOfBoundsException e) {
            LogManager.getLogger().error("""
                    The file: '%s'  does not contain enough information
                    Expected two rows at minimum, containing alert id and status,
                    received: %s
                    """.formatted(filename, Arrays.toString(alertAttributes)));
        }
    }

    @When("^I insert file \"([^\"]*)\" from \"([^\"]*)\" with into \"([^\"]*)\" directory$")
    public void iInsertFileFromWithIntoDirectory(String filename, String filepath, String path) {
        String outputPath = filepath + filename;
        testDataHandler.copyExplicitFile(filepath + filename, outputPath);
        remoteServerConnection.putFileInRemoteDirectory(outputPath, path);
    }

    /**
     * Builds a massive alert closure feed file and saves it to each path listed in the DataTable.
     * The file content is a pipe-delimited row per the UPDATE_ALERT batch spec:
     *   CUSTOMER_SOURCE_UNIQUE_ID | ORGUNIT_CODE | CHANGE_CORPORATE_STRUCTURE | UPDATED_KYC
     * The stored alert identifier (from a preceding "fetch and store active alert identifier" step)
     * is used to resolve the customer and its org unit from the database.
     * YYYYMMDD in the path is substituted with the currently stored endofday date.
     * TODO: adjust field values once the exact UPDATE_ALERT closure format is confirmed.
     */
    @When("^I build massive closure feed and save it to$")
    public void iBuildMassiveClosureFeedAndSaveItTo(List<String> pathnames) {
        String alertIdentifier = CommonDataHolder.getInstance().getCurrentAlertId();
        if (alertIdentifier == null || alertIdentifier.isBlank()) {
            throw new AssertionError(
                    "No stored alert identifier found. Run 'I fetch and store active alert identifier' first.");
        }

        String customerIdQuery = """
                SELECT ah.CUSTOMER_ID
                FROM ALERT_HEADER ah
                WHERE ah.ALERT_IDENTIFIER = '%s'
                FETCH FIRST 1 ROW ONLY
                """.formatted(alertIdentifier);
        String customerId = DatabaseDataHandler.initDatabaseDataHandler()
                .executeSelectStatementAndGetSpecificColumn(customerIdQuery, "CUSTOMER_ID");

        String orgunitQuery = """
                SELECT ORGUNIT_CODE
                FROM CUSTOMERS
                WHERE CUSTOMER_ID = '%s'
                """.formatted(customerId);
        String orgunitCode = DatabaseDataHandler.initDatabaseDataHandler()
                .executeSelectStatementAndGetSpecificColumn(orgunitQuery, "ORGUNIT_CODE");

        String endofday = utils.getVariable("endofday");
        // Pipe-delimited closure row: CUSTOMER_SOURCE_UNIQUE_ID|ORGUNIT_CODE|CHANGE_CORPORATE_STRUCTURE|UPDATED_KYC
        String content = customerId + "|" + orgunitCode + "||Y\n";
        for (String path : pathnames) {
            String resolvedPath = path.replace("YYYYMMDD", endofday);
            int lastSlash = resolvedPath.lastIndexOf('/');
            String dir = lastSlash >= 0 ? resolvedPath.substring(0, lastSlash) : ".";
            String fileName = lastSlash >= 0 ? resolvedPath.substring(lastSlash + 1) : resolvedPath;
            testDataHandler.createNewFile(dir, fileName, content);
            LogManager.getLogger().info("Built massive closure feed for customer={}, orgunit={} at {}",
                    customerId, orgunitCode, resolvedPath);
        }
    }
    @Then("all expected files from the latest export should exist:")
    public void allExpectedFilesFromTheLatestExportShouldExist(DataTable dataTable) {

        List<String> expectedFiles = dataTable.asList();

        String command = """
            find /opt/netreveal_batch/data/bd_extract/%s -type f -name "*.txt"
            """.formatted(SshStepDefs.currentOrgUnit);

        String response = remoteServerConnection.sendSshCommand(
                Config.getBatchServerUserName(),
                Config.getBatchServerHost(),
                Integer.parseInt(Config.getBatchServerPort()),
                Config.getBatchServerPrivateKeyLocalPath(),
                command);

        System.out.println("Expected files:");
        expectedFiles.forEach(System.out::println);

        String[] files = response.split("\\R");
        latestExportTimestamp = "";

        for (String file : files) {
            String fileName = file.substring(file.lastIndexOf("/") + 1);
            String[] parts = fileName.replace(".txt", "").split("_");
            String exportTimestamp = parts[parts.length - 1];
            if (exportTimestamp.compareTo(latestExportTimestamp) > 0) {
                latestExportTimestamp = exportTimestamp;
            }
        }

        System.out.println("LATEST EXPORT TIMESTAMP: " + latestExportTimestamp);
        List<String> latestExportFiles = new ArrayList<>();

        for (String file : files) {
            if (file.contains("_" + latestExportTimestamp + ".txt")) {
                latestExportFiles.add(file);
            }
        }

        System.out.println("LATEST EXPORT FILES:");

        latestExportFiles.forEach(System.out::println);

        List<String> actualFiles = new ArrayList<>();

        for (String file : latestExportFiles) {

            String fileName = file.substring(file.lastIndexOf("/") + 1);

            fileName = fileName.replace(".txt", "");

            String exportName =
                    fileName.replaceFirst("_\\d{14}_\\d{14}$", "");

            actualFiles.add(exportName);
        }

        List<String> missingFiles = new ArrayList<>();
        List<String> unexpectedFiles = new ArrayList<>();

        for (String expected : expectedFiles) {
            if (!actualFiles.contains(expected)) {
                missingFiles.add(expected);
            }
        }

        for (String actual : actualFiles) {
            if (!expectedFiles.contains(actual)) {
                unexpectedFiles.add(actual);
            }
        }

        if (!missingFiles.isEmpty() || !unexpectedFiles.isEmpty()) {

            StringBuilder errorMessage = new StringBuilder();

            if (!missingFiles.isEmpty()) {
                errorMessage.append("Missing export files: ")
                        .append(missingFiles)
                        .append("\n");
            }

            if (!unexpectedFiles.isEmpty()) {
                errorMessage.append("Unexpected export files: ")
                        .append(unexpectedFiles);
            }

            Assert.fail(errorMessage.toString());
        }

        System.out.println("All expected export files are present.");
    }

    @And("all status files should contain DONE")
    public void allStatusFilesShouldContainDone() {

        String command = """
            find /opt/netreveal_batch/data/bd_extract/%s -type f -name "*.status"
            """.formatted(SshStepDefs.currentOrgUnit);

        String response = remoteServerConnection.sendSshCommand(
                Config.getBatchServerUserName(),
                Config.getBatchServerHost(),
                Integer.parseInt(Config.getBatchServerPort()),
                Config.getBatchServerPrivateKeyLocalPath(),
                command);

        String[] allStatusFiles = response.split("\\R");

        List<String> failedStatusFiles = new ArrayList<>();

        for (String statusFile : allStatusFiles) {

            if (!statusFile.contains("_" + latestExportTimestamp + ".status")) {
                continue;
            }

            String checkStatusCommand = """
                cat "%s"
                """.formatted(statusFile);

            String statusContent = remoteServerConnection.sendSshCommand(
                    Config.getBatchServerUserName(),
                    Config.getBatchServerHost(),
                    Integer.parseInt(Config.getBatchServerPort()),
                    Config.getBatchServerPrivateKeyLocalPath(),
                    checkStatusCommand);

            if (!statusContent.trim().equalsIgnoreCase("DONE")) {

                failedStatusFiles.add(
                        statusFile + " -> " + statusContent.trim()
                );
            }
        }

        if (!failedStatusFiles.isEmpty()) {

            Assert.fail(
                    "Status files without DONE:\n" +
                            String.join("\n", failedStatusFiles)
            );
        }

        System.out.println("All latest export status files contain DONE.");
    }
}
