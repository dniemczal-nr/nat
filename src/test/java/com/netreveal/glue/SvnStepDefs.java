package com.netreveal.glue;

import com.netreveal.support.*;
import com.util.Config;
import io.cucumber.java.en.When;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;

import java.io.File;

public class SvnStepDefs {

    private static final Logger logger = LogManager.getLogger();
    private SvnClient svnClient = new SvnClient();
    private ScenarioDataContainer scenarioDataContainer = ScenarioDataContainer.getInstance();
    private TestDataHandler testDataHandler = TestDataHandler.getInstance();
    private Utils utils = new Utils();
    private BatchApplicationLogTailer batchLogTailer = BatchApplicationLogTailer.getInstance();
    private String message;

    @When("I get Test Users xml file from SVN and put it locally")
    public void iGetTestUsersXmlFileFromSvnAndPutItOnLocalMachineToUseItInNextSteps() {
        svnClient.getFileFromSvnRepositoryAndStoreItLocally(Config.getSvnTestUsersDirectory(), "test_data-users.xml",
                Config.getUsersTestFilesFolderPath());
    }

    @When("^I prepare a raw WLM TF message from SVN file \"(.*)\"$")
    public void iPrepareRawAWlmTfMessageFromSvn(String fileName) {
        message = svnClient.getFileContentFromSvnRepository(
                Config.getSvnRealTimeTestMessagesDirectory(), fileName
        );
        System.out.println("Prepared WLM TF Message: " + message);
        CommonDataHolder.getInstance().setWlmTfRawMessage(message); // Store in shared holder
    }

    @When("^I prepare an unique WLM TF message from SVN file \"(.*)\"$")
    public void iPrepareUniqueWlmTfMessageFromSvn(String fileName) {
        // Step 1: Read XML from SVN
        String rawMessage = svnClient.getFileContentFromSvnRepository(
                Config.getSvnRealTimeTestMessagesDirectory(), fileName
        );

        // Step 2: Extract original <Id> value
        java.util.regex.Matcher matcher = java.util.regex.Pattern.compile("<Id>(.*?)</Id>").matcher(rawMessage);
        String originalId = matcher.find() ? matcher.group(1) : "AUTOTEST";

        // Step 3: Generate unique 4-char alphanumeric ID
        String uniqueSuffix = java.util.UUID.randomUUID().toString().replaceAll("[^A-Za-z0-9]", "").substring(0, 4);

        // Step 4: Build new ID and replace in message
        String uniqueId = originalId + "_" + uniqueSuffix;
        rawMessage = rawMessage.replaceAll("(<Id>)(.*?)(</Id>)", "$1" + uniqueId + "$3");

        // Step 5: Store message and unique ID
        message = rawMessage;
        System.out.println("Prepared WLM TF Message: " + message);
        CommonDataHolder.getInstance().setWlmTfRawMessage(message);
        CommonDataHolder.getInstance().setWlmTfRawMessageId(uniqueId);
        System.out.println("Unique MessageId Value: " + uniqueId);
    }

    @When("^I prepare a unique WLM TF messages from SVN file \"(.*)\"$")
    public void iPrepareUniqueWlmTfMessagesFromSvn(String fileName) {
        // Start tailing the batch application.log so that any SQL error produced while this message is
        // sent/processed is captured; it is verified later in the 'confirm HIT ...' step.
        batchLogTailer.startTailing(java.util.Collections.singletonList(fileName));
        // Step 1: Read XML from SVN
        String rawMessage = svnClient.getFileContentFromSvnRepository(
                Config.getSvnRealTimeTestMessagesDirectory(), fileName
        );

        // Step 2: Find all <Id> tags and replace with unique values
        java.util.regex.Pattern idPattern = java.util.regex.Pattern.compile("<Id>(.*?)</Id>");
        java.util.regex.Matcher matcher = idPattern.matcher(rawMessage);
        StringBuffer sb = new StringBuffer();
        java.util.List<String> uniqueIds = new java.util.ArrayList<>();

        while (matcher.find()) {
            String originalId = matcher.group(1);
            String uniqueSuffix = java.util.UUID.randomUUID().toString().replaceAll("[^A-Za-z0-9]", "").substring(0, 4);
            String uniqueId = originalId + "_" + uniqueSuffix;
            matcher.appendReplacement(sb, "<Id>" + uniqueId + "</Id>");
            uniqueIds.add(uniqueId);
        }
        matcher.appendTail(sb);
        String updatedMessage = sb.toString();

        // Step 3: Store message and all unique IDs
        message = updatedMessage;
        System.out.println("Prepared WLM TF Message: " + message);
        CommonDataHolder.getInstance().setWlmTfRawMessage(message);
        CommonDataHolder.getInstance().setWlmTfRawMessageIds(uniqueIds); // You may need to add this method
        System.out.println("Unique MessageId Values: " + uniqueIds);
    }

