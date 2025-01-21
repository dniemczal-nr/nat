package com.netreveal.support.genAI;

import com.azure.ai.openai.OpenAIClient;
import com.azure.ai.openai.OpenAIClientBuilder;
import com.azure.ai.openai.models.*;
import com.azure.core.credential.AzureKeyCredential;

import com.netreveal.support.TestDataHandler;
import com.netreveal.support.Utils;
import com.netreveal.support.genAI.chatCooperationStrategies.ChatCooperationStrategy;
import com.netreveal.support.genAI.chatCooperationStrategies.WorkWithTxtFileStrategy;
import com.netreveal.support.genAI.support.DocOperations;

import java.io.*;
import java.nio.file.Files;
import java.nio.file.Paths;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.function.BiConsumer;

/**
 * So far, class to use any strategy to work using chat.
 *
 * @author Bartosz Galazka (Poznan Office)
 */
public class GenAiOperations {
    private static GenAiOperations instance;

    public GenAiOperations() {
    }

    public static GenAiOperations getInstance() {
        if (instance == null) {
            instance = new GenAiOperations();
        }
        return instance;
    }


    public void justTest() {
        GenAiChat genAiChat = GenAiChat.getNewInstance("OPENAI",
                "./src/test/java/com/netreveal/support/genAI/chatConfig/default.config");
        //genAiChat.setResponseStrategy(new JustLogFullMessageStrategy());
        //genAiChat.startRealTimeChat("testuje cie badz najmilszy jak potrafisz", "tescik22.txt");

    }

    public void interpretChecksConditionsAndAddItToTxt() {
        GenAiChat genAiChat = GenAiChat.getNewInstance("OPENAI",
                "./src/test/java/com/netreveal/support/genAI/chatConfig/default.config");
        LinkedHashMap<String, LinkedHashMap<String, String>> mappedDeltaChecks
                = testDataHandler.parseFileWithHeadersToMap(
                "./testFiles/forGenAiPurposes/wlmAlertDetection/deltaDetection",
                "WlmDeltaChecks.csv", ";", "CDID");

        String sourcePath = "./testFiles/forGenAiPurposes/wlmAlertDetection/deltaDetection";
        String sourceFileName = "expectedResults";
        LinkedHashMap<String, LinkedHashMap<String, String>> mappedInputTxt
                = testDataHandler.parseFileWithHeadersToMap(sourcePath, sourceFileName + ".txt", "|", "SubjectId");
        //while (mappedInputCsv.)
        //genAiChat.startRealTimeChat("testuje cie badz najmilszy jak potrafisz",
        //      "tescik22.txt");
        WorkWithTxtFileStrategy workWithTxtFileStrategy = new WorkWithTxtFileStrategy();
        workWithTxtFileStrategy.setGenAiChat(genAiChat);
        workWithTxtFileStrategy.setMappedTxtInput(mappedInputTxt);
        String contextPrompt = """
                You will be an alert validator assistant. Your role is to evaluate multiple alert check entries to determine if any of them meet the conditions specified in expected_results.
                Data Structures:
                 1.Alert Check Entries:
                      - Each entry is structured as "allMatchData_N: value;checkName_N: value", where N represents the entry number.
                      - alert_check_entries = [
                           "allMatchData_N: value1, value2;checkName_N: value1,value2”]
                      - allMatchData_N contains values that need to contain every fields specified in expected_results.
                      - checkName_N contains a list name that needs to contain the list specified in expected_results.
                 2.Expected Results:
                           Can either specify required fields and a list as "field: value; list: list_name".
                           Or simply be "NO HIT", indicating that no entries should be present.
                Task
                Evaluate the alert check entries based on the conditions:
                    Condition 1: Determine whether any entry in alert_check_entries has an allMatchData value that contains every field listed in expected_results.
                    Condition 2: Ensure that for any entry meeting Condition 1, its checkName contains the correct list name from expected_results.
                
                     A. If expected_results specifies fields and a list:
                     General Result:
                     - If any entry meets both Condition 1 and Condition 2, the general result is "SUCCESS".
                     - If no entries meet either or both conditions, the general result is "FAIL".
                     Details:
                     - Specify the outcome of Condition 1 as "allMatchData - SUCCESS" for any successful entry, otherwise "allMatchData - FAIL".
                     - Specify the outcome of Condition 2 as "checkName - SUCCESS" for any successful entry, otherwise "checkName - FAIL".
                     B. If expected_results is "NO HIT":
                     Check if alert_check_entries is empty:
                     - If empty, respond with: "SUCCESS".
                     - If not empty, respond with: "FAIL - alert_check_entries should is not empty, it contains: ", followed by listing all entries in alert_check_entries.
                     Your response should be concise and follow a specific format:
                       Response Format for A.: "GENERAL_RESULT: [SUCCESS/FAIL] -> DETAILS: allMatchData - [SUCCESS/FAIL], checkName - [SUCCESS/FAIL]"
                       Response Format for B.: "GENERAL_RESULT: [SUCCESS/FAIL] -> DETAILS: [no entries for this SubjectId/alert_check_entries for this SubjectId is not empty, it contains: <followed by listing all entries in alert_check_entries>]"
                """;
        workWithTxtFileStrategy.setContextForGenAiChat(contextPrompt);
        workWithTxtFileStrategy.setCurrentPrompt("Please provide me simple response, just pure response like: \"GENERAL_RESULT: [SUCCESS] -> DETAILS: allMatchData - [SUCCESS], checkName - [SUCCESS]\". So data for you: ");
        workWithTxtFileStrategy.setColumnNameToAnalyzeWithChat("expectedResult");
        workWithTxtFileStrategy.setNewColumnNameToAdd("result");
        BiConsumer<String, LinkedHashMap<String, String>> whatToDoWithMappedTxt
                = workWithTxtFileStrategy::addColumnBasedOnChatAnalysisOfAnotherOne;
        workWithTxtFileStrategy.readTxtMappedDataRowByRowAndDoSomething(whatToDoWithMappedTxt);
        String newFileContent = testDataHandler.createCsvFileContentFromMappedData(mappedInputTxt, "|", true);
        Utils utils = new Utils();
        testDataHandler.createNewFile(sourcePath, sourceFileName + utils.getCurrentDateFormatted("dd_MM_YYYY_HH_mm") + ".txt" , newFileContent);
    }

