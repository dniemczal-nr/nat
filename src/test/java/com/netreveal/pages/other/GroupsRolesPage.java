package com.netreveal.pages.other;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class GroupsRolesPage extends CommonNetRevealPage<GroupsRolesPage> {
    public static GroupsRolesPage initGroupRolesPage() {
        return new GroupsRolesPage().get();
    }

    //table[contains(@id,\'base_GroupRoles_interactiveListTable\')]
    @FindBy(xpath = "//*[contains(@id,\'base_GroupRoles_interactiveListTable_processing\')]")
    private WebElement interactiveListTableProcessing;

    @FindBy(xpath = "//*[contains(@id,\'base_GroupRoles_interactiveListTable_base_GroupRoleGrant"
            + "_RoleName_filterCell_0\')]")
    private WebElement searchRoleTextbox;

    @FindBy(xpath = "//*[contains(@id,\'base_GroupRoles_interactiveListTable\')]//tbody//td[contains(@class,"
            + "\'ROLE_NAME\')]")
    private WebElement existedGroupByGroupName;

    @FindBy(xpath = "//*[contains(@id,\'base_GroupRoles_interactiveListTable\')]")
    private WebElement interactiveListTable;

    public GroupsRolesPage findRole(String roleName) {
        searchForRoleByRoleName(roleName);
        return new GroupsRolesPage().get();
    }

    private void searchForRoleByRoleName(String roleName) {
        waits.waitForElementToBeClickableAndClick(searchRoleTextbox);
        searchRoleTextbox.sendKeys(roleName);
        waits.waitForElementInvisibility(interactiveListTableProcessing);
        waits.waitForElementVisibility(existedGroupByGroupName);
    }
}
