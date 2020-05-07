package com.netreveal.pages.menuItems.myWork;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.CreateMinorGroup;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.Select;

import java.util.List;

public class CreateMyMinorGroupsPage extends CommonNetRevealPage<CreateMyMinorGroupsPage> {
    public static CreateMyMinorGroupsPage initCreateMyMinorGroupsPage() {
        return new CreateMyMinorGroupsPage().get();
    }

    @FindBy(xpath = "//input[contains(@id,\"EIM_CreateMinorGroupDetails_Name\")]")
    private WebElement groupName;

    @FindBy(xpath = "//select[contains(@id,\"ORGUNIT\")]")
    private WebElement organizationUnitDropdown;

    @FindBy(xpath = "//span[contains(@id, 'Save')]")
    private WebElement saveButton;

    @FindBy(xpath = "//select[contains(@id,'TYPE') or contains(@id, 'DOMAIN_ID')]")
    private WebElement typeSubTypeDropDown;

    public void fillCreateMinorGroupFields(CreateMinorGroup createMinorGroup) {
        waits.waitForElementVisibility(typeSubTypeDropDown);
        utils.selectElementByVisibleText(typeSubTypeDropDown, createMinorGroup.getTypeSubType());
        utils.fillTextField(groupName, createMinorGroup.getName());
        utils.selectElementByVisibleText(organizationUnitDropdown, createMinorGroup.getOrganizationUnit());
        saveButton.click();
    }

    private void selectElementByVisibleText(WebElement elementDropdown, String value) {
        Select dropdown = new Select(elementDropdown);
        dropdown.selectByVisibleText(value);
    }

    public void chooseElementFromOrgUnit(String value) {
        selectElementByVisibleText(organizationUnitDropdown, value);
    }

    private Integer getNumberOfDropdownElements(WebElement webElement) {
        Select dropdown = new Select(webElement);
        List<WebElement> elementsList = dropdown.getOptions();
        return elementsList.size();
    }

    public Integer getNumberOfElementsFromOrgUnitDropdown() {
        return getNumberOfDropdownElements(organizationUnitDropdown);
    }
}