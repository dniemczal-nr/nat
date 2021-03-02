package com.netreveal.pages.menuItems.groupWork;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.ScenarioDataContainer;
import com.netreveal.support.SimpleSupport;
import com.netreveal.support.pages.AllAlerts;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.interactions.Actions;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.Select;

import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.NoSuchElementException;

import static com.netreveal.support.ScenarioDataContainer.Property.alertId;

public class AllAlertsPage extends CommonNetRevealPage<AllAlertsPage> {
    public static AllAlertsPage initAllAlertsPage() {
        return new AllAlertsPage().get();
    }

    @FindBy(xpath = "//span[contains(@id,'Search')][contains(text(),'Search')]")
    private WebElement searchButton;

    @FindBy(xpath = "//a[contains(@id,'back')]/img")
    private WebElement backButton;

    @FindBy(xpath = "//table[contains(@id,'interactiveListTable')]")
    private WebElement alertsSearchResultsTable;

    @FindBy(xpath = "//div[contains(@id,'interactiveListTable_processing')]")
    private WebElement alertSearchResultsTableProcessing;

    @FindBy(xpath = "//select[contains(@id,'DOMAIN_ID')]")
    private WebElement typeSubTypeDropDown;

    @FindBy(xpath = "//select[contains(@id,'SOURCE_SYSTEM')]")
    private WebElement alertSourceDropDown;

    @FindBy(xpath = "//select[contains(@id,'ORGUNIT_ID')]")
    private WebElement organizationUnitDropDown;

    @FindBy(xpath = "//a[contains(@id,'SupplementaryAttributes')]")
    private WebElement supplementaryAttributesLabel;

    @FindBy(xpath = "(//input[contains(@id,'SearchAlertCreatedBetween')])[1]")
    private WebElement dateFrom;

    @FindBy(xpath = "//input[contains(@id,'AssignedToSep')]")
    private WebElement assignedToField;

    @FindBy(xpath = "//input[contains(@id,'SearchAlertId')]")
    private WebElement searchAlertId;

    @FindBy(xpath = "//span[contains(text(),'+/- Columns')]")
    private WebElement plusMinusColumns;

    @FindBy(xpath = "//select[contains(@id,'ACTIVE_FLAG')]")
    private WebElement activeFlag;

    @FindBy(xpath = "//div[contains(@id,'interactiveListTable_processing')]")
    private WebElement processingField;

    @FindBy(xpath = "//div[contains(@class,'warning')]")
    private WebElement warning;

    @FindBy(xpath = "//div[contains(text(),'Description')]")
    private WebElement description;

    @FindBy(xpath = "//a[contains(@id,'interactiveListTable_next')]")
    private WebElement nextResultPage;

    @FindBy(xpath = "(//a[contains(text(),'Assign to me')])[1]")
    private WebElement assignToMe;

    @FindBy(xpath = "//select[contains(@id,'STATUS_ID')]")
    private WebElement alertStatus;

    @FindBy(xpath = "//input[contains(@id,'interactiveListTable_EIM_CustomerRiskRate')]")
    private WebElement customerRiskRateFilterCell;

    @FindBy(xpath = "//input[contains(@id,'interactiveListTable_EIM_BranchName')]")
    private WebElement branchFilterCell;

    @FindBy(xpath = "//input[contains(@id,'interactiveListTable_EIM_AllAlerts_EmployeeName')]")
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

    @FindBy(xpath = "(//td[contains(@class,'check')][input[contains(@type,'checkbox')]])[1]/label")
    private WebElement firstCheckboxButton;

    @FindBy(xpath = "//span[contains(@id,'LinkAlertToCurrentCase')]")
    private WebElement linkAlertToCurrentCaseButton;

    @FindBy(xpath = "//textarea[contains(@id,'ReasonAndComment')]")
    private WebElement commentField;

    @FindBy(xpath = "//span[contains(@id,'Save')]")
    private WebElement saveButton;

    @FindBy(xpath = "(//td[contains(concat('',normalize-space(@class),' '),'ALERT_IDENTIFIER')]"
            + "/a[contains(text(),\"A\")])[1]")
    private WebElement firstAvailableAlert;

    @FindBy(xpath = "(//span[contains(@id,'MyAlertCreateNewCaseLinkAlert')])[1]")
    private WebElement linkAlertToNewCaseButton;

    @FindBy(xpath = "//span[contains(@id,'LinkToExistingCase')]")
    private WebElement linkAlertToExistingCaseButton;

    @FindBy(xpath = "//input[contains(@id,'SearchCases_CaseIdentifier')]")
    private WebElement searchCaseId;

    @FindBy(xpath = "(//td[contains(concat('',normalize-space(@class),' '),'SELECT_CASE')]/a)[1]")
    private WebElement firstAvailableCase;

    @FindBy(xpath = "//a[contains(text(),'Manual Alert Details')]")
    private WebElement alertDetailsHeader;

    @FindBy(xpath = "//div[contains(@id,'interactiveListTable_paginate')]")
    private WebElement previousNextButton;

    @FindBy(xpath = "//span[contains(@id,'clear')]")
    private WebElement clearButton;

    @FindBy(xpath = "//span[contains(@id,'AssignAlert')]")
    private WebElement assignIcon;

    @FindBy(xpath = "(//td[contains(concat('',normalize-space(@class),' '),'ALERT_IDENTIFIER')]/a)[1]")
    private WebElement firstAlert;

