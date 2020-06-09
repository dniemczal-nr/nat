package com.netreveal.pages;

import com.netreveal.support.Utils;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class EimActionCommentPage extends CommonNetRevealPage<EimActionCommentPage> {

    @FindBy(xpath = "//label[contains(text(),\"Stay on this alert\")]")
    private WebElement stayOnThisAlert;

    @FindBy(xpath = "//label[contains(text(),\"Get next alert\")]")
    private WebElement getNextAlert;

    @FindBy(xpath = "//textarea[contains(@id,\"ReasonAndComment\")]")
    private WebElement addCommentField;

    @FindBy(id = "Save_spanicon")
    private WebElement saveButton;

    public static EimActionCommentPage initEimActionCommentPage() {
        return new EimActionCommentPage().get();
    }

    public void workflowAddComment(String comment) {
        waits.waitForElementVisibility(addCommentField);
        addCommentField.sendKeys(comment);
        Utils utils = new Utils();
        if (utils.isElementPresent(stayOnThisAlert)) {
            stayOnThisAlert.click();
        }
        saveButton.click();
    }

    public void selectStayOnThisAlert() {
        waits.waitForElementVisibility(stayOnThisAlert);
        if (!stayOnThisAlert.isSelected()) {
            stayOnThisAlert.click();
        }
    }
}