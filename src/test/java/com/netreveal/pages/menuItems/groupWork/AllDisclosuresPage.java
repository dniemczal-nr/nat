package com.netreveal.pages.menuItems.groupWork;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class AllDisclosuresPage extends CommonNetRevealPage<AllDisclosuresPage> {

    public static AllDisclosuresPage initAllDisclosuresPage() {
        return new AllDisclosuresPage().get();
    }

    @FindBy(xpath = "//select[contains(@id,\"ORGUNIT_CODE\")]")
    private WebElement organizationUnitDropdown;

    public void chooseElementFromOrgUnit(String value) {
        utils.selectElementByVisibleText(organizationUnitDropdown, value);
    }

    public int getNumberOfElementsFromOrgUnitDropdown() {
        return utils.getNumberOfDropdownElements(organizationUnitDropdown);
    }
}
