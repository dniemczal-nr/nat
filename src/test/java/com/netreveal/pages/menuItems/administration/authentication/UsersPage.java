package com.netreveal.pages.menuItems.administration.authentication;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class UsersPage extends CommonNetRevealPage<UsersPage> {

    public static UsersPage initUserPage() {
        return new UsersPage().get();
    }

    @FindBy(xpath = "//input[contains(@id,\'base_userSearchResults_interactiveListTable_base"
            + "_Users_Login_RO_filterCell_0\')]")
    private WebElement searchUsersLoginTextbox;
    //todo simplify

    @FindBy(xpath = "//div[contains(@id,\'base_userSearchResults_interactiveListTable_processing\')]")
    private WebElement interactiveListTableProcessing;
    //todo simplify

    @FindBy(xpath = "//div[contains(@id,\'base_userSearchResults_interactiveListTable\')]"
            + "//tbody//td[contains(@class,\'LOGIN\')]//a")
    private WebElement existedUserByLogin;
    // todo simplify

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
