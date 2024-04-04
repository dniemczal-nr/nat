package com.netreveal.support;

import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.fasterxml.jackson.dataformat.xml.XmlMapper;
import com.netreveal.pages.CommonNetRevealPage;
import com.util.Config;

import java.io.*;
import java.net.URI;
import java.net.http.HttpClient;
import java.net.http.HttpRequest;
import java.net.http.HttpResponse;
import java.util.*;
import java.util.regex.Pattern;
import java.util.regex.Matcher;

public class RestApiOperations extends CommonNetRevealPage<RestApiOperations> {

    public static RestApiOperations initRestApiOperations() {
        return new RestApiOperations().get();
    }

    private final ObjectMapper jsonMapper = new ObjectMapper();
    private final XmlMapper xmlMapper = new XmlMapper();
    private final TestDataHandler testDataHandler = new TestDataHandler();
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
        } catch (IOException | InterruptedException e) {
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

    public Map<String, String> getRtMessageProcessInfoFromResponseBody(String xmlResponseBody) {
        xmlResponseBody = xmlResponseBody.replace("\\n", "");
        xmlResponseBody = xmlResponseBody.replace("\"", "");
        String extractedWlmResult = testDataHandler.getElementTextFromXmlByXpath(xmlResponseBody,
                "/result/message");
        Map<String, String> wlmResultValues = new HashMap<>();

        //wlmResultValues.put("messageResult", testDataHandler.getElementTextFromXmlByXpath(xmlResponseBody,
        //"/results//key[text()='trxId']//following-sibling::value"));
        //wlmResultValues.put("hitOrNot", testDataHandler.getElementTextFromXmlByXpath(extractedWlmResult, "//code"));

        wlmResultValues.put("messageResult", extractedWlmResult);

        return wlmResultValues;
    }

    public String getRtMessageAlertIdInfoFromResponseBody(String xmlResponseBody) {
        xmlResponseBody = xmlResponseBody.replace("\\n", "");
        xmlResponseBody = xmlResponseBody.replace("\"", "");
        String extractedWlmResult = testDataHandler.getElementTextFromXmlByXpath(xmlResponseBody,
                "/result/alertID");
        Map<String, String> wlmResultValues = new HashMap<>();

        //wlmResultValues.put("messageResult", testDataHandler.getElementTextFromXmlByXpath(xmlResponseBody,
        //"/results//key[text()='trxId']//following-sibling::value"));
        //wlmResultValues.put("hitOrNot", testDataHandler.getElementTextFromXmlByXpath(extractedWlmResult, "//code"));

        wlmResultValues.put("messageResult", extractedWlmResult);

        return extractedWlmResult;
    }

    public void sendRtMessagesFileViaRestAndStoreResponseInfo(String xmlMessagesFileName) throws InterruptedException {
        BufferedReader reader;
        Map<String, Map<String, String>> responseInfo = new HashMap<>();

        try {
            reader = new BufferedReader(new FileReader(xmlMessagesFileName));
            String line = reader.readLine();
            while (line != null && !line.equals("")) {
                String responseBody = sendRequestToProcessRtMessage(line);
                String messageId = testDataHandler.getElementTextFromXmlByXpath(line, "//Message/Id");
                responseInfo.put(messageId, getRtMessageProcessInfoFromResponseBody(responseBody));
                scenarioDataContainer.putValue("alertId", getRtMessageAlertIdInfoFromResponseBody(responseBody));
                line = reader.readLine();
                System.out.println(getRtMessageProcessInfoFromResponseBody(responseBody));
            }
            reader.close();
        } catch (IOException e) {
            e.printStackTrace();
        }
        scenarioDataContainer.putMapOfMaps("responseInfo", responseInfo);
    }

    public void sendXmlRtMessagesViaRestApiFromLinkFileAndUseCustomerAndCustomerFromFiles(String xmlMessagesFileName,
                                             String customer1FilePath, String customer2FilePath) {
        BufferedReader reader;
        BufferedReader readerParent;
        BufferedReader readerChild;
        Map<String, Map<String, String>> responseInfo = new HashMap<>();

        try {
            reader = new BufferedReader(new FileReader(xmlMessagesFileName));
            String line = reader.readLine();
            readerParent = new BufferedReader(new FileReader(customer1FilePath));
            String lineParent = readerParent.readLine();
            readerChild = new BufferedReader(new FileReader(customer2FilePath));
            String lineChild = readerChild.readLine();

            if (lineParent.length() > 0 && lineChild.length() > 0) {
                String startString = "<CustomerSourceUniqueId1>";
                String endString = "</CustomerSourceUniqueId1>";
                String result = findSubstringBetween(line, startString, endString);
                startString = "<CustomerSourceUniqueId>";
                endString = "</CustomerSourceUniqueId>";
                String resultChild = findSubstringBetween(lineChild, startString, endString);
                line = line.replaceAll(result, resultChild);

                startString = "<CustomerSourceUniqueId2>";
                endString = "</CustomerSourceUniqueId2>";
                result = findSubstringBetween(line, startString, endString);
                startString = "<CustomerSourceUniqueId>";
                endString = "</CustomerSourceUniqueId>";
                String resultParent = findSubstringBetween(lineParent, startString, endString);
                line = line.replaceAll(result, resultParent);
            }

            while (line != null && !line.equals("")) {
                String responseBody = sendRequestToProcessRtMessage(line);
                String messageId = testDataHandler.getElementTextFromXmlByXpath(line, "//Message/Id");
                responseInfo.put(messageId, getRtMessageProcessInfoFromResponseBody(responseBody));
                scenarioDataContainer.putValue("alertId", getRtMessageAlertIdInfoFromResponseBody(responseBody));
                line = reader.readLine();
                System.out.println(getRtMessageProcessInfoFromResponseBody(responseBody));
            }
            reader.close();
        } catch (IOException e) {
            e.printStackTrace();
        }
        scenarioDataContainer.putMapOfMaps("responseInfo", responseInfo);
    }

    public void modifyXML(String filePath) throws Exception {
        BufferedReader reader;
        reader = new BufferedReader(new FileReader(filePath));
        String line = reader.readLine();
        line = line.replace("\\", "\\\\");
        if (line.length() > 0) {
            String startString = "<CustomerSourceUniqueId>";
            String endString = "</CustomerSourceUniqueId>";
            String result = findSubstringBetween(line, startString, endString);
            String tempLine = line;
            Pattern pattern = Pattern.compile("(?<=_)\\d*$|(?<=-)\\d*$");
            Matcher matcher = pattern.matcher(result);

            if (matcher.find()) {

                String originalNumbers = matcher.group();
                String updatedNumbers = String.format("%0" + originalNumbers.length() + "d",
                        Integer.parseInt(originalNumbers) + 1);
                String updatedString = result.replaceAll("(?<=_)\\d*$|(?<=-)\\d*$", updatedNumbers);
                tempLine = tempLine.replaceAll(Pattern.quote(result), updatedString);
                scenarioDataContainer.putValue("customerId", findSubstringBetween(tempLine, startString, endString));
                System.out.println(findSubstringBetween(tempLine, startString, endString));
            }

            updateFile(filePath, tempLine);
        }
    }

    public void sendTempXML(String filePath, String tag, String content) throws Exception {
        BufferedReader reader;
        reader = new BufferedReader(new FileReader(filePath));
        Map<String, Map<String, String>> responseInfo = new HashMap<>();
        String line = reader.readLine();
        String tempLine = line;
        if (line.length() > 0) {
            String startString = "<" + tag + ">";
            String endString = "</" + tag + ">";
            String result = findSubstringBetween(line, startString, endString) + "<";
            tempLine = line;

            tempLine = tempLine.replaceAll(result, content + "<");
            System.out.println(tempLine);
        }
        try {
            while (tempLine != null && !tempLine.equals("")) {
                String responseBody = sendRequestToProcessRtMessage(tempLine);
                String messageId = testDataHandler.getElementTextFromXmlByXpath(tempLine, "//Message/Id");
                responseInfo.put(messageId, getRtMessageProcessInfoFromResponseBody(responseBody));
                scenarioDataContainer.putValue("alertId", getRtMessageAlertIdInfoFromResponseBody(responseBody));
                tempLine = reader.readLine();
                System.out.println(getRtMessageProcessInfoFromResponseBody(responseBody));
            }
            reader.close();
        } catch (IOException e) {
            e.printStackTrace();
        }

        scenarioDataContainer.putMapOfMaps("responseInfo", responseInfo);
    }

    private static String findSubstringBetween(String input, String start, String end) {
        int startIndex = input.indexOf(start);
        int endIndex = input.indexOf(end);

        if (startIndex != -1 && endIndex != -1 && startIndex < endIndex) {
            return input.substring(startIndex + start.length(), endIndex);
        } else {
            return null;
        }
    }


    private void updateFile(String filePath, String updatedString) {
        try (FileWriter fileWriter = new FileWriter(filePath);
                BufferedWriter bufferedWriter = new BufferedWriter(fileWriter)) {
            bufferedWriter.write(updatedString);

        } catch (IOException e) {
            System.err.println("An error occurred while saving the file: " + e.getMessage());
        }
    }
}

