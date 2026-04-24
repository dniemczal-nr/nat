package com.netreveal.glue;

import com.netreveal.support.CommonDataHolder;
import com.netreveal.support.ScenarioDataContainer;
import com.netreveal.support.SvnClient;
import com.netreveal.support.TestDataHandler;
import com.util.Config;
import io.cucumber.java.en.When;
import org.apache.commons.lang3.StringEscapeUtils;

import javax.xml.soap.MessageFactory;
import javax.xml.soap.MimeHeaders;
import javax.xml.soap.SOAPConnection;
import javax.xml.soap.SOAPConnectionFactory;
import javax.xml.soap.SOAPMessage;
import java.io.ByteArrayInputStream;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Paths;
import java.util.ArrayList;
import java.util.Base64;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Objects;

import static com.google.common.truth.Truth.assertThat;

public class SoapApiStepDefs {

    @When("I send messages via SOAP API from file {string} and return with {string}")
    public void iSendSoapMessagesViaSOAPApiFromFile(String messagesFileName, String HitNoHit) {
        try {
            // Read the entire SOAP message from the file
            String soapMessageContent = readMessagesFromFile(messagesFileName);

            // Create the SOAP message
            SOAPMessage soapMessage = createSOAPRequest(soapMessageContent);

            // Add Basic Auth header
            addBasicAuthHeader(soapMessage, Config.getSoapUsername(), Config.getSoapPassword());

            // Create a SOAP Connection
            SOAPConnectionFactory soapConnectionFactory = SOAPConnectionFactory.newInstance();

            SOAPConnection soapConnection = soapConnectionFactory.createConnection();
            // The endpoint URL
            String url = Config.getSoapServerHost();

            // Send the SOAP message and receive the response
            SOAPMessage soapResponse = soapConnection.call(soapMessage, url);

            ByteArrayOutputStream out = new ByteArrayOutputStream();
            soapResponse.writeTo(out);
            String message = out.toString("UTF-8");
            String decoded = StringEscapeUtils.unescapeHtml4(message);
            System.out.println(decoded);

            if (Objects.equals(HitNoHit, "HIT")) {
                assertThat(containsHit(decoded)).isTrue();
            } else {
                assertThat(containsNoHit(decoded)).isTrue();
            }

            // Close the connection
            soapConnection.close();
        } catch (Exception e) {
            System.err.println("Error occurred: " + e.getMessage());
            e.printStackTrace();
        }
    }

    @When("I send messages via SOAP API from file {string} and return with {string} and remember transaction IDs")
    public void iSendMultipleSoapMessagesViaSOAPApiAndRememberTrxIds(String messageFiles, String HitNoHit) {
        try {
            List<String> files = List.of(messageFiles.split(","));

            // Retrieve existing IDs from scenarioDataContainer, or start new list
            String existingIdsStr = ScenarioDataContainer.getInstance().getValue("transactionIds");
            List<String> allTrxIds = new ArrayList<>();
            if (existingIdsStr != null && !existingIdsStr.isEmpty()) {
                for (String id : existingIdsStr.replaceAll("[\\[\\]\\s]", "").split(",")) {
                    if (!id.isEmpty()) {
                        allTrxIds.add(id);
                    }
                }
            }

            SvnClient svnClient = new SvnClient();
            for (String messagesFileName : files) {
                String soapMessageContent = svnClient.getFileContentFromSvnRepository(
                        Config.getSvnRealTimeTestMessagesDirectory(), messagesFileName.trim()
                );
                SOAPMessage soapMessage = createSOAPRequest(soapMessageContent);
                addBasicAuthHeader(soapMessage, Config.getSoapUsername(), Config.getSoapPassword());

                SOAPConnectionFactory soapConnectionFactory = SOAPConnectionFactory.newInstance();
                SOAPConnection soapConnection = soapConnectionFactory.createConnection();
                String url = Config.getSoapServerHost();
                SOAPMessage soapResponse = soapConnection.call(soapMessage, url);

                ByteArrayOutputStream out = new ByteArrayOutputStream();
                soapResponse.writeTo(out);
                String message = org.apache.commons.lang3.StringEscapeUtils.unescapeHtml4(out.toString("UTF-8"));
                System.out.println(message);

                String responseFile = "./soap_response_" + System.currentTimeMillis() + ".xml";
                Files.write(Paths.get(responseFile), message.getBytes());

                List<String> trxIds = TestDataHandler.getInstance().extractTrxIdsFromResponseFile(responseFile);
                allTrxIds.addAll(trxIds);

                if (Objects.equals(HitNoHit, "HIT")) {
                    assertThat(containsHit(message)).isTrue();
                } else {
                    assertThat(containsNoHit(message)).isTrue();
                }

                soapConnection.close();
            }
            // Store all transaction IDs for this scenario
            ScenarioDataContainer.getInstance().putValue(
                    "transactionIds",
                    String.join(",", allTrxIds) // stores without brackets/spaces
            );
            System.out.println("DEBUG: All remembered transaction IDs so far: " + allTrxIds);
        } catch (Exception e) {
            System.err.println("Error occurred: " + e.getMessage());
            e.printStackTrace();
        }
    }