    @When("^I prepare an unique WLM TF message from path \"(.*)\"$")
    public void iPrepareRawAWlmTfMessageFromPath(String filePath) {
        // Step 1: Read XML from local file
        String rawMessage = FileReaderSupport.read(filePath);

        // Step 2: Extract original <Id> value at the top level (child of <Message>)
        java.util.regex.Matcher matcher = java.util.regex.Pattern.compile("<Message>\\s*<Id>(.*?)</Id>").matcher(rawMessage);
        String originalId = matcher.find() ? matcher.group(1) : "AUTOTEST";

        // Step 3: Generate unique 4-char alphanumeric ID
        String uniqueSuffix = java.util.UUID.randomUUID().toString().replaceAll("[^A-Za-z0-9]", "").substring(0, 4);

        // Step 4: Build new ID
        String uniqueId = originalId + "_" + uniqueSuffix;

        // Step 5: Replace only the first (top-level) <Id> value
        rawMessage = rawMessage.replaceFirst("(<Message>\\s*<Id>)(.*?)(</Id>)", "$1" + uniqueId + "$3");

        // Step 6: Store message and unique ID
        message = rawMessage;
        System.out.println("Prepared WLM TF Message: " + message);
        CommonDataHolder.getInstance().setWlmTfRawMessage(message);
        CommonDataHolder.getInstance().setWlmTfRawMessageId(uniqueId);
        System.out.println("Unique MessageId Value: " + uniqueId);
    }

    @When("^I prepare an unique WLM TF messages from SVN file \"(.*)\"$")
    public void iPrepareAnUniqueWlmTfMessagesFromSvn(String fileName) {
        // Start tailing the batch application.log so that any SQL error produced while this message is
        // sent/processed is captured; it is verified later in the 'confirm HIT ...' step.
        batchLogTailer.startTailing(java.util.Collections.singletonList(fileName));
        // Step 1: Read XML from SVN
        String rawMessage = svnClient.getFileContentFromSvnRepository(
                Config.getSvnRealTimeTestMessagesDirectory(), fileName
        );

        // Step 2: Find all \<Id\> tags and replace with unique values
        java.util.regex.Pattern idPattern = java.util.regex.Pattern.compile("<Id>(.*?)</Id>");
        java.util.regex.Matcher matcher = idPattern.matcher(rawMessage);
        StringBuffer sb = new StringBuffer();
        java.util.List<String> uniqueIds = new java.util.ArrayList<>();

        while (matcher.find()) {
            String originalId = matcher.group(1);
            String uniqueSuffix = java.util.UUID.randomUUID()
                    .toString()
                    .replaceAll("[^A-Za-z0-9]", "")
                    .substring(0, 4);
            String uniqueId = originalId + "_" + uniqueSuffix;
            matcher.appendReplacement(sb, "<Id>" + uniqueId + "</Id>");
            uniqueIds.add(uniqueId);
        }
        matcher.appendTail(sb);
        String updatedMessage = sb.toString();

        // Step 3: Store message and all unique IDs
        message = updatedMessage;
        CommonDataHolder.getInstance().setWlmTfRawMessage(message);
        CommonDataHolder.getInstance().setWlmTfRawMessageIds(uniqueIds);

        // Generic logging only
        System.out.printf(
                "Prepared WLM TF message batch with %d unique Ids from file %s.%n",
                uniqueIds.size(),
                fileName
        );
    }


    @When("^I prepare a raw WLM TF messages from SVN file \"(.*)\"$")
    public void iPrepareRawAWlmTfMessagesFromSvn(String fileName) {
        // Fetch file content directly from SVN using the configured path
        message = svnClient.getFileContentFromSvnRepository(
                Config.getSvnRealTimeTestMessagesDirectory(), fileName
        );
        System.out.println("Prepared WLM TF Message: " + message);

        // Split into individual <Message> blocks
        java.util.regex.Pattern pattern = java.util.regex.Pattern.compile("<Message>.*?</Message>", java.util.regex.Pattern.DOTALL | java.util.regex.Pattern.CASE_INSENSITIVE);
        java.util.regex.Matcher matcher = pattern.matcher(message);
        java.util.List<String> messages = new java.util.ArrayList<>();
        while (matcher.find()) {
            messages.add(matcher.group());
        }

        // Store in shared data holder for other step defs to access
        CommonDataHolder.getInstance().setWlmTfRawMessage(message);
        CommonDataHolder.getInstance().setWlmTfMessages(messages);

        if (messages.size() > 1) {
            System.out.println("Detected " + messages.size() + " <Message> blocks.");
        } else {
            System.out.println("Single <Message> block detected.");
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