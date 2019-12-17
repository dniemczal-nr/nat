package com.netreveal.pages.menuItems.MyWork.MyAlerts;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.MyAlerts;
import com.netreveal.support.MyCases;
import com.netreveal.support.SimpleSupport;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.interactions.Actions;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.Select;

import java.util.List;
import java.util.Map;

public class MyAlertsPage extends CommonNetRevealPage<MyAlertsPage> {
    public static MyAlertsPage initMyAlertsPage() {
        return new MyAlertsPage().get();
    }

    @FindBy(xpath = "//th[@class=\"AGE_IN_DAYS sorting ui-state-default\"]/div[@class=\"DataTables_sort_wrapper\"]")
    private WebElement ageInDaysColumn;

    @FindBy(xpath = "//span[text()=\"+/- Columns\"]")
    private WebElement plusMinusColumns;

    @FindBy(xpath = "//span[text()=\"Description\"]/preceding-sibling::input")
    private WebElement descriptionCheckbox;

    @FindBy(xpath = "//div[@class=\"DTTT_collection_background\"]")
    private WebElement background;

    @FindBy(xpath = "//div[text()=\"Description\"]")
    private WebElement descriptionLabel;

    @FindBy(id = "EIM_MyAlertsSearch__ORGUNIT_ID")
    private WebElement organizationUnitDropDown;

    @FindBy(id = "Search_spanicon")
    private WebElement searcherButton;

    @FindBy(id = "clear_spanicon")
    private WebElement clearButton;

    @FindBy(id = "EIM_MyAlertsSearchResults_1_interactiveListTable_processing")
    private WebElement processingField;

    @FindBy(id = "EIM_MyAlertsSearchResults_1_interactiveListTable_wrapper")
    private WebElement alertsSearchResultsTable;

    @FindBy(id = "Search")
    private WebElement searchButton;

    @FindBy(xpath = "//a[@class=\"minMaxButton\"]")
    private WebElement minMaxButton;

    @FindBy(id = "EIM_MyAlertsSearch_6__EIM_FilterMyAlertsIDentifier_6")
    private WebElement searchAlertId;

    @FindBy(id = "EIM_MyAlertsSearch_6__EIM_SearchMyAlertCreatedBetween_6__FROM")
    private WebElement createdBetweenFrom;

    @FindBy(xpath = "//td[@id=\"EIM_MyAlertsSearchResults_interactiveListTable_EIM_ScenarioNameExtended_filterCell\"]"
            + "/input")
    private WebElement scenarioNameFilterField;

    @FindBy(id = "popup_EIM_MyAlertsSearchResultsrow0__EIM_ScenarioNameExtended__EIM_Description_PopupScenarioName")
    private WebElement scenarioNameShowMore;

    @FindBy(xpath = "//div[@id=\"EIM_Description_PopupScenarioName\"]"
            + "//span[@class=\"pairRight fieldspan_EIM_ScenarioName_PopupScenarioName noLabel \"]")
    private WebElement scenarioNamePopupMessage;

    @FindBy(id = "EIM__AllAlerts_SupplementaryAttributes")
    private WebElement supplementaryAttributesLabel;

    @FindBy(id = "EIM_MyAlertsSearch_6__STATUS_ID")
    private WebElement alertStatus;

    @FindBy(xpath = "//li[@class=\"live_button\"]")
    private WebElement myAlertsSerachMaximiseWindow;

    @FindBy(xpath = "(//td[contains(concat('',normalize-space(@class),' '),'ALERT_IDENTIFIER')]/a)[1]")
    private WebElement firstAvailableAlert;

    @FindBy(id = "EIM_MyAlertsSearch_6__DOMAIN_ID")
    private WebElement typeSubTypeDropDown;

    @FindBy(id = "EIM_FilterMyAlertsLinkedTo_6")
    private WebElement linkedToSection;

    @FindBy(id = "EIM_MyAlertsSearch_6__REASON_RESOURCE_KEY")
    private WebElement alertReasonDropDown;

