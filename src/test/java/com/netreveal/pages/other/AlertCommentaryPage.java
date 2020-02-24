package com.netreveal.pages.other;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.interactions.Actions;
import org.openqa.selenium.support.FindBy;

public class AlertCommentaryPage extends CommonNetRevealPage<AlertCommentaryPage> {
    public static AlertCommentaryPage initAlertCommentaryPage() {
        return new AlertCommentaryPage().get();
    }

    @FindBy(xpath = "//*[contains(@title,"
            + "\'Documentary evidence associated with the Alert: files, notes, emails, and so on.\')]")
    private WebElement contentDropdown;

    @FindBy(xpath = "//a[contains(text(),\'Commentary\')]")
    private WebElement commentaryTab;

    @FindBy(xpath = "//a[*[*[contains(@alt,\'Add a New Note to the Alert\')]]]")
    private WebElement addNoteCommentary;

    @FindBy(xpath = "//a[*[*[contains(@alt,\'Send Notification\')]]]")
    private WebElement addNotificationCommentary;

    @FindBy(xpath = "//a[*[*[contains(@alt,\'Send Email\')]]]")
    private WebElement sendEmailCommentary;


    public void clickOnCommentary() {
        waits.waitForElementToBeClickableAndClick(contentDropdown);
        waits.waitForElementToBeClickableAndClick(commentaryTab);
    }

    public void performCommentaryAction(String action) {
        switch (action.toLowerCase()) {
            case "add note":
                performAction(addNoteCommentary);
                break;
            case "send notification":
                performAction(addNotificationCommentary);
                break;
            case "send email":
                performAction(sendEmailCommentary);
                break;
            default:
                System.out.println("Bad argument been passed correct are : add note, "
                        + "send notification, send email");
        }

    }

    private void performAction(WebElement element) {
        waits.waitForElementVisibility(element);
        new Actions(driver).pause(3000)
                .moveToElement(element)
                .click(element)
                .build()
                .perform();
    }

}
