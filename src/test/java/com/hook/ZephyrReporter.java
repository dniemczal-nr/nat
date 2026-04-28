package com.hook;

import io.cucumber.java.After;
import io.cucumber.java.Scenario;

import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.time.Instant;
import java.util.Base64;
import javax.crypto.Mac;
import javax.crypto.spec.SecretKeySpec;

public class ZephyrReporter {
    static {
        System.out.println("[ZephyrReporter] Class loaded and ready (static block)");
    }

    // Zephyr Squad Cloud JWT Auth config
    private static final String ZEPHYR_BASE_URL = System.getProperty("zephyr.baseUrl", "https://netreveal.atlassian.net/rest/zapi/latest");
    private static final String ZEPHYR_ACCESS_KEY = System.getProperty("zephyr.accessKey", "OWRlOWEzOTMtM2Q4Ni0zYjBhLWFlNTMtNDVhOGY4MmIyYjY2IDcxMjAyMCUzQTVmZGQ0MWJlLTM4NDAtNDIyNi1iY2VjLTMxMjI5NDgxMzczMSBVU0VSX0RFRkFVTFRfTkFNRQ");
    private static final String ZEPHYR_SECRET_KEY = System.getProperty("zephyr.secretKey", "vQUKv94ppOVxX9VPaA4iivnUTpbkpB1OYKtzbcpVVbo");
    private static final String ZEPHYR_ACCOUNT_ID = System.getProperty("zephyr.accountId", "712020:5fdd41be-3840-4226-bcec-312294813731");
    private static final String PROJECT_ID = System.getProperty("zephyr.projectId", "13641");
    private static final String CYCLE_ID = System.getProperty("zephyr.cycleId", "ad4fcecc-c37f-40e3-b8f9-85363cb7554b");

    public ZephyrReporter() {
        System.out.println("[ZephyrReporter] Instance created (constructor)");
    }

    // TEMP: ZephyrReporter disabled in the runner. Re-enable by restoring the @After
    // annotation below. The class itself is kept intact for easy reactivation.
    // @After
    public void reportResult(Scenario scenario) {
        System.out.println("[ZephyrReporter] @After hook triggered for scenario: " + scenario.getName());
        String issueId = extractJiraId(scenario.getSourceTagNames());
        if (issueId == null) {
            System.err.println("[ZephyrReporter] No @JIRA- tag found in scenario: " + scenario.getName() + ". Will not send to Zephyr.");
            // Optionally, you could send a placeholder or skip sending.
            return;
        }
        int status = scenario.isFailed() ? 2 : 1; // 1 = Pass, 2 = Fail (Zephyr Squad convention)
        String payload = buildPayload(issueId, status);
        System.out.println("[ZephyrReporter] Prepared payload: " + payload);
        boolean sent = sendResultToZephyr(payload);
        if (sent) {
            System.out.println("[ZephyrReporter] Test result sent to Zephyr for JIRA ID: " + issueId);
        } else {
            System.err.println("[ZephyrReporter] Failed to send test result to Zephyr for JIRA ID: " + issueId);
        }
    }

    private String extractJiraId(java.util.Collection<String> tags) {
        for (String tag : tags) {
            if (tag.startsWith("@JIRA-")) {
                return tag.replace("@JIRA-", "");
            }
        }
        return null;
    }

    private String buildPayload(String issueId, int status) {
        return "{"
               + "\"status\": " + status
               + ", \"issueId\": \"" + issueId + "\""
               + ", \"cycleId\": \"" + CYCLE_ID + "\""
               + ", \"projectId\": \"" + PROJECT_ID + "\"}";
    }

    private boolean sendResultToZephyr(String payload) {
        String apiPath = "/execution";
        String method = "POST";
        try {
            System.out.println("[ZephyrReporter] Attempting to send result to Zephyr...");
            URL url = new URL(ZEPHYR_BASE_URL + apiPath);
            HttpURLConnection conn = (HttpURLConnection) url.openConnection();
            conn.setRequestMethod(method);
            conn.setRequestProperty("Content-Type", "application/json");
            conn.setRequestProperty("zapiAccessKey", ZEPHYR_ACCESS_KEY);
            conn.setRequestProperty("accountId", ZEPHYR_ACCOUNT_ID);
            String jwt = generateJwtToken(apiPath, method);
            conn.setRequestProperty("Authorization", "JWT " + jwt);
            conn.setDoOutput(true);
            try (OutputStream os = conn.getOutputStream()) {
                os.write(payload.getBytes(StandardCharsets.UTF_8));
            }
            int responseCode = conn.getResponseCode();
            System.out.println("[ZephyrReporter] Send result response code: " + responseCode);
            conn.disconnect();
            return responseCode == 200 || responseCode == 201;
        } catch (Exception e) {
            System.err.println("[ZephyrReporter] Send result failed: " + e.getMessage());
            e.printStackTrace();
            return false;
        }
    }

    // JWT generation for Zephyr Squad Cloud
    private String generateJwtToken(String apiPath, String method) throws Exception {
        long now = Instant.now().getEpochSecond();
        long exp = now + 3600; // 1 hour expiry
        String qsh = sha256Hex(method.toUpperCase() + "&" + apiPath + "&");
        String header = base64UrlEncode("{\"alg\":\"HS256\",\"typ\":\"JWT\"}");
        String payload = base64UrlEncode("{\"sub\":\"" + ZEPHYR_ACCOUNT_ID + "\",\"qsh\":\"" + qsh + "\",\"iss\":\"" + ZEPHYR_ACCESS_KEY + "\",\"exp\":" + exp + ",\"iat\":" + now + "}");
        byte[] signatureBytes = hmacSha256(header + "." + payload, ZEPHYR_SECRET_KEY);
        String signature = base64UrlEncode(signatureBytes);
        return header + "." + payload + "." + signature;
    }

    private static byte[] hmacSha256(String data, String secret) throws Exception {
        Mac mac = Mac.getInstance("HmacSHA256");
        SecretKeySpec secretKeySpec = new SecretKeySpec(secret.getBytes(StandardCharsets.UTF_8), "HmacSHA256");
        mac.init(secretKeySpec);
        return mac.doFinal(data.getBytes(StandardCharsets.UTF_8));
    }

    private String sha256Hex(String data) throws Exception {
        MessageDigest digest = MessageDigest.getInstance("SHA-256");
        byte[] hash = digest.digest(data.getBytes(StandardCharsets.UTF_8));
        return bytesToHex(hash);
    }

    private String base64UrlEncode(String data) {
        return Base64.getUrlEncoder().withoutPadding().encodeToString(data.getBytes(StandardCharsets.UTF_8));
    }

    private String base64UrlEncode(byte[] data) {
        return Base64.getUrlEncoder().withoutPadding().encodeToString(data);
    }

    private String bytesToHex(byte[] bytes) {
        StringBuilder sb = new StringBuilder();
        for (byte b : bytes) {
            sb.append(String.format("%02x", b));
        }
        return sb.toString();
    }
}
