package com.netreveal.glue;

import com.fasterxml.jackson.databind.ObjectMapper;
import com.netreveal.support.RestApiOperations;
import com.netreveal.support.ScenarioDataContainer;
import com.netreveal.support.caas.CaasResponse;
import com.netreveal.support.caas.ErrorItem;
import com.netreveal.support.caas.ScreeningResultItem;
import com.netreveal.support.caas.ScreeningStatus;
import com.netreveal.support.caas.ScreeningType;
import com.netreveal.support.caas.WarningItem;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;

import java.util.List;

import static org.assertj.core.api.Assertions.assertThat;

public class CaasStepDefs {

    private final ObjectMapper objectMapper = new ObjectMapper();
    private ScenarioDataContainer scenarioDataContainer = ScenarioDataContainer.getInstance();
    private static final Logger logger = LogManager.getLogger(CaasStepDefs.class);

    @When("I send json CaaS message via REST API from file {string} and store response")
    public void iSendJsonCaasMessageViaRestApiFromFileAndStoreResponse(String messagesFileName) {
        logger.info("Starting CaaS request for file: {}", messagesFileName);
        RestApiOperations restApiOperations = RestApiOperations.initRestApiOperations();
        String strResponse = restApiOperations.sendCaaSMessagesFileViaRestAssuredAndGetResponse(messagesFileName);
        logger.debug("Raw CaaS response (with prefix): {}", strResponse);
        scenarioDataContainer = ScenarioDataContainer.getInstance();
        scenarioDataContainer.putValue("caasResponseJson", strResponse);
        logger.info("Stored CaaS response JSON in ScenarioDataContainer under key 'caasResponseJson'");
    }

    @Then("CaaS screening result for type {string} should have status {string}")
    public void caasScreeningResultForTypeShouldHaveStatus(String screeningType, String screeningStatus)
            throws Exception {
        String rawJson = scenarioDataContainer.getValue("caasResponseJson");
        logger.debug("Validating CaaS screening result for type '{}' expecting status '{}' from JSON: {}",
                screeningType, screeningStatus, rawJson);

        validateRawJson(rawJson);
        String normalizedJson = normalizeCaasResponseJson(rawJson);
        logger.debug("Normalized CaaS response JSON for type validation: {}", normalizedJson);

        CaasResponse response = objectMapper.readValue(normalizedJson, CaasResponse.class);
        validateBasicStructure(response);

        ScreeningType typeEnum;
        ScreeningStatus statusEnum;
        try {
            typeEnum = ScreeningType.valueOf(screeningType.toUpperCase());
            statusEnum = ScreeningStatus.valueOf(screeningStatus.toUpperCase());
        } catch (IllegalArgumentException ex) {
            throw new IllegalArgumentException("Invalid screeningType or screeningStatus provided in feature: type="
                    + screeningType + ", status=" + screeningStatus, ex);
        }

        List<ScreeningResultItem> results = response.getScreeningResult();
        assertThat(results)
                .as("screeningResult list should not be null or empty")
                .isNotNull()
                .isNotEmpty();

        // Run per-type validation rules based on values passed from Examples
        validateScreeningResults(results, typeEnum, statusEnum);

        // Also run generic error/warning validation to keep all CaaS checks in this step
        List<ErrorItem> errors = response.getErrors();
        List<WarningItem> warns = response.getWarnings();
        validateErrorsAndWarnings(errors, warns);

        logger.info("CaaS screening results for type '{}' all have status '{}' and errors/warnings are valid",
                typeEnum.getValue(), statusEnum.getValue());
    }

    private void validateRawJson(String rawJson) {
        assertThat(rawJson)
                .as("CaaS response JSON should not be null or empty")
                .isNotNull()
                .isNotEmpty();
    }

    private String normalizeCaasResponseJson(String rawJson) {
        int jsonStartIndex = rawJson.indexOf('{');
        if (jsonStartIndex > 0) {
            return rawJson.substring(jsonStartIndex);
        }
        return rawJson;
    }

