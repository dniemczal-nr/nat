package com.evoCTB.pages;

import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.Select;

public class UserDetailPage extends CommonEvoCTBPage<UserDetailPage> {

    public static UserDetailPage initUserDetailPage() {
        return new UserDetailPage().get();
    }

    @FindBy(css = "#base_UserDetailRolestab")
    private WebElement rolesTab;

    @FindBy(css = "#base_UserDetailRolesbase_UserGrantRole10_spanicon")
    private WebElement addNewRoleButton;

    @FindBy(css = "#base_UserGrantNewRole__ROLE_ID")
    private WebElement roleDropdown;

    @FindBy(css = "#base_UserGrantNewRole__DOMAIN_ID")
    private WebElement domainDropdown;

    @FindBy(css = "#base_UserGrantNewRole__ORGANIZATION_ID")
    private WebElement organizationDropdown;

    @FindBy(css = "#save")
    private WebElement grantButton;

    private void selectElementByVisibleText(WebElement elementDropdown, String value) {
        new Select(elementDropdown).selectByVisibleText(value);
    }

    public void goToRolesTab() {
        waits.waitForElementToBeClickableAndClick(rolesTab);
    }

}