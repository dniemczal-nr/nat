package com.netreveal.pages;

import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class SearchEimUserPage extends CommonNetRevealPage<SearchEimUserPage> {

    @FindBy(xpath = "//input[contains(@id, \"searchEIMUser_userName\")]")
    private WebElement searchUserName;

    @FindBy(id = "Search_spanicon")
    private WebElement searchButton;

    @FindBy(id = "EIM_MatchingUserResults_listTable_processing")
    private WebElement matchingUsersTableLoading;

    @FindBy(xpath = "//a[contains(text(), 'Matching Users')]")
    private WebElement matchingUsersTable;

    @FindBy(id = "EIM_ReasonAndCommentEdit__EIM_Comment")
    private WebElement mandatoryCommentField;

    @FindBy(xpath = "//span[@id=\"Save_spanicon\"]")
    private WebElement saveButton;

    public static SearchEimUserPage initSearchEimUser() {
        return new SearchEimUserPage().get();
    }

    private void clickSearchButton() {
        waits.waitForElementToBeClickableAndClick(searchButton);
    }

    public void clickSaveButton() {
        waits.waitForElementToBeClickableAndClick(saveButton);
    }

    public void searchByUserName(String userName) {
        waits.waitForElementVisibility(searchUserName);
        searchUserName.clear();
        searchUserName.sendKeys(userName);
        clickSearchButton();
    }

    public void chooseUserToAssignAlert(String userName) {
        waits.waitForElementVisibility(matchingUsersTable);
        WebElement user = driver.findElement(By.linkText(userName));
        waits.waitForElementToBeClickableAndClick(user);
    }

    public void chooseFirstMatchedUser() {
        waits.waitForElementToBeClickableAndClick(By.xpath("//td[contains(@class, 'UserName')"
                + " or contains(@class, 'userName')][1]/a"));
    }

    public void insertMandatoryComment() {
        waits.waitForElementVisibility(mandatoryCommentField);
        mandatoryCommentField.clear();
        mandatoryCommentField.sendKeys("AutoTest");
    }
}