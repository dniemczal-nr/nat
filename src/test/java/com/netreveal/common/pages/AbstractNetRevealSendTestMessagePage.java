package com.netreveal.common.pages;

import com.frameworkium.core.ui.pages.BasePage;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public abstract class AbstractNetRevealSendTestMessagePage extends BasePage<AbstractNetRevealSendTestMessagePage> {

    @FindBy(id = "acq_send_realtime_message_section__acq_message_text")
    private WebElement messageTextField;

    @FindBy(id = "Send_spanicon")
    private WebElement send;

    @FindBy(css = ".success")
    private WebElement successMessage;

    public void fillMessageField() {
        String hardcodedMessage = "Test";
        messageTextField.sendKeys(hardcodedMessage);
    }

    public void clickOnSend() {
        send.click();
    }

    public String getSuccessMessage() {
        return successMessage.getText();
    }
}