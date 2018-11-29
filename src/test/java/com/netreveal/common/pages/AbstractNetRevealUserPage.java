package com.netreveal.common.pages;

import com.frameworkium.core.ui.pages.BasePage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.ExpectedConditions;
import org.openqa.selenium.support.ui.WebDriverWait;

public abstract class AbstractNetRevealUserPage extends BasePage<AbstractNetRevealUserPage> {

    private static final String BASE_USERS_LOGIN_RO_FILTER_CELL_0
            = "#base_userSearchResults_interactiveListTable_base_Users_Login_RO_filterCell_0";
    private static final String TBODY_TR_NTH_CHILD_1_TD_LOGIN_SORTING_1_A
            = "#base_userSearchResults_interactiveListTable > tbody > tr:nth-child(1) > td.LOGIN.sorting_1 > a";
    private static final String PROCESSING = "#base_userSearchResults_interactiveListTable_processing";
    private static final String INTERACTIVE_LIST_TABLE = "#base_userSearchResults_interactiveListTable";

    @FindBy(css = INTERACTIVE_LIST_TABLE)
    private WebElement interactiveListTable;

    @FindBy(css = BASE_USERS_LOGIN_RO_FILTER_CELL_0)
    private WebElement searchUsersLoginTextbox;

    @FindBy(css = PROCESSING)
    private WebElement interactiveListTableProcessing;

    @FindBy(css = TBODY_TR_NTH_CHILD_1_TD_LOGIN_SORTING_1_A)
    private WebElement existedUserByLogin;

    private WebElement waitForElementVisibility(By locator) {
        return new WebDriverWait(driver, 30)
                .until(ExpectedConditions.presenceOfElementLocated(locator));
    }

    private void waitForElementInvisibility(WebElement element) {
        new WebDriverWait(driver, 30).until(ExpectedConditions.invisibilityOf(element));
    }

    protected void searchUserByLogin(String login) {
        searchUsersLoginTextbox = waitForElementVisibility(By.cssSelector(BASE_USERS_LOGIN_RO_FILTER_CELL_0));
        searchUsersLoginTextbox.sendKeys(login);
        waitForElementInvisibility(interactiveListTableProcessing);
        waitForElementVisibility(By.cssSelector(TBODY_TR_NTH_CHILD_1_TD_LOGIN_SORTING_1_A));
    }

    public abstract AbstractNetRevealUserDetailPage findUser(String login);
}
