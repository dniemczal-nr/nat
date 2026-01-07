package com.netreveal.glue;

import com.netreveal.support.*;
import com.util.Config;
import io.cucumber.java.en.When;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;

import java.io.*;

public class SvnStepDefs {

    private static final Logger logger = LogManager.getLogger();
    private SvnClient svnClient = new SvnClient();
    private ScenarioDataContainer scenarioDataContainer = ScenarioDataContainer.getInstance();
    private TestDataHandler testDataHandler = TestDataHandler.getInstance();
    private Utils utils = new Utils();


    @When("I get Test Users xml file from SVN and put it locally")
    public void iGetTestUsersXmlFileFromSvnAndPutItLocally() {
        svnClient.getFileFromSvnRepositoryAndStoreItLocally(Config.getSvnTestUsersDirectory(), "test_data-users.xml",
                Config.getUsersTestFilesFolderPath());
    }

    @When("I check and remember core version from SVN")
    public void iCheckAandRememberCoreVersionFromSVN() throws FileNotFoundException {
        String sourceSvnDirectory = svnClient.getSpecifiedTestFilesSvnPath("Version Properties");
        String destinationPath = testDataHandler.getSpecifiedTestFilesLocalPath("Temporary data");
        logger.info("Downloading version.properties file");
        svnClient.getFileFromSvnRepositoryAndStoreItLocally(sourceSvnDirectory, "version.properties", destinationPath);
        String versionFilePath = testDataHandler.getSpecifiedTestFilesLocalPath("Temporary data") + "/version.properties";
        try (BufferedReader br = new BufferedReader(new FileReader(versionFilePath))) {
            String line;
            while ((line = br.readLine()) != null) {
                if (line.startsWith("core.version=")) {
                    String version =  line.substring("core.version=".length());
                    scenarioDataContainer.putValue("version", version);
                    return;
                }
            }
        } catch (IOException e) {
            throw new RuntimeException(e);
        }
    }

    @When("I get Real Time messages file {string} from SVN and put it locally")
    public void iGetRealTimeMessagesFileFromSvnAndPutItLocally(String fileName) {
        svnClient.getFileFromSvnRepositoryAndStoreItLocally(Config.getSvnRealTimeTestMessagesDirectory(), fileName,
                Config.getRealTimeMessagesFolderPath());
    }

    @When("I get Test Data file {string} from SVN Test Data directory and put it locally")
    public void iGetTestDataFileFromSvnAndPutItLocally(String fileName) {
        svnClient.getFileFromSvnRepositoryAndStoreItLocally(Config.getSvnTestDataDirectory(), fileName,
                Config.getTestDataFolderPath());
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
        String repoSvnDirectory = Config.getSvnAutomationTestsEnvironmentWorkspaceDirectory();
        String fileName = svnClient.getFileNameThatContainsStringFromSvnRepo(orgUnit, repoSvnDirectory);
        svnClient.getFileFromSvnRepositoryAndStoreItLocally(repoSvnDirectory, fileName,
                Config.getCustomerTestFilesPath());
        scenarioDataContainer.putValue("rememberedFileName", fileName);
    }

    @When("I get file {string} from SVN automationTestsWorkspace folder and put it locally in {string} test files")
    public void iGetFileFromSvnAutomationTestWorkspaceFolderAndPutItLocallyInTestFiles(String fileName,
                                                                                       String destination) {
        String destinationPath = testDataHandler.getSpecifiedTestFilesLocalPath(destination);
        svnClient.getFileFromSvnRepositoryAndStoreItLocally(Config.getSvnAutomationTestsEnvironmentWorkspaceDirectory(),
                fileName, destinationPath);
    }

    @When("I get file {string} from SVN {string} folder and put it locally in {string} test files")
    public void iGetFileFromSvnAutomationTestWorkspaceFolderAndPutItLocallyInTestFiles(String fileName,
                                                                                       String svnSource,
                                                                                       String destination) {
        String sourceSvnDirectory = svnClient.getSpecifiedTestFilesSvnPath(svnSource);
        String destinationPath = testDataHandler.getSpecifiedTestFilesLocalPath(destination);
        svnClient.getFileFromSvnRepositoryAndStoreItLocally(sourceSvnDirectory, fileName, destinationPath);
    }

