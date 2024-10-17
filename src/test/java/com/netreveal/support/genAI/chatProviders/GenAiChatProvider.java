package com.netreveal.support.genAI.chatProviders;

import com.netreveal.support.genAI.chatConfig.GenAiConfig;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;

import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.atomic.AtomicInteger;

public abstract class GenAiChatProvider {
    protected static final Logger logger = LogManager.getLogger();
    String instanceName;
    private final String id;
    private static final AtomicInteger idCounter = new AtomicInteger();
    private static GenAiChatProviderFactory factory;

    protected GenAiConfig genAiConfig;
    String model;
    String contextMessage;
    private static final ConcurrentHashMap<String, GenAiChatProvider> instances = new ConcurrentHashMap<>();

    public static void setFactory(GenAiChatProviderFactory newFactory) {
        factory = newFactory;
    }

    public static GenAiChatProvider getNewInstance(String configFilePath) {
        if (factory == null) {
            throw new IllegalStateException("Factory not set");
        }
        String newId = "instance-" + idCounter.incrementAndGet();
        GenAiChatProvider instance = factory.getNewInstance(configFilePath, newId);
        instances.put(newId, instance);
        return instance;
    }

    protected GenAiChatProvider(String configFilePath, String id) {
        this.id = id;
        genAiConfig = GenAiConfig.getGenAiConfig(configFilePath);
        model = genAiConfig.getModel("gpt-4o");
    }

    protected static String generateNewId() {
        return "instance-" + idCounter.incrementAndGet();
    }

    public String getId() {
        return id;
    }

    public abstract String sendMessageAndGetResponse(String userMessage, String contextMessage);

    public abstract void setHistoryFile(String chatHistoryFilePath);

    public abstract void saveChatMessagesToFile(String outputFilePath);

    public abstract void switchToOtherModel(String modelName);
}
