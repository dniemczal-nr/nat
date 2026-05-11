package com.netreveal.glue;

import com.util.Config;
import io.cucumber.java.en.When;
import com.ibm.msg.client.jms.JmsConnectionFactory;
import com.ibm.msg.client.jms.JmsFactoryFactory;
import com.ibm.msg.client.wmq.WMQConstants;

import javax.jms.*;
import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.LinkedList;
import java.util.Objects;
import java.util.Queue;


import static com.google.common.truth.Truth.assertThat;

public class JmsApiStepDefs {

    @When("I send xml RT messages via JMS API from file {string} and return {string} with {string}")
    public void iSendXmlRtMessagesViaJMSApiFromFilAndReturnWith(String messagesFileName, String OutputOneQueueName, String HitNoHit) {
        JMSContext context = null;
        String messages = readMessagesFromFile(messagesFileName);
        try {
            System.setProperty("com.ibm.mq.cfg.useIBMCipherMappings", "false");
            System.setProperty("javax.net.ssl.trustStore", "./testFiles/jsse/mq_truststore.jks");
            System.setProperty("javax.net.ssl.trustStorePassword", "P@ssword");
            System.setProperty("javax.net.ssl.trustStoreType", "JKS");
            System.setProperty("jdk.tls.client.protocols", "TLSv1.2");
            System.setProperty("com.ibm.mq.sslCipherSuite", "TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384");

            // Factory setup
            JmsFactoryFactory factoryFactory = JmsFactoryFactory.getInstance(WMQConstants.WMQ_PROVIDER);
            JmsConnectionFactory connectionFactory = factoryFactory.createConnectionFactory();

            // Connection properties
            connectionFactory.setStringProperty(WMQConstants.WMQ_HOST_NAME, Config.getFullHostname("MQ"));
            connectionFactory.setIntProperty(WMQConstants.WMQ_PORT, Integer.parseInt(Config.getMqPort()));
            connectionFactory.setStringProperty(WMQConstants.WMQ_CHANNEL, Config.getMqChannel());
            connectionFactory.setIntProperty(WMQConstants.WMQ_CONNECTION_MODE, WMQConstants.WMQ_CM_CLIENT);
            connectionFactory.setStringProperty(WMQConstants.WMQ_QUEUE_MANAGER, Config.getQManager());
            connectionFactory.setStringProperty( WMQConstants.WMQ_SSL_CIPHER_SUITE, "TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384" );

            // Create a JMS context
            context = connectionFactory.createContext(JMSContext.AUTO_ACKNOWLEDGE);

            // Define the queue
            javax.jms.Queue inputQueue = context.createQueue("queue:///" + Config.getWlmImiCibInputQueueName());
            javax.jms.Queue replyQueue = context.createQueue("queue://" + Config.getQManager() + "/" + OutputOneQueueName);

            // Producer and message sending
            JMSProducer producer = context.createProducer();

            // Create a new TextMessage
            TextMessage message = context.createTextMessage(messages);

            // Set the JMSReplyTo field to the reply queue
            message.setJMSReplyTo(replyQueue);

            // Create a consumer for the reply queue
            JMSConsumer consumer = context.createConsumer(replyQueue);

            // Send the message
            producer.send(inputQueue, message);
            System.out.println("Sent message: " + messages + " with JMSReplyTo set to " + replyQueue.getQueueName());

            // Receive the reply message
            Queue<TextMessage> messageQueue = new LinkedList<>();

            Message msg;
            while ((msg = consumer.receive(5000)) != null) {
                if (msg instanceof TextMessage) {
                    messageQueue.add((TextMessage) msg);
                }
            }
            String replyMessage = "";
            if (!messageQueue.isEmpty()) {
                TextMessage lastMessage = null;
                for (TextMessage msgtemp : messageQueue) {
                    lastMessage = msgtemp; // Keep updating to the last message
                }
                replyMessage = lastMessage.getText();
                if (replyMessage != null) {
                    System.out.println("Processing last received reply: " + replyMessage);
                }
            } else {
                System.out.println("No messages received.");
            }

            if (Objects.equals(HitNoHit, "HIT")) {
                assertThat(containsHit(replyMessage)).isTrue();
            } else {
                assertThat(containsNoHit(replyMessage)).isTrue();
            }


        } catch (JMSException e) {
            e.printStackTrace();
        } finally {
            if (context != null) {
                context.close();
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

    public String readMessagesFromFile(String filename) {
        try {
            return Files.readString(Path.of(filename), StandardCharsets.UTF_8);
        } catch (IOException e) {
            e.printStackTrace();
            return "";
        }
    }
}