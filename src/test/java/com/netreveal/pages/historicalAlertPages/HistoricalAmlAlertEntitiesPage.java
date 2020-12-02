package com.netreveal.pages.historicalAlertPages;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.List;
import java.util.stream.Collectors;

import static com.netreveal.support.ScenarioDataContainer.Property.*;

public class HistoricalAmlAlertEntitiesPage extends CommonNetRevealPage<HistoricalAmlAlertEntitiesPage> {

    @FindBy(xpath = "//table[contains(@id,'interactiveListTable')]")
    private WebElement resultsTable;

    @FindBy(xpath = "(//td[contains(@class,'ALERT')]/a[text()])[1]")
    private WebElement firstAlertIdValue;

    @FindBy(xpath = "(//td[contains(@class,'CUSTOMER')]/a[text()])[1]")
    private WebElement firstMainCustomerValue;

    @FindBy(xpath = "(//td[contains(@class,'CASE')]/a[text()])[1]")
    private WebElement firstCaseNameValue;

    @FindBy(xpath = "(//td[contains(@class,'ACCOUNT_SOURCE')]/a[text()])[1]")
    private WebElement firstAccountIdValue;

    @FindBy(xpath = "(//td[contains(@class,'ACCOUNT_NAME')]/a[text()])[1]")
    private WebElement firstAccountNameValue;

    public static HistoricalAmlAlertEntitiesPage initHistoricalAmlAlertEntitiesPage() {
        return new HistoricalAmlAlertEntitiesPage().get();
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

    public void clickOnFirstValueInResultsTable(String value) {
        utils.waitForTableProcessingToFinish();
        switch (value) {
            case "Alert ID":
                waits.waitForElementToBeClickableAndClick(firstAlertIdValue);
                break;
            case "Main Customer":
                waits.waitForElementToBeClickableAndClick(firstMainCustomerValue);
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

    public void storeFirstValueFromResultsTable(String value) {
        utils.waitForTableProcessingToFinish();
        switch (value) {
            case "Alert ID":
                scenarioDataContainer.putValue(alertId, firstAlertIdValue.getText());
                break;
            case "Main Customer":
                scenarioDataContainer.putValue(mainCustomer, firstMainCustomerValue.getText());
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