    @When("I send messages via SOAP API from files and return with {string} and remember transaction IDs")
    public void iSendMessagesViaSOAPApiFromFilesAndRememberTrxIds(String HitNoHit, io.cucumber.datatable.DataTable dataTable) throws Exception {
        ScenarioDataContainer.clearTransactionIds();
        ScenarioDataContainer.getInstance().putValue("transactionIds", "");

        List<String> files = dataTable.asList();
        List<String> allTrxIds = new ArrayList<>();
        List<String> allMessageIds = new ArrayList<>();
        Map<String, String> failures = new LinkedHashMap<>();

        SvnClient svnClient = new SvnClient();
        for (String messagesFileName : files) {
            String soapMessageContent = svnClient.getFileContentFromSvnRepository(
                    Config.getSvnRealTimeTestMessagesDirectory(), messagesFileName.trim()
            );

            System.out.println("DEBUG: SOAP message content length: " + soapMessageContent.length() + " characters");
            System.out.println("DEBUG: First 500 chars of SOAP content: " + soapMessageContent.substring(0, Math.min(500, soapMessageContent.length())));

            // Extract message IDs from the SOAP content before sending
            // Try multiple patterns to be more robust
            java.util.regex.Pattern[] idPatterns = {
                    java.util.regex.Pattern.compile("<Id>(.*?)</Id>", java.util.regex.Pattern.CASE_INSENSITIVE),
                    java.util.regex.Pattern.compile("<soap:messageId>(.*?)</soap:messageId>", java.util.regex.Pattern.CASE_INSENSITIVE),
                    java.util.regex.Pattern.compile("<MessageId>(.*?)</MessageId>", java.util.regex.Pattern.CASE_INSENSITIVE)
            };

            int totalMatches = 0;
            for (java.util.regex.Pattern pattern : idPatterns) {
                java.util.regex.Matcher idMatcher = pattern.matcher(soapMessageContent);
                while (idMatcher.find()) {
                    String messageId = idMatcher.group(1).trim();
                    if (!messageId.isEmpty() && !allMessageIds.contains(messageId)) {
                        allMessageIds.add(messageId);
                        totalMatches++;
                        System.out.println("DEBUG: Extracted message ID #" + totalMatches + " using pattern " + pattern.pattern() + ": [" + messageId + "]");
                    }
                }
            }
            System.out.println("DEBUG: Total unique message IDs found in SOAP content: " + allMessageIds.size());

            SOAPMessage soapMessage = createSOAPRequest(soapMessageContent);
            addBasicAuthHeader(soapMessage, Config.getSoapUsername(), Config.getSoapPassword());
            SOAPConnection soapConnection = null;
            String message = null;
            try {
                soapConnection = SOAPConnectionFactory.newInstance().createConnection();
                String url = Config.getSoapServerHost();
                SOAPMessage soapResponse = soapConnection.call(soapMessage, url);
                ByteArrayOutputStream baos = new ByteArrayOutputStream();
                soapResponse.writeTo(baos);
                message = org.apache.commons.lang3.StringEscapeUtils.unescapeHtml4(baos.toString("UTF-8"));
                System.out.println(message);

                try {
                    String responseFile = "./soap_response_" + System.currentTimeMillis() + ".xml";
                    Files.write(Paths.get(responseFile), message.getBytes());

                    // First try existing XML file extraction
                    List<String> trxIds = TestDataHandler.getInstance().extractTrxIdsFromResponseFile(responseFile);

                    // Fallback: pipe-delimited ns5:return content
                    if (trxIds.isEmpty()) {
                        trxIds = extractTrxIdsFromPipeDelimited(message);
                    }
                    allTrxIds.addAll(trxIds);
                } catch (Exception extractEx) {
                    System.err.println("Warning: Could not extract trxIds from response for "
                            + messagesFileName + ": " + extractEx.getMessage());
                    extractEx.printStackTrace();
                }
            } catch (Exception e) {
                System.err.println("Error occurred during SOAP call for " + messagesFileName + ": " + e.getMessage());
                e.printStackTrace();
            } finally {
                if (soapConnection != null) {
                    try {
                        soapConnection.close();
                    } catch (Exception ex) {
                        ex.printStackTrace();
                    }
                }
            }

            // Collect result instead of asserting immediately — enables full report across all files
            if (message == null) {
                failures.put(messagesFileName, "SOAP call failed - no response received");
            } else {
                boolean passed = Objects.equals(HitNoHit, "HIT") ? containsHit(message) : containsNoHit(message);
                if (!passed) {
                    String snippet = message.length() > 500 ? message.substring(0, 500) + "..." : message;
                    failures.put(messagesFileName, "Expected " + HitNoHit + " but response did not match. Snippet: " + snippet);
                }
            }
        }

        // Store message IDs in CommonDataHolder for later verification steps
        if (!allMessageIds.isEmpty()) {
            com.netreveal.support.CommonDataHolder.getInstance().setWlmTfRawMessageIds(allMessageIds);
            System.out.println("DEBUG: Stored " + allMessageIds.size() + " message IDs in CommonDataHolder: " + allMessageIds);
        }

        ScenarioDataContainer.getInstance().putValue("transactionIds", String.join(",", allTrxIds));
        if (!allTrxIds.isEmpty()) {
            ScenarioDataContainer.getInstance().putValue("currentTransactionId", allTrxIds.get(0));
        }
        if (!allMessageIds.isEmpty()) {
            ScenarioDataContainer.getInstance().putValue("messageId", allMessageIds.get(0));
        }
        System.out.println("DEBUG: All remembered transaction IDs so far: " + allTrxIds);

        if (!failures.isEmpty()) {
            StringBuilder report = new StringBuilder();
            report.append(failures.size()).append(" out of ").append(files.size())
                    .append(" SOAP message(s) failed (expected ").append(HitNoHit).append("):\n");
            for (Map.Entry<String, String> entry : failures.entrySet()) {
                report.append("  - ").append(entry.getKey()).append(" => ").append(entry.getValue()).append("\n");
            }
            System.err.println(report);
            throw new AssertionError(report.toString());
        }
    }