    private TestDataHandler testDataHandler = TestDataHandler.getInstance();

    private DocOperations docOperations = DocOperations.getNewInstance("");

    private static final String API_URL = "https://test-apim-eastus2.azure-api.net/openai-test/";
    private static final String API_KEY = "8130bb9a0b73466ab2c4e03d4c8e5901";

    private ChatCooperationStrategy strategy;

    // Konstruktor, w którym możemy ustawić domyślną strategię
    public GenAiOperations(ChatCooperationStrategy strategy) {
        this.strategy = strategy;
    }

    // Ustawianie nowej strategii w trakcie działania programu
    public void setStrategy(ChatCooperationStrategy strategy) {
        this.strategy = strategy;
    }

    public String createContextForGenAiToMakeItWorkflowScenariosGenerator(
            String pdfChapterDocumentationPath,
            String referenceFeatureFilesPath) throws IOException {
        List<String> fileNamesToIgnore = new ArrayList<>();
        fileNamesToIgnore.add("SshStepDefs.java");
        fileNamesToIgnore.add("MqStepDefs.java");
        fileNamesToIgnore.add("BackOfficeStepDefs.java");
        fileNamesToIgnore.add("CddStepDefs.java");
        fileNamesToIgnore.add("ScenarioManagerStepDefs.java");
        fileNamesToIgnore.add("WorkflowConfiguratorStepDefs.java");
        fileNamesToIgnore.add("ApplicationBuilderStepDefs.java");
        //szukam wszystkich stepow jakie istnieją
        String outputStepsFilesPath =
                "./testFiles/forGenAiPurposes/featureFilesCreation/stepDefinitionsFilesConcatenated.txt";
        String outputReferenceFeatureFilesPath =
                "./testFiles/forGenAiPurposes/featureFilesCreation/exampleFeatureFilesConcatenated.txt";
        scanToFindAndConcatenateFilesWithExtension(
                "./src/test/java/com/netreveal/glue",
                ".java",
                outputStepsFilesPath, fileNamesToIgnore);
        //szukam przykladowych scenariuszy aby pokazac jak sie je tworzy i co jest istotne
        scanToFindAndConcatenateFilesWithExtension(
                referenceFeatureFilesPath,
                ".feature",
                outputReferenceFeatureFilesPath, fileNamesToIgnore);

        String concatenatedSteps = testDataHandler.readLocalFile(outputStepsFilesPath);
        String concatenatedExampleFeatureFiles = testDataHandler.readLocalFile(outputReferenceFeatureFilesPath);
        String docContent = docOperations.extractFullTextFromPDF(pdfChapterDocumentationPath);
        String contextMessage = " You are assistant that helps me create new "
                + " cucumber feature files based on documentation that I will give you. This is documentation:"
                + docContent
                + ". Additionally I give you all steps definitions. You can use only them! "
                + " The steps definitions are here: " + concatenatedSteps
                + " Here you have other scenarios that already exist. Please use them as reference. "
                + " You can find them here: " + concatenatedExampleFeatureFiles
                + " Please try to use only steps that ends with 'on <pagename> Page' "
                + " - use other ones only if necessary. Notice there are manual and automated actions. "
                + " Automated actions are described as 'An automated action' in 'Action description' column in the doc."
                + " Please use the existing names you see in the example scenarios instead of coming up with your own names."
                + " E.g. if you see ISP-Madrid, do not try to use ISP-Milan if it does not exist anywhere in the data that I have given you. "
                + " Please, take into account User Permissions which you can see in the doc.";
        return contextMessage;
    }

