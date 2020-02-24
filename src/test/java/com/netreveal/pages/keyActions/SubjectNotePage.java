package com.netreveal.pages.keyActions;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class SubjectNotePage extends CommonNetRevealPage<SubjectNotePage> {
    public static SubjectNotePage initSubjectNotePage() {
        return new SubjectNotePage().get();
    }

    @FindBy(xpath = "//*[contains(@name,\'NOTE_TEXT\')]")
    private WebElement noteTextField;

    @FindBy(xpath = "//*[contains(@role,\'dialog\')]//a[contains(.,\'Save\')]")
    private WebElement noteSaveButton;


    public void waitForNotePopUpVisibility() {
        waits.waitForElementVisibility(noteTextField);
    }

    public void enterTheNoteIntoDialogBoxOnAllAlertPage() {
        String textForNote = "note less than 4000 characters";
        noteTextField.sendKeys(textForNote);
    }

    public void clickSaveNote() {
        waits.waitForElementToBeClickableAndClick(noteSaveButton);
    }

    public void enterInvalidLengthNoteIntoDialogBoxOnAllAlertPage() {
        for (int i = 0; i < 202; i++) {
            noteTextField.sendKeys("over 4k chars comment ");
        }
    }
}
