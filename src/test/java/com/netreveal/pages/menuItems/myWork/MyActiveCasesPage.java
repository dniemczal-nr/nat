package com.netreveal.pages.menuItems.myWork;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.Select;

public class MyActiveCasesPage extends CommonNetRevealPage<MyActiveCasesPage> {
    public static MyActiveCasesPage initMyActiveCasesPage() {
        return new MyActiveCasesPage().get();
    }

    @FindBy(id = "EIM_CaseFilter__ORGUNIT_ID")
    private WebElement organizationUnitDropDown;

    public boolean isOrgUnitOptionPresent(String option) {
        try {
            new Select(organizationUnitDropDown).selectByVisibleText(option);
            return true;
        } catch (Exception e) {
            return false;
        }
    }
}
