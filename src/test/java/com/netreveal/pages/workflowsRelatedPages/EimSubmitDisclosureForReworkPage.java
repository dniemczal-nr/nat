package com.netreveal.pages.workflowsRelatedPages;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.pages.EimSubmitDisclosure;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class EimSubmitDisclosureForReworkPage extends CommonNetRevealPage<EimSubmitDisclosureForReworkPage> {

    @FindBy(xpath = "//select[contains(@id, 'REASON_CODE')]")
    private WebElement reasonDropdown;

    @FindBy(xpath = "//textarea[contains(@id, 'Comment')]")
    private WebElement commentField;

    @FindBy(xpath = "//span[contains(@id, 'Rework')]")
    private WebElement reworkButton;

    public static EimSubmitDisclosureForReworkPage initEimSubmitDisclosureForReworkPage() {
        return new EimSubmitDisclosureForReworkPage().get();
    }

    public void selectReason(String option) {
        waits.waitForElementVisibility(reasonDropdown);
        utils.selectElementByVisibleText(reasonDropdown, option);
    }

    public void enterCommentAndSubmit(String text) {
        waits.waitForElementToBeClickable(commentField);
        commentField.sendKeys(text);
        waits.waitForElementToBeClickableAndClick(reworkButton);
    }

    public void fillActionCommentForm(EimSubmitDisclosure eimSubmitDisclosure) {
        waits.waitForElementVisibility(reasonDropdown);
        utils.selectElementByVisibleText(reasonDropdown, eimSubmitDisclosure.getReason());
        utils.fillTextField(commentField, eimSubmitDisclosure.getComment());
        waits.waitForElementToBeClickableAndClick(reworkButton);
    }

    public boolean isCommentTextareaVisible() {
        return utils.isElementPresent(commentField);
    }
}
