package com.netreveal.pages;

import com.frameworkium.core.ui.pages.BasePage;
import com.netreveal.support.Utils;
import com.netreveal.support.Waits;
import org.openqa.selenium.By;
import org.openqa.selenium.Keys;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class LogoutPage extends BasePage<LogoutPage> {

    private String logoutButtonId = "cbp_logout";

    @FindBy(css = "form[name=\'loginForm\'] button[type=\'submit\']")
    private WebElement submitButton;

    protected Waits waits = new Waits();
    private Utils utils = new Utils();

    public static LogoutPage initLogoutPage() {
        return new LogoutPage();
    }

    public void logout() {
        driver.findElement(By.cssSelector("body")).sendKeys(Keys.chord(Keys.ALT, "u"));
        waits.waitForElementVisibility(driver.findElement(By.id(logoutButtonId)));
        waits.waitForElementToBeClickableAndClick(driver.findElement(By.id(logoutButtonId)));
    }

}
