package com.netreveal.glue;

import com.netreveal.support.*;
import io.cucumber.java.en.When;

import java.io.IOException;

public class GenAiStepDefs {
    private ScenarioDataContainer scenarioDataContainer;
    private TerminalCommandExecutor terminalCommandExecutor;

    private GenAiOperations genAiOperations;

    @When("I test genAI")
    public void iSetSessionWithGenAi() throws IOException {
        genAiOperations = GenAiOperations.initGenAiOperations();
        String contextMessage = "You are a helpful assistant.";
        genAiOperations.realTimeGenAIChat(contextMessage, );
        genAiOperations.createContextForGenAiToMakeItWorkflowScenariosGenerator();
    }
}