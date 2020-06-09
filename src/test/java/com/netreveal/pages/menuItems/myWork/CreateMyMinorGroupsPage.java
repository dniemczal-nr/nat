package com.netreveal.pages.menuItems.myWork;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.pages.CreateMinorGroup;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class CreateMyMinorGroupsPage extends CommonNetRevealPage<CreateMyMinorGroupsPage> {

    @FindBy(xpath = "//input[contains(@id,\"EIM_CreateMinorGroupDetails_Name\")]")
    private WebElement groupName;

    @FindBy(xpath = "//select[contains(@id,\"ORGUNIT\")]")
    private WebElement organizationUnitDropdown;

    @FindBy(xpath = "//span[contains(@id, 'Save')]")
    private WebElement saveButton;

    @FindBy(xpath = "//select[contains(@id,'TYPE') or contains(@id, 'DOMAIN_ID')]")
    private WebElement typeSubTypeDropDown;

    public static CreateMyMinorGroupsPage initCreateMyMinorGroupsPage() {
        return new CreateMyMinorGroupsPage().get();
    }

    public void fillCreateMinorGroupFields(CreateMinorGroup createMinorGroup) {
        waits.waitForElementVisibility(typeSubTypeDropDown);
        utils.selectElementByVisibleText(typeSubTypeDropDown, createMinorGroup.getTypeSubType());
        utils.fillTextField(groupName, createMinorGroup.getName());
        utils.selectElementByVisibleText(organizationUnitDropdown, createMinorGroup.getOrganizationUnit());
        saveButton.click();
    }

    public void chooseElementFromOrgUnit(String value) {
        utils.selectElementByVisibleText(organizationUnitDropdown, value);
    }

    public int getNumberOfElementsFromOrgUnitDropdown() {
        return utils.getNumberOfDropdownElements(organizationUnitDropdown);
    }
}