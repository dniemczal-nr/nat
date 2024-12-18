package com.netreveal.support.genAI;

import com.azure.ai.openai.OpenAIClient;
import com.azure.ai.openai.OpenAIClientBuilder;
import com.azure.ai.openai.models.*;
import com.azure.core.credential.AzureKeyCredential;
import com.google.gson.Gson;
import com.google.gson.GsonBuilder;
import com.google.gson.reflect.TypeToken;
import com.netreveal.support.TestDataHandler;
import com.netreveal.support.Utils;
import com.netreveal.support.genAI.chatConfig.GenAiConfig;
import com.netreveal.support.genAI.chatProviders.GenAiChatProvider;
import com.netreveal.support.genAI.chatProviders.OpenAiProvider;
import com.netreveal.support.genAI.processMessageStrategies.ChatMessageProcessingStrategy;
import com.netreveal.support.genAI.processMessageStrategies.JustLogFullMessageStrategy;
import com.netreveal.support.genAI.support.DocsOperationsServer;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;

import java.io.*;
import java.lang.reflect.Type;
import java.util.ArrayList;
import java.util.List;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.atomic.AtomicInteger;

public class GenAiRealTimeChat implements ChatCommunicationInterface {
    private static final Logger logger = LogManager.getLogger();
    private static final ConcurrentHashMap<String, GenAiRealTimeChat> instances = new ConcurrentHashMap<>();
    private static final AtomicInteger idCounter = new AtomicInteger();
    private final String id;
    Utils utils = new Utils();

    private ChatMessageProcessingStrategy strategy;
    private GenAiChatProvider genAiChatProvider;

    @Override
    public void sendToChat(String message) {
    }

    @Override
    public String receiveFromChat() {
        return null;
    }

    @Override
    public void setResponseStrategy(ChatMessageProcessingStrategy strategy) {
        this.strategy = strategy;
    }

    public void setGenAiChatProvider(GenAiChatProvider genAiChatProvider) {
        this.genAiChatProvider = genAiChatProvider;
    }

    private GenAiRealTimeChat(String id) {
        this.id = id;
    }

    public static GenAiRealTimeChat getNewInstance() {
        String newId = "instance-" + idCounter.incrementAndGet();
        GenAiRealTimeChat instance = new GenAiRealTimeChat(newId);
        instances.put(newId, instance);
        return instance;
    }

    public static GenAiRealTimeChat getInstanceById(String id) {
        return instances.get(id);
    }

    private static TestDataHandler testDataHandler = TestDataHandler.getInstance();

    public void chatWithGenAi(String contextMessage,
                              String startMessage,
                              String chatHistoryFileName,
                              String configFilePath) {
        String userMessageForChatIsReadyFlag = "ss\n";
        String communicationFilePath = "./saySomethingToGenAI.txt";
        createFileIfNotExists(communicationFilePath);
        testDataHandler.createNewFile(communicationFilePath, startMessage);
        GenAiConfig genAiConfig = GenAiConfig.getGenAiConfig(configFilePath);

        String model = genAiConfig.getModel("claude-3-5-sonnet");

        //OpenAIClient client = new OpenAIClientBuilder()
        //        .credential(new AzureKeyCredential("370616a41f1647a18eda5ab763b0d1da"))
        //        .endpoint("https://sail-prod-wb-cd-apim.azure-api.net")
        //        .buildClient();

        OpenAIClient client = new OpenAIClientBuilder()
                .credential(new AzureKeyCredential("8130bb9a0b73466ab2c4e03d4c8e5901"))
                .endpoint("https://test-apim-eastus2.azure-api.net/openai-test/")
                .buildClient();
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

        logger.info("Start your chat with genAI. Type 'exit' to finish.");

        String userMessage;
        do {
            userMessage = scanForContentAndFlushFileWhenReady(communicationFilePath, userMessageForChatIsReadyFlag);
            if (userMessage != null && !"exit".equalsIgnoreCase(userMessage)) {
                System.out.println("You: " + userMessage);
                chatMessages.add(new ChatRequestUserMessage(userMessage));

                ChatCompletionsOptions options = new ChatCompletionsOptions(chatMessages);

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


                // Wysłanie wiadomości do modelu i odebranie odpowiedzi
                ChatCompletions chatCompletions = client.getChatCompletions(model, options);
                StringBuilder responseBuilder = new StringBuilder();

                for (ChatChoice choice : chatCompletions.getChoices()) {
                    ChatResponseMessage message = choice.getMessage();
                    responseBuilder.append(message.getContent());
                    responseBuilder.append(System.lineSeparator());
                }
                String chatResponse = responseBuilder.toString();
                chatMessages.add(new ChatRequestAssistantMessage(chatResponse));
                strategy.processMessage(chatResponse, "assistant");
                removeMessageFromFile(communicationFilePath);
            } else {
                saveChatMessagesToFile(chatMessages, chatHistoryFile.getPath());
                logger.info("Chat session ended. Chat history is saved to file : " + chatHistoryFile.getPath());
                break;
            }
        }
        while (!"exit".equalsIgnoreCase(userMessage));
    }

