package com.netreveal.pages.historicalAlertPages;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import static com.netreveal.support.ScenarioDataContainer.Property.*;

public class HistoricalAmlAlertSubjectsPage extends CommonNetRevealPage<HistoricalAmlAlertSubjectsPage> {

    @FindBy(xpath = "//table[contains(@id,'listTable')]")
    private WebElement customersTable;

    @FindBy(xpath = "((//td[contains(@class,'Id')]/a[text()])[1]")
    private WebElement firstCustomerIdValue;

    @FindBy(xpath = "(//td[not(contains(@class,'Id'))]/a[text()])[1]")
    private WebElement firstCustomerNameValue;

    public static HistoricalAmlAlertSubjectsPage initHistoricalAmlAlertSubjectsPage() {
        return new HistoricalAmlAlertSubjectsPage().get();
    }

    public void openTab(String tabName) {
        waits.waitForElementToBeClickableAndClick(By.xpath("//a[contains(text(),'" + tabName + "')]"));
    }

    public void clickOnFirstValueInCustomersTable(String value) {
        utils.waitForTableProcessingToFinish();
        switch (value) {
            case "Customer ID":
                waits.waitForElementToBeClickableAndClick(firstCustomerIdValue);
                break;
            case "Customer Name":
                waits.waitForElementToBeClickableAndClick(firstCustomerNameValue);
                break;
            default:
                break;
        }
    }

    public void storeFirstValueFromCustomersTable(String value) {
        utils.waitForTableProcessingToFinish();
        switch (value) {
            case "Customer ID":
                scenarioDataContainer.putValue(customerId, firstCustomerIdValue.getText());
                break;
            case "Customer Name":
                scenarioDataContainer.putValue(customerName, firstCustomerNameValue.getText());
                break;
            default:
                break;
        }
    }
}