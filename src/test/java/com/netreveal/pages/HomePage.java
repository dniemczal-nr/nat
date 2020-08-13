package com.netreveal.pages;

import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class HomePage extends CommonNetRevealPage<HomePage> {

    @FindBy(xpath = "//div[@class='dialog-title']")
    private WebElement aboutNetRevealWindowTitle;

    @FindBy(xpath = "//div[contains(@class,'dialog-box')][contains(@class,'container')]")
    private WebElement aboutNetRevealWindow;

    @FindBy(xpath = "//span[text()='OK']")
    private WebElement okButton;

    public static HomePage initHomePage() {
        return new HomePage().get();
    }

    public String getPopupWindowTitle() {
        waits.waitForElementInvisibility(aboutNetRevealWindow);
        return aboutNetRevealWindowTitle.getText();
    }

    public boolean isPopupWindowVisible() {
        return utils.isElementPresent(aboutNetRevealWindow);
    }

    public void clickOkButton() {
        waits.waitForElementToBeClickableAndClick(okButton);
    }
}