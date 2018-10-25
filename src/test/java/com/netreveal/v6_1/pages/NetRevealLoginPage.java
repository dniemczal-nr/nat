package com.netreveal.v6_1.pages;

import com.frameworkium.core.ui.pages.BasePage;
import com.netreveal.v7_6.pages.NetRevealHomePage;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class NetRevealLoginPage extends BasePage<NetRevealLoginPage> {

    @FindBy(id = "username")
    private WebElement usernameField;

    @FindBy(id = "username2")
    private WebElement usernameField61;

    @FindBy(id = "password")
    private WebElement passwordField;

    @FindBy(id = "screenId")
    private WebElement loginButton;

    @FindBy(xpath = "/html/body/h1")
    private WebElement header;

    public static NetRevealLoginPage open(String website) {
        return new NetRevealLoginPage().get(website);
    }

    public String getHeader() {
        return getTitle();
    }

    public NetRevealHomePage loginToNetReveal(String login, String password) throws InterruptedException {
        usernameField.sendKeys(login);
        passwordField.sendKeys(password);
        loginButton.click();
        Thread.sleep(15000);
        return new NetRevealHomePage().get();
    }
}
