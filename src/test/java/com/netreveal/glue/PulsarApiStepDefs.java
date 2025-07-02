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
import java.util.Arrays;
import java.util.Objects;
import java.util.concurrent.ArrayBlockingQueue;
import java.util.concurrent.BlockingQueue;
import java.util.concurrent.CountDownLatch;
import java.util.concurrent.TimeUnit;

import static com.google.common.truth.Truth.assertThat;

public class PulsarApiStepDefs {

    @When("I send messages via Pulsar from file {string} to {string} and return to {string} with {string}")
    public void iSendMessagesViaPulsarFromFileAndReturnWith(String messagesFileName,String inputTopic ,String ResponseTopic , String HitNoHit) {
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
                    .topics(Arrays.asList(
                            ResponseTopic
                    ))
                    .subscriptionName("my-subscription")
                    .subscribe();

            producer = client.newProducer(Schema.STRING)
                    .topic(inputTopic)
                    .create();

            String messageContent = readMessagesFromFile(messagesFileName);

            // Latch to signal when processing is done
            CountDownLatch latch = new CountDownLatch(1);

            // Start Consumer in another thread
            Consumer<String> finalConsumer = consumer;
            BlockingQueue<String> queue = new ArrayBlockingQueue<>(1);
            new Thread(() -> {
                try {
                    Message<String> msg = finalConsumer.receive(30, TimeUnit.SECONDS);
                    if (msg != null) {
                        System.out.println("Received message: " + msg.getValue());
                        finalConsumer.acknowledge(msg);
                        queue.put(msg.getValue());
                    } else {
                        System.out.println("No message received");
                    }
                } catch (Exception e) {
                    e.printStackTrace();
                } finally {
                    latch.countDown();
                }
            }).start();

            // Optional: Give the consumer thread a moment to start
            Thread.sleep(3000);

            // Send the message in the main thread
            producer.send(messageContent);
            System.out.println("Message sent: " + messageContent);

            // Optionally wait for the consumer thread to finish
            latch.await(30, TimeUnit.SECONDS);

            if (Objects.equals(HitNoHit, "HIT")) {
                assertThat(containsHit(queue.take())).isTrue();
            } else {
                assertThat(containsNoHit(queue.take())).isTrue();
            }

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

    public static boolean containsHit(String jmsResponse) {
        try {
            return jmsResponse.contains("message=\"HIT\"") || jmsResponse.contains("CDATA[HIT]") || jmsResponse.contains("#HIT");
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    public static boolean containsNoHit(String jmsResponse) {
        try {
            // Check if the message contains the target string
            return jmsResponse.contains("NOHIT");
        } catch (Exception e) {
            e.printStackTrace();
            return false;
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