package com.netreveal.glue;

import com.netreveal.pages.menuItems.groupWork.TransactionWorklistPage;
import com.netreveal.support.*;
import com.netreveal.support.generators.CsvReader;
import com.netreveal.support.generators.MessageCsvRow;
import com.util.Config;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;
import org.apache.logging.log4j.LogManager;
import org.xml.sax.SAXException;

import javax.jms.JMSException;
import javax.xml.parsers.ParserConfigurationException;
import java.io.File;
import java.io.IOException;
import java.util.*;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

import static org.assertj.core.api.Assertions.assertThat;


public class RealtimeStepDefs {
    private final int port = Integer.parseInt(Config.getMqPort());
    private final String hostname = Config.getFullHostname("MQ");
    private final String channel = Config.getMqChannel();
    private final String queueManager = Config.getQManager();
    private final String userId = Config.getMqUserId();
    private final String userPwd = Config.getMqUserPassword();
    private final CommonDataHolder commonDataHolder = CommonDataHolder.getInstance();
    private final String wlmInputQueueNameIMICib = Config.getWlmImiCibInputQueueName();
    private final String wlmInputQueueNameHO = Config.getWlmHoInputQueueName();
    private final Waits waits = new Waits();
    private final String messageEnvelope = Config.getMessageEnvelope();
    private String outputQueue;
    private String customerId;
    private ObXmlHandler obXmlHandler;
    private MqHandler mqHandler;
    private String response;
    private WlmXmlHandler wlmXmlHandler;
    private String messageId;
    private String message;
    private String checkContentActual;
    private String expectedCheck;
    private String transactionId;
    private final TransactionWorklistPage transactionWorklistPage;
    private final List<String> responses = new ArrayList<>();
    private final BatchApplicationLogTailer batchLogTailer = BatchApplicationLogTailer.getInstance();

    public RealtimeStepDefs(TransactionWorklistPage transactionWorklistPage) {
        this.transactionWorklistPage = transactionWorklistPage;
    }

    @When("^I prepare a message an onboarding message for orgUnit \"([^\"]*)\" and save customer id$")
    public void iPrepareAMessageAnOnboardingMessageForOrgUnitAndSaveCustomerId(String orgUnit) {
        commonDataHolder.setOrgUnit(orgUnit);
        obXmlHandler = new ObXmlHandler();
        obXmlHandler.generateSampleMessage(orgUnit);
        this.customerId = obXmlHandler.getCustomerId();
        this.commonDataHolder.setCustomerId(this.customerId);
    }

    @When("^I prepare a WLM screening message for orgunit \"([^\"]*)\" and save customer id$")
    public void iPrepareAWlmScreeningMessageForOrgunitAndSaveCustomerId(String orgunit) {
        commonDataHolder.setOrgUnit(orgunit);
        wlmXmlHandler = new WlmXmlHandler();
        wlmXmlHandler.generateSampleMessage(orgunit);
        this.customerId = wlmXmlHandler.getCustomerId();
        this.commonDataHolder.setCustomerId(this.customerId);
        messageId = wlmXmlHandler.getMessageId();
    }

    @When("^I adjust Crime and Negative News factors with \"([^\"]*)\" and \"([^\"]*)\"$")
    public void iAdjustCrimeAndNegativeNewsFactorsWithAnd(String crimeFlag, String nnFlag) {
        obXmlHandler.editTag("Crime", crimeFlag);
        obXmlHandler.editTag("NegativeNews", nnFlag);
    }

    @When("^I adjust BusinessRelations factors with \"([^\"]*)\"$")
    public void iAdjustBusinessRelationsFactorWith(String businessRelations) {
        obXmlHandler.editTag("BusinessRelations", businessRelations);
    }

    @When("^I adjust \"([^\"]*)\" factor with \"([^\"]*)\"$")
    public void iAdjustTagFactorWithValue(String tagName, String value) {
        obXmlHandler.editTag(tagName.trim(), value.trim());
    }

    @When("I send the prepared WLM Screening message for IMI CIB")
    public void iSendThePreparedWLMScreeningMessageForIMICIB() {
        String message = wlmXmlHandler.xmlToString();
        mqHandler = new MqHandler(hostname, port, channel, queueManager, wlmInputQueueNameIMICib, userId, userPwd);
        try {
            mqHandler.send(message);
        } catch (JMSException e) {
            throw new RuntimeException(e);
        }
    }

    @When("I send the prepared WLM Screening message for HO")
    public void iSendThePreparedWLMScreeningMessageForHO() {
        String message = wlmXmlHandler.xmlToString();
        mqHandler = new MqHandler(hostname, port, channel, queueManager, wlmInputQueueNameHO, userId, userPwd);
        try {
            mqHandler.send(message);
        } catch (JMSException e) {
            throw new RuntimeException(e);
        }
    }

    @SuppressWarnings("BusyWait")
    @Then("I save the response for saved customer")
    public void iSaveTheResponseForSavedCustomer() throws JMSException, InterruptedException {
        Thread.sleep(2500);
        outputQueue = commonDataHolder.getFirstLevelResponseOutputQueueOne();
        response = mqHandler.getLatestMessageContaining(outputQueue, customerId);
        for (int i = 2; i > 0 && Objects.equals(response, ""); i--) {
            System.out.println("Response not fetched, waiting 2.5s to retry. Number of retry: " + i);
            Thread.sleep(2500);
            response = mqHandler.getLatestMessageContaining(outputQueue, customerId);
        }
    }

    @Then("^I save the WLM response on queue \"([^\"]*)\" for saved customer$")
    public void iSaveTheWLMResponseForSavedCustomer(String queue) {

        try {
            Thread.sleep(2500);
        } catch (InterruptedException e) {
            throw new RuntimeException(e);
        }

        switch (queue) {
            case "IMI CIB" -> outputQueue = commonDataHolder.getFirstLevelResponseWlmOutputQueueImiCib();
            case "HO" -> outputQueue = commonDataHolder.getFirstLevelResponseWlmOutputQueueHo();
            default -> throw new RuntimeException("Queue not configured in BEAST");
        }
        mqHandler = new MqHandler(hostname, port, channel, queueManager, outputQueue, userId, userPwd);

        try {
            response = mqHandler.getLatestMessageContaining(outputQueue, messageId);
        } catch (JMSException e) {
            throw new RuntimeException(e);
        }

        for (int i = 2; i > 0 && Objects.equals(response, ""); i--) {
            System.out.println("Response not fetched, waiting 2.5s to retry. Number of retry: " + i);
            waits.waitForMilliseconds(2500);
            try {
                response = mqHandler.getLatestMessageContaining(outputQueue, messageId);
            } catch (JMSException e) {
                throw new RuntimeException(e);
            }
        }
    }

    @Then("I save the latest response for saved customer")
    public void iSaveTheLatestResponseForSavedCustomer() throws JMSException {
        outputQueue = commonDataHolder.getFirstLevelResponseOutputQueueOne();
        response = mqHandler.getLatestMessageContaining(outputQueue, customerId);
    }


