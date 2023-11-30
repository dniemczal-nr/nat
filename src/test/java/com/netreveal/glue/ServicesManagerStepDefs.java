package com.netreveal.glue;

import com.frameworkium.core.ui.pages.BasePage;
import com.util.Config;
import io.cucumber.java.en.When;
import org.openqa.selenium.remote.LocalFileDetector;

import java.io.File;
import java.nio.file.Files;
import java.nio.file.Paths;

public class ServicesManagerStepDefs extends BasePage<ServicesManagerStepDefs> {

    private final GenericStepDefs genericStepDefs;

    public ServicesManagerStepDefs(GenericStepDefs genericStepDefs) {
        this.genericStepDefs = genericStepDefs;
    }

    /* Use when the message is needed to be sent in the middle of the test case. Before that place your message
     * under the path TestFiles/messages/
     * @param number - number of messages
     * @param name - Message name with sort of extend (.xml, .txt ...)
     */
    @When("^I send \"([^\"]*)\" number of messages with name: \"([^\"]*)\"$")
    public void iSendNumberOfMessagesWithName(String number, String name) throws Throwable {
        LocalFileDetector localFileDetector = new LocalFileDetector();
        genericStepDefs.iSelectMenuOptionToCallScreen("Services Manager->Send Test Message");
        File file = localFileDetector.getLocalFile(new File(Config.getRealTimeMessagesFolderPath() + name)
                .getCanonicalPath());
        String content = new String(Files.readAllBytes(Paths.get(file.getCanonicalPath())));
        genericStepDefs.iEnterValueToTextField(content, "MESSAGE_TEXT");
        genericStepDefs.iEnterValueToTextField(number, "SEND_COUNT");
        genericStepDefs.iClickButtonWithLabel("Send");
    }
}