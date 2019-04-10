package com.netreveal.pages;

import com.netreveal.support.Waits;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.Select;

public class UserDetailPage extends CommonNetRevealPage<UserDetailPage> {

    public static UserDetailPage initUserDetailPage() {
        return new UserDetailPage().get();
    }

    private static final String LIST_TABLE_WRAPPER = "#base_UserDetailRoles_interactiveListTable_wrapper";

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

    private Waits waits = new Waits();

    private void selectElementByVisibleText(WebElement elementDropdown, String value) {
        Select dropdown = new Select(elementDropdown);
        dropdown.selectByVisibleText(value);
    }

    public void goToRolesTab() {
        waits.waitForElementToBeClickable(rolesTab);
        rolesTab.click();
    }

    public void grantRole(String role, String domain, String organization) {
        waits.waitForElementVisibility(By.cssSelector(LIST_TABLE_WRAPPER));
        waits.waitForElementToBeClickable(addNewRoleButton);
        addNewRoleButton.click();
        waits.waitForElementVisibility(roleDropdown);
        selectElementByVisibleText(roleDropdown, role);
        selectElementByVisibleText(domainDropdown, domain);
        selectElementByVisibleText(organizationDropdown, organization);
        waits.waitForElementToBeClickable(grantButton);
        grantButton.click();
        waits.waitForElementVisibility(By.cssSelector(LIST_TABLE_WRAPPER));
    }
}