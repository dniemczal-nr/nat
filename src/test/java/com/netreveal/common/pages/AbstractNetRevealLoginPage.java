package com.netreveal.common.pages;

import com.frameworkium.core.ui.pages.BasePage;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public abstract class AbstractNetRevealLoginPage extends BasePage<AbstractNetRevealLoginPage> {

    @FindBy(css = "#username")
    private WebElement usernameField;

    @FindBy(css = "#password")
    private WebElement passwordField;

    protected void fillUsernameAndPassword(String username, String password) {
        usernameField.sendKeys(username);
        passwordField.sendKeys(password);
    }

    public abstract AbstractNetRevealHomePage loginToNetReveal(String login, String password);

    public abstract String getLoginFormTitle();

    public abstract AbstractNetRevealLoginPage open(String website);

}
