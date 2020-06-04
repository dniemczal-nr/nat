package com.netreveal.pages.workflowsRelatedPages;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class EimApproveDisclosurePage extends CommonNetRevealPage<EimApproveDisclosurePage> {
    public static EimApproveDisclosurePage initEimApproveDisclosurePage() {
        return new EimApproveDisclosurePage().get();
    }

    @FindBy(xpath = "//select[contains(@id, 'REASON_CODE')]")
    private WebElement reasonDropdown;

    @FindBy(xpath = "//textarea[contains(@id, 'Comment')]")
    private WebElement commentField;

    @FindBy(xpath = "//span[contains(@id, 'Approve')]")
    private WebElement approveButton;

    public void selectReason(String option) {
        waits.waitForElementVisibility(reasonDropdown);
        utils.selectElementByVisibleText(reasonDropdown, option);
    }

    public void enterCommentAndSubmit(String text) {
        waits.waitForElementToBeClickable(commentField);
        commentField.sendKeys(text);
        waits.waitForElementToBeClickableAndClick(approveButton);
    }
}
