package com.netreveal.glue;

import com.netreveal.support.*;
import io.cucumber.java.en.When;

public class RestApiStepDefs {
    private ScenarioDataContainer scenarioDataContainer;
    private TerminalCommandExecutor terminalCommandExecutor;

    @When("I run script that sends messages from file {string} on {string} testing environment via REST API"
            + "to generate new Real Time Alerts")
    public void iRunScriptThatSendsMessagesFromFileOnTestEnvViaRestApiToGenerateNewRealTimeAlerts(
            String messagesFile,
            String testingEnvironment) {
        TerminalCommandExecutor terminalCommandExecutor = TerminalCommandExecutor.initTerminalCommandExecutor();
        terminalCommandExecutor.runCommand("cmd.exe /c (cd testFiles/externalScripts) "
                + "&& (zurich_send_messages_via_rest.sh " + testingEnvironment + " " + messagesFile + ")");
    }

    @When("I send xml RT messages via REST API from file {string} and store Response Info")
    public void iSendXmlRtMessagesViaRestApiFromFileAndStoreResponseInfo(String messagesFileName) {
        RestApiOperations restApiOperations = RestApiOperations.initRestApiOperations();
        restApiOperations.sendRtMessagesFileViaRestAndStoreResponseInfo(messagesFileName);
    }
}