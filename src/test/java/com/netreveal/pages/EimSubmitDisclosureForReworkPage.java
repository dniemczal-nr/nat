package com.netreveal.pages;

import com.netreveal.support.pages.EimSubmitDisclosure;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class EimSubmitDisclosureForReworkPage extends CommonNetRevealPage<EimSubmitDisclosureForReworkPage> {

    @FindBy(xpath = "//select[contains(@id, 'REASON')]")
    private WebElement reasonDropDown;

    @FindBy(xpath = "//textarea[contains(@id, 'Comment')]")
    private WebElement commentField;

    @FindBy(xpath = "//span[contains(@id, 'Rework')]")
    private WebElement reworkButton;

    public static EimSubmitDisclosureForReworkPage initPage() {
        return new EimSubmitDisclosureForReworkPage().get();
    }

    public void fillActionCommentForm(EimSubmitDisclosure eimSubmitDisclosure) {
        waits.waitForElementVisibility(reasonDropDown);
        utils.selectElementByVisibleText(reasonDropDown, eimSubmitDisclosure.getReason());
        utils.fillTextField(commentField, eimSubmitDisclosure.getComment());
        waits.waitForElementToBeClickableAndClick(reworkButton);
    }

    public boolean isCommentTextareaVisible() {
        return utils.isElementPresent(commentField);
    }
}
