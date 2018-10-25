package com.netreveal.v6_1.pages;

import com.frameworkium.core.ui.pages.BasePage;
import org.openqa.selenium.Keys;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class NetRevealMainMenuPage extends BasePage<NetRevealMainMenuPage> {

    @FindBy(id = "home.page")
    private WebElement homepage;

    @FindBy(id = "home.page:cbp.logout")
    private WebElement logout;

    public NetRevealLoginPage clickOnLogout() {
        homepage.sendKeys(Keys.TAB);
        logout.click();
        return new NetRevealLoginPage().get();
    }
}