package com.netreveal.pages.menuItems.administration;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.pages.UserRole;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;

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

    @FindBy(xpath = "//table[contains(@id,'RoleList')]//tbody")
    private WebElement rolesTableBody;

    @FindBy(xpath = "//table[contains(@class, 'dataTable')]//thead[2]")
    private WebElement rolesTableHead;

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
        waits.waitForElementVisibility(rolesTableBody);
        driver.findElement(By.xpath("//td[contains(@class, 'NAME')]//a[text()='" + name + "']")).click();
    }

    public boolean isRoleDisabled(String roleName) {
        waits.waitForElementVisibility(rolesTableBody);
        waits.waitForElementVisibility(rolesTableHead);
        List<Map<String, String>> allRoles = utils.getMapsFromTable(rolesTableBody, rolesTableHead);
        return allRoles.stream().anyMatch(row -> row.get("Name").equals(roleName) && row.get("Disabled").equals("Y"));
    }

    public boolean isRoleEnabled(String roleName) {
        waits.waitForElementVisibility(rolesTableBody);
        waits.waitForElementVisibility(rolesTableHead);
        List<Map<String, String>> allRoles = utils.getMapsFromTable(rolesTableBody, rolesTableHead);
        return allRoles.stream().anyMatch(row -> row.get("Name").equals(roleName) && row.get("Disabled").equals("N"));
    }

    public List<String> getListOfNamesOfAvailableRoles() {
        waits.waitForElementVisibility(rolesTableBody);
        utils.waitForTableProcessingToFinish();
        waits.waitForElementVisibility(rolesTableBody);
        return rolesTableBody.findElements(By.xpath(".//tr/td[contains(@class,'NAME')]/a"))
                .stream().map(WebElement::getText).collect(Collectors.toList());
    }
}