    @When("I send unique messages via SOAP API from files and return with {string} and remember transaction IDs")
    public void iSendUniqueMessagesViaSOAPApiFromFilesAndRememberTrxIds(String HitNoHit, io.cucumber.datatable.DataTable dataTable) throws Exception {
        ScenarioDataContainer.clearTransactionIds();
        ScenarioDataContainer.getInstance().putValue("transactionIds", "");

        List<String> files = dataTable.asList();
        List<String> allTrxIds = new ArrayList<>();
        List<String> allMessageIds = new ArrayList<>();
        SvnClient svnClient = new SvnClient();

        for (String messagesFileName : files) {
            String fileContent = svnClient.getFileContentFromSvnRepository(
                    Config.getSvnRealTimeTestMessagesDirectory(), messagesFileName.trim()
            );

            // Split into individual <Message> blocks
            java.util.regex.Pattern pattern = java.util.regex.Pattern.compile("<Message>.*?</Message>", java.util.regex.Pattern.DOTALL | java.util.regex.Pattern.CASE_INSENSITIVE);
            java.util.regex.Matcher matcher = pattern.matcher(fileContent);
            List<String> messageBlocks = new ArrayList<>();
            while (matcher.find()) {
                messageBlocks.add(matcher.group());
            }
            if (messageBlocks.isEmpty()) {
                messageBlocks.add(fileContent);
            }

            for (String rawMessage : messageBlocks) {
                String uniqueSuffix = java.util.UUID.randomUUID().toString().replaceAll("[^A-Za-z0-9]", "").substring(0, 4);
                String uniqueId;

                // Try to extract <soap:messageId>
                java.util.regex.Matcher msgIdMatcher = java.util.regex.Pattern.compile("<soap:messageId>(.*?)</soap:messageId>").matcher(rawMessage);
                if (msgIdMatcher.find()) {
                    String originalMsgId = msgIdMatcher.group(1);
                    String newMsgId = originalMsgId + "_" + uniqueSuffix;
                    rawMessage = rawMessage.replaceFirst("(<soap:messageId>)(.*?)(</soap:messageId>)", "$1" + newMsgId + "$3");
                    uniqueId = newMsgId;
                } else {
                    // Fallback to <Id>
                    java.util.regex.Matcher idMatcher = java.util.regex.Pattern.compile("<Message>\\s*<Id>(.*?)</Id>").matcher(rawMessage);
                    String originalId = idMatcher.find() ? idMatcher.group(1) : "AUTOTEST";
                    uniqueId = originalId + "_" + uniqueSuffix;
                    rawMessage = rawMessage.replaceFirst("(<Message>\\s*<Id>)(.*?)(</Id>)", "$1" + uniqueId + "$3");
                }

                // Store for later use (temporarily, will be overwritten until we collect all)
                CommonDataHolder.getInstance().setWlmTfRawMessage(rawMessage);
                CommonDataHolder.getInstance().setWlmTfRawMessageId(uniqueId);
                allMessageIds.add(uniqueId);

                SOAPMessage soapMessage = createSOAPRequest(rawMessage);
                addBasicAuthHeader(soapMessage, Config.getSoapUsername(), Config.getSoapPassword());
                SOAPConnection soapConnection = null;
                try {
                    soapConnection = SOAPConnectionFactory.newInstance().createConnection();
                    String url = Config.getSoapServerHost();
                    SOAPMessage soapResponse = soapConnection.call(soapMessage, url);
                    ByteArrayOutputStream baos = new ByteArrayOutputStream();
                    soapResponse.writeTo(baos);
                    String message = org.apache.commons.lang3.StringEscapeUtils.unescapeHtml4(baos.toString("UTF-8"));
                    System.out.println(message);

                    String responseFile = "./soap_response_" + System.currentTimeMillis() + ".xml";
                    Files.write(Paths.get(responseFile), message.getBytes());

                    List<String> trxIds = TestDataHandler.getInstance().extractTrxIdsFromResponseFile(responseFile);
                    if (trxIds.isEmpty()) {
                        trxIds = extractTrxIdsFromPipeDelimited(message);
                    }
                    allTrxIds.addAll(trxIds);

                    if (Objects.equals(HitNoHit, "HIT")) {
                        assertThat(containsHit(message)).isTrue();
                    } else {
                        assertThat(containsNoHit(message)).isTrue();
                    }
                } catch (Exception e) {
                    System.err.println("Error occurred: " + e.getMessage());
                    e.printStackTrace();
                } finally {
                    if (soapConnection != null) {
                        try {
                            soapConnection.close();
                        } catch (Exception ex) {
                            ex.printStackTrace();
                        }
                    }
                }
                System.out.println("Unique MessageId Value: " + uniqueId);
            }
        }

        // Store all message IDs in CommonDataHolder for later verification steps
        if (!allMessageIds.isEmpty()) {
            CommonDataHolder.getInstance().setWlmTfRawMessageIds(allMessageIds);
            System.out.println("DEBUG: Stored " + allMessageIds.size() + " message IDs in CommonDataHolder: " + allMessageIds);
        }

        ScenarioDataContainer.getInstance().putValue("transactionIds", String.join(",", allTrxIds));
        if (!allTrxIds.isEmpty()) {
            ScenarioDataContainer.getInstance().putValue("currentTransactionId", allTrxIds.get(0));
        }
        if (!allMessageIds.isEmpty()) {
            ScenarioDataContainer.getInstance().putValue("messageId", allMessageIds.get(0));
        }
        System.out.println("DEBUG: All remembered transaction IDs so far: " + allTrxIds);
    }

