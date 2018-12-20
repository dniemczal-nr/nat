package com.netreveal.common.pages;

import com.frameworkium.core.ui.pages.BasePage;
import com.netreveal.common.support.Waits;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public abstract class AbstractLoginPage extends BasePage<AbstractLoginPage> {

    @FindBy(css = "#username")
    private WebElement usernameField;

    @FindBy(css = "#password")
    private WebElement passwordField;

    protected void fillUsernameAndPassword(String username, String password) {
        usernameField.sendKeys(username);
        passwordField.sendKeys(password);
    }

    public abstract AbstractHomePage loginToNetReveal(String login, String password);

    public abstract String getLoginFormTitle();

    public abstract AbstractLoginPage open(String website);

    protected Waits waits = new Waits();

}
