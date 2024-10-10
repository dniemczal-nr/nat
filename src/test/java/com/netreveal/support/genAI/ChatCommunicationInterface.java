package com.netreveal.support.genAI;

public interface ChatCommunicationInterface {
    void sendToChat(String message);

    String receiveFromChat();

    public void setStrategy(ChatResponseProcessingStrategy strategy);


}
