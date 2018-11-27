package com.netreveal.common.pages;

import com.frameworkium.core.ui.pages.BasePage;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.interactions.Actions;
import org.openqa.selenium.support.FindBy;

public abstract class AbstractNetRevealUserPage extends BasePage<AbstractNetRevealUserPage> {

    @FindBy(id = "base_userSearchResults_interactiveListTable")
    private WebElement interactiveListTable;

    @FindBy(css = "#base_userSearchResults_interactiveListTable_base_Users_Login_RO_filterCell_0")
    private WebElement searchUsersLoginTextbox;

    @FindBy(css = "#base_userSearchResults_interactiveListTable > tbody > tr:nth-child(1) > td.LOGIN.sorting_1 > a")
    private WebElement existedUserByLogin;

    @FindBy(id = "base_userSearchResults_interactiveListTable_processing")
    private WebElement processingLabel;

    protected void searchUserByLogin(String login) {
        searchUsersLoginTextbox.sendKeys(login);
        Actions actions = new Actions(driver);
        actions.moveToElement(searchUsersLoginTextbox).pause(8000).perform();
        existedUserByLogin.click();
    }

    public abstract AbstractNetRevealUserDetailPage findUser(String login);
}
