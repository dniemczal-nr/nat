package com.netreveal.pages.menuItems.Administration.Authentication;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.pages.other.UserDetailsPage;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class UsersPage extends CommonNetRevealPage<UsersPage> {

    public static UsersPage initUserPage() {
        return new UsersPage().get();
    }

    @FindBy(xpath = "//*[contains(@id,\'base_userSearchResults_interactiveListTable\')]")
    private WebElement interactiveListTable;

    @FindBy(xpath = "//*[contains(@id,\'base_userSearchResults_interactiveListTable_base"
            + "_Users_Login_RO_filterCell_0\')]")
    private WebElement searchUsersLoginTextbox;

    @FindBy(xpath = "//*[contains(@id,\'base_userSearchResults_interactiveListTable_processing\')]")
    private WebElement interactiveListTableProcessing;

    @FindBy(xpath = "//*[contains(@id,\'base_userSearchResults_interactiveListTable\')]"
            + "//tbody//td[contains(@class,\'LOGIN\')]//a")
    private WebElement existedUserByLogin;

    private void searchUserByLogin(String login) {
        waits.waitForElementToBeClickableAndClick(searchUsersLoginTextbox);
        searchUsersLoginTextbox.sendKeys(login);
        waits.waitForElementInvisibility(interactiveListTableProcessing);
        waits.waitForElementVisibility(existedUserByLogin);
    }

    public UserDetailsPage findUser(String login) {
        searchUserByLogin(login);
        return new UserDetailsPage().get();
    }

    public UserDetailsPage findAndClickOnUser(String login) {
        searchUserByLogin(login);
        waits.waitForElementToBeClickableAndClick(existedUserByLogin);
        return new UserDetailsPage().get();
    }
}
