package com.netreveal.support.genAI;

import com.netreveal.support.genAI.chatCooperationStrategies.ChatCooperationStrategy;

public interface ChatCommunicationInterface {
    void sendToChat(String message);

    String receiveFromChat();

    public void setResponseStrategy(ChatCooperationStrategy strategy);


}
