package com.netreveal.pages.keyActions;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.AttachFile;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.List;
import java.util.Map;

import static com.util.Constants.*;

public class CaseAttachFilePage extends CommonNetRevealPage<CaseAttachFilePage> {
    public static CaseAttachFilePage initCaseAttachFilePage() {
        return new CaseAttachFilePage().get();
    }

    @FindBy(xpath = "//*[contains(@title,"
            + "\'Documentary evidence associated with the case: files, notes, emails, and so on.\')]")
    private WebElement contentDropdown;

    @FindBy(xpath = "//a[contains(text(),\'Attached Files\')]")
    private WebElement addFileTab;

    @FindBy(xpath = "//a[*[img[contains(@alt,\'Attach File\')]]]")
    private WebElement plusButton;

    @FindBy(xpath = "//*[contains(@name,\'DOCUMENT_NAME\')]")
    private WebElement documentName;

    @FindBy(xpath = "//*[contains(@name,\'DOCUMENT_URL\')]")
    private WebElement fileAddButton;

    @FindBy(xpath = "//*[contains(@name,\'DESCRIPTION\')]")
    private WebElement comment;

    @FindBy(xpath = "//div[contains(@class,\'error\')]")
    private WebElement errorPrompt;

    @FindBy(xpath = "//a[img[contains(@alt,\'Delete Attachment\')]]")
    private WebElement trashCanButton;

    public void clickOnAttachTabIcon() {
        waits.waitForElementToBeClickableAndClick(contentDropdown);
        waits.waitForElementToBeClickableAndClick(addFileTab);
    }

    public void clickOnAttachNewFile() {
        waits.waitForElementToBeClickableAndClick(plusButton);
    }

    private void attachPreparedFileFile(String pathToFile) {
        //PATH_TO_NOT_EMPTY_NEW_FILE
        //PATH_TO_EMPTY_NEW_FILE
        waits.waitForElementVisibility(fileAddButton);
        fileAddButton.sendKeys(pathToFile);
    }

    public void fillAllFieldsForAttachingNewFile(AttachFile attachFile, List<Map<String, String>> mapList) {
        for (Map<String, String> aList : mapList) {
            String field = aList.get("field");
            String value = aList.get("value");
            if (value != null) {
                switch (field.toLowerCase()) {
                    case "name":
                        waits.waitForElementVisibility(documentName);
                        documentName.sendKeys(attachFile.getDocumentName());
                        break;
                    case "comment":
                        waits.waitForElementVisibility(comment);
                        comment.sendKeys(attachFile.getComment());
                        break;
                    default:
                        break;
                }
            }
        }
    }

    public void attachFile() {
        WebElement element = returnButtonByName("Save");
        waits.waitForElementToBeClickableAndClick(element);
    }

    public void addPathToFile(String condition) {
        switch (condition.toLowerCase()) {
            case "correct":
                attachPreparedFileFile(PATH_TO_NOT_EMPTY_NEW_FILE);
                break;
            case "empty":
                attachPreparedFileFile(PATH_TO_EMPTY_NEW_FILE);
                break;
            case "bad path":
                attachPreparedFileFile(BAD_PATH_FOR_NEW_FILE);
                break;
            default:
                System.out.println("Bad parameter bad passed please use: correct, empty or bad path.");
                break;
        }
    }

    public void isEmptyFilePromptDisplayed() {
        checkIsPromptVisibleByWebElementAndMessage(errorPrompt,"CBP-11303 - Uploaded file is empty");
    }

    public void removeAttachment() {
        waits.waitForElementToBeClickableAndClick(trashCanButton);
    }

    //public void waitForNotePopUpVisibility() {
    //    waits.waitForElementVisibility(noteTextField);
    //}

}
