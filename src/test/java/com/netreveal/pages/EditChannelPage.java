package com.netreveal.pages;

import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class EditChannelPage extends CommonNetRevealPage<EditChannelPage> {

    @FindBy(xpath = "//select[contains(@id, \"ORGUNIT_ID\")]")
    private WebElement orgUnitDropdown;

    public static EditChannelPage initEditChannelPage() {
        return new EditChannelPage().get();
    }

    public void chooseElementFromOrgUnitDropdown(String value) {
        utils.selectElementByVisibleText(orgUnitDropdown, value);
    }

    public int getNumberOfElementsFromOrgUnitDropdown() {
        return utils.getNumberOfDropdownElements(orgUnitDropdown);
    }
}
