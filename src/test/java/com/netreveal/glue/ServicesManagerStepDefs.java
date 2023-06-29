package com.netreveal.glue;

import com.frameworkium.core.ui.pages.BasePage;
import io.cucumber.java.en.When;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.remote.LocalFileDetector;
import org.openqa.selenium.remote.RemoteWebElement;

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
        genericStepDefs.iSelectMenuOptionToCallScreen("Services Manager->Send Test Message");
        WebElement textField = driver.findElement(By.xpath("//textarea[@name='MESSAGE_TEXT']"));
        ((RemoteWebElement) textField).setFileDetector(new LocalFileDetector());
        File file = new File("TestFiles/messages/" + name);
        String canonicalPath = file.getCanonicalPath();
        String content = new String(Files.readAllBytes(Paths.get(canonicalPath)));
        textField.sendKeys(content);
        genericStepDefs.iEnterValueToTextField(number, "SEND_COUNT");
        genericStepDefs.iClickButtonWithLabel("Send");
    }
}