    @FindBy(xpath = "(//td[contains(@class,'ASSIGNED_TO')])[1]")
    private WebElement assignment;

    @FindBy(xpath = "//input[contains(@id,'AssignedTo')]")
    private WebElement assignToTextArea;

    @FindBy(xpath = "//span[contains(@id,'AlertSearchNotify')]/img")
    private WebElement sendNotificationIcon;

    @FindBy(xpath = "//input[contains(@id,'userName')]")
    private WebElement nameField;

    @FindBy(xpath = "(//td[contains(@class,'UserResults_userName')]/a)[1]")
    private WebElement firstMatchingUser;

    @FindBy(xpath = "//textarea[contains(@id,'Notification')]")
    private WebElement notificationMessageField;

    @FindBy(xpath = "//span[contains(@id,'Send')]")
    private WebElement sendButton;

    @FindBy(xpath = "//div[contains(@class,'screenCellContent')]/div[contains(@id,'Email')]")
    private WebElement emailsSection;

    @FindBy(xpath = "//img[contains(@alt,'Send Email')]")
    private WebElement sendEmailIcon;

    @FindBy(xpath = "//input[contains(@name,'USER_EMAIL')]")
    private WebElement addresseeField;

    @FindBy(xpath = "//span[contains(@class,'MessageBody')]/textarea[contains(@name,'MESSAGE_BODY')]")
    private WebElement messageBodyField;
    @FindBy(id = "main-content")
    private WebElement header;

    @FindBy(id = "screenId")
    private WebElement footer;

    @FindBy(id = "Search")
    private WebElement searchButton;

    private static final String sBackButtonString = "back";
    @FindBy(id = sBackButtonString)
    private WebElement backButton;

    @FindBy(xpath = "//table[contains(@id, 'AlertsSearchResults_interactiveListTable')]")
    private WebElement alertsSearchResultsTable;

    @FindBy(xpath = "//select[contains(@id, 'AlertsSearch__DOMAIN_ID')]")
    private WebElement typeSubTypeDropdown;

    @FindBy(id = "//select[contains(@id, 'DOMAIN_ID')]")
    private WebElement typeSubTypeDropDownSelect;

    @FindBy(xpath = "//select[contains(@id, 'AlertsSearch__SOURCE_SYSTEM')]")
    private WebElement alertSourceDropdown;

    @FindBy(xpath = "//select[contains(@id, 'ORGUNIT_ID')]")
    private WebElement organizationUnitDropdown;

    @FindBy(id = "EIM_AlertsSearch__EIM_SMAlertScenario")
    private WebElement scenarioTextbox;

    @FindBy(xpath = "//a[contains(@id, 'SearchLinkedTo')]")
    private WebElement linkedToLabel;

    @FindBy(xpath = "//a[contains(@id, 'AllAlerts_SupplementaryAttributes')]")
    private WebElement supplementaryAttributesLabel;

    @FindBy(xpath = "//input[contains(@id, 'SearchAlertCreatedBetween__FROM')]")
    private WebElement dateFrom;

    @FindBy(id = "WLM_AlertsSearch__WLM_AlertsSearch_CreatedBetween__FROM")
    private WebElement createdBetween;

    @FindBy(xpath = "//input[contains(@id, 'SearchAlertId')]")
    private WebElement searchAlertId;

    @FindBy(id = "WLM_AlertsSearch__WLM_AlertsSearch_AlertID")
    private WebElement searchAlertIdWlm;

    @FindBy(xpath = "//th[contains(concat(\" \",normalize-space(@class),\" \"),\"AGE_IN_DAYS\")]"
            + "/div[@class=\"DataTables_sort_wrapper\"]")
    private WebElement ageInDaysColumn;

    @FindBy(xpath = "//span[text()=\"+/- Columns\"]")
    private WebElement plusMinusColumns;

    private static final String sDescriptionCheckboxString = "//span[text()=\"Description\"]/preceding-sibling::input";
    @FindBy(xpath = sDescriptionCheckboxString)
    private WebElement descriptionCheckbox;

    @FindBy(xpath = "//div[@class=\"DTTT_collection_background\"]")
    private WebElement background;

    @FindBy(xpath = "//div[text()=\"Description\"]")
    private WebElement descriptionLabel;

    @FindBy(xpath = "//select[contains(@id, 'AlertsSearch__ACTIVE_FLAG')]")
    private WebElement activeFlag;

    @FindBy(id = "EIM_AlertsSearch__STATUS_ID")
    private WebElement alertStatus;

    @FindBy(xpath = "//div[contains(@id, 'AlertsSearchResults_interactiveListTable_processing')]")
    private WebElement processingField;

    @FindBy(id = "Rechercher_spanicon")
    private WebElement rechercherButton;

    @FindBy(xpath = "//div[contains(@class, 'warning')]")
    private WebElement warning;

    @FindBy(xpath = "//div[text() = 'Description']")
    private WebElement description;

    @FindBy(id = "EIM_AlertsSearchResults_interactiveListTable_next")
    private WebElement nextResultPage;

    @FindBy(xpath = "//select[contains(@id, 'CUSTOMER_TYPE_DESC')]")
    private WebElement partyTypeDropDown;

