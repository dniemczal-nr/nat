package com.netreveal.pages.other;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class SearchUserPage extends CommonNetRevealPage<SearchUserPage> {
    public static SearchUserPage initSearchUserPage() {
        return new SearchUserPage().get();
    }

    @FindBy(id = "F_EIM_searchUserSingleAction__F_EIM_searchUserSingle_userName")
    private WebElement nameTextInput;

    @FindBy(id = "Search_spanicon")
    private WebElement searchButton;

    @FindBy(xpath = "//table[@id=\"F_EIM_MatchingUserResults_listTable\"]/tbody")
    private WebElement matchingUsersTabBody;

    public void searchForAndSelectTheUser(String user) {
        waits.waitForElementVisibility(nameTextInput);
        if (user.length() > 32) {
            nameTextInput.sendKeys(user.substring(0, 30) + "*");
        } else {
            nameTextInput.sendKeys(user);
        }
        waits.waitForElementToBeClickableAndClick(searchButton);
        waits.waitForElementVisibility(matchingUsersTabBody);
        waits.waitForElementToBeClickableAndClick(
                matchingUsersTabBody.findElement(By.linkText(user)));
    }
}
