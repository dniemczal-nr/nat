package com.netreveal.pages.menuItems.BackOffice;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.Accounts;
import com.netreveal.support.AllAlerts;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.List;
import java.util.Map;

public class AccountsPage extends CommonNetRevealPage<AccountsPage> {

    @FindBy(id = "EIM_SearchAccount__EIM_SearchAccountName")
    private WebElement accountNameField;

    @FindBy(xpath = "//td[@class=\" ACCOUNT_NAME\"][1]")
    private WebElement firstMatchingAccountName;

    @FindBy(id = "Search_spanicon")
    private WebElement searchButton;

    @FindBy(id = "EIM_SearchAccount__EIM_SearchAccountSourceRefId")
    private WebElement accountNumber;

    @FindBy(id = "Rechercher_spanicon")
    private WebElement rechercherButton;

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

    public void clickSearch() {
        if (utils.isElementPresent(searchButton)) {
            searchButton.click();
        } else {
            rechercherButton.click();
        }
    }

    public void fillAccountsFields(Accounts accounts, List<Map<String, String>> mapList) {
        for (Map<String, String> aList : mapList) {
            String field = aList.get("field");
            String value = aList.get("value");
            if (value != null) {
                switch (field) {
                    case "Account Number":
                    case "Numéro de Compte":
                        waits.waitForElementVisibility(accountNumber);
                        utils.selectElementByVisibleText(accountNumber, accounts.getAccountNumber());
                        break;
                    default:
                        break;
                }
            }
        }
    }

    public void openAccountFromListWithRow(String row) {
        String path = "(//td[contains(concat(' ',normalize-space(@class),' '),'ACCOUNT_SOURCE_REF_ID')]/a[" + row + "])";
        waits.waitForElementVisibility(By.xpath(path));
        WebElement selectedAccount = driver.findElement(By.xpath(path));
        selectedAccount.click();
    }
}
