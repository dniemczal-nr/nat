package com.netreveal.glue;

import com.netreveal.support.MqHandler;
import com.netreveal.support.TestDataHandler;
import com.util.Config;
import io.cucumber.java.en.And;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;
import static org.assertj.core.api.Assertions.*;


import javax.jms.JMSException;
import java.util.Enumeration;

public class MqStepDefs {
    private MqHandler mqHandler;
    private String response;
    private final int port = Integer.parseInt(Config.getMqPort());
    private final String hostname = Config.getFullHostname("MQ");
    private final String channel = Config.getMqChannel();
    private final String queueManager = Config.getQManager();
    private final String inputQueueName = Config.getCustomerInputQueueName();
    private final String outSloOneQueue = Config.getCusSloOneQueueName();
    private final String userId = Config.getMqUserId();
    private final String userPwd = Config.getMqUserPassword();
    private final TestDataHandler testDataHandler = new TestDataHandler();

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

    @And("^I assert that the response contains \"(.*)\"$")
    public void iAssertThatTheResponseContains(String contains) {
        assertThat(response)
                .containsIgnoringCase("<CustomerSourceUniqueId>")
                .containsIgnoringCase(contains)
                .doesNotContainIgnoringCase("response timeout");
    }
}
