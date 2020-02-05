package com.netreveal.pages.workflows.alertsWorkflows;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

/**
 * This class is used in workflow screens for assigning and reopening alerts.
 */
public class SelectReasonAndCommentPage extends CommonNetRevealPage<SelectReasonAndCommentPage> {
    public static SelectReasonAndCommentPage initSelectReasonAndCommentPage() {
        return new SelectReasonAndCommentPage().get();
    }

    @FindBy (xpath = "//textarea['EIM_ReasonAndCommentEdit']")
    private WebElement commentField;

    @FindBy (id = "Save_spanicon")
    private WebElement saveButton;

    public void enterCommentAndClickSaveButton(String text) {
        waits.waitForElementVisibility(commentField);
        commentField.sendKeys(text);

        waits.waitForElementVisibility(saveButton);
        saveButton.click();
    }

    public void clickSaveButton() {
        waits.waitForElementToBeClickableAndClick(saveButton);
    }
}
