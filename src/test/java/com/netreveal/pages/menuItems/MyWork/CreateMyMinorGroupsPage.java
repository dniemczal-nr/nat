package com.netreveal.pages.menuItems.MyWork;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.CreateMinorGroup;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class CreateMyMinorGroupsPage extends CommonNetRevealPage<CreateMyMinorGroupsPage> {
    public static CreateMyMinorGroupsPage initCreateMyMinorGroupsPage() {
        return new CreateMyMinorGroupsPage().get();
    }

    @FindBy(xpath = "//input[contains(@id,\"EIM_CreateMinorGroupDetails_Name\")]")
    private WebElement groupName;

    @FindBy(xpath = "//select[contains(@id,\"ORGUNIT\")]")
    private WebElement organizationUnitDropdown;

    @FindBy(id = "Save")
    private WebElement saveButton;

    @FindBy(xpath = "//select[contains(@id,\"TYPE\")]")
    private WebElement typeSubTypeDropDown;

    public void fillCreateMinorGroupFields(CreateMinorGroup createMinorGroup) {
        waits.waitForElementVisibility(typeSubTypeDropDown);
        utils.selectElementByVisibleText(typeSubTypeDropDown, createMinorGroup.getTypeSubType());
        utils.fillTextField(groupName, createMinorGroup.getName());
        utils.selectElementByVisibleText(organizationUnitDropdown, createMinorGroup.getOrganizationUnit());
        saveButton.click();
    }
}