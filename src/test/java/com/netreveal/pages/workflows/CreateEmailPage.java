package com.netreveal.pages.workflows;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class CreateEmailPage extends CommonNetRevealPage<CreateEmailPage> {
    public static CreateEmailPage initCreateEmailPage() {
        return new CreateEmailPage().get();
    }

    @FindBy(id = "AXA_GC_ComposeAlertEmail__EIM_EmailToUser")
    private WebElement toField;

    @FindBy(id = "AXA_GC_ComposeAlertEmail__EIM_EmailCCUser")
    private WebElement ccField;

    @FindBy(id = "AXA_GC_ComposeAlertEmail__AXA_GC_EmailMessageBody")
    private WebElement bodyField;

    @FindBy(id = "Send")
    private WebElement sendButton;

    @FindBy(xpath = "//input[contains(@id, 'EmailSubject')]")
    private WebElement subjectField;

    public void fillToCcAndBodyFieldsWithExampleData() {
        waits.waitForElementToBeClickable(toField);
        toField.clear();
        toField.sendKeys("centos@localhost.ld");

        waits.waitForElementToBeClickable(ccField);
        ccField.clear();
        ccField.sendKeys("centos@localhost.ld");

        waits.waitForElementToBeClickable(bodyField);
        bodyField.clear();
        bodyField.sendKeys("AT");
    }

    public void fillToAndCcFieldsWithExampleData() {
        waits.waitForElementToBeClickable(toField);
        toField.clear();
        toField.sendKeys("centos@localhost.ld");

        waits.waitForElementToBeClickable(ccField);
        ccField.clear();
        ccField.sendKeys("centos@localhost.ld");
    }

    public void clickSendButton() {
        waits.waitForElementToBeClickableAndClick(sendButton);
    }

    public void enterTextIntoSubjectField(String text) {
        waits.waitForElementToBeClickable(subjectField);
        subjectField.clear();
        subjectField.sendKeys(text);
    }

    public void enterTextIntoToField(String text) {
        waits.waitForElementToBeClickable(toField);
        toField.clear();
        toField.sendKeys(text);
    }

    public void enterTextIntoBodyField(String text) {
        waits.waitForElementToBeClickable(bodyField);
        bodyField.clear();
        bodyField.sendKeys(text);
    }
}
