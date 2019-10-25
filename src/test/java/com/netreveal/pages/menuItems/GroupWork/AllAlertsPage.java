package com.netreveal.pages.menuItems.GroupWork;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.AllAlerts;
import com.netreveal.support.SimpleSupport;
import org.openqa.selenium.By;
import org.openqa.selenium.Keys;
import org.openqa.selenium.NoSuchElementException;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.interactions.Actions;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.Select;

import java.util.List;
import java.util.Map;

public class AllAlertsPage extends CommonNetRevealPage<AllAlertsPage> {

    public static AllAlertsPage initAllAlertsPage() {
        return new AllAlertsPage().get();
    }

    @FindBy(id = "main-content")
    private WebElement header;

    @FindBy(id = "screenId")
    private WebElement footer;

    @FindBy(id = "Search")
    private WebElement searchButton;

    @FindBy(id = "back")
    private WebElement backButton;

    @FindBy(id = "EIM_AlertsSearchResults_interactiveListTable")
    private WebElement alertsSearchResultsTable;

    @FindBy(id = "EIM_AlertsSearchResults_interactiveListTable_processing")
    private WebElement alertSearchResultsTableProcessing;

    @FindBy(id = "EIM_AlertsSearch__DOMAIN_ID")
    private WebElement typeSubTypeDropDown;

    @FindBy(id = "EIM_AlertsSearch__SOURCE_SYSTEM")
    private WebElement alertSourceDropDown;

    @FindBy(id = "EIM_AlertsSearch__ORGUNIT_ID")
    private WebElement organizationUnitDropDown;

    @FindBy(id = "EIM_AlertsSearch__EIM_SMAlertScenario")
    private WebElement scenarioTextbox;

    @FindBy(id = "EIM__AllAlerts_SupplementaryAttributes")
    private WebElement supplementaryAttributesLabel;

    @FindBy(id = "EIM_AlertsSearch__EIM_SearchAlertCreatedBetween__FROM")
    private WebElement dateFrom;

    @FindBy(id = "EIM_AlertsSearch__EIM_SearchAlertId")
    private WebElement searchAlertId;

    @FindBy(xpath = "//th[contains(concat(\" \",normalize-space(@class),\" \"),\"AGE_IN_DAYS\")]"
            + "/div[@class=\"DataTables_sort_wrapper\"]")
    private WebElement ageInDaysColumn;

    @FindBy(xpath = "//span[text()=\"+/- Columns\"]")
    private WebElement plusMinusColumns;

    @FindBy(xpath = "//span[text()=\"Description\"]/preceding-sibling::input")
    private WebElement descriptionCheckbox;

    @FindBy(xpath = "//div[@class=\"DTTT_collection_background\"]")
    private WebElement background;

    @FindBy(xpath = "//div[text()=\"Description\"]")
    private WebElement descriptionLabel;

    @FindBy(id = "EIM_AlertsSearch__ACTIVE_FLAG")
    private WebElement activeFlag;

    @FindBy(id = "EIM_AlertsSearch__STATUS_ID")
    private WebElement alertStatus;

    @FindBy(id = "EIM_AlertsSearchResults_interactiveListTable_processing")
    private WebElement processingField;

    @FindBy(id = "Rechercher_spanicon")
    private WebElement rechercherButton;

    @FindBy(xpath = "//div[@class=\"warning\"]")
    private WebElement warning;

    @FindBy(xpath = ("//div[text()=\"Description\"]"))
    private WebElement description;

    @FindBy(id = "EIM_AlertsSearchResults_interactiveListTable_next")
    private WebElement nextResultPage;

    @FindBy(id = "EIM_AlertsSearchResults_interactiveListTable_EIM_ScenarioNameExtended_filterCell_0")
    private WebElement scenarioNameFilterField;

    @FindBy(id = "popup_EIM_AlertsSearchResultsrow0__EIM_ScenarioNameExtended__EIM_Description_PopupScenarioName")
    private WebElement scenarioNameShowMore;

