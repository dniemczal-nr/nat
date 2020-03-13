package com.netreveal.pages.menuItems.Administration.Authentication;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.pages.other.GroupsDetailsPage;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class GroupsPage extends CommonNetRevealPage<GroupsPage> {
    public static GroupsPage initGroupsPage() {
        return new GroupsPage().get();
    }

    @FindBy(xpath = "//input[contains(@id,\'base_GroupList_interactiveListTable_base_GroupName_filterCell_0\')]")
    private WebElement searchGroupTextbox;

    @FindBy(xpath = "//div[contains(@id,\'base_GroupList_interactiveListTable_processing\')]")
    private WebElement interactiveListTableProcessing;

    @FindBy(xpath = "//div[contains(@id,\'base_GroupList_interactiveListTable\')]"
            + "//tbody//td[contains(@class,\'NAME\')]//a")
    private WebElement existedGroupByGroupName;

    public void searchGroupByGroupName(String groupName) {
        waits.waitForElementToBeClickableAndClick(searchGroupTextbox);
        searchGroupTextbox.sendKeys(groupName);
        waits.waitForElementInvisibility(interactiveListTableProcessing);
        waits.waitForElementVisibility(existedGroupByGroupName);
    }

    public void findGroup(String groupName) {
        searchGroupByGroupName(groupName);
    }

    public void findAndClickGroup(String groupName) {
        searchGroupByGroupName(groupName);
        waits.waitForElementToBeClickableAndClick(existedGroupByGroupName);
    }

}
