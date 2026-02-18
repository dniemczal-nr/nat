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
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;

import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;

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


    @Then("CaaS response structure and status rules are valid")
    public void caasResponseStructureAndStatusRulesAreValid() throws Exception {
        String rawJson = scenarioDataContainer.getValue("caasResponseJson");
        logger.debug("Validating CaaS response from ScenarioDataContainer: {}", rawJson);
        validateRawJson(rawJson);
        String normalizedJson = normalizeCaasResponseJson(rawJson);
        logger.debug("Normalized CaaS response JSON: {}", normalizedJson);
        CaasResponse response = objectMapper.readValue(normalizedJson, CaasResponse.class);
        logger.info("Parsed CaaS response into CaasResponse POJO with messageId={} and refId={}",
                response.getMessageId(), response.getRefId());
        validateBasicStructure(response);
        List<ScreeningResultItem> results = response.getScreeningResult();
        validateScreeningResults(results);
        List<ErrorItem> errors = response.getErrors();
        List<WarningItem> warns = response.getWarnings();
        validateErrorsAndWarnings(errors, warns);
        logger.info("CaaS response structure and status rules validation completed successfully");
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

    private void validateScreeningResults(List<ScreeningResultItem> results) {
        Map<String, List<String>> statusByType = results.stream()
                .collect(Collectors.groupingBy(
                        ScreeningResultItem::getType,
                        Collectors.mapping(
                                r -> r.getStatus() == null ? "" : r.getStatus().toUpperCase(),
                                Collectors.toList()
                        )
                ));

        validateLiveMonitoringResults(results, statusByType);
        validatePaymentResults(results, statusByType);
        validateEntityResults(results);
    }

    private void validateLiveMonitoringResults(List<ScreeningResultItem> results,
                                               Map<String, List<String>> statusByType) {
        boolean liveMonitoringApproved = results.stream()
                .anyMatch(r -> ScreeningType.LIVE_MONITORING.getValue().equals(r.getType())
                        && ScreeningStatus.REJECTED.getValue().equalsIgnoreCase(r.getStatus()));
        assertThat(liveMonitoringApproved)
                .as("At least one LiveMonitoring entry should be ERROR")
                .isTrue();

        statusByType.getOrDefault(ScreeningType.LIVE_MONITORING.getValue(), List.of())
                .forEach(s -> assertThat(s).as("LiveMonitoring status")
                        .isEqualTo(ScreeningStatus.REJECTED.getValue()));
    }

    private void validatePaymentResults(List<ScreeningResultItem> results,
                                        Map<String, List<String>> statusByType) {
        boolean paymentApproved = results.stream()
                .anyMatch(r -> ScreeningType.PAYMENT.getValue().equals(r.getType())
                        && ScreeningStatus.APPROVED.getValue().equalsIgnoreCase(r.getStatus()));
        assertThat(paymentApproved)
                .as("At least one Payment entry should be APPROVED")
                .isTrue();

        statusByType.getOrDefault(ScreeningType.PAYMENT.getValue(), List.of())
                .forEach(s -> assertThat(s).as("Payment status")
                        .isEqualTo(ScreeningStatus.APPROVED.getValue()));
    }

    private void validateEntityResults(List<ScreeningResultItem> results) {
        boolean allEntityHaveStatus = results.stream()
                .filter(r -> ScreeningType.ENTITY.getValue().equals(r.getType()))
                .allMatch(r -> r.getStatus() != null);
        assertThat(allEntityHaveStatus)
                .as("All Entity entries must have a status")
                .isTrue();

        boolean hasEntityError = results.stream()
                .filter(r -> ScreeningType.ENTITY.getValue().equals(r.getType()))
                .anyMatch(r -> ScreeningStatus.ERROR.getValue().equalsIgnoreCase(r.getStatus()));
        assertThat(hasEntityError)
                .as("At least one Entity entry should have status ERROR")
                .isTrue();
    }

    private void validateErrorsAndWarnings(List<ErrorItem> errors, List<WarningItem> warns) {
        assertThat(errors).isNotNull();
        assertThat(warns).isNotNull();

        errors.forEach(e ->
                assertThat(e.getCode()).as("error.code").isIn(null, "", "null")
        );
        warns.forEach(w ->
                assertThat(w.getCode()).as("warning.code").isIn(null, "", "null")
        );
    }
}