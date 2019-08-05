package com.netreveal.pages.Alert;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.Select;

public class SearchEimUserToAssignAlertPage extends CommonNetRevealPage<SearchEimUserToAssignAlertPage> {
    public static SearchEimUserToAssignAlertPage initSearchEimUserToAssignAlertPage() {
        return new SearchEimUserToAssignAlertPage().get();
    }

    @FindBy(id = "EIM_searchEIMUser__GROUP_ID")
    private WebElement inGroup;

    @FindBy(id = "Search")
    private WebElement search;

    @FindBy(linkText = "Katarzyna Moszumanska")
    private WebElement firstUserOnList;

    private void selectElementByVisibleText(WebElement elementDropdown, String value) {
        new Select(elementDropdown).selectByVisibleText(value);
    }

    public void chooseUserGroup(String userGroup) {
        selectElementByVisibleText(inGroup, userGroup);
        waits.waitForElementToBeClickableAndClick(search);
    }

    public void chooseUser() {
        waits.waitForElementToBeClickableAndClick(firstUserOnList);
    }
}
