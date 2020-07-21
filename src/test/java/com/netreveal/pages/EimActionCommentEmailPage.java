package com.netreveal.pages;

import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class EimActionCommentEmailPage extends CommonNetRevealPage<EimActionCommentEmailPage> {

    @FindBy(xpath = "//label[contains(text(),'Stay on this alert')]")
    private WebElement stayOnThisAlertLabel;

    @FindBy(xpath = "//label[contains(text(),'Get next alert')]")
    private WebElement getNextAlertLabel;

    @FindBy(xpath = "//label[contains(text(),\"Don't Send Email\")]")
    private WebElement dontSendEmailLabel;

    @FindBy(xpath = "//textarea[contains(@id,'Comment')]")
    private WebElement commentField;

    @FindBy(xpath = "//span[contains(@id,'Save')]")
    private WebElement saveButton;

    public static EimActionCommentEmailPage initEimActionCommentEmailPage() {
        return new EimActionCommentEmailPage().get();
    }

    public void fillInCommentField(String comment) {
        waits.waitForElementVisibility(commentField);
        commentField.sendKeys(comment);
    }

    public void selectStayOnThisAlertLabel() {
        waits.waitForElementVisibility(stayOnThisAlertLabel);
        if (!stayOnThisAlertLabel.isSelected()) {
            stayOnThisAlertLabel.click();
        }
    }

    public void selectDontSendEmailLabel() {
        waits.waitForElementVisibility(dontSendEmailLabel);
        if (!dontSendEmailLabel.isSelected()) {
            dontSendEmailLabel.click();
        }
    }

    public void clickSaveButton() {
        waits.waitForElementVisibility(saveButton);
        saveButton.click();
    }

}
