package com.netreveal.pages.workflows.alertsWorkflows;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class AssignAlertSendEmailPage extends CommonNetRevealPage<AssignAlertSendEmailPage> {
    public static AssignAlertSendEmailPage initAssignAlertSendEmailPage() {
        return new AssignAlertSendEmailPage().get();
    }

    @FindBy(id = "EIM_ComposeAlertEmail_1_1__EIM_EmailToUser_1_1")
    private WebElement emailToField;

    @FindBy(id = "EIM_ComposeAlertEmail_1_1__EIM_EmailMessageBody_1_1")
    private WebElement emailBodyField;

    @FindBy(id = "Send_spanicon")
    private WebElement sendButton;

    public void enterEmailAddress(String email) {
        waits.waitForElementVisibility(emailToField);
        emailToField.sendKeys(email);
    }

    public void fillEmailBodyWithSampleText() {
        waits.waitForElementVisibility(emailBodyField);
        emailBodyField.sendKeys("test");
    }

    public void clickSendButton() {
        waits.waitForElementVisibility(sendButton);
        sendButton.click();
    }
}
