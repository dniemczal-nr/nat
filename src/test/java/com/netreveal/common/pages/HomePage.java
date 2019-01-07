package com.netreveal.common.pages;

import com.frameworkium.core.ui.pages.BasePage;
import com.netreveal.common.support.Waits;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.interactions.Actions;
import org.openqa.selenium.support.FindBy;


public class HomePage extends BasePage<HomePage> {

    protected Waits waits = new Waits();

    @FindBy(css = "#dd-trigger")
    private WebElement mainMenuButton;

    public HomePage getHomePage() {
        return new HomePage().get();
    }

    public MainMenuPage goToMainMenuSection() {
        Actions action = new Actions(driver);
        action.moveToElement(mainMenuButton).click().pause(1000).perform();
        return new MainMenuPage().get();
    }
}
