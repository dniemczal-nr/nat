package com.netreveal.pages.historicalAlertPages;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import static com.netreveal.support.ScenarioDataContainer.Property.*;

public class HistoricalAmlAlertDetailsPage extends CommonNetRevealPage<HistoricalAmlAlertDetailsPage> {

    @FindBy(xpath = "//span[contains(@class,'field')][contains(@class,'AlertId')]")
    private WebElement alertIdValue;

    @FindBy(xpath = "//span[contains(@class,'field')][contains(@class,'CustomerId')]/a")
    private WebElement customerIdValue;

    @FindBy(xpath = "//span[contains(@class,'field')][contains(@class,'CustomerName')]/a")
    private WebElement customerNameValue;

    @FindBy(xpath = "//span[contains(@class,'field')][contains(@class,'AccountId')]/a")
    private WebElement accountIdValue;

    @FindBy(xpath = "//span[contains(@class,'field')][contains(@class,'AccountName')]/a")
    private WebElement accountNameValue;

    @FindBy(xpath = "//span[contains(@class,'field')][contains(@class,'CaseName')]/a")
    private WebElement caseNameValue;

    public static HistoricalAmlAlertDetailsPage initHistoricalAmlAlertDetailsPage() {
        return new HistoricalAmlAlertDetailsPage().get();
    }

    public boolean isPageTitleCorrect() {
        return getHeader().getText().contains("Details for Historical Alert");
    }

    public boolean isSectionPresent(String sectionName) {
        return utils.isElementPresent(By.xpath("//div[contains(@id,'outerSection')]//a[contains(text(),'"
                + sectionName + "')]"));
    }

    public void clickOnButtonInAssembleAndViewAlertInformationSection(String buttonName) {
        waits.waitForElementToBeClickableAndClick(By.xpath("//span[contains(@id,'AlertInformation')][text()='"
                + buttonName + "']"));
    }

    public void clickOnValueInAlertDetailsSection(String value) {
        switch (value) {
            case "Customer ID":
                waits.waitForElementToBeClickableAndClick(customerIdValue);
                break;
            case "Customer Name":
                waits.waitForElementToBeClickableAndClick(customerNameValue);
                break;
            case "Account ID":
                waits.waitForElementToBeClickableAndClick(accountIdValue);
                break;
            case "Account Name":
                waits.waitForElementToBeClickableAndClick(accountNameValue);
                break;
            case "Case Name":
                waits.waitForElementToBeClickableAndClick(caseNameValue);
                break;
            default:
                break;
        }
    }

    public void storeValueFromAlertDetailsSection(String value) {
        switch (value) {
            case "Customer ID":
                scenarioDataContainer.putValue(customerId, customerIdValue.getText());
                break;
            case "Customer Name":
                scenarioDataContainer.putValue(customerName, customerNameValue.getText());
                break;
            case "Account ID":
                scenarioDataContainer.putValue(accountId, accountIdValue.getText());
                break;
            case "Account Name":
                scenarioDataContainer.putValue(accountName, accountNameValue.getText());
                break;
            case "Case Name":
                scenarioDataContainer.putValue(caseName, caseNameValue.getText());
                break;
            default:
                break;
        }
    }

    public boolean isStoredValueEqualToActualValue(String value) throws Exception {
        switch (value) {
            case "Alert ID":
                return scenarioDataContainer.getValue(alertId).toLowerCase()
                        .equals(alertIdValue.getText().toLowerCase());
            case "Case Name":
                return scenarioDataContainer.getValue(caseName).toLowerCase()
                        .equals(caseNameValue.getText().toLowerCase());
            default:
                return false;
        }
    }

    public void openTab(String tabName) {
        waits.waitForElementToBeClickableAndClick(By.xpath("//span[contains(text(),'" + tabName + "')]"));
    }
}