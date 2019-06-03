package com.netreveal.pages.menuItems.GroupWork;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.Select;

public class AllMinorGroupsPage extends CommonNetRevealPage<AllMinorGroupsPage> {
    public static AllMinorGroupsPage initAllMinorGroupsPage() {
        return new AllMinorGroupsPage().get();
    }

    @FindBy(id = "EIM_SearchMinorGroup__ORG_UNIT_ID")
    private WebElement organizationUnitDropDown;

    public boolean isOrgUnitOptionPresent(String option) {
        Select orgUnitDropDown = new Select(organizationUnitDropDown);
        try {
            orgUnitDropDown.selectByVisibleText(option);
            return true;
        } catch (Exception e) {
            return false;
        }
    }
}
