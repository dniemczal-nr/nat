package com.netreveal.pages.menuItems.GroupWork;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.AllMinorGroups;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.Select;

public class AllMinorGroupsPage extends CommonNetRevealPage<AllMinorGroupsPage> {
    public static AllMinorGroupsPage initAllMinorGroupsPage() {
        return new AllMinorGroupsPage().get();
    }

    @FindBy(id = "Search_spanicon")
    private WebElement searchButton;

    @FindBy(xpath = "//select[contains(@id, \"EIM_SearchCase_1__DOMAIN_ID\")]")
    private WebElement typeSubTypeDropDown;

    @FindBy(id = "EIM_SearchMinorGroup__EIM_SearchMinorGroupName")
    private WebElement nameBox;

    @FindBy(id = "EIM_SearchMinorGroup__EIM_SearchAproxInvestigationLength__TO")
    private WebElement ageInDaysTo;

    @FindBy(xpath = "//td[contains(@class,\"cell_EIM_Name\")][1]")
    private WebElement firstMatchingMinorGroup;

    private void selectElementByVisibleText(WebElement elementDropdown, String value) {
        Select dropdown = new Select(elementDropdown);
        dropdown.selectByVisibleText(value);
    }

    public void fillAllMinorGroupFields(AllMinorGroups allMinorGroups) {
        waits.waitForElementVisibility(typeSubTypeDropDown);
        selectElementByVisibleText(typeSubTypeDropDown, allMinorGroups.getTypeSubType());
        allMinorGroups.fillTextField(ageInDaysTo, allMinorGroups.getAgeInDaysTo());
        allMinorGroups.fillTextField(nameBox, allMinorGroups.getName());
        searchButton.click();
    }
}