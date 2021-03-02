package com.netreveal.pages.menuItems.myWork.myAlerts;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.SimpleSupport;
import com.netreveal.support.pages.MyCases;
import com.netreveal.support.pages.MyAlerts;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.interactions.Actions;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.Select;

import java.util.*;
import java.util.logging.Logger;

import static com.google.common.truth.Truth.assertThat;

public class MyAlertsPage extends CommonNetRevealPage<MyAlertsPage> {
    public static MyAlertsPage initMyAlertsPage() {
        return new MyAlertsPage().get();
    }

    @FindBy(xpath = "//span[contains(text(),'+/- Columns']")
    private WebElement plusMinusColumns;

    @FindBy(xpath = "//select[contains(@id,'ORGUNIT_ID')]")
    private WebElement organizationUnitDropDown;

    @FindBy(xpath = "//span[contains(@id,'clear')]")
    private WebElement clearButton;

    @FindBy(xpath = "//div[contains(@id,'interactiveListTable_processing')]")
    private WebElement processingField;

    @FindBy(xpath = "//div[contains(@id,'interactiveListTable_wrapper')]")
    private WebElement alertsSearchResultsTable;

    @FindBy(xpath = "//span[contains(@id,'Search')][contains(text(),'Search')]")
    private WebElement searchButton;

    @FindBy(xpath = "//a[contains(@class,'minMaxButton')]")
    private WebElement minMaxButton;

    @FindBy(xpath = "//input[contains(@id,'MyAlertsIDentifier')]")
    private WebElement searchAlertId;

    @FindBy(xpath = "//input[contains(@name,'CREATION_TIMESTAMP_FROM')]")
    private WebElement createdBetweenFrom;

    @FindBy(xpath = "(//td[contains(concat('',normalize-space(@class),' '),'ALERT_IDENTIFIER')]/a)[1]")
    private WebElement firstAvailableAlert;

    @FindBy(xpath = "//select[contains(@id,'DOMAIN_ID')]")
    private WebElement typeSubTypeDropDown;

    @FindBy(xpath = "//a[contains(@id,'MyAlertsLinkedTo')]")
    private WebElement linkedToSection;

    @FindBy(xpath = "//input[contains(@id,'interactiveListTable_EIM_CustomerRiskRate')]")
    private WebElement customerRiskRateFilterCell;

    @FindBy(xpath = "//input[contains(@id,'interactiveListTable_EIM_BranchName')]")
    private WebElement branchFilterCell;

    @FindBy(xpath = "//input[contains(@id,'interactiveListTable_EIM_MyAlertList_EmployeeName')]")
    private WebElement relationshipManagerFilterCell;

    @FindBy(xpath = "//td[contains(@id,'interactiveListTable_EIM_CaseStatus')]/span/input")
    private WebElement caseStatusFilterCell;

    @FindBy(xpath = "//td[contains(@id,'interactiveListTable_EIM_CaseStatus')]/span/button")
    private WebElement caseStatusFilterArrowToDropdown;

    @FindBy(xpath = "//input[contains(@id,'interactiveListTable_EIM_CaseReason')]")
    private WebElement caseReasonFilterCell;

    @FindBy(xpath = "//input[contains(@id,'interactiveListTable_EIM_PepFlag')]")
    private WebElement pepFilterCell;

    @FindBy(xpath = "//input[contains(@id,'interactiveListTable_EIM_RcaFlag')]")
    private WebElement rcaFilterCell;

    @FindBy(xpath = "//th[@class=\"AGE_IN_DAYS sorting ui-state-default\"]/div[@class=\"DataTables_sort_wrapper\"]")
    private WebElement ageInDaysColumn;

    @FindBy(xpath = "//span[text()=\"+/- Columns\"]")
    private WebElement plusMinusColumns;

    private static final String sDescriptionCheckbox = "//span[text()=\"Description\"]/preceding-sibling::input";
    @FindBy(xpath = sDescriptionCheckbox)
    private WebElement descriptionCheckbox;

