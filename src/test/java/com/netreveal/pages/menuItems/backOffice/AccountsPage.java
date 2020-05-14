package com.netreveal.pages.menuItems.backOffice;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class AccountsPage extends CommonNetRevealPage<AccountsPage> {

    @FindBy(id = "EIM_SearchAccount__EIM_SearchAccountName")
    private WebElement accountNameField;

    @FindBy(xpath = "//tr[1]/td[contains(@class,\"ACCOUNT_NAME\")]")
    private WebElement firstMatchingAccountName;

    @FindBy(id = "Search_spanicon")
    private WebElement searchButton;

    @FindBy(xpath = "//select[contains(@id, \"ORGUNIT_ID\")]")
    private WebElement orgUnitDropdown;

    @FindBy(xpath = "//a[contains(@id, \"SearchAccountAttributes\") and img[contains(@src, \"plus\")]]")
    private WebElement revealOtherAccAttrButton;

    public static AccountsPage initAccountsPage() {
        return new AccountsPage().get();
    }

    public boolean verifyCustomerExists(String accountName) {
        waits.waitForElementToBeClickable(accountNameField);
        accountNameField.clear();
        accountNameField.sendKeys(accountName.toUpperCase());
        waits.waitForElementToBeClickableAndClick(searchButton);
        waits.waitForElementVisibility(firstMatchingAccountName);
        return firstMatchingAccountName.getText().equals(accountName.toUpperCase());
    }

    public void chooseElementFromOrgUnitDropdown(String value) {
        utils.selectElementByVisibleText(orgUnitDropdown, value);
    }

    public int getNumberOfElementsFromOrgUnitDropdown() {
        return utils.getNumberOfDropdownElements(orgUnitDropdown);
    }

    public void locateOrgUnitDropdown() {
        if (utils.isElementPresent(revealOtherAccAttrButton)) {
            revealOtherAccAttrButton.click();
        }
        waits.waitForElementToBeClickable(orgUnitDropdown);
    }
}
