package com.netreveal.pages;

import com.netreveal.support.pages.EimSubmitDisclosure;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class EimDeclineDisclosurePage extends CommonNetRevealPage<EimDeclineDisclosurePage> {

    @FindBy(xpath = "//select[contains(@id, 'REASON')]")
    private WebElement reasonDropDown;

    @FindBy(xpath = "//textarea[contains(@id, 'Comment')]")
    private WebElement commentField;

    @FindBy(xpath = "//span[contains(@id, 'Decline')]")
    private WebElement declineButton;

    public static EimDeclineDisclosurePage initEimDeclineDisclosurePage() {
        return new EimDeclineDisclosurePage().get();
    }

    public void fillActionCommentForm(EimSubmitDisclosure eimSubmitDisclosure) {
        waits.waitForElementVisibility(reasonDropDown);
        utils.selectElementByVisibleText(reasonDropDown, eimSubmitDisclosure.getReason());
        utils.fillTextField(commentField, eimSubmitDisclosure.getComment());
        waits.waitForElementToBeClickableAndClick(declineButton);
    }

    public boolean isCommentTextareaVisible() {
        return utils.isElementPresent(commentField);
    }
}
