package com.netreveal.glue;

import com.netreveal.support.*;
import com.util.*;
import io.cucumber.java.en.*;

import javax.jms.*;
import java.util.*;
import static org.assertj.core.api.Assertions.assertThat;


public class MqStepDefs {
    private final CommonDataHolder commonDataHolder = CommonDataHolder.getInstance();
    private WlmXmlHandler wlmXmlHandler;
    private String messageId;
    private MqHandler mqHandler;
    private final String hostname = Config.getFullHostname("MQ");
    private final int port = Integer.parseInt(Config.getMqPort());
    private final String channel = Config.getMqChannel();
    private final String queueManager = Config.getQManager();
    private final String userId = Config.getMqUserId();
    private final String userPwd = Config.getMqUserPassword();
    private final String wlmInputQueueNameIMICib = Config.getWlmImiCibInputQueueName();
    private String response;
    private final Waits waits = new Waits();


    @When("^I prepare a WLM screening message for orgunit \"([^\"]*)\" and save customer id$")
    public void iPrepareAWLMScreeningMessageForOrgunitAndSaveCustomerId(String orgunit) {
        commonDataHolder.setOrgUnit(orgunit);
        wlmXmlHandler = new WlmXmlHandler();
        wlmXmlHandler.generateSampleMessage(orgunit);
        String customerId = wlmXmlHandler.getCustomerId();
        this.commonDataHolder.setCustomerId(customerId);
        messageId = wlmXmlHandler.getMessageId();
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

    @Then("^I save the WLM response on queue \"([^\"]*)\" for saved customer$")
    public void iSaveTheWLMResponseForSavedCustomer(String queue) {

        try {
            Thread.sleep(2500);
        } catch (InterruptedException e) {
            throw new RuntimeException(e);
        }

        String outputQueue;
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

    @Then("^I assert that the WLM response contains \"(.*)\"$")
    public void iAssertThatTheWLMResponseContains(String contains) {
        assertThat(response).containsIgnoringCase(contains).doesNotContainIgnoringCase("response timeout");
    }
}
