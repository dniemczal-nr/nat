package com.netreveal.pages.other;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.Select;

public class CloseAlertPage extends CommonNetRevealPage<CloseAlertPage> {
    public static CloseAlertPage initAlertDetailsManualPage() {
        return new CloseAlertPage().get();
    }

    // EIM_SelectReasonAndComment_Edit ---------------------------------------------------------------------------------
    @FindBy(id = "EIM_ReasonAndCommentEdit__REASON_CODE")
    private WebElement reasonDropdown;

    @FindBy(id = "EIM_ReasonAndCommentEdit__EIM_Comment")
    private WebElement commentTextarea;

    @FindBy(id = "Save")
    private WebElement saveButton;

    public boolean isOptionVisibleOnReasonDropdown(String option) {
        try {
            new Select(reasonDropdown).selectByVisibleText(option);
            return true;
        } catch (Exception e) {
            return false;
        }
    }

    public void provideReasonAndComment(String comment) {
        waits.waitForElementVisibility(reasonDropdown);
        new Select(reasonDropdown).selectByVisibleText("Other");
        waits.waitForElementVisibility(commentTextarea);
        commentTextarea.sendKeys("AutoTest - " + comment);
    }

    public void clickSaveButton() {
        waits.waitForElementToBeClickableAndClick(saveButton);
    }
}
