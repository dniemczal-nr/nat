package com.netreveal.v7_6.pages;

import com.netreveal.common.pages.AbstractNetRevealHomePage;
import com.netreveal.common.pages.AbstractNetRevealMainMenuPage;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.interactions.Actions;
import org.openqa.selenium.support.FindBy;

public class NetRevealHomePageV7_6 extends AbstractNetRevealHomePage {

    @FindBy(css = "body > div.userHomePage > div.dd-menutrigger")
    private WebElement mainMenuButton;

    @Override
    public AbstractNetRevealHomePage getNetRevealHomePage() {
        return new NetRevealHomePageV7_6().get();
    }

    @Override
    public AbstractNetRevealMainMenuPage goToMainMenuSection() {
        Actions action = new Actions(driver);
        action.moveToElement(mainMenuButton).click().pause(2000).perform();
        return new NetRevealMainMenuPageV7_6().get();
    }
}
