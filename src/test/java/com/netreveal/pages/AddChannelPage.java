package com.netreveal.pages;

import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class AddChannelPage extends CommonNetRevealPage<AddChannelPage> {

    public static AddChannelPage initAddChannelPage() {
        return new AddChannelPage().get();
    }

    @FindBy(xpath = "//select[contains(@id, \"ORGUNIT_ID\")]")
    private WebElement orgUnitDropdown;

    public void chooseElementFromOrgUnitDropdown(String value) {
        utils.selectElementByVisibleText(orgUnitDropdown, value);
    }

    public int getNumberOfElementsFromOrgUnitDropdown() {
        return utils.getNumberOfDropdownElements(orgUnitDropdown);
    }
}
