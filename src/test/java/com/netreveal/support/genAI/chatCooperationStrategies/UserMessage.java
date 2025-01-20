package com.netreveal.support.genAI.chatCooperationStrategies;

/**
 * Class to represent user messages in the chat cooperation strategies.
 * You can write here new methods that will contcatenate prompts for chat and any values that you want work on with
 * chat.
 *
 * @author Bartosz Galazka (Poznan Office)
 */
public class UserMessage {

    static String fullTaskMessage;
    static String taskMessage;
    static String valueToAddToMessage;

    /**
     * In @param taskMessage you have to be descriptive it is your prompt to chat, e.g. please provide information:
     * - that @param valueToAddToMessage that you passed to do something with, is within special characters
     * - that response which you expect has to have no additional characters.
     * - etc.
     */
    public void setTaskMessageWhatToDoWithTheValue(String taskMessage, String valueToAddToMessage) {
        StringBuilder fullMessageBuilder = new StringBuilder();
        fullMessageBuilder.append(taskMessage).append(" ").append(valueToAddToMessage);
        fullTaskMessage = fullMessageBuilder.toString();
    }

    public String getFullTaskMessage() {
        return fullTaskMessage;
    }
}