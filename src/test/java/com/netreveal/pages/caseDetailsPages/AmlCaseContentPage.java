package com.netreveal.pages.caseDetailsPages;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class AmlCaseContentPage extends CommonNetRevealPage<AmlCaseContentPage> {

    @FindBy(xpath = "//a[contains(@id,'AttachFile')]//img")
    private WebElement attachFileButton;

    @FindBy(xpath = "//a[contains(@id,'Content')][contains(@id,'AddNote')]//img")
    private WebElement addNoteButton;

    @FindBy(xpath = "//a[contains(@id,'email')]//img")
    private WebElement sendEmailButtonInEmailTab;

    @FindBy(xpath = "//a[contains(@id,'Email')]//img")
    private WebElement sendEmailButtonInCommentaryTab;

    @FindBy(xpath = "//a[contains(@id,'Notification')]//img")
    private WebElement sendNotificationButton;

    @FindBy(xpath = "//span[contains(@id,'Send')]")
    private WebElement sendButton;

    @FindBy(xpath = "//span[contains(@class,'close')]")
    private WebElement closeButton;

    @FindBy(xpath = "//a[contains(@title,'Party')]//img")
    private WebElement sendToAssociatedPartyButton;

    @FindBy(xpath = "//a[contains(@title,'Customer')]//img")
    private WebElement sendToCustomerButton;

    public static AmlCaseContentPage initAmlCaseContentPage() {
        return new AmlCaseContentPage().get();
    }

    public boolean isActionButtonPresent(String actionName) {
        switch (actionName) {
            case "Attach File":
                return utils.isElementPresent(attachFileButton);
            case "Add a New Note to the Case":
                return utils.isElementPresent(addNoteButton);
            case "Send Notification":
                return utils.isElementPresent(sendNotificationButton);
            case "Send Email":
                return utils.isElementPresent(sendEmailButtonInCommentaryTab);
            case "Send":
                return utils.isElementPresent(sendButton);
            case "Send to Associated Party":
                return utils.isElementPresent(sendToAssociatedPartyButton);
            case "Send to Customer":
                return utils.isElementPresent(sendToCustomerButton);
            default:
                System.out.println("Invalid action name");
                throw new IllegalArgumentException();
        }
    }

    public void clickOnActionButton(String actionName) {
        switch (actionName) {
            case "Send email":
                waits.waitForElementToBeClickableAndClick(sendEmailButtonInEmailTab);
                break;
            case "Close":
                waits.waitForElementToBeClickableAndClick(closeButton);
                break;
            default:
                System.out.println("Invalid action name");
                throw new IllegalArgumentException();
        }
    }
}