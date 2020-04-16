package com.netreveal.pages.menuItems.administration.authentication;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class UserListPage extends CommonNetRevealPage<UserListPage> {
    public static UserListPage initUserListPage() {
        return new UserListPage().get();
    }

    @FindBy(xpath = "//input[@title = 'Login']")
    private WebElement login;

    public void searchAndEnterUserDetails(String username) {
        waits.waitForElementToBeClickable(login);
        login.clear();
        login.sendKeys(username);
        By loginHyperlink = By.xpath(
                "//td[contains(concat(' ',normalize-space(@class),' '),'LOGIN')]/a[text() = '"
                        + username.toLowerCase() + "']");
        waits.waitForElementToBeClickableAndClick(loginHyperlink);
    }
}
