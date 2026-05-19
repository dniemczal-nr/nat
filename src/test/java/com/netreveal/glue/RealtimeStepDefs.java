package com.netreveal.glue;

import com.netreveal.support.*;
import com.netreveal.support.generators.CsvReader;
import com.netreveal.support.generators.MessageCsvRow;
import com.netreveal.support.helperRecords.MxMessage;
import com.util.Config;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.xml.sax.SAXException;

import javax.jms.JMSException;
import javax.xml.parsers.ParserConfigurationException;
import java.io.BufferedReader;
import java.io.BufferedWriter;
import java.io.FileReader;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Paths;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.Objects;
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
    private String expectedCheck;
    private ArrayList<String> alertIdentifiers;
    private ArrayList<String> checkList;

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
    }

    @When("^I set test.case property to \"(.*)\"$")
    public void iSetTestCasePropertyTo(String arg0) {
        Config.setProperty("test.case", arg0);
    }

    @When("^I send the prepared WLM TF message for IMI CIB on queue \"(.*)\"$")
    public void iSendThePreparedWlmTFMessageForImicibOnQueue(String arg0) {
        String prefix = System.getProperty("test.case", "id");
        mqHandler = new MqHandler(hostname, port, channel, queueManager, arg0, userId, userPwd);
        message = message.replace("idplaceholder", prefix + System.currentTimeMillis());
        try {
            mqHandler.send(message);
        } catch (JMSException e) {
            throw new RuntimeException(e);
        }
    }

    @When("^I save the WLM TF response on queue \"(.*)\"$")
    public void iSaveTheWlmTfResponseOnQueue(String arg0) throws JMSException {
        outputQueue = arg0;
        mqHandler = new MqHandler(hostname, port, channel, queueManager, outputQueue, userId, userPwd);
        response = mqHandler.getLastMessageAndClearPrevious(outputQueue);
    }

    @When("^I save the response to file \"(.*)\"$")
    public void iSaveTheResponseToFile(String arg0) {
        FileWriterSupport.write(arg0, response);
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

    @When("^I read the alert identifier for the response in file \"(.*)\"$")
    public void iReadTheAlertIdentifierForTheResponseInFile(String arg0) throws InterruptedException {
        String xmlContent = FileReaderSupport.read(arg0);
        Pattern pattern = Pattern.compile(
                "<key><!\\[CDATA\\[trxId\\]\\]></key>\\s*<value><!\\[CDATA\\[(.*?)\\]\\]></value>",
                Pattern.DOTALL
        );
        Matcher matcher = pattern.matcher(xmlContent);
        if (matcher.find()) {
            System.out.println("Matched trxId: " + matcher.group(1).trim());
            String transactionId = matcher.group(1).trim();
            alertIdentifiers =
                    DatabaseDataHandler.initDatabaseDataHandler().getAlertIdentifierForResponseTxnId(transactionId);
            System.out.println("Alert identifiers: " + String.join(", ", alertIdentifiers));
            CommonDataHolder.getInstance().setFirstAlertId(alertIdentifiers.get(0));
        }
    }

    @When("^I read the actual checks for the alert identifier from database")
    public void iReadTheActualChecksForTheAlertIdentifierFromDatabase() {
        checkList = new ArrayList<>();
        for (String alertId : alertIdentifiers) {
            ArrayList<String> checksForAlert = DatabaseDataHandler.initDatabaseDataHandler()
                    .getCheckListForAlertIdentifier(alertId);
            checkList.addAll(checksForAlert);
        }
    }

    @Then("^I compare the expected checks with the actual checks$")
    public void iCompareTheExpectedChecksWithTheActualChecks() {
        if (!checkList.contains(expectedCheck)) {
            String message = "Expected check: %s\nActual checks: %s\nAlert identifiers: %s".formatted(expectedCheck,
                    checkList, String.join(", ", alertIdentifiers));
            throw new AssertionError(message);
        }
    }

    @Then("^I assert the actual checks contain \"([^\"]*)\"$")
    public void iAssertTheActualChecksContain(String check) {
        if (!checkList.contains(check)) {
            String message = "Expected check: %s\nActual checks: %s\nAlert identifiers: %s".formatted(check,
                    checkList, String.join(", ", alertIdentifiers));
            throw new AssertionError(message);
        }
    }

    @When("^I send the mxMessages with numbers in batches file \"(.*)\"$")
    public void iSendTheMxMessagesWithNumbersInBatchesFile(String numbersFile) {
        final int BATCH_SIZE = 50;
        final String MESSAGE_FILE_PATH = "testFiles/mxMessagesCheck/";
        final String MESSAGE_FILE_EXTENSION = ".xml";
        final String CSV_FILE_PATH = "msgGenerationTemplate.csv";
        Logger logger = LogManager.getLogger();

        // This will contain all the mxMessages. What's done in batches is taking transaction ids from the output queue
        List<MxMessage> mxMessages = new ArrayList<>();
        int counter = 0;
        int totalCounter = 0;
        try (BufferedReader reader = new BufferedReader(new FileReader(numbersFile))) {
            String line;
            MxMessage mxMessage;
            String messageToSend;
            String uniqueId;
            mqHandler = new MqHandler(hostname, port, channel, queueManager, Config.getWlmImiCibInputIsoQueueName(),
                    userId, userPwd);
            mqHandler.setUpConnectionResources();
            CsvReader csvReader = new CsvReader();
            ArrayList<MessageCsvRow> messageCsvRowArrayList = csvReader.read(CSV_FILE_PATH);
            while ((line = reader.readLine()) != null) {
                mxMessage = new MxMessage();
                for (MessageCsvRow messageCsvRow : messageCsvRowArrayList) {
                    if (messageCsvRow.id().strip().equalsIgnoreCase(line.strip())) {
                        logger.info("Setting expected match for message id {}: {}", line.strip(),
                                messageCsvRow.checkName());
                        mxMessage.setExpectedMatch(messageCsvRow.checkName());
                        break;
                    }
                }
                mxMessage.setFilePath(MESSAGE_FILE_PATH + line.strip() + MESSAGE_FILE_EXTENSION);
                messageToSend = FileReaderSupport.read(mxMessage.getFilePath());
                messageToSend = messageEnvelope.replace("QWERTY", messageToSend);
                uniqueId = "id" + System.currentTimeMillis();
                messageToSend = messageToSend.replace("idplaceholder", uniqueId);
                mxMessage.setUniqueId(uniqueId);
                mxMessages.add(mxMessage);
                try {
                    mqHandler.sendWithoutResourceReallocation(messageToSend);
                } catch (JMSException e) {
                    throw new RuntimeException(e);
                }

                if (counter == BATCH_SIZE - 1) {
                    logger.info("Sent batch of {} messages, total sent: {}", BATCH_SIZE, totalCounter + 1);
                    MqHandler batchMqHandler = new MqHandler(hostname, port, channel, queueManager,
                            Config.getWlmImiCibOutputOneIsoQueueName(), userId, userPwd);
                    Map<String, String> idsAndTrxIds = batchMqHandler.getMessagesIdsAndTrxIds();
                    // Iterate through batch information and set transaction ids to mxMessages
                    for (Map.Entry<String, String> entry : idsAndTrxIds.entrySet()) {
                        logger.info("Processing response uniqueId: {}, trxId: {}", entry.getKey(), entry.getValue());

                        String respUniqueId = entry.getKey();
                        String respTrxId = entry.getValue();
                        // Find the mxMessage with the same unique id
                        for (MxMessage msg : mxMessages) {
                            if (msg.getUniqueId().equals(respUniqueId)) {
                                msg.setTransactionId(respTrxId);
                                break;
                            }
                        }
                    }
                }
                totalCounter += 1;
                counter = (counter + 1) % BATCH_SIZE;
            }
            if (counter != 0) {
                logger.info("Sent batch of {} messages, total sent: {}", counter, totalCounter + 1);
                MqHandler batchMqHandler = new MqHandler(hostname, port, channel, queueManager,
                        Config.getWlmImiCibOutputOneIsoQueueName(), userId, userPwd);
                Map<String, String> idsAndTrxIds = batchMqHandler.getMessagesIdsAndTrxIds();
                // Iterate through batch information and set transaction ids to mxMessages
                for (Map.Entry<String, String> entry : idsAndTrxIds.entrySet()) {
                    logger.info("Processing response uniqueId: {}, trxId: {}", entry.getKey(), entry.getValue());

                    String respUniqueId = entry.getKey();
                    String respTrxId = entry.getValue();
                    // Find the mxMessage with the same unique id
                    for (MxMessage msg : mxMessages) {
                        if (msg.getUniqueId().equals(respUniqueId)) {
                            msg.setTransactionId(respTrxId);
                            break;
                        }
                    }
                }
            }
            mqHandler.closeConnectionResources();
            String brokers = "kafka.hub.ispwlm.fs.caws.local:9092";
            String env = System.getProperty("application.environment");
            String topic = "SDH_" + env + "_TNNF0_WLMAGS_0";
            String consumerGroup = "WLM-ALERT-GENERATION_" + env + "_TNNF0";

            KafkaLagChecker checker = new KafkaLagChecker(brokers, topic, consumerGroup);

            // Get initial lag
            long initialLag = checker.getCombinedLag();
            logger.info("Initial combined consumer lag: " + initialLag);

            // Poll until lag is zero to continue async process
            while (true) {
                long lag = checker.getCombinedLag();
                System.out.println("Current lag: " + lag);
                if (lag == 0) {
                    System.out.println("All messages consumed, proceeding...");
                    break;
                }
                Thread.sleep(2000); // Sleep before checking again
            }

            // DUMP TO CSV FILE
            boolean matchFound;
            boolean anyFails = false;
            try (BufferedWriter writer = Files.newBufferedWriter(Paths.get("mxMessagesWithTrxIds.csv"))) {
                // Helper function for CSV escaping, defined as a lambda
                java.util.function.Function<String, String> csvEscape = s -> {
                    if (s == null) return "";
                    if (s.contains(",") || s.contains("\"") || s.contains("\n")) {
                        s = s.replace("\"", "\"\"");
                        return "\"" + s + "\"";
                    }
                    return s;
                };

                writer.write("FilePath,UniqueId,TransactionId,ExpectedMatch,MatchFound");
                writer.newLine();
                DatabaseDataHandler dbHandler = DatabaseDataHandler.initDatabaseDataHandler();
                dbHandler.connectionResourcesAllocation();
                for (MxMessage msg : mxMessages) {
                    matchFound = dbHandler.isMatchFoundNoRsrcReallocationId(msg.getUniqueId(), msg.getExpectedMatch());
                    if (!matchFound) {
                        String errorMessage = ("No match found for message file: %s, uniqueId: %s, transactionId: %s, " +
                                               "expectedMatch: %s")
                                .formatted(msg.getFilePath(), msg.getUniqueId(), msg.getTransactionId(),
                                        msg.getExpectedMatch());
                        logger.error(errorMessage);
                        anyFails = true;
                    } else {
                        logger.info("Match found for message file: {}, uniqueId: {}, transactionId: {}, " +
                                    "expectedMatch: {}",
                                msg.getFilePath(), msg.getUniqueId(), msg.getTransactionId(), msg.getExpectedMatch());
                    }
                    line = String.join(",",
                            csvEscape.apply(msg.getFilePath()),
                            csvEscape.apply(msg.getUniqueId()),
                            csvEscape.apply(msg.getTransactionId()),
                            csvEscape.apply(msg.getExpectedMatch()),
                            csvEscape.apply(String.valueOf(matchFound))
                    );
                    writer.write(line);
                    writer.newLine();
                }
                dbHandler.closeConnectionResources();
                if (anyFails) {
                    throw new AssertionError("Some messages did not find expected matches. Check logs for details.");
                }
            } catch (IOException e) {
                throw new RuntimeException(e);
            }
        } catch (Exception e) {
            throw new RuntimeException(e);
        }
    }

    @When("^I send the mxMessages for HO with numbers in batches file \"(.*)\"$")
    public void iSendTheMxMessagesForHOWithNumbersInBatchesFile(String numbersFile) {
        final int BATCH_SIZE = 50;
        final String MESSAGE_FILE_PATH = "testFiles/HO_mxMessagesCheck/";
        final String MESSAGE_FILE_EXTENSION = ".xml";
        final String CSV_FILE_PATH = "msgGenerationTemplate_HO.csv";
        Logger logger = LogManager.getLogger();

        List<MxMessage> mxMessages = new ArrayList<>();
        int counter = 0;
        int totalCounter = 0;
        try (BufferedReader reader = new BufferedReader(new FileReader(numbersFile))) {
            String line;
            MxMessage mxMessage;
            String messageToSend;
            String uniqueId;
            mqHandler = new MqHandler(hostname, port, channel, queueManager, Config.getWlmHoInputIsoQueueName(),
                    userId, userPwd);
            mqHandler.setUpConnectionResources();
            CsvReader csvReader = new CsvReader();
            ArrayList<MessageCsvRow> messageCsvRowArrayList = csvReader.read(CSV_FILE_PATH);
            while ((line = reader.readLine()) != null) {
                mxMessage = new MxMessage();
                for (MessageCsvRow messageCsvRow : messageCsvRowArrayList) {
                    if (messageCsvRow.id().strip().equalsIgnoreCase(line.strip())) {
                        logger.info("Setting expected match for message id {}: {}", line.strip(),
                                messageCsvRow.checkName());
                        mxMessage.setExpectedMatch(messageCsvRow.checkName());
                        break;
                    }
                }
                mxMessage.setFilePath(MESSAGE_FILE_PATH + line.strip() + MESSAGE_FILE_EXTENSION);
                messageToSend = FileReaderSupport.read(mxMessage.getFilePath());
                messageToSend = messageEnvelope.replace("QWERTY", messageToSend);
                uniqueId = "id" + System.currentTimeMillis();
                messageToSend = messageToSend.replace("idplaceholder", uniqueId);
                mxMessage.setUniqueId(uniqueId);
                mxMessages.add(mxMessage);
                try {
                    mqHandler.sendWithoutResourceReallocation(messageToSend);
                } catch (JMSException e) {
                    throw new RuntimeException(e);
                }

                if (counter == BATCH_SIZE - 1) {
                    logger.info("Sent batch of {} messages, total sent: {}", BATCH_SIZE, totalCounter + 1);
                    MqHandler batchMqHandler = new MqHandler(hostname, port, channel, queueManager,
                            Config.getWlmHoOutputOneIsoQueueName(), userId, userPwd);
                    Map<String, String> idsAndTrxIds = batchMqHandler.getMessagesIdsAndTrxIds();
                    // Iterate through batch information and set transaction ids to mxMessages
                    for (Map.Entry<String, String> entry : idsAndTrxIds.entrySet()) {
                        logger.info("Processing response uniqueId: {}, trxId: {}", entry.getKey(), entry.getValue());

                        String respUniqueId = entry.getKey();
                        String respTrxId = entry.getValue();
                        // Find the mxMessage with the same unique id
                        for (MxMessage msg : mxMessages) {
                            if (msg.getUniqueId().equals(respUniqueId)) {
                                msg.setTransactionId(respTrxId);
                                break;
                            }
                        }
                    }
                }
                totalCounter += 1;
                counter = (counter + 1) % BATCH_SIZE;
            }
            if (counter != 0) {
                logger.info("Sent batch of {} messages, total sent: {}", counter, totalCounter + 1);
                MqHandler batchMqHandler = new MqHandler(hostname, port, channel, queueManager,
                        Config.getWlmHoOutputOneQueueName(), userId, userPwd);
                Map<String, String> idsAndTrxIds = batchMqHandler.getMessagesIdsAndTrxIds();
                // Iterate through batch information and set transaction ids to mxMessages
                for (Map.Entry<String, String> entry : idsAndTrxIds.entrySet()) {
                    logger.info("Processing response uniqueId: {}, trxId: {}", entry.getKey(), entry.getValue());

                    String respUniqueId = entry.getKey();
                    String respTrxId = entry.getValue();
                    // Find the mxMessage with the same unique id
                    for (MxMessage msg : mxMessages) {
                        if (msg.getUniqueId().equals(respUniqueId)) {
                            msg.setTransactionId(respTrxId);
                            break;
                        }
                    }
                }
            }
            mqHandler.closeConnectionResources();
            String brokers = "kafka.hub.ispwlm.fs.caws.local:9092";
            String env = System.getProperty("application.environment");
            String topic = "SDH_" + env + "_TNNI0_WLMAGS_0";
            String consumerGroup = "WLM-ALERT-GENERATION_" + env + "_TNNI0";

            KafkaLagChecker checker = new KafkaLagChecker(brokers, topic, consumerGroup);

            // Get initial lag
            long initialLag = checker.getCombinedLag();
            logger.info("Initial combined consumer lag: " + initialLag);

            // Poll until lag is zero to continue async process
            while (true) {
                long lag = checker.getCombinedLag();
                System.out.println("Current lag: " + lag);
                if (lag == 0) {
                    logger.info("All messages consumed. Proceeding...");
                    break;
                }
                Thread.sleep(2000); // Sleep before checking again
            }

            // DUMP TO CSV FILE
            boolean matchFound;
            boolean anyFails = false;
            try (BufferedWriter writer = Files.newBufferedWriter(Paths.get(numbersFile + "_results.csv"))) {
                // Helper function for CSV escaping, defined as a lambda
                java.util.function.Function<String, String> csvEscape = s -> {
                    if (s == null) return "";
                    if (s.contains(",") || s.contains("\"") || s.contains("\n")) {
                        s = s.replace("\"", "\"\"");
                        return "\"" + s + "\"";
                    }
                    return s;
                };

                writer.write("FilePath,UniqueId,TransactionId,ExpectedMatch,MatchFound");
                writer.newLine();
                DatabaseDataHandler dbHandler = DatabaseDataHandler.initDatabaseDataHandler();
                dbHandler.connectionResourcesAllocation();
                for (MxMessage msg : mxMessages) {
                    matchFound = dbHandler.isMatchFoundNoRsrcReallocationId(msg.getUniqueId(), msg.getExpectedMatch());
                    if (!matchFound) {
                        String errorMessage = ("No match found for message file: %s, uniqueId: %s, transactionId: %s, " +
                                               "expectedMatch: %s")
                                .formatted(msg.getFilePath(), msg.getUniqueId(), msg.getTransactionId(),
                                        msg.getExpectedMatch());
                        logger.error(errorMessage);
                        anyFails = true;
                    } else {
                        logger.info("Match found for message file: {}, uniqueId: {}, transactionId: {}, " +
                                    "expectedMatch: {}",
                                msg.getFilePath(), msg.getUniqueId(), msg.getTransactionId(), msg.getExpectedMatch());
                    }
                    line = String.join(",",
                            csvEscape.apply(msg.getFilePath()),
                            csvEscape.apply(msg.getUniqueId()),
                            csvEscape.apply(msg.getTransactionId()),
                            csvEscape.apply(msg.getExpectedMatch()),
                            csvEscape.apply(String.valueOf(matchFound))
                    );
                    writer.write(line);
                    writer.newLine();
                }
                dbHandler.closeConnectionResources();
                if (anyFails) {
                    throw new AssertionError("Some messages did not find expected matches. Check logs for details.");
                }
            } catch (IOException e) {
                throw new RuntimeException(e);
            }
        } catch (Exception e) {
            throw new RuntimeException(e);
        }
    }
}