    @FindBy(xpath = "//div[@id=\"EIM_Description_PopupScenarioName\"]"
            + "//span[@class=\"pairRight fieldspan_EIM_ScenarioName_PopupScenarioName noLabel \"]")
    private WebElement scenarioNamePopupMessage;

    @FindBy(xpath = "(//td[@class=\" CREATION_TIMESTAMP\"])[1]")
    private WebElement firstCreationDate;

    @FindBy(xpath = "//a[@id=\"F_EIM_AlertSearchFlagAttributes\"]/img")
    private WebElement flagAttributesSubsectionExpander;

    @FindBy(id = "EIM_AlertsSearch__TF_FLAG")
    private WebElement tfFlagComboBox;

    @FindBy(id = "EIM_AlertsSearchResults_interactiveListTable_processing")
    private WebElement processing;

    @FindBy(xpath = "//td[@id=\"EIM_AlertsSearchResults_interactiveListTable_EIM_AlertStatusResourceKey_filterCell\"]"
            + "//input")
    private WebElement alertStatusFilterInput;

    @FindBy(id = "EIM_AlertsSearchResults_interactiveListTable_EIM_AlertAssignedTo_v32_filterCell_0")
    private WebElement alertAssigneeFilterInput;

    @FindBy(id = "EIM_AlertsSearchResults_interactiveListTable")
    private WebElement allAlertsTable;

    public void clickSearch() {
        if (utils.isElementPresent(searchButton)) {
            searchButton.click();
        } else {
            rechercherButton.click();
        }
    }

    public List<WebElement> getListOfAlertsSearchResults() {
        String listXpath = SimpleSupport
                .getXpathForListOfElementInElement(alertsSearchResultsTable.getAttribute("id"));
        waits.waitForElementInvisibility(processingField);
        waits.waitForElementVisibility(By.xpath(listXpath));
        return driver.findElements(By.xpath(listXpath));
    }

    public void selectSearchedAlertFromTheList(String id) throws Exception {
        waits.waitForElementVisibility(
                By.xpath("//table[@id=\"EIM_AlertsSearchResults_interactiveListTable\"]/tbody"));
        List<WebElement> alerts = alertsSearchResultsTable.findElements(
                By.xpath(".//td[contains(@class,'ALERT_IDENTIFIER')]/a"));
        if (alerts.isEmpty()) {
            throw new Exception("Alert search result table contains no alerts!");
        }
        waits.waitForElementToBeClickableAndClick(alerts.get(0));
    }

    private void selectElementByVisibleText(WebElement elementDropdown, String value) {
        new Select(elementDropdown).selectByVisibleText(value);
    }

    /**
     * @param mapList
     */
    public void fillAllAlertsFields(AllAlerts allAlerts, List<Map<String, String>> mapList) {
        expandSupplementaryAttributesLabel();
        for (Map<String, String> aList : mapList) {
            String field = aList.get("field");
            String value = aList.get("value");
            if (value != null) {
                switch (field) {
                    case "Type/Sub-Type":
                        waits.waitForElementVisibility(typeSubTypeDropDown);
                        selectElementByVisibleText(typeSubTypeDropDown, allAlerts.getTypeSubType());
                        break;
                    case "Alert Source":
                        waits.waitForElementVisibility(alertSourceDropDown);
                        selectElementByVisibleText(alertSourceDropDown, allAlerts.getAlertSource());
                        break;
                    case "Alert ID":
                        waits.waitForElementVisibility(searchAlertId);
                        searchAlertId.clear();
                        searchAlertId.sendKeys(allAlerts.getSearchAlertId());
                        break;
                    case "Date From":
                        waits.waitForElementVisibility(dateFrom);
                        dateFrom.clear();
                        dateFrom.sendKeys(allAlerts.getDateFrom());
                        break;
                    default:
                        break;
                }
            }
        }
    }

    public void fillDateFromField(String date) {
        dateFrom.clear();
        dateFrom.sendKeys(date);
    }

    public void fillSearchAlertIdField(String id) {
        searchAlertId.clear();
        searchAlertId.sendKeys(id);
    }

