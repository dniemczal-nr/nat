package com.netreveal.glue;

import com.netreveal.pages.AlertDetailsManualPage;
import com.netreveal.pages.menuItems.groupWork.AllAlertsPage;
import com.netreveal.support.*;
import com.util.Config;
import io.cucumber.java.en.Given;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;

public class TestFilesStepDefs {

    private AllAlertsPage allAlertsPage;
    private AlertDetailsManualPage alertDetailsManualPage;
    private Utils utils = new Utils();
    private Waits waits = new Waits();
    private RemoteServerConnection remoteServerConnection = new RemoteServerConnection();
    private TestFilesSupplier testFilesSupplier = new TestFilesSupplier();


    @Given("I set connection with BATCH server")
    public void iSetConnectionWithBatchServer() {
        remoteServerConnection.setConnection(Config.getBatchServerUserName(), Config.getBatchServerHost(),
                Integer.parseInt(Config.getBatchServerPort()), Config.getBatchServerPrivateKeyLocalPath());
    }

    @Given("I set SFTP Channel connection with BATCH server")
    public void iSetSftpChannelToBatchServer() {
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
    public void iConnectToBatchServerAndPutTestFileWithEntityTypeIntoWaitingFolder(String fileName, EntityType entity) {
        String testFileLocalPath = testFilesSupplier.getEntityTypeTestFile(entity, fileName).getPath();
        remoteServerConnection.putFileInRemoteDirectory(testFileLocalPath,
                Config.getAcquisitionWaitingFolderOnBatchServerPath());
    }

    @When("I wait {int} seconds for a test file {string} in Acquisition Done folder")
    public void iWaitSecondsForTestFileInAcquisitionDoneFolder(int seconds, String fileName) {
        remoteServerConnection.waitForFileInRemoteDirectory(Config.getAcquisitionDoneFolderOnBatchServerPath(),
                fileName, seconds);
    }

    @When("I remove test file {string} from Acquisition Done folder if exists")
    public void iRemoveTestFileFromAcquisitionDoneFolderIfExists(String fileName) {
        if (remoteServerConnection.waitForFileInRemoteDirectory(Config.getAcquisitionDoneFolderOnBatchServerPath(),
                fileName, 1)) {
            remoteServerConnection.removeFileFromRemoteDirectory(Config.getAcquisitionDoneFolderOnBatchServerPath(),
                    fileName);
        }
    }

    @When("I get & store {string} column value from a test file {string} with EntityType {}")
    public void iTakeColumnValueFromTestFile(String columnName, String fileName, EntityType entityType) {
        utils.putVariable(columnName, testFilesSupplier.getColumnValueFromTestFile(entityType, fileName,
                columnName));
    }

    @When("I create test file {string} with EntityType {} with file {string} as an example")
    public void iCreateTestFileWithEntityTypeWithFileAsExample(String outputFileName, EntityType entityType,
                                                               String exampleFileName) {
        testFilesSupplier.rebuildTestFile(entityType, exampleFileName, outputFileName);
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
}