    public static String sendMessageToGenAIAndGetResponse(String contextMessage, String userMessage) {
        List<ChatRequestMessage> chatMessages = new ArrayList<>();
        chatMessages.add(new ChatRequestSystemMessage(contextMessage));
        chatMessages.add(new ChatRequestUserMessage(userMessage));
        OpenAIClient client = new OpenAIClientBuilder()
                .credential(new AzureKeyCredential("370616a41f1647a18eda5ab763b0d1da"))
                .endpoint("https://sail-prod-wb-cd-apim.azure-api.net")
                .buildClient();
        ChatCompletionsOptions options = new ChatCompletionsOptions(chatMessages);
        options.setTemperature(0.7);
        ChatCompletions chatCompletions = client.getChatCompletions("gpt-4o", options);

        System.out.printf("Model ID=%s is created at %s.%n", chatCompletions.getId(), chatCompletions.getCreatedAt());
        StringBuilder responseBuilder = new StringBuilder();
        for (ChatChoice choice : chatCompletions.getChoices()) {
            ChatResponseMessage message = choice.getMessage();
            System.out.printf("Index: %d, Chat Role: %s.%n", choice.getIndex(), message.getRole());
            responseBuilder.append(message.getContent());
            responseBuilder.append(System.lineSeparator());
        }
        return responseBuilder.toString();
    }

    public static List<File> findFilesWithExtension(File directory, String extension, List<String> ignoredNames) {
        List<File> featureFiles = new ArrayList<>();

        File[] files = directory.listFiles();
        if (files != null) {
            for (File file : files) {
                if (file.isDirectory()) {
                    featureFiles.addAll(findFilesWithExtension(file, extension, ignoredNames));
                } else if (file.isFile() && file.getName().endsWith(extension)
                        && !ignoredNames.contains(file.getName())) {
                    featureFiles.add(file);
                }
            }
        }
        return featureFiles;
    }

    public static void concatenateFeatureFiles(List<File> featureFiles, String outputFilePath) {
        try (BufferedWriter writer = new BufferedWriter(new FileWriter(outputFilePath))) {
            for (File featureFile : featureFiles) {
                List<String> lines = Files.readAllLines(Paths.get(featureFile.getAbsolutePath()));
                for (String line : lines) {
                    writer.write(line);
                    writer.newLine();
                }
                writer.newLine();
            }
        } catch (IOException e) {
            e.printStackTrace();
        }
    }

    private static void scanToFindAndConcatenateFilesWithExtension(String startDirectoryPath,
                                                                   String fileExtension,
                                                                   String outputFilePath,
                                                                   List<String> ignoredNames) {
        File startDirectory = new File(startDirectoryPath);
        List<File> files = findFilesWithExtension(startDirectory, fileExtension, ignoredNames);
        concatenateFeatureFiles(files, outputFilePath);
        System.out.println("Files with extension " + fileExtension + " found and concatenated to: " + outputFilePath);
    }

