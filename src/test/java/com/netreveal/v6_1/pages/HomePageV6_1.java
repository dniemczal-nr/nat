package com.netreveal.v6_1.pages;

import com.netreveal.common.pages.AbstractHomePage;
import com.netreveal.common.pages.AbstractMainMenuPage;
import org.openqa.selenium.Keys;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class HomePageV6_1 extends AbstractHomePage {

    @FindBy(id = "home.page")
    private WebElement homepage;


    @Override
    public AbstractHomePage getHomePage() {
        return new HomePageV6_1().get();
    }

    @Override
    public AbstractMainMenuPage goToMainMenuSection() {
        waits.waitForElementVisibility(homepage);
        homepage.sendKeys(Keys.TAB);
        return new MainMenuPageV6_1().get();
    }

}
