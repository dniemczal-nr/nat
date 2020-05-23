package com.netreveal.pages.menuItems.administration;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class ManageQueuesPage extends CommonNetRevealPage<ManageQueuesPage> {

    public static ManageQueuesPage initManageQueuesPage() {
        return new ManageQueuesPage().get();
    }

    @FindBy(xpath = "//select[contains(@id, \"ORGANIZATION_ID\")]")
    private WebElement orgUnitDropdown;

    public void chooseElementFromOrgUnitDropdown(String value) {
        utils.selectElementByVisibleText(orgUnitDropdown, value);
    }

    public int getNumberOfElementsFromOrgUnitDropdown() {
        return utils.getNumberOfDropdownElements(orgUnitDropdown);
    }
}