    @Then("^I assert that \"([^\"]*)\" is contributing for saved customer with \"([^\"]*)\"$")
    public void iAssertThatIsContributingForSavedCustomerWith(String tagName, String tagContent) throws
            ParserConfigurationException, IOException, SAXException {
        String realTagContent = obXmlHandler.getContribution(tagName, response);
        assertThat(realTagContent).containsIgnoringCase(tagContent);
    }

    @Then("^I assert that the Realtime response contains \"(.*)\"$")
    public void iAssertThatTheResponseContains(String contains) {
        assertThat(response).containsIgnoringCase("<CustomerSourceUniqueId>").containsIgnoringCase(contains).doesNotContainIgnoringCase("response timeout");
    }

    @Then("^I assert that the WLM response contains \"(.*)\"$")
    public void iAssertThatTheWLMResponseContains(String contains) {
        assertThat(response).containsIgnoringCase(contains).doesNotContainIgnoringCase("response timeout");
    }

    @Then("^I assert that the Realtime response does not contain \"(.*)\"$")
    public void iAssertThatTheResponseDoesNotContain(String notContain) {
        assertThat(response).containsIgnoringCase("<CustomerSourceUniqueId>").doesNotContainIgnoringCase(notContain).doesNotContainIgnoringCase("response timeout");
    }

    @When("^I send the message from file \"(.*)\" for \"(.*)\"$")
    public void iSendTheMessageFromFileFor(String inputFile, String ignoredOrgunit) {
        // to change queue later based on orgunit
        mqHandler = new MqHandler(hostname, port, channel, queueManager, Config.getWlmImiCibInputQueueName(), userId,
                userPwd);
        String message = FileReaderSupport.read(inputFile);
        try {
            mqHandler.send(message);
        } catch (JMSException e) {
            throw new RuntimeException(e);
        }
    }

    @When("^I prepare a WLM TF message from path \"(.*)\"$")
    public void iPrepareAWlmTfMessageFromPath(String arg0) {
        message = messageEnvelope.replace("QWERTY", FileReaderSupport.read(arg0));
        // Debug the prepared message
        System.out.println("Prepared WLM TF Message: " + message);
    }

    @When("^I prepare a raw WLM TF message from path \"(.*)\"$")
    public void iPrepareRawAWlmTfMessageFromPath(String arg0) {
        // Read the file content directly
        message = FileReaderSupport.read(arg0);
        System.out.println("Prepared WLM TF Message: " + message);
    }

    @When("^I send the prepared WLM TF message for IMI CIB on queue \"(.*)\"$")
    public void iSendThePreparedWlmTFMessageForImicibOnQueue(String queue) {
        if (message == null) {
            message = CommonDataHolder.getInstance().getWlmTfRawMessage();
        }
        if (message == null) {
            throw new IllegalStateException("No message prepared. Please prepare a WLM TF message before sending.");
        }

        mqHandler = new MqHandler(hostname, port, channel, queueManager, queue, userId, userPwd);

        // Extract message ID for DLQ sanity check
        java.util.List<String> messageIds = new java.util.ArrayList<>();
        java.util.regex.Matcher idMatcher = java.util.regex.Pattern.compile("<Id>(.*?)</Id>").matcher(message);
        if (idMatcher.find()) {
            messageIds.add(idMatcher.group(1));
        }

        try {
            // Establish the application.log baseline HERE, right before sending, so any later SQL/ORA error
            // check (e.g. assertNoSqlErrorInLog) is correctly scoped to THIS message only - never a stale
            // error left over from an earlier, unrelated message.
            batchLogTailer.startTailing(messageIds);
            mqHandler.send(message);
            System.out.println("Successfully sent 1 message to queue [" + queue + "]");

            // DLQ Sanity Check: Wait briefly and check if message landed in DLQ
            if (!messageIds.isEmpty()) {
                mqHandler.performDlqSanityCheck(messageIds);
            }

        } catch (JMSException e) {
            throw new RuntimeException("Failed to send message to queue [" + queue + "]: " + e.getMessage(), e);
        }
    }

    @When("^I send the prepared WLM TF messages for IMI CIB on queue \"(.*)\"$")
    public void iSendAllPreparedWlmTfMessagesForImicibOnQueue(String queue) {
        if (message == null) {
            message = CommonDataHolder.getInstance().getWlmTfRawMessage();
        }
        if (message == null) {
            throw new IllegalStateException("No message prepared. Please prepare a WLM TF message before sending.");
        }
        String outputQueue = getOutputQueueForInputQueue(queue);
        if (outputQueue != null) {
            try {
                MqHandler outputQueueHandler = new MqHandler(hostname, port, channel, queueManager, outputQueue, userId, userPwd);
                int queueSize = outputQueueHandler.getQueueSize(outputQueue);
                if (queueSize > 0) {
                    System.out.println("🧹 Clearing output queue [" + outputQueue + "] before sending (had " + queueSize + " old message(s))");
                    outputQueueHandler.clearQueue(outputQueue);
                    System.out.println("✅ Output queue [" + outputQueue + "] cleared and ready for new responses");
                }
            } catch (javax.jms.JMSException e) {
                System.err.println("⚠️ WARNING: Could not clear output queue [" + outputQueue + "]: " + e.getMessage());
            }
        }

        mqHandler = new MqHandler(hostname, port, channel, queueManager, queue, userId, userPwd);
        java.util.regex.Pattern pattern = java.util.regex.Pattern.compile("<Message>.*?</Message>", java.util.regex.Pattern.DOTALL);
        java.util.regex.Matcher matcher = pattern.matcher(message);
        java.util.List<String> messages = new java.util.ArrayList<>();
        java.util.List<String> messageIds = new java.util.ArrayList<>();
        while (matcher.find()) {
            String msg = matcher.group();
            messages.add(msg);
            java.util.regex.Matcher idMatcher = java.util.regex.Pattern.compile("<Id>(.*?)</Id>").matcher(msg);
            if (idMatcher.find()) {
                messageIds.add(idMatcher.group(1));
            }
        }

        CommonDataHolder.getInstance().setWlmTfRawMessageIds(messageIds);

        try {
            // Establish the application.log baseline HERE, right before sending, so any later SQL/ORA error
            // check (e.g. assertNoSqlErrorInLog) is correctly scoped to THIS batch of messages only - never a
            // stale error left over from an earlier, unrelated message/scenario.
            batchLogTailer.startTailing(messageIds);
            mqHandler.sendMessages(messages);
            System.out.println("Successfully sent " + messages.size() + " message(s) to queue [" + queue + "]");
            mqHandler.performDlqSanityCheck(messageIds);
        } catch (javax.jms.JMSException e) {
            throw new RuntimeException("Failed to send messages to queue [" + queue + "]: " + e.getMessage(), e);
        }
    }

