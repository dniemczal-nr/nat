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

    //    public Enumeration<?> getMessages(String queueNm) throws JMSException {
    //        MQConnectionFactory connectionFactory = new MQConnectionFactory();
    //        connectionFactory.setHostName(hostname);
    //        connectionFactory.setPort(port);
    //        connectionFactory.setChannel(channel);
    //        connectionFactory.setQueueManager(queueManager);
    //        connectionFactory.setTransportType(WMQConstants.WMQ_CM_CLIENT);
    //        Session session;
    //        Connection connection = connectionFactory.createConnection(userId, userPwd);
    //        connection.start();
    //        session = connection.createSession(false, Session.AUTO_ACKNOWLEDGE);
    //        Queue queue = session.createQueue(queueNm);
    //        QueueBrowser browser = session.createBrowser(queue);
    //        final var enumer = browser.getEnumeration();
    //        browser.close();
    //        session.close();
    //        connection.close();
    //        return enumer;
    //    }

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

    public String getMsgContaining(Enumeration<?> enumeration, String contained) throws JMSException {
        String latestMessageContaining = "";
        while (enumeration.hasMoreElements()) {
            Message message = (Message) enumeration.nextElement();
            if (message instanceof TextMessage) {
                String payload = ((TextMessage) message).getText();
                if (payload.contains(contained) && Math.abs(System.currentTimeMillis() - message.getJMSTimestamp()) < 86400000) {
                    latestMessageContaining = payload;
                }
            }
        }
        return latestMessageContaining;
    }

    public String getMsgContaining(MessageEnumerationWrapper wrapper, String contained) throws JMSException {
        Enumeration<?> enumeration = wrapper.getEnumeration();
        String latestMessageContaining = "";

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
        return latestMessageContaining;
    }

    public String getAlertId(String response) {
        return response.substring(response.indexOf("<identifier>") + 12, response.indexOf("</identifier>"));
    }
}
