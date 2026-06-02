package com.netreveal.pages.menuItems.watchlistManager;

import com.google.common.base.Splitter;
import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.NoSuchElementException;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.LinkedList;
import java.util.List;
import java.util.Map;
import java.util.UUID;
import java.util.stream.Collectors;

public class AdHocLookupPage extends CommonNetRevealPage<AdHocLookupPage> {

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

    @FindBy(xpath = "//select[contains(@id, 'PG_ID')]")
    private WebElement processingGroupDropdown;

    @FindBy(xpath = "//span[contains(@class,'ataSourc')]//select[contains(@id, 'ataSourc')]")
    private WebElement dataSourceDropdown;

    @FindBy(xpath = "//a[@id = 'Change']")
    private WebElement changeButton;

    @FindBy(xpath = "(//a[contains(@id,'AlertID')])[1]")
    private WebElement firstAlertIcon;

    @FindBy(xpath = "//td[contains(@class, 'AlertsListPopUp_AlertIdentifier')]/a")
    private WebElement linkToAlertFromPopup;

    @FindBy(xpath = "//input[@name='storeAlert'][@value='FALSE']//following-sibling::label[text()='No']")
    private WebElement storeAlertNo;

    @FindBy(xpath = "//input[@name='storeAlert'][@value='TRUE']//following-sibling::label[text()='Yes']")
    private WebElement storeAlertYes;

    @FindBy(xpath = "//span[@class='cs-icon cs-icon-delete']")
    private WebElement closeButtonOnAlertIdPopup;

    public static AdHocLookupPage initAdHocLookupPage() {
        return new AdHocLookupPage().get();
    }

    public void selectDataSourceDropdown(String option) {
        waits.waitForElementToBeClickable(dataSourceDropdown);
        utils.chooseValueFromSelectDropdown(dataSourceDropdown, option);
        waits.waitForElementToBeClickableAndClick(changeButton);
    }

    public void enterValuesToDataSourceFields(Map<String, String> map) {
        By xpath;
        for (Map.Entry<String, String> entry : map.entrySet()) {
            String key = entry.getKey();
            if (!key.equals("field") && !key.equals("subject_name")) {
                if (key.equals("Processing Group"))
                {
                    key = "PG_ID";
                } else if (key.equals("Data Source")) {
                    key = "DS_ID";
                }
                xpath = By.xpath("//input[@name = '" + key + "']");
                try {
                    utils.fillTextField(driver.findElement(xpath), entry.getValue());
                } catch (NoSuchElementException e) {
                    selectValueFromDataSourceField(key, entry.getValue());
                }
            }
        }
        waits.waitForElementToBeClickableAndClick(performButton);
    }

    private void selectValueFromDataSourceField(String fieldName, String value) {
        By xpath = By.xpath(String.format("//select[@name = '%s']", fieldName));
        utils.chooseValueFromSelectDropdown(driver.findElement(xpath), value);
    }

    public void openFirstGeneratedAlertPopUp() {
        waits.waitForElementVisibility(resultsTable);
        waits.waitForElementToBeClickableAndClick(firstAlertIcon);
    }

    public void changeDataSourceTo(String dataSourceName) {
        waits.waitForElementToBeClickable(dataSourceDropdown);
        utils.chooseValueFromSelectDropdown(dataSourceDropdown, dataSourceName);
        waits.waitForElementToBeClickableAndClick(changeDataSourceButton);
        waits.waitForElementToBeClickable(changeDataSourceButton);
    }

    public void changeProcessingGroupTo(String processingGroupName) {
        waits.waitForElementToBeClickable(processingGroupDropdown);
        utils.chooseValueFromSelectDropdown(processingGroupDropdown, processingGroupName);
        waits.waitForElementToBeClickableAndClick(changeDataSourceButton);
    }

    public void insertValuesIntoDataSourceFields(String dataSourceField, String fieldValue) {
        waits.waitForElementVisibility(dataSourceFieldsSection);
        WebElement dsFieldValue = dataSourceDropdown.findElement(By.xpath("//input[@name='" + dataSourceField + "']"
                + " | //select[@name='" + dataSourceField + "']"));
        waits.waitForElementToBeClickableAndClick(dsFieldValue);
        dsFieldValue.sendKeys(fieldValue);
    }

    public void selectStoreAlertOptionAndPerform(String option) {
        waits.waitForElementToBeClickableAndClick(option.equals("No") ? storeAlertNo : storeAlertYes);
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
        scenarioDataContainer.putValue("alertId", alertIdentifier);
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

    public Map<String, String> getFirstValueFromMatchesColumn() {
        waits.waitForElementVisibility(resultsTable);
        List<String> results = resultsTable.findElements(By.xpath("(.//td[contains(@class,'atches')])[1]"))
                .stream()
                .map(WebElement::getText)
                .collect(Collectors.toList());
        if (results.get(0).endsWith(";")) {
            results.set(0, results.get(0).substring(0, results.get(0).lastIndexOf(";") - 1 ));
        }
        return splitMatchesColumnValue(results.get(0));
    }

    public Map<String, String> splitMatchesColumnValue(String value) {
        Map<String, String> fieldsValues = Splitter.on(";")
                .withKeyValueSeparator(" = ").split(value);
        return fieldsValues;
    }

    public boolean isValueVisibleInMatchesColumn(String value, String fieldName) {
        for (Map.Entry<String,String> entry : getFirstValueFromMatchesColumn().entrySet()) {
            if (entry.getKey().equals(fieldName)) {
                return entry.getValue().equals(value);
            }
        }
        return false;
    }

    public boolean isAlertLinkVisibleOnListOfAlertsPopup() {
        return utils.isElementPresent(linkToAlertFromPopup);
    }

    public void closeAlertIdPopUp() {
        waits.waitForElementToBeClickableAndClick(closeButtonOnAlertIdPopup);
    }

    public void enterUniqueSubjectName(String baseSubjectName) {
        String uniqueSuffix = System.currentTimeMillis() + UUID.randomUUID().toString().replace("-", "").substring(0, 4);
        String uniqueSubjectName = baseSubjectName + uniqueSuffix;
        WebElement subjectField = dataSourceFieldsSection.findElement(By.xpath(".//input[@name='subject_name']"));
        utils.fillTextField(subjectField, uniqueSubjectName);
        scenarioDataContainer.putValue("uniqueSubjectName", uniqueSubjectName);
        System.out.println("Generated unique subject name: " + uniqueSubjectName);
    }
}