    private static final String sScenarioNameFilterField =
            "EIM_AlertsSearchResults_interactiveListTable_EIM_ScenarioNameExtended_filterCell_0";
    @FindBy(id = sScenarioNameFilterField)
    private WebElement scenarioNameFilterField;

    private static final String sScenarioNameShowMore =
            "popup_EIM_AlertsSearchResultsrow0__EIM_ScenarioNameExtended__EIM_Description_PopupScenarioName";
    @FindBy(id = sScenarioNameShowMore)
    private WebElement scenarioNameShowMore;

    @FindBy(xpath = "//div[@id=\"EIM_Description_PopupScenarioName\"]"
            + "//span[@class=\"pairRight fieldspan_EIM_ScenarioName_PopupScenarioName noLabel \"]")
    private WebElement scenarioNamePopupMessage;

    @FindBy(xpath = "(//td[contains(concat(\" \",normalize-space(@class),\" \"),\"CREATION_TIMESTAMP\")])[1]")
    private WebElement firstCreationDate;

    @FindBy(id = "EIM_buttonSection_14_context_alertEIM_Toolbar_Item_1686_button30_spanicon")
    private WebElement createNewAlertButton;

    @FindBy(id = "EIM_buttonSection_14_context_alertEIM_Toolbar_Item_ContextSwitch_Alert0_dd_icon")
    private WebElement expandViewDropDownButton;

    @FindBy(xpath = "//span[text() = 'Assign']")
    private WebElement assignButton;

    @FindBy(xpath = "//span[text() = 'Assign as Supervisor']")
    private WebElement assignAsSupervisorButton;

    @FindBy(xpath = "//div[@class = 'success' "
            + "and contains(normalize-space(text()), 'CFG-20009 - Workflow action completed.')]")
    private WebElement workflowActionSuccess;

    @FindBy(xpath = "//span[contains(@id, 'Alert_Compare')]")
    private WebElement compareButton;

    @FindBy(xpath = "//tr[1]/descendant::td[contains(concat(' ',normalize-space(@class),' '),'STATUS_RESOURCE_KEY')]")
    private WebElement statusOfAlertFromFirstRow;

    @FindBy(xpath = "//tr[1]/descendant::td[contains(concat(' ',normalize-space(@class),' '),'ASSIGNED_TO')]")
    private WebElement assignedToFromFirstRow;

    @FindBy(xpath = "//select[contains(@id, 'ACTIVE_FLAG')]")
    private WebElement activeInactiveDropdown;

    @FindBy(xpath = "//select[contains(@id, 'STATUS_ID')]")
    private WebElement statusDropdown;

    @FindBy(xpath = "//div[contains(text(), 'Workflow')]")
    private WebElement statusOfWorkflowAction;

    @FindBy(xpath = "//input[contains(@id, 'SearchCaseNane')]")
    private WebElement caseName;

    @FindBy(xpath = "(//td[contains(concat(' ',normalize-space(@class),' '),'CASE_NAME')]/a)[1]")
    private WebElement detailsOfTheCaseFromFirstRow;

    @FindBy(id = "AXA_GC_QA_Review__AXA_GC_QA_Comment_Edit")
    private WebElement commentQaReview;

    @FindBy(id = "AXA_GC_QA_ReviewAXA_GC_QA_Pass2_spanicon")
    private WebElement passQaReview;

    @FindBy(id = "AXA_GC_QA_ReviewAXA_GC_QA_Fail1_spanicon")
    private WebElement failQaReview;

    private Logger logger = LogManager.getLogger(AllAlertsPage.class);

    public void clickSearch() {
        if (utils.isElementPresent(searchButton)) {
            searchButton.click();
        }
    }

    public List<WebElement> getListOfAlertsSearchResults() {
        String listXpath = SimpleSupport
                .getXpathForListOfElementInElement(alertsSearchResultsTable.getAttribute("id"));
        waits.waitForElementInvisibility(processingField);
        waits.waitForElementVisibility(By.xpath(listXpath));
        return driver.findElements(By.xpath(listXpath));
    }

    private void selectElementByVisibleText(WebElement elementDropdown, String value) {
        new Select(elementDropdown).selectByVisibleText(value);
    }

