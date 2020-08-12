package com.netreveal.pages;

import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class EimActionCommentPage extends CommonNetRevealPage<EimActionCommentPage> {

    @FindBy(xpath = "//label[contains(text(),'Stay on this alert')]")
    private WebElement stayOnThisAlertLabel;

    @FindBy(xpath = "//label[contains(text(),'Get next alert')]")
    private WebElement getNextAlertLabel;

    @FindBy(xpath = "//label[contains(text(),\"Don't Send Email\")]")
    private WebElement dontSendEmailLabel;

    @FindBy(xpath = "//label[contains(text(),'Go to case details')]")
    private WebElement goToCaseDetails;

    @FindBy(xpath = "//textarea[contains(@id,'Comment')]")
    private WebElement commentField;

    @FindBy(xpath = "//span[contains(@id,'Save')]")
    private WebElement saveButton;

    public static EimActionCommentPage initEimActionCommentPage() {
        return new EimActionCommentPage().get();
    }

    private void fillInCommentField(String comment) {
        waits.waitForElementVisibility(commentField);
        commentField.sendKeys(comment);
    }

    private void selectStayOnThisAlertLabel() {
        if (utils.isElementPresent(stayOnThisAlertLabel)) {
            stayOnThisAlertLabel.click();
        }
    }

    private void selectDontSendEmailLabel() {
        if (utils.isElementPresent(dontSendEmailLabel)) {
            dontSendEmailLabel.click();
        }
    }

    private void clickSaveButton() {
        waits.waitForElementVisibility(saveButton);
        saveButton.click();
    }

    public void addCommentAndSave(String comment) {
        fillInCommentField(comment);
        clickSaveButton();
    }

    public void addCommentAndStayOnAlert(String comment) {
        fillInCommentField(comment);
        selectStayOnThisAlertLabel();
        clickSaveButton();
    }

    public void addCommentAndDontSendEmail(String comment) {
        fillInCommentField(comment);
        selectDontSendEmailLabel();
        clickSaveButton();
    }

    public void stayOnAlertAndDontSendEmail() {
        fillInCommentField("AutoTest");
        selectStayOnThisAlertLabel();
        selectDontSendEmailLabel();
        clickSaveButton();
    }
}