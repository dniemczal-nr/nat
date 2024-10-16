package com.netreveal.support.genAI;

public class JustLogFullResponseStrategy implements ChatResponseProcessingStrategy {

    @Override
    public void processResponse(String chatResponse) {
        System.out.println(chatResponse);
    }
}
