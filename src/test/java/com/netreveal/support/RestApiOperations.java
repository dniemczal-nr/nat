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
import java.security.cert.X509Certificate;
import java.util.*;
import io.restassured.response.Response;
import io.restassured.RestAssured;

import javax.net.ssl.SSLContext;
import javax.net.ssl.SSLParameters;
import javax.net.ssl.TrustManager;
import javax.net.ssl.X509TrustManager;

public class RestApiOperations extends CommonNetRevealPage<RestApiOperations> {

    public static RestApiOperations initRestApiOperations() {
        return new RestApiOperations().get();
    }

    private final ObjectMapper jsonMapper = new ObjectMapper();
    private final XmlMapper xmlMapper = new XmlMapper();
    private final TestDataHandler testDataHandler = TestDataHandler.getInstance();
    private String token;
    private final List<Response> ispResponses = new ArrayList<>();

    public String getToken() {
        token = token == null ? sendPostRequestToGetToken() : token;
        return token;
    }

    public String getIspToken() {
        token = token == null ? sendPostRequestToGetIspToken() : token;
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
            if (root.get("error").asText() != null) {
                throw new RuntimeException("Response ERROR description:" + root.get("error_description").asText());
            }
        } catch (Exception e) {
            throw new RuntimeException(e);
        }
        return root.get("access_token").asText();
    }
    public String sendPostRequestToGetIspToken() {

        System.setProperty(
                "jdk.internal.httpclient.disableHostnameVerification",
                "true"
        );

        String keys = Config.getRestApiLoginName() + ":" + Config.getRestApiPassword();
        String encodedKeys = Base64.getEncoder().encodeToString(keys.getBytes());

        try {
            TrustManager[] trustAllCerts = new TrustManager[]{
                    new X509TrustManager() {
                        public X509Certificate[] getAcceptedIssuers() { return null; }
                        public void checkClientTrusted(X509Certificate[] certs, String authType) {}
                        public void checkServerTrusted(X509Certificate[] certs, String authType) {}
                    }
            };

            SSLContext sslContext = SSLContext.getInstance("TLS");
            sslContext.init(null, trustAllCerts, new java.security.SecureRandom());

            HttpClient httpClient = HttpClient.newBuilder()
                    .sslContext(sslContext)
                    .build();

            HttpRequest request = HttpRequest.newBuilder()
                    .uri(URI.create(Config.getRestApiUrlToGetIspToken()))
                    .headers(
                            "Content-Type", "application/json",
                            "Authorization", "Basic " + encodedKeys
                    )
                    .POST(HttpRequest.BodyPublishers.noBody())
                    .build();

            HttpResponse<String> response =
                    httpClient.send(request, HttpResponse.BodyHandlers.ofString());

            JsonNode root = jsonMapper.readTree(response.body());

            if (root.has("error")) {
                throw new RuntimeException(
                        "Response ERROR: " + root.get("error_description").asText()
                );
            }

            return root.get("access_token").asText();

        } catch (Exception e) {
            throw new RuntimeException(e);
        }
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
        String extractedWlmResult = testDataHandler.getElementTextFromXmlByXpath(xmlResponseBody,
                "/results//function[@name='ADD-TO-RESPONSE']//value");
        Map<String, String> wlmResultValues = new HashMap<>();

        wlmResultValues.put("atTransactionGroupId", testDataHandler.getElementTextFromXmlByXpath(xmlResponseBody,
                "/results//key[text()='trxId']//following-sibling::value"));
        wlmResultValues.put("hitOrNot", testDataHandler.getElementTextFromXmlByXpath(extractedWlmResult, "//code"));

        return wlmResultValues;
    }

    public void sendRtMessagesFileViaRestAndStoreResponseInfo(String xmlMessagesFileName) {
        BufferedReader reader;
        Map<String, Map<String, String>> responseInfo = new HashMap<>();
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
        scenarioDataContainer.putMap("responseInfo", responseInfo);
    }

    public Response sendIspRequest(String jsonBody) {
        try {
            String url = Config.getRestApiUrlToProcessJsonRtMessage();

            Response response = RestAssured.given()
                    .baseUri(url)
                    .header("Authorization", "Bearer " + getIspToken())
                    .header("Content-Type", "application/json")
                    .header("Accept", "application/json")
                    .body(jsonBody)
                    .post();

            logger.info("ISP response status: {}", response.getStatusCode());
            logger.debug("ISP response body: {}", response.getBody().asString());

            return response;

        } catch (Exception e) {
            logger.error("Error while sending ISP request", e);
            throw new RuntimeException(e);
        }
    }


    public void sendIspMessagesFromFile (String fileName) {
        try {
            InputStream inputStream = getClass()
                    .getClassLoader()
                    .getResourceAsStream(fileName);

            if (inputStream == null) {
                throw new RuntimeException("File not found: " + fileName);
            }

            BufferedReader reader = new BufferedReader(new InputStreamReader(inputStream));

            String line;
            int counter = 0;

            while ((line = reader.readLine()) != null) {

                if (line.trim().isEmpty()) {
                    continue;
                }

                counter++;

                logger.info("Sending message #{}: {}", counter, line);

                Response response = sendIspRequest(line);

                ispResponses.add(response);

                logger.info("Response status: {}", response.getStatusCode());
                logger.debug("Response body: {}", response.getBody().asString());
            }

            logger.info("Total messages SENT: {}", counter);

        } catch (Exception e) {
            logger.error("Error while sending ISP batch messages", e);
            throw new RuntimeException(e);
        }
    }

    public List<Response> getIspResponses() {
        return ispResponses;
    }

}