    public void chatABit(String contextMessage,
                         String startMessage,
                         String chatHistoryFileName,
                         String configFilePath) {
        String userMessageForChatIsReadyFlag = "ss\n";
        String communicationFilePath = "./saySomethingToGenAI.txt";
        createFileIfNotExists(communicationFilePath);
        testDataHandler.createNewFile(communicationFilePath, startMessage);

        File chatHistoryFile = new File("./testFiles/forGenAiPurposes/chatHistory"
                + File.separator + chatHistoryFileName);

        GenAiChatProvider.setFactory(new OpenAiProvider.Factory());
        genAiChatProvider = GenAiChatProvider.getNewInstance(configFilePath);
        genAiChatProvider.setHistoryFileOrUseNewContext(chatHistoryFile.getPath(), contextMessage);
        DocsOperationsServer docsOperationsServer = new DocsOperationsServer();
        //docsOperationsServer.runServer();
        logger.info("Start your chat with genAI. Type 'exit' to finish.");
        JustLogFullMessageStrategy strategyToLogUserMessage = new JustLogFullMessageStrategy();

        String userMessage;
        do {
            userMessage = scanForContentAndFlushFileWhenReady(communicationFilePath, userMessageForChatIsReadyFlag);
            if (userMessage != null && !"exit".equalsIgnoreCase(userMessage)) {
                strategyToLogUserMessage.processMessage(userMessage, "user");
                String chatResponse = genAiChatProvider.sendMessageAndGetResponse(userMessage);
                strategy.processMessage(chatResponse, "assistant");
                removeMessageFromFile(communicationFilePath);
            } else {
                genAiChatProvider.saveChatMessagesToFile(chatHistoryFile.getPath());
                logger.info("Chat session ended. Chat history is saved to file : " + chatHistoryFile.getPath());
                break;
            }
        }
        while (!"exit".equalsIgnoreCase(userMessage));
    }

    public void interpretCheckConditions(String contextMessage,
                         String startMessage,
                         String chatHistoryFileName,
                         String configFilePath) {
        String userMessageForChatIsReadyFlag = "ss\n";
        String communicationFilePath = "./saySomethingToGenAI.txt";
        createFileIfNotExists(communicationFilePath);
        testDataHandler.createNewFile(communicationFilePath, startMessage);

        File chatHistoryFile = new File("./testFiles/forGenAiPurposes/chatHistory"
                + File.separator + chatHistoryFileName);

        GenAiChatProvider.setFactory(new OpenAiProvider.Factory());
        genAiChatProvider = GenAiChatProvider.getNewInstance(configFilePath);
        genAiChatProvider.setHistoryFileOrUseNewContext(chatHistoryFile.getPath(), contextMessage);
        DocsOperationsServer docsOperationsServer = new DocsOperationsServer();
        //docsOperationsServer.runServer();
        logger.info("Start your chat with genAI. Type 'exit' to finish.");
        JustLogFullMessageStrategy strategyToLogUserMessage = new JustLogFullMessageStrategy();

        String userMessage;
        do {
            userMessage = scanForContentAndFlushFileWhenReady(communicationFilePath, userMessageForChatIsReadyFlag);
            if (userMessage != null && !"exit".equalsIgnoreCase(userMessage)) {
                strategyToLogUserMessage.processMessage(userMessage, "user");
                String chatResponse = genAiChatProvider.sendMessageAndGetResponse(userMessage);
                strategy.processMessage(chatResponse, "assistant");
                removeMessageFromFile(communicationFilePath);
            } else {
                genAiChatProvider.saveChatMessagesToFile(chatHistoryFile.getPath());
                logger.info("Chat session ended. Chat history is saved to file : " + chatHistoryFile.getPath());
                break;
            }
        }
        while (!"exit".equalsIgnoreCase(userMessage));
    }

