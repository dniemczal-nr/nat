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
import com.netreveal.support.genAI.chatProviders.GenAiChatProvider;
import com.netreveal.support.genAI.chatProviders.OpenAiProvider;
import com.netreveal.support.genAI.chatCooperationStrategies.JustLogFullMessageStrategy;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;

import java.io.*;
import java.lang.reflect.Type;
import java.util.ArrayList;
import java.util.List;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.atomic.AtomicInteger;

/**
 * This class represents a SAI genAI chat assistant which you can use for your automation purposes.
 * Use {@link #getNewInstance} to create new instance of GenAiChat at the beginning of your cooperation with the instance.
 * Then you have to set context using {@link #setChatNewContextOrHistoryFilePath}
 * Once you do it and models configs are proper, just use {@link #sendMessageAndGetResponse}
 *
 * @author Bartosz Galazka (Poznan Office)
 */
public class GenAiChat {
    private static final Logger logger = LogManager.getLogger();
    private static final ConcurrentHashMap<String, GenAiChat> instances = new ConcurrentHashMap<>();
    private static final AtomicInteger idCounter = new AtomicInteger();
    private String currentChatContext;
    private String currentChatHistoryFilePath;

    private final String id;
    Utils utils = new Utils();
    private static GenAiChatProvider genAiChatProvider;

    public void setCurrentChatContext(String currentChatContext) {
        this.currentChatContext = currentChatContext;
    }

    public void setCurrentChatHistoryFilePath(String currentChatHistoryFilePath) {
        this.currentChatHistoryFilePath = currentChatHistoryFilePath;
    }

    /**
     * Set context for your chat instance. You can change it anytime you need in your process,
     * but it is better to set just once at the beginning of your process. If you want
     * to do something in new context it is better to create a new instance of GenAiChat with new
     * context.
     *
     * @param chatNewContext      new context for the chat. Will be ignored if you set properly second parameter.
     * @param chatHistoryFilePath This path should be relative to your project directory.
     *                            e.g. "./testFiles/forGenAiPurposes/chatHistory/chatHistory.txt"
     */
    public void setChatNewContextOrHistoryFilePath(String chatNewContext, String chatHistoryFilePath) {
        setCurrentChatContext(chatNewContext);
        setCurrentChatHistoryFilePath(chatHistoryFilePath);
        genAiChatProvider.setHistoryFileOrUseNewContext(chatHistoryFilePath, chatNewContext);
    }

    /**
     * You can change the chat provider anytime you need in your process,
     * and the new model will operate on the same data as the previous
     * one within this GenAiChat object.
     */
    public static void setGenAiChatProvider(String genAiChatProviderName, String configFilePath) {
        switch (genAiChatProviderName) {
            case "OPENAI":
                GenAiChatProvider.setFactory(new OpenAiProvider.Factory());
                genAiChatProvider = GenAiChatProvider.getNewInstance(configFilePath);
                break;
            default:
                throw new IllegalArgumentException("Unsupported provider type");
        }
    }

    private GenAiChat(String id) {
        this.id = id;
    }

    public static GenAiChat getNewInstance(String chatProviderName, String configFilePath) {
        setGenAiChatProvider(chatProviderName, configFilePath);
        String newId = "instance-" + idCounter.incrementAndGet();
        GenAiChat instance = new GenAiChat(newId);
        instances.put(newId, instance);
        return instance;
    }

    public static GenAiChat getInstanceById(String id) {
        return instances.get(id);
    }

    private static TestDataHandler testDataHandler = TestDataHandler.getInstance();

    //public void chatABit(String contextMessage,
    //                     String startMessage,
    //                     String chatHistoryFileName,
    //                     String configFilePath) {
    //    String userMessageForChatIsReadyFlag = "ss\n";
    //    String communicationFilePath = "./saySomethingToGenAI.txt";
    //    createFileIfNotExists(communicationFilePath);
    //    testDataHandler.createNewFile(communicationFilePath, startMessage);

    //    File chatHistoryFile = new File("./testFiles/forGenAiPurposes/chatHistory"
    //            + File.separator + chatHistoryFileName);

    //    GenAiChatProvider.setFactory(new OpenAiProvider.Factory());
    //    genAiChatProvider = GenAiChatProvider.getNewInstance(configFilePath);
    //    genAiChatProvider.setHistoryFileOrUseNewContext(chatHistoryFile.getPath(), contextMessage);
    //    DocsOperationsServer docsOperationsServer = new DocsOperationsServer();
    //    //docsOperationsServer.runServer();
    //    logger.info("Start your chat with genAI. Type 'exit' to finish.");
    //    JustLogFullMessageStrategy strategyToLogUserMessage = new JustLogFullMessageStrategy();

    //    String userMessage;
    //    do {
    //        userMessage = scanForContentAndFlushFileWhenReady(communicationFilePath, userMessageForChatIsReadyFlag);
    //        if (userMessage != null && !"exit".equalsIgnoreCase(userMessage)) {
    //            strategyToLogUserMessage.processMessage(userMessage, "user");
    //            String chatResponse = genAiChatProvider.sendMessageAndGetResponse(userMessage);
    //            strategy.processMessage(chatResponse, "assistant");
    //            removeMessageFromFile(communicationFilePath);
    //        } else {
    //            genAiChatProvider.saveChatMessagesToFile(chatHistoryFile.getPath());
    //            logger.info("Chat session ended. Chat history is saved to file : " + chatHistoryFile.getPath());
    //            break;
    //        }
    //    }
    //    while (!"exit".equalsIgnoreCase(userMessage));
    //}

    /**
     * This method allows you to send your message to chat and get its response. You will
     * talk within a context that you have just set up using
     * {@link #setChatNewContextOrHistoryFilePath} - so far there is no mechanism
     * to warn you about too big context, so use this method again
     * to set up new context or start to write new history file.
     */

    public String sendMessageAndGetResponse(String userMessage) {
        String chatResponse = null;
        if (userMessage != null) {
            chatResponse = genAiChatProvider.sendMessageAndGetResponse(userMessage);
        } else {
            logger.warn("sendMessageAndGetResponse() -> User message for chat is NULL");
        }
        return chatResponse;
    }

    /**
     * This method gives you the ability to keep your conversation "real-time".
     * So far the way to communicate with chat is txt file. It will be developed for better experience.
     */
    public void startRealTimeChat() {
        String userMessageForChatIsReadyFlag = "ss\n";
        String communicationFilePath = "./saySomethingToGenAI.txt";
        createFileIfNotExists(communicationFilePath);
        testDataHandler.createNewFile(communicationFilePath, "");
        logger.info("Start your chat with genAI. Type 'exit' to finish.");
        JustLogFullMessageStrategy strategyToLogUserMessage = new JustLogFullMessageStrategy();

        String userMessage;
        do {
            userMessage = scanForContentAndFlushFileWhenReady(communicationFilePath, userMessageForChatIsReadyFlag);
            if (userMessage != null && !"exit".equalsIgnoreCase(userMessage)) {
                strategyToLogUserMessage.processMessage(userMessage, "user");
                String chatResponse
                        = sendMessageAndGetResponse(userMessage);
                strategyToLogUserMessage.processMessage(chatResponse, "assistant");
                removeMessageFromFile(communicationFilePath);
            } else {
                genAiChatProvider.saveChatMessagesToFile(currentChatHistoryFilePath);
                logger.info("Chat session ended. Chat history is saved to file : " + currentChatHistoryFilePath);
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
