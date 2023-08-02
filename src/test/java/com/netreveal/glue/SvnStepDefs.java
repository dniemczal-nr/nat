package com.netreveal.glue;

import com.netreveal.support.SvnClient;
import com.util.Config;
import io.cucumber.java.en.When;

public class SvnStepDefs {

    private SvnClient svnClient = new SvnClient();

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
    public void iPutFileOnSvnAutomationTestWorkspaceRepository(String fileName, String source) {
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
}
