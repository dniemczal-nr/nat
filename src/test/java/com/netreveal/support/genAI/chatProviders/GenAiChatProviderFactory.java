package com.netreveal.support.genAI.chatProviders;

/**
 * @author Bartosz Galazka (Poznan Office)
 */
public interface GenAiChatProviderFactory {
    GenAiChatProvider getNewInstance(String configFilePath, String id);
}