    public Boolean checkOpenForColumn(String name) {
        return ageInDaysColumn.getText().equals(name);
    }

    public void selectDescriptionToBeVisible() {
        waits.waitForElementToBeClickableAndClick(plusMinusColumns);
        try {
            waits.waitForElementToBeClickable(descriptionCheckbox);
            if (!(descriptionCheckbox.isSelected())) {
                descriptionCheckbox.click();
            }
        } catch (Exception e) {
            System.out.println("Could not find Description Checkbox");
        }
        waits.waitForElementToBeClickable(descriptionCheckbox);
        new Actions(driver).moveToElement(descriptionCheckbox)
                .moveByOffset(-300, 0)
                .pause(1000)
                .click()
                .pause(2000)
                .build()
                .perform();
        waits.waitForElementInvisibility(descriptionCheckbox);
        waits.waitForElementVisibility(descriptionLabel);
    }

    public void selectDescriptionToBeInvisible() {
        waits.waitForElementToBeClickableAndClick(plusMinusColumns);
        try {
            waits.waitForElementToBeClickable(descriptionCheckbox);
            if (descriptionCheckbox.isSelected()) {
                descriptionCheckbox.click();
            }
        } catch (Exception e) {
            System.out.println("Could not find Description Checkbox");
        }
        waits.waitForElementToBeClickable(descriptionCheckbox);
        new Actions(driver).moveToElement(descriptionCheckbox)
                .moveByOffset(-300, 0)
                .pause(1000)
                .click()
                .pause(2000)
                .build()
                .perform();
        waits.waitForElementInvisibility(descriptionCheckbox);
    }

    public boolean isDescriptionVisible() {
        return utils.isElementPresent(description);
    }

    public void selectStatus(String status) {
        String path = "//select[@id=\"EIM_AlertsSearch__STATUS_ID\"]/option[contains(text(),\"" + status + "\")]";
        waits.waitForElementToBeClickable(activeFlag);
        utils.selectElementByVisibleText(activeFlag, "Active");
        if (!utils.isElementPresent(By.xpath(path))) {
            utils.selectElementByVisibleText(activeFlag, "Inactive");
        }
        waits.waitForElementToBeClickable(By.xpath(path));
        utils.selectElementByVisibleText(alertStatus, status);
    }

    public void openAdditionalAttributesSection() {
        if (!activeFlag.isDisplayed()) {
            supplementaryAttributesLabel.click();
        }
    }

    /**
     * @param status
     */
    public void openAlertInStatus(String status) {
        boolean found = false;
        int row = 1;
        while (!found) {
            while (row <= 20 && !found) {
                String path = "(//tr/td[contains(text(),'" + status + "')]/preceding-sibling::"
                        + "td[contains(concat(' ',normalize-space(@class),' '),'ALERT_IDENTIFIER')]/a)[" + row + "]";
                waits.waitForElementToBeClickableAndClick(By.xpath(path));
                if (utils.isElementPresent(warning) && warning.isDisplayed()) {
                    new Actions(driver).pause(2000)
                            .moveToElement(backButton)
                            .click()
                            .build()
                            .perform();
                    row++;
                } else {
                    found = true;
                }
            }
            if (!found) {
                nextResultPage.click();
                row = 1;
            }
        }
    }

    public void openAlertFromListWithRow(String row) {
        String path = "(//td[contains(concat(' ',normalize-space(@class),' '),'ALERT_IDENTIFIER')]/a[" + row + "])";
        waits.waitForElementVisibility(By.xpath(path));
        WebElement firstAlert = driver.findElement(By.xpath(path));
        firstAlert.click();
    }

    public boolean isOrgUnitOptionPresent(String option) {
        try {
            new Select(organizationUnitDropDown).selectByVisibleText(option);
            return true;
        } catch (Exception e) {
            return false;
        }
    }

    public boolean isElementPresentOnPlusMinusList(String value) {
        String element = "//a[@aria-controls=\"EIM_AlertsSearchResults_interactiveListTable\"]"
                + "/span[contains(text(),\"" + value + "\")]";
        if (utils.isElementPresent(By.xpath(element))) {
            waits.waitForElementVisibility(By.xpath(element));
            return driver.findElement(By.xpath(element)).isDisplayed();
        } else {
            return false;
        }
    }

