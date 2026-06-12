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
import java.math.BigInteger;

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
        try (BufferedReader reader = new BufferedReader(new FileReader(xmlMessagesFileName))) {
            Map<String, Map<String, String>> responseInfo = new HashMap<>();
            String line;
            int messageCounter = 0;
            while ((line = reader.readLine()) != null && !line.equals("")) {
                messageCounter++;
                System.out.println("[DEBUG][RT][SEND][" + messageCounter + "] payload=" + line);

                String responseBody = sendRequestToProcessRtMessage(line);
                System.out.println("[DEBUG][RT][RECV][" + messageCounter + "] response=" + responseBody);

                String messageId = testDataHandler.getElementTextFromXmlByXpath(line, "//Message/Id");
                Map<String, String> processInfo = getRtMessageProcessInfoFromResponseBody(responseBody);
                responseInfo.put(messageId, processInfo);

                String alertId = getRtMessageAlertIdInfoFromResponseBody(responseBody);
                scenarioDataContainer.putValue("alertId", alertId);

                boolean isResponseProper = responseBody != null
                        && !responseBody.isBlank()
                        && processInfo.get("messageResult") != null
                        && !processInfo.get("messageResult").isBlank();

                System.out.println("[DEBUG][RT][CHECK][" + messageCounter + "] messageId=" + messageId
                        + ", alertId=" + alertId
                        + ", messageResult=" + processInfo.get("messageResult")
                        + ", proper=" + isResponseProper);
            }
            scenarioDataContainer.putMapOfMaps("responseInfo", responseInfo);
            Thread.sleep(200);
        } catch (IOException e) {
            e.printStackTrace();
        }
    }

    public void sendXmlRtMessagesViaRestApiFromLinkFileAndUseCustomerAndCustomerFromFiles(
            String xmlMessagesFileName, String customer1FilePath, String customer2FilePath) {
        try (BufferedReader reader = new BufferedReader(new FileReader(xmlMessagesFileName));
                BufferedReader readerParent = new BufferedReader(new FileReader(customer1FilePath));
                BufferedReader readerChild = new BufferedReader(new FileReader(customer2FilePath))) {
            String line = reader.readLine();
            String lineParent = readerParent.readLine();
            String lineChild = readerChild.readLine();
            Map<String, Map<String, String>> responseInfo = new HashMap<>();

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
                System.out.println(getRtMessageProcessInfoFromResponseBody(responseBody));
                line = reader.readLine();
            }
            scenarioDataContainer.putMapOfMaps("responseInfo", responseInfo);
        } catch (IOException e) {
            e.printStackTrace();
        }
    }

    public void modifyXMLCustomerSourceUniqueId(String filePath) throws Exception {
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

    private static final Pattern ITERATION_SUFFIX_PATTERN = Pattern.compile("(?<=[_-])\\d+$");

    public void modifyXML(String filePath) throws Exception {
        modifyXML(filePath, true);
    }

    public void modifyXML(String filePath, boolean softMode) throws Exception {
        String line;
        try (BufferedReader reader = new BufferedReader(new FileReader(filePath))) {
            line = reader.readLine();
        }

        if (line == null || line.isEmpty()) {
            return;
        }

        String tempLine = line.replace("\\", "\\\\");

        LinkedHashMap<String, String> presentTagValues = new LinkedHashMap<>();
        List<String> supportedTags = Arrays.asList(
                "Id",
                "CustomerSourceUniqueId",
                "CustomerSourceRefId",
                "CustomerSourceUniqueId1",
                "CustomerSourceUniqueId2",
                "parentID");

        for (String tag : supportedTags) {
            String value = findSubstringBetween(tempLine, "<" + tag + ">", "</" + tag + ">");
            if (value != null) {
                presentTagValues.put(tag, value);
            }
        }

        String messageId = presentTagValues.get("Id");
        if (messageId == null) {
            if (softMode) {
                System.out.println("[WARN][modifyXML] Missing required <Id> in file: "
                        + filePath + ". Skipping update.");
                return;
            }
            throw new IllegalArgumentException("Tag <Id> is required in file: " + filePath);
        }

        String baseIteration = extractTrailingIteration(messageId);
        if (baseIteration == null) {
            if (softMode) {
                System.out.println("[WARN][modifyXML] <Id> has no iteration suffix in file: " + filePath
                        + ". Value=" + messageId + ". Skipping update.");
                return;
            }
            throw new IllegalArgumentException("Tag <Id> has no iteration suffix after '_' or '-': " + messageId);
        }

        LinkedHashMap<String, String> tagsToUpdate = new LinkedHashMap<>();
        for (Map.Entry<String, String> entry : presentTagValues.entrySet()) {
            String currentIteration = extractTrailingIteration(entry.getValue());
            if (currentIteration == null) {
                if (softMode) {
                    System.out.println("[WARN][modifyXML] Tag <" + entry.getKey()
                            + "> has no iteration suffix, leaving unchanged. Value=" + entry.getValue());
                    continue;
                }
                throw new IllegalArgumentException("Tag <" + entry.getKey()
                        + "> has no iteration suffix after '_' or '-': " + entry.getValue());
            }
            if (!baseIteration.equals(currentIteration)) {
                if (softMode) {
                    System.out.println("[WARN][modifyXML] Iteration mismatch in file " + filePath + ": <Id>="
                            + baseIteration + ", <" + entry.getKey() + ">=" + currentIteration
                            + ". Tag will be aligned to next Id iteration.");
                } else {
                    throw new IllegalArgumentException("Iteration mismatch in file " + filePath + ": <Id>="
                            + baseIteration + ", <" + entry.getKey() + ">=" + currentIteration);
                }
            }

            tagsToUpdate.put(entry.getKey(), entry.getValue());
        }

        String nextIteration = incrementIteration(baseIteration);
        LinkedHashMap<String, String> updatedTagValues = new LinkedHashMap<>();

        for (Map.Entry<String, String> entry : tagsToUpdate.entrySet()) {
            String updatedValue = replaceTrailingIteration(entry.getValue(), nextIteration);
            tempLine = tempLine.replace(entry.getValue(), updatedValue);
            updatedTagValues.put(entry.getKey(), updatedValue);
            System.out.println("Updated " + entry.getKey() + ": " + updatedValue);
        }

        if (updatedTagValues.containsKey("Id")) {
            scenarioDataContainer.putValue("messageId", updatedTagValues.get("Id"));
        }
        if (updatedTagValues.containsKey("CustomerSourceUniqueId")) {
            scenarioDataContainer.putValue("customerId", updatedTagValues.get("CustomerSourceUniqueId"));
        }
        if (updatedTagValues.containsKey("CustomerSourceRefId")) {
            scenarioDataContainer.putValue("customerRefId", updatedTagValues.get("CustomerSourceRefId"));
        }
        if (updatedTagValues.containsKey("CustomerSourceUniqueId1")) {
            scenarioDataContainer.putValue("CustomerSourceUniqueId1", updatedTagValues.get("CustomerSourceUniqueId1"));
        }
        if (updatedTagValues.containsKey("CustomerSourceUniqueId2")) {
            scenarioDataContainer.putValue("CustomerSourceUniqueId2", updatedTagValues.get("CustomerSourceUniqueId2"));
        }
        if (updatedTagValues.containsKey("parentID")) {
            scenarioDataContainer.putValue("parentID", updatedTagValues.get("parentID"));
        }

        updateFile(filePath, tempLine);
    }

    private static String extractTrailingIteration(String value) {
        if (value == null) {
            return null;
        }

        Matcher matcher = ITERATION_SUFFIX_PATTERN.matcher(value);
        return matcher.find() ? matcher.group() : null;
    }

    private static String replaceTrailingIteration(String value, String newIteration) {
        if (value == null || newIteration == null) {
            return value;
        }

        return value.replaceFirst("(?<=[_-])\\d+$", newIteration);
    }

    private static String incrementIteration(String currentIteration) {
        BigInteger nextNumber = new BigInteger(currentIteration).add(BigInteger.ONE);
        return String.format("%0" + currentIteration.length() + "d", nextNumber);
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