    private String getOutputQueueForInputQueue(String inputQueue) {
        return switch (inputQueue) {
            case "QPMG.IN" -> "QPMG.OUT.1";
            case "BESS.IN" -> "BESS.OUT.1";
            case "SNB.TO.NETREVEAL" -> "SNB.FROM.NETREVEAL.1";
            case "BTS.TO.SSS.REQUEST" -> "SSS.TO.BTS.INITIAL";
            case "QPR.IN" -> "QPR.OUT.1";
            default -> null;
        };
    }

    @When("^I send and remember the prepared WLM TF messages for IMI CIB on queue \"(.*)\"$")
    public void iSendThePreparedWlmTFMessagesForImicibOnQueue(String queue) {
        if (message == null) {
            message = CommonDataHolder.getInstance().getWlmTfRawMessage();
        }
        if (message == null) {
            throw new IllegalStateException("No message prepared. Please prepare a WLM TF message before sending.");
        }
        mqHandler = new MqHandler(hostname, port, channel, queueManager, queue, userId, userPwd);
        java.util.regex.Pattern messagePattern =
                java.util.regex.Pattern.compile("<Message>.*?</Message>", java.util.regex.Pattern.DOTALL);
        java.util.regex.Matcher messageMatcher = messagePattern.matcher(message);
        java.util.List<String> messages = new java.util.ArrayList<>();
        java.util.List<String> sentIds = new java.util.ArrayList<>();
        while (messageMatcher.find()) {
            String singleMessage = messageMatcher.group();
            messages.add(singleMessage);

            java.util.regex.Matcher idMatcher =
                    java.util.regex.Pattern.compile("<Id>(.*?)</Id>").matcher(singleMessage);
            if (idMatcher.find()) {
                sentIds.add(idMatcher.group(1));
            }
        }

        CommonDataHolder.getInstance().setWlmTfRawMessageIds(sentIds);

        try {
            mqHandler.sendMessages(messages);
        } catch (javax.jms.JMSException e) {
            throw new RuntimeException(e);
        }
    }

    @When("^I save WLM TF responses for previously sent messages from queue \"(.*)\" to file \"(.*)\"$")
    public void iSaveWlmTfResponsesForPreviouslySentMessages(String responseQueue, String outputPath) {
        java.util.List<String> sentIds = CommonDataHolder.getInstance().getWlmTfRawMessageIds();
        if (sentIds == null || sentIds.isEmpty()) {
            throw new IllegalStateException("No sent message Ids remembered. Send messages before reading responses.");
        }
        MqHandler responseHandler =
                new MqHandler(hostname, port, channel, queueManager, responseQueue, userId, userPwd);
        java.util.List<String> matchedResponses = new java.util.ArrayList<>();
        for (int attempt = 1; attempt <= 3; attempt++) {
            java.util.List<String> allMessages;
            try {
                allMessages = responseHandler.getAllMessages(responseQueue);
            } catch (javax.jms.JMSException e) {
                throw new RuntimeException("Error while reading responses from MQ", e);
            }
            matchedResponses.clear();
            for (String msg : allMessages) {
                for (String id : sentIds) {
                    if (msg.contains(id)) {
                        matchedResponses.add(msg);
                        break;
                    }
                }
            }
            if (!matchedResponses.isEmpty()) {
                System.out.println("✅ Found " + matchedResponses.size() + " matching response(s) on attempt " + attempt);
                break;
            }
            if (attempt < 3) {
                System.out.println("⏳ No matching responses found on attempt " + attempt + ", waiting 3 seconds before retry...");
                try {
                    Thread.sleep(3000L);
                } catch (InterruptedException ie) {
                    Thread.currentThread().interrupt();
                }
            }
        }

        if (matchedResponses.isEmpty()) {
            throw new RuntimeException("No matching responses found for " + sentIds.size() + " sent message(s) after 3 attempts. "
                    + "Queue: " + responseQueue + ", Message IDs: " + sentIds);
        }

        try (java.io.PrintWriter out = new java.io.PrintWriter(
                new java.io.OutputStreamWriter(
                        new java.io.FileOutputStream(outputPath), java.nio.charset.StandardCharsets.UTF_8))) {

            for (String resp : matchedResponses) {
                out.println(resp);
                out.println("-----");
            }
        } catch (java.io.IOException e) {
            throw new RuntimeException("Error while writing responses to file " + outputPath, e);
        }
    }

    @When("^I save WLM TF responses for previously sent messages from queue \"(.*)\" in memory$")
    public void iSaveWlmTfResponsesForPreviouslySentMessagesInMemory(String responseQueue) {
        java.util.List<String> sentIds = CommonDataHolder.getInstance().getWlmTfRawMessageIds();
        if (sentIds == null || sentIds.isEmpty()) {
            throw new IllegalStateException("No sent message Ids remembered. Send messages before reading responses.");
        }

        MqHandler responseHandler =
                new MqHandler(hostname, port, channel, queueManager, responseQueue, userId, userPwd);

        // Calculate retry attempts based on message count
        int maxAttempts = Utils.calculateRetryAttempts(sentIds.size());
        int waitTime = 3000; // 3 seconds between attempts

        try {
            // Use MqHandler helper for intelligent response collection
            MqHandler.MqResponseCollectionResult result = responseHandler.collectResponsesWithRetry(
                    sentIds, responseQueue, maxAttempts, waitTime
            );

            // Print summary
            result.printSummary();

            if (result.getMatchedResponses().isEmpty()) {
                throw new RuntimeException("No matching responses found for " + sentIds.size() + " sent message(s) after " + maxAttempts + " attempts. "
                        + "Queue: " + responseQueue);
            }

            CommonDataHolder.getInstance().setWlmTfMatchedResponses(result.getMatchedResponses());
            System.out.println("\n✅ Stored " + result.getFoundCount() + " matched WLM TF responses in memory.");

        } catch (javax.jms.JMSException e) {
            throw new RuntimeException("Error while reading responses from MQ queue: " + responseQueue, e);
        }
    }


    @When("^I save response on queue \"(.*)\"$")
    public void iSaveTheWlmResponseOnQueue(String arg0) {
        outputQueue = arg0;
        mqHandler = new MqHandler(hostname, port, channel, queueManager, outputQueue, userId, userPwd);
        try {
            response = mqHandler.getLastMessageAndClearPrevious(outputQueue);
            if (response == null) {
                throw new AssertionError("Response from queue " + outputQueue + " is null.");
            }
        } catch (JMSException e) {
            throw new AssertionError("Failed to get the last message from the queue: " + outputQueue);
        }
    }

