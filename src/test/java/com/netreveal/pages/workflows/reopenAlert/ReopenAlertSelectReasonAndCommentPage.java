package com.netreveal.pages.workflows.reopenAlert;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class ReopenAlertSelectReasonAndCommentPage extends CommonNetRevealPage<ReopenAlertSelectReasonAndCommentPage> {
    public static ReopenAlertSelectReasonAndCommentPage initReopenAlertSelectReasonAndCommentPage() {
        return new ReopenAlertSelectReasonAndCommentPage().get();
    }

    @FindBy (id = "Save_spanicon")
    private WebElement saveButton;

    public void clickSaveButton() {
        waits.waitForElementToBeClickableAndClick(saveButton);
    }
}
