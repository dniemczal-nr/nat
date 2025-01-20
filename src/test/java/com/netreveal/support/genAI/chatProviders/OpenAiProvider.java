package com.netreveal.support.genAI.chatProviders;

import com.azure.ai.openai.OpenAIClient;
import com.azure.ai.openai.OpenAIClientBuilder;
import com.azure.ai.openai.models.*;
import com.azure.core.credential.AzureKeyCredential;
import com.google.gson.Gson;
import com.google.gson.GsonBuilder;
import com.google.gson.reflect.TypeToken;

import java.io.File;
import java.io.FileReader;
import java.io.FileWriter;
import java.io.IOException;
import java.lang.reflect.Type;
import java.util.ArrayList;
import java.util.List;
import java.util.concurrent.atomic.AtomicInteger;

/**
 * @author Bartosz Galazka (Poznan Office)
 */
public class OpenAiProvider extends GenAiChatProvider {
    private ChatCompletionsOptions options;
    private List<ChatRequestMessage> chatMessages;
    private static final AtomicInteger idCounter = new AtomicInteger();

    private OpenAiProvider(String configFilePath, String id) {
        super(configFilePath, id);
    }

    public static class Factory implements GenAiChatProviderFactory {
        @Override
        public OpenAiProvider getNewInstance(String configFilePath, String id) {
            return new OpenAiProvider(configFilePath, id);
        }
    }

    @Override
    public void switchToOtherModel(String modelName) {
        this.model = modelName;
    }

    @Override
    public String sendMessageAndGetResponse(String userMessage) {
        chatMessages.add(new ChatRequestUserMessage(userMessage));
        if (options == null) {
            setChatOptions();
        }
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
        return chatResponse;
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

    @Override
    public void saveChatMessagesToFile(String outputFilePath) {
        Gson gson = new GsonBuilder().setPrettyPrinting().create();
        try (FileWriter writer = new FileWriter(outputFilePath)) {
            gson.toJson(chatMessages, writer);
            System.out.println("ChatMessages saved to the file: " + outputFilePath);
        } catch (IOException e) {
            System.err.println("Saving ChatMessages to file ERROR : " + e.getMessage());
        }
    }

    /**
     * You can continue your previous chat conversation or set up a new context message.
     */
    public void setHistoryFileOrUseNewContext(String chatHistoryFilePath, String newContextMessage) {
        File chatHistoryFile = new File(chatHistoryFilePath);
        if (chatHistoryFile.exists()) {
            chatMessages = loadChatMessagesFromFile(chatHistoryFile.getPath());
            logger.info(
                    "You've resumed the conversation from chat history file '"
                            + chatHistoryFile.getPath()
                            + "', so the context you provided is ignored.");
        } else {
            chatMessages = new ArrayList<>();
            chatMessages.add(new ChatRequestSystemMessage(newContextMessage));
        }
    }

}
