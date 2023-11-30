package com.netreveal.glue;

import com.netreveal.support.RestApiOperations;
import io.cucumber.java.en.When;

public class RestApiStepDefs {

    //Not available for 7.7 version but maybe possible to rearrangement
    @When("I send xml RT messages via REST API from file {string} and store Response Info")
    public void iSendXmlRtMessagesViaRestApiFromFileAndStoreResponseInfo(String messagesFileName) {
        RestApiOperations restApiOperations = RestApiOperations.initRestApiOperations();
        restApiOperations.sendRtMessagesFileViaRestAndStoreResponseInfo(messagesFileName);
    }
}
