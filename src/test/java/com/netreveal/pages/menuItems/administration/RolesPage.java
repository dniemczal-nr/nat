package com.netreveal.pages.menuItems.administration;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.UserRole;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class RolesPage extends CommonNetRevealPage<RolesPage> {
    @FindBy(xpath = "//span[contains(@id, 'RoleCreate')]//img")
    private WebElement createRoleButton;
    @FindBy(xpath = "//div[@id='screenPopupContainer']")
    private WebElement createRolePopUp;
    @FindBy(xpath = "//div[contains(@id,'Popup')]//input[contains(@id, 'RoleName')]")
    private WebElement createRoleName;
    @FindBy(xpath = "//div[contains(@id,'Popup')]//textarea[contains(@id, 'RoleDescription')]")
    private WebElement createRoleDescription;
    @FindBy(xpath = "//div[contains(@id,'Popup')]//span[contains(@id, 'save')]")
    private WebElement createButton;
    @FindBy(xpath = "//table[contains(@id,'RoleList')]")
    private WebElement rolesTable;

    public static RolesPage initRolesPage() {
        return new RolesPage().get();
    }

    public void clickCreateRoleButton() {
        waits.waitForElementToBeClickableAndClick(createRoleButton);
    }

    public void fillCreateNewRolePopUp(UserRole userRole) {
        waits.waitForElementVisibility(createRolePopUp);
        createRoleName.sendKeys(userRole.getName());
        createRoleDescription.sendKeys(userRole.getDescription());
        createButton.click();
    }

    public void openRoleByName(String name) {
        waits.waitForElementVisibility(rolesTable);
        driver.findElement(By.xpath("//td[contains(@class, 'NAME')]//a[text()='" + name + "']")).click();
    }

    public boolean isRoleDisabled(String roleName) {
        return true;
    }
}
