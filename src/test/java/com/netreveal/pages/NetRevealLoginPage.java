package com.netreveal.pages;

import com.frameworkium.core.ui.pages.BasePage;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class NetRevealLoginPage extends BasePage<NetRevealLoginPage> {

    @FindBy(id = "username")
    private WebElement usernameField;

    @FindBy(id = "password")
    private WebElement passwordField;

    @FindBy(id = "loginButton")
    private WebElement loginButton;

    @FindBy(xpath = "/html/body/h1")
    private WebElement header;

    public static NetRevealLoginPage open(String website) {
        return new NetRevealLoginPage().get(website);
    }

    public String getHeader() {
        return header.getText();
    }

    public NetRevealHomePage loginToNetReveal(String login, String password) {
        usernameField.sendKeys(login);
        passwordField.sendKeys(password);
        loginButton.submit();
        return new NetRevealHomePage().get();
    }
}
