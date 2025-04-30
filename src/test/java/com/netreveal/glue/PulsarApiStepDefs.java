package com.netreveal.glue;

import com.netreveal.support.RemoteServerOperations;
import com.util.Config;
import io.cucumber.java.en.When;
import org.apache.pulsar.client.api.*;

import java.io.File;
import java.io.FileWriter;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Paths;

public class PulsarApiStepDefs {

    @When("I send messages via Pulsar from file {string}")
    public void iSendMessagesViaPulsarFromFile(String messagesFileName) {
        try {
            java.security.Security.setProperty("networkaddress.cache.ttl", "60");
            java.security.Security.setProperty("networkaddress.cache.negative.ttl", "10");
            RemoteServerOperations remoteHost = new RemoteServerOperations();

            String certFilePath = writeStringToTempFile(remoteHost.readCertForPulsarConsumer());

            // Read the entire message content from the file
            String messageContent = readMessagesFromFile(messagesFileName);

            // Read JWT token from file
            String jwtToken = remoteHost.readTokenForPulsarConsumer();

            Authentication auth = AuthenticationFactory.token(jwtToken);

            // Create Pulsar client with JWT and TLS
            PulsarClient client = PulsarClient.builder()
                    .serviceUrl(Config.getPulsarServerHost())
                    .authentication(auth)
                    .enableTls(true)
                    .tlsTrustCertsFilePath(certFilePath)
                    .allowTlsInsecureConnection(false)
                    .enableTlsHostnameVerification(false)
                    .build();

            // Create a consumer to read messages from a response topic
            Consumer<String> consumer = client.newConsumer(Schema.STRING)
                    .topic("response-topic") // Replace with your response topic
                    .subscriptionName("my-subscription") // Unique subscription name
                    .subscribe();

            // Create producer
            Producer<String> producer = client.newProducer(Schema.STRING)
                    .topic("my-topic") // Replace with your topic
                    .create();

            // Send the message
            producer.send(messageContent);

            // Infinite loop to read messages continuously
            // Receive message
            Message<String> msg = consumer.receive();
            try {
                // Do something with the message
                System.out.println("Received message: " + msg.getValue());

                // Acknowledge message so it is not received again
                consumer.acknowledge(msg);

            } catch (Exception e) {
                // If something goes wrong, negatively acknowledge the message
                consumer.negativeAcknowledge(msg);
                e.printStackTrace();
            }

            System.out.println("Message sent: " + messageContent);

            // Close the producer and client
            producer.close();
            consumer.close();
            client.close();
        } catch (Exception e) {
            System.err.println("Error occurred: " + e.getMessage());
            e.printStackTrace();
        }
    }

    private String readMessagesFromFile(String filename) {
        try {
            // Read the file content as a single string
            return Files.readString(Paths.get(filename)).trim();
        } catch (Exception e) {
            e.printStackTrace();
            System.err.println("Failed to read the file: " + filename);
            return "";
        }
    }

    private static String writeStringToTempFile(StringBuilder content) throws IOException {
        // Create a temporary file
        File tempFile = File.createTempFile("ca-cert", ".pem");
        tempFile.deleteOnExit(); // Ensure the temp file is deleted on JVM exit

        // Write the content to the temporary file
        try (FileWriter writer = new FileWriter(tempFile)) {
            writer.write(String.valueOf(content));
        }

        // Return the absolute path of the file
        return tempFile.getAbsolutePath();
    }

}