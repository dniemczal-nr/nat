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
    private final String userId = Config.getMqUserId();
    private final String userPwd = Config.getMqUserPassword();
    private final TestDataHandler testDataHandler = new TestDataHandler();
    private MqHandler mqHandler;
    private String response;

    @Then("^I assert that the response contains \"(.*)\"$")
    public void iAssertThatTheResponseContains(String contains) {
        assertThat(response).containsIgnoringCase("<CustomerSourceUniqueId>").containsIgnoringCase(contains).doesNotContainIgnoringCase("response timeout");
    }
}
