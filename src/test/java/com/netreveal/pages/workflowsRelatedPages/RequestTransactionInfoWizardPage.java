package com.netreveal.pages.workflowsRelatedPages;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.pages.EimCreateEmail;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class RequestTransactionInfoWizardPage extends CommonNetRevealPage<RequestTransactionInfoWizardPage> {

    @FindBy(xpath = "//textarea[contains(@id, 'Body')]")
    private WebElement bodyField;

    @FindBy(xpath = "//span[text()='Save']")
    private WebElement saveButton;

    @FindBy(xpath = "//input[contains(@id, 'Subject')]")
    private WebElement subjectField;

    @FindBy(xpath = "//input[contains(@id, 'To')]")
    private WebElement toField;

    @FindBy(name = "REPORT_INCLUDE_MATCH")
    private WebElement includeMatchInformationDropdown;

    @FindBy(xpath = "//span[contains(@id, 'PopUp') and text() = 'Send']")
    private WebElement popupSendButton;

    public static RequestTransactionInfoWizardPage initRequestTransactionInfoWizardPage() {
        return new RequestTransactionInfoWizardPage().get();
    }

    public void fillCreateEmailForm(EimCreateEmail eimCreateEmail) {
        waits.waitForElementVisibility(bodyField);
        utils.fillTextField(subjectField, eimCreateEmail.getSubject());
        utils.fillTextField(toField, eimCreateEmail.getTo());
        utils.fillTextField(bodyField, eimCreateEmail.getBody());
        if (utils.isElementPresent(popupSendButton)) {
            waits.waitForElementToBeClickableAndClick(popupSendButton);
        } else {
            waits.waitForElementToBeClickableAndClick(saveButton);
        }
    }

    public void setIncludeMatchInformation(String option) {
        waits.waitForElementToBeClickable(includeMatchInformationDropdown);
        utils.selectElementByVisibleText(includeMatchInformationDropdown, option);
    }
}
