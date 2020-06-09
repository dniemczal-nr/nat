package com.netreveal.pages.menuItems.groupWork;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.pages.AllMinorGroups;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class AllMinorGroupsPage extends CommonNetRevealPage<AllMinorGroupsPage> {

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

    public static AllMinorGroupsPage initAllMinorGroupsPage() {
        return new AllMinorGroupsPage().get();
    }

    public void fillAllMinorGroupFields(AllMinorGroups allMinorGroups) {
        waits.waitForElementVisibility(typeSubTypeDropDown);
        utils.selectElementByVisibleText(typeSubTypeDropDown, allMinorGroups.getTypeSubType());
        utils.fillTextField(ageInDaysTo, allMinorGroups.getAgeInDaysTo());
        utils.fillTextField(nameBox, allMinorGroups.getName());
        searchButton.click();
    }

    public void chooseElementFromOrgUnit(String value) {
        utils.selectElementByVisibleText(organizationUnitDropdown, value);
    }

    public int getNumberOfElementsFromOrgUnitDropdown() {
        return utils.getNumberOfDropdownElements(organizationUnitDropdown);
    }
}