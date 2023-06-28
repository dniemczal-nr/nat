package com.netreveal.glue;

import io.cucumber.java.en.And;

import java.io.File;
import java.nio.file.Files;
import java.nio.file.Paths;

public class ServicesManagerStepDefs {

    private final GenericStepDefs genericStepDefs;

    public ServicesManagerStepDefs(GenericStepDefs genericStepDefs) {
        this.genericStepDefs = genericStepDefs;
    }

    /* Use when the message is needed to be sent in the middle of the test case. Before that place your message
     * under the path testFiles/messages/
     * @param number - number of messages
     * @param name - Message name with sort of extend (.xml, .txt ...)
     */
    @And("^I send \"([^\"]*)\" number of messages with name: \"([^\"]*)\"$")
    public void iSendNumberOfMessagesWithName(String number, String name) throws Throwable {
        File file = new File("TestFiles/messages/" + name);
        String absolutePath = file.getAbsolutePath();
        String content = new String(Files.readAllBytes(Paths.get(absolutePath)));
        genericStepDefs.iSelectMenuOptionToCallScreen("Services Manager->Send Test Message");
        genericStepDefs.iEnterValueToTextField(content, "MESSAGE_TEXT");
        genericStepDefs.iEnterValueToTextField(number, "SEND_COUNT");
        genericStepDefs.iClickButtonWithLabel("Send");
    }
}