    @When("I send messages via SOAP API from files and return with {string}")
    public void iSendMessagesViaSOAPApiFromFiles(String HitNoHit, io.cucumber.datatable.DataTable dataTable) throws Exception {
        sendMessagesFromFiles(HitNoHit, dataTable.asList(), 1);
    }

    @When("I send messages via SOAP API from files {int} times and return with {string}")
    public void iSendMessagesViaSOAPApiFromFilesNTimes(int times, String HitNoHit, io.cucumber.datatable.DataTable dataTable) throws Exception {
        sendMessagesFromFiles(HitNoHit, dataTable.asList(), times);
    }

    private void sendMessagesFromFiles(String HitNoHit, List<String> files, int times) throws Exception {
        SvnClient svnClient = new SvnClient();
        Map<String, String> failures = new LinkedHashMap<>();

        for (String messagesFileName : files) {
            String soapMessageContent = svnClient.getFileContentFromSvnRepository(
                    Config.getSvnRealTimeTestMessagesDirectory(), messagesFileName.trim()
            );
            for (int i = 1; i <= times; i++) {
                SOAPConnection soapConnection = null;
                String runLabel = times > 1 ? messagesFileName.trim() + " [run " + i + "/" + times + "]" : messagesFileName.trim();
                try {
                    SOAPMessage soapMessage = createSOAPRequest(soapMessageContent);
                    addBasicAuthHeader(soapMessage, Config.getSoapUsername(), Config.getSoapPassword());
                    soapConnection = SOAPConnectionFactory.newInstance().createConnection();
                    String url = Config.getSoapServerHost();
                    SOAPMessage soapResponse = soapConnection.call(soapMessage, url);
                    ByteArrayOutputStream baos = new ByteArrayOutputStream();
                    soapResponse.writeTo(baos);
                    String message = org.apache.commons.lang3.StringEscapeUtils.unescapeHtml4(baos.toString("UTF-8"));
                    System.out.println(message);

                    boolean passed = containsResponse(message, HitNoHit);

                    if (!passed) {
                        String snippet = message.length() > 500 ? message.substring(0, 500) + "..." : message;
                        failures.put(runLabel, "Expected " + HitNoHit + " but response did not match. Response snippet: " + snippet);
                    }
                } catch (Exception e) {
                    System.err.println("Error occurred while processing " + runLabel + ": " + e.getMessage());
                    e.printStackTrace();
                    failures.put(runLabel, "Exception: " + e.getMessage());
                } finally {
                    if (soapConnection != null) {
                        try {
                            soapConnection.close();
                        } catch (Exception ex) {
                            ex.printStackTrace();
                        }
                    }
                }
            }
        }

        if (!failures.isEmpty()) {
            int totalSent = files.size() * times;
            StringBuilder report = new StringBuilder();
            report.append(failures.size()).append(" out of ").append(totalSent)
                    .append(" SOAP message(s) failed:\n");
            for (Map.Entry<String, String> entry : failures.entrySet()) {
                report.append("  - ").append(entry.getKey()).append(" => ").append(entry.getValue()).append("\n");
            }
            System.err.println(report);
            throw new AssertionError(report.toString());
        }
    }

