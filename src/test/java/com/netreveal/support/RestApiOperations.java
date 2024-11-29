package com.netreveal.support;

import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.fasterxml.jackson.dataformat.xml.XmlMapper;
import com.netreveal.pages.CommonNetRevealPage;
import com.util.Config;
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

    public void sendRtSwiftMessageFileViaRestAndStoreResponseInfo(String messageFileName)
            throws IOException, ParserConfigurationException, SAXException {
        String filePath = Config.getRealTimeMessagesFolderPath() + File.separator + messageFileName;
        String xmlContent = new String(Files.readAllBytes(Paths.get(filePath)));

        // Parse the XML
        DocumentBuilderFactory factory = DocumentBuilderFactory.newInstance();
        DocumentBuilder builder = factory.newDocumentBuilder();
        Document doc = builder.parse(new java.io.ByteArrayInputStream(xmlContent.getBytes()));
    }
}
