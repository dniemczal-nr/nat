package com.netreveal.glue;

import com.netreveal.support.*;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;
import org.junit.Assert;

import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.stream.Collectors;

import static com.google.common.truth.Truth.assertWithMessage;
import static org.assertj.core.api.Assertions.assertThat;

public class RestApiStepDefs {
    private ScenarioDataContainer scenarioDataContainer;
    private TerminalCommandExecutor terminalCommandExecutor;
    private SimpleSupport simpleSupport;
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

    @When("I send WLM xml RT messages via REST API from file {string} and store Response Info")
    public void iSendWLMXmlRtMessagesViaRestApiFromFileAndStoreResponseInfo(String messagesFileName) {
        RestApiOperations restApiOperations = RestApiOperations.initRestApiOperations();
        restApiOperations.sendWLMRtMessagesFileViaRestAndStoreResponseInfo(messagesFileName);
    }

    @When("I send CDD xml RT messages via REST API from file {string} and store Response Info")
    public void iSendCDDXmlRtMessagesViaRestApiFromFileAndStoreResponseInfo(String messagesFileName) {
        RestApiOperations restApiOperations = RestApiOperations.initRestApiOperations();
        restApiOperations.sendCDDRtMessagesFileViaRestAndStoreResponseInfo(messagesFileName);
    }

    @When("I send xml RT messages via REST Assured class from file {string} and store Response Info")
    public void iSendXmlRtMessagesViaRestAssuredClassFromFileAndStoreResponseInfo(String messagesFileName) {
        RestApiOperations restApiOperations = RestApiOperations.initRestApiOperations();
        restApiOperations.sendRestAssuredRequestToProcessRtMessage(messagesFileName);
    }

    @Then("I assert that response to RT messages sent is as expected")
    public void iAssertThatResponseToRtMessagesSentIsAsExpected() {
        scenarioDataContainer = ScenarioDataContainer.getInstance();
        TestDataHandler testDataHandler = TestDataHandler.getInstance();
        boolean result = testDataHandler.isApiResponseOfProcessedRtMessagesAsExpected(
                scenarioDataContainer.getMapOfMaps("rtMessagesDataFromFile"),
                scenarioDataContainer.getMapOfMaps("responseInfo"));
        assertWithMessage(scenarioDataContainer.getTestFinalMessage()).that(result).isTrue();
    }

    @Then("I assert that there is a hit or not hit {string} in response after sending WLM message")
    public void iAssertThatThereIsAHitOrNotHitInResponseAfterSendingWlmMessage(String expectedResponse) {
        testDataHandler.getAndStoreListOfHitOrNoHitFromResponseInfo();
        scenarioDataContainer = ScenarioDataContainer.getInstance();
        if (!(expectedResponse.equalsIgnoreCase(scenarioDataContainer.getList("hitOrNotList").get(0)))) {
            Assert.fail(String.format("Actual response is %s, but should be %s",
                    scenarioDataContainer.getList("hitOrNotList").get(0), expectedResponse));
        }
    }

    @Then("I assert that expected responses are equal to responses from message after sending WLM Subject message")
    public void iAssertThatExpectedResponsesAreEqualToResponsesFromMessageAfterSendingWlmSubjectMessage() throws Exception {
        testDataHandler.getAndStoreListOfHitOrNoHitFromResponseInfo();
        scenarioDataContainer = ScenarioDataContainer.getInstance();
        simpleSupport = new SimpleSupport();
        List<String[]> errorMessages = new ArrayList<>();
        List<String> expectedResponses = scenarioDataContainer.getMapOfMaps("rtMessagesDataFromFile").values()
                .stream().map(dataMap -> dataMap.get("expected_response")).collect(Collectors.toList());
        List<String> ids = scenarioDataContainer.getMapOfMaps("rtMessagesDataFromFile").values().stream().map(
                dataMap -> dataMap.get("subject_id")).collect(Collectors.toList());
        List<String> actualResponses = scenarioDataContainer.getList("hitOrNotList");
        String errorText = "";

        if ((expectedResponses.size() != actualResponses.size()) && (actualResponses.size() != ids.size())) {
            Assert.fail("Sizes of lists are not equal: \n"
                    + "Expected responses size: " + expectedResponses.size()
                    + "\nActual responses size: " + actualResponses.size()
                    + "\nIds size: " + ids.size() + "\n");
        }

        for (int i = 0; i < expectedResponses.size(); i++) {
            if (expectedResponses.get(i).equals("NOHIT") && databaseDataHandler
                    .isExpectedCheckHittedForAnAlert(ids.get(i))) {
                errorText = "Desired check was hitted and it shouldn't be (NOHIT expected)";
                errorMessages.add(new String[]{ids.get(i), expectedResponses.get(i), actualResponses.get(i),
                        errorText});
            }
            if (expectedResponses.get(i).equals("HIT") && !(databaseDataHandler
                    .isExpectedCheckHittedForAnAlert(ids.get(i)))) {
                errorText = "Desired check was not hitted and it should be (HIT expected)";
                errorMessages.add(new String[]{ids.get(i), expectedResponses.get(i), actualResponses.get(i),
                        errorText});
            }
        }
        if (!errorMessages.isEmpty()) {
            String[] headerColumns = {"message id/subject_id", "expected response", "actual response", "error message"};
            Assert.fail("There is a mismatch between expected responses and actual ones: \n"
                    + simpleSupport.generateReportOfFailures(errorMessages, headerColumns));
        }
    }

    @Then("I assert that {string} has a score")
    public void iAssertThatHasAScore(String scoreKey) {
        RestApiOperations restApiOperations = RestApiOperations.initRestApiOperations();
        assertThat(restApiOperations.hasScoreInResponseInfo(scoreKey))
                .as("Expected %s to have a score greater than 0.0 (0.0 means no score)", scoreKey)
                .isTrue();
    }

    @Then("I assert that WLM response has hit")
    public void iAssertThatWlmResponseHasHit() {
        scenarioDataContainer = ScenarioDataContainer.getInstance(); // Ensure initialization
        LinkedHashMap<String, LinkedHashMap<String, String>> responseInfo = scenarioDataContainer.getMapOfMaps("responseInfo");

        // Debug log for responseInfo
        System.out.println("Final Response Info: " + responseInfo);

        // Check if responseInfo is null or empty
        assertThat(responseInfo).as("Response info should not be null or empty").isNotNull().isNotEmpty();

        // Extract the value of hitOrNot
        String hitOrNot = responseInfo.values().stream()
                .map(data -> data.get("hitOrNot"))
                .findFirst()
                .orElse(null);

        // Assert that hitOrNot is equal to HIT
        assertThat(hitOrNot).as("Expected hitOrNot to be 'HIT'").isEqualTo("HIT");
    }

}