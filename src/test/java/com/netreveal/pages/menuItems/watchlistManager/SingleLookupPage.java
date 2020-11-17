package com.netreveal.pages.menuItems.watchlistManager;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import static com.netreveal.support.ScenarioDataContainer.Property.alertId;

public class SingleLookupPage extends CommonNetRevealPage<SingleLookupPage> {

    @FindBy(xpath = "//select[@name='DS_ID']")
    private WebElement dataSourceDropdown;

    @FindBy(xpath = "//span[contains(@id,'Change')]")
    private WebElement changeDataSourceButton;

    @FindBy(xpath = "//div[contains(@id,'outerSection') and (contains(@id,'DSFields'))]")
    private WebElement dataSourceFieldsSection;

    @FindBy(xpath = "//span[contains(@id,'Perform')]")
    private WebElement performButton;

    @FindBy(xpath = "//table[contains(@id,'SingleLookupResults')]")
    private WebElement resultsTable;

    @FindBy(xpath = "//div[contains(@class, 'dialog ui-corner')]")
    private WebElement listOfAlertsPopup;

    public static SingleLookupPage initSingleLookupPage() {
        return new SingleLookupPage().get();
    }

    public void changeDataSourceTo(String dataSourceName) {
        waits.waitForElementToBeClickable(dataSourceDropdown);
        utils.selectElementByVisibleText(dataSourceDropdown, dataSourceName);
        waits.waitForElementToBeClickableAndClick(changeDataSourceButton);
    }

    public void insertValuesIntoDataSourceFields(String dataSourceField, String fieldValue) {
        waits.waitForElementVisibility(dataSourceFieldsSection);
        WebElement dsFieldValue = dataSourceDropdown.findElement(By.xpath("//input[@name='" + dataSourceField + "']"
                + " | //select[@name='" + dataSourceField + "']"));
        waits.waitForElementToBeClickableAndClick(dsFieldValue);
        dsFieldValue.sendKeys(fieldValue);
    }

    public void selectNotToStoreAlertsAndPerform() {
        waits.waitForElementToBeClickableAndClick(dataSourceFieldsSection.findElement(By.xpath(
                "//input[@name='storeAlert'][@value='FALSE']")));
        waits.waitForElementToBeClickableAndClick(performButton);
    }

    public void selectToStoreAlertsAndPerform() {
        waits.waitForElementToBeClickableAndClick(dataSourceFieldsSection.findElement(By.xpath(
                "//input[@name='storeAlert'][@value='TRUE']")));
        waits.waitForElementToBeClickableAndClick(performButton);
    }

    public void storeIdOfCreatedAlertByListOrder(int rowNum) {
        waits.waitForElementVisibility(resultsTable);
        WebElement cell = resultsTable.findElement(By.xpath("(.//td[1]//img)[" + rowNum + "]"));
        waits.waitForElementToBeClickableAndClick(cell);
        waits.waitForElementVisibility(listOfAlertsPopup);
        String alertIdentifier = listOfAlertsPopup.findElement(By.xpath(
                ".//td/a[not(contains(text(),'Alert Identifier'))]")).getText();
        scenarioDataContainer.putValue(alertId, alertIdentifier);
        waits.waitForElementToBeClickableAndClick(listOfAlertsPopup.findElement(
                By.xpath(".//span[contains(@class,'close')]")));
        waits.waitForElementInvisibility(listOfAlertsPopup);
    }

    public int getNumberOfCreatedAlerts() {
        waits.waitForElementVisibility(resultsTable);
        return resultsTable.findElements(By.xpath(".//td[1]//img")).size();
    }
}