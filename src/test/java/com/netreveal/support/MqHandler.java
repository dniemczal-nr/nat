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

    public MqHandler(String hostname, int port, String channel, String queueManager, String queueName, String userId, String userPwd) {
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
        try (Connection connection = connectionFactory.createConnection(userId, userPwd); Session session = connection.createSession(false, Session.AUTO_ACKNOWLEDGE); MessageProducer mProducer = session.createProducer(session.createQueue(queueName))) {
            TextMessage textMessage = session.createTextMessage(message);
            mProducer.send(textMessage);
        }
    }

    public Enumeration<?> getMessages(String queueNm) throws JMSException {
        MQConnectionFactory connectionFactory = new MQConnectionFactory();
        connectionFactory.setHostName(hostname);
        connectionFactory.setPort(port);
        connectionFactory.setChannel(channel);
        connectionFactory.setQueueManager(queueManager);
        connectionFactory.setTransportType(WMQConstants.WMQ_CM_CLIENT);
        Enumeration<?> toReturn;
        try (Connection connection = connectionFactory.createConnection(userId, userPwd)) {
            connection.start();
            try (Session session = connection.createSession(false, Session.AUTO_ACKNOWLEDGE)) {
                Queue queue = session.createQueue(queueNm);
                try (QueueBrowser browser = session.createBrowser(queue)) {
                    toReturn = browser.getEnumeration();
                }
            }
        }
        return toReturn;
    }

    public String getResponseContaining(String outputQueue, String customerId) {
        try {
            Thread.sleep(2500);
        } catch (InterruptedException e) {
            e.printStackTrace();
        }
        MQConnectionFactory connectionFactory = new MQConnectionFactory();


        try {
            connectionFactory.setHostName(hostname);
            connectionFactory.setPort(port);
            connectionFactory.setChannel(channel);
            connectionFactory.setQueueManager(queueManager);
            connectionFactory.setTransportType(WMQConstants.WMQ_CM_CLIENT);
        } catch (JMSException e) {
            throw new RuntimeException(e);
        }


        try (Connection connection = connectionFactory.createConnection(userId, userPwd)) {

            connection.start();
            try (Session session = connection.createSession(false, Session.AUTO_ACKNOWLEDGE)) {

                Queue queue = session.createQueue(outputQueue);
                try (QueueBrowser browser = session.createBrowser(queue)) {

                    Enumeration<?> enumeration = browser.getEnumeration();
                    String latestMessageContaining = "";
                    while (enumeration.hasMoreElements()) {
                        Message message = (Message) enumeration.nextElement();
                        if (message instanceof TextMessage) {
                            String payload = ((TextMessage) message).getText();
                            if (payload.contains(customerId) && Math.abs(System.currentTimeMillis() - message.getJMSTimestamp()) < 86400000) {
                                latestMessageContaining = payload;
                            }
                        }
                    }
                    return latestMessageContaining;
                }
            }
        } catch (JMSException e) {
            throw new RuntimeException(e);
        }
    }

    public String getMsgContaining(Enumeration<?> enumeration, String contained) throws JMSException {
        String latestMessageContaining = "";
        while (enumeration.hasMoreElements()) {
            Message message = (Message) enumeration.nextElement();
            if (message instanceof TextMessage) {
                String payload = ((TextMessage) message).getText();
                System.out.println(payload);
                if (payload.contains(contained) && Math.abs(System.currentTimeMillis() - message.getJMSTimestamp()) < 86400000) {
                    latestMessageContaining = payload;
                }
            }
        }
        return latestMessageContaining;
    }
}
