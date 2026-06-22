package com.netreveal.pages.menuItems.watchlistManager;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.NoSuchElementException;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.LinkedList;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;

import static com.netreveal.support.ScenarioDataContainer.Property.alertId;

public class SingleLookupPage extends CommonNetRevealPage<SingleLookupPage> {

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

    @FindBy(xpath = "//select[contains(@id, 'SingleLookup_DataSources_SORTABLE__DS')]")
    private WebElement dataSourceDropdown;

    @FindBy(xpath = "//select[contains(@id, 'SingleLookup_DataSources_SORTABLE__PG')]")
    private WebElement processingGroupDropdown;

    @FindBy(xpath = "//a[@id = 'Change']")
    private WebElement changeButton;

    @FindBy(xpath = "//table[contains(@id, 'SingleLookupResults')]")
    private WebElement singleLookupResultsTable;

    @FindBy(xpath = "(//img[@alt = 'Alert ID'])[1]")
    private WebElement firstAlertIdPopup;

    @FindBy(xpath = "//td[contains(@class, 'AlertsListPopUp_AlertIdentifier')]/a")
    private WebElement linkToAlertFromPopup;

    public static SingleLookupPage initSingleLookupPage() {
        return new SingleLookupPage().get();
    }

    public void selectDataSourceDropdown(String option) {
        waits.waitForElementToBeClickable(dataSourceDropdown);
        utils.selectElementByVisibleText(dataSourceDropdown, option);
        waits.waitForElementToBeClickableAndClick(changeButton);
    }

    public void enterValuesToDataSourceFields(Map<String, String> map) {
        By xpath;
        for (Map.Entry<String, String> entry : map.entrySet()) {
            if (!entry.getKey().equals("field")) {
                xpath = By.xpath("//input[@name = '" + entry.getKey() + "']");
                try {
                    utils.fillTextField(driver.findElement(xpath), entry.getValue());
                } catch (NoSuchElementException e) {
                    selectValueFromDataSourceField(entry.getKey(), entry.getValue());
                }
            }
        }
        waits.waitForElementToBeClickableAndClick(performButton);
    }

    private void selectValueFromDataSourceField(String fieldName, String value) {
        By xpath = By.xpath(String.format("//select[@name = '%s']", fieldName));
        utils.selectElementByVisibleText(driver.findElement(xpath), value);
    }

    public void openGeneratedAlert() {
        waits.waitForElementVisibility(singleLookupResultsTable);
        waits.waitForElementToBeClickableAndClick(firstAlertIdPopup);
        waits.waitForElementToBeClickableAndClick(linkToAlertFromPopup);
    }

    public void changeDataSourceTo(String dataSourceName) {
        waits.waitForElementToBeClickable(dataSourceDropdown);
        utils.selectElementByVisibleText(dataSourceDropdown, dataSourceName);
        waits.waitForElementToBeClickableAndClick(changeDataSourceButton);
    }

    public void changeProcessingGroupTo(String dataSourceName) {
        waits.waitForElementToBeClickable(processingGroupDropdown);
        utils.selectElementByVisibleText(processingGroupDropdown, dataSourceName);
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
                "//label[@for='sys_section_storeAlert_rb_1']")));
        waits.waitForElementToBeClickableAndClick(performButton);
    }

    public void selectToStoreAlertsAndPerform() {
        waits.waitForElementToBeClickableAndClick(dataSourceFieldsSection.findElement(By.xpath(
                "//label[@for='sys_section_storeAlert_rb_0']")));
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

    public boolean isStoreAlertTurnedOn() {
        String xPath = "//input[@name='storeAlert'][@value='TRUE']";
        waits.waitForElementToBeClickable(dataSourceFieldsSection.findElement(By.xpath(xPath)));
        return dataSourceFieldsSection.findElement(By.xpath(xPath)).isSelected();
    }

    private List<String> getScoreColumnTextValues() {
        waits.waitForElementVisibility(resultsTable);
        return resultsTable.findElements(By.xpath(".//td[contains(@class, 'AlertScore')]"))
                .stream()
                .map(WebElement::getText)
                .collect(Collectors.toList());
    }

    public List<Integer> getIndexesOfAlertedChecks() {
        List<String> alertScores = getScoreColumnTextValues();
        List<Integer> alertScoresIndexes = new LinkedList<>();
        for (int i = 0; i < alertScores.size(); i++) {
            if (!alertScores.get(i).isEmpty()) {
                alertScoresIndexes.add(i);
            }
        }
        return alertScoresIndexes;
    }

    public List<String> getHighlightedValuesFromContentColumn() {
        waits.waitForElementVisibility(resultsTable);
        return resultsTable.findElements(By.xpath(".//td[contains(@class, 'Content')]/span"))
                .stream()
                .map(WebElement::getText)
                .collect(Collectors.toList());
    }
}