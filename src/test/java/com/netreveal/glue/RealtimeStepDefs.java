package com.netreveal.glue;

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
import java.io.IOException;
import java.util.ArrayList;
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
    private String checkContentActual;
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

    @When("^I send the prepared WLM TF message for IMI CIB on queue \"(.*)\"$")
    public void iSendThePreparedWlmTFMessageForImicibOnQueue(String arg0) {
        mqHandler = new MqHandler(hostname, port, channel, queueManager, arg0, userId, userPwd);
        message = message.replace("idplaceholder", "id" + System.currentTimeMillis());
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
            String transactionId = matcher.group(1).trim();
            alertIdentifiers =
                    DatabaseDataHandler.initDatabaseDataHandler().getAlertIdentifierForResponseTxnId(transactionId);
            System.out.println("Alert identifiers: " + String.join(", ", alertIdentifiers));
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
    
    @When("^I read the actual checks from the response file \"(.*)\"$")
    public void iReadTheActualChecksFromTheResponseFile(String responseFile) throws InterruptedException {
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
}
