package com.netreveal.pages.menuItems.administration.authentication;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class UsersPage extends CommonNetRevealPage<UsersPage> {

    public static UsersPage initUserPage() {
        return new UsersPage().get();
    }

    @FindBy(xpath = "//input[contains(@id,'Users_Login')]")
    private WebElement searchUsersLoginTextbox;

    @FindBy(xpath = "//div[contains(@id,'processing')]")
    private WebElement interactiveListTableProcessing;

    @FindBy(xpath = "//td[contains(@class,'LOGIN')]//a")
    private WebElement existedUserByLogin;

    private void searchUserByLogin(String login) {
        waits.waitForElementToBeClickableAndClick(searchUsersLoginTextbox);
        searchUsersLoginTextbox.sendKeys(login);
        waits.waitForElementInvisibility(interactiveListTableProcessing);
        waits.waitForElementVisibility(existedUserByLogin);
    }

    public void findUser(String login) {
        searchUserByLogin(login);
    }

    public void findAndClickOnUser(String login) {
        searchUserByLogin(login);
        waits.waitForElementToBeClickableAndClick(existedUserByLogin);
    }
}