    @When("I send SOAP messages from files to {string} and expect {string} result")
    public void iSendSoapMessagesFromFilesAndExpectResult(String rtTarget, String expectedCode, io.cucumber.datatable.DataTable dataTable) throws Exception {
        sendMessagesFromFilesExpectingCode(rtTarget, expectedCode, dataTable.asList(), 1);
    }

    @When("I send SOAP messages from files {int} times to {string} and expect {string} result")
    public void iSendSoapMessagesFromFilesNTimesAndExpectResult(int times, String rtTarget, String expectedCode, io.cucumber.datatable.DataTable dataTable) throws Exception {
        sendMessagesFromFilesExpectingCode(rtTarget, expectedCode, dataTable.asList(), times);
    }

    private void sendMessagesFromFilesExpectingCode(String rtTarget, String expectedCode, List<String> files, int times) throws Exception {
        String url = "RT2".equalsIgnoreCase(rtTarget) ? Config.getSoapServerHostRt2() : Config.getSoapServerHost();
        SvnClient svnClient = new SvnClient();
        Map<String, String> failures = new LinkedHashMap<>();

        for (String messagesFileName : files) {
            String soapMessageContent = svnClient.getFileContentFromSvnRepository(
                    Config.getSvnRealTimeTestMessagesDirectory(), messagesFileName.trim()
            );
            for (int i = 1; i <= times; i++) {
                SOAPConnection soapConnection = null;
                String runLabel = times > 1
                        ? messagesFileName.trim() + " [run " + i + "/" + times + "]"
                        : messagesFileName.trim();
                try {
                    SOAPMessage soapMessage = createSOAPRequest(soapMessageContent);
                    addBasicAuthHeader(soapMessage, Config.getSoapUsername(), Config.getSoapPassword());
                    soapConnection = SOAPConnectionFactory.newInstance().createConnection();
                    SOAPMessage soapResponse = soapConnection.call(soapMessage, url);
                    ByteArrayOutputStream baos = new ByteArrayOutputStream();
                    soapResponse.writeTo(baos);
                    String message = org.apache.commons.lang3.StringEscapeUtils.unescapeHtml4(baos.toString("UTF-8"));
                    System.out.println(message);

                    if (!containsResponse(message, expectedCode)) {
                        String snippet = message.length() > 500 ? message.substring(0, 500) + "..." : message;
                        failures.put(runLabel, "Expected [" + expectedCode + "] but response did not match. Snippet: " + snippet);
                    }
                } catch (Exception e) {
                    System.err.println("Error occurred while processing " + runLabel + ": " + e.getMessage());
                    e.printStackTrace();
                    failures.put(runLabel, "Exception: " + e.getMessage());
                } finally {
                    if (soapConnection != null) {
                        try {
                            soapConnection.close();
                        } catch (Exception ex) {
                            ex.printStackTrace();
                        }
                    }
                }
            }
        }

        if (!failures.isEmpty()) {
            int totalSent = files.size() * times;
            StringBuilder report = new StringBuilder();
            report.append(failures.size()).append(" out of ").append(totalSent)
                    .append(" SOAP message(s) failed (expected [").append(expectedCode).append("]):\n");
            for (Map.Entry<String, String> entry : failures.entrySet()) {
                report.append("  - ").append(entry.getKey()).append(" => ").append(entry.getValue()).append("\n");
            }
            System.err.println(report);
            throw new AssertionError(report.toString());
        }
    }

