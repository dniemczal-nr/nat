package com.netreveal.pages;

import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class EimActionCommentPage extends CommonNetRevealPage<EimActionCommentPage> {
    public static EimActionCommentPage initEimActionCommentPage() {
        return new EimActionCommentPage().get();
    }

    @FindBy(xpath = "//label[contains(text(),\"Stay on this alert\")]")
    private WebElement stayOnThisAlert;

    @FindBy(xpath = "//label[contains(text(),\"Get next alert\")]")
    private WebElement getNextAlert;

    @FindBy(xpath = "//label[contains(text(),\"Go to case details\")]")
    private WebElement goToCaseDetails;

    @FindBy(xpath = "//textarea[contains(@id,\"ReasonAndComment\")]")
    private WebElement addCommentField;

    @FindBy(xpath = "//span[@id=\"Save_spanicon\"]")
    private WebElement saveButton;

    public void workflowAddComment(String comment) {
        waits.waitForElementVisibility(addCommentField);
        addCommentField.sendKeys(comment);
        if (utils.isElementPresent(goToCaseDetails)) {
            goToCaseDetails.click();
        } else if ((utils.isElementPresent(stayOnThisAlert))) {
            stayOnThisAlert.click();
        }
        saveButton.click();
    }

    public void workflowAddCommentDefaultOptions(String comment) {
        waits.waitForElementVisibility(addCommentField);
        addCommentField.sendKeys(comment);
        saveButton.click();
    }

    public void selectStayOnThisAlert() {
        waits.waitForElementVisibility(stayOnThisAlert);
        if (!stayOnThisAlert.isSelected()) {
            stayOnThisAlert.click();
        }
    }
}