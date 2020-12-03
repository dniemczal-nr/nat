package com.netreveal.pages.historicalCasePages;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.List;
import java.util.stream.Collectors;

import static com.netreveal.support.ScenarioDataContainer.Property.*;

public class HistoricalAmlCaseEntitiesPage extends CommonNetRevealPage<HistoricalAmlCaseEntitiesPage> {

    @FindBy(xpath = "//table[contains(@id,'interactiveListTable')]")
    private WebElement resultsTable;

    @FindBy(xpath = "(//td[contains(@class,'ALERT')]/a[text()])[1]")
    private WebElement firstAlertIdValue;

    @FindBy(xpath = "(//td[contains(@class,'CUSTOMER')]/a[text()])[1]")
    private WebElement firstCustomerValue;

    @FindBy(xpath = "(//td[contains(@class,'CASE')]/a[text()])[1]")
    private WebElement firstCaseNameValue;

    @FindBy(xpath = "(//td[contains(@class,'ACCOUNT_SOURCE')]/a[text()])[1]")
    private WebElement firstAccountIdValue;

    @FindBy(xpath = "(//td[contains(@class,'ACCOUNT_NAME')]/a[text()])[1]")
    private WebElement firstAccountNameValue;

    @FindBy(xpath = "(//td[contains(@class,'TXN')][text()])[1]")
    private WebElement firstTransactionIdValue;

    public static HistoricalAmlCaseEntitiesPage initHistoricalAmlCaseEntitiesPage() {
        return new HistoricalAmlCaseEntitiesPage().get();
    }

    public void openTab(String tabName) {
        waits.waitForElementToBeClickableAndClick(By.xpath("//a[contains(text(),'" + tabName + "')]"));
    }

    public List<String> getColumnNamesFromResultsTable() {
        utils.waitForTableProcessingToFinish();
        waits.waitForElementVisibility(resultsTable);
        return resultsTable.findElements(By.xpath(".//tr/th/div")).stream().map(WebElement::getText)
                .collect(Collectors.toList());
    }

    public boolean isValuePresentInResultsTable(String value) {
        utils.waitForTableProcessingToFinish();
        switch (value) {
            case "Alert ID":
                return utils.isElementPresent(firstAlertIdValue);
            case "Main Customer": case "Customer Name": case "Main Customer Name":
                return utils.isElementPresent(firstCustomerValue);
            case "Case Name":
                return utils.isElementPresent(firstCaseNameValue);
            case "Account ID":
                return utils.isElementPresent(firstAccountIdValue);
            case "Account Name":
                return utils.isElementPresent(firstAccountNameValue);
            case "Transaction ID":
                return utils.isElementPresent(firstTransactionIdValue);
            default:
                return false;
        }
    }

    public void clickOnFirstValueInResultsTable(String value) {
        utils.waitForTableProcessingToFinish();
        switch (value) {
            case "Alert ID":
                waits.waitForElementToBeClickableAndClick(firstAlertIdValue);
                break;
            case "Main Customer": case "Customer Name": case "Main Customer Name":
                waits.waitForElementToBeClickableAndClick(firstCustomerValue);
                break;
            case "Case Name":
                waits.waitForElementToBeClickableAndClick(firstCaseNameValue);
                break;
            case "Account ID":
                waits.waitForElementToBeClickableAndClick(firstAccountIdValue);
                break;
            case "Account Name":
                waits.waitForElementToBeClickableAndClick(firstAccountNameValue);
                break;
            default:
                break;
        }
    }

    /**
     * One method for all tables
     */
    public void storeFirstValueFromResultsTable(String value) {
        utils.waitForTableProcessingToFinish();
        switch (value) {
            case "Alert ID":
                scenarioDataContainer.putValue(alertId, firstAlertIdValue.getText());
                break;
            case "Main Customer":
                scenarioDataContainer.putValue(mainCustomer, firstCustomerValue.getText());
                break;
            case "Customer Name":
                scenarioDataContainer.putValue(customerName, firstCustomerValue.getText());
                break;
            case "Main Customer Name":
                scenarioDataContainer.putValue(mainCustomerName, firstCustomerValue.getText());
                break;
            case "Case Name":
                scenarioDataContainer.putValue(caseName, firstCaseNameValue.getText());
                break;
            case "Account ID":
                scenarioDataContainer.putValue(accountId, firstAccountIdValue.getText());
                break;
            case "Account Name":
                scenarioDataContainer.putValue(accountName, firstAccountNameValue.getText());
                break;
            default:
                break;
        }
    }
}