package com.netreveal.pages.menuItems.administration;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class GroupsPage extends CommonNetRevealPage<GroupsPage> {

    @FindBy(xpath = "//table[@id=\"base_GroupList_interactiveListTable\"]/tbody/tr[1]/td[contains(@class, \"NAME\")]/a")
    private WebElement firstGroupNameOnGroupsList;

    public static GroupsPage initGroupsPage() {
        return new GroupsPage().get();
    }

    public void selectFirstGroupFromGroupsList() {
        utils.waitForTableProcessingToFinish();
        waits.waitForElementToBeClickableAndClick(firstGroupNameOnGroupsList);
    }
}
