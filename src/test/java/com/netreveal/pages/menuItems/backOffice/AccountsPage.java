package com.netreveal.pages.menuItems.backOffice;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class AccountsPage extends CommonNetRevealPage<AccountsPage> {

    @FindBy(xpath = "//span[contains(@id,'Search')][contains(text(),'Search')]")
    private WebElement searchButton;

    @FindBy(xpath = "//input[contains(@id, 'SearchAccountName')]")
    private WebElement accountNameTextField;

    @FindBy(xpath = "(//td[contains(concat('',normalize-space(@class),' '),'ACCOUNT_SOURCE_REF_ID')]/a)[1]")
    private WebElement firstAvailableAccount;

    public static AccountsPage initAccountsPage() {
        return new AccountsPage().get();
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