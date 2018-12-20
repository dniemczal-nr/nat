package com.netreveal.v6_1.pages;

import com.netreveal.common.pages.AbstractHomePage;
import com.netreveal.common.pages.AbstractLoginPage;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.ExpectedConditions;
import org.openqa.selenium.support.ui.WebDriverWait;

public class LoginPageV6_1 extends AbstractLoginPage {

    @FindBy(id = "screenId")
    private WebElement loginButton;

    @FindBy(id = "content")
    private WebElement loginFormTitle;

    @Override
    public AbstractLoginPage open(String website) {
        return new LoginPageV6_1().get(website);
    }

    private void waitForElementVisibility(WebElement element) {
        new WebDriverWait(driver, 30)
                .until(ExpectedConditions.visibilityOf(element));
    }

    @Override
    public AbstractHomePage loginToNetReveal(String username, String password) {
        waitForElementVisibility(loginFormTitle);
        super.fillUsernameAndPassword(username, password);
        loginButton.click();
        return new HomePageV6_1().get();
    }

    @Override
    public String getLoginFormTitle() {
        return loginFormTitle.getText();
    }

}
