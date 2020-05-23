package com.netreveal.pages.menuItems.backOffice;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class CounterpartiesPage extends CommonNetRevealPage<CounterpartiesPage> {

    public static CounterpartiesPage initCounterpartiesPage() {
        return new CounterpartiesPage().get();
    }

    @FindBy(xpath = "//select[contains(@id, \"ORGUNIT_CODE\")]")
    private WebElement orgUnitDropdown;

    @FindBy(xpath = "//a[contains(@id, \"Counterparty_SupAttrs\") and img[contains(@src, \"plus\")]]")
    private WebElement revealSuppAttrButton;

    public void chooseElementFromOrgUnitDropdown(String value) {
        utils.selectElementByVisibleText(orgUnitDropdown, value);
    }

    public int getNumberOfElementsFromOrgUnitDropdown() {
        return utils.getNumberOfDropdownElements(orgUnitDropdown);
    }

    public void locateOrgUnitDropdown() {
        if (utils.isElementPresent(revealSuppAttrButton)) {
            revealSuppAttrButton.click();
        }
        waits.waitForElementToBeClickable(orgUnitDropdown);
    }
}
