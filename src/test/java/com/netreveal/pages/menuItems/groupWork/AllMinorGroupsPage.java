package com.netreveal.pages.menuItems.groupWork;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.AllMinorGroups;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.Select;

import java.util.List;

public class AllMinorGroupsPage extends CommonNetRevealPage<AllMinorGroupsPage> {
    public static AllMinorGroupsPage initAllMinorGroupsPage() {
        return new AllMinorGroupsPage().get();
    }

    @FindBy(id = "Search_spanicon")
    private WebElement searchButton;

    @FindBy(xpath = "//select[contains(@id, \"DOMAIN_ID\")]")
    private WebElement typeSubTypeDropDown;

    @FindBy(id = "EIM_SearchMinorGroup__EIM_SearchMinorGroupName")
    private WebElement nameBox;

    @FindBy(id = "EIM_SearchMinorGroup__EIM_SearchAproxInvestigationLength__TO")
    private WebElement ageInDaysTo;

    @FindBy(xpath = "//td[contains(@class,\"cell_EIM_Name\")][1]")
    private WebElement firstMatchingMinorGroup;

    @FindBy(xpath = "//select[contains(@id,\"ORG_UNIT_ID\")]")
    private WebElement organizationUnitDropdown;

    private void selectElementByVisibleText(WebElement elementDropdown, String value) {
        Select dropdown = new Select(elementDropdown);
        dropdown.selectByVisibleText(value);
    }

    public void fillAllMinorGroupFields(AllMinorGroups allMinorGroups) {
        waits.waitForElementVisibility(typeSubTypeDropDown);
        selectElementByVisibleText(typeSubTypeDropDown, allMinorGroups.getTypeSubType());
        utils.fillTextField(ageInDaysTo, allMinorGroups.getAgeInDaysTo());
        utils.fillTextField(nameBox, allMinorGroups.getName());
        searchButton.click();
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
        return getNumberOfDropdownElements(organizationUnitDropdown) - 1;
    }
}