package com.netreveal.glue;

import com.netreveal.support.*;
import com.util.*;
import io.cucumber.java.en.*;

import javax.jms.*;
import java.util.*;

import static org.assertj.core.api.Assertions.*;

public class MqStepDefs {
    private final int port = Integer.parseInt(Config.getMqPort());
    private final String hostname = Config.getFullHostname("MQ");
    private final String channel = Config.getMqChannel();
    private final String queueManager = Config.getQManager();
    private final String inputQueueName = Config.getCustomerInputQueueName();
    private final String outSloOneQueue = Config.getCusSloOneQueueName();
    private final String userId = Config.getMqUserId();
    private final String userPwd = Config.getMqUserPassword();
    private final TestDataHandler testDataHandler = new TestDataHandler();
    private MqHandler mqHandler;
    private String response;

    @When("^I send onboarding message \"(.*)\"$")
    public void iSendOnboardingMessage(String messageName) throws JMSException {
        String message = testDataHandler.readLocalFile("testFiles/isp/RT/" + messageName + ".txt");
        mqHandler = new MqHandler(hostname, port, channel, queueManager, inputQueueName, userId, userPwd);
        mqHandler.send(message);
    }

    @Then("^I save the response for \"(.*)\"$")
    public void iSaveTheResponseFor(String customerId) throws JMSException {
        Enumeration<?> enumeration = mqHandler.getMessages(outSloOneQueue);
        response = mqHandler.getMsgContaining(enumeration, customerId);
    }

    @Then("^I assert that the response contains \"(.*)\"$")
    public void iAssertThatTheResponseContains(String contains) {
        assertThat(response).containsIgnoringCase("<CustomerSourceUniqueId>").containsIgnoringCase(contains).doesNotContainIgnoringCase("response timeout");
    }
}
