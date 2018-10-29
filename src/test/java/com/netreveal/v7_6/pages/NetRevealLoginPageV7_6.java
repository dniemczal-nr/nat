package com.netreveal.v7_6.pages;

import com.netreveal.common.pages.AbstractNetRevealHomePage;
import com.netreveal.common.pages.AbstractNetRevealLoginPage;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class NetRevealLoginPageV7_6 extends AbstractNetRevealLoginPage {

    @FindBy(id = "loginButton")
    private WebElement loginButton;

    @FindBy(xpath = "/html/body/h1")
    private WebElement loginFormTitle;

    @Override
    public AbstractNetRevealLoginPage open(String website) {
        return new NetRevealLoginPageV7_6().get(website);
    }

    @Override
    public String getLoginFormTitle() {
        return loginFormTitle.getText();
    }

    @Override
    public AbstractNetRevealHomePage loginToNetReveal(String username, String password) {
        super.fillUsernameAndPassword(username, password);
        loginButton.click();
        return new NetRevealHomePageV7_6().get();
    }


}
