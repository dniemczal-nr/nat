package com.netreveal.support.genAI.chatCooperationStrategies;

import com.netreveal.support.Utils;
import com.netreveal.support.genAI.GenAiChat;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;

/**
 * @author Bartosz Galazka (Poznan Office)
 */
public class ChatCooperationStrategy {
    static final Logger logger = LogManager.getLogger();
    static final Utils utils = new Utils();
    GenAiChat genAiChat = null;

    public void setGenAiChat(GenAiChat genAiChat) {
        this.genAiChat = genAiChat;
    }

    public void processMessage(String chatMessage, String role) {
    }
}
