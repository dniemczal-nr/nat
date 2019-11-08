package com.netreveal.pages.menuItems.BackOffice;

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
}
