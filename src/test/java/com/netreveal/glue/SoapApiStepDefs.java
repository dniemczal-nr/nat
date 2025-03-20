package com.netreveal.glue;

import io.cucumber.java.en.When;

import javax.xml.soap.MessageFactory;
import javax.xml.soap.MimeHeaders;
import javax.xml.soap.SOAPConnection;
import javax.xml.soap.SOAPConnectionFactory;
import javax.xml.soap.SOAPMessage;
import java.io.ByteArrayInputStream;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Paths;
import java.util.Base64;

public class SoapApiStepDefs {

    @When("I send SOAP messages via SOAP API from file {string}")
    public void iSendSoapMessagesViaSOAPApiFromFile(String messagesFileName) {
        try {
            // Read the entire SOAP message from the file
            String soapMessageContent = readMessagesFromFile(messagesFileName);

            // Create the SOAP message
            SOAPMessage soapMessage = createSOAPRequest(soapMessageContent);

            // Add Basic Auth header
            addBasicAuthHeader(soapMessage, "admin", "bQFUtUKTMeyYWcZGJAbpnA==");

            // Print the request for debugging
            System.out.println("Request SOAP Message:");
            soapMessage.writeTo(System.out);
            System.out.println();

            // Create a SOAP Connection
            SOAPConnectionFactory soapConnectionFactory = SOAPConnectionFactory.newInstance();

            SOAPConnection soapConnection = soapConnectionFactory.createConnection();
            // The endpoint URL
            String url = "http://rbiv92.qa2.rt.1.fs.caws.local:8080/netreveal/services/ServicesManagerPort";

            // Send the SOAP message and receive the response
            SOAPMessage soapResponse = soapConnection.call(soapMessage, url);

            // Print the response
            System.out.println("Response SOAP Message:");
            soapResponse.writeTo(System.out);
            System.out.println();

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