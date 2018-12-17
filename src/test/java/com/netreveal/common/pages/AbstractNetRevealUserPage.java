package com.netreveal.common.pages;

import com.frameworkium.core.ui.pages.BasePage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.ExpectedConditions;
import org.openqa.selenium.support.ui.WebDriverWait;

public abstract class AbstractNetRevealUserPage extends BasePage<AbstractNetRevealUserPage> {

    @FindBy(css = "#base_userSearchResults_interactiveListTable")
    private WebElement interactiveListTable;

    @FindBy(css = "#base_userSearchResults_interactiveListTable_base_Users_Login_RO_filterCell_0")
    private WebElement searchUsersLoginTextbox;

    @FindBy(css = "#base_userSearchResults_interactiveListTable_processing")
    private WebElement interactiveListTableProcessing;

    @FindBy(css = "#base_userSearchResults_interactiveListTable > tbody > tr:nth-child(1) > td.LOGIN.sorting_1 > a")
    private WebElement existedUserByLogin;

    private WebElement waitForElementVisibility(By locator) {
        return new WebDriverWait(driver, 90)
                .until(ExpectedConditions.presenceOfElementLocated(locator));
    }

    private void waitForElementInvisibility(WebElement element) {
        new WebDriverWait(driver, 90).until(ExpectedConditions.invisibilityOf(element));
    }

    protected void searchUserByLogin(String login) {
        searchUsersLoginTextbox = waitForElementVisibility(By
                .cssSelector("#base_userSearchResults_interactiveListTable_base_Users_Login_RO_filterCell_0"));
        searchUsersLoginTextbox.clear();
        searchUsersLoginTextbox.sendKeys(login);
        waitForElementInvisibility(interactiveListTableProcessing);
        waitForElementVisibility(By.cssSelector("#base_userSearchResults_interactiveListTable > "
                + "tbody > tr:nth-child(1) > td.LOGIN.sorting_1 > a"));
    }

    public abstract AbstractNetRevealUserDetailPage findUser(String login);
}
