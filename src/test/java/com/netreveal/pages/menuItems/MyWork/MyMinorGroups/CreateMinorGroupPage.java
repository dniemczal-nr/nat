package com.netreveal.pages.menuItems.myWork.myMinorGroups;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.Select;

public class CreateMinorGroupPage extends CommonNetRevealPage<CreateMinorGroupPage> {
    public static CreateMinorGroupPage initCreateMyMinorGroupsPage() {
        return new CreateMinorGroupPage().get();
    }

    @FindBy(id = "EIM_CreateMinorGroupDetails_1__ORGUNIT")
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
