package com.netreveal.pages.menuItems.Administration.Authentication;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.pages.UserDetailPage;
import com.netreveal.support.Waits;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class UsersPage extends CommonNetRevealPage<UsersPage> {

    public static UsersPage initUserPage() {
        return new UsersPage().get();
    }

    @FindBy(css = "#base_userSearchResults_interactiveListTable")
    private WebElement interactiveListTable;

    @FindBy(css = "#base_userSearchResults_interactiveListTable_base_Users_Login_RO_filterCell_0")
    private WebElement searchUsersLoginTextbox;

    @FindBy(css = "#base_userSearchResults_interactiveListTable_processing")
    private WebElement interactiveListTableProcessing;

    @FindBy(css = "#base_userSearchResults_interactiveListTable > tbody > tr:nth-child(1) > td.LOGIN.sorting_1 > a")
    private WebElement existedUserByLogin;

    private Waits waits = new Waits();

    private void searchUserByLogin(String login) {
        waits.waitForElementToBeClickable(searchUsersLoginTextbox);
        searchUsersLoginTextbox.click();
        searchUsersLoginTextbox.sendKeys(login);
        waits.waitForElementInvisibility(interactiveListTableProcessing);
        waits.waitForElementVisibility(existedUserByLogin);
    }

    public UserDetailPage findUser(String login) {
        searchUserByLogin(login);
        return (UserDetailPage) new UserDetailPage().get();
    }
}
