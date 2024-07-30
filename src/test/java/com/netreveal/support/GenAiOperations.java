package com.netreveal.support;


import com.azure.ai.openai.OpenAIClient;
import com.azure.ai.openai.OpenAIClientBuilder;
import com.azure.ai.openai.models.*;
import com.azure.core.credential.AzureKeyCredential;


import com.netreveal.pages.CommonNetRevealPage;


import java.io.IOException;
import java.util.ArrayList;
import java.util.List;


public class GenAiOperations extends CommonNetRevealPage<GenAiOperations> {

    public static GenAiOperations initGenAiOperations() {
        return new GenAiOperations().get();
    }

    private static TestDataHandler testDataHandler = TestDataHandler.getInstance();

    private static final String API_URL = "https://test-apim-eastus2.azure-api.net/openai-test/";
    private static final String API_KEY = "8130bb9a0b73466ab2c4e03d4c8e5901";

    public static void runTest() throws IOException {
        String prompt = "Hello, how are you?";
        String response = getAIResponse(prompt);
        System.out.println("AI Response: " + response);
    }

    public static String getAIResponse(String prompt) throws IOException {
        OpenAIClient client = new OpenAIClientBuilder()
                .credential(new AzureKeyCredential("370616a41f1647a18eda5ab763b0d1da"))
                .endpoint("https://sail-prod-wb-cd-apim.azure-api.net")
                .buildClient();

        String docContent = testDataHandler.extractTextFromPDF("./GenAIspace/DEL-07 Workflow Specification 90 113.pdf");

        List<ChatRequestMessage> chatMessages = new ArrayList<>();
        chatMessages.add(new ChatRequestSystemMessage("You are assistant that helps me create new "
                + "cucumber feature files based on documentation that I will give you. This is documentation:"
                + docContent));
        chatMessages.add(new ChatRequestUserMessage(
                "How do u understand the doc, what it is about? What is 2.6 chapter about"));
        ChatCompletions chatCompletions = client.getChatCompletions("gpt-4o",
                new ChatCompletionsOptions(chatMessages));

        System.out.printf("Model ID=%s is created at %s.%n", chatCompletions.getId(), chatCompletions.getCreatedAt());
        for (ChatChoice choice : chatCompletions.getChoices()) {
            ChatResponseMessage message = choice.getMessage();
            System.out.printf("Index: %d, Chat Role: %s.%n", choice.getIndex(), message.getRole());
            System.out.println("Message:");
            System.out.println(message.getContent());
        }

        return "";
    }
}