    @When("I get file {string} from SVN {string} folder, put it locally in {string} test files and store its name")
    public void iGetFileFromSvnAutomationTestWorkspaceFolderPutItLocallyInTestFilesAndStoreItsName(String fileName,
                                                                                                   String svnSource,
                                                                                                   String destination) {
        String sourceSvnDirectory = svnClient.getSpecifiedTestFilesSvnPath(svnSource);
        String destinationPath = testDataHandler.getSpecifiedTestFilesLocalPath(destination);
        svnClient.getFileFromSvnRepositoryAndStoreItLocally(sourceSvnDirectory, fileName, destinationPath);
        scenarioDataContainer.putValue("rememberedFileName", fileName);
    }

    @When("I put file {string} from {string} local test files to SVN automationTestsWorkspace folder")
    public void iPutFileFromLocalTestFilesToSvnAutomationTestWorkspaceFolder(String fileName, String source) {
        String sourcePath = testDataHandler.getSpecifiedTestFilesLocalPath(source);
        svnClient.putFileOnSvnRepositoryReplacingIfExists(Config.getSvnAutomationTestsEnvironmentWorkspaceDirectory(),
                fileName, sourcePath, "File put by AutoTestFramework");
    }

    @When("I put file {string} from {string} local test files to SVN {string} folder replacing it if exists")
    public void iPutFileFromLocalTestFilesToSvnFolderReplacingItIfExists(String fileName, String source,
                                                                         String destination) {
        String destinationSvnDirectory = svnClient.getSpecifiedTestFilesSvnPath(destination);
        if (fileName.contains("remembered:")) {
            fileName = scenarioDataContainer.getValue(fileName.replace("remembered:", ""));
        }
        if (destination.contains("inJenkinsBuildFolder:")) {
            destination = destination.replace("inJenkinsBuildFolder:", "");
            destinationSvnDirectory = svnClient.getSpecifiedTestFilesSvnPath(destination) + File.separator
                    + Config.getJenkinsBuildInfo();
        }

        String sourcePath = testDataHandler.getSpecifiedTestFilesLocalPath(source);
        svnClient.putFileOnSvnRepositoryReplacingIfExists(destinationSvnDirectory, fileName,
                sourcePath, "File put by AutoTestFramework");
    }

    @When("I put folder {string} from {string} local test files to SVN {string} folder replacing it if exists")
    public void iPutFolderFromLocalTestFilesToSvnFolderReplacingItIfExists(String folderName, String source,
                                                                           String destination) {
        String destinationSvnDirectory = svnClient.getSpecifiedTestFilesSvnPath(destination);
        if (folderName.contains("remembered:")) {
            folderName = scenarioDataContainer.getValue(folderName.replace("remembered:", ""));
        }
        if (destination.contains("inJenkinsBuildFolder:")) {
            destination = destination.replace("inJenkinsBuildFolder:", "");
            destinationSvnDirectory = svnClient.getSpecifiedTestFilesSvnPath(destination) + File.separator
                    + Config.getJenkinsBuildInfo();
        }

        String sourcePath = testDataHandler.getSpecifiedTestFilesLocalPath(source);
        svnClient.putLocalFolderOnSvnRepositoryReplacingIfExists(destinationSvnDirectory, folderName,
                sourcePath, "Folder put by AutoTestFramework");
    }

    @When("I create new directory with current Jenkins Build Info as name in SVN {string} folder")
    public void iCreateNewDirectoryWithCurrentJenkinsBuildInfoAsNameInSvnFolder(String destination) {
        String folderName = Config.getJenkinsBuildInfo();
        String destinationSvnDirectory = svnClient.getSpecifiedTestFilesSvnPath(destination);
        svnClient.createDirectoryOnSvnRepository(destinationSvnDirectory, folderName,
                "Directory created by AutoTestFramework");
    }

    @When("I put file {string} from {string} local test files to SVN {string} folder "
            + "if it does not exist there")
    public void iPutFileFromLocalTestFilesToSvnAutomationTestWorkspaceFolderIfItDoesNotExistThere(String fileName,
                                                                                                  String source,
                                                                                                  String destination) {
        String sourcePath = testDataHandler.getSpecifiedTestFilesLocalPath(source);
        String svnDirectory = svnClient.getSpecifiedTestFilesSvnPath(destination);
        if (!svnClient.doesEntryExistInSvnRepository(svnDirectory, fileName)) {
            svnClient.putFileOnSvnRepositoryReplacingIfExists(svnDirectory, fileName,
                    sourcePath, "File put by AutoTestFramework");
        } else {
            logger.info("File '" + fileName + "' already exists in destination SVN directory. "
                    + "File have not been put in SVN destination.");
        }
    }

