package com.netreveal.pages.menuItems.administration.authentication.groupSubpages;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public final class GroupDetailsPage extends CommonNetRevealPage<GroupDetailsPage> {

    @FindBy(xpath = "//a[contains(@id, 'Details')]")
    private WebElement detailsTab;
    @FindBy(xpath = "//a[contains(@id, 'GroupMembers')]")
    private WebElement groupMembersTab;
    @FindBy(xpath = "//a[contains(@id, 'GroupRoles')]")
    private WebElement rolesTab;
    @FindBy(xpath = "//a[contains(@id, 'EffectivePermissions')]")
    private WebElement effectivePermissionsTab;


    public static GroupDetailsPage initGroupDetailsPage() {
        return new GroupDetailsPage().get();
    }

    public void openDetailsTab() {
        detailsTab.click();
    }

    public void openGroupMembersTab() {
        groupMembersTab.click();
    }

    public void openRolesTab() {
        rolesTab.click();
    }

    public void openEffectivePermissionsTab() {
        effectivePermissionsTab.click();
    }

    public void navigateToSpecifiedTab(String tab) {
        switch (tab.toUpperCase()) {
            case "DETAILS" -> openDetailsTab();
            case "GROUP MEMBERS" -> openGroupMembersTab();
            case "ROLES" -> openRolesTab();
            case "EFFECTIVE PERMISSIONS" -> openEffectivePermissionsTab();
            default -> throw new IllegalArgumentException("Not expected argument found");
        }
    }
}