    private void validateBasicStructure(CaasResponse response) {
        assertThat(response.getMessageId()).isNotNull().isNotEmpty();
        assertThat(response.getRefId()).isNotNull().isNotEmpty();
        assertThat(response.getScreeningResult())
                .as("screeningResult list should not be null or empty")
                .isNotNull()
                .isNotEmpty();
    }

    private void validateScreeningResults(List<ScreeningResultItem> results,
                                          ScreeningType typeEnum,
                                          ScreeningStatus expectedStatus) {
        if (ScreeningType.LIVEMONITORING.equals(typeEnum)) {
            validateLiveMonitoringResults(results, expectedStatus);
        } else if (ScreeningType.PAYMENT.equals(typeEnum)) {
            validatePaymentResults(results, expectedStatus);
        } else if (ScreeningType.ENTITY.equals(typeEnum)) {
            validateEntityResults(results, expectedStatus);
        } else {
            throw new IllegalArgumentException("Unsupported screeningType: " + typeEnum);
        }
    }

    private void validateLiveMonitoringResults(List<ScreeningResultItem> results,
                                               ScreeningStatus expectedStatus) {
        boolean atLeastOneWithExpectedStatus = false;

        for (ScreeningResultItem item : results) {
            if (ScreeningType.LIVEMONITORING.getValue().equals(item.getType())) {
                String status = item.getStatus();
                assertThat(status)
                        .as("LiveMonitoring status")
                        .isNotNull()
                        .isNotEmpty();
                assertThat(status)
                        .as("Status for type '%s'", ScreeningType.LIVEMONITORING.getValue())
                        .isEqualToIgnoringCase(expectedStatus.getValue());
                atLeastOneWithExpectedStatus = true;
            }
        }

        assertThat(atLeastOneWithExpectedStatus)
                .as("At least one LiveMonitoring entry should have status %s",
                        expectedStatus.getValue())
                .isTrue();
    }

    private void validatePaymentResults(List<ScreeningResultItem> results,
                                        ScreeningStatus expectedStatus) {
        boolean atLeastOneWithExpectedStatus = false;

        for (ScreeningResultItem item : results) {
            if (ScreeningType.PAYMENT.getValue().equals(item.getType())) {
                String status = item.getStatus();
                assertThat(status)
                        .as("Payment status")
                        .isNotNull()
                        .isNotEmpty();
                assertThat(status)
                        .as("Status for type '%s'", ScreeningType.PAYMENT.getValue())
                        .isEqualToIgnoringCase(expectedStatus.getValue());
                atLeastOneWithExpectedStatus = true;
            }
        }

        assertThat(atLeastOneWithExpectedStatus)
                .as("At least one Payment entry should have status %s",
                        expectedStatus.getValue())
                .isTrue();
    }

    private void validateEntityResults(List<ScreeningResultItem> results,
                                       ScreeningStatus requiredStatus) {
        boolean allEntityHaveStatus = true;
        boolean hasRequiredStatus = false;

        for (ScreeningResultItem item : results) {
            if (ScreeningType.ENTITY.getValue().equals(item.getType())) {
                if (item.getStatus() == null) {
                    allEntityHaveStatus = false;
                } else if (requiredStatus.getValue().equalsIgnoreCase(item.getStatus())) {
                    hasRequiredStatus = true;
                }
            }
        }

        assertThat(allEntityHaveStatus)
                .as("All Entity entries must have a status")
                .isTrue();
        assertThat(hasRequiredStatus)
                .as("At least one Entity entry should have status %s",
                        requiredStatus.getValue())
                .isTrue();
    }

    private void validateErrorsAndWarnings(List<ErrorItem> errors, List<WarningItem> warns) {
        assertThat(errors).isNotNull();
        assertThat(warns).isNotNull();

        for (ErrorItem e : errors) {
            assertThat(e.getCode()).as("error.code").isIn(null, "", "null");
        }

        for (WarningItem w : warns) {
            assertThat(w.getCode()).as("warning.code").isIn(null, "", "null");
        }
    }
}