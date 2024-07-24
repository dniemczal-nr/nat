package com.netreveal.glue;

import com.netreveal.support.*;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;

import java.io.IOException;
import java.util.List;

import static com.google.common.truth.Truth.assertWithMessage;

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

    @When("I send xml RT MT messages via REST API from file {string} and store Response Info")
    public void iSendXmlRtMtMessagesViaRestApiFromFileAndStoreResponseInfo(String messagesFileName) throws IOException {
        RestApiOperations restApiOperations = RestApiOperations.initRestApiOperations();
        restApiOperations.sendRtMtMessagesFileViaRestAndStoreResponseInfo(messagesFileName);
    }

    @Then("I assert that response to RT messages sent is as expected")
    public void iAssertThatResponseToRtMessagesSentIsAsExpected() {
        scenarioDataContainer = ScenarioDataContainer.getInstance();
        TestDataHandler testDataHandler = TestDataHandler.getInstance();
        List<String> result = testDataHandler.isApiResponseOfProcessedRtMessagesAsExpected(
                scenarioDataContainer.getMapOfMaps("rtMessagesDataFromFile"),
                scenarioDataContainer.getMapOfMaps("responseInfo"));
        assertWithMessage(result.get(0)).that(result.get(1)).contains("true");
    }
}