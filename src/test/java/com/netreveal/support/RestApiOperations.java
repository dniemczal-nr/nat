package com.netreveal.support;

import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.fasterxml.jackson.dataformat.xml.XmlMapper;
import com.netreveal.pages.CommonNetRevealPage;
import com.util.Config;
import io.restassured.RestAssured;
import io.restassured.response.Response;
import org.w3c.dom.Document;
import org.xml.sax.SAXException;

import javax.xml.parsers.DocumentBuilder;
import javax.xml.parsers.DocumentBuilderFactory;
import javax.xml.parsers.ParserConfigurationException;
import java.io.*;
import java.net.URI;
import java.net.http.HttpClient;
import java.net.http.HttpRequest;
import java.net.http.HttpResponse;
import java.nio.file.Files;
import java.nio.file.Paths;
import java.util.*;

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

        String keys = Config.getRestApiLoginName() + ":" + Config.getRestApiPassword();

        String encodedKeys = Base64.getEncoder().encodeToString(keys.getBytes());
        HttpClient httpClient = HttpClient.newHttpClient();

        HttpRequest request = HttpRequest.newBuilder().uri(URI.create(Config.getRestApiUrlToGetToken(xmlMessage)))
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
            Response response = RestAssured.given()
                    .baseUri(Config.getRestApiUrlToProcessRtMessage(xmlMessage))
                    .header("Content-Type", "application/xml")
                    .header("Accept", "*/*")
                    .header("Accept-Encoding", "gzip, deflate, br")
                    .header("Authorization", "Bearer " + getToken(xmlMessage))
                    .body(xmlMessage)
                    .post();
            return response.getBody().asString();
        } catch (Exception e) {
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
