package com.netreveal.pages.keyActions;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class CaseNotePage extends CommonNetRevealPage<CaseNotePage> {
    public static CaseNotePage initCaseNotePage() {
        return new CaseNotePage().get();
    }

    @FindBy(xpath = "//*[contains(@name,\'COMMENT_TEXT\')]")
    private WebElement noteTextField;

    @FindBy(xpath = "//a[*[contains(text(),\'Save\')]]")
    private WebElement noteSaveButton;

    @FindBy(xpath = "//*[contains(@title,\'Add New Note\')]//*[contains(text(),\'Save\')]")
    private WebElement noteSaveButtonOther;

    @FindBy(xpath = "//*[contains(@title,\'Documentary evidence associated with the case:"
            + " files, notes, emails, and so on.\')]")
    private WebElement contentDropdown;

    @FindBy(xpath = "//a[contains(text(),\'Notes\')]")
    private WebElement noteTab;

    @FindBy(xpath = "//a[*[*[contains(@alt,\'Add a New Note to the Case\')]]]")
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
        if (utils.isElementPresent(noteSaveButtonOther)) {
            waits.waitForElementToBeClickableAndClick(noteSaveButtonOther);
        } else {
            waits.waitForElementToBeClickableAndClick(noteSaveButton);
        }
    }

    public void enterInvalidLengthNoteIntoDialogBoxOnAllAlertPage() {
        for (int i = 0; i < 202; i++) {
            noteTextField.sendKeys("over 4k chars comment ");
        }
    }

}
