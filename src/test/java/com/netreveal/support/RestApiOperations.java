package com.netreveal.support;

import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.fasterxml.jackson.dataformat.xml.XmlMapper;
import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.api.RestApiClient;
import com.util.Config;
import io.restassured.RestAssured;
import io.restassured.response.Response;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import io.restassured.specification.RequestSpecification;


import java.io.*;
import java.net.URI;
import java.net.http.HttpClient;
import java.net.http.HttpRequest;
import java.net.http.HttpResponse;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.*;
import java.util.Map;

public class RestApiOperations extends CommonNetRevealPage<RestApiOperations> {

    private static final Logger logger = LogManager.getLogger(RestApiOperations.class);

    public static RestApiOperations initRestApiOperations() {
        return new RestApiOperations().get();
    }

    private final ObjectMapper jsonMapper = new ObjectMapper();
    private final XmlMapper xmlMapper = new XmlMapper();
    private final TestDataHandler testDataHandler = TestDataHandler.getInstance();
    private String token;
    private String caastoken;

    public String getToken() {
        token = token == null ? sendPostRequestToGetToken() : token;
        return token;
    }

    public String getCaasToken() {
        caastoken = caastoken == null ? sendCaasPostRequestToGetToken() : caastoken;
        return caastoken;
    }

    public String sendPostRequestToGetToken() {

        String keys = Config.getRestApiLoginName() + ":" + Config.getRestApiPassword();

        String encodedKeys = Base64.getEncoder().encodeToString(keys.getBytes());
        HttpClient httpClient = HttpClient.newHttpClient();

        HttpRequest request = HttpRequest.newBuilder().uri(URI.create(Config.getRestApiUrlToGetToken()))
                .headers("Content-Type", "application/x-www-form-urlencoded", "Authorization", "Basic " + encodedKeys)
                .POST(HttpRequest.BodyPublishers.noBody()).build();
        HttpResponse<?> response = null;
        JsonNode root = null;
        try {
            response = httpClient.send(request, HttpResponse.BodyHandlers.ofString());
            root = jsonMapper.readTree(response.body().toString());
            if (root.has("error")) {
                throw new RuntimeException("Response ERROR description:" + root.get("error_description").asText());
            }
        } catch (Exception e) {
            throw new RuntimeException(e);
        }
        return root.get("access_token").asText();
    }

    public String sendRequestToProcessRtMessage(String xmlMessage) {
        try {
            HttpClient httpClient = HttpClient.newHttpClient();
            HttpRequest request = HttpRequest.newBuilder().uri(URI.create(Config.getRestApiUrlToProcessRtMessage()))
                    .headers("Content-Type", "application/xml", "Authorization", "Bearer " + getToken())
                    .POST(HttpRequest.BodyPublishers.ofString(xmlMessage)).build();

            return httpClient.send(request, HttpResponse.BodyHandlers.ofString()).body();
        } catch (IOException | InterruptedException e) {
            e.printStackTrace();
        }
        return null;
    }

    public LinkedHashMap<String, String> getRtMessageProcessInfoFromResponseBody(String xmlResponseBody) {
        String extractedWlmResult = testDataHandler.getElementTextFromXmlByXpath(xmlResponseBody,
                "/results//function[@name='ADD-TO-RESPONSE']//value");
        LinkedHashMap<String, String> wlmResultValues = new LinkedHashMap<>();

        wlmResultValues.put("atTransactionGroupId", testDataHandler.getElementTextFromXmlByXpath(xmlResponseBody,
                "/results//key[text()='trxId']//following-sibling::value"));
        wlmResultValues.put("hitOrNot", testDataHandler.getElementTextFromXmlByXpath(extractedWlmResult, "//code"));

        return wlmResultValues;
    }

