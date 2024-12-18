package com.netreveal.support.genAI.processMessageStrategies;

import com.netreveal.support.Utils;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;

public interface ChatMessageProcessingStrategy {
    static final Logger logger = LogManager.getLogger();
    static final Utils utils = new Utils();

    public void processMessage(String chatMessage, String role);
}
