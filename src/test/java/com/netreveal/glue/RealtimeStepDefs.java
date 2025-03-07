package com.netreveal.glue;

import com.netreveal.support.*;
import com.util.Config;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;
import org.xml.sax.SAXException;

import javax.jms.JMSException;
import javax.xml.parsers.ParserConfigurationException;
import java.io.IOException;
import java.util.Objects;

import static org.assertj.core.api.Assertions.assertThat;


public class RealtimeStepDefs {
    private final int port = Integer.parseInt(Config.getMqPort());
    private final String hostname = Config.getFullHostname("MQ");
    private final String channel = Config.getMqChannel();
    private final String queueManager = Config.getQManager();
    private final String userId = Config.getMqUserId();
    private final String userPwd = Config.getMqUserPassword();
    private final CommonDataHolder commonDataHolder = CommonDataHolder.getInstance();
    private String outputQueue;
    private String customerId;
    private ObXmlHandler obXmlHandler;
    private MqHandler mqHandler;
    private String response;
    private WlmXmlHandler wlmXmlHandler;
    private final String wlmInputQueueNameIMICib = Config.getWlmImiCibInputQueueName();
    private final String wlmInputQueueNameHO = Config.getWlmImiCibInputQueueName();
    private String messageId;
    private final Waits waits = new Waits();

    @When("^I prepare a message an onboarding message for orgUnit \"([^\"]*)\" and save customer id$")
    public void iPrepareAMessageAnOnboardingMessageForOrgUnitAndSaveCustomerId(String orgUnit) {
        commonDataHolder.setOrgUnit(orgUnit);
        obXmlHandler = new ObXmlHandler();
        obXmlHandler.generateSampleMessage(orgUnit);
        this.customerId = obXmlHandler.getCustomerId();
        this.commonDataHolder.setCustomerId(this.customerId);
    }

    @When("^I prepare a WLM screening message for orgunit \"([^\"]*)\" and save customer id$")
    public void iPrepareAWLMScreeningMessageForOrgunitAndSaveCustomerId(String orgunit) {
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
        response = mqHandler.getMsgContaining(mqHandler.getMessages(outputQueue), customerId);
        for (int i = 2; i > 0 && Objects.equals(response, ""); i--) {
            System.out.println("Response not fetched, waiting 2.5s to retry. Number of retry: " + i);
            Thread.sleep(2500);
            response = mqHandler.getMsgContaining(mqHandler.getMessages(outputQueue), customerId);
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
            case "IMI CIB":
                outputQueue = commonDataHolder.getFirstLevelResponseWlmOutputQueueImiCib();
                break;
            case "HO":
                outputQueue = commonDataHolder.getFirstLevelResponseWlmOutputQueueHo();
                break;
            default:
                throw new RuntimeException("Queue not configured in BEAST");
        }
        mqHandler = new MqHandler(hostname, port, channel, queueManager, outputQueue, userId, userPwd);

        try {
            response = mqHandler.getMsgContaining(mqHandler.getMessages(outputQueue), messageId);
        } catch (JMSException e) {
            throw new RuntimeException(e);
        }

        for (int i = 2; i > 0 && Objects.equals(response, ""); i--) {
            System.out.println("Response not fetched, waiting 2.5s to retry. Number of retry: " + i);
            waits.waitForMilliseconds(2500);
            try {
                response = mqHandler.getMsgContaining(mqHandler.getMessages(outputQueue), messageId);
            } catch (JMSException e) {
                throw new RuntimeException(e);
            }
        }
    }

    @Then("I save the latest response for saved customer")
    public void iSaveTheLatestResponseForSavedCustomer() throws JMSException {
        outputQueue = commonDataHolder.getFirstLevelResponseOutputQueueOne();
        response = mqHandler.getMsgContaining(mqHandler.getMessages(outputQueue), customerId);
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
        mqHandler = new MqHandler(hostname, port, channel, queueManager, Config.getWlmImiCibInputQueueName(), userId, userPwd);
        String message = FileReaderSupport.read(inputFile);
        try {
            mqHandler.send(message);
        } catch (JMSException e) {
            throw new RuntimeException(e);
        }
    }
}