    /**
     * @param mapList   - mapping list
     * @param allAlerts - separate object for All Alerts
     */
    public void fillAllAlertsFields(AllAlerts allAlerts, List<Map<String, String>> mapList) throws Exception {
        expandSupplementaryAttributesLabel();
        for (Map<String, String> aList : mapList) {
            String field = aList.get("field");
            String value = aList.get("value");
            if (value != null) {
                switch (field) {
                    case "Type/Sub-Type":
                        waits.waitForElementVisibility(typeSubTypeDropdown);
                        utils.selectElementByVisibleText(typeSubTypeDropdown, allAlerts.getTypeSubType());
                        break;
                    case "Alert Source":
                        waits.waitForElementVisibility(alertSourceDropdown);
                        utils.selectElementByVisibleText(alertSourceDropdown, allAlerts.getAlertSource());
                        break;
                    case "Alert ID":
                        waits.waitForElementVisibility(searchAlertId);
                        searchAlertId.clear();
                        if (allAlerts.getSearchAlertId().toLowerCase().equals("saved")) {
                            searchAlertId.sendKeys(scenarioDataContainer.getValue(alertId));
                        } else {
                            searchAlertId.sendKeys(allAlerts.getSearchAlertId());
                        }
                        break;
                    case "Date From":
                        waits.waitForElementVisibility(dateFrom);
                        dateFrom.clear();
                        dateFrom.sendKeys(allAlerts.getDateFrom());
                        searchAlertId.click();
                        break;
                    case "Party Type":
                        waits.waitForElementVisibility(partyTypeDropDown);
                        utils.selectElementByVisibleText(partyTypeDropDown, allAlerts.getPartyType());
                        break;
                    case "Active/Inactive":
                        waits.waitForElementVisibility(activeInactiveDropdown);
                        utils.selectElementByVisibleText(activeInactiveDropdown, allAlerts.getActiveInactive());
                        break;
                    case "Status":
                        waits.waitForElementVisibility(statusDropdown);
                        utils.selectElementByVisibleText(statusDropdown, allAlerts.getStatus());
                        break;
                    case "Case Name":
                        waits.waitForElementToBeClickable(caseName);
                        caseName.clear();
                        caseName.sendKeys(allAlerts.getCaseName());
                        break;
                    case "Organization Unit":
                        waits.waitForElementVisibility(organizationUnitDropdown);
                        utils.selectElementByVisibleText(organizationUnitDropdown, allAlerts.getOrganizationUnit());
                        break;
                    case "Assigned to":
                        waits.waitForElementVisibility(assignedToField);
                        assignedToField.clear();
                        assignedToField.sendKeys(allAlerts.getAssignedTo());
                        break;
                    default:
                        break;
                }
            }
        }
    }

    public void fillDateFromField(String date) {
        if (utils.isElementPresent(dateFrom)) {
            dateFrom.clear();
            dateFrom.sendKeys(date);
        } else if (utils.isElementPresent(createdBetween)) {
            createdBetween.clear();
            createdBetween.sendKeys(date);
        }
    }

    public void fillSearchAlertIdField(String id) throws Exception {
        if (!utils.isElementPresent(searchAlertId)) {
            searchAlertId = searchAlertIdWlm;
        }
        if (id.toLowerCase().equals("saved")) {
            searchAlertId.clear();
            searchAlertId.sendKeys(scenarioDataContainer.getValue(alertId));
        } else {
            searchAlertId.clear();
            searchAlertId.sendKeys(id);
        }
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
        new Actions(driver).moveToElement(driver.findElement(By.xpath(sDescriptionCheckboxString)))
        dateFrom.clear();
        dateFrom.sendKeys(date);
    }

