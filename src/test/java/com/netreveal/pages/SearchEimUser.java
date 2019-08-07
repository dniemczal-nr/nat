package com.netreveal.pages;

import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class SearchEimUser extends CommonNetRevealPage<SearchEimUser> {

    public static SearchEimUser initSearchEimUser() {
        return new SearchEimUser().get();
    }

    @FindBy(id = "EIM_searchEIMUser__EIM_searchEIMUser_userName")
    private WebElement searchUserName;

    @FindBy(id = "Search_spanicon")
    private WebElement searchButton;

    @FindBy(id = "EIM_MatchingUserResults_listTable_processing")
    private WebElement matchingUsersTableLoading;

    @FindBy(id = "EIM_MatchingUserResults_listTable")
    private WebElement matchingUsersTable;

    @FindBy(id = "EIM_ReasonAndCommentEdit__EIM_Comment")
    private WebElement mandatoryCommentField;

    @FindBy(id = "Save")
    private WebElement saveButton;

    private void clickSearchButton() {
        waits.waitForElementToBeClickable(searchButton);
        searchButton.click();
    }

    public void clickSaveButton() {
        waits.waitForElementToBeClickable(saveButton);
        saveButton.click();
    }

    public void searchByUserName(String userName) {
        waits.waitForElementVisibility(searchUserName);
        searchUserName.clear();
        searchUserName.sendKeys(userName);
        clickSearchButton();
    }

    public void chooseUserToAssignAlert(String userName) {
        WebElement user = driver.findElement(By.linkText(userName));
        waits.waitForElementToBeClickable(user);
        user.click();
    }

    public void insertMandatoryComment() {
        waits.waitForElementVisibility(mandatoryCommentField);
        mandatoryCommentField.clear();
        mandatoryCommentField.sendKeys("a");
        clickSaveButton();
    }

}