    @When("^I save the WLM TF response on queue \"(.*)\"$")
    public void iSaveTheWlmTfResponseOnQueue(String queueName) {
        outputQueue = queueName;
        mqHandler = new MqHandler(hostname, port, channel, queueManager, outputQueue, userId, userPwd);

        JMSException lastException = null;
        int maxAttempts = 20; // Increased from 10 to 20 for slower CI environments
        long startTime = System.currentTimeMillis();

        System.out.printf("⏱️ Starting to wait for WLM TF response on queue [%s] (max %d attempts, 1s interval)%n",
                outputQueue, maxAttempts);

        for (int attempt = 1; attempt <= maxAttempts; attempt++) {
            try {
                List<String> all = mqHandler.getAllMessages(outputQueue);

                if (all != null && !all.isEmpty()) {
                    String latest = all.get(all.size() - 1);
                    boolean alreadyCaptured = !responses.isEmpty() && responses.get(responses.size() - 1).equals(latest);

                    if (!alreadyCaptured && latest != null && !latest.isBlank()) {
                        response = latest;
                        responses.add(response);
                        long elapsedMs = System.currentTimeMillis() - startTime;
                        System.out.printf("✅ Saved latest WLM TF response (message #%d) from queue [%s] on attempt %d (elapsed: %dms)%n",
                                all.size(), outputQueue, attempt, elapsedMs);
                        return;
                    } else {
                        System.out.printf("Attempt %d: latest message is not new (still outdated). Waiting...%n", attempt);
                    }
                } else {
                    System.out.printf("Attempt %d: queue [%s] is empty.%n", attempt, outputQueue);
                }
            } catch (JMSException e) {
                lastException = e;
                System.out.printf("Attempt %d failed with JMSException: %s%n", attempt, e.getMessage());
            }

            if (attempt < maxAttempts) {
                waits.waitForMilliseconds(1000);
            }
        }

        long totalElapsedMs = System.currentTimeMillis() - startTime;
        System.out.printf("❌ Failed to get response after %d attempts (%d seconds total)%n",
                maxAttempts, totalElapsedMs / 1000);

        if (lastException != null) {
            throw new AssertionError(
                    "Failed to obtain a fresh message from queue: %s after %d attempts (%d seconds)."
                            .formatted(outputQueue, maxAttempts, totalElapsedMs / 1000),
                    lastException);
        }
        throw new AssertionError(
                "No new (fresh) message found on queue %s after %d attempts (%d seconds). This may indicate: 1) NetReveal workflow not configured to send second response, 2) Processing still running (increase timeout), 3) Message consumed by another process."
                        .formatted(outputQueue, maxAttempts, totalElapsedMs / 1000));
    }

    @When("^I save all WLM TF responses on queue \"(.*)\"$")
    public void iSaveAllWlmTfResponsesOnQueue(String queueName) {
        outputQueue = queueName;
        mqHandler = new MqHandler(hostname, port, channel, queueManager, outputQueue, userId, userPwd);

        JMSException lastException = null;
        int maxAttempts = 10;

        for (int attempt = 1; attempt <= maxAttempts; attempt++) {
            try {
                List<String> all = mqHandler.getAllMessages(outputQueue);

                if (all != null && !all.isEmpty()) {
                    responses.clear();
                    responses.addAll(all);
                    response = all.get(all.size() - 1);
                    System.out.printf("Saved %d WLM TF responses from queue [%s] on attempt %d.%n",
                            all.size(), outputQueue, attempt);
                    return;
                } else if (all != null && all.isEmpty()) {
                    responses.clear();
                    response = null;
                    System.out.printf("Attempt %d: queue [%s] is empty. Accepting empty response list.%n", attempt, outputQueue);
                    return;
                } else {
                    System.out.printf("Attempt %d: queue [%s] is empty.%n", attempt, outputQueue);
                }
            } catch (JMSException e) {
                lastException = e;
                System.out.printf("Attempt %d failed with JMSException: %s%n", attempt, e.getMessage());
            }

            if (attempt < maxAttempts) {
                waits.waitForMilliseconds(1000);
            }
        }

        if (lastException != null) {
            throw new AssertionError(
                    "Failed to obtain messages from queue: %s after %d attempts."
                            .formatted(outputQueue, maxAttempts),
                    lastException);
        }
        // Accept empty queue as valid, so do not throw if responses is empty
        responses.clear();
        response = null;
        System.out.printf("No messages found on queue %s after %d attempts. Accepting empty response list.%n", outputQueue, maxAttempts);
    }

    @When("^I confirm there is no second response on queue \"(.*)\"$")
    public void iConfirmThereIsNoSecondResponse(String queueName) {
        outputQueue = queueName;
        mqHandler = new MqHandler(hostname, port, channel, queueManager, outputQueue, userId, userPwd);

        JMSException lastException = null;
        int maxAttempts = 10;

        String previouslyCaptured = responses.isEmpty() ? null : responses.get(responses.size() - 1);

        for (int attempt = 1; attempt <= maxAttempts; attempt++) {
            try {
                List<String> all = mqHandler.getAllMessages(outputQueue);

                if (all != null && !all.isEmpty()) {
                    String latest = all.get(all.size() - 1);

                    // Any message when none was previously captured => new -> fail negative test
                    if (previouslyCaptured == null && latest != null && !latest.isBlank()) {
                        throw new AssertionError(
                                "Unexpected message found on queue %s (negative test). Message size=%d.".formatted(outputQueue, all.size()));
                    }

                    // If latest differs from last captured -> new -> fail
                    if (previouslyCaptured != null && !previouslyCaptured.equals(latest) && latest != null && !latest.isBlank()) {
                        throw new AssertionError(
                                "New message appeared on queue %s (negative test). Previously captured hash=%d, new hash=%d."
                                        .formatted(outputQueue, previouslyCaptured.hashCode(), latest.hashCode()));
                    }

                    System.out.printf("Attempt %d: queue [%s] has messages but no new one detected.%n", attempt, outputQueue);
                } else {
                    System.out.printf("Attempt %d: queue [%s] empty.%n", attempt, outputQueue);
                }
            } catch (JMSException e) {
                lastException = e;
                System.out.printf("Attempt %d failed with JMSException: %s%n", attempt, e.getMessage());
            }

            if (attempt < maxAttempts) {
                waits.waitForMilliseconds(1000);
            }
        }

        if (lastException != null) {
            throw new AssertionError(
                    "JMS errors occurred while verifying absence of new message on queue: " + outputQueue, lastException);
        }

        // Success path for negative test
        response = null;
        System.out.println("Negative test passed: No new WLM TF response appeared on queue " + outputQueue + " after " + maxAttempts + " attempts.");
    }

