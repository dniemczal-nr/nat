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

    private volatile boolean keepRunning = true; // Use this to control the loop

    @When("I send messages via Pulsar from file {string}")
    public void iSendMessagesViaPulsarFromFile(String messagesFileName) {
        PulsarClient client = null;
        Producer<String> producer = null;
        Consumer<String> consumer = null;

        try {
            RemoteServerOperations remoteHost = new RemoteServerOperations();

            String certFilePath = writeStringToTempFile(remoteHost.readCertForPulsarConsumer());

            String jwtToken = remoteHost.readTokenForPulsarConsumer();

            Authentication auth = AuthenticationFactory.token(jwtToken);

            client = PulsarClient.builder()
                    .serviceUrl(Config.getPulsarServerHost())
                    .authentication(auth)
                    .tlsTrustCertsFilePath(certFilePath)
                    .allowTlsInsecureConnection(false)
                    .enableTlsHostnameVerification(false)
                    .build();

            consumer = client.newConsumer(Schema.STRING)
                    .topic("nr-wlm-RealtimeDump-main")
                    .subscriptionName("my-subscription")
                    .subscribe();

            producer = client.newProducer(Schema.STRING)
                    .topic("my-topic")
                    .create();

            String messageContent = readMessagesFromFile(messagesFileName);

            producer.send(messageContent);
            System.out.println("Message sent: " + messageContent);

            /*// Continuous loop to read and process messages
            while (keepRunning) {
                Message<String> msg = consumer.receive();
                try {
                    System.out.println("Received message: " + msg.getValue());
                    consumer.acknowledge(msg);
                } catch (Exception e) {
                    consumer.negativeAcknowledge(msg);
                    e.printStackTrace();
                }
            }*/

        } catch (Exception e) {
            System.err.println("Error occurred: " + e.getMessage());
            e.printStackTrace();
        } finally {
            try {
                if (producer != null) {
                    producer.close();
                }
                if (consumer != null) {
                    consumer.close();
                }
                if (client != null) {
                    client.close();
                }
            } catch (PulsarClientException e) {
                System.err.println("Failed to close Pulsar client/producer/consumer: " + e.getMessage());
            }
        }
    }

    private String readMessagesFromFile(String filename) {
        try {
            return Files.readString(Paths.get(filename)).trim();
        } catch (Exception e) {
            e.printStackTrace();
            System.err.println("Failed to read the file: " + filename);
            return "";
        }
    }

    private static String writeStringToTempFile(StringBuilder content) throws IOException {
        File tempFile = File.createTempFile("ca-cert", ".pem");
        tempFile.deleteOnExit();

        try (FileWriter writer = new FileWriter(tempFile)) {
            writer.write(String.valueOf(content));
        }
        return tempFile.getAbsolutePath();
    }
}