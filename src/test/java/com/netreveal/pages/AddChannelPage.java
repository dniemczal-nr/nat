package com.netreveal.pages;

import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class AddChannelPage extends CommonNetRevealPage<AddChannelPage> {

    @FindBy(xpath = "//select[contains(@id, \"ORGUNIT_ID\")]")
    private WebElement orgUnitDropdown;

    public static AddChannelPage initAddChannelPage() {
        return new AddChannelPage().get();
    }

    public void chooseElementFromOrgUnitDropdown(String value) {
        utils.selectElementByVisibleText(orgUnitDropdown, value);
    }

    public int getNumberOfElementsFromOrgUnitDropdown() {
        return utils.getNumberOfDropdownElements(orgUnitDropdown);
    }
}