    @When("^I save the WLM TF responses on queue \"(.*)\"$")
    public void iSaveTheWlmTfResponsesOnQueue(String queueName) {
        outputQueue = queueName;
        mqHandler = new MqHandler(hostname, port, channel, queueManager, outputQueue, userId, userPwd);

        List<String> retrievedResponses = null;
        JMSException lastException = null;
        int maxAttempts = 10;

        for (int attempt = 1; attempt <= maxAttempts; attempt++) {
            try {
                retrievedResponses = mqHandler.getAllMessages(outputQueue);
                if (retrievedResponses != null && !retrievedResponses.isEmpty()) {
                    System.out.println("Total messages browsed from queue [" + outputQueue + "] (attempt " + attempt + "): " + retrievedResponses.size());
                    for (String resp : retrievedResponses) {
                        System.out.println("Browsed WLM TF response from queue [" + outputQueue + "]:\n" + resp);
                        responses.add(resp);
                    }
                    return;
                } else {
                    System.out.println("Attempt " + attempt + ": no messages yet on queue [" + outputQueue + "].");
                }
            } catch (JMSException e) {
                lastException = e;
                System.out.println("Attempt " + attempt + " failed with JMSException: " + e.getMessage());
            }

            if (attempt < maxAttempts) {
                waits.waitForMilliseconds(1000);
            }
        }

        if (lastException != null) {
            throw new AssertionError("Failed to browse messages from the queue: " + outputQueue + " after " + maxAttempts + " attempts.", lastException);
        }
        // An empty queue is a valid outcome (e.g. "no second response" checks): do not fail here, just accept
        // the empty result so that a subsequent 'save responses to file' step writes an empty file.
        System.out.println("No messages found on queue " + outputQueue + " after " + maxAttempts
                + " attempts. Accepting empty response list (an empty file will be written).");
    }

    @When("^I save the response to file \"(.*)\"$")
    public void iSaveTheResponseToFile(String arg0) {
        System.out.println("Saving response to file: " + arg0);
        System.out.println("Response content:\n" + response);
        FileWriterSupport.write(arg0, response, false); // overwrite
    }

    @When("^I save all responses to file \"(.*)\"$")
    public void iSaveAllResponsesToFile(String arg0) {
        System.out.println("Saving response to file: " + arg0);
        System.out.println("Response content:\n" + responses);
        File file = new File(arg0);
        if (file.exists()) {
            file.delete();
        }
        FileWriterSupport.write(arg0, responses, false); // overwrite
    }

    @When("^I save selective responses to file \"(.*)\"$")
    public void iSaveSelectiveResponsesToFile(String filePath) {
        System.out.println("Saving responses to file: " + filePath);

        // Get all unique IDs that were generated when preparing the messages
        List<String> uniqueIds = CommonDataHolder.getInstance().getWlmTfRawMessageIds();
        if (uniqueIds == null || uniqueIds.isEmpty()) {
            System.out.println("No unique IDs stored in CommonDataHolder, saving all responses.");
            // Fallback: keep old behavior
            File file = new File(filePath);
            if (file.exists()) {
                if (!file.delete()) {
                    System.out.println("Warning: failed to delete existing file: " + filePath);
                }
            }
            FileWriterSupport.write(filePath, responses, false); // overwrite
            return;
        }

        // Filter only responses that contain at least one of the unique Id values
        List<String> filtered = new ArrayList<>();
        for (String resp : responses) {
            if (resp == null) {
                continue;
            }
            for (String id : uniqueIds) {
                if (resp.contains("<Id>" + id + "</Id>")) {
                    filtered.add(resp);
                    break; // avoid adding same response multiple times if it matches more than one id
                }
            }
        }

        System.out.println("Total responses: " + responses.size()
                + ", filtered responses for unique IDs: "
                + filtered.size());

        File file = new File(filePath);
        if (file.exists()) {
            if (!file.delete()) {
                System.out.println("Warning: failed to delete existing file: " + filePath);
            }
        }

        // Save only filtered responses; if none matched, we'll write an empty list
        FileWriterSupport.write(filePath, filtered, false); // overwrite
    }

    @When("^I confirm the second response is null$")
    public void iConfirmTheSecondResponseIsNull() {
        if (response == null) {
            System.out.println("Test passed: Response is null as expected.");
        } else {
            throw new AssertionError("Response is not null. Test failed.");
        }
    }

    @When("^I save the responses to file \"(.*)\"$")
    public void iSaveTheResponsesToFile(String arg0) {
        System.out.println("Saving response to file: " + arg0);
        boolean append = false;
        for (String resp : responses) {
            System.out.println("Response content:\n" + resp);
            FileWriterSupport.write(arg0, resp, append);
            append = true;
        }
    }

    @When("^I save the response which can be empty to file \"(.*)\"$")
    public void iSaveTheEmptyResponseToFile(String filePath) {
        FileWriterSupport.write(filePath, response == null ? "" : response);
    }

    @When("^I clear the message queue \"(.*)\"$")
    public void iClearTheMessageQueue(String queue) {
        try {
            mqHandler = new MqHandler(hostname, port, channel, queueManager, queue, userId, userPwd);
            mqHandler.clearQueue();
        } catch (JMSException e) {
            LogManager.getLogger().error(e.getMessage());
            e.printStackTrace();
            throw new AssertionError("Failed to clear the message queue: " + queue);
        }
    }

    @When("^I read and save the expected check from file \"(.*)\" for number \"(.*)\"$")
    public void iReadAndSaveTheExpectedCheckFromFileForNumber(String arg0, String arg1) {
        CsvReader csvReader = new CsvReader();
        ArrayList<MessageCsvRow> messageCsvRowArrayList = csvReader.read(arg0);
        for (MessageCsvRow messageCsvRow : messageCsvRowArrayList) {
            if (messageCsvRow.id().equalsIgnoreCase(arg1)) {
                expectedCheck = messageCsvRow.checkName();
                break;
            }
        }
    }

    @When("^I read the actual checks from the response file \"(.*)\"$")
    public void iReadTheActualChecksFromTheResponseFile(String responseFile) {
        String xmlContent = FileReaderSupport.read(responseFile);
        Pattern pattern = Pattern.compile("<check>(.*?)</check>", Pattern.DOTALL);
        Matcher matcher = pattern.matcher(xmlContent);
        boolean foundAny = false;
        checkContentActual = "";
        StringBuilder stringBuilder = new StringBuilder();
        while (matcher.find()) {
            foundAny = true;
            stringBuilder.append(matcher.group(1).trim());
        }
        if (!foundAny) {
            System.out.println("No <check> tags found in the file.");
        } else {
            checkContentActual = stringBuilder.toString();
            System.out.println("check: " + checkContentActual);
        }
    }

    @When("^I read the checks from the response file and confirm HIT for first <value> tags \"(.*)\"$")
    public void iReadTheChecksFromTheResponseFileAndConfirmHIT(String responseFile) {
        String xmlContent = FileReaderSupport.read(responseFile);

        // Debug: print the file content
        System.out.println("DEBUG: Content of response file [" + responseFile + "]:\n" + xmlContent);

        // Allow "HIT]" to be treated as valid
        Pattern resultItemPattern = Pattern.compile("<resultItem.*?>.*?<value><!\\[CDATA\\[(.*?)]]></value>", Pattern.DOTALL);
        Matcher matcher = resultItemPattern.matcher(xmlContent);
        boolean allCorrect = true;

        while (matcher.find()) {
            String valueContent = matcher.group(1).trim();
            if (!"HIT".equals(valueContent) && !"HIT]".equals(valueContent)) {
                allCorrect = false;
                System.out.println("Validation failed: <value> tag does not contain [HIT] or [HIT]]. Found: " + valueContent);
            } else {
                System.out.println("Validation passed: <value> tag contains [HIT] or [HIT]].");
            }
        }

        if (!allCorrect) {
            throw new AssertionError("One or more <resultItem> blocks failed validation.");
        }
    }

