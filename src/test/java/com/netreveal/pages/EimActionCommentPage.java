package com.netreveal.pages;

import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class EimActionCommentPage extends CommonNetRevealPage<EimActionCommentPage> {

    @FindBy(xpath = "//textarea[contains(@id,'Comment')]")
    private WebElement commentField;

    @FindBy(xpath = "//label[contains(text(),\"Don't Send Email\")]")
    private WebElement dontSendEmailLabel;

    @FindBy(xpath = "//label[contains(text(),'Get next alert')]")
    private WebElement getNextAlertLabel;

    @FindBy(xpath = "//label[contains(text(),'Go to case details')]")
    private WebElement goToCaseDetails;

    @FindBy(xpath = "//select[contains(@name,'REASON')]")
    private WebElement reasonDropdown;

    @FindBy(xpath = "//input[@type='checkbox'][contains(@id,'AddToCPL')]")
    private WebElement requestAddingToCplCheckBox;

    @FindBy(xpath = "//label[contains(text(),'Request Adding to CPL')]")
    private WebElement requestAddingTtoCplLabel;

    @FindBy(xpath = "//span[contains(text(),'Save')][not(contains(@class,'pair'))]")
    private WebElement saveButton;

    @FindBy(xpath = "//label[contains(text(),'Stay on this alert')]")
    private WebElement stayOnThisAlertLabel;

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

    public void clickSaveButton() {
        waits.waitForElementToBeClickableAndClick(saveButton);
    }

    public void selectActionOnSave(String labelName) {
        waits.waitForElementToBeClickableAndClick(driver.findElement(By.xpath("//label[contains(text(),'"
                + labelName + "')]")));
    }

    public void selectRequestAddingToCpl() {
        waits.waitForElementToBeClickableAndClick(requestAddingToCplCheckBox);
    }

    public void addCommentAndSave(String comment) {
        waits.waitForElementVisibility(commentField);
        fillInCommentField(comment);
        clickSaveButton();
    }

    public void addCommentAndStayOnAlert(String comment) {
        waits.waitForElementVisibility(commentField);
        fillInCommentField(comment);
        selectStayOnThisAlertLabel();
        clickSaveButton();
    }

    public void addCommentAndDontSendEmail(String comment) {
        waits.waitForElementVisibility(commentField);
        fillInCommentField(comment);
        selectDontSendEmailLabel();
        clickSaveButton();
    }

    public void stayOnAlertAndDontSendEmail() {
        waits.waitForElementVisibility(commentField);
        fillInCommentField("AutoTest");
        selectStayOnThisAlertLabel();
        selectDontSendEmailLabel();
        clickSaveButton();
    }

    public boolean isActionLabelVisible(String labelName) {
        waits.waitForElementVisibility(commentField);
        if (labelName.equals("Don't Send Email")) {
            return utils.isElementPresent(By.xpath("//label[contains(text(),'Don')][contains(text(),'t Send Email')]"));
        } else {
            return utils.isElementPresent(By.xpath("//label[contains(text(),'" + labelName + "')]"));
        }
    }

    public void selectReason(String reason) {
        waits.waitForElementVisibility(reasonDropdown);
        utils.selectElementByVisibleText(reasonDropdown, reason);
    }

    public void addCommentWithSaveAction(String comment, String saveAction) {
        waits.waitForElementToBeClickable(commentField);
        fillInCommentField(comment);
        selectSaveAction(saveAction);
        clickSaveButton();
    }

    private void selectSaveAction(String saveAction) {
        driver.findElement(By.xpath("//label[text()='" + saveAction + "']/preceding-sibling::node()[1]")).click();
    }
}