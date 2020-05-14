package com.netreveal.pages;

import com.netreveal.support.EimSearchAccounts;
import com.netreveal.support.EimSearchTransactions;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import static com.netreveal.support.ScenarioDataContainer.Property.accountName;
import static com.netreveal.support.ScenarioDataContainer.Property.transactionId;

public class EimSearchAccountsPage extends CommonNetRevealPage<EimSearchAccountsPage> {
    @FindBy(xpath = "//span[text()='Search']")
    private WebElement searchButton;

    @FindBy(xpath = "//select[contains(@id, 'ACCOUNT_TYPE')]")
    private WebElement accountTypeSelect;

    @FindBy(xpath = "//table[contains(@id, 'AccountsSearch')]//tbody")
    private WebElement accountsSearchTableBody;

    public static EimSearchAccountsPage initEimSearchAccountsPage() {
        return new EimSearchAccountsPage().get();
    }

    public void fillSearchForAccounts(EimSearchAccounts eimSearchAccounts) {
        waits.waitForElementVisibility(accountTypeSelect);
        utils.selectElementByVisibleText(accountTypeSelect, eimSearchAccounts.getAccountType());
        searchButton.click();
        utils.waitForTableProcessingToFinish();
    }

    public void saveFirstMatchedAccountName() {
        waits.waitForElementVisibility(accountsSearchTableBody.findElement(By.xpath(".//tr")));
        scenarioDataContainer.putValue(accountName, accountsSearchTableBody
                .findElement(By.xpath(".//tr[1]//td[contains(@class,'ACCOUNT_NAME')]")).getText());
    }

    public void linkFirstMatchedAccountToCurrentCase() {
        waits.waitForElementVisibility(accountsSearchTableBody.findElement(By.xpath(".//tr")));
        waits.waitForElementToBeClickableAndClick(accountsSearchTableBody.findElement(By.xpath(".//tr[1]//td[2]//a")));
    }
}