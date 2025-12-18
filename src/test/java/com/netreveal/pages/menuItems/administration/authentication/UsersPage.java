package com.netreveal.pages.menuItems.administration.authentication;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.pages.UserDetailPage;
import org.openqa.selenium.By;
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

    @FindBy(xpath = "//a[contains(@title,'Create User')]")
    private WebElement createUserButton;

    public void searchUserByLogin(String login) {
        waits.waitForElementToBeClickableAndClick(searchUsersLoginTextbox);
        searchUsersLoginTextbox.clear();
        searchUsersLoginTextbox.sendKeys(login);
        waits.waitForProcessingToFinish(processingTable);
    }

    public boolean doesUserExist(String login) {
        By userLink = By.xpath("//a[contains(@title,'Login: " + login + "')]");
        boolean result = false;
        int i = 5;
        while (i > 0) {
            waits.waitForSeconds(1);
            result = utils.isElementPresent(userLink);
            i--;
        }
        if (result) {
            logger.info("Login: " + login + " is visible.");
        } else {
            logger.warn("Login: " + login + " is NOT visible.");
        }
        return result;
    }

    public void clickCreateUser() {
        createUserButton.click();
    }

    public UserDetailPage findUser(String login) {
        searchUserByLogin(login);
        return new UserDetailPage().get();
    }
}
