package com.netreveal.pages.menuItems.GroupWork;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.AllAlerts;
import com.netreveal.support.SimpleSupport;
import com.util.valuesMaps.MapsOfAltsOfImg;
import com.util.valuesMaps.MapsOfNames;
import org.openqa.selenium.By;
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

    @FindBy(xpath = "//tr/td[contains(concat(' ',normalize-space(@class),' '),\'ALERT_IDENTIFIER\')]//a")
    private WebElement firstalertInTable;

    //to change on xpath
    @FindBy(id = "Search")
    private WebElement searchButton;

    //to change on xpath
    @FindBy(id = "back")
    private WebElement backButton;

    //to change on xpath
    @FindBy(id = "EIM_AlertsSearchResults_interactiveListTable")
    private WebElement alertsSearchResultsTable;

    @FindBy(xpath = "//*[contains(@name,\'DOMAIN_ID\')]")
    private WebElement typeSubTypeDropDownSelect;

    //to change on xpath
    @FindBy(id = "EIM_AlertsSearch__ORGUNIT_ID")
    private WebElement organizationUnitDropDown;

    @FindBy(xpath = "//div[contains(@class,\'SectionDivider DividerSame\')]"
            + "[contains(.,\'Supplementary Attributes\')]/a")
    private WebElement supplementaryAttributes;

    @FindBy(xpath = "//span[text()=\"+/- Columns\"]")
    private WebElement plusMinusColumns;

    @FindBy(xpath = "//span[text()=\"Description\"]/preceding-sibling::input")
    private WebElement descriptionCheckbox;

    @FindBy(xpath = "//div[text()=\"Description\"]")
    private WebElement descriptionLabel;

    @FindBy(xpath = "//*[contains(@name,\'ACTIVE_FLAG\')]")
    private WebElement activeFlag;

    @FindBy(id = "EIM_AlertsSearchResults_interactiveListTable_processing")
    private WebElement processingField;

    //change to xpath
    @FindBy(id = "Rechercher_spanicon")
    private WebElement rechercherButton;

    @FindBy(xpath = "//div[@class=\'warning\']")
    private WebElement warning;

    @FindBy(xpath = ("//div[text()=\'Description\']"))
    private WebElement description;

    @FindBy(xpath = "//a[text()[normalize-space()=\'Next\']]")
    private WebElement nextResultPage;

    @FindBy(id = "EIM_AlertsSearchResults_interactiveListTable_EIM_ScenarioNameExtended_filterCell_0")
    private WebElement scenarioNameFilterField;

    @FindBy(id = "popup_EIM_AlertsSearchResultsrow0__EIM_ScenarioNameExtended__EIM_Description_PopupScenarioName")
    private WebElement scenarioNameShowMore;

    @FindBy(xpath = "//div[@id=\'EIM_Description_PopupScenarioName\']"
            + "//span[@class=\'pairRight fieldspan_EIM_ScenarioName_PopupScenarioName noLabel \']")
    private WebElement scenarioNamePopupMessage;
    
    @FindBy(xpath = "(//td[contains(concat(\' \',normalize-space(@class),\' \'),\'CREATION_TIMESTAMP\')])[1]")
    private WebElement firstCreationDate;

    @FindBy(xpath = "//tbody/tr/td/input[@type=\'checkbox\']")
    private WebElement checkFirstRow;

    @FindBy(xpath = "//div[@class=\'error\']")
    private WebElement errorPrompt;

    @FindBy(xpath = "(//td[contains(@class,\'ALERT_IDENTIFIER\')]//a)[1]")
    private WebElement firstAlertOnList;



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

    /**
     * @param mapList
     */
    public void fillAllAlertsFields(AllAlerts allAlerts, List<Map<String, String>> mapList) {
        expandSupplementaryAttributesLabel();
        clickClear();
        for (Map<String, String> aList : mapList) {
            String field = aList.get("field");
            String value = aList.get("value");
            if (value != null) {
                WebElement element = returnWebElementByNameValue(field.toLowerCase());
                if (doesElementHaveDropdown(element)) {
                    waits.waitForElementVisibility(element);
                    selectElementByVisibleText(element, value);
                } else if (field.equals("Alert ID")) {
                    waits.waitForElementVisibility(element);
                    fillSearchAlertIdField(value, element);
                } else {
                    waits.waitForElementVisibility(element);
                    element.sendKeys(allAlerts.getDateFrom());
                }
            }
        }
    }

    private WebElement returnWebElementByNameValue(String nameFieldValue) {
        return mapFunction.returnWebElementFromMapOrAllMapValues(MapsOfNames.MAP_OF_ALERT_NAME_FIELDS_ALL_ALERTS,
                nameFieldValue);
    }

    public void fillSearchAlertIdField(String id) {
        WebElement element = returnWebElementByNameValue("alert id");
        String lowerId = id.toLowerCase();
        if (!commonDataContainer.getValue(lowerId).isEmpty()) {
            element.sendKeys(commonDataContainer.getValue(lowerId));
        } else {
            element.sendKeys(commonDataContainer.getValue(id));
        }
    }
    
    public void fillSearchAlertIdField(String id, WebElement element) {
        String lowerId = id.toLowerCase();
        if (!commonDataContainer.getValue(lowerId).isEmpty()) {
            element.sendKeys(commonDataContainer.getValue(lowerId));
        } else {
            element.sendKeys(commonDataContainer.getValue(id));
        }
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

    /**
     *
     */
    public void openNotLockedAlert() {
        boolean found = false;
        int row = 1;
        while (!found) {
            while (row <= 20 && !found) {
                String path = "(//tr/td[contains(concat(' ',normalize-space(@class),' '),'ALERT_IDENTIFIER')]/a)["
                        + row + "]";
                waits.waitForElementToBeClickableAndClick(By.xpath(path));
                //if (utils.isElementPresent(warning) && warning.isDisplayed()) {
                if (utils.isElementPresent(warning)) {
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

    /**
     *
     */
    public void checkNotLockedAlert() {
        int foundCount = 0;
        int row = 1;
        int requiredNumberOfFound = 2;
        while (foundCount < requiredNumberOfFound) {
            while (row <= 20 && foundCount < requiredNumberOfFound) {
                waits.waitForElementVisibility(firstalertInTable);
                if (!isAlertLocked(row)) {
                    foundCount++;
                    clickOnCheckboxByRow(row);
                    saveAlertIdByRow(row,foundCount + "");
                }
                row++;
            }
            if (foundCount < requiredNumberOfFound) {
                row = 1;
                nextResultPage.click();
            }
        }
    }

    /**
     *
     */
    public void checkNotLockedAlert(String amountToFound) {
        int foundCount = 0;
        int row = 1;
        int requiredNumberOfFound = new Integer(amountToFound);
        while (foundCount < requiredNumberOfFound) {
            while (row <= 20 && foundCount < requiredNumberOfFound) {
                waits.waitForElementVisibility(firstalertInTable);
                if (!isAlertLocked(row)) {
                    foundCount++;
                    clickOnCheckboxByRow(row);
                    saveAlertIdByRow(row,foundCount + "");
                }
                row++;
            }
            if (foundCount < requiredNumberOfFound) {
                row = 1;
                nextResultPage.click();
            }
        }
    }

    private boolean isAlertLocked(int rowNumber) {
        String path = "(//tr/td[contains(@class,\'ROW_LOCK\')])["
                + rowNumber + "]//img";
        try {
            utils.isElementPresent(driver.findElement(By.xpath(path)));
            return true;
        } catch (Exception e) {
            System.out.println("Alert is not locked on row number " + rowNumber);
            return false;
        }
    }

    private void clickOnCheckboxByRow(int rowNumber) {
        String path = "(//td/*[contains(@type,\'checkbox\')])["
                + rowNumber + "]";
        driver.findElement(By.xpath(path)).click();
    }

    private void saveAlertIdByRow(int rowNumber,String namePart) {
        WebElement element = driver.findElement(By.xpath("(//td[contains(@class,\'ALERT_IDENTIFIER\')]/*)["
                + rowNumber + "]"));
        waits.waitForElementVisibility(element);
        commonDataContainer.putValue("alert_" + namePart, element.getText());
    }

    public void clickFirstAlert() {
        waits.waitForElementToBeClickableAndClick(firstalertInTable);
    }

    public void printsValues(String rowNumber) {
        String rowPath = "(//td[contains(concat(' ',normalize-space(@class),' '),'ALERT_IDENTIFIER')]/a["
                + rowNumber + "]/parent::td/parent::tr)";
        WebElement element = driver.findElement(By.xpath(rowPath));
        String text = element.findElement(By.xpath(""
                + ".//td[contains(concat(' ',normalize-space(@class),' '),'ALERT_IDENTIFIER')]/a"
        )).getText();
        boolean locked = utils.isElementPresent(element.findElement(By.xpath(""
                + ".//td[contains(concat(' ',normalize-space(@class),' '),'ROW_LOCK')]")));
        boolean hasCheckbox = utils.isElementPresent(element.findElement(By.xpath(""
                + ".//td[contains(concat(' ',normalize-space(@class),' '),'check')]")));
        System.out.println(">>>>" + text + " locked: " + locked + " has checkbox: " + hasCheckbox);
        System.out.println();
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
        boolean found = false;
        WebElement element = null;
        if (utils.isElementPresent(processingField)) {
            waitForProcessingToFinish();
        }
        while (!found) {
            waits.waitForElementVisibility(firstCreationDate);
            for (int x = 1; x < 20; x++) {
                element = driver.findElement(By.xpath("(//td[contains(concat(\" \",normalize-space(@class),"
                        + "\" \"),\"CREATION_TIMESTAMP\")])[" + x + "]"));
                if (!element.getText().equals("")) {
                    found = true;
                    break;
                }
            }
            nextResultPage.click();
        }
        return element.getText();
    }

    private void expandSupplementaryAttributesLabel() {
        if (!activeFlag.isDisplayed()) {
            waits.waitForElementToBeClickableAndClick(supplementaryAttributes);
        }
    }

    public void fillTypeSubType(String type) {
        if (!typeSubTypeDropDownSelect.isDisplayed()) {
            waits.waitForElementToBeClickableAndClick(supplementaryAttributes);
        }
        waits.waitForElementVisibility(typeSubTypeDropDownSelect);
        selectElementByVisibleText(typeSubTypeDropDownSelect, type);
    }

    public boolean theAlertStatusIs(String alertId, String status) {
        if (alertId.toLowerCase().equals("saved")) {
            alertId = commonDataContainer.getValue("alertId");
        }
        return utils.isElementPresent(By.xpath("//a[contains(text(),\"" + alertId + "\")]"
                + "/parent::td"
                + "/following-sibling::td[@class=\" STATUS_CODE\" and contains(text(),\"" + status + "\")]"));
    }

    public String performMultiActionByMAName(String MAName) {
        return mapFunction.returnStringFromMapImgOrAllMapValues(MapsOfAltsOfImg.MAP_OF_IMG_ALTS_MA_ALERTS,
                MAName);
    }

    public void checkFirstAlertOnList() {
        waits.waitForElementToBeClickableAndClick(checkFirstRow);
    }

    public boolean checkIsErrorPromptVisible() {
        return checkIsPromptVisibleByWebElementAndMessage(errorPrompt,"CFG-10059");
    }

    public void clickOnFirstAlertOnList() {
        waits.waitForElementToBeClickableAndClick(firstAlertOnList);
    }
}

