package com.netreveal.common.pages;

import com.frameworkium.core.ui.pages.BasePage;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.interactions.Actions;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.Select;

public abstract class AbstractNetRevealUserDetailPage extends BasePage<AbstractNetRevealUserDetailPage> {

    @FindBy(css = "#base_UserDetailRolestab")
    private WebElement rolesTab;

    @FindBy(id = "base_UserDetailRolesbase_UserGrantRole10_spanicon")
    private WebElement addNewRoleButton;

    @FindBy(css = "#base_UserGrantNewRole__ROLE_ID")
    private WebElement roleDropdown;

    @FindBy(css = "#base_UserGrantNewRole__DOMAIN_ID")
    private WebElement domainDropdown;

    @FindBy(css = "#base_UserGrantNewRole__ORGANIZATION_ID")
    private WebElement organizationDropdown;

    @FindBy(css = "#save")
    private WebElement grantButton;

    @FindBy(css = "#back")
    private WebElement backToUsersLabel;

    @FindBy(linkText = "Users")
    private WebElement usersLabel;

    protected void clickRolesTab() {
        Actions actions = new Actions(driver);
        actions.moveToElement(rolesTab).click().pause(5000).perform();
    }

    protected void goBackToUser() {
        Actions actions = new Actions(driver);
        actions.moveToElement(usersLabel).click().pause(5000).perform();
        usersLabel.click();
    }

    private void selectElementByVisibleText(WebElement elementDropdown, String value) {
        Select dropdown = new Select(elementDropdown);
        dropdown.selectByVisibleText(value);
    }

    protected void grantNewRole(String role, String domain, String organization) {
        addNewRoleButton.click();
        selectElementByVisibleText(roleDropdown, role);
        selectElementByVisibleText(domainDropdown, domain);
        selectElementByVisibleText(organizationDropdown, organization);
        grantButton.click();
    }

    public abstract AbstractNetRevealUserDetailPage goToRolesTab();

    public abstract AbstractNetRevealUserDetailPage grantRoles(String role, String domain, String organization);

    public abstract AbstractNetRevealUserPage goToUsers();
}