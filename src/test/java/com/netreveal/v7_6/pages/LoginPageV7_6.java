package com.netreveal.v7_6.pages;

import com.netreveal.common.pages.AbstractHomePage;
import com.netreveal.common.pages.AbstractLoginPage;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class LoginPageV7_6 extends AbstractLoginPage {

    @FindBy(id = "loginButton")
    private WebElement loginButton;

    @FindBy(xpath = "/html/body/h1")
    private WebElement loginFormTitle;

    @Override
    public AbstractLoginPage open(String website) {
        return new LoginPageV7_6().get(website);
    }

    @Override
    public String getLoginFormTitle() {
        return loginFormTitle.getText();
    }

    @Override
    public AbstractHomePage loginToNetReveal(String username, String password) {
        super.fillUsernameAndPassword(username, password);
        loginButton.click();
        return new HomePageV7_6().get();
    }
}
