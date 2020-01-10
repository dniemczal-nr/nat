package com.netreveal.pages.other;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class SearchUserPage extends CommonNetRevealPage<SearchUserPage> {
    public static SearchUserPage initSearchUserPage() {
        return new SearchUserPage().get();
    }

    @FindBy(xpath = "//input[contains(@id,'search') and contains(@id,'User') and contains(@id,'userName')]")
    private WebElement nameTextInput;

    @FindBy(id = "Search_spanicon")
    private WebElement searchButton;

    @FindBy(xpath = "//table[contains(@id,\"Results\") and contains(@id,'listTable')]/tbody")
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
