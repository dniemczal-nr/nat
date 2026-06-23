package com.netreveal.glue;

import com.netreveal.support.FileReaderSupport;
import com.netreveal.support.ScenarioDataContainer;
import com.netreveal.support.rest.RestHandler;
import com.util.Config;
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
    private static final String DEFAULT_ENVELOPE_PATH = "./testFiles/IFS-RT/example/example.json";
    private static final String DEFAULT_PAYLOAD_PATH = "./testFiles/IFS-RT/example/data_payload_example.xml";

    private String buildOnboardingMessage(String envelopePath, String payloadPath) {
        String envelope = FileReaderSupport.read(envelopePath);
        String payload = FileReaderSupport.read(payloadPath);
        if (envelope.startsWith("Error:") || payload.startsWith("Error:")) {
            throw new AssertionError("Failed to read onboarding files. envelope='" + envelopePath
                                     + "', payload='" + payloadPath + "'");
        }
        String identifier = "test-identifier";
        return envelope.replace("%payload%", payload).replace("%identifier%", identifier);
    }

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
        String message = buildOnboardingMessage(data.get("envelope"), data.get("payload"));
        scenarioDataContainer.putValue("message", message);
    }

    @When("^I send the message to kafka(?: \"([^\"]*)\")?$")
    public void iSendTheMessageToKafka(String url) {
        String message = scenarioDataContainer.getValue("message");
        if (message == null || message.isBlank()) {
            // Optional onboarding: if no message is prepared explicitly, use default template files.
            logger.info("No prebuilt onboarding message found. Preparing default onboarding message.");
            message = buildOnboardingMessage(DEFAULT_ENVELOPE_PATH, DEFAULT_PAYLOAD_PATH);
            scenarioDataContainer.putValue("message", message);
        }

        String targetUrl = (url == null || url.isBlank()) ? Config.getKafkaRestUrl() : url;
        response = RestHandler.post(targetUrl, message);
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
