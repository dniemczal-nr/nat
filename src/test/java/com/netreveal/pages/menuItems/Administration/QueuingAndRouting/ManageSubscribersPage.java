package com.netreveal.pages.menuItems.Administration.QueuingAndRouting;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.User;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.List;

public class ManageSubscribersPage extends CommonNetRevealPage<ManageSubscribersPage> {
    public static ManageSubscribersPage initManageSubscribersPage() {
        return new ManageSubscribersPage().get();
    }

    @FindBy(id = "wqr_search_for_users_section__wqr_user_name_field")
    private WebElement userNameField;

    @FindBy(id = "Search_spanicon")
    private WebElement searchButton;

    public void searchForUser(String userName) {
        waits.waitForElementToBeClickable(userNameField);
        userNameField.sendKeys(userName);
        clickSearchButton();
    }

    private void clickSearchButton() {
        waits.waitForElementToBeClickableAndClick(searchButton);
    }

    public void subscribeUserToQueues(String userName) {
        List<String> queuesList = User.queuesList(userName);
        for each ....
    }
}
}
