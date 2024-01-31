package com.netreveal.glue;

import com.netreveal.support.CommonDataHolder;
import com.netreveal.support.MqHandler;
import com.netreveal.support.ObXmlHandler;
import com.util.Config;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;
import org.xml.sax.SAXException;

import javax.jms.JMSException;
import javax.xml.parsers.ParserConfigurationException;
import java.io.IOException;
import java.util.Enumeration;
import java.util.Objects;

import static org.assertj.core.api.Assertions.assertThat;


public class RealtimeStepDefs {
    private final int port = Integer.parseInt(Config.getMqPort());
    private final String hostname = Config.getFullHostname("MQ");
    private final String channel = Config.getMqChannel();
    private final String queueManager = Config.getQManager();
    private final String inputQueueName = Config.getCustomerInputQueueName();
    private final String userId = Config.getMqUserId();
    private final String userPwd = Config.getMqUserPassword();
    private String outputQueue;
    private String customerId;
    private ObXmlHandler obXmlHandler;
    private MqHandler mqHandler;
    private String response;
    private CommonDataHolder commonDataHolder = CommonDataHolder.getInstance();


    @When("^I prepare a message an onboarding message for orgUnit \"([^\"]*)\" and save customer id$")
    public void iPrepareAMessageAnOnboardingMessageForOrgUnitAndSaveCustomerId(String orgUnit) {
        commonDataHolder.setOrgUnit(orgUnit);
        obXmlHandler = new ObXmlHandler();
        obXmlHandler.generateSampleMessage(orgUnit);
        this.customerId = obXmlHandler.getCustomerId();
        this.commonDataHolder.setCustomerId(this.customerId);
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

    @When("I send the prepared onboarding message")
    public void iSendThePreparedOnboardingMessage() throws JMSException {
        String message = obXmlHandler.xmlToString();
        mqHandler = new MqHandler(hostname, port, channel, queueManager, inputQueueName, userId, userPwd);
        mqHandler.send(message);
    }

    @Then("I save the response for saved customer")
    public void iSaveTheResponseForSavedCustomer() throws JMSException, InterruptedException {
        Thread.sleep(2500);
        outputQueue = commonDataHolder.getFirstLevelResponseOutputQueueOne();
        Enumeration<?> enumeration = mqHandler.getMessages(outputQueue);
        response = mqHandler.getMsgContaining(enumeration, customerId);
        for (int i = 2; i > 0 && Objects.equals(response, ""); i--) {
            System.out.println("Response not fetched, waiting 2.5s to retry. Number of retry: " + i);
            Thread.sleep(2500);
            enumeration = mqHandler.getMessages(outputQueue);
            response = mqHandler.getMsgContaining(enumeration, customerId);
        }
    }

    @Then("I save the latest response for saved customer")
    public void iSaveTheLatestResponseForSavedCustomer() throws JMSException, InterruptedException {
        outputQueue = commonDataHolder.getFirstLevelResponseOutputQueueOne();
        Enumeration<?> enumeration = mqHandler.getMessages(outputQueue);
        response = mqHandler.getMsgContaining(enumeration, customerId);
    }


    @Then("^I assert that \"([^\"]*)\" is contributing for saved customer with \"([^\"]*)\"$")
    public void iAssertThatIsContributingForSavedCustomerWith(String tagName, String tagContent) throws ParserConfigurationException, IOException, SAXException {
        String realTagContent = obXmlHandler.getContribution(tagName, response);
        assertThat(realTagContent).containsIgnoringCase(tagContent);
    }

    @Then("^I assert that the Realtime response contains \"(.*)\"$")
    public void iAssertThatTheResponseContains(String contains) {
        assertThat(response).containsIgnoringCase("<CustomerSourceUniqueId>").containsIgnoringCase(contains).doesNotContainIgnoringCase("response timeout");
    }

    @Then("^I assert that the Realtime response does not contain \"(.*)\"$")
    public void iAssertThatTheResponseDoesNotContain(String notContain) {
        assertThat(response).containsIgnoringCase("<CustomerSourceUniqueId>")
                .doesNotContainIgnoringCase(notContain)
                .doesNotContainIgnoringCase("response timeout");
    }
}
