package com.netreveal.support.genAI;

import com.azure.ai.openai.OpenAIClient;
import com.azure.ai.openai.OpenAIClientBuilder;
import com.azure.ai.openai.models.*;
import com.azure.core.credential.AzureKeyCredential;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.TestDataHandler;

import java.io.*;
import java.nio.file.Files;
import java.nio.file.Paths;
import java.util.ArrayList;
import java.util.List;

public class GenAiOperations extends CommonNetRevealPage<GenAiOperations> {

    public GenAiOperations(GenAiRealTimeChat chatAssistant) {
        super();
    }
    public GenAiOperations(){}

    public static GenAiOperations initGenAiOperations() {
        return new GenAiOperations().get();
    }

    private static TestDataHandler testDataHandler = TestDataHandler.getInstance();

    private static final String API_URL = "https://test-apim-eastus2.azure-api.net/openai-test/";
    private static final String API_KEY = "8130bb9a0b73466ab2c4e03d4c8e5901";

    private ResponseProcessingStrategy strategy;
    // Konstruktor, w którym możemy ustawić domyślną strategię
    public GenAiOperations(ResponseProcessingStrategy strategy) {
        this.strategy = strategy;
    }

    // Ustawianie nowej strategii w trakcie działania programu
    public void setStrategy(ResponseProcessingStrategy strategy) {
        this.strategy = strategy;
    }

    // Przetwarzanie odpowiedzi przy użyciu aktualnej strategii
    public void processResponse(String response) {
        if (strategy != null) {
            strategy.processResponse(response);
        } else {
            System.out.println("No strategy set for processing the response.");
        }
    }

    public static void create3ContextForGenAiToMakeItWorkflowScenariosGenerator(String pdfChapterDocumentationPath,
                                                                                String referenceFeatureFilesPath,
                                                                                String pathToSaveGeneratedFeatureFiles
    ) throws IOException {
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
        String docContent = testDataHandler.extractTextFromPDF(pdfChapterDocumentationPath);
        String contextMessage = "You are assistant that helps me create new "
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

        String messageToGetListOfWorkflowActionsFromDoc =
                "Please, give me all Workflow action names from the table"
                        + "in this format: "
                        + "name1,name2,name3,name4. "
                        + " I need raw data without your comments or introduction to catch your response "
                        + " and put it in variable. "
                        + " Find these names carefully. They are in the table. Ignore automated actions! ";

        String messageToGetListOfAutomatedWorkflowActionsFromDoc =
                "Please, give me all Workflow automated action names from the table as an raw outcome "
                        + "(any additional comments) in this format: "
                        + " AUTOMATED ACTIONS: <name1>(Page: <documentationPageNumber>), <name2>(Page: <documentationPageNumber>) etc."
                        + " I need raw data without your comments or introduction to catch your response "
                        + " and put it in variable. "
                        + " If you find automated action, do not take into account its NOT automated version. "
                        + " Once you see automated action, type it just once.";

        String namesResponse = sendMessageToGenAIAndGetResponse(contextMessage,
                messageToGetListOfWorkflowActionsFromDoc);
        String[] returnedNamesList = namesResponse.split(",");

        namesResponse = sendMessageToGenAIAndGetResponse(contextMessage,
                messageToGetListOfAutomatedWorkflowActionsFromDoc);
        String outputPathForAutomatedActionNames = "./testFiles/forGenAiPurposes/featureFilesCreation";
        testDataHandler.createNewFile(outputPathForAutomatedActionNames,
                "ignoredAutomatedWorkflowActions.txt", namesResponse);

        for (String actionName : returnedNamesList) {
            String userMessageToGenerateWorkflowScenario =
                    "Please create for me feature file with '" + actionName + "' action according to doc. "
                            + " Please do not provide any additional info in your response. I want to catch your response and save to new "
                            + " feature file directly. "
                            + " In 1 line, please add file name accoriding to this schema: "
                            + " <Number of action in the column named #>_<actionName>.feature"
                            + " If the number is a single digit, add '0' as a prefix."
                            + "E.g. '1 Action Name' should appear as '01_ActionName'"
                            + " In 2 line in file is just mvn command and it should be commented. "
                            + " In 3 line, please add commented information: 'Generated by GenAI integrated with AutoTest Framework (B.Galazka - Poznan)'"
                            + " Do not mark your response as code block etc. I do not need additional chars in your response."
                            + "Keep the Gherkin code organized so that when it's pasted into a file, the columns remain aligned without the need for formatting.";

            String fullGenAiResponse = sendMessageToGenAIAndGetResponse(contextMessage,
                    userMessageToGenerateWorkflowScenario);
            System.out.println(" ----- THIS IS GenAI Response: -----\n" + fullGenAiResponse);
            System.out.println(" ----- END OF GenAI Response: -----\n");

            String[] actionFeatureNameLineAndRemainingResponse =
                    testDataHandler.getLineAndRemoveItFromString(fullGenAiResponse, 0);
            String actionFeatureName = actionFeatureNameLineAndRemainingResponse[0];
            String remainingGenAiResponse = actionFeatureNameLineAndRemainingResponse[1];
            testDataHandler.createNewFile(pathToSaveGeneratedFeatureFiles, actionFeatureName, remainingGenAiResponse);
        }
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
        String docContent = testDataHandler.extractTextFromPDF(pdfChapterDocumentationPath);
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
        options.setTemperature(0.2);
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


}
