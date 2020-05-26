package com.netreveal.pages;

import com.netreveal.support.EimSubmitDisclosure;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class EimFileDisclosurePage extends CommonNetRevealPage<EimFileDisclosurePage> {

    @FindBy(xpath = "//select[contains(@id, 'REASON')]")
    private WebElement reasonDropDown;

    @FindBy(xpath = "//textarea[contains(@id, 'Comment')]")
    private WebElement commentField;

    @FindBy(xpath = "//span[text()= 'Perform']")
    private WebElement performButton;

    public static EimFileDisclosurePage initPage() {
        return new EimFileDisclosurePage().get();
    }

    public void fillActionCommentForm(EimSubmitDisclosure eimSubmitDisclosure) {
        waits.waitForElementVisibility(reasonDropDown);
        utils.selectElementByVisibleText(reasonDropDown, eimSubmitDisclosure.getReason());
        utils.fillTextField(commentField, eimSubmitDisclosure.getComment());
        waits.waitForElementToBeClickableAndClick(performButton);
    }
}
