package com.netreveal.support;

import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.fasterxml.jackson.dataformat.xml.XmlMapper;
import com.netreveal.pages.CommonNetRevealPage;
import com.util.Config;
import io.restassured.RestAssured;
import io.restassured.response.Response;

import java.io.*;
import java.net.URI;
import java.net.http.HttpClient;
import java.net.http.HttpRequest;
import java.net.http.HttpResponse;
import java.util.*;

public class RestApiOperations extends CommonNetRevealPage<RestApiOperations> {

    public static RestApiOperations initRestApiOperations() {
        return new RestApiOperations().get();
    }

    private final ObjectMapper jsonMapper = new ObjectMapper();
    private final XmlMapper xmlMapper = new XmlMapper();
    private final TestDataHandler testDataHandler = TestDataHandler.getInstance();
    private String token;

    public String getToken() {
        token = token == null ? sendPostRequestToGetToken() : token;
        return token;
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

    public LinkedHashMap<String, String> getCDDRtMessageProcessInfoFromResponseBody(String xml) {

        LinkedHashMap<String, String> result = new LinkedHashMap<>();
        Map<String, String> xpaths = new LinkedHashMap<>();

        xpaths.put("customerId", "//CustomerSourceUniqueId");
        xpaths.put("risk", "//CDDRisk");
        xpaths.put("riskScore", "//CDDRiskScore");
        xpaths.put("eddFlag", "//EDDFlag");
        xpaths.put("correlationId", "//CorrelationId");
        xpaths.put("channelRiskScore", "//ScoreContributions-array-item[Name='Channel Risk']/Score");
        xpaths.put("companyFormRiskScore", "//ScoreContributions-array-item[Name='Company Form Risk']/Score");
        xpaths.put("industrySegmentRiskScore", "//ScoreContributions-array-item[Name='Industry Segment Risk']/Score");
        xpaths.put("corporateGeographyRiskScore", "//ScoreContributions-array-item[contains(Name,'Corporate Geography Risk')]/Score");
        xpaths.put("redFlagsRiskScore", "//ScoreContributions-array-item[contains(Name,'Red Flags Risk')]/Score");
        xpaths.put("accountTypesRiskScore", "//ScoreContributions-array-item[Name='Customer Account Types Risk']/Score");

        xpaths.forEach((key, xpath) ->
                result.put(key,
                        testDataHandler.getElementTextFromXmlByXpath(xml, xpath)));

        System.out.println("CDD RESULT VALUES:");
        result.forEach((key, value) ->
                System.out.println(key + " = " + value));

        return result;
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

    public void sendWLMRtMessagesFileViaRestAndStoreResponseInfo(String xmlMessagesFileName) {
        BufferedReader reader;
        LinkedHashMap<String, LinkedHashMap<String, String>> responseInfo = new LinkedHashMap<>();
        try {
            reader = new BufferedReader(new FileReader(Config.getRealTimeMessagesFolderPath()
                    + File.separator + xmlMessagesFileName));
            String line = reader.readLine();

            while (line != null && !line.equals("")) {
                String responseBody = sendRequestToProcessRtMessage(line);
                System.out.println("Response Body: " + responseBody); // Debug log
                String messageId = testDataHandler.getElementTextFromXmlByXpath(line, "//Message/Id");
                System.out.println("Message ID: " + messageId); // Debug log
                LinkedHashMap<String, String> messageInfo = getRtMessageProcessInfoFromResponseBody(responseBody);
                System.out.println("Message Info: " + messageInfo); // Debug log
                responseInfo.put(messageId, messageInfo);
                line = reader.readLine();
            }
            reader.close();
        } catch (IOException e) {
            e.printStackTrace();
        }
        System.out.println("Final Response Info: " + responseInfo); // Debug log
        scenarioDataContainer.putMapOfMaps("responseInfo", responseInfo);
    }


    public void sendCDDRtMessagesFileViaRestAndStoreResponseInfo(String xmlMessagesFileName) {
        BufferedReader reader;
        LinkedHashMap<String, LinkedHashMap<String, String>> responseInfo = new LinkedHashMap<>();
        try {
            reader = new BufferedReader(new FileReader(Config.getRealTimeMessagesFolderPath()
                    + File.separator + xmlMessagesFileName));
            String line = reader.readLine();

            while (line != null && !line.equals("")) {
                String responseBody = sendRequestToProcessRtMessage(line);
                String messageId = testDataHandler.getElementTextFromXmlByXpath(line, "//Message/Id");
                responseInfo.put(messageId, getCDDRtMessageProcessInfoFromResponseBody(responseBody));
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

    public boolean hasScoreInResponseInfo(String scoreKey) {

        LinkedHashMap<String, LinkedHashMap<String, String>> responseInfo =
                scenarioDataContainer.getMapOfMaps("responseInfo");

        for (Map.Entry<String, LinkedHashMap<String, String>> response : responseInfo.entrySet()) {

            String scoreValue = response.getValue().get(scoreKey);

            System.out.println(
                    "MessageId: " + response.getKey()
                            + ", " + scoreKey
                            + " = " + scoreValue);

            if (scoreValue != null && !scoreValue.isEmpty()) {

                double score = Double.parseDouble(scoreValue);

                if (score > 0.0) {
                    System.out.println(scoreKey + " has score: " + score);
                    return true;
                }

                System.out.println(scoreKey + " has no score (0.0)");
            }
        }

        return false;
    }
}