    public void chatWithGenAiOld(String contextMessage,
                                 double temperature,
                                 String startMessage,
                                 String chatHistoryFileName) {
        String userMessageForChatIsReadyFlag = "ss\n";
        String filePath = "./saySomethingToGenAI.txt";
        createFileIfNotExists(filePath);
        testDataHandler.createNewFile(filePath, startMessage);
        // Inicjalizacja klienta OpenAI
        OpenAIClient client = new OpenAIClientBuilder()
                .credential(new AzureKeyCredential("370616a41f1647a18eda5ab763b0d1da"))
                .endpoint("https://sail-prod-wb-cd-apim.azure-api.net")
                .buildClient();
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

        System.out.println("Start your chat with genAI. Type 'exit' to finish.");

        while (true) {
            // Odczytaj wiadomość z pliku
            String userMessage = scanForContentAndFlushFileWhenReady(filePath, "ss\n");
            if (userMessage != null && !"exit".equalsIgnoreCase(userMessage)) {
                System.out.println("You: " + userMessage);

                // Dodaj wiadomość użytkownika do listy
                chatMessages.add(new ChatRequestUserMessage(userMessage));
                // Tworzenie opcji do wysłania zapytania
                ChatCompletionsOptions options = new ChatCompletionsOptions(chatMessages);
                options.setTemperature(temperature);
                // Wysłanie wiadomości do modelu i odebranie odpowiedzi
                ChatCompletions chatCompletions = client.getChatCompletions("gpt-4o", options);
                // Wyświetlenie odpowiedzi modelu
                StringBuilder responseBuilder = new StringBuilder();
                for (ChatChoice choice : chatCompletions.getChoices()) {
                    ChatResponseMessage message = choice.getMessage();
                    responseBuilder.append(message.getContent());
                    responseBuilder.append(System.lineSeparator());
                }
                String gptReply = responseBuilder.toString();
                System.out.println("GPT: " + gptReply);

                // Dodaj odpowiedź GPT do listy wiadomości
                chatMessages.add(new ChatRequestAssistantMessage(gptReply));

                // Usuń wiadomość z pliku po przetworzeniu
                removeMessageFromFile(filePath);
            } else {
                saveChatMessagesToFile(chatMessages, chatHistoryFile.getPath());
                System.out.println("Chat session ended. Chat history is saved to file : " + chatHistoryFile.getPath());
                break;
            }
        }
    }

    public static String scanForContentAndFlushFileWhenReady(String filePath, String threeCharReadyFlag) {
        String content = null;
        while (true) {
            content = testDataHandler.readLocalFile(filePath);
            if (content != null && content.length() > 3) {
                String contentReadyToGetAndFlushFlag = content.substring(content.length() - 3);
                if (contentReadyToGetAndFlushFlag.equalsIgnoreCase(threeCharReadyFlag)) {
                    content = content.replace(contentReadyToGetAndFlushFlag, "");
                    removeMessageFromFile(filePath);
                    break;
                }
            }
            try {
                Thread.sleep(1000);
            } catch (InterruptedException e) {
                Thread.currentThread().interrupt();
            }
        }
        return content;
    }

    private static void createFileIfNotExists(String filePath) {
        File file = new File(filePath);
        try {
            if (file.createNewFile()) {
                System.out.println("Plik " + filePath + " został utworzony.");
            }
        } catch (IOException e) {
            System.err.println("Błąd podczas tworzenia pliku: " + e.getMessage());
        }
    }

    private static void removeMessageFromFile(String filePath) {
        try (PrintWriter writer = new PrintWriter(new FileWriter(filePath, false))) { // Ustaw false, aby nadpisać plik
            // Nic nie zapisujemy, aby usunąć wiadomość
        } catch (IOException e) {
            System.err.println("Błąd usuwania wiadomości: " + e.getMessage());
        }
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
}
