package com.netreveal.glue;

import com.frameworkium.core.ui.pages.BasePage;
import com.netreveal.support.RemoteServerConnection;
import com.netreveal.support.TestDataHandler;
import com.netreveal.support.Utils;
import com.netreveal.support.Waits;
import com.netreveal.support.glue.Generic;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;

public class JmsStepDefs extends BasePage<GenericStepDefs> {
    public Utils utils;
    private Generic generic;
    private Waits waits = new Waits();
    private RemoteServerConnection remoteServerConnection = new RemoteServerConnection();
    private TestDataHandler testDataHandler = new TestDataHandler();
    private GenericProjectWorkflowActions genericProjectWorkflowActions;

    @When("I send a message to the queue {string}")
    public void iSendAMessageToTheQueue(String arg0) {

    }

    @When("I read the {string} content")
    public void iReadTheContent(String arg0) {
    }

    @Then("I receive and remember the response from {string}")
    public void iReceiveAndRememberTheResponseFrom(String arg0) {
    }

    @Then("I assert that the response is containing the correct {string}")
    public void iAssertThatTheResponseIsContainingTheCorrect(String arg0) {
    }
}
