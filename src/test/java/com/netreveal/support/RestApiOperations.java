package com.netreveal.support;

import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.fasterxml.jackson.dataformat.xml.XmlMapper;
import com.netreveal.pages.CommonNetRevealPage;
import com.util.Config;
import io.restassured.RestAssured;
import io.restassured.response.Response;

import java.io.*;

import java.util.*;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

public class RestApiOperations extends CommonNetRevealPage<RestApiOperations> {

    public static RestApiOperations initRestApiOperations() {
        return new RestApiOperations().get();
    }

    private final ObjectMapper jsonMapper = new ObjectMapper();
    private final XmlMapper xmlMapper = new XmlMapper();
    private final TestDataHandler testDataHandler = TestDataHandler.getInstance();
    private String token;

    public String getToken(String xmlMessage) {
        token = token == null ? sendPostRequestToGetToken(xmlMessage) : token;
        return token;
    }

    public String sendPostRequestToGetToken(String xmlMessage) {
        String username = Config.getRestApiLoginName();
        String password = Config.getRestApiPassword();
        String url = Config.getRestApiUrlToGetToken(xmlMessage);

        Response response = RestAssured.given()
                .auth().preemptive().basic(username, password)
                .header("Content-Type", "application/x-www-form-urlencoded")
                .post(url)
                .andReturn();

        String responseString = response.getBody().asString();

        // Parse JSON and handle errors
        ObjectMapper objectMapper = new ObjectMapper();
        JsonNode root;
        try {
            root = objectMapper.readTree(responseString);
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
            Response response = RestAssured.given()
                    .baseUri(Config.getRestApiUrlToProcessRtMessage(xmlMessage))
                    .header("Content-Type", "application/xml")
                    .header("Accept", "*/*")
                    .header("Accept-Encoding", "gzip, deflate, br")
                    .header("Authorization", "Bearer " + getToken(xmlMessage))
                    .body(xmlMessage)
                    .post();
            //Sometimes necessary for manually checking response, left commented
            //System.out.println(response.getBody().asString());
            return response.getBody().asString();
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }

    public LinkedHashMap<String, String> getRtMessageProcessInfoFromResponseBody(String xmlResponseBody) {
        LinkedHashMap<String, String> wlmResultValues = new LinkedHashMap<>();
        wlmResultValues.put("atTransactionGroupId", testDataHandler.getElementTextFromXmlByXpath(xmlResponseBody,
                "/results//key[text()='trxId']//following-sibling::value"));
        Pattern pattern = Pattern.compile("<code>(.*?)</code>");
        Matcher matcher = pattern.matcher(testDataHandler.getElementTextFromXmlByXpath(xmlResponseBody,
                "//function[@name='ADD-TO-RESPONSE']/resultItem/property[key='alertMatchData']/value"));
        wlmResultValues.put("hitOrNot", matcher.find() ? matcher.group(1) : null);
        matcher = pattern.matcher(testDataHandler.getElementTextFromXmlByXpath(xmlResponseBody,
                "//function[@name='WLM-PROCESS']/resultItem/property[key='code']/value"));
        wlmResultValues.put("code", matcher.find() ? matcher.group(1) : null);
        return wlmResultValues;
    }

    public void sendRtMessagesFileViaRestAndStoreResponseInfo(String xmlMessagesFileName) {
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
                    String responseBody = sendRequestToProcessRtMessage(fullMessage);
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
}