    @When("I put remembered CUSTOMERS file to SVN automationTestsWorkspace folder")
    public void iPutRememberedCustomersFileToSvnAutomationTestWorkspaceFolder() {
        String fileName = scenarioDataContainer.getValue("newTestFileName");
        String sourcePath = Config.getCustomerTestFilesPath();
        svnClient.putFileOnSvnRepositoryReplacingIfExists(Config.getSvnAutomationTestsEnvironmentWorkspaceDirectory(),
                fileName, sourcePath, "File put by AutoTestFramework");
    }

    @When("I delete remembered CUSTOMERS file from SVN automationTestsWorkspace folder")
    public void iDeleteRememberedCustomersFileFromSvnAutomationTestWorkspaceFolder() {
        String fileName = scenarioDataContainer.getValue("newTestFileName");
        svnClient.deleteFileFromSvnRepository(Config.getSvnAutomationTestsEnvironmentWorkspaceDirectory(), fileName,
                "Deleted by AutoTestFramework");
    }

    @When("I create new directory with {string} as name in SVN {string} folder replacing it if exists")
    public void iCreateNewDirectoryWithAsNameInSvnFolder(String folderName, String destination) {
        String destinationSvnDirectory = svnClient.getSpecifiedTestFilesSvnPath(destination);
        svnClient.createDirectoryOnSvnRepository(destinationSvnDirectory, folderName,
                "Directory created by AutoTestFramework");
    }

    @When("I create new directory with {string} as name in SVN {string} folder if it does not exist")
    public void iCreateNewDirectoryWithAsNameInSvnFolderIfItDoesNotExist(String folderName, String destination) {
        if (folderName.equals("environment_name")) {
            folderName = Config.getAppTestEnvironment();
        }
        String destinationSvnDirectory = svnClient.getSpecifiedTestFilesSvnPath(destination);
        if (!svnClient.doesEntryExistInSvnRepository(destinationSvnDirectory, folderName)) {
            svnClient.createDirectoryOnSvnRepository(destinationSvnDirectory, folderName,
                    "Directory created by AutoTestFramework");
        } else {
            logger.info("Directory '" + folderName + "' already exists in destination SVN directory. "
                    + "New folder have not been created. ");
        }
    }

    @When("I delete {string} file or folder from SVN {string} folder")
    public void iDeleteFileOrFolderFromSvnFolder(String nameToDelete, String fromDestination) {
        svnClient.deleteFileFromSvnRepository(svnClient.getSpecifiedTestFilesSvnPath(fromDestination), nameToDelete,
                "Deleted by AutoTestFramework");
    }

    @When("I get and store CUSTOMERS file name for orgUnit {string} from SVN {string} folder")
    public void iGetCustomersFileNameForOrgUnitFromSvnFolder(String orgUnitCode, String source) {
        String svnDirectory = svnClient.getSpecifiedTestFilesSvnPath(source);
        String fileName = svnClient.getFileNameThatContainsStringFromSvnRepo("CUSTOMERS_" + orgUnitCode,
                svnDirectory);
        scenarioDataContainer.putValue(orgUnitCode, fileName);
    }

    @When("I delete all CUSTOMERS files from SVN automationTestsWorkspace folder")
    public void iDeleteAllCustomersFilesFromSvnAutomationTestWorkspaceFolder() {
        String svnRepoDirectory = Config.getSvnAutomationTestsEnvironmentWorkspaceDirectory();
        String fileName = svnClient.getFileNameThatContainsStringFromSvnRepo("CUSTOMERS_", svnRepoDirectory);
        while (fileName != null) {
            svnClient.deleteFileFromSvnRepository(svnRepoDirectory, fileName,
                    "Deleted by AutoTestFramework");
            fileName = svnClient.getFileNameThatContainsStringFromSvnRepo("CUSTOMERS_", svnRepoDirectory);
        }
    }
}