    @FindBy(xpath = "//div[@class=\"DTTT_collection_background\"]")
    private WebElement background;

    @FindBy(xpath = "//div[text()=\"Description\"]")
    private WebElement descriptionLabel;

    @FindBy(id = "INS_MyAlertsSearch__ORGUNIT_ID")
    private WebElement organizationUnitDropDown;

    @FindBy(id = "Rechercher_spanicon")
    private WebElement rechercherButton;

    @FindBy(id = "EIM_MyAlertsSearchResults_interactiveListTable_processing")
    private WebElement processingField;

    @FindBy(id = "EIM_MyAlertsSearchResults_interactiveListTable_wrapper")
    private WebElement alertsSearchResultsTable;

    @FindBy(id = "Search")
    private WebElement searchButton;

    @FindBy(xpath = "//a[@class=\"minMaxButton\"]")
    private WebElement minMaxButton;

    private static final String sSearchAlertId = "EIM_MyAlertsSearch__EIM_FilterMyAlertsIDentifier";
    @FindBy(id = sSearchAlertId)
    private WebElement searchAlertId;

    @FindBy(id = "EIM_MyAlertsSearch__EIM_SearchMyAlertCreatedBetween__FROM")
    private WebElement createdBetweenFrom;

    @FindBy(xpath = "//td[@id=\"EIM_MyAlertsSearchResults_interactiveListTable_EIM_ScenarioNameExtended_filterCell\"]"
            + "/input")
    private WebElement scenarioNameFilterField;

    private static final String sScenarioNameShowMore =
            "popup_EIM_MyAlertsSearchResultsrow0__EIM_ScenarioNameExtended__EIM_Description_PopupScenarioName";
    @FindBy(id = sScenarioNameShowMore)
    private WebElement scenarioNameShowMore;

    @FindBy(xpath = "//div[@id=\"EIM_Description_PopupScenarioName\"]"
            + "//span[@class=\"pairRight fieldspan_EIM_ScenarioName_PopupScenarioName noLabel \"]")
    private WebElement scenarioNamePopupMessage;

    @FindBy(id = "EIM_buttonSection_14_context_alertEIM_Toolbar_Item_ContextSwitch_Alert0_dd_icon")
    private WebElement expandViewDropDownButton;

    @FindBy(xpath = "//span[contains(concat(' ',normalize-space(@class),' '),'collapsed') and @title = 'Maximise']")
    private WebElement maximiseButton;

    @FindBy(xpath = "//a[@id = 'INS_FilterMyAlertsDetails'"
            + "and contains(concat(' ',normalize-space(@class),' '),'collapsed')]")
    private WebElement coreAttributesExpander;

    @FindBy(xpath = "//a[@id = 'INS_FilterMyAlertsLinkedTo'"
            + "and contains(concat(' ',normalize-space(@class),' '),'collapsed')]")
    private WebElement linkedToExpander;

    public void clickSearch() {
        waits.waitForElementToBeClickableAndClick(searchButton);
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
        new Actions(driver).moveToElement(columnCheckbox);
    }

    public Boolean checkOpenForColumn(String name) {
        return ageInDaysColumn.getText().equals(name);
    }

