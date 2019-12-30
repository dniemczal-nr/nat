package com.netreveal.pages.workflows.assignAlert;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class AssignAlertSelectReasonAndCommentPage extends CommonNetRevealPage<AssignAlertSelectReasonAndCommentPage> {
    public static AssignAlertSelectReasonAndCommentPage initAssignAlertSelectReasonAndCommentPage() {
        return new AssignAlertSelectReasonAndCommentPage().get();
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
}
