package com.netreveal.pages;

import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class GroupDetailsPage extends CommonNetRevealPage<GroupDetailsPage> {

    @FindBy(xpath = "//a[contains(@id, \"base_GroupRolestab\")]")
    private WebElement rolesTab;

    @FindBy(xpath = "//span[contains(@id, \"base_GroupRolesbase_GroupGrantRole\")]")
    private WebElement addNewRoleButton;

    @FindBy(xpath = "//select[contains(@id, \"ORGANIZATION_ID\")]")
    private WebElement orgUnitDropdown;

    public static GroupDetailsPage initGroupDetailsPage() {
        return new GroupDetailsPage().get();
    }

    public void chooseElementFromOrgUnitDropdown(String value) {
        utils.selectElementByVisibleText(orgUnitDropdown, value);
    }

    public int getNumberOfElementsFromOrgUnitDropdown() {
        return utils.getNumberOfDropdownElements(orgUnitDropdown);
    }

    public void locateOrgUnitDropdown() {
        waits.waitForElementToBeClickableAndClick(rolesTab);
        waits.waitForElementToBeClickableAndClick(addNewRoleButton);
        waits.waitForElementToBeClickable(orgUnitDropdown);
    }
}
