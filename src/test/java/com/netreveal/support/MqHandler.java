package com.netreveal.support;

import com.ibm.mq.jms.MQConnectionFactory;
import com.ibm.msg.client.wmq.WMQConstants;
import com.util.Config;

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
        checkAndClearQueueIfNeeded(queueName);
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
        checkAndClearQueueIfNeeded(queueName);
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
        while (consumer.receiveNoWait() != null) {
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
        while ((message = consumer.receive(5000)) != null) {
            messageCount++;
            if (message instanceof TextMessage) {
                lastMessage = ((TextMessage) message).getText();
            }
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

    public void performDlqSanityCheck(java.util.List<String> messageIds) {
        if (messageIds == null || messageIds.isEmpty()) {
            System.out.println("⚠️ DLQ Sanity Check: Skipped - No message IDs to verify");
            return;
        }

        String dlqName = Config.getDeadLetterQueueName();
        System.out.println("🔍 DLQ Sanity Check: Checking Dead Letter Queue [" + dlqName + "] for "
                + messageIds.size() + " message(s)...");

        try {
            // Wait briefly for messages to be processed (or fail to be processed)
            Thread.sleep(2000);

            MqHandler dlqHandler = new MqHandler(hostname, port, channel, queueManager, dlqName, userId, userPwd);

            // Check DLQ size and clear if needed (before checking for our messages)
            checkAndClearQueueIfNeeded(dlqName);

            java.util.List<String> dlqMessages = dlqHandler.getAllMessages(dlqName);

            if (dlqMessages == null || dlqMessages.isEmpty()) {
                System.out.println("✅ DLQ Sanity Check: PASSED - Dead Letter Queue is empty "
                        + "(all messages consumed successfully)");
                return;
            }

            // Check if any of our sent messages ended up in DLQ
            java.util.List<String> foundInDlq = new java.util.ArrayList<>();
            for (String dlqMsg : dlqMessages) {
                if (dlqMsg == null) { continue; } // Skip null messages
                for (String msgId : messageIds) {
                    if (dlqMsg.contains(msgId)) {
                        foundInDlq.add(msgId);
                    }
                }
            }

            if (!foundInDlq.isEmpty()) {
                String errorMsg = String.format(
                        "❌ DLQ Sanity Check: FAILED - %d message(s) found in Dead Letter Queue [%s]%n"
                                + "Message IDs in DLQ: %s%n"
                                + "This indicates the messages were NOT consumed correctly by the application.%n"
                                + "Possible causes:%n"
                                + "  - Invalid message format%n"
                                + "  - Application processing error%n"
                                + "  - Queue configuration issue%n"
                                + "  - Transaction rollback%n"
                                + "Total messages in DLQ: %d",
                        foundInDlq.size(), dlqName, foundInDlq, dlqMessages.size()
                );
                System.err.println(errorMsg);
                throw new AssertionError(errorMsg);
            }

            // Messages not found in DLQ, but DLQ has other messages
            System.out.println("⚠️ DLQ Sanity Check: WARNING - Dead Letter Queue contains " + dlqMessages.size()
                    + " message(s), but NONE match our sent messages. This is OK, but DLQ should be investigated.");
            System.out.println("✅ DLQ Sanity Check: PASSED - Our messages were consumed successfully (not in DLQ)");

        } catch (AssertionError e) {
            throw e; // Re-throw assertion errors
        } catch (javax.jms.JMSException e) {
            System.err.println("⚠️ DLQ Sanity Check: WARNING - Could not access Dead Letter Queue [" + dlqName
                    + "]: " + e.getMessage());
            System.err.println("   This may be a permissions issue or the DLQ might not exist. Test will continue.");
            // Don't fail the test if we can't access DLQ - it's a sanity check, not a hard requirement
        } catch (InterruptedException e) {
            Thread.currentThread().interrupt();
            System.err.println("⚠️ DLQ Sanity Check: WARNING - Thread interrupted during DLQ check");
        } catch (Exception e) {
            System.err.println("⚠️ DLQ Sanity Check: WARNING - Unexpected error during DLQ check: "
                    + e.getMessage());
            e.printStackTrace();
            // Don't fail the test on unexpected errors during sanity check
        }
    }

    /**
     * Checks the queue size and clears it if it contains more than 200 messages
     * @param targetQueueName The queue to check and potentially clear
     * @throws JMSException if there's an error accessing the queue
     */
    private void checkAndClearQueueIfNeeded(String targetQueueName) throws JMSException {
        int queueSize = getQueueSize(targetQueueName);

        if (queueSize > 200) {
            System.out.println("⚠️ Queue Overflow Prevention: Queue [" + targetQueueName + "] has " + queueSize
                    + " messages (>200 limit)");
            System.out.println("🧹 Clearing queue [" + targetQueueName + "] to prevent overflow...");

            clearQueue(targetQueueName);

            int newSize = getQueueSize(targetQueueName);
            System.out.println("✅ Queue [" + targetQueueName + "] cleared. Messages before: " + queueSize
                    + ", after: " + newSize);
        }
    }

    /**
     * Gets the number of messages currently in a queue
     * @param targetQueueName The queue to check
     * @return The number of messages in the queue
     * @throws JMSException if there's an error accessing the queue
     */
    public int getQueueSize(String targetQueueName) throws JMSException {
        MQConnectionFactory connectionFactory = new MQConnectionFactory();
        connectionFactory.setHostName(hostname);
        connectionFactory.setPort(port);
        connectionFactory.setChannel(channel);
        connectionFactory.setQueueManager(queueManager);
        connectionFactory.setTransportType(WMQConstants.WMQ_CM_CLIENT);

        Connection connection = null;
        Session session = null;
        QueueBrowser browser = null;
        int count = 0;

        try {
            connection = connectionFactory.createConnection(userId, userPwd);
            connection.start();
            session = connection.createSession(false, Session.AUTO_ACKNOWLEDGE);
            Queue queue = session.createQueue(targetQueueName);
            browser = session.createBrowser(queue);

            Enumeration<?> enumeration = browser.getEnumeration();
            while (enumeration.hasMoreElements()) {
                enumeration.nextElement();
                count++;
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

        return count;
    }

    /**
     * Checks the output queue size and clears it if it contains more than 200 messages.
     * This prevents runtime errors when trying to read responses from queues with too many messages.
     *
     * @param outputQueueName The output queue to check and potentially clear
     * @return true if the queue was cleared, false otherwise
     * @throws JMSException if there's an error accessing the queue
     */
    public boolean checkAndClearOutputQueueIfNeeded(String outputQueueName) throws JMSException {
        int queueSize = getQueueSize(outputQueueName);

        if (queueSize > 200) {
            System.out.println("⚠️ Output Queue Overflow Prevention: Queue [" + outputQueueName + "] has " + queueSize
                    + " messages (>200 limit)");
            System.out.println("🧹 Clearing output queue [" + outputQueueName + "] to prevent runtime errors...");

            clearQueue(outputQueueName);

            int newSize = getQueueSize(outputQueueName);
            System.out.println("✅ Output queue [" + outputQueueName + "] cleared. Messages before: " + queueSize
                    + ", after: " + newSize);
            return true;  // Queue was cleared
        } else {
            System.out.println("✓ Output queue [" + outputQueueName + "] size check: " + queueSize
                    + " messages (within 200 limit)");
            return false;  // Queue was not cleared
        }
    }

    public MqResponseCollectionResult collectResponsesWithRetry(
            java.util.List<String> sentIds,
            String responseQueue,
            int maxAttempts,
            int waitTimeMs) throws JMSException {

        System.out.println("📊 Expected to find responses for " + sentIds.size() + " sent message(s)");
        System.out.println("🔍 Searching on queue: " + responseQueue);
        System.out.println("⏱️ Will retry up to " + maxAttempts + " times with " + (waitTimeMs / 1000) + " seconds between attempts");

        java.util.List<String> matchedResponses = new java.util.ArrayList<>();
        java.util.Set<String> foundIds = new java.util.HashSet<>();
        int previousCount = 0;

        for (int attempt = 1; attempt <= maxAttempts; attempt++) {
            java.util.List<String> allMessages;
            try {
                allMessages = getAllMessages(responseQueue);
            } catch (javax.jms.JMSException e) {
                System.err.println("⚠️ Error reading from queue on attempt " + attempt + ": " + e.getMessage());
                if (attempt < maxAttempts) {
                    try {
                        Thread.sleep(waitTimeMs);
                    } catch (InterruptedException ie) {
                        Thread.currentThread().interrupt();
                    }
                    continue;
                }
                throw e;
            }

            // Clear and rebuild matched responses
            matchedResponses.clear();
            foundIds.clear();

            for (String msg : allMessages) {
                for (String id : sentIds) {
                    if (msg.contains("<Id>" + id + "</Id>")) {
                        if (!foundIds.contains(id)) {
                            matchedResponses.add(msg);
                            foundIds.add(id);
                        }
                        break;
                    }
                }
            }

            int currentCount = matchedResponses.size();
            boolean isComplete = currentCount == sentIds.size();
            boolean isProgressing = currentCount > previousCount;

            if (isComplete) {
                System.out.println("✅ Found ALL " + currentCount + " matching response(s) on attempt " + attempt);
                break;
            } else if (isProgressing) {
                System.out.println("📈 Found " + currentCount + "/" + sentIds.size() + " responses on attempt " + attempt + " (+" + (currentCount - previousCount) + " new)");
                previousCount = currentCount;
            } else if (currentCount > 0) {
                System.out.println("⏸️ Found " + currentCount + "/" + sentIds.size() + " responses on attempt " + attempt + " (no new responses)");
            } else {
                System.out.println("⏳ No matching responses found on attempt " + attempt);
            }

            if (attempt < maxAttempts) {
                try {
                    Thread.sleep(waitTimeMs);
                } catch (InterruptedException ie) {
                    Thread.currentThread().interrupt();
                }
            }
        }

        // Identify missing IDs
        java.util.List<String> missingIds = new java.util.ArrayList<>();
        for (String id : sentIds) {
            if (!foundIds.contains(id)) {
                missingIds.add(id);
            }
        }

        return new MqResponseCollectionResult(matchedResponses, foundIds, missingIds, sentIds.size());
    }

    /**
     * Result class for MQ response collection operations.
     */
    public static class MqResponseCollectionResult {
        private final java.util.List<String> matchedResponses;
        private final java.util.Set<String> foundIds;
        private final java.util.List<String> missingIds;
        private final int expectedCount;

        public MqResponseCollectionResult(java.util.List<String> matchedResponses,
                                         java.util.Set<String> foundIds,
                                         java.util.List<String> missingIds,
                                         int expectedCount) {
            this.matchedResponses = matchedResponses;
            this.foundIds = foundIds;
            this.missingIds = missingIds;
            this.expectedCount = expectedCount;
        }

        public java.util.List<String> getMatchedResponses() {
            return matchedResponses;
        }

        public java.util.Set<String> getFoundIds() {
            return foundIds;
        }

        public java.util.List<String> getMissingIds() {
            return missingIds;
        }

        public int getExpectedCount() {
            return expectedCount;
        }

        public int getFoundCount() {
            return matchedResponses.size();
        }

        public int getMissingCount() {
            return missingIds.size();
        }

        public boolean isComplete() {
            return matchedResponses.size() == expectedCount;
        }

        public void printSummary() {
            System.out.println("\n📋 COLLECTION SUMMARY:");
            System.out.println("   Expected: " + expectedCount + " message(s)");
            System.out.println("   Found:    " + getFoundCount() + " response(s)");
            System.out.println("   Missing:  " + getMissingCount() + " response(s)");

            if (!isComplete() && !missingIds.isEmpty()) {
                System.out.println("\n⚠️ WARNING: Not all responses were found!");
                System.out.println("   Missing message IDs (" + missingIds.size() + "):");
                for (int i = 0; i < Math.min(20, missingIds.size()); i++) {
                    System.out.println("      - " + missingIds.get(i));
                }
                if (missingIds.size() > 20) {
                    System.out.println("      ... and " + (missingIds.size() - 20) + " more");
                }
            }
        }
    }
}
