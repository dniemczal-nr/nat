package com.netreveal.pages.Alert;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class SearchEimUserToAssignAlertPage extends CommonNetRevealPage<SearchEimUserToAssignAlertPage> {
    public static SearchEimUserToAssignAlertPage initSearchEimUserToAssignAlertPage() {
        return new SearchEimUserToAssignAlertPage().get();
    }

    @FindBy(id = "EIM_searchEIMUser__GROUP_ID")
    private WebElement inGroup;

    @FindBy(id = "Search")
    private WebElement search;

    @FindBy(linkText = "admin lastname")
    private WebElement firstUserOnList;

    public void chooseUserGroup(String userGroup) {
        utils.selectElementByVisibleText(inGroup, userGroup);
        waits.waitForElementToBeClickableAndClick(search);
    }

    public void chooseUser() {
        waits.waitForElementToBeClickableAndClick(firstUserOnList);
    }

}
