package com.netreveal.v6_1.pages;

import com.netreveal.common.pages.AbstractNetRevealHomePage;
import com.netreveal.common.pages.AbstractNetRevealLoginPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.ExpectedConditions;
import org.openqa.selenium.support.ui.WebDriverWait;

public class NetRevealLoginPageV6_1 extends AbstractNetRevealLoginPage {

    @FindBy(id = "screenId")
    private WebElement loginButton;

    @FindBy(id = "content")
    private WebElement loginFormTitle;

    @Override
    public AbstractNetRevealLoginPage open(String website) {
        return new NetRevealLoginPageV6_1().get(website);
    }

    private void waitForElementVisibility(WebElement element) {
        new WebDriverWait(driver, 30)
                .until(ExpectedConditions.visibilityOf(element));
    }

    @Override
    public AbstractNetRevealHomePage loginToNetReveal(String username, String password) {
        waitForElementVisibility(loginFormTitle);
        super.fillUsernameAndPassword(username, password);
        loginButton.click();
        return new NetRevealHomePageV6_1().get();
    }

    @Override
    public String getLoginFormTitle() {
        return loginFormTitle.getText();
    }

}