    public void sendRtMessagesFileViaRestAndStoreResponseInfo(String xmlMessagesFileName) {
        BufferedReader reader;
        LinkedHashMap<String, LinkedHashMap<String, String>> responseInfo = new LinkedHashMap<>();
        try {
            reader = new BufferedReader(new FileReader(Config.getRealTimeMessagesFolderPath()
                    + File.separator + xmlMessagesFileName));
            String line = reader.readLine();

            while (line != null && !line.equals("")) {
                String responseBody = sendRequestToProcessRtMessage(line);
                String messageId = testDataHandler.getElementTextFromXmlByXpath(line, "//Message/Id");
                responseInfo.put(messageId, getRtMessageProcessInfoFromResponseBody(responseBody));
                line = reader.readLine();
            }
            reader.close();
        } catch (IOException e) {
            e.printStackTrace();
        }
        scenarioDataContainer.putMapOfMaps("responseInfo", responseInfo);
    }

    //version of sendRtMessagesFileViaRestAndStoreResponseInfo(String xmlMessagesFileName) with restAssured. It works
    //with REST WLM messages (Subject and SWIFT) and CDD
    //it applies to SWIFT messages, which cannot be in posted in one line
    public void sendRtMessagesFileViaRestAssuredAndStoreResponseInfo(String xmlMessagesFileName) {
        BufferedReader reader;
        LinkedHashMap<String, LinkedHashMap<String, String>> responseInfo = new LinkedHashMap<>();
        try {
            reader = new BufferedReader(new FileReader(Config.getRealTimeMessagesFolderPath()
                    + File.separator + xmlMessagesFileName));

            StringBuilder messageBuilder = new StringBuilder();
            String line;
            boolean inMessage = false;

            while ((line = reader.readLine()) != null) {
                if (line.contains("<Message>")) {
                    // Start of a new message
                    inMessage = true;
                    messageBuilder.setLength(0); // Clear the builder for a new message
                }

                if (inMessage) {
                    messageBuilder.append(line).append("\n");
                }

                if (inMessage && line.contains("</Message>")) {
                    // End of a message, process it
                    String fullMessage = messageBuilder.toString();

                    // Process the full message
                    String responseBody = sendRestAssuredRequestToProcessRtMessage(fullMessage);
                    String messageId = testDataHandler.getElementTextFromXmlByXpath(fullMessage, "//Message/Id");
                    responseInfo.put(messageId, getRtMessageProcessInfoFromResponseBody(responseBody));

                    inMessage = false; // Reset for the next message
                }
            }
            reader.close();
        } catch (IOException e) {
            e.printStackTrace();
        }
        scenarioDataContainer.putMapOfMaps("responseInfo", responseInfo);
    }

