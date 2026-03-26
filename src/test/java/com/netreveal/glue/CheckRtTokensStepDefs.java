package com.netreveal.glue;

import io.cucumber.java.en.Given;
import io.cucumber.java.en.When;
import io.cucumber.java.en.Then;
import com.util.Config;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;

import java.net.URI;
import java.net.http.HttpClient;
import java.net.http.HttpRequest;
import java.net.http.HttpResponse;
import java.util.Base64;

import com.fasterxml.jackson.databind.ObjectMapper;
import com.fasterxml.jackson.databind.JsonNode;

import static org.junit.Assert.assertEquals;

public class CheckRtTokensStepDefs {
    private static final Logger logger = LogManager.getLogger(CheckRtTokensStepDefs.class);
    private String rt1Token;
    private String rt2Token;
    private String rtLbToken;
    private boolean validationEnabled = false;

    @Given("RT tokens validation is enabled")
    public void enableValidation() {
        validationEnabled = true;
        logger.debug("RT tokens validation enabled");
        System.out.println("RT tokens validation enabled");
    }

    @When("I request an access token from RT1")
    public void requestTokenFromRt1() {
        if (validationEnabled) {
            rt1Token = getTokenFromRt(Config.getRtServerHost(), Config.getRestApiLoginName(), Config.getRestApiPassword());
            logger.debug("RT1 token: {}", rt1Token);
            System.out.println("RT1 token:" + rt1Token);
        }
    }

    @When("I request an access token from RT2")
    public void requestTokenFromRt2() {
        if (validationEnabled) {
            rt2Token = getTokenFromRt(Config.getRt2ServerHost(), Config.getRestApiLoginName(), Config.getRestApiPassword());
            logger.debug("RT2 token: {}", rt2Token);
            System.out.println("RT2 token:" + rt2Token);
        }
    }

    @When("I request an access token from RT-LB")
    public void requestTokenFromRtLb() {
        if (validationEnabled) {
            rtLbToken = getTokenFromRt(Config.getRtLbServerHost(), Config.getRestApiLoginName(), Config.getRestApiPassword());
            logger.debug("RL-LB token: {}", rtLbToken);
            System.out.println("RL-LB token:" + rtLbToken);
        }
    }

    @Then("the access tokens from RT1, RT2 and RT-LB should match")
    public void tokensShouldMatch() {
        if (validationEnabled) {
            logger.debug("Comparing tokens: RT1={}, RT2={}, RT-LB={}", rt1Token, rt2Token, rtLbToken);
            if (rtLbToken == null) {
                logger.warn("RT-LB token nie został pobrany – pomijam porównanie z load balancerem");
                assertEquals("Access tokens from RT nodes do not match: RT1=" + rt1Token + ", RT2=" + rt2Token, rt1Token, rt2Token);
            } else {
                assertEquals("Access tokens from RT nodes do not match: RT1=" + rt1Token + ", RT2=" + rt2Token + ", RT-LB=" + rtLbToken, rt1Token, rt2Token);
                assertEquals("Access tokens from RT nodes do not match: RT1=" + rt1Token + ", RT-LB=" + rtLbToken, rt1Token, rtLbToken);
            }
        }
    }

    private String getTokenFromRt(String rtHost, String user, String pass) {
        try {
            String effectiveUser = (user == null || user.isEmpty()) ? "admin" : user;
            String effectivePass = (pass == null || pass.isEmpty()) ? "secret" : pass;
            String url = "http://" + rtHost + ":8080/netreveal/rest-external/oauth/token?grant_type=client_credentials";
            String keys = effectiveUser + ":" + effectivePass;
            String encodedKeys = Base64.getEncoder().encodeToString(keys.getBytes());
            logger.debug("Requesting token from URL: {} with Authorization: Basic {}", url, encodedKeys);
            HttpClient httpClient = HttpClient.newHttpClient();
            HttpRequest request = HttpRequest.newBuilder()
                    .uri(URI.create(url))
                    .header("Authorization", "Basic " + encodedKeys)
                    .POST(HttpRequest.BodyPublishers.noBody())
                    .build();
            HttpResponse<String> response = httpClient.send(request, HttpResponse.BodyHandlers.ofString());
            logger.debug("RT response body: {}", response.body());
            ObjectMapper jsonMapper = new ObjectMapper();
            JsonNode root = jsonMapper.readTree(response.body());
            if (root.has("error")) {
                logger.error("Response ERROR description: {}", root.get("error_description").asText());
                throw new RuntimeException("Response ERROR description: " + root.get("error_description").asText());
            }
            if (root.has("access_token")) {
                return root.get("access_token").asText();
            }
            logger.error("No access_token found in response: {}", response.body());
            throw new RuntimeException("No access_token found in response: " + response.body());
        } catch (Exception e) {
            logger.error("Token request failed for host: {}", rtHost, e);
            throw new RuntimeException("Token request failed for host: " + rtHost, e);
        }
    }
}