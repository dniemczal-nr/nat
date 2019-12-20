package com.netreveal.pages.menuItems.MyWork;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.CreateMinorGroup;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.Select;

public class CreateMyMinorGroupsPage extends CommonNetRevealPage<CreateMyMinorGroupsPage> {
    public static CreateMyMinorGroupsPage initCreateMyMinorGroupsPage() {
        return new CreateMyMinorGroupsPage().get();
    }

    @FindBy(xpath = "//textarea[contains(@id, \"EIM_CreateMinorGroupDetails_1__EIM_CreateMinorGroupDetails_Name\")]")
    private WebElement nameBox;

    @FindBy(xpath = "//select[contains(@name, \"ORGUNIT\")}")
    private WebElement organizationUnitDropdown;

    @FindBy(id = "Save_spanicon")
    private WebElement saveButton;

    @FindBy(xpath = "//select[contains(@name,\"DOMAIN_ID\")]")
    private WebElement typeSubTypeDropDown;

    private void selectElementByVisibleText(WebElement elementDropdown, String value) {
        Select dropdown = new Select(elementDropdown);
        dropdown.selectByVisibleText(value);
    }

    public void fillCreateMinorGroupFields(CreateMinorGroup createMinorGroup) {
        waits.waitForElementVisibility(typeSubTypeDropDown);
        selectElementByVisibleText(typeSubTypeDropDown, createMinorGroup.getTypeSubType());
        createMinorGroup.fillTextField(nameBox, createMinorGroup.getName());
        selectElementByVisibleText(organizationUnitDropdown, createMinorGroup.getOrganizationUnit());
        saveButton.click();
    }
}
