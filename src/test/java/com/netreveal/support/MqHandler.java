package com.netreveal.support;

import com.ibm.mq.jms.MQConnectionFactory;
import com.ibm.msg.client.wmq.WMQConstants;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import javax.jms.*;
import java.util.Enumeration;
import java.util.HashMap;
import java.util.Map;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

public class MqHandler {
    private static final Logger logger = LoggerFactory.getLogger(MqHandler.class);
    private final int port;
    private final String hostname;
    private final String channel;
    private final String queueManager;
    private final String queueName;
    private final String userId;
    private final String userPwd;

    private Connection connection;
    private Session session;
    private MessageProducer messageProducer;

    public MqHandler(String hostname, int port, String channel, String queueManager, String queueName, String userId,
                     String userPwd) {
        this.hostname = hostname;
        this.port = port;
        this.channel = channel;
        this.queueManager = queueManager;
        this.queueName = queueName;
        this.userId = userId;
        this.userPwd = userPwd;
    }

    public void setUpConnectionResources() {
        try {
            MQConnectionFactory connectionFactory = new MQConnectionFactory();
            connectionFactory.setHostName(hostname);
            connectionFactory.setPort(port);
            connectionFactory.setChannel(channel);
            connectionFactory.setQueueManager(queueManager);
            connectionFactory.setTransportType(WMQConstants.WMQ_CM_CLIENT);
            connection = connectionFactory.createConnection(userId, userPwd);
            session = connection.createSession(false, Session.AUTO_ACKNOWLEDGE);
            messageProducer = session.createProducer(session.createQueue(queueName));
        } catch (JMSException e) {
            throw new RuntimeException(e);
        }
    }

    public void closeConnectionResources() {
        try {
            messageProducer.close();
            session.close();
            connection.close();
        } catch (JMSException e) {
            throw new RuntimeException(e);
        }
    }

    public void sendWithoutResourceReallocation(String message) throws JMSException {
        try {
            messageProducer.send(session.createTextMessage(message));
        } catch (Exception e) {
            logger.error("Failed to send message to queue: {}", queueName, e);
            throw e;
        }
    }
    
    public MessageEnumerationWrapper getMessages(String queueNm) throws JMSException {
        MQConnectionFactory connectionFactory = new MQConnectionFactory();
        connectionFactory.setHostName(hostname);
        connectionFactory.setPort(port);
        connectionFactory.setChannel(channel);
        connectionFactory.setQueueManager(queueManager);
        connectionFactory.setTransportType(WMQConstants.WMQ_CM_CLIENT);

        Connection connection = connectionFactory.createConnection(userId, userPwd);
        connection.start();
        Session session = connection.createSession(false, Session.AUTO_ACKNOWLEDGE);
        Queue queue = session.createQueue(queueNm);
        QueueBrowser browser = session.createBrowser(queue);
        Enumeration<?> enumer = browser.getEnumeration();

        // Wrap and return without closing resources
        return new MessageEnumerationWrapper(enumer, browser, session, connection);
    }

    public void send(String message) throws javax.jms.JMSException {
        logger.info("Attempting to send message to queue: {}", queueName);
        MQConnectionFactory connectionFactory = new MQConnectionFactory();
        connectionFactory.setHostName(hostname);
        connectionFactory.setPort(port);
        connectionFactory.setChannel(channel);
        connectionFactory.setQueueManager(queueManager);
        connectionFactory.setTransportType(WMQConstants.WMQ_CM_CLIENT);

        Connection connection = null;
        Session session = null;
        MessageProducer mProducer = null;

        try {
            connection = connectionFactory.createConnection(userId, userPwd);
            logger.info("Connection established to MQ server: {}:{}", hostname, port);

            session = connection.createSession(false, Session.AUTO_ACKNOWLEDGE);
            mProducer = session.createProducer(session.createQueue(queueName));
            TextMessage textMessage = session.createTextMessage(message);

            mProducer.send(textMessage);
            logger.info("Message successfully sent to queue: {}", queueName);

        } catch (JMSException e) {
            logger.error("Failed to send message to queue: {}", queueName, e);
            throw e;
        } finally {
            if (mProducer != null) {
                try {
                    mProducer.close();
                } catch (JMSException e) {
                    logger.warn("Failed to close producer", e);
                }
            }
            if (session != null) {
                try {
                    session.close();
                } catch (JMSException e) {
                    logger.warn("Failed to close session", e);
                }
            }
            if (connection != null) {
                try {
                    connection.close();
                } catch (JMSException e) {
                    logger.warn("Failed to close connection", e);
                }
            }
        }
    }

