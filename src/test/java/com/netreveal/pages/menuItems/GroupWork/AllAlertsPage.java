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

import java.util.*;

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

    @FindBy(xpath = "//a[@class='fg-button ui-button ui-state-default next']")
    private WebElement alertsSearchResultsTableNextActiveButton;

    @FindBy(id = "ToolTables_EIM_AlertsSearchResults_interactiveListTable_8")
    private WebElement columnsButton;

    @FindBy(id = "ToolTables_EIM_AlertsSearchResults_interactiveListTable_20")
    private WebElement fiscalFlagColumnSelector;

    @FindBy(id = "ToolTables_EIM_AlertsSearchResults_interactiveListTable_13")
    private WebElement branchColumnSelector;

    @FindBy(id = "ToolTables_EIM_AlertsSearchResults_interactiveListTable_23")
    private WebElement kycSegmentColumnSelector;

    @FindBy(id = "ToolTables_EIM_AlertsSearchResults_interactiveListTable_26")
    private WebElement marketColumnSelector;

    @FindBy(id = "ToolTables_EIM_AlertsSearchResults_interactiveListTable_28")
    private WebElement orgUnitColumnSelector;

    @FindBy(id = "ToolTables_EIM_AlertsSearchResults_interactiveListTable_14")
    private WebElement businessLineColumnSelector;

    @FindBy(id = "ToolTables_EIM_AlertsSearchResults_interactiveListTable_19")
    private WebElement fsIncidentColumnSelector;

    @FindBy(id = "EIM_AlertsSearchResults_interactiveListTable_processing")
    private WebElement alertSearchResultsTableProcessing;

    @FindBy(id = "EIM_AlertsSearch__DOMAIN_ID")
    private WebElement typeSubTypeDropDown;

    @FindBy(id = "EIM_AlertsSearch__EIM_SearchCaseNane")
    private WebElement caseNameInput;

    @FindBy(id = "EIM_AlertsSearch__FISCAL_FLAG")
    private WebElement fiscalFlagTypeDropDown;

    @FindBy(id = "EIM_AlertsSearch__SOURCE_SYSTEM")
    private WebElement alertSourceDropDown;

    @FindBy(id = "EIM_AlertsSearch__CUSTOMER_SEGMENT_1")
    private WebElement kycSegmentDropDown;

    @FindBy(id = "EIM_AlertsSearch__FISCAL_FLAG")
    private WebElement fiscalFlagDropDown;

    @FindBy(id = "EIM_AlertsSearch__BUSINESS_SEGMENT_2")
    private WebElement businessLineDropDown;

    @FindBy(id = "EIM_AlertsSearch__ORGUNIT_ID")
    private WebElement orgUnitLineDropDown;

    @FindBy(id = "EIM_AlertsSearch__BRANCH_ID")
    private WebElement branchDropDown;

    @FindBy(id = "EIM_AlertsSearch__BGL_MARKET_NAME")
    private WebElement marketDropDown;

    @FindBy(xpath = "//span[contains(@class,'Business_Group')]")
    private WebElement businessGroupElement;

    @FindBy(xpath = "//span[contains(@class,'Q24')]")
    private WebElement q24Element;

    @FindBy(xpath = "//span[contains(@class,'RAPAT_FLAG')]")
    private WebElement rapatFlagElement;

    @FindBy(xpath = "//span[contains(@class,'AlertSubCategory')]")
    private WebElement subCategoryElement;

    @FindBy(id = "EIM_AlertsSearch__ORGUNIT_ID")
    private WebElement organizationUnitDropDown;

    @FindBy(id = "EIM_AlertsSearch__EIM_SMAlertScenario")
    private WebElement scenarioTextbox;

    @FindBy(id = "EIM__AllAlerts_SupplementaryAttributes")
    private WebElement supplementaryAttributesLabel;

    @FindBy(id = "EIM_SearchLinkedTo")
    private WebElement linkedToAttributesLabel;

    @FindBy(id = "F_EIM_AlertSearchFlagAttributes")
    private WebElement flagAttributesAttributesLabel;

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

    @FindBy(xpath = "//div[@id='EIM_AlertsSearchResults_interactiveListTable_processing'"
            + " or @id='AML__SMAlertDetectionDetails_v45_interactiveListTable_processing']")
    private WebElement processing;

    @FindBy(xpath = "//td[@id=\"EIM_AlertsSearchResults_interactiveListTable_EIM_AlertStatusResourceKey_filterCell\"]"
            + "//input")
    private WebElement alertStatusFilterInput;

    @FindBy(id = "EIM_AlertsSearchResults_interactiveListTable_EIM_AlertAssignedTo_v32_filterCell_0")
    private WebElement alertAssigneeFilterInput;

    @FindBy(id = "EIM_AlertsSearchResults_interactiveListTable_EIM_AlertShortDescription_filterCell_0")
    private WebElement alertDescriptionFilterInput;

    @FindBy(id = "EIM_AlertsSearchResults_interactiveListTable_EIM_AlertId_2_filterCell_0")
    private WebElement alertIdentifierFilterInput;

    @FindBy(id = "EIM_AlertsSearch__EIM_SearchAlertCreatedBetween__FROM")
    private WebElement createdFromInput;

    @FindBy(id = "EIM_AlertsSearch__EIM_SearchAlertId")
    private WebElement alertIdentifierSearchInput;

    @FindBy(id = "EIM_AlertsSearchResults_interactiveListTable")
    private WebElement allAlertsTable;

    @FindBy(xpath = "//td[@id=\"EIM_AlertsSearchResults_interactiveListTable_F_EIM_AlertSearchMatchFSFlag_filterCell\"]"
            + "//input")
    private WebElement alertFsIncidentFilterInput;

    public void clickSearch() {
        if (utils.isElementPresent(searchButton)) {
            searchButton.click();
        } else {
            rechercherButton.click();
        }
        waits.waitForElementInvisibility(processing);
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
                switch (field.toLowerCase()) {
                    case "alert id":
                        waits.waitForElementVisibility(searchAlertId);
                        searchAlertId.clear();
                        searchAlertId.sendKeys(allAlerts.getSearchAlertId());
                        break;
                    case "alert source":
                        waits.waitForElementVisibility(alertSourceDropDown);
                        selectElementByVisibleText(alertSourceDropDown, allAlerts.getAlertSource());
                        break;
                    case "business line":
                        waits.waitForElementVisibility(businessLineDropDown);
                        selectElementByVisibleText(businessLineDropDown, allAlerts.getBusinessLine());
                        break;
                    case "branch":
                        waits.waitForElementVisibility(branchDropDown);
                        selectElementByVisibleText(branchDropDown, allAlerts.getBranch());
                        break;
                    case "date from":
                        waits.waitForElementVisibility(dateFrom);
                        dateFrom.clear();
                        dateFrom.sendKeys(allAlerts.getDateFrom());
                        break;
                    case "fiscal flag":
                        waits.waitForElementVisibility(fiscalFlagDropDown);
                        selectElementByVisibleText(fiscalFlagDropDown, allAlerts.getFiscalFlag());
                        break;
                    case "market":
                        waits.waitForElementVisibility(marketDropDown);
                        selectElementByVisibleText(marketDropDown, allAlerts.getMarket());
                        break;
                    case "kyc segment":
                        waits.waitForElementVisibility(kycSegmentDropDown);
                        selectElementByVisibleText(kycSegmentDropDown, allAlerts.getKycSegment());
                        break;
                    case "type/sub-type":
                        waits.waitForElementVisibility(typeSubTypeDropDown);
                        selectElementByVisibleText(typeSubTypeDropDown, allAlerts.getTypeSubType());
                        break;
                    case "org unit":
                        waits.waitForElementVisibility(orgUnitLineDropDown);
                        selectElementByVisibleText(orgUnitLineDropDown, allAlerts.getOrgUnit());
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

    public boolean isElementPresent(String element) {
        WebElement webElement;
        showAllSubsections();
        switch (element.toLowerCase()) {
            case "business group":
                webElement = businessGroupElement;
                break;
            case "sub-category":
                webElement = subCategoryElement;
                break;
            case "q24":
                webElement = q24Element;
                break;
            case "rapat flag":
                webElement = rapatFlagElement;
                break;
            default:
                webElement = null;
                break;
        }
        return utils.isElementPresent(webElement);
    }

    public void showAllSubsections() {
        if (!caseNameInput.isDisplayed()) {
            waits.waitForElementToBeClickableAndClick(linkedToAttributesLabel);
        }
        waits.waitForElementVisibility(caseNameInput, 300);
        if (!typeSubTypeDropDown.isDisplayed()) {
            waits.waitForElementToBeClickableAndClick(supplementaryAttributesLabel);
        }
        waits.waitForElementVisibility(typeSubTypeDropDown, 300);
        if (!fiscalFlagDropDown.isDisplayed()) {
            waits.waitForElementToBeClickableAndClick(flagAttributesAttributesLabel);
        }
        waits.waitForElementVisibility(fiscalFlagDropDown, 300);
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

    public int getNumberOfOptionsDropdown(String dropdownName) {
        WebElement dropdownElement = null;
        switch (dropdownName.toLowerCase()) {
            case "kyc segment":
                dropdownElement = kycSegmentDropDown;
                break;
            case "fiscal flag":
                dropdownElement = fiscalFlagDropDown;
                break;
            case "branch":
                dropdownElement = branchDropDown;
                break;
            case "market":
                dropdownElement = marketDropDown;
                break;
            case "business line":
                dropdownElement = businessLineDropDown;
                break;
            case "org unit":
                dropdownElement = orgUnitLineDropDown;
                break;
            default:
                break;
        }
        try {
            waits.waitForElementVisibility(dropdownElement);
            return new Select(dropdownElement).getOptions().size();
        } catch (Exception e) {
            return -1;
        }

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

    public String selectFirstNotLockedAlert() throws Exception {
        waits.waitForElementInvisibility(processing);
        waits.waitForElementVisibility(allAlertsTable);
        List<WebElement> rows = allAlertsTable.findElements(
                By.xpath(".//tbody/tr[@role='row']"));
        if (rows.isEmpty()) {
            throw new Exception("All alerts table is empty!");
        }
        WebElement alertLink = null;
        for (WebElement row : rows) {
            try {
                row.findElement(By.xpath(".//img[@alt='Row locked']"));
            } catch (NoSuchElementException e) {
                alertLink = row.findElement(By.xpath(".//td[contains(@class,'ALERT_IDENTIFIER')]/a"));
                break;
            }
        }
        String alertId = alertLink.getText();
        alertLink.click();
        return alertId;
    }

    public boolean isOptionVisibleInDropdown(String dropdownName, String option) {
        boolean isOptionVisibleOnDropdown = false;
        switch (dropdownName.toLowerCase()) {
            case "kyc segment":
                isOptionVisibleOnDropdown = utils.isOptionVisibleOnDropdown(kycSegmentDropDown, option);
                break;
            case "fiscal flag":
                isOptionVisibleOnDropdown = utils.isOptionVisibleOnDropdown(fiscalFlagDropDown, option);
                break;
            case "branch":
                isOptionVisibleOnDropdown = utils.isOptionVisibleOnDropdown(branchDropDown, option);
                break;
            case "market":
                isOptionVisibleOnDropdown = utils.isOptionVisibleOnDropdown(marketDropDown, option);
                break;
            case "business line":
                isOptionVisibleOnDropdown = utils.isOptionVisibleOnDropdown(businessLineDropDown, option);
                break;
            case "org unit":
                isOptionVisibleOnDropdown = utils.isOptionVisibleOnDropdown(orgUnitLineDropDown, option);
                break;
            default:
                break;
        }
        return isOptionVisibleOnDropdown;
    }

    /**
     * method that check from Matching Alerts one of properties
     *
     * @param expectedData Alert Property Description
     */
    public boolean verifyMatchingAlertsProperties(Map<String, String> expectedData) throws Exception {
        boolean alertCorrect = true;
        String propertyColumnClassName;
        WebElement columnSelector;
        ArrayList<String> propertyList = new ArrayList<>();
        HashSet<String> uniqueSet = new HashSet<String>();
        for (String key : expectedData.keySet()) {
            switch (key.toLowerCase()) {
                case "kyc segment":
                    propertyColumnClassName = "CUSTOMER_SEGMENT_1";
                    columnSelector = kycSegmentColumnSelector;
                    break;
                case "fiscal flag":
                    propertyColumnClassName = "FISCAL_FLAG";
                    columnSelector = fiscalFlagColumnSelector;
                    break;
                case "branch":
                    propertyColumnClassName = "BRANCH_NAME";
                    columnSelector = branchColumnSelector;
                    break;
                case "market":
                    propertyColumnClassName = "MARKET_NAME";
                    columnSelector = marketColumnSelector;
                    break;
                case "org unit":
                    propertyColumnClassName = "ORGUNIT";
                    columnSelector = orgUnitColumnSelector;
                    break;
                case "business line":
                    propertyColumnClassName = "BUSINESS_SEGMENT_2";
                    columnSelector = businessLineColumnSelector;
                    break;
                default:
                    throw new Exception("Exception: Property not recognised!");
            }
            propertyList = collectMatchingAlertsPropertyOnAllAlertsPage(propertyColumnClassName, columnSelector);
            uniqueSet.addAll(propertyList);
            if (!(uniqueSet.size() == 1 && uniqueSet.contains(expectedData.get(key)))) {
                alertCorrect = alertCorrect && false;
            }
        }
        return alertCorrect;
    }

    /**
     * method that collect from Matching Alerts one of properties
     */
    public ArrayList<String> collectMatchingAlertsPropertyOnAllAlertsPage(
            String propertyColumnClassName, WebElement columnSelector) {
        ArrayList<String> matchingAlertsPropertyList = new ArrayList<>();
        waits.waitForElementVisibility(alertsSearchResultsTable);
        waits.waitForElementInvisibility(processingField,300);
        if (!utils.isElementPresent(By.xpath(".//td[contains(@class,'" + propertyColumnClassName + "')]"))) {
            waits.waitForElementToBeClickableAndClick(columnsButton);
            waits.waitForElementToBeClickableAndClick(columnSelector);
        }
        waits.waitForElementInvisibility(processingField,300);
        List<WebElement> list = alertsSearchResultsTable.findElements(
                By.xpath(".//td[contains(@class,'" + propertyColumnClassName + "')]"));
        for (WebElement webElement : list) {
            matchingAlertsPropertyList.add(webElement.getText());
        }
        while (utils.isElementPresent(alertsSearchResultsTableNextActiveButton)) {
            waits.waitForElementToBeClickableAndClick(alertsSearchResultsTableNextActiveButton);
            waits.waitForElementVisibility(alertsSearchResultsTable);
            waits.waitForElementInvisibility(processingField,300);
            list.clear();
            list = alertsSearchResultsTable.findElements(
                    By.xpath(".//td[contains(@class,'" + propertyColumnClassName + "')]"));
            for (WebElement webElement : list) {
                matchingAlertsPropertyList.add(webElement.getText());
            }
        }
        return matchingAlertsPropertyList;
    }

    public void filterListWithDescription(String description) {
        waits.waitForElementInvisibility(processing);
        waits.waitForElementVisibility(alertDescriptionFilterInput);
        alertDescriptionFilterInput.clear();
        alertDescriptionFilterInput.sendKeys(description);
        alertDescriptionFilterInput.sendKeys(Keys.ENTER);
        waits.waitForElementInvisibility(processing);
    }

    public void filterListWithFsIncident(String fsIncident) {
        try {
            waits.waitForElementVisibility(alertFsIncidentFilterInput, 2);
        } catch (Exception e) {
            waits.waitForElementToBeClickableAndClick(columnsButton);
            waits.waitForElementToBeClickableAndClick(fsIncidentColumnSelector);
        }
        waits.waitForElementInvisibility(processing);
        waits.waitForElementVisibility(alertFsIncidentFilterInput);
        alertFsIncidentFilterInput.clear();
        alertFsIncidentFilterInput.sendKeys(fsIncident);
        alertFsIncidentFilterInput.sendKeys(Keys.ENTER);
        waits.waitForElementInvisibility(processing);
    }

}