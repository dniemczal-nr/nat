package com.netreveal.pages.menuItems.BackOffice;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.pages.MainMenuPage;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class AccountsPage extends CommonNetRevealPage {

    @FindBy(id = "EIM_SearchAccount__EIM_SearchAccountName")
    private WebElement accountNameField;

    @FindBy(xpath = "//td[@class=\" ACCOUNT_NAME\"][1]")
    private WebElement firstMatchingAccountName;

    @FindBy(id = "Search_spanicon")
    private WebElement searchButton;

    public static AccountsPage initAccountsPage() {
        MainMenuPage mainMenuPage = new MainMenuPage();
        mainMenuPage.goToPage("Back Office->Accounts");
        return (AccountsPage)new AccountsPage().get();
    }

    public boolean verifyCustomerExists(String accountName) {
        waits.waitForElementToBeClickable(accountNameField);
        accountNameField.clear();
        accountNameField.sendKeys(accountName.toUpperCase());
        searchButton.click();
        waits.waitForElementVisibility(firstMatchingAccountName);
        return firstMatchingAccountName.getText().equals(accountName.toUpperCase());
    }
}
