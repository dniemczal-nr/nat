package com.netreveal.glue;

//import com.netreveal.enums.DetectionTestData;

import com.netreveal.support.*;
import io.cucumber.datatable.DataTable;
import io.cucumber.java.en.Given;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;
import io.restassured.response.Response;
import org.apache.commons.io.FileUtils;
import org.junit.Assert;

import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.UUID;

import static com.google.common.truth.Truth.assertWithMessage;
import static org.hamcrest.Matchers.equalTo;

public class RestApiStepDefs {
    private ScenarioDataContainer scenarioDataContainer;
    private TerminalCommandExecutor terminalCommandExecutor;
    TestDataHandler testDataHandler = TestDataHandler.getInstance();

    @When("I run script that sends messages from file {string} on {string} testing environment via REST API" + "to generate new Real Time Alerts")
    public void iRunScriptThatSendsMessagesFromFileOnTestEnvViaRestApiToGenerateNewRealTimeAlerts(String messagesFile, String testingEnvironment) {
        TerminalCommandExecutor terminalCommandExecutor = TerminalCommandExecutor.initTerminalCommandExecutor();
        terminalCommandExecutor.runCommand("cmd.exe /c (cd testFiles/externalScripts) " + "&& (zurich_send_messages_via_rest.sh " + testingEnvironment + " " + messagesFile + ")");
    }

    @When("I send xml RT messages via REST API from file {string} and store Response Info")
    public void iSendXmlRtMessagesViaRestApiFromFileAndStoreResponseInfo(String messagesFileName) {
        RestApiOperations restApiOperations = RestApiOperations.initRestApiOperations();
        restApiOperations.sendRtMessagesFileViaRestAndStoreResponseInfo(messagesFileName);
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
        boolean result = testDataHandler.isApiResponseOfProcessedRtMessagesAsExpected(scenarioDataContainer.getMapOfMaps("rtMessagesDataFromFile"), scenarioDataContainer.getMapOfMaps("responseInfo"));
        assertWithMessage(scenarioDataContainer.getTestFinalMessage()).that(result).isTrue();
    }

    @Then("I assert that there is a hit or not hit {string} in response after sending WLM message")
    public void iAssertThatThereIsAHitOrNotHitInResponseAfterSendingWlmMessage(String expectedResponse) {
        testDataHandler.getAndStoreListOfHitOrNoHitFromResponseInfo();
        scenarioDataContainer = ScenarioDataContainer.getInstance();
        if (!(expectedResponse.equalsIgnoreCase(scenarioDataContainer.getList("hitOrNotList").get(0)))) {
            Assert.fail(String.format("Actual response is %s, but should be %s", scenarioDataContainer.getList("hitOrNotList").get(0), expectedResponse));
        }
    }

    @When("I send json Caas messages via REST API from file {string} and validate success Response")
    public void iSendJsonCaasMessagesViaRestApiFromFileAndValidateSuccessResponse(String messagesFileName) {
        if (messagesFileName == null || messagesFileName.isEmpty()) {
            System.out.println("API is already processed in previous steps.");
        } else {
            RestApiOperations restApiOperations = RestApiOperations.initRestApiOperations();
            String strResponse = restApiOperations.sendCaaSMessagesFileViaRestAssuredAndGetResponse(messagesFileName);
            System.out.println(strResponse);
            scenarioDataContainer = ScenarioDataContainer.getInstance();
            scenarioDataContainer.putValue("caasResponseInfo", strResponse);
            if (!strResponse.contains("200")) {
                Assert.fail("Message does not have 200 in Response");
            }
        }

    }

    /*  @Given("I prepare request for detection {string}")
      public void iPrepareRequestForDetection(String detectionTestDataEnumName) {
          DetectionTestData testCase = DetectionTestData.valueOf(detectionTestDataEnumName);
          String requestJson = testCase.toRequestJson().toString();
          ScenarioDataContainer.getInstance().putValue("requestBody", requestJson);
      }*/
    @When("I send post request to caas API endpoint")
    public void iSendPostRequestToCaasApi() {
        RestApiOperations restApiOperations = RestApiOperations.initRestApiOperations();
        restApiOperations.sendPostRequestToProcessCaasMessage(ScenarioDataContainer.getInstance().getValue("requestBody"));
    }

