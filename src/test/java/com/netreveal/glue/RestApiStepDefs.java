package com.netreveal.glue;

import com.netreveal.support.*;
import com.util.Config;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;

import java.io.File;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import static com.google.common.truth.Truth.assertWithMessage;

public class RestApiStepDefs {

    public Utils utils;
    private TestDataHandler testDataHandler = new TestDataHandler();
    private DatabaseDataHandler databaseDataHandler = new DatabaseDataHandler();
    private final RemoteServerConnection remoteServerConnection = new RemoteServerConnection();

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
    public void iSendXmlRtMessagesViaRestApiFromFileAndStoreResponseInfo(String messagesFilePath)
            throws InterruptedException {
        RestApiOperations restApiOperations = RestApiOperations.initRestApiOperations();
        restApiOperations.sendRtMessagesFileViaRestAndStoreResponseInfo(messagesFilePath);
        databaseDataHandler.checkCustomerOnTable();
    }

    @When("I send xml RT messages via REST API from file {string}")
    public void iSendXmlRtMessagesViaRestApiFromFile(String messagesFilePath)
            throws InterruptedException {
        RestApiOperations restApiOperations = RestApiOperations.initRestApiOperations();
        restApiOperations.sendRtMessagesFileViaRestAndStoreResponseInfo(messagesFilePath);
    }

    @When("I send xml RT messages via REST API from file {string} and expect failure")
    public void iSendXmlRtMessagesViaRestApiFromFileAndExpectFailure(String messagesFilePath)
            throws InterruptedException {
        RestApiOperations restApiOperations = RestApiOperations.initRestApiOperations();
        restApiOperations.sendRtMessagesFileViaRestAndStoreResponseInfo(messagesFilePath);
        databaseDataHandler.checkCustomerOnTableExpectFailure();
    }

    @When("^I insert file \"([^\"]*)\" from \"([^\"]*)\" with correct end of day into directory")
    public void iInsertFileFromWithCorrectEndofdayIntoOrgunitDirectory(String filename, String filepath) {
        String outputPath = filepath + filename.replace("YYYYMMDD", utils.getVariable("endofday"));
        testDataHandler.copyExplicitFile(filepath + filename, outputPath);
        remoteServerConnection.putFileInRemoteDirectory(outputPath,
                Config.getAcquisitionWaitingFolderOnBatchServerPath());
        File fileToRemove = new File(outputPath);
        fileToRemove.delete();
    }

    @When("I send xml RT messages via REST API from link file {string} and use {string} customer and {string}"
            + " customer from files")
    public void iSendXmlRtMessagesViaRestApiFromLinkFileAndUseCustomerAndCustomerFromFiles(String messagesFilePath,
                String customer1FilePath,String customer2FilePath) {
        RestApiOperations restApiOperations = RestApiOperations.initRestApiOperations();
        restApiOperations.sendXmlRtMessagesViaRestApiFromLinkFileAndUseCustomerAndCustomerFromFiles(messagesFilePath,
                customer1FilePath,customer2FilePath);
    }

    @When("I update xml RT messages via REST API from file {string} and store Response Info")
    public void iUpdateXmlRtMessagesViaRestApiFromFileAndStoreResponseInfo(String filePath) throws Exception {
        RestApiOperations restApiOperations = RestApiOperations.initRestApiOperations();
        restApiOperations.modifyXML(filePath);
    }

    @When("I send xml RT messages via REST API from file {string} and temporary replace {string} with {string} "
            + "and store Response Info")
    public void iUpdateXmlRtMessagesViaRestApiFromFileAndStoreResponseInfo(String filePath,String tag,
                                                                           String content) throws Exception {
        RestApiOperations restApiOperations = RestApiOperations.initRestApiOperations();
        restApiOperations.sendTempXML(filePath,tag,content);
    }

    @Then("I assert that response to RT messages sent is as expected")
    public void iAssertThatResponseToRtMessagesSentIsAsExpected() {
        ScenarioDataContainer scenarioDataContainer = ScenarioDataContainer.getInstance();
        TestDataHandler testDataHandler = new TestDataHandler();
        List<String> result = testDataHandler.isApiResponseOfProcessedRtMessagesAsExpected(
                scenarioDataContainer.getMapOfMaps("expectedRtMessagesResultsFromFile"),
                scenarioDataContainer.getMapOfMaps("responseInfo"));
        System.out.println("expectedRtMessagesResultsFromFile");
        System.out.println("responseInfo");
        assertWithMessage(result.get(0)).that(result.get(1)).contains("true");
    }

    @Then("I assert that response to IDV RT messages sent is as expected")
    public void iAssertThatResponseToIdvRtMessagesSentIsAsExpected() {
        ScenarioDataContainer scenarioDataContainer = ScenarioDataContainer.getInstance();
        TestDataHandler testDataHandler = new TestDataHandler();
        Map<String, String> singleExpectedResult = new HashMap<>();
        Map<String, Map<String, String>> finalExpectedResult = new HashMap<>();
        singleExpectedResult.put("messageResult", "Request processed successfully");
        finalExpectedResult.put("BHFS_IDVInbound", singleExpectedResult);

        List<String> result = testDataHandler.isApiResponseOfProcessedIdvRtMessagesAsExpected(
                finalExpectedResult,
                scenarioDataContainer.getMapOfMaps("responseInfo"));
        assertWithMessage(result.get(0)).that(result.get(1)).contains("true");
    }

    @Then("I assert that response to WLM RT messages sent is as expected")
    public void iAssertThatResponseToWlmRtMessagesSentIsAsExpected() {
        ScenarioDataContainer scenarioDataContainer = ScenarioDataContainer.getInstance();
        TestDataHandler testDataHandler = new TestDataHandler();
        Map<String, String> singleExpectedResult = new HashMap<>();
        Map<String, Map<String, String>> finalExpectedResult = new HashMap<>();
        singleExpectedResult.put("messageResult", "Request processed successfully");
        finalExpectedResult.put("BHFS__SMOKE_QA02", singleExpectedResult);

        List<String> result = testDataHandler.isApiResponseOfProcessedIdvRtMessagesAsExpected(
                finalExpectedResult,
                scenarioDataContainer.getMapOfMaps("responseInfo"));
        assertWithMessage(result.get(0)).that(result.get(1)).contains("true");
    }
}