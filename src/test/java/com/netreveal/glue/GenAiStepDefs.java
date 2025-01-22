package com.netreveal.glue;

import com.netreveal.support.*;
import com.netreveal.support.genAI.GenAiChat;
import com.netreveal.support.genAI.GenAiOperations;

import io.cucumber.java.en.When;

import java.io.IOException;

public class GenAiStepDefs {
    private ScenarioDataContainer scenarioDataContainer;
    private TerminalCommandExecutor terminalCommandExecutor;
    private GenAiOperations genAiOperations;
    private GenAiChat genAiRealTimeChat;

    @When("I test genAI to generate Case Workflow auto test scenarios from chapter 2.4")
    public void iSetSessionWithGenAi() throws IOException {
        genAiOperations = GenAiOperations.getInstance();
        //genAiOperations.genAiWriteScenarioTest();
        //String contextMessage = "You are a helpful assistant.";
        genAiOperations.justTest();
        //genAiRealTimeChat.chatWithGenAi(contextMessage, );
    }

    @When("I test genAI to operate on txt")
    public void iTest() throws IOException {
        genAiOperations = GenAiOperations.getInstance();
        //genAiOperations.justTest();
        genAiOperations.interpretChecksConditionsAndAddItToTxt();
    }

    @When("I ")
    public void itesttt() throws IOException {
        genAiOperations = GenAiOperations.getInstance();
        //genAiOperations.justTest();
        genAiOperations.interpretChecksConditionsAndAddItToTxt();
    }
}