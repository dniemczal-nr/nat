package com.netreveal.support;

import com.ibm.mq.jms.MQConnectionFactory;
import com.ibm.msg.client.wmq.WMQConstants;

import javax.jms.*;
import java.util.Enumeration;

public class MqHandler {
    private final int port;
    private final String hostname;
    private final String channel;
    private final String queueManager;
    private final String queueName;
    private final String userId;
    private final String userPwd;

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

    public void send(String message) throws javax.jms.JMSException {
        MQConnectionFactory connectionFactory = new MQConnectionFactory();
        connectionFactory.setHostName(hostname);
        connectionFactory.setPort(port);
        connectionFactory.setChannel(channel);
        connectionFactory.setQueueManager(queueManager);
        connectionFactory.setTransportType(WMQConstants.WMQ_CM_CLIENT);
        Connection connection = connectionFactory.createConnection(userId, userPwd);
        Session session = connection.createSession(false, Session.AUTO_ACKNOWLEDGE);
        MessageProducer mProducer = session.createProducer(session.createQueue(queueName));
        TextMessage textMessage = session.createTextMessage(message);
        mProducer.send(textMessage);
        mProducer.close();
        session.close();
        connection.close();
    }

    public void sendMessages(java.util.List<String> messages) throws javax.jms.JMSException {
        MQConnectionFactory connectionFactory = new MQConnectionFactory();
        connectionFactory.setHostName(hostname);
        connectionFactory.setPort(port);
        connectionFactory.setChannel(channel);
        connectionFactory.setQueueManager(queueManager);
        connectionFactory.setTransportType(WMQConstants.WMQ_CM_CLIENT);

        Connection connection = connectionFactory.createConnection(userId, userPwd);
        Session session = connection.createSession(false, Session.AUTO_ACKNOWLEDGE);
        MessageProducer mProducer = session.createProducer(session.createQueue(queueName));
        try {
            for (String message : messages) {
                TextMessage textMessage = session.createTextMessage(message);
                mProducer.send(textMessage);
            }
        } finally {
            mProducer.close();
            session.close();
            connection.close();
        }
    }

    public String getLatestMessageContaining(String queueName, String contained) throws JMSException {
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
                    if (payload.contains(contained)
                            && Math.abs(System.currentTimeMillis() - message.getJMSTimestamp()) < 86400000) {
                        latestMessageContaining = payload;
                    }
                }
            }
        } finally {
            if (browser != null) {
                try {
                    browser.close();
                } catch (JMSException e) {
                    // Log error or handle exception
                    e.printStackTrace();
                }
            }
            if (session != null) {
                try {
                    session.close();
                } catch (JMSException e) {
                    // Log error or handle exception
                    e.printStackTrace();
                }
            }
            if (connection != null) {
                try {
                    connection.close();
                } catch (JMSException e) {
                    // Log error or handle exception
                    e.printStackTrace();
                }
            }
        }
        return latestMessageContaining;
    }

    public String getAlertId(String response) throws Exception {
        System.out.println("Response: " + response);
        int startIndex = response.indexOf("<identifier>");
        int endIndex = response.indexOf("</identifier>");
        if (startIndex == -1 || endIndex == -1) {
            throw new Exception("Response does not contain an identifier or not sent");
        }
        return response.substring(startIndex + 12, endIndex);
    }

    public long getNewestMessageTimestamp() throws JMSException {
        return getNewestMessageTimestamp(queueName);
    }

    public long getNewestMessageTimestamp(String queueName) throws JMSException {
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
                        e.printStackTrace();
                    }
                }
            }
        } catch (JMSException e) {
            e.printStackTrace();
        }

        return newestTimestamp;
    }

    public void clearQueue(String queueName) throws JMSException {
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
        while (consumer.receiveNoWait() != null) {
            // Do nothing, just consume to remove
        }

        consumer.close();
        session.close();
        connection.close();
    }

    public void clearQueue() throws JMSException {
        clearQueue(queueName);
    }

    public String getLastMessageAndClearPrevious(String queueNm) throws JMSException {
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
        MessageConsumer consumer = session.createConsumer(queue);

        Message message;
        String lastMessage = null;
        int messageCount = 0;

        // Wait up to 5 seconds for the first message
        while ((message = consumer.receive(5000)) != null) {
            messageCount++;
            if (message instanceof TextMessage) {
                lastMessage = ((TextMessage) message).getText();
            }
            // After the first message, use a short timeout for the rest
            message = consumer.receive(500);
        }

        System.out.println("Total messages consumed from queue [" + queueNm + "]: " + messageCount);
        if (lastMessage == null) {
            System.out.println("No messages found in queue [" + queueNm + "]");
        }

        consumer.close();
        session.close();
        connection.close();

        return lastMessage;
    }

    public java.util.List<String> getAllMessages(String queueNm) throws JMSException {
        MQConnectionFactory connectionFactory = new MQConnectionFactory();
        connectionFactory.setHostName(hostname);
        connectionFactory.setPort(port);
        connectionFactory.setChannel(channel);
        connectionFactory.setQueueManager(queueManager);
        connectionFactory.setTransportType(WMQConstants.WMQ_CM_CLIENT);

        java.util.List<String> messages = new java.util.ArrayList<>();
        Connection connection = null;
        Session session = null;
        QueueBrowser browser = null;

        try {
            connection = connectionFactory.createConnection(userId, userPwd);
            connection.start();
            session = connection.createSession(false, Session.AUTO_ACKNOWLEDGE);
            Queue queue = session.createQueue(queueNm);
            browser = session.createBrowser(queue);

            java.util.Enumeration<?> enumeration = browser.getEnumeration();
            while (enumeration.hasMoreElements()) {
                Message message = (Message) enumeration.nextElement();
                if (message instanceof TextMessage) {
                    messages.add(((TextMessage) message).getText());
                }
            }
        } finally {
            if (browser != null) {
                browser.close();
            }
            if (session != null) {
                session.close();
            }
            if (connection != null) {
                connection.close();
            }
        }
        return messages;
    }
}