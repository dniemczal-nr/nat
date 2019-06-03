package com.netreveal.pages.menuItems.MyWork.MyMinorGroups;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.Select;

public class MyMinorGroupsPage extends CommonNetRevealPage<MyMinorGroupsPage> {
    public static MyMinorGroupsPage initMyMinorGroupsPage() {
        return new MyMinorGroupsPage().get();
    }

    @FindBy(id = "EIM_MinorGroupSummaryDetails__ORGUNIT")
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