    @FindBy(id = "EIM_MyAlertsSearchResults_1_interactiveListTable_EIM_CustomerRiskRate_2_filterCell_0")
    private WebElement customerRiskRateFilterCell;

    @FindBy(id = "EIM_MyAlertsSearchResults_1_interactiveListTable_EIM_BranchName_2_filterCell_0")
    private WebElement branchFilterCell;

    @FindBy(id = "EIM_MyAlertsSearchResults_1_interactiveListTable_EIM_MyAlertList_EmployeeName_1_filterCell_0")
    private WebElement relationshipManagerFilterCell;

    @FindBy(xpath = "//td[@id=\"EIM_MyAlertsSearchResults_1_interactiveListTable_EIM_CaseStatus_1_filterCell\"]"
            + "/span[@class=\"ui-combobox\"]"
            + "/input[@class=\"ui-widget ui-widget-content ui-corner-left ui-combobox-input ui-autocomplete-input\"]")
    private WebElement caseStatusFilterCell;

    @FindBy(xpath = "//td[@id=\"EIM_MyAlertsSearchResults_1_interactiveListTable_EIM_CaseStatus_1_filterCell\"]"
            + "/span[@class=\"ui-combobox\"]/button[@class=\"ui-button ui-widget ui-button-icon-only "
            + "ui-corner-right ui-button-icon ui-combobox-button\"]"
            + "/span[@class=\"ui-button-icon ui-icon ui-icon-triangle-1-s\"]")
    private WebElement caseStatusFilterArrowToDropdown;

    @FindBy(id = "EIM_MyAlertsSearchResults_1_interactiveListTable_EIM_CaseReason_1_filterCell_0")
    private WebElement caseReasonFilterCell;

    @FindBy(id = "EIM_MyAlertsSearchResults_1_interactiveListTable_EIM_PepFlag_2_filterCell_0")
    private WebElement pepFilterCell;

    @FindBy(id = "EIM_MyAlertsSearchResults_1_interactiveListTable_EIM_RcaFlag_2_filterCell_0")
    private WebElement rcaFilterCell;

    public Boolean checkOpenForColumn(String name) {
        return ageInDaysColumn.getText().equals(name);
    }

