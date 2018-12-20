package com.netreveal.common.pages;

import com.frameworkium.core.ui.pages.BasePage;
import com.netreveal.common.support.Waits;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public abstract class AbstractUserPage extends BasePage<AbstractUserPage> {

    @FindBy(css = "#base_userSearchResults_interactiveListTable")
    private WebElement interactiveListTable;

    @FindBy(css = "#base_userSearchResults_interactiveListTable_base_Users_Login_RO_filterCell_0")
    private WebElement searchUsersLoginTextbox;

    @FindBy(css = "#base_userSearchResults_interactiveListTable_processing")
    private WebElement interactiveListTableProcessing;

    @FindBy(css = "#base_userSearchResults_interactiveListTable > tbody > tr:nth-child(1) > td.LOGIN.sorting_1 > a")
    private WebElement existedUserByLogin;

    private Waits waits = new Waits();

    protected void searchUserByLogin(String login) {
        waits.waitForElementVisibility(searchUsersLoginTextbox);
        searchUsersLoginTextbox.click();
        searchUsersLoginTextbox.sendKeys(login);
        waits.waitForElementInvisibility(interactiveListTableProcessing);
        waits.waitForElementVisibility(existedUserByLogin);
    }

    public abstract AbstractUserDetailPage findUser(String login);
}