    public String getLatestMessageContaining(String queueName, String contained) throws JMSException {
        logger.info("Searching for latest message containing '{}' in queue: {}", contained, queueName);
        MQConnectionFactory connectionFactory = new MQConnectionFactory();
        connectionFactory.setHostName(hostname);
        connectionFactory.setPort(port);
        connectionFactory.setChannel(channel);
        connectionFactory.setQueueManager(queueManager);
        connectionFactory.setTransportType(WMQConstants.WMQ_CM_CLIENT);

        Connection connection = null;
        Session session = null;
        QueueBrowser browser = null;
        String latestMessageContaining = "";

        try {
            // Establish connection
            connection = connectionFactory.createConnection(userId, userPwd);
            connection.start();

            // Create session and browser
            session = connection.createSession(false, Session.AUTO_ACKNOWLEDGE);
            Queue queue = session.createQueue(queueName);
            browser = session.createBrowser(queue);

            Enumeration<?> enumeration = browser.getEnumeration();

            // Browse messages and find the latest one containing the specified text
            while (enumeration.hasMoreElements()) {
                Message message = (Message) enumeration.nextElement();
                if (message instanceof TextMessage) {
                    String payload = ((TextMessage) message).getText();
                    if (payload.contains(contained) && Math.abs(System.currentTimeMillis() - message
                            .getJMSTimestamp()) < 86400000) {
                        latestMessageContaining = payload;
                    }
                }
            }
        } finally {
            if (browser != null) {
                try {
                    browser.close();
                } catch (JMSException e) {
                    logger.error("Error closing browser", e);
                }
            }
            if (session != null) {
                try {
                    session.close();
                } catch (JMSException e) {
                    logger.error("Error closing session", e);
                }
            }
            if (connection != null) {
                try {
                    connection.close();
                } catch (JMSException e) {
                    logger.error("Error closing connection", e);
                }
            }
        }
        return latestMessageContaining;
    }

    public String getAlertId(String response) throws Exception {
        logger.info("Processing response to extract alert ID: {}", response);
        int startIndex = response.indexOf("<identifier>");
        int endIndex = response.indexOf("</identifier>");
        if (startIndex == -1 || endIndex == -1) {
            throw new Exception("Response does not contain an identifier or not sent");
        }
        return response.substring(startIndex + 12, endIndex);
    }

    public long getNewestMessageTimestamp() throws JMSException {
        logger.info("Getting newest message timestamp from default queue: {}", queueName);
        return getNewestMessageTimestamp(queueName);
    }

    public long getNewestMessageTimestamp(String queueName) throws JMSException {
        logger.info("Getting newest message timestamp from queue: {}", queueName);
        MQConnectionFactory connectionFactory = new MQConnectionFactory();
        connectionFactory.setHostName(hostname);
        connectionFactory.setPort(port);
        connectionFactory.setChannel(channel);
        connectionFactory.setQueueManager(queueManager);
        connectionFactory.setTransportType(WMQConstants.WMQ_CM_CLIENT);

        long newestTimestamp = 0;

        try (
                Connection connection = connectionFactory.createConnection(userId, userPwd);
        ) {
            connection.start();

            try (
                    Session session = connection.createSession(false, Session.AUTO_ACKNOWLEDGE);
                    QueueBrowser browser = session.createBrowser(session.createQueue(queueName));
            ) {
                Enumeration<?> enumeration = browser.getEnumeration();

                // Browse messages to find the newest timestamp
                while (enumeration.hasMoreElements()) {
                    Message message = (Message) enumeration.nextElement();
                    try {
                        long timestamp = message.getJMSTimestamp();
                        if (timestamp > newestTimestamp) {
                            newestTimestamp = timestamp;
                        }
                    } catch (JMSException e) {
                        logger.error("Error getting message timestamp", e);
                    }
                }
            }
        } catch (JMSException e) {
            logger.error("Error browsing queue: {}", queueName, e);
        }

        return newestTimestamp;
    }

    public void clearQueue(String queueName) throws JMSException {
        logger.info("Attempting to clear queue: {}", queueName);
        MQConnectionFactory connectionFactory = new MQConnectionFactory();
        connectionFactory.setHostName(hostname);
        connectionFactory.setPort(port);
        connectionFactory.setChannel(channel);
        connectionFactory.setQueueManager(queueManager);
        connectionFactory.setTransportType(WMQConstants.WMQ_CM_CLIENT);

        Connection connection = connectionFactory.createConnection(userId, userPwd);
        connection.start();
        Session session = connection.createSession(false, Session.AUTO_ACKNOWLEDGE);
        Queue queue = session.createQueue(queueName);
        MessageConsumer consumer = session.createConsumer(queue);

        // Consume all messages to clear the queue
        int messageCount = 0;
        while (consumer.receiveNoWait() != null) {
            messageCount++;
        }
        logger.info("Cleared {} messages from queue: {}", messageCount, queueName);

        consumer.close();
        session.close();
        connection.close();
    }

