package com.netreveal.glue;

import com.netreveal.support.*;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;
import org.testng.Assert;

import java.util.List;
import java.util.stream.Collectors;

import static com.google.common.truth.Truth.assertWithMessage;

public class RestApiStepDefs {
    private ScenarioDataContainer scenarioDataContainer;
    private TerminalCommandExecutor terminalCommandExecutor;
    DatabaseDataHandler databaseDataHandler = DatabaseDataHandler.getInstance();
    TestDataHandler testDataHandler = TestDataHandler.getInstance();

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

    @Then("I assert that response to RT messages sent is as expected")
    public void iAssertThatResponseToRtMessagesSentIsAsExpected() {
        scenarioDataContainer = ScenarioDataContainer.getInstance();
        boolean result = testDataHandler.isApiResponseOfProcessedRtMessagesAsExpected(
                scenarioDataContainer.getMapOfMaps("rtMessagesDataFromFile"),
                scenarioDataContainer.getMapOfMaps("responseInfo"));
        assertWithMessage(scenarioDataContainer.getTestFinalMessage()).that(result).isTrue();
    }

    @Then("I assert that there is a hit or not hit {string} in response after sending WLM message")
    public void iAssertThatThereIsAHitOrNotHitInResponseAfterSendingWlmMessage(String expectedResponse) {
        testDataHandler.getAndStoreListOfHitOrNoHitFromResponseInfo();
        scenarioDataContainer = ScenarioDataContainer.getInstance();
        if (!(expectedResponse.equalsIgnoreCase(scenarioDataContainer.getList("hitOrNotList").get(0)))
                && !(expectedResponse.equalsIgnoreCase(scenarioDataContainer.getList("code").get(0)))) {
            Assert.fail(String.format("Actual response is %s, but should be %s",
                    scenarioDataContainer.getList("hitOrNotList").get(0), expectedResponse));
        }
    }

    @Then("I assert that expected responses are equal to responses from message after sending WLM Subject message")
    public void iAssertThatExpectedResponsesAreEqualToResponsesFromMessageAfterSendingWlmSubjectMessage() {
        testDataHandler.getAndStoreListOfHitOrNoHitFromResponseInfo();
        scenarioDataContainer = ScenarioDataContainer.getInstance();
        List<String> expectedResponses = scenarioDataContainer.getMapOfMaps("rtMessagesDataFromFile").values().stream().map(
                dataMap -> dataMap.get("expected_response")).collect(Collectors.toList());
        if (!(expectedResponses.equals(scenarioDataContainer.getList("hitOrNotList"))
                && !(expectedResponses.equals(scenarioDataContainer.getList("code"))))) {
            String expected = expectedResponses.stream().collect(Collectors.joining("\n"));
            String actual = scenarioDataContainer.getList("hitOrNotList").stream().collect(Collectors
                    .joining("\n"));
            String message = "Expected list and Actual list DO NOT MATCH:\n"
                    + "Expected:\n" + expected + "\n"
                    + "Actual:\n" + actual;
            Assert.fail(message);
        }
    }
}