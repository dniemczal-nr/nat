package com.netreveal.support.genAI.chatProviders;

import com.azure.ai.openai.OpenAIClient;
import com.azure.ai.openai.OpenAIClientBuilder;
import com.azure.ai.openai.models.*;
import com.azure.core.credential.AzureKeyCredential;
import com.google.gson.Gson;
import com.google.gson.GsonBuilder;
import com.google.gson.reflect.TypeToken;
import com.netreveal.support.genAI.chatConfig.GenAiConfig;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;

import java.io.File;
import java.io.FileReader;
import java.io.FileWriter;
import java.io.IOException;
import java.lang.reflect.Type;
import java.util.ArrayList;
import java.util.List;


public class OpenAiProvider extends GenAiChatProvider {
    private static final Logger logger = LogManager.getLogger();
    private ChatCompletionsOptions options;
    private List<ChatRequestMessage> chatMessages;
    private String contextMessage;
    private GenAiConfig genAiConfig;

    private String model;


    public OpenAiProvider(String configFilePath) {
        genAiConfig = GenAiConfig.getGenAiConfig(configFilePath);
        model = genAiConfig.getModel("gpt-4o");
    }

    public void switchToOtherModel(String modelName) {
        this.model = modelName;
    }

    public void setUserMessage() {
    }

    public void sendMessageAndGetResponse(String userMessage) {
        // Wysłanie wiadomości do modelu i odebranie odpowiedzi
        setChatOptions();
        OpenAIClient client = getOpenAIClient();
        ChatCompletions chatCompletions = client.getChatCompletions(model, options);
        StringBuilder responseBuilder = new StringBuilder();
        for (ChatChoice choice : chatCompletions.getChoices()) {
            ChatResponseMessage message = choice.getMessage();
            responseBuilder.append(message.getContent());
            responseBuilder.append(System.lineSeparator());
        }
        String chatResponse = responseBuilder.toString();
        chatMessages.add(new ChatRequestAssistantMessage(chatResponse));
    }

    private void setChatOptions() {
        this.options = new ChatCompletionsOptions(chatMessages);
        double temperature = genAiConfig.getTemperature(0.7);
        options.setTemperature(temperature);
        int maxTokens = genAiConfig.getMaxTokens(10000);
        options.setMaxTokens(maxTokens);
        double topP = genAiConfig.getTopP(1);
        options.setTopP(topP);
        double frequencyPenalty = genAiConfig.getFrequencyPenalty(0);
        options.setFrequencyPenalty(frequencyPenalty);
        double presencePenalty = genAiConfig.getPresencePenalty(0);
        options.setPresencePenalty(presencePenalty);
    }

    private OpenAIClient getOpenAIClient() {
        return new OpenAIClientBuilder()
                .credential(new AzureKeyCredential(genAiConfig.getAzureApiKeyCredential(model)))
                .endpoint(genAiConfig.getAzureApiEndpointCredential(model))
                .buildClient();
    }

    public List<ChatRequestMessage> loadChatMessagesFromFile(String filePath) {
        Gson gson = new Gson();
        Type chatMessagesType = new TypeToken<List<ChatRequestMessage>>() {
        }.getType();

        try (FileReader reader = new FileReader(filePath)) {
            return gson.fromJson(reader, chatMessagesType);
        } catch (IOException e) {
            logger.error("File reading ERROR: " + e.getMessage());
            return null;
        }
    }

    public void saveChatMessagesToFile(List<ChatRequestMessage> chatMessages, String filePath) {
        Gson gson = new GsonBuilder().setPrettyPrinting().create();

        try (FileWriter writer = new FileWriter(filePath)) {
            gson.toJson(chatMessages, writer);
            System.out.println("Zapisano chatMessages do pliku: " + filePath);
        } catch (IOException e) {
            System.err.println("Błąd podczas zapisywania do pliku: " + e.getMessage());
        }
    }

    private void setHistoryFile(String chatHistoryFileName) {
        File chatHistoryFile = new File("./testFiles/forGenAiPurposes/chatHistory"
                + File.separator + chatHistoryFileName);
        List<ChatRequestMessage> chatMessages;
        if (chatHistoryFile.exists()) {
            chatMessages = loadChatMessagesFromFile(chatHistoryFile.getPath());
            logger.info(
                    "You've resumed the conversation from chat history file '"
                            + chatHistoryFile.getPath()
                            + "', so the context you provided is ignored.");
        } else {
            chatMessages = new ArrayList<>();
            chatMessages.add(new ChatRequestSystemMessage(contextMessage));
        }
    }

}