    @When("I validate status code is {string}")
    public void iValidateStatusCode(String statusCode) {
        Assert.assertEquals(Integer.parseInt(statusCode), ScenarioDataContainer.getInstance().getRestAssuredResponse("response").getStatusCode());
    }

    /*    @When("I created live monitoring alert using caas api")
        public void iCreateLiveMonitoringAlert() {
            iPrepareRequestForDetection("MSG_HF1");
            iSendPostRequestToCaasApi();
            iValidateStatusCode("200");
        }*/
    @Given("I prepare request for wlm payment screening detection for field {string} with value {string}")
    public void iPrepareRequestForWlmPaymentScreeningDetection(String field, String value) throws IOException {
        String template = FileUtils.readFileToString(new java.io.File("testFiles/detactionRequest/Wlm_Payment_Screening.txt"), StandardCharsets.UTF_8);
        String uniqueSuffix = "QA3_" + UUID.randomUUID().toString().replace("-", "").substring(0, 8);
        String requestBody = template.replaceAll("QA3_327", uniqueSuffix);
        requestBody = requestBody.replace("valueName", value);
        requestBody = requestBody.replace("fieldName", field);
        ScenarioDataContainer.getInstance().putValue("requestBody", requestBody);
        ScenarioDataContainer.getInstance().putValue("paymentId", "VISA_" + uniqueSuffix);
    }

    @Given("I prepare request for wlm payment screening workflows for field {string} with value {string}")
    public void iPrepareRequestForWlmPaymentScreeningWorkflows(String field, String value) throws IOException {
        String template = FileUtils.readFileToString(new java.io.File("testFiles/detactionRequest/Wlm_Payment_Screening.txt"), StandardCharsets.UTF_8);
        String uniqueSuffix = System.currentTimeMillis() + UUID.randomUUID().toString().replace("-", "").substring(0, 4);
        String requestBody = template.replaceAll("QA3_327", uniqueSuffix);
        requestBody = requestBody.replace("valueName", value + uniqueSuffix);
        requestBody = requestBody.replace("fieldName", field);
        ScenarioDataContainer.getInstance().putValue("requestBody", requestBody);
        ScenarioDataContainer.getInstance().putValue("paymentId", "VISA_" + uniqueSuffix);
        ScenarioDataContainer.getInstance().putValue("FIELD_VALUE", value + uniqueSuffix);
    }

    @When("I assert that status for alert type {string} is {string} in response")
    public void iValidatePaymentStatusIsRejected(String alertType, String expectedStatus) {
        Response response = ScenarioDataContainer.getInstance().getRestAssuredResponse("response");
        String alertTypeStatus = String.format("screeningResult.find { it.type == '%s' }.status", alertType);
        response.then().body(alertTypeStatus, equalTo(expectedStatus));
    }

    @Given("I create alert for payment screening detection using caas api with field {string} and value {string}")
    public void iCreatePaymentScreeningAlert(String fieldName, String value) throws IOException {
        if (ScenarioDataContainer.getInstance().getValue("paymentId") == null) {
            // iPrepareRequestForWlmPaymentScreeningDetection(fieldName, value);
            iPrepareRequestForWlmPaymentScreeningWorkflows(fieldName, value);
            iSendPostRequestToCaasApi();
            iValidateStatusCode("200");
            iValidatePaymentStatusIsRejected("Payment", "Alert");
        }
    }

