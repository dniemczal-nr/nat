package com.netreveal.support.genAI;

public class WorkWithChatAssistant {

    //czyli podejscie z konca wczoraj czata + strategy //zastanowic sie czy operations jako posrednik ma sens

    public void makeSomeNoiseTogether() {
        //GenAiRealTimeChat chatAssistant = new GenAiRealTimeChat();
        //GenAiOperations chatOperations = new GenAiOperations(chatAssistant);

        //Thread assistantThread = new Thread(new ChatAssistantRunnable(chatAssistant));
        //Thread operationsThread = new Thread(new ChatOperationsRunnable(chatOperations));

        //assistantThread.start();
        //operationsThread.start();
    }

    static class ChatAssistantRunnable implements Runnable {
        private GenAiRealTimeChat chatAssistant;

        public ChatAssistantRunnable(GenAiRealTimeChat chatAssistant) {
            this.chatAssistant = chatAssistant;
        }

        @Override
        public void run() {
            //chatAssistant.chatWithGenAi();
        }
    }

    static class ChatOperationsRunnable implements Runnable {
        private GenAiOperations chatOperations;

        public ChatOperationsRunnable(GenAiOperations chatOperations) {
            this.chatOperations = chatOperations;
        }

        @Override
        public void run() {
            // logika operacji
        }
    }
}