    @When("I send SOAP messages from files to {string} and expect {string} aligned with {string} result")
    public void iSendSoapMessagesFromFilesAndExpectKeyValueResult(
            String rtTarget, String expectedKey, String expectedValue,
            io.cucumber.datatable.DataTable dataTable) throws Exception {
        sendMessagesFromFilesExpectingKeyValue(rtTarget, expectedKey, expectedValue, dataTable.asList(), 1);
    }

    @When("I send SOAP messages from files {int} times to {string} and expect {string} aligned with {string} result")
    public void iSendSoapMessagesFromFilesNTimesAndExpectKeyValueResult(
            int times, String rtTarget, String expectedKey, String expectedValue,
            io.cucumber.datatable.DataTable dataTable) throws Exception {
        sendMessagesFromFilesExpectingKeyValue(rtTarget, expectedKey, expectedValue, dataTable.asList(), times);
    }

    private void sendMessagesFromFilesExpectingKeyValue(
            String rtTarget, String expectedKey, String expectedValue,
            List<String> files, int times) throws Exception {
        String url = "RT2".equalsIgnoreCase(rtTarget) ? Config.getSoapServerHostRt2() : Config.getSoapServerHost();
        SvnClient svnClient = new SvnClient();
        Map<String, String> failures = new LinkedHashMap<>();

        for (String messagesFileName : files) {
            String soapMessageContent = svnClient.getFileContentFromSvnRepository(
                    Config.getSvnRealTimeTestMessagesDirectory(), messagesFileName.trim()
            );
            for (int i = 1; i <= times; i++) {
                SOAPConnection soapConnection = null;
                String runLabel = times > 1
                        ? messagesFileName.trim() + " [run " + i + "/" + times + "]"
                        : messagesFileName.trim();
                try {
                    SOAPMessage soapMessage = createSOAPRequest(soapMessageContent);
                    addBasicAuthHeader(soapMessage, Config.getSoapUsername(), Config.getSoapPassword());
                    soapConnection = SOAPConnectionFactory.newInstance().createConnection();
                    SOAPMessage soapResponse = soapConnection.call(soapMessage, url);
                    ByteArrayOutputStream baos = new ByteArrayOutputStream();
                    soapResponse.writeTo(baos);
                    String message = org.apache.commons.lang3.StringEscapeUtils.unescapeHtml4(baos.toString("UTF-8"));
                    System.out.println(message);

                    // Immediately block on NOHIT regardless of the expected key/value
                    if (containsResponse(message, "NOHIT")) {
                        String snippet = message.length() > 500 ? message.substring(0, 500) + "..." : message;
                        failures.put(runLabel, "NOHIT received (expected [" + expectedKey + "]=[" + expectedValue
                                + "]). Snippet: " + snippet);
                    } else if (!containsPropertyKeyValue(message, expectedKey, expectedValue)) {
                        String snippet = message.length() > 500 ? message.substring(0, 500) + "..." : message;
                        failures.put(runLabel, "Expected property [" + expectedKey + "]=[" + expectedValue
                                + "] but not found. Snippet: " + snippet);
                    }
                } catch (Exception e) {
                    System.err.println("Error occurred while processing " + runLabel + ": " + e.getMessage());
                    e.printStackTrace();
                    failures.put(runLabel, "Exception: " + e.getMessage());
                } finally {
                    if (soapConnection != null) {
                        try {
                            soapConnection.close();
                        } catch (Exception ex) {
                            ex.printStackTrace();
                        }
                    }
                }
            }
        }

        if (!failures.isEmpty()) {
            int totalSent = files.size() * times;
            StringBuilder report = new StringBuilder();
            report.append(failures.size()).append(" out of ").append(totalSent)
                    .append(" SOAP message(s) failed (expected [").append(expectedKey)
                    .append("]=[").append(expectedValue).append("]):\n");
            for (Map.Entry<String, String> entry : failures.entrySet()) {
                report.append("  - ").append(entry.getKey()).append(" => ").append(entry.getValue()).append("\n");
            }
            System.err.println(report);
            throw new AssertionError(report.toString());
        }
    }