    @Given("I create {string} alerts for payment screening using caas api with field {string} and value {string}")
    public void iCreateMultiplePaymentScreeningAlerts(String noOfAlerts, String fieldName, String value) throws IOException {
        scenarioDataContainer = ScenarioDataContainer.getInstance();
        List<String> paymentIds = scenarioDataContainer.getList("paymentIds");
        if (paymentIds == null) {
            paymentIds = new ArrayList<>();
            for (int i = 0; i < Integer.parseInt(noOfAlerts); i++) {
                String template = FileUtils.readFileToString(new java.io.File("testFiles/detactionRequest/Wlm_Payment_Screening.txt"), StandardCharsets.UTF_8);
                String uniqueSuffix = System.currentTimeMillis() + UUID.randomUUID().toString().replace("-", "").substring(0, 4);
                String requestBody = template.replaceAll("QA3_327", uniqueSuffix);
                requestBody = requestBody.replace("valueName", value + uniqueSuffix);
                requestBody = requestBody.replace("fieldName", fieldName);
                ScenarioDataContainer.getInstance().putValue("requestBody", requestBody);
                ScenarioDataContainer.getInstance().putValue("paymentId", "VISA_" + uniqueSuffix);
                iSendPostRequestToCaasApi();
                iValidateStatusCode("200");
                iValidatePaymentStatusIsRejected("Payment", "Alert");
                paymentIds.add("VISA_" + uniqueSuffix);
            }
            scenarioDataContainer.putList("paymentIds", paymentIds);
            scenarioDataContainer.putValue("alertStatus", "Ready");
            System.out.println(paymentIds);
        }
    }

    @Given("I prepare request for live monitoring screening detection:")
    public void iPrepareRequestForLiveMonitoringScreeningDetection(DataTable dataTable) throws IOException {
        String requestBody = FileUtils.readFileToString(new java.io.File("testFiles/detactionRequest/Live_Monitoring_Screening.txt"), StandardCharsets.UTF_8);
        List<Map<String, String>> fields = dataTable.asMaps(String.class, String.class);
        for (Map<String, String> field : fields) {
            String fieldName = field.get("fieldName");
            String expectedValue = field.get("expectedValue");
            requestBody = requestBody.replace(fieldName, expectedValue);
        }
        String uniquePaymentId = UUID.randomUUID().toString().replace("-", "").substring(0, 8);
        requestBody = requestBody.replace("uniquePaymentId", uniquePaymentId);
        ScenarioDataContainer.getInstance().putValue("requestBody", requestBody);
        ScenarioDataContainer.getInstance().putValue("paymentId", "PAYID-" + uniquePaymentId);

    }

    @Given("I prepare request for live monitoring screening Person to Person detection:")
    public void iPrepareRequestForLiveMonitoringScreeningPersonToPersonDetection(DataTable dataTable) throws IOException {
        String requestBody = FileUtils.readFileToString(new java.io.File("testFiles/detactionRequest/Live_Monitoring_PersonToPersonScreening.txt"), StandardCharsets.UTF_8);
        List<Map<String, String>> fields = dataTable.asMaps(String.class, String.class);
        for (Map<String, String> field : fields) {
            String fieldName = field.get("fieldName");
            String expectedValue = field.get("expectedValue");
            requestBody = requestBody.replace(fieldName, expectedValue);
        }
        String uniquePaymentId = UUID.randomUUID().toString().replace("-", "").substring(0, 8);
        requestBody = requestBody.replace("uniquePaymentId", uniquePaymentId);
        ScenarioDataContainer.getInstance().putValue("requestBody", requestBody);
        ScenarioDataContainer.getInstance().putValue("paymentId", "PAYID-" + uniquePaymentId);
        ScenarioDataContainer.getInstance().putValue("messageId", "MSGID-" + uniquePaymentId);

    }

    @Given("I prepare request for live monitoring screening Sanctioned Countries detection:")
    public void iPrepareRequestForLiveMonitoringScreeningSanctionCountriesDetection(DataTable dataTable) throws IOException {
        String requestBody = FileUtils.readFileToString(new java.io.File("testFiles/detactionRequest/Live_Monitoring_SanctionedCountriesScreening.txt"), StandardCharsets.UTF_8);
        List<Map<String, String>> fields = dataTable.asMaps(String.class, String.class);
        for (Map<String, String> field : fields) {
            String fieldName = field.get("fieldName");
            String expectedValue = field.get("expectedValue");
            requestBody = requestBody.replace(fieldName, expectedValue);
        }
        String uniquePaymentId = UUID.randomUUID().toString().replace("-", "").substring(0, 8);
        requestBody = requestBody.replace("uniquePaymentId", uniquePaymentId);
        ScenarioDataContainer.getInstance().putValue("requestBody", requestBody);
        ScenarioDataContainer.getInstance().putValue("paymentId", "PAYID-" + uniquePaymentId);

    }

