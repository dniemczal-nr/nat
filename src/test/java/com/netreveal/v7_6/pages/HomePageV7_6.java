package com.netreveal.v7_6.pages;

import com.netreveal.common.pages.AbstractHomePage;
import com.netreveal.common.pages.AbstractMainMenuPage;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.interactions.Actions;
import org.openqa.selenium.support.FindBy;

public class HomePageV7_6 extends AbstractHomePage {

    @FindBy(css = "#dd-trigger")
    private WebElement mainMenuButton;

    @Override
    public AbstractHomePage getHomePage() {
        return new HomePageV7_6().get();
    }

    @Override
    public AbstractMainMenuPage goToMainMenuSection() {
        Actions action = new Actions(driver);
        action.moveToElement(mainMenuButton).click().pause(1000).perform();
        return new MainMenuPageV7_6().get();
    }
}
