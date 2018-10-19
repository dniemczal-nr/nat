package com.netreveal.v7_6.pages;

import com.frameworkium.core.ui.pages.BasePage;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class NetRevealHomePage extends BasePage<NetRevealHomePage> {

    @FindBy(id = "dd-trigger")
    private WebElement mainMenuButton;

    public NetRevealMainMenuPage clickOnMainMenu() {
        mainMenuButton.click();
        return new NetRevealMainMenuPage().get();
    }

    public NetRevealHomePage getNetRevealHomePage() {
        return new NetRevealHomePage().get();
    }
}