    @Given("I prepare request for live monitoring screening Prohibited Industry detection:")
    public void iPrepareRequestForLiveMonitoringProhibitedIndustryDetection(DataTable dataTable) throws IOException {
        String requestBody = FileUtils.readFileToString(new java.io.File("testFiles/detactionRequest/Live_Monitoring_ProhibitedIndustryScreening.txt"), StandardCharsets.UTF_8);
        List<Map<String, String>> fields = dataTable.asMaps(String.class, String.class);
        for (Map<String, String> field : fields) {
            String fieldName = field.get("fieldName");
            String expectedValue = field.get("expectedValue");
            requestBody = requestBody.replace(fieldName, expectedValue);
        }
        String uniquePaymentId = UUID.randomUUID().toString().replace("-", "").substring(0, 8);
        requestBody = requestBody.replace("uniquePaymentId", uniquePaymentId);
        ScenarioDataContainer.getInstance().putValue("requestBody", requestBody);
        ScenarioDataContainer.getInstance().putValue("paymentId", "PAYID-" + uniquePaymentId);

    }

    @Given("I create alert for live monitor screening alert using caas api")
    public void iCreateLiveMonitoringScreeningAlert(DataTable table) throws IOException {
        if (ScenarioDataContainer.getInstance().getValue("paymentId") == null) {
            iPrepareRequestForLiveMonitoringScreeningDetection(table);
            iSendPostRequestToCaasApi();
            iValidateStatusCode("200");
            iValidatePaymentStatusIsRejected("LiveMonitoring", "Alert");
        }
    }

    @Given("I create {string} alerts for payment fraud using caas api")
    public void iCreateMultiplePaymentFraudAlerts(String noOfAlerts, DataTable dataTable) throws IOException {
        scenarioDataContainer = ScenarioDataContainer.getInstance();
        List<String> paymentIds = scenarioDataContainer.getList("paymentIds");
        if (paymentIds == null) {
            paymentIds = new ArrayList<>();
            for (int i = 0; i < Integer.parseInt(noOfAlerts); i++) {
                String requestBody = FileUtils.readFileToString(new java.io.File("testFiles/detactionRequest/Live_Monitoring_ProhibitedIndustryScreening.txt"), StandardCharsets.UTF_8);
                List<Map<String, String>> fields = dataTable.asMaps(String.class, String.class);
                for (Map<String, String> field : fields) {
                    String fieldName = field.get("fieldName");
                    String expectedValue = field.get("expectedValue");
                    requestBody = requestBody.replace(fieldName, expectedValue);
                }
                String uniquePaymentId = UUID.randomUUID().toString().replace("-", "").substring(0, 8);
                requestBody = requestBody.replace("uniquePaymentId", uniquePaymentId);
                ScenarioDataContainer.getInstance().putValue("requestBody", requestBody);
                iSendPostRequestToCaasApi();
                iValidateStatusCode("200");
                iValidatePaymentStatusIsRejected("LiveMonitoring", "Alert");
                paymentIds.add("PAYID-" + uniquePaymentId);
            }
            scenarioDataContainer.putList("paymentIds", paymentIds);
            scenarioDataContainer.putValue("alertStatus", "Ready");
            System.out.println(paymentIds);
        }
    }

    @Given("I prepare request for entity screening detection:")
    public void iPrepareRequestForEntityScreeningDetection(DataTable dataTable) throws IOException {
        String requestBody = FileUtils.readFileToString(new java.io.File("testFiles/detactionRequest/Wlm_Entity_Screening.txt"), StandardCharsets.UTF_8);
        List<Map<String, String>> fields = dataTable.asMaps(String.class, String.class);
        for (Map<String, String> field : fields) {
            String fieldName = field.get("fieldName");
            String expectedValue = field.get("expectedValue");
            requestBody = requestBody.replaceAll(fieldName, expectedValue);
        }
        String uniquePaymentId = System.currentTimeMillis() + UUID.randomUUID().toString().replace("-", "").substring(0, 4);
        requestBody = requestBody.replace("uniquePaymentId", uniquePaymentId);
        ScenarioDataContainer.getInstance().putValue("requestBody", requestBody);
        ScenarioDataContainer.getInstance().putValue("paymentId", "PAYID-" + uniquePaymentId);
    }

