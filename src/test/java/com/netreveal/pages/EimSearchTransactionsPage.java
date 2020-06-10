package com.netreveal.pages;

import com.netreveal.support.pages.EimSearchTransactions;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import static com.netreveal.support.ScenarioDataContainer.Property.transactionId;

public class EimSearchTransactionsPage extends CommonNetRevealPage<EimSearchTransactionsPage> {

    @FindBy(xpath = "//span[text()='Search']")
    private WebElement searchButton;

    @FindBy(xpath = "//input[contains(@id, 'Transactions_amount') and contains(@id, 'FROM')]")
    private WebElement transactionValueFrom;

    @FindBy(xpath = "//input[contains(@id, 'Transactions_amount') and contains(@id, 'TO')]")
    private WebElement transactionValueTo;

    @FindBy(xpath = "//table[contains(@id, 'TransactionsSearch')]//tbody")
    private WebElement transactionsSearchTableBody;

    @FindBy(xpath = "//img[contains(@alt, 'to the current case')]")
    private WebElement linkTransactionsToCurrentCaseIcon;

    public static EimSearchTransactionsPage initEimSearchSubjectsPage() {
        return new EimSearchTransactionsPage().get();
    }

    public void fillSearchForTransactions(EimSearchTransactions eimSearchTransactions) {
        waits.waitForElementVisibility(transactionValueFrom);
        transactionValueFrom.sendKeys(eimSearchTransactions.getValueFrom());
        transactionValueTo.sendKeys(eimSearchTransactions.getValueTo());
        searchButton.click();
        utils.waitForTableProcessingToFinish();
    }

    public void saveFirstMatchedTransactionId() {
        waits.waitForElementVisibility(transactionsSearchTableBody.findElement(By.xpath(".//tr")));
        scenarioDataContainer.putValue(transactionId, transactionsSearchTableBody
                .findElement(By.xpath(".//tr[1]//td[contains(@class,'TXN_NUM')]")).getText());
    }

    public void linkFirstMatchedTransactionToCurrentCase() {
        waits.waitForElementVisibility(transactionsSearchTableBody.findElement(By.xpath(".//tr")));
        transactionsSearchTableBody.findElement(By.xpath(".//tr[1]//td[1]//input")).click();
        waits.waitForElementToBeClickableAndClick(linkTransactionsToCurrentCaseIcon);
    }
}