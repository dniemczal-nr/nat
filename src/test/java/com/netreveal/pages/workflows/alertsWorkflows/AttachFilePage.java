package com.netreveal.pages.workflows.alertsWorkflows;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.AttachFile;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.ArrayList;
import java.util.List;
import java.util.Map;

public class AttachFilePage extends CommonNetRevealPage<AttachFilePage> {
    public static AttachFilePage initAttachFilePage() {
        return new AttachFilePage().get();
    }

    private static final String BAD_PATH_FOR_NEW_FILE = "C:/notExisting/path/to/file";
    private final String notEmptyFilePath = utils.getPathToFileInProjectRoot("newDoc.txt");
    private final String pathToEmptyFile = utils.getPathToFileInProjectRoot("emptyFile.txt");

    @FindBy(xpath = "//li[contains(.,\'Documents\')]//a")
    private WebElement addFileTab;

    @FindBy(xpath = "//a[*[img[contains(@alt,\'Add Document\')]]]")
    private WebElement plusButton;

    @FindBy(xpath = "//input[contains(@name,\'DOCUMENT_NAME\')]")
    private WebElement documentName;

    @FindBy(xpath = "//*[contains(@name,\'DOCUMENT_URL\')]")
    private WebElement fileAddButton;

    @FindBy(xpath = "//textarea[contains(@name,\'DESCRIPTION\')]")
    private WebElement comment;

    @FindBy(xpath = "//div[contains(@class,\'error\')]")
    private WebElement errorPrompt;

    @FindBy(xpath = "//a[img[contains(@alt,\'Delete Attachment\')]]")
    private WebElement trashCanButton;

    @FindBy(xpath = "//tr[1]//td[contains(@class,\'document\')]")
    private List<WebElement> lastDocumentRecord;

    public void clickOnAttachTabIcon() {
        waits.waitForElementToBeClickableAndClick(addFileTab);
    }

    public void clickOnAttachNewFile() {
        waits.waitForElementToBeClickableAndClick(plusButton);
    }

    private void attachPreparedFileFile(String pathToFile) {
        //waits.waitForElementVisibility(fileAddButton);
        //TODO:to delete just testing
        System.out.println(pathToFile);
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
        String xpath = "//a[contains(@role,'button')][contains(.,\'Save\')]";
        waits.waitForElementToBeClickableAndClick(driver.findElement(By.xpath(xpath)));
    }

    public void addPathToFile(String condition) {
        switch (condition.toLowerCase()) {
            case "correct":
                attachPreparedFileFile(notEmptyFilePath);
                break;
            case "empty":
                attachPreparedFileFile(pathToEmptyFile);
                break;
            case "bad path":
                attachPreparedFileFile(BAD_PATH_FOR_NEW_FILE);
                break;
            default:
                System.out.println("Bad parameter been passed please use: \'correct\', \'empty\' or \'bad path\'.");
                break;
        }
    }

    public List<String> getValuesFromDocumentList() {
        List<String> stringList = new ArrayList<>();
        for (WebElement element : lastDocumentRecord) {
            stringList.add(element.getText());
        }
        return stringList;
    }

    public boolean isEmptyFilePromptDisplayed() {
        return checkIsPromptVisibleByWebElementAndMessage(errorPrompt,"CBP-11303 - Uploaded file is empty");
    }

    public void removeAttachment() {
        waits.waitForElementToBeClickableAndClick(trashCanButton);
    }

}
