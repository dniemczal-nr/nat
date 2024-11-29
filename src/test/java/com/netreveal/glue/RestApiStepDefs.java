package com.netreveal.glue;

import com.netreveal.support.*;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;
import org.xml.sax.SAXException;

import javax.xml.parsers.ParserConfigurationException;
import java.io.IOException;

import static com.google.common.truth.Truth.assertWithMessage;

public class RestApiStepDefs {
    private ScenarioDataContainer scenarioDataContainer;
    private TerminalCommandExecutor terminalCommandExecutor;
    DatabaseDataHandler databaseDataHandler = DatabaseDataHandler.getInstance();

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

    @When("I send xml RT SWIFT message via REST API from file {string} and store Response Info")
    public void iSendXmlRtSwiftMessageViaRestApiFromFileAndStoreResponseInfo(String messageFileName)
            throws IOException, ParserConfigurationException, SAXException {
        RestApiOperations restApiOperations = RestApiOperations.initRestApiOperations();
        restApiOperations.sendRtSwiftMessageFileViaRestAndStoreResponseInfo(messageFileName);
    }

    @When("I send xml RT message via REST API from file {string} and store Response Info if there is no records "
            + "in database table {string} using condition {string}")
    public void iSendXmlRtMessageViaRestApiFromFileAndStoreResponseInfoIfThereIsNoRecordsInDatabaseTableUsingCondition(
            String messagesFileName, String tableName, String condition) {
        RestApiOperations restApiOperations = RestApiOperations.initRestApiOperations();
        if (databaseDataHandler.getNumberOfRowsInTable(tableName, condition) == 0) {
            restApiOperations.sendRtMessagesFileViaRestAndStoreResponseInfo(messagesFileName);
        }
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
}