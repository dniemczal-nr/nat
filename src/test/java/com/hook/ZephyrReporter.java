package com.hook;

import io.cucumber.java.After;
import io.cucumber.java.Scenario;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.apache.http.HttpResponse;
import org.apache.http.client.methods.HttpPost;
import org.apache.http.entity.StringEntity;
import org.apache.http.impl.client.CloseableHttpClient;
import org.apache.http.impl.client.HttpClients;

import java.nio.charset.StandardCharsets;

public class ZephyrReporter {

    private static final Logger logger = LogManager.getLogger(ZephyrReporter.class);
    
    // Zephyr for Jira Cloud JWT authentication fields
    private static final String ZEPHYR_ACCESS_KEY = "OWRlOWEzOTMtM2Q4Ni0zYjBhLWFlNTMtNDVhOGY4MmIyYj"
            + "Y2IDcxMjAyMCUzQTVmZGQ0MWJlLTM4NDAtNDIyNi1iY2VjLTMxMjI5NDgxMzczMSBVU0VSX0RFRkFVTFRfTkFNRQ";
    private static final String ZEPHYR_SECRET_KEY = "vQUKv94ppOVxX9VPaA4iivnUTpbkpB1OYKtzbcpVVbo";
    private static final String ZEPHYR_ACCOUNT_ID = "712020:5fdd41be-3840-4226-bcec-312294813731";
    private static final String ZEPHYR_BASE_URL = "https://prod-api.zephyr4jiracloud.com/connect";

    // Helper method to generate JWT for Zephyr Cloud
    private String generateZephyrJWT(String method, String uri, long expirationInSec) {
        try {
            long issuedAt = System.currentTimeMillis() / 1000L;
            long exp = issuedAt + expirationInSec;
            String canonicalPath = uri;
            // JWT claims for Zephyr
            return io.jsonwebtoken.Jwts.builder()
                    .setIssuedAt(new java.util.Date(issuedAt * 1000))
                    .setExpiration(new java.util.Date(exp * 1000))
                    .claim("sub", ZEPHYR_ACCOUNT_ID)
                    .claim("qsh", getQsh(method, canonicalPath))
                    .signWith(io.jsonwebtoken.SignatureAlgorithm.HS256, ZEPHYR_SECRET_KEY.getBytes())
                    .compact();
        } catch (Exception e) {
            logger.error("Failed to generate JWT for Zephyr Cloud", e);
            return null;
        }
    }

    // Helper to generate QSH (Query String Hash) for Zephyr JWT
    private String getQsh(String method, String uri) {
        try {
            String canonicalRequest = method.toUpperCase() + "&" + uri + "&";
            java.security.MessageDigest md = java.security.MessageDigest.getInstance("SHA-256");
            byte[] hash = md.digest(canonicalRequest.getBytes(java.nio.charset.StandardCharsets.UTF_8));
            StringBuilder hexString = new StringBuilder();
            for (byte b : hash) {
                String hex = Integer.toHexString(0xff & b);
                if (hex.length() == 1) {
                    hexString.append('0');
                }
                hexString.append(hex);
            }
            return hexString.toString();
        } catch (Exception e) {
            logger.error("Failed to generate QSH for Zephyr JWT", e);
            return null;
        }
    }

    @After
    public void reportResult(Scenario scenario) {
        String issueId = scenario.getSourceTagNames().stream()
                .filter(tag -> tag.startsWith("@JIRA-"))
                .map(tag -> tag.replace("@JIRA-", ""))
                .findFirst()
                .orElse(null);

        if (issueId == null) {
            logger.info("No @JIRA- tag found in scenario, skipping Zephyr reporting.");
            return;
        }

        // Zephyr Cloud expects status as integer: 1=Pass, 2=Fail
        int statusInt = scenario.isFailed() ? 2 : 1;
        String scenarioName = scenario.getName();
        String executionDate = java.time.ZonedDateTime.now(java.time.ZoneOffset.UTC)
                .toString();
        // TODO: Set your cycleKey and projectKey below
        String cycleKey = "-1";
        String projectKey = "BHFS";
        String body = "{"
                + "\"status\": " + statusInt + ","
                + "\"testCaseKey\": \"" + issueId + "\","
                + "\"cycleKey\": \"" + cycleKey + "\","
                + "\"projectKey\": \"" + projectKey + "\","
                + "\"testScriptResults\": [],"
                + "\"executionTime\": 1,"
                + "\"executionDate\": \"" + executionDate + "\","
                + "\"comment\": \"Automated test: " + scenarioName.replace("\"", "\\\"") + "\"}";

        String apiPath = "/public/rest/api/1.0/execution";
        String fullUrl = ZEPHYR_BASE_URL + apiPath;
        logger.info("Connecting to Zephyr Cloud API at: {}", fullUrl);
        logger.info("Request body: {}", body);

        String jwt = generateZephyrJWT("POST", apiPath, 3600);
        if (jwt == null) {
            logger.error("JWT generation failed, aborting Zephyr reporting.");
            return;
        }

        try (CloseableHttpClient httpClient = HttpClients.createDefault()) {
            HttpPost post = new HttpPost(fullUrl);
            post.setHeader("Content-Type", "application/json");
            post.setHeader("Authorization", "JWT " + jwt);
            post.setHeader("zapiAccessKey", ZEPHYR_ACCESS_KEY);
            // accountId header is NOT required for Zephyr Cloud and may cause auth errors
            post.setEntity(new StringEntity(body, StandardCharsets.UTF_8));

            HttpResponse response = httpClient.execute(post);
            int responseCode = response.getStatusLine().getStatusCode();
            logger.info("Zephyr API response code: {}", responseCode);
            String responseBody = new String(
                    response.getEntity() != null
                            ? response.getEntity().getContent().readAllBytes() : new byte[0],
                    StandardCharsets.UTF_8);
            logger.info("Zephyr API response body: {}", responseBody);

            if (responseCode == 401) {
                logger.error("Authentication failed: check your Zephyr access/secret key and accountId.");
            } else if (responseCode == 403) {
                logger.error("Forbidden: user does not have permission in Zephyr for this action.");
            } else if (responseCode == 404) {
                logger.error("Not Found: endpoint or testCaseKey is incorrect or inaccessible.");
                logger.error("Check if the testCaseKey '{}' exists and is visible to the user.", issueId);
                logger.error("Check if the endpoint '{}' is correct for Zephyr Cloud.", fullUrl);
            } else if (responseCode >= 400) {
                logger.error("Other client/server error: response code {}", responseCode);
            } else {
                logger.info("Result reported successfully to Zephyr for Jira Cloud for test case {}.", issueId);
            }
        } catch (Exception e) {
            logger.error("Exception while sending result to Zephyr. Possible causes:");
            logger.error("- Network connectivity issues");
            logger.error("- Invalid Zephyr Cloud URL or endpoint");
            logger.error("- Invalid authentication details");
            logger.error("Exception: ", e);
        }
    }
}