package com.netreveal.glue;

import com.fasterxml.jackson.databind.JsonNode;
import com.netreveal.support.*;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;
import com.netreveal.support.RestApiOperations;
import io.restassured.response.Response;
import org.testng.Assert;
import com.fasterxml.jackson.databind.ObjectMapper;

import java.util.List;

import static com.google.common.truth.Truth.assertWithMessage;

public class RestApiStepDefs {
    private ScenarioDataContainer scenarioDataContainer;
    private TerminalCommandExecutor terminalCommandExecutor;
    private final RestApiOperations restApiOperations =
            RestApiOperations.initRestApiOperations();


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
        TestDataHandler testDataHandler = TestDataHandler.getInstance();
        List<String> result = testDataHandler.isApiResponseOfProcessedRtMessagesAsExpected(
                scenarioDataContainer.getMapOfMaps("rtMessagesDataFromFile"),
                scenarioDataContainer.getMapOfMaps("responseInfo"));
        assertWithMessage(result.get(0)).that(result.get(1)).contains("true");
    }

    @When("I send JSON messages from file {string}")
    public void iSendJsonMessagesFromFile(String fileName) {
        restApiOperations.sendJsonMessagesFromFile(fileName);
    }

    @Then("responses should have status 200")
    public void responsesShouldHaveStatus200() {
        for (Response response : restApiOperations.getJsonResponses()) {
            if (response.getStatusCode() != 200) {
                throw new AssertionError("Invalid status: " + response.getStatusCode());
            }
        }
    }

    private final ObjectMapper jsonMapper = new ObjectMapper();
    @Then("responses should have code HIT")
    public void responsesShouldHaveCodeHit() {

        for (Response response : restApiOperations.getJsonResponses()) {
            try {
                JsonNode outer = jsonMapper.readTree(response.getBody().asString());
                String innerJson = outer.asText();
                JsonNode inner = jsonMapper.readTree(innerJson);
                JsonNode codeNode = inner.findValue("code");
                if (codeNode == null) {
                    throw new RuntimeException("Code not found in response: " + innerJson);
                }
                String code = codeNode.asText();
                Assert.assertEquals(code, "HIT", "Invalid code: " + code);
            } catch (Exception e) {
                throw new RuntimeException("Failed to parse response", e);
            }
        }
    }

    @Then("responses should have valid trxId")
    public void responsesShouldHaveValidTrxId() {

        for (Response response : restApiOperations.getJsonResponses()) {
            try {
                JsonNode outer = jsonMapper.readTree(response.getBody().asString());
                String innerJson = outer.asText();
                JsonNode inner = jsonMapper.readTree(innerJson);
                JsonNode trxIdNode = inner.findValue("trxId");
                if (trxIdNode == null) {
                    throw new AssertionError("trxId not found in response: " + innerJson);
                }
                String trxId = trxIdNode.asText();
                if (!trxId.matches("\\d+")) {
                    throw new AssertionError("Invalid trxId: " + trxId);
                }
            } catch (Exception e) {
                throw new RuntimeException("Failed to parse trxId from response", e);
            }
        }
    }

    @Then("responses should contain correct WLM-PROCESS")
    public void responsesShouldContainCorrectWlmProcess() {
        List<Response> responses = restApiOperations.getJsonResponses();
        for (Response response : responses) {
            String body = response.getBody().asString();
            if (body.contains("WLMAGS_IP2P_RT_REST_JSON")) {
                if (!body.contains("WLMAGS_IP2P_RT_REST_JSON_Call_WLM-PROCESS")) {
                    throw new AssertionError(
                            "Missing IP2P WLM-PROCESS! Response: " + body
                    );
                }
            }
            else if (body.contains("WLMAGS_Subject_WU_RT_REST_JSON")) {
                if (!body.contains("WLMAGS_Subject_WU_RT_REST_JSON_Call_WLM-PROCESS")) {
                    throw new AssertionError(
                            "Missing Western Union WLM-PROCESS! Response: " + body
                    );
                }
            }
            else {
                throw new AssertionError(
                        "Unknown message type in response: " + body
                );
            }
        }
    }
}