    public void clearQueue() throws JMSException {
        clearQueue(queueName);
    }

    public String getMsgContaining(MessageEnumerationWrapper wrapper, String contained) throws JMSException {
        Enumeration<?> enumeration = wrapper.getEnumeration();
        String latestMessageContaining = "";

        while (enumeration.hasMoreElements()) {
            Message message = (Message) enumeration.nextElement();
            if (message instanceof TextMessage) {
                String payload = ((TextMessage) message).getText();
                if (payload.contains(contained) && Math.abs(System.currentTimeMillis() - message
                        .getJMSTimestamp()) < 86400000) {
                    latestMessageContaining = payload;
                }
            }
        }
        return latestMessageContaining;
    }

    public String getLastMessageAndClearPrevious(String queueNm) throws JMSException {
        logger.info("Getting last message and clearing previous from queue: {}", queueNm);
        MQConnectionFactory connectionFactory = new MQConnectionFactory();
        connectionFactory.setHostName(hostname);
        connectionFactory.setPort(port);
        connectionFactory.setChannel(channel);
        connectionFactory.setQueueManager(queueManager);
        connectionFactory.setTransportType(WMQConstants.WMQ_CM_CLIENT);

        try (
                Connection connection = connectionFactory.createConnection(userId, userPwd);
        ) {
            connection.start();
            try (
                    Session session = connection.createSession(false, Session.AUTO_ACKNOWLEDGE);
                    MessageConsumer consumer = session.createConsumer(session.createQueue(queueNm));
            ) {
                Message message;
                String lastMessage = null;

                // Define timeout (in milliseconds)
                long timeout = 16000; // 16 seconds
                long startTime = System.currentTimeMillis();
                long timeElapsed;

                // First consume any existing messages
                while ((message = consumer.receiveNoWait()) != null) {
                    if (message instanceof TextMessage) {
                        lastMessage = ((TextMessage) message).getText();
                    }
                }

                // If no message was found or we want to wait for more recent messages
                timeElapsed = System.currentTimeMillis() - startTime;
                while (timeElapsed < timeout) {
                    long remainingTime = timeout - timeElapsed;
                    message = consumer.receive(remainingTime);

                    if (message == null) {
                        break; // No more messages within the timeout
                    }

                    if (message instanceof TextMessage) {
                        lastMessage = ((TextMessage) message).getText();
                    }

                    // Update elapsed time
                    timeElapsed = System.currentTimeMillis() - startTime;
                }

                logger.info("Retrieved {} message from queue: {}", lastMessage != null ? "a" : "no", queueNm);
                return lastMessage;  // Return the last message received or null
            }
        }
    }

    public Map<String, String> getMessagesIdsAndTrxIds() {
        HashMap<String, String> messages = new HashMap<>();
        try {
            MQConnectionFactory connectionFactory = new MQConnectionFactory();
            connectionFactory.setHostName(hostname);
            connectionFactory.setPort(port);
            connectionFactory.setChannel(channel);
            connectionFactory.setQueueManager(queueManager);
            connectionFactory.setTransportType(WMQConstants.WMQ_CM_CLIENT);
            Connection connection = connectionFactory.createConnection(userId, userPwd);
            connection.start();

            Session session = connection.createSession(false, Session.AUTO_ACKNOWLEDGE);
            MessageConsumer consumer = session.createConsumer(session.createQueue(queueName));
            Message message;

            while ((message = consumer.receiveNoWait()) != null) {
                if (message instanceof TextMessage) {
                    String text = ((TextMessage) message).getText();
                    String messageId = text.substring(text.indexOf("<Id>") + 4, text.indexOf("</Id>"));
                    // regex to find transaction ID
                    // EXAMPLE:                      <key><![CDATA[trxId]]></key>
                    //                     <value><![CDATA[2944562814280284416]]></value>
                    Pattern pattern = Pattern.compile(
                            "<key><!\\[CDATA\\[trxId\\]\\]></key>\\s*<value><!\\[CDATA\\[(.*?)\\]\\]></value>",
                            Pattern.DOTALL
                    );
                    Matcher matcher = pattern.matcher(text);
                    String trxId = null;
                    if (matcher.find()) {
                        trxId = matcher.group(1).trim();
                    }
                    messages.put(messageId, trxId);
                }
            }
            consumer.close();
            session.close();
            connection.close();
        } catch (JMSException e) {
            throw new RuntimeException(e);
        }
        return messages;
    }
}

