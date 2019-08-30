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

    @FindBy(xpath = "//td[@class='cell_EIM_AlertUserNameResults']//descendant::a[1]")
    private WebElement firstUserOnList;

    public void chooseUserGroup(String userGroup) {
        utils.selectElementByVisibleText(inGroup, userGroup);
        waits.waitForElementToBeClickableAndClick(search);
    }

    public void chooseUser() {
        waits.waitForElementToBeClickableAndClick(firstUserOnList);
    }

}