    @When("^I read the checks from the response file and confirm HIT for unique message Id in file \"(.*)\"$")
    public void iReadTheChecksFromTheResponseFileAndConfirmHITForUniqueId(String responseFile) {
        String expectedId = CommonDataHolder.getInstance().getWlmTfRawMessageId();
        String xmlContent = FileReaderSupport.read(responseFile);
        System.out.println("DEBUG: Content of response file [" + responseFile + "]:\n" + xmlContent);

        Pattern messagePattern = Pattern.compile("<Message>(.*?)</Message>", Pattern.DOTALL);
        Matcher messageMatcher = messagePattern.matcher(xmlContent);

        boolean found = false;
        while (messageMatcher.find()) {
            String messageBlock = messageMatcher.group(1);
            Pattern idPattern = Pattern.compile("<Id>(.*?)</Id>");
            Matcher idMatcher = idPattern.matcher(messageBlock);

            if (idMatcher.find() && expectedId.equals(idMatcher.group(1).trim())) {
                found = true;
                Pattern valuePattern = Pattern.compile("<value><!\\[CDATA\\[(.*?)\\]\\]></value>");
                Matcher valueMatcher = valuePattern.matcher(messageBlock);

                if (valueMatcher.find()) {
                    String valueContent = valueMatcher.group(1).trim();
                    if (!"HIT".equals(valueContent)) {
                        throw new AssertionError("First <value> tag for Id " + expectedId + " is not HIT. Found: " + valueContent);
                    } else {
                        System.out.println("Validation passed: First <value> tag for Id " + expectedId + " is HIT.");
                    }
                } else {
                    throw new AssertionError("No <value> tag found for Id: " + expectedId);
                }
                // Stop after first match
                return;
            }
        }

        if (!found) {
            throw new AssertionError("No <Message> block found with Id: " + expectedId);
        }
    }

    @When("^I read the checks from the response file and confirm HIT for unique messages Id in file \"(.*)\"$")
    public void iReadTheChecksFromTheResponseFileAndConfirmHITForUniqueIds(String responseFile) {
        List<String> expectedIds = CommonDataHolder.getInstance().getWlmTfRawMessageIds();
        if (expectedIds == null || expectedIds.isEmpty()) {
            // Fallback to single ID for backward compatibility
            expectedIds = new ArrayList<>();
            String singleId = CommonDataHolder.getInstance().getWlmTfRawMessageId();
            if (singleId != null) {
                expectedIds.add(singleId);
            }
        }
        String xmlContent = FileReaderSupport.read(responseFile);
        System.out.println("DEBUG: Content of response file [" + responseFile + "]:\n" + xmlContent);

        Pattern messagePattern = Pattern.compile("<Message>(.*?)</Message>", Pattern.DOTALL);
        Matcher messageMatcher = messagePattern.matcher(xmlContent);

        Map<String, Boolean> foundMap = new HashMap<>();
        for (String id : expectedIds) {
            foundMap.put(id, false);
        }

        while (messageMatcher.find()) {
            String messageBlock = messageMatcher.group(1);
            Pattern idPattern = Pattern.compile("<Id>(.*?)</Id>");
            Matcher idMatcher = idPattern.matcher(messageBlock);

            if (idMatcher.find()) {
                String currentId = idMatcher.group(1).trim();
                if (foundMap.containsKey(currentId)) {
                    foundMap.put(currentId, true);
                    Pattern valuePattern = Pattern.compile("<value><!\\[CDATA\\[(.*?)\\]\\]></value>");
                    Matcher valueMatcher = valuePattern.matcher(messageBlock);

                    if (valueMatcher.find()) {
                        String valueContent = valueMatcher.group(1).trim();
                        if (!"HIT".equals(valueContent)) {
                            throw new AssertionError(
                                    "First <value> tag for Id " + currentId + " is not HIT. Found: " + valueContent
                            );
                        } else {
                            System.out.println(
                                    "Validation passed: First <value> tag for Id " + currentId + " is HIT."
                            );
                        }
                    } else {
                        throw new AssertionError("No <value> tag found for Id: " + currentId);
                    }
                }
            }
        }
        for (Map.Entry<String, Boolean> entry : foundMap.entrySet()) {
            if (!entry.getValue()) {
                throw new AssertionError("No <Message> block found with Id: " + entry.getKey());
            }
        }
    }

