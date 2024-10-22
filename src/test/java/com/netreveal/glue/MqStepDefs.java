package com.netreveal.glue;

import com.netreveal.support.FileWriterSupport;
import com.netreveal.support.MqHandler;
import com.netreveal.support.TestDataHandler;
import com.util.Config;
import io.cucumber.java.en.And;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;

import javax.jms.JMSException;

import static org.assertj.core.api.Assertions.assertThat;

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

    @Then("^I save the response for containing \"(.*)\" on queue \"(.*)\"$")
    public void iSaveTheResponseForContainingOnQueue(String containing, String queue) throws JMSException {
        // TODO select queue based on queue name/orgunit
        response = mqHandler.getMsgContaining(mqHandler.getMessages(queue), containing);
    }
    
    @Then("^I save the response for \"([^\"]+)\"$")
    public void iSaveTheResponseFor(String containing) throws JMSException {
        response = mqHandler.getMsgContaining(mqHandler.getMessages(outSloOneQueue), containing);
    }

    @Then("^I assert that the response contains \"(.*)\"$")
    public void iAssertThatTheResponseContains(String contains) {
        assertThat(response).containsIgnoringCase("<CustomerSourceUniqueId>").containsIgnoringCase(contains).doesNotContainIgnoringCase("response timeout");
    }

    @And("^I save the alert id from the response into a file \"(.*)\"$")
    public void iSaveTheAlertIdFromTheResponseIntoAFile(String arg0) {
        String alertId = mqHandler.getAlertId(response);
        FileWriterSupport.write( arg0 + ".txt", alertId);
    }
}