    private void waitForProcessingToFinish() {
        try {
            waits.waitForElementVisibility(processingField);
            waits.waitForElementInvisibility(processingField);
        } catch (Exception ignored) {
        }
    }

    public int getNumberOfCharsScenarioNamePopup() {
        waits.waitForElementVisibility(scenarioNameShowMore);
        Actions action = new Actions(driver);
        action.moveToElement(scenarioNameShowMore).perform();
        waits.waitForElementVisibility(scenarioNamePopupMessage);
        action.moveToElement(scenarioNameFilterField).perform();
        return scenarioNamePopupMessage.getText().length();
    }

    public void filterResultsTableByScenarioName(String value) {
        waits.waitForElementVisibility(scenarioNameFilterField);
        scenarioNameFilterField.clear();
        scenarioNameFilterField.sendKeys(value);
        waitForProcessingToFinish();
    }

    public String getFirstCreationDate() {
        if (utils.isElementPresent(processingField)) {
            waitForProcessingToFinish();
        }
        waits.waitForElementVisibility(firstCreationDate);
        return firstCreationDate.getText();
    }

    private void expandSupplementaryAttributesLabel() {
        if (!activeFlag.isDisplayed()) {
            supplementaryAttributesLabel.click();
        }
    }

    public void listAllAlertsWithTfFlag() {
        try {
            waits.waitForElementVisibility(tfFlagComboBox, 2);
            utils.selectElementByVisibleText(tfFlagComboBox, "Yes");
        } catch (Exception e) {
            waits.waitForElementToBeClickableAndClick(flagAttributesSubsectionExpander);
            waits.waitForElementVisibility(tfFlagComboBox, 2);
            utils.selectElementByVisibleText(tfFlagComboBox, "Yes");
        }
        waits.waitForElementToBeClickableAndClick(searchButton);
    }

    public List<WebElement> getListOfPrioritiesOfListedAlerts() {
        waits.waitForElementInvisibility(processingField);
        waits.waitForElementVisibility(alertsSearchResultsTable);
        return alertsSearchResultsTable.findElements(
                By.xpath(".//td[contains(@class,'PRIORITY_SORT')]/span"));
    }

    public void listAllAlerts() {
        waits.waitForElementVisibility(searchAlertId);
        searchAlertId.sendKeys("*A*");
        waits.waitForElementToBeClickableAndClick(searchButton);
    }

    public void filterListWithStatus(String alertStatus) {
        waits.waitForElementInvisibility(processing);
        waits.waitForElementVisibility(alertStatusFilterInput);
        alertStatusFilterInput.clear();
        alertStatusFilterInput.sendKeys(alertStatus);
        alertStatusFilterInput.sendKeys(Keys.ENTER);
        waits.waitForElementInvisibility(processing);
    }

    public void filterListWithAssignee(String assignedTo) {
        waits.waitForElementInvisibility(processing);
        waits.waitForElementVisibility(alertAssigneeFilterInput);
        alertAssigneeFilterInput.clear();
        alertAssigneeFilterInput.sendKeys(assignedTo);
        alertAssigneeFilterInput.sendKeys(Keys.ENTER);
        waits.waitForElementInvisibility(processing);
    }

    public void selectFirstNotLockedAlert() throws Exception {
        waits.waitForElementInvisibility(processing);
        waits.waitForElementVisibility(allAlertsTable);
        List<WebElement> rows = allAlertsTable.findElements(
                By.xpath(".//tbody/tr[@role='row']"));
        if (rows.isEmpty()) {
            throw new Exception("All alerts table is empty!");
        }
        for (WebElement row : rows) {
            try {
                row.findElement(By.xpath(".//img[@alt='Row locked']"));
            } catch (NoSuchElementException e) {
                row.findElement(By.xpath(".//td[contains(@class,'ALERT_IDENTIFIER')]/a")).click();
                break;
            }
        }
    }
}