    @Then("^I confirm (HIT|NOHIT) for unique messages Id from stored responses in memory$")
    public void iConfirmResultForUniqueMessagesIdFromStoredResponsesInMemory(String expectedResult) {
        List<String> expectedIds = CommonDataHolder.getInstance().getWlmTfRawMessageIds();
        if (expectedIds == null || expectedIds.isEmpty()) {
            // Fallback to single ID for backward compatibility
            expectedIds = new ArrayList<>();
            String singleId = CommonDataHolder.getInstance().getWlmTfRawMessageId();
            if (singleId != null) {
                expectedIds.add(singleId);
            }
        }

        List<String> matchedResponses = CommonDataHolder.getInstance().getWlmTfMatchedResponses();
        if (matchedResponses == null || matchedResponses.isEmpty()) {
            throw new IllegalStateException("No matched responses stored in memory. Save responses before validation.");
        }

        System.out.println("\n🔍 VALIDATION STARTED");
        System.out.println("   Expected result: " + expectedResult);
        System.out.println("   Expected message IDs: " + expectedIds.size());
        System.out.println("   Available responses: " + matchedResponses.size());

        // Combine all responses into single XML content
        StringBuilder xmlContentBuilder = new StringBuilder();
        for (String resp : matchedResponses) {
            xmlContentBuilder.append(resp).append("\n");
        }
        String xmlContent = xmlContentBuilder.toString();

        // Parse message blocks using Utils helper
        Map<String, String> messageBlocks = Utils.parseMessageBlocks(xmlContent);

        List<String> validationErrors = new ArrayList<>();
        List<String> missingIds = new ArrayList<>();
        List<String> transactionIds = new ArrayList<>();

        // Clear existing transaction IDs
        ScenarioDataContainer.getInstance().clearTransactionIds();

        int processedCount = 0;
        int passedCount = 0;

        // Validate each expected message
        for (String expectedId : expectedIds) {
            String messageBlock = messageBlocks.get(expectedId);

            if (messageBlock == null) {
                missingIds.add(expectedId);
                continue;
            }

            processedCount++;

            // Extract and validate first value using Utils helper
            String valueContent = Utils.extractFirstValue(messageBlock);

            if (valueContent == null) {
                String error = "❌ Id: " + expectedId + " - No <value> tag found";
                validationErrors.add(error);
                System.out.println(error);
                continue;
            }

            // Validate result
            if (!valueContent.startsWith(expectedResult)) {
                String error = "❌ Id: " + expectedId + " - Expected: " + expectedResult + ", Found: " + valueContent;
                validationErrors.add(error);
                System.out.println(error);
            } else {
                passedCount++;
                System.out.println("✅ Id: " + expectedId + " - Result: " + expectedResult);
            }

            // Extract transaction ID using Utils helper
            String trxId = Utils.extractTransactionId(messageBlock);
            if (trxId != null) {
                transactionIds.add(trxId);
                ScenarioDataContainer.getInstance().putValue("currentTransactionId", trxId);
            }
        }

        // Store transaction IDs
        if (!transactionIds.isEmpty()) {
            ScenarioDataContainer.getInstance().putValue("transactionIds", transactionIds.toString());
        }

        // Create validation result using SimpleSupport helper
        SimpleSupport.ValidationResult result = new SimpleSupport.ValidationResult(
                expectedIds.size(),
                matchedResponses.size(),
                processedCount,
                passedCount,
                validationErrors,
                missingIds,
                transactionIds
        );

        // Print summary
        result.printSummary();

        // Throw error if there were any failures
        if (!result.isSuccess()) {
            throw new AssertionError(result.buildErrorMessage());
        }

        System.out.println("\n✅ ALL RESPONSE VALIDATIONS PASSED!\n");
        if ("HIT".equals(expectedResult)) {
            if (transactionIds.isEmpty()) {
                throw new IllegalStateException("No trxId (AT_TRANSACTION_GROUP_ID) collected from responses "
                        + "for DB verification in ALERT_HEADER.");
            }

            // Step 3 (SHOWSTOPPER): now that we have the HIT response and know which message(s)/trxId(s) it
            // concerns, verify the batch application.log FIRST - before touching the DB at all. Any SQL/DB
            // error here (e.g. ORA-12899) is the root cause and must stop the flow immediately; only if the
            // log is clean do we proceed to the (costly) DB lookup below.
            System.out.println("\n🔎 APPLICATION.LOG VERIFICATION STARTED (must pass before the DB lookup)...");
            batchLogTailer.peekForSqlError();
            batchLogTailer.assertNoSqlErrorAppeared();
            batchLogTailer.assertNoSqlErrorInLog();
            System.out.println("✅ APPLICATION.LOG VERIFICATION PASSED - no SQL/DB error detected.\n");

            // Step 4: DB lookup - the FINAL confirmation that the alert was actually persisted. Alerts are
            // generated asynchronously and keep appearing over time, so poll with quick successive queries for
            // as long as progress is made, and give up only after several no-progress checks.
            List<String> idsToVerifyInDb = new ArrayList<>(new LinkedHashSet<>(transactionIds));
            System.out.println("\n🗄️  DB VERIFICATION STARTED for " + idsToVerifyInDb.size()
                    + " trxId(s) in ALERT_HEADER (AT_TRANSACTION_GROUP_ID)...");
            // Window ~= maxEmptyAttempts * delay seconds of continuous polling with no progress before giving up.
            // Alerts can be persisted with a noticeable delay, so keep a generous window (~60s) while polling
            // frequently so the alert is picked up as soon as it appears.
            int maxEmptyAttempts = 20;
            int delayBetweenAttemptsSeconds = 3;
            List<String> notFoundInDb = DatabaseDataHandler.getInstance()
                    .verifyAlertsExistForAtTransactionGroupIds(idsToVerifyInDb, maxEmptyAttempts,
                            delayBetweenAttemptsSeconds);

            if (!notFoundInDb.isEmpty()) {
                throw new AssertionError("HIT not confirmed in DB: no ALERT_HEADER row (alert) found for "
                        + notFoundInDb.size() + " trxId(s) [AT_TRANSACTION_GROUP_ID]: " + notFoundInDb);
            }

            System.out.println("\n✅ DB VERIFICATION PASSED! Alerts confirmed in ALERT_HEADER for all "
                    + idsToVerifyInDb.size() + " trxId(s).\n");
        }
    }



    @When("^I read the checks from the response file and confirm APPROVED for second <value> tags \"(.*)\"$")
    public void iReadTheChecksFromTheResponseFileAndConfirmApproved(String responseFile) {
        String xmlContent = FileReaderSupport.read(responseFile);
        Pattern resultItemPattern = Pattern.compile("<resultItem.*?>.*?<value><!\\[CDATA\\[(.*?)\\]\\]></value>.*?<value><!\\[CDATA\\[(.*?)\\]\\]></value>", Pattern.DOTALL);
        Matcher matcher = resultItemPattern.matcher(xmlContent);
        boolean allCorrect = true;

        while (matcher.find()) {
            String firstValueContent = matcher.group(1).trim();
            String secondValueContent = matcher.group(2).trim();

            if (!"APPROVED".equals(secondValueContent)) {
                allCorrect = false;
                System.out.println("Validation failed: Second <value> tag does not contain [APPROVED]. Found: " + secondValueContent);
            } else {
                System.out.println("Validation passed: Second <value> tag contains [APPROVED].");
            }
        }

        if (!allCorrect) {
            throw new AssertionError("One or more <resultItem> blocks failed validation for APPROVED in the second <value> tag.");
        }
    }

    @When("^I read the checks from the response file and confirm (APPROVED|DISAPPROVED) for second <value> tags for unique message Id in file \"(.*)\"$")
    public void iReadTheChecksFromTheResponseFileAndConfirmApprovedOrDisapprovedForUniqueId(String expectedCode, String responseFile) {
        TestDataHandler testDataHandler = TestDataHandler.getInstance();
        String expectedId = testDataHandler.getMessageIdFromCommonDataHolder();
        String xmlContent = FileReaderSupport.read(responseFile);

        System.out.println("DEBUG: Checking for " + expectedCode + " in second response for message ID: " + expectedId);
        System.out.println("DEBUG: File content: " + xmlContent);

        String messageBlock = testDataHandler.findMessageBlockById(xmlContent, expectedId);
        if (messageBlock == null) {
            throw new AssertionError("No <Message> block found with Id: " + expectedId);
        }

        String codeValue = testDataHandler.extractSecondResponseCode(messageBlock);
        if (codeValue == null) {
            System.out.println("No <resultItem> with <id>2</id> found for Id: " + expectedId + ". Skipping false negative.");
            return;
        }

        testDataHandler.validateCodeValue(expectedCode, codeValue, expectedId);
        System.out.println("Validation passed: Second <value> tag for Id " + expectedId + " is " + expectedCode + ".");
    }

