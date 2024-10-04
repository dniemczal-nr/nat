package com.netreveal.glue;

import com.netreveal.support.*;
import com.netreveal.support.genAI.GenAiRealTimeChat;
import com.netreveal.support.genAI.GenAiOperations;
import io.cucumber.java.en.When;

import java.io.IOException;

public class GenAiStepDefs {
    private ScenarioDataContainer scenarioDataContainer;
    private TerminalCommandExecutor terminalCommandExecutor;

    private GenAiOperations genAiOperations;
    private GenAiRealTimeChat genAiRealTimeChat;

    @When("I test genAI")
    public void iSetSessionWithGenAi() throws IOException {
        genAiOperations = GenAiOperations.initGenAiOperations();
        genAiRealTimeChat = GenAiRealTimeChat.initGenAiChatAssistant();
        String contextMessage = "You are a helpful assistant.";
        genAiRealTimeChat.chatWithGenAi(contextMessage, );
        genAiOperations.createContextForGenAiToMakeItWorkflowScenariosGenerator();
    }
}