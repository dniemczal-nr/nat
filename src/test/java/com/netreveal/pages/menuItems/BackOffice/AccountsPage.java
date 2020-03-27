package com.netreveal.pages.menuItems.BackOffice;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class AccountsPage extends CommonNetRevealPage<AccountsPage> {

    @FindBy(id = "EIM_SearchAccount__EIM_SearchAccountName")
    private WebElement accountNameField;

    @FindBy(xpath = "//td[@class=\" ACCOUNT_NAME\"][1]")
    private WebElement firstMatchingAccountName;

    @FindBy(id = "Search_spanicon")
    private WebElement searchButton;

    @FindBy(xpath = "//input[@id='EIM_SearchAccount__EIM_SearchAccountName']")
    private WebElement accountNameTextField;

    @FindBy(xpath = "(//td[contains(concat('',normalize-space(@class),' '),'ACCOUNT_SOURCE_REF_ID')]/a)[1]")
    private WebElement firstAvailableAccount;

    public static AccountsPage initAccountsPage() {
        return new AccountsPage().get();
    }

    public boolean verifyCustomerExists(String accountName) {
        waits.waitForElementToBeClickable(accountNameField);
        accountNameField.clear();
        accountNameField.sendKeys(accountName.toUpperCase());
        searchButton.click();
        waits.waitForElementVisibility(firstMatchingAccountName);
        return firstMatchingAccountName.getText().equals(accountName.toUpperCase());
    }

    public void fillSearchAccountNameField(String accountName) {
        waits.waitForElementVisibility(getHeader());
        accountNameTextField.sendKeys(accountName);
    }

    public void clickSearch() {
        waits.waitForElementToBeClickableAndClick(searchButton);
    }

    public void selectFirstAvailableAccount() {
        waits.waitForElementToBeClickableAndClick(firstAvailableAccount);
    }
}