    public void fillSearchAlertIdField(String id) {
        searchAlertId.clear();
        searchAlertId.sendKeys(id);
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

    public void selectColumnToBeVisible(String column) {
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

    public boolean isColumnVisible(String column) {
        String columnPath = "//div[text()=\"" + column + "\"]";
        return utils.isElementPresent(By.xpath(columnPath));
    }

    public void selectStatus(String status) {
        String path = "//select[@id=\"EIM_AlertsSearch_ISP__STATUS_ID\"]/option[contains(text(),\'" + status + "\')]";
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
        new Actions(driver).moveToElement(driver.findElement(By.xpath(sDescriptionCheckboxString)))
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
     * @param status - alert status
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

    public void openNotLockedAlertInStatus(String status) {
        By firstAlert = By.xpath("(//td[contains(concat(' ',normalize-space(@class),' '),"
                + "'ALERT_IDENTIFIER')]/a)[1]");
        By firstNotLockedAlertWithStatus = By.xpath(
                "//tr[not(child::td/child::img)]/td[contains(text(),'" + status + "')]/preceding-sibling::td[contains("
                        + "concat(' ',normalize-space(@class),' '),'ALERT_IDENTIFIER')]/a)[1]");

        waits.waitForElementToBeClickable(firstAlert);
        while (!utils.isElementPresent(firstNotLockedAlertWithStatus)) {
            waits.waitForElementToBeClickableAndClick(nextResultPage);
        }
        waits.waitForElementToBeClickableAndClick(firstNotLockedAlertWithStatus);
    }

    /**
     *
     */
    public void openFirstAvailableAlert() {
        boolean found = false;
        int row = 1;
        while (!found) {
            while (row <= 20 && !found) {
                String path = "(//td[contains(concat(' ',normalize-space(@class),' '),"
                        + "'ALERT_IDENTIFIER')]/a)[" + row + "]";
                waits.waitForElementToBeClickableAndClick(By.xpath(path));
                if (utils.isElementPresent(warning) && warning.isDisplayed()) {
                    backButton.click();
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

    public void openFirstNotLockedAlert() {
        By firstAlert = By.xpath("(//td[contains(concat(' ',normalize-space(@class),' '),"
                + "'ALERT_IDENTIFIER')]/a)[1]");
        By firstNotLockedAlert = By.xpath("(//table[contains(@id, 'AlertsSearchResults')]//tbody//tr[not(child::td"
                + "/child::img)]//td[contains(concat(' ',normalize-space(@class),' '),'ALERT_IDENTIFIER')]/a)[1]");

        waits.waitForElementToBeClickable(firstAlert);
        while (!utils.isElementPresent(firstNotLockedAlert)) {
            waits.waitForElementToBeClickableAndClick(nextResultPage);
        }
        waits.waitForElementToBeClickableAndClick(firstNotLockedAlert);
    }

    public void openAlertFromListWithRow(String row) {
        String path = "(//td[contains(concat(' ',normalize-space(@class),' '),'ALERT_IDENTIFIER')]/a[" + row + "])";
        waits.waitForElementVisibility(By.xpath(path));
        WebElement firstAlert = driver.findElement(By.xpath(path));
        firstAlert.click();
    }

    public boolean isOrgUnitOptionPresent(String option) {
        try {
            new Select(organizationUnitDropdown).selectByVisibleText(option);
    public boolean isOrgUnitOptionPresent(String option) {
        try {
            new Select(organizationUnitDropDown).selectByVisibleText(option);
            return true;
        } catch (Exception e) {
            return false;
        }
    }

    public boolean isElementPresentOnPlusMinusList(String value) {
        String element = "//a[contains(@aria-controls, \"AlertsSearchResults_interactiveListTable\")]"
                + "/span[contains(text(),\"" + value + "\")]";
        return utils.isElementPresent(By.xpath(element));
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
        action.moveToElement(driver.findElement(By.id(sScenarioNameShowMore))).perform();
        waits.waitForElementVisibility(scenarioNamePopupMessage);
        action.moveToElement(driver.findElement(By.id(sScenarioNameFilterField))).perform();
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

    public void clickCreateNewAlert() {
        waits.waitForElementToBeClickableAndClick(createNewAlertButton);
    }

    public void fillTypeSubType(String type) {
        expandAllCollapsedElementsOnPage();
        waits.waitForElementVisibility(typeSubTypeDropDownSelect);
        utils.selectElementByVisibleText(typeSubTypeDropDownSelect, type);
    }

    public String theAlertStatusIs(String id) throws Exception {
        if (id.toLowerCase().equals("saved")) {
            id = scenarioDataContainer.getValue(alertId);
        }
        return driver.findElement(By.xpath("//a[contains(text()," + id + ")]"
                + "/parent::td"
                + "/following-sibling::td[@class=' STATUS_RESOURCE_KEY')]")).getText();
    }

    public void chooseView(String viewType) {
        hoverMouseOverSelectViewArea();
        String xpathToView =
                "//span[text() = '" + viewType + "']/ancestor::a";
        driver.findElement(By.xpath(xpathToView)).click();
    }

    public void selectCheckBoxesForFirstAlerts(int numberOfAlerts) {
        processingWait();
        if (checkIfAlertsAreFound(numberOfAlerts)) {
            for (int i = 1; i <= numberOfAlerts; i++) {
                By firstAlert = By.xpath("(//td[contains(concat(' ',normalize-space(@class),' '),"
                        + "'check')]/label)[3]");
                By firstNotLockedAlert = By.xpath("(//table[contains(@id, 'AlertsSearchResults')]//tbody"
                        + "//tr[not(child::td/child::img)]//td[contains(concat(' ',normalize-space(@class),' '),"
                        + "'check')]/label)[" + i + "]");

                waits.waitForElementToBeClickable(firstAlert);
                while (!utils.isElementPresent(firstNotLockedAlert)) {
                    waits.waitForElementToBeClickableAndClick(nextResultPage);
                }
                waits.waitForElementToBeClickableAndClick(firstNotLockedAlert);
            }
        } else {
            throw new IllegalStateException("Search did not return at least " + numberOfAlerts + " rows.");
        }
    }

    public void saveAlertIdentifierValuesForAlerts(int numberOfAlerts) {
        processingWait();
        List<String> alertIds = new ArrayList<>();
        if (checkIfAlertsAreFound(numberOfAlerts)) {
            for (int i = 1; i <= numberOfAlerts; i++) {
                WebElement rowXpath = driver.findElement(
                        By.xpath("(//a/ancestor::td[contains(@class, 'ALERT_IDENTIFIER')])[" + i + "]/a"));
                alertIds.add(rowXpath.getText());
            }
            scenarioDataContainer.putValue(alertId, alertIds);
        }
    }

    private boolean checkIfAnyAlertsAreFound() {
        By rowsSelector = By.xpath("//tr[@role = 'row' and @class]");
        try {
            List<WebElement> rowsList = driver.findElements(rowsSelector);
            return !rowsList.isEmpty();
        } catch (Exception e) {
            throw new NoSuchElementException(e.toString());
        }
    }

    private boolean checkIfAlertsAreFound(int numberOfAlerts) {
        By rowsSelector = By.xpath("//tr[@role = 'row' and @class]");
        List<WebElement> rowsList = driver.findElements(rowsSelector);
        return rowsList.size() >= numberOfAlerts;
    }

    public void clickOnAssignButton() {
        processingWait();
        waits.waitForElementToBeClickableAndClick(assignButton);
    }

    public void clickOnAssignAsSupervisorButton() {
        processingWait();
        waits.waitForElementToBeClickableAndClick(assignAsSupervisorButton);
    }

    public String getStatusOfWorkflowAction() {
        utils.isElementPresent(statusOfWorkflowAction);
        return statusOfWorkflowAction.getAttribute("class");
    }

    public void iOpenAlertDetailsForAlertWithId(String alertId) {
        String path = "//a[contains(text(), '" + alertId + "')]";
        try {
            waits.waitForElementToBeClickableAndClick(By.xpath(path));
        } catch (Exception e) {
            throw new NoSuchElementException(e.toString());
        }
    }

    public void iOpenAlertDetailsForFirstAlertFromList() {
        String path = "(//tr[@role = 'row' and @class]/child::td/a)[1]";
        try {
            waits.waitForElementToBeClickableAndClick(By.xpath(path));
        } catch (Exception e) {
            throw new NoSuchElementException(e.toString());
        }
    }

    public void iOpenCustomerDetailsForFirstAlertFromList() {
        processingWait();
        String path = "(//td[normalize-space(@class) = 'CUSTOMER_NAME']/a)[1]";
        waits.waitForElementToBeClickableAndClick(By.xpath(path));
    }

    public boolean checkIfDropdownContainsOption(List<Map<String, String>> mapList) {
        boolean result = false;
        try {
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
                        case "Type/Sub-Type":
                            result = utils.isElementPresent(By.xpath(
                                    "//span[text() = '" + dropdownOption
                                            + "' and contains(@id, 'INS_AlertsSearch__DOMAIN_ID')]"));
                            break;
                        case "Link alert(s) to a new case":
                            result = utils.isElementPresent(By.xpath(
                                    "//span[text() = '" + dropdownOption
                                            + "' and contains(@id, 'INS_AlertsSearchResultsINS')]"));
                            break;
                        case "Organization Unit":
                            result = utils.isElementPresent(By.xpath(
                                    "//span[text() = '" + dropdownOption
                                            + "' and contains(@id, 'INS_AlertsSearch__ORGUNIT_ID')]"));
                            break;
                        default:
                            result = false;
                            break;
                    }
                }
            }
        } catch (Exception e) {
            throw new NoSuchElementException();
        }
        return result;
    }

    public boolean checkIfPageContainsFields(List<String> listOfFields) {
        expandAllCollapsedElementsOnPage();
        boolean result = false;
        for (String element : listOfFields) {
            result = utils.isElementPresent(By.xpath("//label[text() = '" + element + "']"));
            if (!result) {
                return false;
            }
        }
        return result;
    }

    public boolean checkIfElementsAreDisplayedOnListTable(List<String> listOfColumns) {
        boolean result = false;
        for (String element : listOfColumns) {
            result = utils.isElementPresent(By.xpath("//span[contains(text(), '" + element + "')]"));
            if (!result) {
                return false;
            }
        }
        return result;
    }

    public void iOpenDetailsOfAlertFetchedFromDatabase(String alertId) {
        waits.waitForElementVisibility(searchAlertId);
        dateFrom.clear();
        searchAlertId.clear();
        searchAlertId.sendKeys(alertId);
        searchButton.click();
    }

    public void clickOnCompareButton() {
        waits.waitForElementToBeClickableAndClick(compareButton);
    }

    public boolean isCompareButtonVisible() {
        return utils.isElementPresent(compareButton);
    }

    public String getWarningMessage() {
        waits.waitForElementVisibility(warning);
        return warning.getText().trim();
    }

    private void processingWait() {
        try {
            waits.waitForElementVisibility(processingField);
        } catch (Exception ignore) {
            //ignore
        } finally {
            waits.waitForElementInvisibility(processingField);
        }
    }

    public void saveAlertStatusValueForFirstAlert() {
        waits.waitForElementVisibility(statusOfAlertFromFirstRow);
        System.out.println("status1: " + statusOfAlertFromFirstRow.getText());
        scenarioDataContainer.putValue(ScenarioDataContainer.Property.alertStatus, statusOfAlertFromFirstRow.getText());
    }

    public String getActualStatusOfAlertFromFirstRow() {
        waits.waitForElementVisibility(statusOfAlertFromFirstRow);
        return statusOfAlertFromFirstRow.getText();
    }

    public String getUserAssignedToAlert() {
        waits.waitForElementVisibility(assignedToFromFirstRow);
        return assignedToFromFirstRow.getText();
    }

    public void openCaseDetailsFromFirstRow() {
        waits.waitForElementToBeClickableAndClick(detailsOfTheCaseFromFirstRow);
    }

    public void saveAlertId(String alertId) {
        scenarioDataContainer.putValue(ScenarioDataContainer.Property.alertId, alertId);
    }

    public String getSavedAlertId() throws Exception {
        return scenarioDataContainer.getValue(ScenarioDataContainer.Property.alertId);
    }

    public String getSavedAlertStatus() throws Exception {
        return scenarioDataContainer.getValue(ScenarioDataContainer.Property.alertStatus);
    }

    public void provideCommentAndClickPassFailButton(String comment, String button) {
        waits.waitForElementVisibility(commentQaReview);
        commentQaReview.sendKeys(comment);
        if (button.equals("Fail")) {
            failQaReview.click();
        } else if (button.equals("Pass")) {
            passQaReview.click();
        } else {
            logger.info("Wrong QA Review button name");
        }
    }

    private void hoverMouseOverSelectViewArea() {
        By xpath = By.xpath("//a[@title = 'Select View']/span");

        WebElement element = driver.findElement(xpath);
        Actions action = new Actions(driver);
        action.moveToElement(element).perform();
    }

    public void saveAlertIdOfFirstMatch() {
        By xpath = By.xpath("(//td[contains(@class, 'ALERT_IDENTIFIER')])[1]");
        waits.waitForElementVisibility(xpath);
        WebElement alertIdOfFirstMatch = driver.findElement(xpath);
        scenarioDataContainer.putValue(ScenarioDataContainer.Property.alertId, alertIdOfFirstMatch.getText());
    private void expandSupplementaryAttributesLabel() {
        if (!activeFlag.isDisplayed()) {
            supplementaryAttributesLabel.click();
        }
    }

    public void assignToMe() {
        waits.waitForElementToBeClickableAndClick(assignToMe);
    }

    public boolean isAssignToMePresent() {
        return utils.isElementPresent(assignToMe);
    }

    /**
     * Function which allows to use dynamic filter on the result section of search screen
     */
    public void dynamicallyFilterBasedOnTheColumn(AllAlerts allAlerts, List<Map<String, String>> mapList) {
        for (Map<String, String> aList : mapList) {
            String field = aList.get("field");
            String value = aList.get("value");
            if (value != null) {
                switch (field) {
                    case "Customer Risk Rate":
                        waits.waitForElementVisibility(customerRiskRateFilterCell);
                        customerRiskRateFilterCell.clear();
                        customerRiskRateFilterCell.sendKeys(allAlerts.getCustomerRiskRate());
                        break;
                    case "Branch":
                        waits.waitForElementVisibility(branchFilterCell);
                        branchFilterCell.clear();
                        branchFilterCell.sendKeys(allAlerts.getBranch());
                        break;
                    case "Relationship Manager":
                        waits.waitForElementVisibility(relationshipManagerFilterCell);
                        relationshipManagerFilterCell.clear();
                        relationshipManagerFilterCell.sendKeys(allAlerts.getRelationshipManager());
                        break;
                    case "Case Status":
                        waits.waitForElementVisibility(caseStatusFilterCell);
                        caseStatusFilterCell.clear();
                        caseStatusFilterCell.sendKeys(allAlerts.getCaseStatus());
                        waits.waitForElementToBeClickableAndClick(caseStatusFilterArrowToDropdown);
                        break;
                    case "Case Reason":
                        waits.waitForElementVisibility(caseReasonFilterCell);
                        caseReasonFilterCell.clear();
                        caseReasonFilterCell.sendKeys(allAlerts.getCaseReason());
                        break;
                    case "PEP":
                        waits.waitForElementVisibility(pepFilterCell);
                        pepFilterCell.clear();
                        pepFilterCell.sendKeys(allAlerts.getPep());
                        break;
                    case "RCA":
                        waits.waitForElementVisibility(rcaFilterCell);
                        rcaFilterCell.clear();
                        rcaFilterCell.sendKeys(allAlerts.getRca());
                        break;
                    default:
                        break;
                }
            }
        }
    }

    public void chooseFirstAlertCheckBox() {
        waits.waitForElementToBeClickableAndClick(firstCheckboxButton);
    }

    public void linkAlertToCurrentCase() {
        waits.waitForElementToBeClickableAndClick(linkAlertToCurrentCaseButton);
    }

    public void provideActionComment() {
        commentField.sendKeys("BEAST comment");
        waits.waitForElementToBeClickableAndClick(saveButton);
    }

    public void selectFirstAvailableAlert() {
        waits.waitForElementToBeClickableAndClick(firstAvailableAlert);
    }

    public void openFirstNotLockedAlert() {
        By firstAlert = By.xpath("(//td[contains(concat(' ',normalize-space(@class),' '),"
                + "'ALERT_IDENTIFIER')]/a)[1]");
        By firstNotLockedAlert = By.xpath("(//table[contains(@id, 'AlertsSearchResults')]//tbody//tr[not(child::td"
                + "/child::img)]//td[contains(concat(' ',normalize-space(@class),' '),'ALERT_IDENTIFIER')]/a)[1]");

        waits.waitForElementToBeClickable(firstAlert);
        while (!utils.isElementPresent(firstNotLockedAlert)) {
            waits.waitForElementToBeClickableAndClick(nextResultPage);
        }
        waits.waitForElementToBeClickableAndClick(firstNotLockedAlert);
    }

    public void selectType(String type) {
        String path = "//select[@id=\"EIM_AlertsSearch_ISP__DOMAIN_ID\"]"
                + "/option[contains(text(),\"" + type + "\")]";
        waits.waitForElementToBeClickableAndClick(By.xpath(path));
    }

    public void linkAlertToNewCase() {
        waits.waitForElementToBeClickableAndClick(linkAlertToNewCaseButton);
    }

    public void fillSearchCaseIdField(String id) {
        searchCaseId.clear();
        searchCaseId.sendKeys(id);
    }

    public void selectFirstAvailableCase() {
        waits.waitForElementToBeClickableAndClick(firstAvailableCase);
    }

    public void chooseLinkAlertToExistingCaseIcon() {
        waits.waitForElementToBeClickableAndClick(linkAlertToExistingCaseButton);
    }

    public boolean isCorrectIconPresent(String iconType) {
        switch (iconType.toLowerCase()) {
            case "link to new case":
                if (utils.isElementPresent(linkAlertToNewCaseButton)) {
                    return true;
                }
                break;
            case "link to existing case":
                if (utils.isElementPresent(linkAlertToExistingCaseButton)) {
                    return true;
                }
                break;
            case "link to current case":
                if (utils.isElementPresent(linkAlertToCurrentCaseButton)) {
                    return true;
                }
                break;
            case "assign":
                if (utils.isElementPresent(assignIcon)) {
                    return true;
                }
                break;
            default:
                System.out.println("Action not found");
                break;
        }
        return false;
    }

    public void chooseLinkAlertToCurentCaseIcon() {
        waits.waitForElementToBeClickableAndClick(linkAlertToCurrentCaseButton);
    }

    public boolean isAlertDetailsPresent() {
        return utils.isElementPresent(alertDetailsHeader);
    }

    public boolean isAlertIdentifierHyperlinkPresent() {
        return utils.isElementPresent(firstAvailableAlert);
    }

    public boolean isAppropriateAlertIdPresent() {
        String path = "//td[contains(concat('',normalize-space(@class),' '),'ALERT_IDENTIFIER')]/a[contains(text(),'"
                + scenarioDataContainer.getValue("alertId") + "')]";
        long startTime = System.currentTimeMillis();
        while ((System.currentTimeMillis() - startTime) < 360000) {
            driver.navigate().refresh();
            waits.waitForElementVisibility(previousNextButton);
            if (utils.isElementPresent(By.xpath(path))) {
                return true;
            }
        }
        return false;
    }

    public void clickClearButtonToClearSearchCriteria() {
        waits.waitForElementToBeClickableAndClick(clearButton);
    }

    public boolean isAppropriateWarningPresent(String warningId) {
        String path = "//div[contains(text(),'" + warningId + "')]";
        waits.waitForElementVisibility(getHeader());
        return utils.isElementPresent(By.xpath(path));
    }

    public void chooseFirstAlertCheckBoxAllAlertsPage() {
        waits.waitForElementToBeClickableAndClick(firstCheckboxButton);
    }

    public void assignIconByClickinIcon() {
        waits.waitForElementToBeClickableAndClick(assignIcon);
    }

    public void getAlertIdFromFirstAlert() {
        waits.waitForElementVisibility(firstAlert);
        String alertId = firstAlert.getText();
        scenarioDataContainer.putValue("alertId", alertId);
    }

    public String getAssignment() {
        waits.waitForElementVisibility(getHeader());
        return assignment.getText();
    }

    public boolean isAlertIdentifierClickable() {
        waits.waitForElementVisibility(getHeader());
        return utils.isElementPresent(firstAlert);
    }

    public void fillSearchAssignedToField(String assignment) {
        waits.waitForElementVisibility(assignToTextArea);
        assignToTextArea.clear();
        assignToTextArea.sendKeys(assignment);
    }

    public void fillAlertIdFieldWithRememberedValue() {
        searchAlertId.clear();
        searchAlertId.sendKeys(scenarioDataContainer.getValue("alertId"));
    }

    public void clickSendNotificationIcon() {
        waits.waitForElementToBeClickableAndClick(sendNotificationIcon);
    }

    public void fillNotificationMessage() {
        waits.waitForElementVisibility(notificationMessageField);
        String uniqueText = utils.getTextWithUniqueTimestamp("BEAST text");
        notificationMessageField.sendKeys(uniqueText);
        scenarioDataContainer.putValue("sampleText", uniqueText);
    }

    public void selectUserToWhomNotificationWillBeSent(String user) {
        switch (user) {
            case "admin":
                user = "admin lastname";
                break;
            case "relationship_manager":
                user = "ISP Relationship Manager";
                break;
            case "aml_governance":
                user = "Governance Audit";
                break;
            case "aml_governance2":
                user = "Governance2";
                break;
            case "group_delegate":
                user = "delegate2";
                break;
            default:
                break;
        }
        waits.waitForElementVisibility(nameField);
        nameField.clear();
        nameField.sendKeys("%" + user + "%");
        waits.waitForElementToBeClickableAndClick(searchButton);
        waits.waitForElementToBeClickableAndClick(firstMatchingUser);
    }

    public void clickSend() {
        waits.waitForElementToBeClickableAndClick(sendButton);
    }

    public void searchRememberedAlert() {
        waits.waitForElementVisibility(searchAlertId);
        searchAlertId.clear();
        searchAlertId.sendKeys(scenarioDataContainer.getValue("alertId"));
    }

    public void clickSendEmailIcon() {
        waits.waitForElementToBeClickableAndClick(sendEmailIcon);
    }

    public void fillRequiredToSendEmailFields(String addressee) {
        waits.waitForElementVisibility(emailsSection);
        addresseeField.clear();
        addresseeField.sendKeys(addressee);
        String uniqueText = utils.getTextWithUniqueTimestamp("BEAST text");
        messageBodyField.clear();
        messageBodyField.sendKeys(uniqueText);
        scenarioDataContainer.putValue("messageBody", uniqueText);
    }

    public boolean isEmailPresent() throws InterruptedException {
        waits.waitForElementVisibility(emailsSection);
        String path = "//textarea[contains(@name,'MESSAGE_BODY')][contains(text(),'"
                + scenarioDataContainer.getValue("messageBody") + "')]";
        boolean nextPage = utils.isElementPresent(By.xpath("//a[@title='Go To Next Page ']"));
        while (nextPage) {
            if (utils.isElementPresent(By.xpath(path))) {
                return true;
            }
            driver.findElement(By.xpath("//a[@title='Go To Next Page ']")).click();
            Thread.sleep(3000);
            nextPage = utils.isElementPresent(By.xpath("//a[@title='Go To Next Page ']"));
        }
        return utils.isElementPresent(By.xpath(path));
    }

    public boolean isLabelPresent(String label) {
        String path = "//div[contains(@class,'success')][contains(text(),'" + label + "')]";
        return utils.isElementPresent(By.xpath(path));
    }
}