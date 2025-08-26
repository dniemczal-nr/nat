package com.netreveal.glue;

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
import java.util.Base64;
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

    private SOAPMessage createSOAPRequest(String soapMessageContent) throws Exception {
        // Convert the string to an InputStream
        ByteArrayInputStream inputStream = new ByteArrayInputStream(soapMessageContent.getBytes());

        // Create a message factory
        MessageFactory messageFactory = MessageFactory.newInstance();

        // Create the SOAP message from the InputStream
        SOAPMessage soapMessage = messageFactory.createMessage(new MimeHeaders(), inputStream);

        // Save the message
        soapMessage.saveChanges();

        return soapMessage;
    }

    private void addBasicAuthHeader(SOAPMessage soapMessage, String username, String password) {
        String authString = username + ":" + password;
        String authEncoded = Base64.getEncoder().encodeToString(authString.getBytes());
        MimeHeaders headers = soapMessage.getMimeHeaders();
        headers.addHeader("Authorization", "Basic " + authEncoded);
    }

    public static boolean containsHit(String SoapResponse) {
        try {
            return SoapResponse.contains("<RESPONSE_OUT>HIT</RESPONSE_OUT>");
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    public static boolean containsNoHit(String SoapResponse) {
        try {
            // Check if the message contains the target string
            return SoapResponse.contains("NOHIT");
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