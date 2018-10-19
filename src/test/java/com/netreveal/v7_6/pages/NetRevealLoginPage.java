package com.netreveal.v7_6.pages;

import com.frameworkium.core.ui.pages.BasePage;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindAll;
import org.openqa.selenium.support.FindBy;

public class NetRevealLoginPage extends BasePage<NetRevealLoginPage> {

    @FindBy(id = "username")
    private WebElement usernameField;

    @FindBy(id = "username2")
    private WebElement usernameField61;

    @FindBy(id = "password")
    private WebElement passwordField;

    @FindAll({
            @FindBy(id = "loginButton"),
            @FindBy(id = "screenId")
    })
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
        loginButton.click();
        return new NetRevealHomePage().get();
    }
}
