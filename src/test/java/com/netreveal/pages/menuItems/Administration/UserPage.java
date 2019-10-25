package com.netreveal.pages.menuItems.Administration;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.pages.UserDetailPage;
import com.netreveal.support.Waits;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class UserPage extends CommonNetRevealPage<UserPage> {

    public static UserPage initUserPage() {
        return new UserPage().get();
    }

    @FindBy(id = "base_userSearchResults_interactiveListTable_wrapper")
    private WebElement interactiveListTable;

    @FindBy(id = "base_userSearchResults_interactiveListTable_base_Users_Login_RO_filterCell")
    private WebElement searchUsersLoginTextbox;

    @FindBy(id = "base_userSearchResults_interactiveListTable_processing")
    private WebElement interactiveListTableProcessing;

    @FindBy(id = "//table[@id=\"base_userSearchResults_interactiveListTable\"]/tbody/tr[1]/td[contains(@class,"
            + " 'LOGIN')]/a")
    private WebElement existedUserByLogin;

    private Waits waits = new Waits();

    private void searchUserByLogin(String login) {
        waits.waitForElementToBeClickableAndClick(searchUsersLoginTextbox);
        searchUsersLoginTextbox.sendKeys(login);
        waits.waitForElementInvisibility(interactiveListTableProcessing);
        waits.waitForElementVisibility(existedUserByLogin);
    }

    public UserDetailPage findUser(String login) {
        searchUserByLogin(login);
        return (UserDetailPage) new UserDetailPage().get();
    }
}
