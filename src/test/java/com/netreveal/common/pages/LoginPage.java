package com.netreveal.common.pages;

import com.frameworkium.core.ui.pages.BasePage;
import com.netreveal.common.support.Waits;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class LoginPage extends BasePage<LoginPage> {

    @FindBy(css = "#username")
    private WebElement usernameField;

    @FindBy(css = "#password")
    private WebElement passwordField;

    @FindBy(id = "loginButton")
    private WebElement loginButton;

    @FindBy(xpath = "/html/body/h1")
    private WebElement loginFormTitle;

    protected Waits waits = new Waits();

    private void fillUsernameAndPassword(String username, String password) {
        usernameField.sendKeys(username);
        passwordField.sendKeys(password);
    }

    public static LoginPage initLoginPage() {
        return new LoginPage();
    }

    public LoginPage open(String website) {
        return new LoginPage().get(website);
    }

    public String getLoginFormTitle() {
        return loginFormTitle.getText();
    }

    public HomePage loginToNetReveal(String username, String password) {
        fillUsernameAndPassword(username, password);
        loginButton.click();
        return new HomePage().get();
    }
}