    public void clickSearch() {
        if (utils.isElementPresent(searchButton)) {
            searchButton.click();
        } else {
            searcherButton.click();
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

    public void selectColumnToBeVisible(String column) {
        waits.waitForElementToBeClickable(plusMinusColumns);
        clickColumnIfNotSelectedOnPlusMinusDropdown(column);
        clickColumnOnPlusMinusDropdown(column);
        String labelPath = "//div[text()=\"" + column + "\"]";
        WebElement columnLabel = driver.findElement(By.xpath(labelPath));
        waits.waitForElementVisibility(columnLabel);
        if (utils.isElementPresent(processingField)) {
            waits.waitForElementInvisibility(processingField, 10);
        }
    }

    public void selectColumnToBeInvisible(String column) {
        String checkboxPath = "//span[text()=\"" + column + "\"]/preceding-sibling::input";
        WebElement columnCheckbox = driver.findElement(By.xpath(checkboxPath));
        waits.waitForElementToBeClickableAndClick(plusMinusColumns);
        try {
            waits.waitForElementToBeClickable(columnCheckbox);
            if (columnCheckbox.isSelected()) {
                columnCheckbox.click();
            }
        } catch (Exception e) {
            System.out.println("Could not find the checkbox for the column");
        }
        clickColumnOnPlusMinusDropdown(column);
    }

    public void clickColumnIfNotSelectedOnPlusMinusDropdown(String column) {
        String checkboxPath = "//span[text()=\"" + column + "\"]/preceding-sibling::input";
        WebElement columnCheckbox = driver.findElement(By.xpath(checkboxPath));
        waits.waitForElementToBeClickableAndClick(plusMinusColumns);
        try {
            waits.waitForElementToBeClickable(By.xpath(checkboxPath));
            if (!columnCheckbox.isSelected()) {
                columnCheckbox.click();
            }
        } catch (Exception e) {
            System.out.println("Could not find the checkbox for the column");
        }
    }

    public void clickColumnOnPlusMinusDropdown(String column) {
        String checkboxPath = "//span[text()=\"" + column + "\"]/preceding-sibling::input";
        WebElement columnCheckbox = driver.findElement(By.xpath(checkboxPath));
        waits.waitForElementToBeClickable(columnCheckbox);
        new Actions(driver).moveToElement(columnCheckbox)
                .moveByOffset(-300, 0)
                .pause(1000)
                .click()
                .pause(2000)
                .build()
                .perform();
        waits.waitForElementInvisibility(columnCheckbox);
    }

    public boolean isColumnVisible(String column) {
        String columnPath = "//div[text()=\"" + column + "\"]";
        return utils.isElementPresent(By.xpath(columnPath));
    }

    public boolean isOrgUnitOptionPresent(String option) {
        try {
            if (!organizationUnitDropDown.isDisplayed()) {
                minMaxButton.click();
            }
            waits.waitForElementToBeClickable(organizationUnitDropDown);
            new Select(organizationUnitDropDown).selectByVisibleText(option);
            return true;
        } catch (Exception e) {
            return false;
        }
    }

    public void openAlertFromListWithRow(String row) {
        String path = "(//td[@class=\" ALERT_IDENTIFIER\"]/a)[" + row + "]";
        waits.waitForElementVisibility(By.xpath(path));
        driver.findElement(By.xpath(path)).click();
    }

    public void fillMyAlertsFields(MyCases myAlerts) {
        waits.waitForElementVisibility(createdBetweenFrom);
        createdBetweenFrom.sendKeys(myAlerts.getCreateBetweenFrom());
    }

    public void fillDateFromField(String date) {
        if (utils.isElementPresent(createdBetweenFrom)) {
            waits.waitForElementToBeClickableAndClick(minMaxButton);
        }
        waits.waitForElementToBeClickable(createdBetweenFrom);
        createdBetweenFrom.clear();
        createdBetweenFrom.sendKeys(date);
    }

    public void fillSearchAlertIdField(String id) {
        searchAlertId.sendKeys(id);
    }

    public boolean isDescriptionVisible() {
        return utils.isElementPresent(descriptionLabel);
    }

    private void waitForProcessingToFinish() {
        waits.waitForElementVisibility(processingField);
        waits.waitForElementInvisibility(processingField);
    }

    public int getNumberOfCharsScenarioNamePopup() {
        waits.waitForElementVisibility(scenarioNameShowMore);
        Actions action = new Actions(driver);
        action.moveToElement(scenarioNameShowMore).perform();
        waits.waitForElementVisibility(scenarioNamePopupMessage);
        action.moveToElement(searchAlertId).perform();
        return scenarioNamePopupMessage.getText().length();
    }

    public void filterResultsTableByScenarioName(String value) {
        waits.waitForElementToBeClickable(scenarioNameFilterField);
        scenarioNameFilterField.clear();
        scenarioNameFilterField.sendKeys(value);
        waitForProcessingToFinish();
    }

    public List<WebElement> getListOfAlertsSearchResults() {
        String listXpath = SimpleSupport
                .getXpathForListOfElementInElement(alertsSearchResultsTable.getAttribute("id"));
        waits.waitForElementInvisibility(processingField);
        waits.waitForElementVisibility(By.xpath(listXpath));
        return driver.findElements(By.xpath(listXpath));
    }

    public void selectStatus(String status) {
        String path = "//select[@id=\"EIM_MyAlertsSearch_6__STATUS_ID\"]/option[contains(text(),\"" + status + "\")]";
        waits.waitForElementToBeClickableAndClick(By.xpath(path));
    }

    public void selectType(String type) {
        String path = "//select[@id=\"EIM_MyAlertsSearch_6__DOMAIN_ID\"]/option[contains(text(),\"" + type + "\")]";
        waits.waitForElementToBeClickableAndClick(By.xpath(path));
    }

    public void openSearchMyAlertsWindow() {
        waits.waitForElementToBeClickableAndClick(myAlertsSerachMaximiseWindow);
    }

    public void selectFirstAvailableAlert() {
        waits.waitForElementToBeClickableAndClick(firstAvailableAlert);
    }

    public void maximiseSearchWindow() {
        waits.waitForElementToBeClickableAndClick(minMaxButton);
    }

    public void maximiseLinkedToSection() {
        waits.waitForElementToBeClickableAndClick(linkedToSection);
    }

    public boolean isSearchForMyAlertsMaximized() {
        waits.waitForElementToBeClickable(linkedToSection);
        return (searchAlertId.isDisplayed()
                && clearButton.isDisplayed()
                && searcherButton.isDisplayed()
                && createdBetweenFrom.isDisplayed());
    }

    /**
     * This function fill in the search criteria on My Alerts screen
     */
    public void fillAllAlertsFields(MyAlerts myAlerts, List<Map<String, String>> mapList) {
        for (Map<String, String> aList : mapList) {
            String field = aList.get("field");
            String value = aList.get("value");
            if (value != null) {
                switch (field) {
                    case "Type/Sub-Type":
                        waits.waitForElementVisibility(typeSubTypeDropDown);
                        utils.selectElementByVisibleText(typeSubTypeDropDown, myAlerts.getTypeSubType());
                        break;
                    case "Alert ID":
                        waits.waitForElementVisibility(searchAlertId);
                        searchAlertId.clear();
                        searchAlertId.sendKeys(myAlerts.getSearchAlertId());
                        break;
                    case "Date From":
                        waits.waitForElementVisibility(createdBetweenFrom);
                        createdBetweenFrom.clear();
                        createdBetweenFrom.sendKeys(myAlerts.getDateFrom());
                        break;
                    default:
                        break;
                }
            }
        }
    }

    /**
     * Function which allows to use dynamic filter on the result section of search screen
     */
    public void dynamicallyFilterBasedOnTheColumn(MyAlerts myAlerts, List<Map<String, String>> mapList) {
        for (Map<String, String> aList : mapList) {
            String field = aList.get("field");
            String value = aList.get("value");
            if (value != null) {
                switch (field) {
                    case "Customer Risk Rate":
                        waits.waitForElementVisibility(customerRiskRateFilterCell);
                        customerRiskRateFilterCell.clear();
                        customerRiskRateFilterCell.sendKeys(myAlerts.getCustomerRiskRate());
                        break;
                    case "Branch":
                        waits.waitForElementVisibility(branchFilterCell);
                        branchFilterCell.clear();
                        branchFilterCell.sendKeys(myAlerts.getBranch());
                        break;
                    case "Relationship Manager":
                        waits.waitForElementVisibility(relationshipManagerFilterCell);
                        relationshipManagerFilterCell.clear();
                        relationshipManagerFilterCell.sendKeys(myAlerts.getRelationshipManager());
                        break;
                    case "Case Status":
                        waits.waitForElementVisibility(caseStatusFilterCell);
                        caseStatusFilterCell.clear();
                        caseStatusFilterCell.sendKeys(myAlerts.getCaseStatus());
                        waits.waitForElementToBeClickableAndClick(caseStatusFilterArrowToDropdown);
                        break;
                    case "Case Reason":
                        waits.waitForElementVisibility(caseReasonFilterCell);
                        caseReasonFilterCell.clear();
                        caseReasonFilterCell.sendKeys(myAlerts.getCaseReason());
                        break;
                    case "PEP":
                        waits.waitForElementVisibility(pepFilterCell);
                        pepFilterCell.clear();
                        pepFilterCell.sendKeys(myAlerts.getPep());
                        break;
                    case "RCA":
                        waits.waitForElementVisibility(rcaFilterCell);
                        rcaFilterCell.clear();
                        rcaFilterCell.sendKeys(myAlerts.getRca());
                        break;
                    default:
                        break;
                }
            }
        }
    }
}