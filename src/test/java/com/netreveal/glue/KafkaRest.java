package com.netreveal.glue;

import com.netreveal.support.FileReaderSupport;
import com.netreveal.support.ScenarioDataContainer;
import com.netreveal.support.rest.RestHandler;
import io.cucumber.datatable.DataTable;
import io.cucumber.java.en.Given;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;

import java.net.http.HttpResponse;
import java.util.Map;

public class KafkaRest {
    private static final ScenarioDataContainer scenarioDataContainer = ScenarioDataContainer.getInstance();
    private final Logger logger = LogManager.getLogger(KafkaRest.class);
    private HttpResponse<String> response;

    @Given("I prepare onboarding message from the following files")
    public void iPrepareOnboardingMessageFromTheFollowingFiles(DataTable dataTable) {
        Map<String, String> data = dataTable.asMap(String.class, String.class);
        if (data.size() != 2) {
            throw new AssertionError("Expected exactly 2 rows in the data table, but got " + data.size());
        }

        if (!data.containsKey("envelope") || !data.containsKey("payload")) {
            logger.debug("Data table keys: {}", data.keySet());
            throw new AssertionError("Expected keys 'envelope' and 'payload' in the data table");
        }
        String envelope = FileReaderSupport.read(data.get("envelope"));
        String payload = FileReaderSupport.read(data.get("payload"));
        String identifier = "test-identifier";
        String message = envelope.replace("%payload%", payload).replace("%identifier%", identifier);
        scenarioDataContainer.putValue("message", message);
    }

    @When("I send the message to kafka {string}")
    public void iSendTheMessageToKafka(String url) {
        response = RestHandler.post(url, scenarioDataContainer.getValue("message"));
    }

    @Then("I should receive {int} response code")
    public void iShouldReceiveResponseCode(int expectedCode) {
        int statusCode = response.statusCode();
        logger.debug("Received response: {}", response.body());
        logger.debug("Response status code: {}", statusCode);
        logger.debug("Expected status code: {}", expectedCode);
        if (statusCode != expectedCode) {
            throw new AssertionError("Expected status code " + expectedCode + " but got " + statusCode);
        }
    }
}
