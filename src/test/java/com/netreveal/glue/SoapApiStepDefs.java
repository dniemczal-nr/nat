package com.netreveal.glue;

import com.netreveal.pages.menuItems.groupWork.TransactionWorklistPage;
import com.netreveal.support.ScenarioDataContainer;
import com.netreveal.support.SvnClient;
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
import java.util.List;
import java.util.Objects;

import static com.google.common.truth.Truth.assertThat;
import static org.fusesource.jansi.AnsiConsole.out;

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
            TransactionWorklistPage transactionWorklistPage = TransactionWorklistPage.initTransactionWorklistPage();
            List<String> files = List.of(messageFiles.split(","));

            // Retrieve existing IDs from scenarioDataContainer, or start new list
            String existingIdsStr = transactionWorklistPage.scenarioDataContainer.getValue("transactionIds");
            List<String> allTrxIds = new ArrayList<>();
            if (existingIdsStr != null && !existingIdsStr.isEmpty()) {
                for (String id : existingIdsStr.replaceAll("[\\[\\]\\s]", "").split(",")) {
                    if (!id.isEmpty()) {
                        allTrxIds.add(id);
                    }
                }
            }

            for (String messagesFileName : files) {
                String soapMessageContent = readMessagesFromFile(messagesFileName.trim());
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

                List<String> trxIds = transactionWorklistPage.extractTrxIdsFromResponseFile(responseFile);
                allTrxIds.addAll(trxIds);

                if (Objects.equals(HitNoHit, "HIT")) {
                    assertThat(containsHit(message)).isTrue();
                } else {
                    assertThat(containsNoHit(message)).isTrue();
                }

                soapConnection.close();
            }
            // Store all transaction IDs for this scenario
            transactionWorklistPage.scenarioDataContainer.putValue(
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
        TransactionWorklistPage transactionWorklistPage = TransactionWorklistPage.initTransactionWorklistPage();
        List<String> allTrxIds = new ArrayList<>();

        SvnClient svnClient = new SvnClient();
        for (String messagesFileName : files) {
            String soapMessageContent = svnClient.getFileContentFromSvnRepository(
                    Config.getSvnRealTimeTestMessagesDirectory(), messagesFileName.trim()
            );
            SOAPMessage soapMessage = createSOAPRequest(soapMessageContent);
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

                // First try existing XML file extraction
                List<String> trxIds = transactionWorklistPage.extractTrxIdsFromResponseFile(responseFile);

                // Fallback: pipe-delimited ns5:return content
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
        }
        transactionWorklistPage.scenarioDataContainer.putValue("transactionIds", String.join(",", allTrxIds));
        System.out.println("DEBUG: All remembered transaction IDs so far: " + allTrxIds);
    }

    @When("I send messages via SOAP API from files and return with {string}")
    public void iSendMessagesViaSOAPApiFromFiles(String HitNoHit, io.cucumber.datatable.DataTable dataTable) throws Exception {
        List<String> files = dataTable.asList();
        SvnClient svnClient = new SvnClient();

        for (String messagesFileName : files) {
            String soapMessageContent = svnClient.getFileContentFromSvnRepository(
                    Config.getSvnRealTimeTestMessagesDirectory(), messagesFileName.trim()
            );
            SOAPMessage soapMessage = createSOAPRequest(soapMessageContent);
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

    public static boolean containsHit(String soapResponse) {
        try {
            return soapResponse.contains("<![CDATA[HIT]]>")
                    || soapResponse.matches("(?s).*\\bcode\\|HIT\\b.*");
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    public static boolean containsNoHit(String soapResponse) {
        try {
            return soapResponse.contains("NOHIT")
                    || soapResponse.matches("(?s).*\\bcode\\|NOHIT\\b.*");
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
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