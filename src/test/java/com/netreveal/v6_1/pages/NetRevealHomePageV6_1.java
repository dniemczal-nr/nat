package com.netreveal.v6_1.pages;

import com.netreveal.common.pages.AbstractNetRevealHomePage;
import com.netreveal.common.pages.AbstractNetRevealMainMenuPage;
import org.openqa.selenium.*;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.ExpectedConditions;
import org.openqa.selenium.support.ui.WebDriverWait;

public class NetRevealHomePageV6_1 extends AbstractNetRevealHomePage {

    @FindBy(id = "home.page")
    private WebElement homepage;

    private WebElement waitForElementVisibility() {
        return new WebDriverWait(driver, 60)
                .until(ExpectedConditions.presenceOfElementLocated(By.id("home.page")));
    }

    @Override
    public AbstractNetRevealHomePage getNetRevealHomePage() {
        return new NetRevealHomePageV6_1().get();
    }

    @Override
    public AbstractNetRevealMainMenuPage goToMainMenuSection() {
        homepage = waitForElementVisibility();
        homepage.sendKeys(Keys.TAB);
        return new NetRevealMainMenuPageV6_1().get();
    }

}
