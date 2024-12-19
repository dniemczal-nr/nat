package com.netreveal.support.genAI;

/**
 * probably to delete
 * @author Bartosz Galazka (Poznan Office)
 */
public class WorkWithChatAssistant {

    //czyli podejscie z konca wczoraj czata + strategy //zastanowic sie czy operations jako posrednik ma sens

    public void makeSomeNoiseTogether() {
        //GenAiChat chatAssistant = new GenAiChat();
        //GenAiOperations chatOperations = new GenAiOperations(chatAssistant);

        //Thread assistantThread = new Thread(new ChatAssistantRunnable(chatAssistant));
        //Thread operationsThread = new Thread(new ChatOperationsRunnable(chatOperations));

        //assistantThread.start();
        //operationsThread.start();
    }

    static class ChatAssistantRunnable implements Runnable {
        private GenAiChat chatAssistant;

        public ChatAssistantRunnable(GenAiChat chatAssistant) {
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