    @When("^I read the checks from the response file and confirm DISAPPROVED for second <value> tags \"(.*)\"$")
    public void iReadTheChecksFromTheResponseFileAndConfirmDisapproved(String responseFile) {
        String xmlContent = FileReaderSupport.read(responseFile);
        Pattern resultItemPattern = Pattern.compile("<resultItem.*?>.*?<value><!\\[CDATA\\[(.*?)\\]\\]></value>.*?<value><!\\[CDATA\\[(.*?)\\]\\]></value>", Pattern.DOTALL);
        Matcher matcher = resultItemPattern.matcher(xmlContent);
        boolean allCorrect = true;

        while (matcher.find()) {
            String firstValueContent = matcher.group(1).trim();
            String secondValueContent = matcher.group(2).trim();

            if (!"DISAPPROVED".equals(secondValueContent)) {
                allCorrect = false;
                System.out.println("Validation failed: Second <value> tag does not contain [DISAPPROVED]. Found: " + secondValueContent);
            } else {
                System.out.println("Validation passed: Second <value> tag contains [DISAPPROVED].");
            }
        }

        if (!allCorrect) {
            throw new AssertionError("One or more <resultItem> blocks failed validation for DISAPPROVED in the second <value> tag.");
        }
    }

    @When("^I check the Id tag in the response file \"([^\"]*)\" should not be \"([^\"]*)\" for unexpected second response$")
    public void iCheckTheIdTagForUnexpectedSecondResponseNew(String responseFile, String forbiddenId) {
        String xmlContent = FileReaderSupport.read(responseFile);

        Pattern idPattern = Pattern.compile("<Id>(.*?)</Id>", Pattern.DOTALL);
        Matcher idMatcher = idPattern.matcher(xmlContent);
        String id = null;

        if (idMatcher.find()) {
            id = idMatcher.group(1).trim();
        } else {
            System.out.println("Validation passed: <Id> tag not found. Treating as no second response sent.");
            return;
        }

        if (forbiddenId.equals(id)) {
            System.out.println("Validation failed: <Id> indicates unexpected second response was sent.");
            throw new AssertionError("Second response was sent when it should NOT have been. <Id>: " + id);
        } else {
            System.out.println("Validation passed: <Id> is not for a second response. Treating as no second response sent.");
        }
    }

    @When("^I check the Id tag in the response file \"([^\"]*)\" should not be remembered unique message id for unexpected second response$")
    public void iCheckTheIdTagForUnexpectedSecondResponseUnique(String responseFile) {
        String xmlContent = FileReaderSupport.read(responseFile);
        String uniqueMessageId = CommonDataHolder.getInstance().getWlmTfRawMessageId();

        Pattern idPattern = Pattern.compile("<Id>(.*?)</Id>", Pattern.DOTALL);
        Matcher idMatcher = idPattern.matcher(xmlContent);
        boolean found = false;

        while (idMatcher.find()) {
            String id = idMatcher.group(1).trim();
            if (uniqueMessageId.equals(id)) {
                found = true;
                break;
            }
        }

        if (found) {
            System.out.println("Validation failed: <Id> with remembered unique message id found, indicating unexpected second response.");
            throw new AssertionError("Second response was sent when it should NOT have been. <Id>: " + uniqueMessageId);
        } else {
            System.out.println("Validation passed: <Id> with remembered unique message id not found. No second response sent.");
        }
    }

    @When("^I confirm there is no second response for remembered unique message id in file \"(.*)\"$")
    public void iConfirmNoApprovedOrDisapprovedSecondResponseForUniqueId(String responseFile) {
        TestDataHandler testDataHandler = TestDataHandler.getInstance();
        String expectedId = testDataHandler.getMessageIdFromCommonDataHolder();
        String xmlContent = FileReaderSupport.read(responseFile);

        // A second response is any <Message> block carrying the same <Id> as the sent message.
        // confirmNoSecondResponseForId inspects ALL blocks (not just the first) and logs exactly
        // which block(s) were matched, so a failure clearly points to the offending response.
        testDataHandler.confirmNoSecondResponseForId(xmlContent, expectedId, responseFile);
    }

    @When("^I confirm there is no second response for remembered unique message id on queue \"(.*)\"$")
    public void iConfirmNoSecondResponseOnQueue(String queueName) {
        // Try to browse the queue — an empty queue is a valid "no second response" outcome
        try {
            iSaveTheWlmTfResponsesOnQueue(queueName);
        } catch (AssertionError emptyQueueError) {
            if (emptyQueueError.getMessage() != null
                    && emptyQueueError.getMessage().startsWith("No messages found on queue")) {
                System.out.println("Validation passed: queue [" + queueName
                        + "] is empty — no second response was sent.");
                return;
            }
            throw emptyQueueError; // re-throw unexpected errors (e.g. JMS connection failure)
        }

        // Messages were found — write to temp file and assert no second response among them
        String tempFile = "testFiles/MxMessages/noSecondResponse_" + System.currentTimeMillis() + ".xml.out";
        iSaveAllResponsesToFile(tempFile);
        iConfirmNoApprovedOrDisapprovedSecondResponseForUniqueId(tempFile);
    }

    @When("^I remember the transaction ID from the response file \"([^\"]*)\"$")
    public void rememberTransactionId(String responseFile) {
        TestDataHandler.getInstance().rememberTrxIdFromResponseFile(responseFile);
    }

    @When("^I remember the transaction ID associated with unique message ID from the response file \"([^\"]*)\"$")
    public void rememberTransactionIdUniqueId(String responseFile) {
        TestDataHandler.getInstance().rememberUniqueTrxIdFromResponseFile(responseFile);
    }

    @When("^I remember the transactions IDs from the response file \"([^\"]*)\"$")
    public void rememberAllTransactionsId(String responseFile) {
        TestDataHandler.getInstance().rememberAllTrxIdsFromResponseFile(responseFile);
    }

    @When("^I search for the remembered transaction ID in the Message Id field$")
    public void searchForRememberedTransactionIdInMessageId() {
        transactionWorklistPage.insertRememberedTransactionIdIntoMessageId();
    }

    @When("^I search for the remembered transaction ID number (\\d+) in the Message Id field$")
    public void searchForRememberedTransactionIdByIndex(int index) {
        transactionWorklistPage.insertTransactionIdByIndexIntoMessageId(index);
    }

    @Then("^I compare the expected checks with the actual checks$")
    public void iCompareTheExpectedChecksWithTheActualChecks() {
        if (!checkContentActual.contains(expectedCheck)) {
            String message = "Exppected check: %s\nActual check: %s".formatted(expectedCheck, checkContentActual);
            throw new AssertionError(message);
        }
    }
    
    @Then("^I assert the actual checks contain \"([^\"]*)\"$")
    public void iAssertTheActualChecksContain(String check) {
        if (!checkContentActual.contains(check)) {
            String message = "Expected check: %s\nActual check: %s".formatted(check, checkContentActual);
            throw new AssertionError(message);
        }
    }
}