    public void genAiWriteScenarioTest() throws IOException {
        List<String> fileNamesToIgnore = new ArrayList<>();
        fileNamesToIgnore.add("SshStepDefs.java");
        fileNamesToIgnore.add("MqStepDefs.java");
        fileNamesToIgnore.add("BackOfficeStepDefs.java");
        fileNamesToIgnore.add("CddStepDefs.java");
        fileNamesToIgnore.add("ScenarioManagerStepDefs.java");
        fileNamesToIgnore.add("WorkflowConfiguratorStepDefs.java");
        fileNamesToIgnore.add("ApplicationBuilderStepDefs.java");
        //szukam wszystkich jakie istnieją stepow
        String outputStepsFilesPath =
                "./testFiles/forGenAiPurposes/featureFilesCreation/stepDefinitionsFilesConcatenated.txt";
        String outputExampleFeatureFilesPath =
                "./testFiles/forGenAiPurposes/featureFilesCreation/exampleFeatureFilesConcatenated.txt";
        scanToFindAndConcatenateFilesWithExtension(
                "./src/test/java/com/netreveal/glue",
                ".java",
                outputStepsFilesPath, fileNamesToIgnore);

        //szukam przykladowych scenariuszy aby pokazac jak sie je tworzy i co jest istotne
        scanToFindAndConcatenateFilesWithExtension(
                "./src/test/resources/features/projectSpecific/ispT3Project/branch_FR_IMI_CIB/"
                        + "05_workflows/01_SanctionsPepWorkflows/02_CaseWorkflows/02_imiCib",
                ".feature",
                outputExampleFeatureFilesPath, fileNamesToIgnore);


        String concatenatedSteps = testDataHandler.readLocalFile(outputStepsFilesPath);
        String concatenatedExampleFeatureFiles = testDataHandler.readLocalFile(outputExampleFeatureFilesPath);
        String docContent = docOperations.extractFullTextFromPDF(
                "/Users/bartosz.galazka/Library/CloudStorage/OneDrive-SymphonyAI/repos/GenAIspace"
                        + "/DEL-07 Workflow Specification  48-54 2.4 HO CASES.pdf");
        String contextMessage = "You are an assistant who helps me create new "
                + " cucumber feature files based on documentation that I will give you. This is documentation:"
                + docContent
                + ". Additionally I give you all steps definitions. You can use only them! "
                + " The steps definitions are here: " + concatenatedSteps
                + " Here you have other scenarios that already exist. Please use them as reference. "
                + " You can find them here: " + concatenatedExampleFeatureFiles
                + " Please try to use only steps that ends with 'on <pagename> Page' "
                + " - use other ones only if necessary. Ignore actions desribed as 'automated' in doc "
                + "- just remember them - I will ask you for them in due time.";
        System.out.println(docContent);

        String messageToGetListOfWorkflowActionsFromDoc =
                "Please, give me all Case Workflow action names from the table"
                        + "in this format: "
                        + "name1,name2,name3,name4. "
                        + " I need raw data without your comments or introduction to catch your response "
                        + " and put it in variable. Ignore automated actions. ";

        String messageToGetListOfAutomatedWorkflowActionsFromDoc =
                "Please, give me all Case Workflow automated action names from the table as an raw outcome "
                        + "(any additional comments) in this format: "
                        + "AUTOMATED ACTIONS: <name1>(Page: <documentationPageNumber>),<name2>(Page: <documentationPageNumber>) etc."
                        + " I need raw data without your comments or introduction to catch your response "
                        + " and put it in variable. "
                        + " If you find automated action, do not take into account its not automated version.";

        String namesResponse = sendMessageToGenAIAndGetResponse(contextMessage,
                messageToGetListOfWorkflowActionsFromDoc);
        String[] returnedNamesList = namesResponse.split(",");

        namesResponse = sendMessageToGenAIAndGetResponse(contextMessage,
                messageToGetListOfAutomatedWorkflowActionsFromDoc);
        String outputPathForAutomatedActionNames = "./testFiles/forGenAiPurposes/featureFilesCreation";
        testDataHandler.createNewFile(outputPathForAutomatedActionNames,
                "ignoredAutomatedWorkflowActions.txt", namesResponse);

        for (String actionName : returnedNamesList) {
            String userMessageToGenerateCaseWorkflowScenario =
                    "Please create for me feature file with '" + actionName + "' action according to doc. "
                            + " Please do not provide any additional info in your response. I want to catch your response and save to new "
                            + " feature file directly. "
                            + " In 1 line, please add file name accoriding to this schema: "
                            + " <Number of action in doc table>_<actionName>.feature"
                            + " If the number is a single digit, add '0' as a prefix."
                            + "E.g. '1 Action Name' should appear as '01_ActionName'"
                            + " In 2 line in file is just mvn command and it should be commented. "
                            + " In 3 line, please add commented information: 'Generated by GenAI integrated with AutoTest Framework (B.Galazka - Poznan)'"
                            + " Do not mark your response as code block etc. I do not need additional chars in your response.";

            String fullGenAiResponse = sendMessageToGenAIAndGetResponse(contextMessage,
                    userMessageToGenerateCaseWorkflowScenario);
            System.out.println(" ----- THIS IS GenAI Response: -----\n" + fullGenAiResponse);
            System.out.println(" ----- END OF GenAI Response: -----\n");

            String[] actionFeatureNameLineAndRemainingResponse =
                    testDataHandler.getLineAndRemoveItFromString(fullGenAiResponse, 0);
            String actionFeatureName = actionFeatureNameLineAndRemainingResponse[0];
            String remainingGenAiResponse = actionFeatureNameLineAndRemainingResponse[1];
            String pathToSaveFeatureFile = "./src/test/resources/features/projectSpecific/ispT3Project/"
                    + "branch_HO/05_workflows/01_SanctionsPepWorkflows/02_CaseWorkflows";

            testDataHandler.createNewFile(pathToSaveFeatureFile, actionFeatureName, remainingGenAiResponse);
        }
    }

}
