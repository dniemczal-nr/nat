package com.netreveal.support.genAI;

import com.netreveal.support.genAI.processMessageStrategies.ChatMessageProcessingStrategy;

public interface ChatCommunicationInterface {
    void sendToChat(String message);

    String receiveFromChat();

    public void setResponseStrategy(ChatMessageProcessingStrategy strategy);


}
