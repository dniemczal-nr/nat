package com.netreveal.pages.other;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class EimReasonAndCommentPage extends CommonNetRevealPage<EimReasonAndCommentPage> {
    public static EimReasonAndCommentPage initEimReasonAndCommentPage() {
        return new EimReasonAndCommentPage().get();
    }

    @FindBy(id = "EIM_ReasonAndCommentEdit__EIM_Comment")
    private WebElement commentTextBox;

    @FindBy(id = "EIM_ReasonAndCommentEdit__REASON_CODE")
    private WebElement pattern;

    @FindBy(id = "Sauvegarder")
    private WebElement saveButtonFr;

    public void fillMandatoryFieldsAndSave(String text) {
        waits.waitForElementVisibility(commentTextBox);
        commentTextBox.sendKeys(text);
        saveButtonFr.click();
    }
}
