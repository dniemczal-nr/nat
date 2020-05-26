package com.netreveal.pages;

import com.netreveal.support.EimSubmitDisclosure;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class EimApproveDisclosurePage extends CommonNetRevealPage<EimApproveDisclosurePage> {

    @FindBy(xpath = "//select[contains(@id, 'REASON')]")
    private WebElement reasonDropDown;

    @FindBy(xpath = "//textarea[contains(@id, 'Comment')]")
    private WebElement commentField;

    @FindBy(xpath = "//span[contains(@id, 'Approve')]")
    private WebElement approveButton;

    public static EimApproveDisclosurePage initPage() {
        return new EimApproveDisclosurePage().get();
    }

    public void fillActionCommentForm(EimSubmitDisclosure eimSubmitDisclosure) {
        waits.waitForElementVisibility(reasonDropDown);
        utils.selectElementByVisibleText(reasonDropDown, eimSubmitDisclosure.getReason());
        utils.fillTextField(commentField, eimSubmitDisclosure.getComment());
        waits.waitForElementToBeClickableAndClick(approveButton);
    }
}
