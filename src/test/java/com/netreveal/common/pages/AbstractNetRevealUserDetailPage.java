package com.netreveal.common.pages;

import com.frameworkium.core.ui.pages.BasePage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.ExpectedConditions;
import org.openqa.selenium.support.ui.Select;
import org.openqa.selenium.support.ui.WebDriverWait;

public abstract class AbstractNetRevealUserDetailPage extends BasePage<AbstractNetRevealUserDetailPage> {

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

    @FindBy(css = "#back")
    private WebElement backToUsersLabel;

    @FindBy(id = "39017_spanicon")
    private WebElement usersLabel;

    @FindBy(css = "#base_UserDetailRoles_interactiveListTable_wrapper")
    private WebElement interactiveListTable;

    private void waitForElementVisibility(By locator) {
        new WebDriverWait(driver, 20)
                .until(ExpectedConditions.presenceOfElementLocated(locator));
    }

    private void selectElementByVisibleText(WebElement elementDropdown, String value) {
        Select dropdown = new Select(elementDropdown);
        dropdown.selectByVisibleText(value);
    }

    protected void clickOnUsersLabel() {
        usersLabel.click();
    }

    public void goToRolesTab() {
        rolesTab.click();
    }

    public void grantRole(String role, String domain, String organization) {
        waitForElementVisibility(By.cssSelector(LIST_TABLE_WRAPPER));
        addNewRoleButton.click();
        selectElementByVisibleText(roleDropdown, role);
        selectElementByVisibleText(domainDropdown, domain);
        selectElementByVisibleText(organizationDropdown, organization);
        grantButton.click();
        waitForElementVisibility(By.cssSelector(LIST_TABLE_WRAPPER));
    }

    public abstract AbstractNetRevealUserPage goToUsers();
}