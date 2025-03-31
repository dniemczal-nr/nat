package com.netreveal.support.genAI;

import com.netreveal.support.genAI.chatCooperationStrategies.ChatCooperationStrategy;

/**
 * For now not used, but can be used in the future.
 * @author Bartosz Galazka (Poznan Office)
 */
public interface ChatCommunicationInterface {
    void sendToChat(String message);

    String receiveFromChat();

    public void setResponseStrategy(ChatCooperationStrategy strategy);
}