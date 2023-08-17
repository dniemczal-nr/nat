package com.netreveal.glue;

import com.netreveal.support.ScenarioDataContainer;
import com.netreveal.support.SvnClient;
import com.netreveal.support.Utils;
import com.util.Config;
import io.cucumber.java.en.When;

public class SvnStepDefs {

    private SvnClient svnClient = new SvnClient();
    private ScenarioDataContainer scenarioDataContainer = ScenarioDataContainer.getInstance();
    private Utils utils = Utils.getInstance();

    @When("I get Test Users xml file from SVN and put it locally")
    public void iGetTestUsersXmlFileFromSvnAndPutItOnLocalMachineToUseItInNextSteps() {
        svnClient.getFileFromSvnRepositoryAndStoreItLocally(Config.getSvnTestUsersDirectory(), "test_data-users.xml",
                Config.getUsersTestFilesFolderPath());
    }

    @When("I get Real Time messages file {string} from SVN and put it locally")
    public void iGetRealTimeMessagesFileFromSvnAndPutItLocally(String fileName) {
        svnClient.getFileFromSvnRepositoryAndStoreItLocally(Config.getSvnRealTimeTestMessagesDirectory(), fileName,
                Config.getRealTimeMessagesFolderPath());
    }

    @When("I get file {string} from SVN CUSTOMERS directory and put it locally")
    public void iGetFileFromSvnCustomersDirectoryAndPutItLocally(String fileName) {
        svnClient.getFileFromSvnRepositoryAndStoreItLocally(Config.getSvnCustomersFileDirectory(), fileName,
                Config.getCustomerTestFilesPath());
    }

    @When("I get CUSTOMERS file with orgUnit {string} from SVN automationTestsWorkspace folder, remember its name "
            + "and put it locally")
    public void iGetCustomersFileWithOrgUnitFromSvnAutomationTestsWorkspaceFolderRememberItsNameAndPutItLocally(
            String orgUnit) {
        orgUnit = "CUSTOMERS_" + orgUnit + "_";
        String repoSvnDirectory = Config.getSvnAutomationTestsWorkspaceDirectory();
        String fileName = svnClient.getFileNameThatContainsStringFromSvnRepo(orgUnit, repoSvnDirectory);
        svnClient.getFileFromSvnRepositoryAndStoreItLocally(repoSvnDirectory, fileName,
                Config.getCustomerTestFilesPath());
        utils.putVariable("rememberedFileName", fileName);
    }

    @When("I get file {string} from SVN automationTestsWorkspace folder and put it locally in {string}")
    public void iGetFileFromSvnAutomationTestWorkspaceFolderAndPutItLocally(String fileName, String destination) {
        String destinationPath = "";
        switch (destination) {
            case "CUSTOMERS test files":
                destinationPath = Config.getCustomerTestFilesPath();
                break;
            default:
                destinationPath = Config.getTestDataFolderPath();
        }
        svnClient.getFileFromSvnRepositoryAndStoreItLocally(Config.getSvnAutomationTestsWorkspaceDirectory(), fileName,
                destinationPath);
    }

    @When("I get file {string} from SVN {string} folder and put it locally in {string}")
    public void iGetFileFromSvnAutomationTestWorkspaceFolderAndPutItLocally(String fileName, String svnSource,
                                                                            String destination) {
        String sourceSvnDirectory = "";
        String destinationPath = "";
        switch (svnSource) {
            case "CUSTOMERS test files":
                sourceSvnDirectory = Config.getSvnCustomersFileDirectory();
                break;
            default:
                sourceSvnDirectory = Config.getSvnAutomationTestsWorkspaceDirectory();
        }
        switch (destination) {
            case "CUSTOMERS test files":
                destinationPath = Config.getCustomerTestFilesPath();
                break;
            case "SQL queries":
                destinationPath = Config.getSqlQueriesFolderPath();
                break;
            default:
                destinationPath = Config.getTestDataFolderPath();
        }
        svnClient.getFileFromSvnRepositoryAndStoreItLocally(sourceSvnDirectory, fileName, destinationPath);
    }

    @When("I put file {string} from {string} to SVN automationTestsWorkspace folder")
    public void iPutFileFromToSvnAutomationTestWorkspaceFolder(String fileName, String source) {
        String sourcePath = "";
        switch (source) {
            case "CUSTOMERS test files":
                sourcePath = Config.getCustomerTestFilesPath();
                break;
            default:
                sourcePath = Config.getTestDataFolderPath();
        }
        svnClient.putFileOnSvnRepositoryReplacingIfExists(Config.getSvnAutomationTestsWorkspaceDirectory(), fileName,
                sourcePath, "File put by AutoTestFramework");
    }

    @When("I put file {string} from {string} to SVN automationTestsWorkspace folder if it does not exist there")
    public void iPutFileFromToSvnAutomationTestWorkspaceFolderIfItDoesNotExistThere(String fileName, String source) {
        String sourcePath = "";
        String svnDirectory = Config.getSvnAutomationTestsWorkspaceDirectory();
        switch (source) {
            case "CUSTOMERS test files":
                sourcePath = Config.getCustomerTestFilesPath();
                break;
            default:
                sourcePath = Config.getTestDataFolderPath();
        }
        if (!svnClient.doesEntryExistInSvnRepository(svnDirectory, fileName)) {
            svnClient.putFileOnSvnRepositoryReplacingIfExists(svnDirectory, fileName,
                    sourcePath, "File put by AutoTestFramework");
        }
    }

    @When("I put remembered CUSTOMERS file to SVN automationTestsWorkspace folder")
    public void iPutRememberedCustomersFileToSvnAutomationTestWorkspaceFolder() {
        String fileName = utils.getVariable("newTestFileName");
        String sourcePath = Config.getCustomerTestFilesPath();
        svnClient.putFileOnSvnRepositoryReplacingIfExists(Config.getSvnAutomationTestsWorkspaceDirectory(), fileName,
                sourcePath, "File put by AutoTestFramework");
    }

    @When("I delete remembered CUSTOMERS file from SVN automationTestsWorkspace folder")
    public void iDeleteRememberedCustomersFileFromSvnAutomationTestWorkspaceFolder() {
        String fileName = utils.getVariable("newTestFileName");
        svnClient.deleteFileFromSvnRepository(Config.getSvnAutomationTestsWorkspaceDirectory(), fileName,
                "Deleted by AutoTestFramework");
    }

    @When("I delete all CUSTOMERS files from SVN automationTestsWorkspace folder")
    public void iDeleteAllCustomersFilesFromSvnAutomationTestWorkspaceFolder() {
        String svnRepoDirectory = Config.getSvnAutomationTestsWorkspaceDirectory();
        String fileName = svnClient.getFileNameThatContainsStringFromSvnRepo("CUSTOMERS_", svnRepoDirectory);
        while (fileName != null) {
            svnClient.deleteFileFromSvnRepository(svnRepoDirectory, fileName,
                    "Deleted by AutoTestFramework");
            fileName = svnClient.getFileNameThatContainsStringFromSvnRepo("CUSTOMERS_", svnRepoDirectory);
        }
    }
}