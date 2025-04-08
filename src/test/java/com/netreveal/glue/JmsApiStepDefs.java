package com.netreveal.glue;

import com.util.Config;
import io.cucumber.java.en.When;
import com.ibm.msg.client.jms.JmsConnectionFactory;
import com.ibm.msg.client.jms.JmsFactoryFactory;
import com.ibm.msg.client.wmq.WMQConstants;

import javax.jms.*;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Paths;
import java.util.List;
import java.util.stream.Collectors;

import static com.google.common.truth.Truth.assertThat;

public class JmsApiStepDefs {

    @When("I send xml RT messages via JMS API from file {string}")
    public void iSendXmlRtMessagesViaJMSApiFromFile(String messagesFileName) {
        JMSContext context = null;
        List<String> messages = readMessagesFromFile(messagesFileName);
        try {
            // Factory setup
            JmsFactoryFactory factoryFactory = JmsFactoryFactory.getInstance(WMQConstants.WMQ_PROVIDER);
            JmsConnectionFactory connectionFactory = factoryFactory.createConnectionFactory();

            // Connection properties
            connectionFactory.setStringProperty(WMQConstants.WMQ_HOST_NAME, Config.getFullHostname("MQ"));
            connectionFactory.setIntProperty(WMQConstants.WMQ_PORT, Integer.parseInt(Config.getMqPort()));
            connectionFactory.setStringProperty(WMQConstants.WMQ_CHANNEL, Config.getMqChannel());
            connectionFactory.setIntProperty(WMQConstants.WMQ_CONNECTION_MODE, WMQConstants.WMQ_CM_CLIENT);
            connectionFactory.setStringProperty(WMQConstants.WMQ_QUEUE_MANAGER, Config.getQManager());

            // Create a JMS context
            context = connectionFactory.createContext(JMSContext.AUTO_ACKNOWLEDGE);

            // Define the queue
            Queue inputQueue = context.createQueue("queue:///" + Config.getWlmImiCibInputQueueName());

            Queue replyQueue = context.createQueue("queue://" + Config.getQManager() + "/" + Config.getWlmImiCibOutputOneQueueName());

            // Producer and message sending
            JMSProducer producer = context.createProducer();

            for (String messageText : messages) {
                // Create a new TextMessage
                TextMessage message = context.createTextMessage(messageText);

                // Set the JMSReplyTo field to the reply queue
                message.setJMSReplyTo(replyQueue);

                // Create a consumer for the reply queue
                JMSConsumer consumer = context.createConsumer(replyQueue);


                // Send the message
                producer.send(inputQueue, message);
                System.out.println("Sent message: " + messageText + " with JMSReplyTo set to " + replyQueue.getQueueName());

                // Receive the reply message
                Message replyMessage = consumer.receive(5000); // Wait for up to 5 seconds for a reply
                String replyText = ((TextMessage) replyMessage).getText();
                System.out.println("Received reply: " + replyText);

                assertThat(containsHit(replyText)).isTrue();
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
            // Check if the message contains the target string
            return jmsResponse.contains("message=\"HIT\"");
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    private List<String> readMessagesFromFile(String filename) {
        try {
            return Files.lines(Paths.get(filename))
                    .collect(Collectors.toList());
        } catch (IOException e) {
            e.printStackTrace();
            return List.of();
        }
    }
}