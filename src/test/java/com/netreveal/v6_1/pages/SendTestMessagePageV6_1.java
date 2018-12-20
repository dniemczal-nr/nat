package com.netreveal.v6_1.pages;

import com.netreveal.common.pages.AbstractSendTestMessagePage;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class SendTestMessagePageV6_1 extends AbstractSendTestMessagePage {

    @FindBy(id = "acq_send_realtime_message_section__acq_message_text")
    private WebElement messageTextField;

    @Override
    public void fillMessageFieldHardcoded() {
        String hardcodedMessage = "Test_6.1";
        messageTextField.sendKeys(hardcodedMessage);
    }
}