    public String sendRestAssuredRequestToProcessRtMessage(String xmlMessage) {
        try {
            Response response = RestAssured.given()
                    .baseUri(Config.getRestApiUrlToProcessRtMessage())
                    .header("Content-Type", "application/xml")
                    .header("Accept", "*/*")
                    .header("Accept-Encoding", "gzip, deflate, br")
                    .header("Authorization", "Bearer " + getToken())
                    .body(xmlMessage)
                    .post();
            return response.getBody().asString();
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }

    public String sendCaasPostRequestToGetToken() {

        String keys = Config.getRestCaasApiLoginName() + ":" + Config.getRestCaasApiPassword();

        String encodedKeys = Base64.getEncoder().encodeToString(keys.getBytes());
        RestAssured.useRelaxedHTTPSValidation();
        HttpClient httpClient = HttpClient.newHttpClient();

        HttpRequest request = HttpRequest.newBuilder().uri(URI.create(Config.getRestCaasApiUrlToGetToken()))
                .headers("Content-Type", "application/json", "Authorization", "Basic " + encodedKeys)
                .POST(HttpRequest.BodyPublishers.noBody()).build();
        HttpResponse<?> response = null;
        JsonNode root = null;
        try {
            response = httpClient.send(request, HttpResponse.BodyHandlers.ofString());
            root = jsonMapper.readTree(response.body().toString());
            if (root.has("error")) {
                throw new RuntimeException("Response ERROR description:" + root.get("error_description").asText());
            }
        } catch (Exception e) {
            throw new RuntimeException(e);
        }
        return root.get("access_token").asText();
    }

    public String sendRestAssuredRequestToProcessCaasMessage(String jsonMessage) {
        try {
            logger.info("Sending CaaS request to URL: {}", Config.getRestCaasApiUrlToProcessRtMessage());
            logger.debug("CaaS request payload: {}", jsonMessage);
            Response response = RestAssured.given()
                    .baseUri(Config.getRestCaasApiUrlToProcessRtMessage())
                    .header("Content-Type", "application/json")
                    .header("Accept", "*/*")
                    .header("Accept-Encoding", "gzip, deflate, br")
                    .header("Authorization", "Bearer " + getCaasToken())
                    .body(jsonMessage)
                    .post();
            int statusCode = response.getStatusCode();
            logger.info("CaaS response status code: {}", statusCode);
            String responseBody = response.getBody().asString();
            logger.debug("CaaS response body: {}", responseBody);
            return responseBody;
        } catch (Exception e) {
            logger.error("Error while sending CaaS request", e);
        }
        return null;
    }

    public String sendCaaSMessagesFileViaRestAssuredAndGetResponse(String jsonMessagesFileName) {
        String filePath = Config.getCaasMessagesFolderPath()
                + File.separator + jsonMessagesFileName;
        StringBuilder jsonContent = new StringBuilder();
        try (BufferedReader br = new BufferedReader(new FileReader(filePath))) {
            logger.info("Preparing CaaS request from file: {}", filePath);
            String line;
            while ((line = br.readLine()) != null) {
                jsonContent.append(line).append(System.lineSeparator());
            }
            String template = jsonContent.toString();

            // Apply Postman-like dynamic variables: ${varName}
            Map<String, String> dynamicVars = DynamicDataGenerator.generateDynamicVariables();
            logger.debug("Dynamic variables for CaaS request: {}", dynamicVars);
            for (Map.Entry<String, String> entry : dynamicVars.entrySet()) {
                String placeholder = "${" + entry.getKey() + "}";
                template = template.replace(placeholder, entry.getValue());
            }

            // Backwards compatibility for existing [RND] tokens
            String randomNum = generateCaasUniqueSuffix();
            String body = template.replace("[RND]", randomNum);

            logger.debug("Final CaaS request body (random suffix {}): {}", randomNum, body);

            String response = sendRestAssuredRequestToProcessCaasMessage(body);
            return randomNum + "-" + response;
        } catch (IOException e) {
            logger.error("Error while preparing or sending CaaS request from file: " + filePath, e);
            return null;
        }
    }

    public String getCaasRequestBody(String jsonMessagesFileName) {
        String filePath = Config.getCaasMessagesFolderPath() + File.separator + jsonMessagesFileName;
        StringBuilder jsonContent = new StringBuilder();
        String requestBody;
        try (BufferedReader br = new BufferedReader(new FileReader(filePath))) {
            String line;
            while ((line = br.readLine()) != null) {
                jsonContent.append(line).append(System.lineSeparator());
            }
            Random rand = new Random();
            String randomNum = String.valueOf(rand.nextInt(1000));
            requestBody = jsonContent.toString().replace("[RND]", randomNum);
        } catch (IOException e) {
            throw new RuntimeException("Failed to read CaaS messages file: " + filePath, e);
        }
        return requestBody;
    }


    private Map<String, String> getCaasHeaders() {
        Map<String, String> headers = new HashMap<>();
        headers.put("Content-Type", "application/json");
        headers.put("Accept", "*/*");
        headers.put("Accept-Encoding", "gzip, deflate, br");
        headers.put("Authorization", "Bearer " + getCaasToken());
        return headers;
    }

    public void sendPostRequestToProcessCaasMessage(String requestBody) {
        RestApiClient apiClient = new RestApiClient();
        RequestSpecification spec = RestAssured.given().filter(new RestAssuredLogFilter()).headers(getCaasHeaders());
        Response response = apiClient.post(spec, requestBody);
        ScenarioDataContainer.getInstance().putRestAssuredResponse("response",response);
    }


    private String generateCaasUniqueSuffix() {
        String timestampPart = DateTimeFormatter.ofPattern("yyyyMMddHHmmssSSS")
                .format(LocalDateTime.now());
        Random random = new Random();
        int randomPart = random.nextInt(9000) + 1000; // 4-digit random number
        return timestampPart + randomPart;
    }
}
