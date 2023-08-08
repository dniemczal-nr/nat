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
        svnClient.putFileOnSvnRepositoryReplacingIfExists("http://svn.fs.caws.local/svn/norkom/NEST/Projects/"
                        + "zurich_ic__zurich_90/testData/automationTestsWorkspace", "test2.txt",
                "./testFiles/test.txt", "putFileTest");

        svnClient.deleteFileFromSvnRepository("http://svn.fs.caws.local/svn/norkom/NEST/Projects/"
                + "zurich_ic__zurich_90/testData/automationTestsWorkspace", "test.xml", "delete");
    }

    @When("I get Real Time messages file {string} from SVN and put it locally")
    public void iGetRealTimeMessagesFileFromSvnAndPutItLocally(String fileName) {
        svnClient.getFileFromSvnRepositoryAndStoreItLocally(Config.getSvnRealTimeTestMessagesDirectory(), fileName,
                Config.getRealTimeMessagesFolderPath());
    }

    @When("I get CUSTOMERS file {string} from SVN and put it locally")
    public void iGetCustomersFileFromSvnAndPutItLocally(String fileName) {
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

    @When("I create file {string} in SVN automationTestsWorkspace folder if it does not exist")
    public void iCreateFileOnInSvnAutomationTestWorkspaceFolderIfDoesNotExists(String fileName) {
        String svnDirectory = Config.getSvnAutomationTestsWorkspaceDirectory();
        if (!svnClient.doesFileExistInSvnRepository(svnDirectory, fileName)) {
            svnClient.putFileOnSvnRepositoryReplacingIfExists(svnDirectory, fileName,
                    Config.getCustomerTestFilesPath(), "File put by AutoTestFramework");
        }
    }

    @When("I get file {string} from SVN automationTestsWorkspace folder and put it locally in {string}")
    public void iGetFileFromSvnAutomationTestWorkspaceFolderAndPutItLocally(String fileName, String destination) {
        String destinationPath = "";
        switch (destination) {
            case "CUSTOMERS test files folder":
                destinationPath = Config.getCustomerTestFilesPath();
                break;
            default:
                destinationPath = Config.getTestDataFolderPath();
        }
        svnClient.getFileFromSvnRepositoryAndStoreItLocally(Config.getSvnAutomationTestsWorkspaceDirectory(), fileName,
                destinationPath);
    }

    @When("I put file {string} from {string} to SVN automationTestsWorkspace folder")
    public void iPutFileFromToSvnAutomationTestWorkspaceFolder(String fileName, String source) {
        String sourcePath = "";
        switch (source) {
            case "CUSTOMERS test files folder":
                sourcePath = Config.getCustomerTestFilesPath();
                break;
            default:
                sourcePath = Config.getTestDataFolderPath();
        }
        svnClient.putFileOnSvnRepositoryReplacingIfExists(Config.getSvnAutomationTestsWorkspaceDirectory(), fileName,
                sourcePath, "File put by AutoTestFramework");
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