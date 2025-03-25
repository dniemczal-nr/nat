package com.netreveal.glue;

import com.util.Config;
import io.cucumber.java.en.When;
import org.apache.pulsar.client.api.PulsarClient;
import org.apache.pulsar.client.api.Producer;
import org.apache.pulsar.client.api.Schema;

import java.nio.file.Files;
import java.nio.file.Paths;

public class PulsarApiStepDefs {

    @When("I send messages via Pulsar from file {string}")
    public void iSendMessagesViaPulsarFromFile(String messagesFileName) {
        try {
            // Read the entire message content from the file
            String messageContent = readMessagesFromFile(messagesFileName);

            // Create Pulsar client
            PulsarClient client = PulsarClient.builder()
                    .serviceUrl(Config.getPulsarServerHost())
                    .build();

            // Create producer
            Producer<String> producer = client.newProducer(Schema.STRING)
                    .topic("my-topic") // Replace with your topic
                    .create();

            // Send the message
            producer.send(messageContent);

            System.out.println("Message sent: " + messageContent);

            // Close the producer and client
            producer.close();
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
}