package com.netreveal.pages.workflowsRelatedPages;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class CplCommentPage extends CommonNetRevealPage<CplCommentPage> {

    @FindBy(xpath = "//textarea[@name='CPL_COMMENT']")
    private WebElement addCommentBox;

    @FindBy(xpath = "//span[contains(text(),'Save')]")
    private WebElement saveButton;

    public static CplCommentPage initCplCommentPage() {
        return new CplCommentPage().get();
    }

    public void addComment(String comment) {
        waits.waitForElementVisibility(addCommentBox);
        addCommentBox.sendKeys(comment);
    }

    public void clickSaveButton() {
        waits.waitForElementToBeClickableAndClick(saveButton);
    }

    public void clickButton(String buttonName) {
        WebElement button = driver.findElement(By.xpath("//span[contains(text(), '" + buttonName + "')]"));
        waits.waitForElementToBeClickableAndClick(button);
    }
}