    @Given("I prepare request for entity screening detection in bulk:")
    public void iPrepareRequestForEntityScreeningDetectionInBulk(DataTable dataTable) throws IOException {
        String requestBody = FileUtils.readFileToString(new java.io.File("testFiles/detactionRequest/Wlm_Entity_Screening.txt"), StandardCharsets.UTF_8);
        List<Map<String, String>> fields = dataTable.asMaps(String.class, String.class);
        for (Map<String, String> field : fields) {
            String fieldName = field.get("fieldName");
            String expectedValue = field.get("expectedValue");
            requestBody = requestBody.replaceAll(fieldName, expectedValue);
        }
        String uniquePaymentId = UUID.randomUUID().toString().replace("-", "").substring(0, 8);
        requestBody = requestBody.replace("uniquePaymentId", uniquePaymentId);
        ScenarioDataContainer.getInstance().putValue("requestBody", requestBody);
        ScenarioDataContainer.getInstance().putValue("paymentId", "PAYID-" + uniquePaymentId);

        RestApiOperations restApiOperations = RestApiOperations.initRestApiOperations();
        restApiOperations.sendPostRequestToProcessCaasMessage(ScenarioDataContainer.getInstance().getValue("requestBody"));

        Assert.assertEquals(Integer.parseInt("200"), ScenarioDataContainer.getInstance().getRestAssuredResponse("response").getStatusCode());
        Response response = ScenarioDataContainer.getInstance().getRestAssuredResponse("response");

        String alertStatusValue = null;
        try {
            alertStatusValue = response.jsonPath().getString("screeningResult.find { it.type == 'Entity' }.status");
        } catch (Exception e) {
            Assert.fail("Failed to extract alert status from response: " + e.getMessage());
        }
        if ("Alert".equals(alertStatusValue)) {
            String paymentIdToStore = ScenarioDataContainer.getInstance().getValue("paymentId");
            java.io.File outFile = new java.io.File("testFiles/detactionRequest/entity_payment_ids.txt");
            if (outFile.exists()) {
                boolean deleted = outFile.delete();
                if (!deleted) {
                    System.err.println("Warning: Failed to delete existing file " + outFile.getAbsolutePath() + ". Will attempt to overwrite it.");
                }
            }
            outFile.getParentFile().mkdirs();
            FileUtils.writeStringToFile(outFile, paymentIdToStore + System.lineSeparator(), StandardCharsets.UTF_8, false);
        } else {
            Assert.fail("Expected Entity alert status to be 'Alert' but was: " + alertStatusValue);
        }
    }

    @Given("I prepare request for all screening detection")
    public void iPrepareRequestForAllScreeningDetection() throws IOException {
        String requestBody = FileUtils.readFileToString(new java.io.File("testFiles/detactionRequest/Wlm_Screening_Detection.txt"), StandardCharsets.UTF_8);
        String uniquePaymentId = UUID.randomUUID().toString().replace("-", "").substring(0, 8);
        requestBody = requestBody.replace("uniquePaymentId", uniquePaymentId);
        ScenarioDataContainer.getInstance().putValue("requestBody", requestBody);
        ScenarioDataContainer.getInstance().putValue("paymentId", "PAYID-" + uniquePaymentId);
        ScenarioDataContainer.getInstance().putValue("messageId", "MSGID-" + uniquePaymentId);
    }

