package com.netreveal.pages.menuItems.administration;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class GroupsPage extends CommonNetRevealPage<GroupsPage> {

    @FindBy(xpath = "//table[contains(@id, \"base_GroupList_interactiveListTable\")]")
    private WebElement groupsTable;

    @FindBy(xpath = "//input[contains(@id, \"base_GroupList_interactiveListTable_base_GroupName_filterCell\")]")
    private WebElement groupNameTextbox;

    @FindBy(xpath = "//table[@id=\"base_GroupList_interactiveListTable\"]/tbody/tr[1]/td[contains(@class, \"NAME\")]/a")
    private WebElement firstGroupNameOnGroupsList;

    public static GroupsPage initGroupsPage() {
        return new GroupsPage().get();
    }

    public void selectFirstGroupFromGroupsList() {
        utils.waitForTableProcessingToFinish();
        waits.waitForElementToBeClickableAndClick(firstGroupNameOnGroupsList);
    }

    public void selectGroupWithName(String groupName) {
        utils.waitForTableProcessingToFinish();
        waits.waitForElementToBeClickable(groupNameTextbox);
        utils.fillTextField(groupNameTextbox, groupName);
        utils.waitForTableProcessingToFinish();
        groupsTable.findElement(By.xpath("//td[contains(@class, \"NAME\")]/a[text()=\"" + groupName + "\"]")).click();
    }
}
