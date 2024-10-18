package com.netreveal.support.genAI;

import com.netreveal.support.Utils;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;

public interface ChatResponseProcessingStrategy {
    static final Logger logger = LogManager.getLogger();
    static final Utils utils = new Utils();

    public void processResponse(String chatResponse);
}
