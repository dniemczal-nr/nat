package com.netreveal.pages;

import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class TransactionWorklistPreferencesPage extends CommonNetRevealPage<TransactionWorklistPreferencesPage> {

    @FindBy(xpath = "//select[contains(@id, \"ORG_UNIT\")]")
    private WebElement orgUnitDropdown;

    public static TransactionWorklistPreferencesPage initTransactionWorklistPreferencesPage() {
        return new TransactionWorklistPreferencesPage().get();
    }

    public void chooseElementFromOrgUnitDropdown(String value) {
        utils.selectElementByVisibleText(orgUnitDropdown, value);
    }

    public int getNumberOfElementsFromOrgUnitDropdown() {
        return utils.getNumberOfDropdownElements(orgUnitDropdown);
    }
}
