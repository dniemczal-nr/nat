package com.netreveal.pages.keyActions;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class AlertNotePage extends CommonNetRevealPage<AlertNotePage> {
    public static AlertNotePage initAlertNotePage() {
        return new AlertNotePage().get();
    }

    @FindBy(xpath = "//*[contains(@name,\'COMMENT_TEXT\')]")
    private WebElement noteTextField;

    @FindBy(xpath = "//a[contains(@title,\'Add Note\')][*[contains(text(),\'Save\')]]")
    private WebElement noteSaveButton;

    @FindBy(xpath = "//a[contains(@title,\'Save\')][*[contains(text(),\'Save\')]]")
    private WebElement noteSaveButtonOther;

    @FindBy(xpath = "//*[contains(@title,"
            + "\'Documentary evidence associated with the Alert: files, notes, emails, and so on.\')]")
    private WebElement contentDropdown;

    @FindBy(xpath = "//a[contains(text(),\'Notes\')]")
    private WebElement noteTab;

    @FindBy(xpath = "//a[*[contains(text(),\'Add Note to Alert\')]]")
    private WebElement addNote;

    public void clickOnAttachNoteIcon() {
        waits.waitForElementToBeClickableAndClick(contentDropdown);
        waits.waitForElementToBeClickableAndClick(noteTab);
        waits.waitForElementToBeClickableAndClick(addNote);
    }

    public void waitForNotePopUpVisibility() {
        waits.waitForElementVisibility(noteTextField);
    }

    public void enterTheNoteIntoDialogBoxOnAllAlertPage() {
        String textForNote = "note less than 4000 characters";
        noteTextField.sendKeys(textForNote);
    }

    public void clickSaveNote() {
        if (utils.isElementPresent(noteSaveButton)) {
            waits.waitForElementToBeClickableAndClick(noteSaveButton);
        } else if (utils.isElementPresent(noteSaveButtonOther)) {
            waits.waitForElementToBeClickableAndClick(noteSaveButtonOther);
        } else {
            WebElement element = returnButtonByName("Save");
            waits.waitForElementToBeClickableAndClick(element);
        }
    }

    public void enterInvalidLengthNoteIntoDialogBoxOnAllAlertPage() {
        for (int i = 0; i < 202; i++) {
            noteTextField.sendKeys("over 4k chars comment ");
        }
    }

}