    public void clickSearch() {
        if (utils.isElementPresent(searchButton)) {
            searchButton.click();
        } else {
            rechercherButton.click();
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
        new Actions(driver).moveToElement(driver.findElement(By.xpath(sDescriptionCheckbox)))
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
        new Actions(driver).moveToElement(driver.findElement(By.xpath(sDescriptionCheckbox)))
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
        action.moveToElement(driver.findElement(By.id(sScenarioNameShowMore))).perform();
        waits.waitForElementVisibility(scenarioNamePopupMessage);
        action.moveToElement(driver.findElement(By.id(sSearchAlertId))).perform();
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

    public boolean checkIfAllDropdownsContainsOption(List<Map<String, String>> mapList) {
        if (utils.isElementPresent(maximiseButton)) {
            waits.waitForElementToBeClickableAndClick(maximiseButton);
        }
        if (utils.isElementPresent(By.xpath(
                "//a[@id = 'INS_FilterMyAlertsDetails']/img[@src='/netreveal/imgs/plus.gif']"))) {
            waits.waitForElementToBeClickableAndClick(coreAttributesExpander);
        }
        boolean result = false;
        for (Map<String, String> aList : mapList) {
            String dropdownName = aList.get("dropdown name");
            String dropdownOption = aList.get("dropdown option");
            if (dropdownOption != null) {
                switch (dropdownName) {
                    case "Create New Case":
                        result = utils.isElementPresent(By.xpath(
                                "//span[text() = '" + dropdownOption + "' and contains(@id, 'CreateCase')]"));
                        break;
                    case "Create New Alert":
                        result = utils.isElementPresent(By.xpath(
                                "//span[text() = '" + dropdownOption + "' and contains(@id, 'CreateAlert')]"));
                        break;
                    case "Go back to Alert->Subjects":
                        result = utils.isElementPresent(By.xpath("//span[text() = "
                                + "'Subjects']/ancestor::li/descendant::span[text() = '" + dropdownOption + "']"));
                        break;
                    case "Go back to Alert->Entities":
                        result = utils.isElementPresent(By.xpath("//span[text() = "
                                + "'Entities']/ancestor::li/descendant::span[text() = '" + dropdownOption + "']"));
                        break;
                    case "Create a new Case on this transaction":
                        result = utils.isElementPresent(By.xpath(
                                "//span[text() = '" + dropdownOption + "' and contains(@id, 'CaseLinkTxn')]"));
                        break;
                    case "Link alert(s) to a new case":
                        result = utils.isElementPresent(By.xpath(
                                "//span[text() = '" + dropdownOption + "' and contains(@id, 'LinkAlert')]"));
                        break;
                    case "Type/Sub-Type":
                        result = utils.isElementPresent(By.xpath(
                                "//select[@name = 'DOMAIN_ID']/option[text() = '" + dropdownOption + "']"));
                        break;
                    default:
                        result = false;
                        break;
                }
            }
        }
        return result;
    }

    public void checkIfDropdownsContainOptions(List<Map<String, String>> mapList) {
        if (utils.isElementPresent(maximiseButton)) {
            waits.waitForElementToBeClickableAndClick(maximiseButton);
        }
        if (utils.isElementPresent(By.xpath(
                "//a[@id = 'INS_FilterMyAlertsDetails']/img[@src='/netreveal/imgs/plus.gif']"))) {
            waits.waitForElementToBeClickableAndClick(coreAttributesExpander);
        }

        for (Map<String, String> aList : mapList) {
            String dropdownName = aList.get("dropdown name");
            String dropdownOption = aList.get("dropdown option");
            By xpath;
            if (dropdownOption != null) {
                switch (dropdownName) {
                    case "Create New Case":
                        xpath = By.xpath("//span[contains(@id, 'CreateCase')]");
                        List<WebElement> createNewCaseOptions = driver.findElements(xpath);
                        List<String> createNewCaseOptionsList = new ArrayList<>();
                        for (WebElement element : createNewCaseOptions) {
                            createNewCaseOptionsList.add(element.getAttribute("textContent"));
                        }
                        System.out.println("Create New Case dropdown");
                        assertThat(createNewCaseOptionsList).contains(dropdownOption);
                        break;
                    case "Create New Alert":
                        xpath = By.xpath("//span[contains(@id, 'CreateAlert')]");
                        List<WebElement> createNewAlertOptions = driver.findElements(xpath);
                        List<String> createNewAlertOptionsList = new ArrayList<>();
                        for (WebElement element : createNewAlertOptions) {
                            createNewAlertOptionsList.add(element.getAttribute("textContent"));
                        }
                        System.out.println("Create New Alert dropdown");
                        assertThat(createNewAlertOptionsList).contains(dropdownOption);
                        break;
                    case "Link alert(s) to a new case":
                        xpath = By.xpath("//a[contains(@id, 'NewCaseLinkAlert')]/span[text() != '']");
                        List<WebElement> linkAlertToNewCaseOptions = driver.findElements(xpath);
                        List<String> linkAlertToNewCaseOptionsList = new ArrayList<>();
                        for (WebElement element : linkAlertToNewCaseOptions) {
                            linkAlertToNewCaseOptionsList.add(element.getAttribute("textContent"));
                        }
                        System.out.println("Link alert(s) to a new case dropdown");
                        assertThat(linkAlertToNewCaseOptionsList).contains(dropdownOption);
                        break;
                    case "Type/Sub-Type":
                        xpath = By.xpath("//select[@name = 'DOMAIN_ID']/option[@value != '']");
                        List<WebElement> typeSubTypeOptions = driver.findElements(xpath);
                        List<String> typeSubTypeOptionsList = new ArrayList<>();
                        for (WebElement element : typeSubTypeOptions) {
                            typeSubTypeOptionsList.add(element.getAttribute("textContent"));
                        }
                        System.out.println("Type/Sub-Type dropdown");
                        assertThat(typeSubTypeOptionsList).contains(dropdownOption);
                        break;
                    default:
                        Logger logger = Logger.getLogger(MyAlertsPage.class.getName());
                        logger.info("Check if dropdown is on the cases list.");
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

    public void chooseView(String viewType) {
        hoverMouseOverSelectViewArea();
        String xpathToView =
                "//span[text() = '" + viewType + "']/ancestor::a";
        driver.findElement(By.xpath(xpathToView)).click();
    }

    public boolean compareOrganizationUnitDropdownOptionsWithOrgUnitsFromDatabase(List<String> databaseList) {
        List<WebElement> listOfOptionsAsWebElements = driver.findElements(By.xpath(
                "//select[@id = 'INS_MyAlertsSearch__ORGUNIT_ID']/option[not(contains(@selected, 'selected'))]"));
        List<String> listOfOptionsAsStrings = new ArrayList<>();
        for (WebElement element : listOfOptionsAsWebElements) {
            listOfOptionsAsStrings.add(element.getText());
        }
        Collections.sort(listOfOptionsAsStrings);
        Collections.sort(databaseList);
        return listOfOptionsAsStrings.equals(databaseList);
    }

    public boolean checkIfPageContainsFields(List<String> listOfFields) {
        boolean result = false;
        for (String element : listOfFields) {
            result = utils.isElementPresent(By.xpath("//label[text() = '" + element + "']"));
            if (!result) {
                return false;
            }
        }
        return result;
    }

    private void hoverMouseOverSelectViewArea() {
        By xpath = By.xpath("//a[@title = 'Select View']/span");

        WebElement element = driver.findElement(xpath);
        Actions action = new Actions(driver);
        action.moveToElement(element).perform();
    }

    public boolean isElementPresentOnPlusMinusList(String value) {
        String element = "//a[contains(@aria-controls, \"AlertsSearchResults_interactiveListTable\")]"
                + "/span[contains(text(),\"" + value + "\")]";
        return utils.isElementPresent(By.xpath(element));
    }

    public void selectStatus(String status) {
        String path = "//select[@id=\"EIM_MyAlertsSearch_6__STATUS_ID\"]/option[contains(text(),\"" + status + "\")]";
        waits.waitForElementToBeClickableAndClick(By.xpath(path));
    }

    public void selectType(String type) {
        String path = "//select[@id=\"EIM_MyAlertsSearch_6__DOMAIN_ID\"]/option[contains(text(),\"" + type + "\")]";
        waits.waitForElementToBeClickableAndClick(By.xpath(path));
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
                && searchButton.isDisplayed()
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
}