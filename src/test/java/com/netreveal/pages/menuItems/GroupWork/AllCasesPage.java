package com.netreveal.pages.menuItems.GroupWork;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.Select;

public class AllCasesPage extends CommonNetRevealPage<AllCasesPage> {

    @FindBy(id = "EIM_SearchCase_1__ORGUNIT_ID")
    private WebElement organizationUnitDropDown;

    public static AllCasesPage initAllCasesPage() {
        return new AllCasesPage().get();
    }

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
