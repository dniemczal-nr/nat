package com.netreveal.support.genAI.chatProviders;

public interface GenAiChatProviderFactory {
    GenAiChatProvider getNewInstance(String configFilePath, String id);
}
