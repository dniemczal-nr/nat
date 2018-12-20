package com.netreveal.v6_1.pages;

import com.netreveal.common.pages.AbstractHomePage;
import com.netreveal.common.pages.AbstractMainMenuPage;
import org.openqa.selenium.*;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.ExpectedConditions;
import org.openqa.selenium.support.ui.WebDriverWait;

public class HomePageV6_1 extends AbstractHomePage {

    @FindBy(id = "home.page")
    private WebElement homepage;

    private void waitForElementVisibility(WebElement locator) {
        new WebDriverWait(driver, 20)
                .until(ExpectedConditions.visibilityOf(locator));
    }

    @Override
    public AbstractHomePage getHomePage() {
        return new HomePageV6_1().get();
    }

    @Override
    public AbstractMainMenuPage goToMainMenuSection() {
        waitForElementVisibility(homepage);
        homepage.sendKeys(Keys.TAB);
        return new MainMenuPageV6_1().get();
    }

}