    private List<String> extractTrxIdsFromPipeDelimited(String message) {
        List<String> ids = new ArrayList<>();
        // Extract inner text of <ns5:return>...</ns5:return>
        int start = message.indexOf("<ns5:return>");
        int end = message.indexOf("</ns5:return>");
        if (start == -1 || end == -1 || end <= start) {
            return ids;
        }
        String inner = message.substring(start + "<ns5:return>".length(), end).trim();
        // Each line is pipe-delimited; look for ...|trxId|<value>
        for (String line : inner.split("\\r?\\n")) {
            String[] parts = line.trim().split("\\|");
            if (parts.length >= 8) {
                // last two tokens expected: trxId | <value>
                if ("trxId".equalsIgnoreCase(parts[parts.length - 2])) {
                    ids.add(parts[parts.length - 1]);
                }
            }
        }
        return ids;
    }

    private SOAPMessage createSOAPRequest(String soapMessageContent) throws Exception {
        ByteArrayInputStream inputStream = new ByteArrayInputStream(soapMessageContent.getBytes());
        MessageFactory messageFactory = MessageFactory.newInstance();
        SOAPMessage soapMessage = messageFactory.createMessage(new MimeHeaders(), inputStream);
        soapMessage.saveChanges();
        return soapMessage;
    }

    private void addBasicAuthHeader(SOAPMessage soapMessage, String username, String password) {
        String authString = username + ":" + password;
        String authEncoded = Base64.getEncoder().encodeToString(authString.getBytes());
        MimeHeaders headers = soapMessage.getMimeHeaders();
        headers.addHeader("Authorization", "Basic " + authEncoded);
    }

    public static boolean containsResponse(String soapResponse, String expectedCode) {
        try {
            return soapResponse.contains("<![CDATA[" + expectedCode + "]]>")
                    || soapResponse.matches("(?s).*\\bcode\\|" + java.util.regex.Pattern.quote(expectedCode) + "\\b.*");
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    public static boolean containsPropertyKeyValue(String soapResponse, String key, String value) {
        try {
            String pattern = "<key><!\\[CDATA\\[" + java.util.regex.Pattern.quote(key) + "\\]\\]></key>"
                    + "[\\s\\S]*?<value><!\\[CDATA\\[" + java.util.regex.Pattern.quote(value) + "\\]\\]></value>";
            return java.util.regex.Pattern.compile(pattern).matcher(soapResponse).find();
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    public static boolean containsHit(String soapResponse) {
        return containsResponse(soapResponse, "HIT");
    }

    public static boolean containsNoHit(String soapResponse) {
        return containsResponse(soapResponse, "NOHIT");
    }

    private String readMessagesFromFile(String filename) {
        try {
            // Read the file content as a single string
            return Files.readString(Paths.get(filename)).trim();
        } catch (IOException e) {
            e.printStackTrace();
            System.err.println("Failed to read the file: " + filename);
            return "";
        }
    }
}