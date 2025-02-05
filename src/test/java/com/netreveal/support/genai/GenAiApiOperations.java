package com.netreveal.support.genai;

import com.azure.ai.openai.OpenAIClient;
import com.azure.ai.openai.OpenAIClientBuilder;
import com.azure.ai.openai.models.*;
import com.azure.core.credential.KeyCredential;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;

import java.util.ArrayList;
import java.util.List;

public class GenAiApiOperations {
    private final Logger logger = LogManager.getLogger();
    private final String azureOpenaiEndpoint = "https://test-apim-eastus2.azure-api.net/openai-test/";
    private final KeyCredential azureOpenaiKey = new KeyCredential("8130bb9a0b73466ab2c4e03d4c8e5901");
    private final String azureOpenaiEndpoint4o = "https://sail-prod-wb-cd-apim.azure-api.net/";
    private final KeyCredential azureOpenaiKey4o = new KeyCredential("370616a41f1647a18eda5ab763b0d1da");
    private final String modelId = "gpt-4o";
    private final OpenAIClient client;
    private static GenAiApiOperations genAiApiOperations;

    private GenAiApiOperations() {
        client = new OpenAIClientBuilder().endpoint(azureOpenaiEndpoint4o)
                .credential(azureOpenaiKey4o)
                .buildClient();
    }

    public static GenAiApiOperations getGenAiApiOperations() {
        if (genAiApiOperations == null) {
            genAiApiOperations = new GenAiApiOperations();
        }
        return genAiApiOperations;
    }

    public String sendMessage(String message, String systemMessage) {
        List<ChatRequestMessage> chatMessages = new ArrayList<>();
        chatMessages.add(new ChatRequestSystemMessage(systemMessage));
        chatMessages.add(new ChatRequestUserMessage(message));

        ChatCompletionsOptions options = new ChatCompletionsOptions(chatMessages);
        ChatCompletions chatCompletions = client.getChatCompletions(modelId, options);

        return chatCompletions.getChoices().get(0).getMessage().getContent();
    }


    public String sendMessage(String message) {
        List<ChatRequestMessage> chatMessages = new ArrayList<>();
        chatMessages.add(new ChatRequestUserMessage(message));
        chatMessages.add(new ChatRequestSystemMessage("You are an AI software test engineer in test"));

        ChatCompletionsOptions options = new ChatCompletionsOptions(chatMessages);
        ChatCompletions chatCompletions = client.getChatCompletions(modelId, options);

        return chatCompletions.getChoices().get(0).getMessage().getContent();
    }
}
