package com.netreveal.pages;

import com.frameworkium.core.ui.pages.BasePage;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.How;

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