    @Given("I prepare request for Live monitor screening detection")
    public void iPrepareRequestForLiveMonitorScreeningDetection() throws IOException {
        String requestBody = FileUtils.readFileToString(new java.io.File("testFiles/detactionRequest/LiveMonitor_Screening_Detection.txt"), StandardCharsets.UTF_8);
        String uniquePaymentId = UUID.randomUUID().toString().replace("-", "").substring(0, 8);
        requestBody = requestBody.replace("uniquePaymentId", uniquePaymentId);
        ScenarioDataContainer.getInstance().putValue("requestBody", requestBody);
        ScenarioDataContainer.getInstance().putValue("paymentId", "PAYID-" + uniquePaymentId);
        ScenarioDataContainer.getInstance().putValue("messageId", "MSGID-" + uniquePaymentId);
    }

    @Given("I prepare request for Entity and Payment screening detection")
    public void iPrepareRequestForEntityAndPaymentScreeningDetection() throws IOException {
        String requestBody = FileUtils.readFileToString(new java.io.File("testFiles/detactionRequest/Wlm_All_Fields_Caas_Request.txt"), StandardCharsets.UTF_8);
        String uniquePaymentId = UUID.randomUUID().toString().replace("-", "").substring(0, 8);
        requestBody = requestBody.replace("uniquePaymentId", uniquePaymentId);
        ScenarioDataContainer.getInstance().putValue("requestBody", requestBody);
        ScenarioDataContainer.getInstance().putValue("paymentId", "PAYID-" + uniquePaymentId);
        ScenarioDataContainer.getInstance().putValue("messageId", "MSGID-" + uniquePaymentId);
    }

    @Given("I created a entity alert using caas api with following details:")
    public void iCreatedAEntityAlertUsingCaasApi(DataTable dataTable) throws IOException {
        if (ScenarioDataContainer.getInstance().getValue("paymentId") == null) {
            iPrepareRequestForEntityScreeningDetection(dataTable);
            iSendPostRequestToCaasApi();
            iValidateStatusCode("200");
            iValidatePaymentStatusIsRejected("Entity", "Alert");
        }
    }

    @Given("I create {string} alerts for entity screening using caas api")
    public void iCreateMultipleEntitySCreeningAlerts(String noOfAlerts, DataTable dataTable) throws IOException {
        scenarioDataContainer = ScenarioDataContainer.getInstance();
        List<String> paymentIds = scenarioDataContainer.getList("paymentIds");
        if (paymentIds == null) {
            paymentIds = new ArrayList<>();
            for (int i = 0; i < Integer.parseInt(noOfAlerts); i++) {
                String requestBody = FileUtils.readFileToString(new java.io.File("testFiles/detactionRequest/Wlm_Entity_Screening.txt"), StandardCharsets.UTF_8);
                List<Map<String, String>> fields = dataTable.asMaps(String.class, String.class);
                for (Map<String, String> field : fields) {
                    String fieldName = field.get("fieldName");
                    String expectedValue = field.get("expectedValue");
                    requestBody = requestBody.replace(fieldName, expectedValue);
                }
                String uniquePaymentId = UUID.randomUUID().toString().replace("-", "").substring(0, 8);
                requestBody = requestBody.replace("uniquePaymentId", uniquePaymentId);
                ScenarioDataContainer.getInstance().putValue("requestBody", requestBody);
                iSendPostRequestToCaasApi();
                iValidateStatusCode("200");
                iValidatePaymentStatusIsRejected("Entity", "Alert");
                paymentIds.add("PAYID-" + uniquePaymentId);
            }
            scenarioDataContainer.putList("paymentIds", paymentIds);
            scenarioDataContainer.putValue("alertStatus", "Ready");
            System.out.println(paymentIds);
        }
    }

    @Given("I prepare request for onboarding customer")
    public void iPrepareRequestForOnBoardingCustomer() throws IOException {
        String requestBody = FileUtils.readFileToString(new java.io.File("testFiles/onboarding/onboarding_api.txt"), StandardCharsets.UTF_8);
        String uniqueId = System.currentTimeMillis() + UUID.randomUUID().toString().replace("-", "").substring(0, 4);
        requestBody = requestBody.replace("uniqueId", uniqueId);
        ScenarioDataContainer.getInstance().putValue("requestBody", requestBody);
        ScenarioDataContainer.getInstance().putValue("id", uniqueId);
    }
}