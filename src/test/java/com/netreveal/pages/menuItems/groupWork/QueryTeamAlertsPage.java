package com.netreveal.pages.menuItems.groupWork;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.SimpleSupport;
import com.netreveal.support.pages.AllAlerts;
import org.openqa.selenium.*;
import org.openqa.selenium.interactions.Actions;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.Select;

import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.concurrent.TimeUnit;

public class QueryTeamAlertsPage extends CommonNetRevealPage<QueryTeamAlertsPage> {

    public static QueryTeamAlertsPage initQueryTeamAlertsPage() {
        return new QueryTeamAlertsPage().get();
    }

    private static final String XPATH_MESSAGE_ID_FILTER = "//input[@id='SNB_WLM_Query_AlertsSearchResults_interactiveListTable_WLM_MessageIDSearch_filterCell_0']";

    @FindBy(xpath = "//span[contains(@id,'Search')][contains(text(),'Search')]")
    private WebElement searchButton;

    @FindBy(xpath = "//td[contains(@class, 'ALERT_IDENTIFIER')]/a")
    private WebElement firstAlert;

    @FindBy(xpath = "//div[contains(@id,'Assignment')]//label[contains(text(),'All')]")
    private WebElement allRadioButton;

    @FindBy(xpath = "//input[contains(@id, 'SearchCustomerId')]")
    private WebElement mainCustomerId;

    @FindBy(xpath = "(//td[contains(@class,'STATUS')])[1]")
    private WebElement firstRowStatus;

    @FindBy(xpath = "//span[contains(@id,'ontextSwitch')]/img/parent::span")
    private WebElement chooseViewDropdown;

    @FindBy(xpath = "//a[contains(@type,'button') and contains(@title,'Select Generic')]")
    private WebElement selectGenericViewButton;

    @FindBy(xpath = "(//a[contains(@id,'MassAction') and contains(@title,'Key Actions')])[1]")
    private WebElement massKeyActionDropdown;

    @FindBy(xpath = "//a[contains(@title,'Sanctions & PEP & Adverse Media')]")
    private WebElement sanAndPepAndAmMassActionButton;

    @FindBy(xpath = "//select[contains(@name,'ACTION_CODE')]")
    private WebElement actionDropdownOnMassActionPopup;

    @FindBy(xpath = "//select[contains(@name,'REASON_CODE')]")
    private WebElement reasonDropdownOnMassActionPopup;

    @FindBy(xpath = "//span[contains(@class,'eassign') and contains(@class,'eckBox')]//input[@type='checkbox']")
    private WebElement reassignUserCheckbox;

    @FindBy(xpath = "//textarea[contains(@name,'COMMENT')]")
    private WebElement commentFieldOnMassActionPopup;

    @FindBy(xpath = "//select[contains(@name,'GROUP_ID')]")
    private WebElement inGroupDropdown;

    @FindBy(xpath = "//a[contains(@type,'button') and contains(@title,'Select Watc')]")
    private WebElement selectWatchListManagerViewButton;

    @FindBy(xpath = "//a[contains(@type,'button') and contains(@title,'Select Insurance')]")
    private WebElement selectInsuranceViewButton;

    @FindBy(xpath = "//span[contains(@class,'hange') and contains(@class,'iew')]//parent::a")
    private WebElement changeOrResetViewDropdown;

    @FindBy(xpath = "//span[contains(text(), 'Reset to Default View')]")
    private WebElement resetResultViewButton;


    @FindBy(xpath = "//table[contains(@id,'interactiveListTable')]")
    private WebElement alertsSearchResultsTable;

    @FindBy(xpath = "(//td[contains(concat('',normalize-space(@class),' '),'CUSTOMER_NAME')]/a)[1]")
    private WebElement firstMainCustomerName;

    @FindBy(xpath = "(//td[contains(@class,'RELATED_CASE')]//img)[1]")
    private WebElement firstRelatedCase;

    @FindBy(xpath = "(//td[contains(@class,'RelatedCases_Assign')]//img)[1]")
    private WebElement firstRelatedCaseAssignButton;


    @FindBy(xpath = "//div[contains(@id,'interactiveListTable_processing')]")
    private WebElement alertSearchResultsTableProcessing;

    @FindBy(xpath = "//select[contains(@id,'DOMAIN_ID')]")
    private WebElement typeSubTypeDropDown;

    @FindBy(xpath = "//input[contains(@title,'Type/Sub')]")
    private WebElement typeSubTypeFilterInput;

    @FindBy(xpath = "//input[contains(@title,'Status')]")
    private WebElement statusFilterInput;

    @FindBy(xpath = "//input[contains(@title,'Number') and contains(@title,'From')]")
    private WebElement numberOfMatchesFromFilter;

    @FindBy(xpath = "//input[contains(@title,'Number') and contains(@title,'To')]")
    private WebElement numberOfMatchesToFilter;

    @FindBy(xpath = "//select[contains(@id,'SOURCE_SYSTEM')]")
    private WebElement alertSourceDropDown;

    @FindBy(xpath = "//select[contains(@id,'ORGUNIT_ID')]")
    private WebElement organizationUnitDropDown;

    @FindBy(xpath = "//a[contains(@id,'SupplementaryAttr')]")
    private WebElement supplementaryAttributesLabel;


    @FindBy(xpath = "//input[contains(@id,'CreatedBetween') and contains(@id,'FROM')]")
    private WebElement dateFrom;

    @FindBy(xpath = "//input[contains(@id,'AssignedToSep')]")
    private WebElement assignedToField;

    @FindBy(xpath = "//*[@id='SNB_WLM_Query_AlertsSearch__SNB_INFORMATION_REQUESTED_FLAG']")
    private WebElement informationRequestedFlagField;

    @FindBy(xpath = "//input[contains(@id,'Search_AlertID') or contains(@id, 'SearchAlertId')]")
    private WebElement searchAlertId;

    @FindBy(xpath = "//span[contains(text(),'+/- Columns')]")
    private WebElement plusMinusColumns;

    @FindBy(xpath = "//select[contains(@id,'ACTIVE_FLAG')]")
    private WebElement activeFlag;

    @FindBy(xpath = "//div[contains(@id,'interactiveListTable_processing')]")
    private WebElement processingField;

    @FindBy(xpath = "//*[@id='SNB_WLM_Query_AlertsSearch__SNB_FOLLOW_UP_FLAG']")
    private WebElement followUpField;

    @FindBy(xpath = "//*[@id='SNB_WLM_Query_AlertsSearch__SNB_PRIORITY_FLAG']")
    private WebElement priorityField;

    @FindBy(xpath = "//a[contains(@id,'interactiveListTable_next')]")
    private WebElement nextResultPage;

    @FindBy(xpath = "//select[contains(@id,'STATUS_ID')] | //div[contains(@id,'Status')]//input")
    private WebElement alertStatus;

    @FindBy(xpath = "//span[contains(@id,'Save')]")
    private WebElement saveButton;


    @FindBy(xpath = "(//td[contains(concat('',normalize-space(@class),' '),'ALERT_IDENTIFIER')]/a)[1]")
    private WebElement firstAvailableAlert;


    @FindBy(xpath = "(//td[contains(concat('',normalize-space(@class),' '),'ALERT_IDENTIFIER')]/a)[1]")
    private WebElement firstAvailableNotLockedAlertId;

    @FindBy(xpath = "(//td[contains(concat('',normalize-space(@class),' '),'ALERT_IDENTIFIER')]/a)[2]")
    private WebElement secondAvailableNotLockedAlertId;

    @FindBy(xpath = "//div[contains(@id,'interactiveListTable_paginate')]")
    private WebElement previousNextButton;

    @FindBy(xpath = "//span[contains(@id,'clear')]")
    private WebElement clearButton;

    @FindBy(xpath = "(//td[contains(@class,'ASSIGNED_TO')])[1]")
    private WebElement assignment;

    @FindBy(xpath = "//input[contains(@id,'AssignedTo')]")
    private WebElement assignToTextArea;

    @FindBy(xpath = "//input[contains(@id, 'CreatedBetween__FROM')]")
    private WebElement createdBetweenFromInput;



    public void clickSearch() {
        if (utils.isElementPresent(searchButton)) {
            searchButton.click();
            waits.waitForProcessingToFinish(processingTable);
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
    public void fillQueryAlertsFields(List<Map<String, String>> mapList) {
        expandSupplementaryAttributesLabel();
        for (Map<String, String> aList : mapList) {
            String field = aList.get("field");
            String value = aList.get("value");
            if (value != null) {
                switch (field) {
                    case "Type/Sub-Type":
                        waits.waitForElementVisibility(typeSubTypeDropDown);
                        utils.chooseValueFromSelectDropdown(typeSubTypeDropDown, value);
                        break;
                    case "Alert Source":
                        waits.waitForElementVisibility(alertSourceDropDown);
                        utils.chooseValueFromSelectDropdown(alertSourceDropDown, value);
                        break;
                    case "Alert ID":
                        if ("remembered".equalsIgnoreCase(value)) {
                            String remembered = scenarioDataContainer.getValue("alertId");
                            System.out.println("DEBUG [fillQueryAlertsFields]: 'Alert ID' = remembered ->"
                                    + " resolved alertId from scenarioDataContainer = [" + remembered + "]"
                                    + " (length=" + (remembered == null ? "null" : remembered.length()) + ")");
                            if (remembered == null || remembered.trim().isEmpty()) {
                                System.err.println("DEBUG [fillQueryAlertsFields]: WARNING - remembered alertId is"
                                        + " null/empty! The search will run with an empty Alert ID and find nothing.");
                            }
                            value = remembered;
                        }
                        waits.waitForElementVisibility(searchAlertId);
                        searchAlertId.clear();
                        searchAlertId.sendKeys(value);
                        System.out.println("DEBUG [fillQueryAlertsFields]: typed into Alert ID field = [" + value + "]");
                        break;
                    case "Date From":
                        waits.waitForElementVisibility(dateFrom);
                        dateFrom.clear();
                        dateFrom.sendKeys(value);
                        break;
                    case "Created Between/From":
                        waits.waitForElementToBeClickableAndClick(createdBetweenFromInput);
                        createdBetweenFromInput.clear();
                        createdBetweenFromInput.sendKeys(value);
                        createdBetweenFromInput.sendKeys(Keys.TAB);
                        break;
                    case "Active/Inactive":
                        waits.waitForElementVisibility(activeFlag);
                        utils.chooseValueFromSelectDropdown(activeFlag, value);
                        break;
                    case "Status":
                        waits.waitForElementVisibility(alertStatus);
                        utils.chooseValueFromSelectDropdown(alertStatus, value);
                        break;
                    case "Assigned to":
                        waits.waitForElementVisibility(assignedToField);
                        assignedToField.clear();
                        assignedToField.sendKeys(value);
                        break;
                    case "Information Requested?":
                        waits.waitForElementVisibility(informationRequestedFlagField);
                        utils.chooseValueFromSelectDropdown(informationRequestedFlagField, value);
                        break;
                    case "Follow-up":
                        waits.waitForElementVisibility(followUpField);
                        utils.chooseValueFromSelectDropdown(followUpField, value);
                        break;
                    case "Priority":
                        waits.waitForElementVisibility(priorityField);
                        utils.chooseValueFromSelectDropdown(priorityField, value);
                        break;
                    default:
                        break;
                }
            }
        }
    }

    public void fillWlmViewSearchCriteria(AllAlerts allAlerts, List<Map<String, String>> mapList) {
        expandSupplementaryAttributesLabel();
        for (Map<String, String> aList : mapList) {
            String field = aList.get("field");
            String value = aList.get("value");
            if (value != null) {
                switch (field) {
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
                    case "Active/Inactive":
                        waits.waitForElementVisibility(activeFlag);
                        utils.chooseValueFromSelectDropdown(activeFlag, allAlerts.getActiveInactive());
                        break;
                    case "Status":
                        waits.waitForElementVisibility(alertStatus);
                        utils.chooseValueFromSelectDropdown(alertStatus, allAlerts.getStatus());
                        break;
                    case "Type/Sub-Type":
                        waits.waitForElementVisibility(typeSubTypeDropDown);
                        utils.chooseValueFromSelectDropdown(typeSubTypeDropDown, value);
                        break;
                    case "Assignment Status":
                        System.out.println("NOT IMPLEMENTED - do it if needed");
                        break;
                    default:
                        break;
                }
            }
        }
    }

    public void openAlert() {
        // Locator of the DataTables "processing" overlay that can intercept the click, and of the
        // first alert link. Under full-regression load the overlay appears/disappears repeatedly,
        // so we first wait for it to finish and then delegate to a robust click that guards against
        // and retries on interception, falling back to a JS click as a last resort.
        //
        // The alert-id cell is matched with contains(@class,'ALERT_IDENTIFIER') rather than an exact
        // class: the "sorting_1" suffix is only present while the table is sorted by Alert Id, so an
        // exact-match locator would silently miss the link (and never click) on any other sort order.
        By processingOverlay = By.xpath("//div[contains(@id,'interactiveListTable_processing')]");
        By firstAlertLink = By.xpath(
                "(//td[contains(concat(' ', normalize-space(@class), ' '), ' ALERT_IDENTIFIER ')]/a)[1]");
        waits.waitForProcessingToFinish(processingTable);
        waits.clickIgnoringProcessingOverlay(firstAlertLink, processingOverlay, 30);
    }

    public void applyFiltersToWlmResultView(List<Map<String, String>> mapList) {
        resetResultView();
        for (Map<String, String> aList : mapList) {
            String field = aList.get("field");
            String value = aList.get("value");

            if (value != null) {
                switch (field) {
                    case "TypeSubType Filter":
                        waits.waitForProcessingToFinish(processingTable);
                        typeSubTypeFilterInput.sendKeys(value);
                        typeSubTypeFilterInput.sendKeys(Keys.ENTER);
                        break;
                    case "Status Filter":
                        waits.waitForProcessingToFinish(processingTable);
                        statusFilterInput.sendKeys(value);
                        typeSubTypeFilterInput.sendKeys(Keys.ENTER);
                        break;
                    case "NumberOfMatchesTo Filter":
                        waits.waitForProcessingToFinish(processingTable);
                        numberOfMatchesToFilter.sendKeys(value);
                        typeSubTypeFilterInput.sendKeys(Keys.ENTER);
                        break;
                    case "NumberOfMatchesFrom Filter":
                        waits.waitForProcessingToFinish(processingTable);
                        numberOfMatchesFromFilter.sendKeys(value);
                        typeSubTypeFilterInput.sendKeys(Keys.ENTER);
                        break;
                    default:
                        logger.info("\"" + field + "\"" + " - SUCH FILTER IS NOT IMPLEMENTED");
                        break;
                }
            }
        }
    }


    public void fillDateFromField(String date) {
        dateFrom.clear();
        dateFrom.sendKeys(date);
    }

    public void changeSearchView(String view) {
        waits.waitForElementToBeClickableAndClick(chooseViewDropdown);
        if (view.equals("Generic")) {
            waits.waitForElementToBeClickableAndClick(selectGenericViewButton);
        } else if (view.equals("Watch List Manager")) {
            waits.waitForElementToBeClickableAndClick(selectWatchListManagerViewButton);
        } else if (view.equals("Insurance")) {
            waits.waitForElementToBeClickableAndClick(selectInsuranceViewButton);
        } else {
            logger.error("FAIL  {}", "There is no such view to choose");
        }
    }

    public void fillSearchAlertIdField(String id) {
        searchAlertId.clear();
        searchAlertId.sendKeys(id);
    }

    public void fillActiveInactiveField(String activeInactive) {
        waits.waitForElementVisibility(activeFlag);
        utils.chooseValueFromSelectDropdown(activeFlag, activeInactive);
    }

    public void fillSubTypeField(String type) {
        waits.waitForElementVisibility(typeSubTypeDropDown);
        utils.chooseValueFromSelectDropdown(typeSubTypeDropDown, type);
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
        String path = "//select[contains(@id,'STATUS_ID')]/option[contains(text(),\'" + status + "\')]";
        waits.waitForElementToBeClickable(activeFlag);
        utils.chooseValueFromSelectDropdown(activeFlag, "Active");
        if (!utils.isElementPresent(By.xpath(path))) {
            utils.chooseValueFromSelectDropdown(activeFlag, "Inactive");
        }
        waits.waitForElementToBeClickable(By.xpath(path));
        utils.chooseValueFromSelectDropdown(alertStatus, status);
    }

    public void selectActiveIncative(String status) {
        String path = "//select[@id=\"EIM_AlertsSearch__ACTIVE_FLAG\"]/option[contains(text(),\'" + status + "\')]";
        waits.waitForElementToBeClickable(activeFlag);
        utils.chooseValueFromSelectDropdown(activeFlag, status);
    }

    public void selectAlertInStatus(String status) {
        String path = "//select[@id=\"EIM_AlertsSearch__STATUS_ID\"]/option[contains(text(),\'" + status + "\')]";
        waits.waitForElementToBeClickable(alertStatus);
        utils.chooseValueFromSelectDropdown(alertStatus, status);
    }

    public void openAdditionalAttributesSection() {
        if (!activeFlag.isDisplayed()) {
            supplementaryAttributesLabel.click();
        }
    }


    public boolean isOrgUnitOptionPresent(String option) {
        try {
            new Select(organizationUnitDropDown).selectByVisibleText(option);
            return true;
        } catch (Exception e) {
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

    private void expandSupplementaryAttributesLabel() {
        if (!activeFlag.isDisplayed()) {
            waits.waitForElementToBeClickableAndClick(supplementaryAttributesLabel);
            waits.waitForElementVisibility(activeFlag);
        }
    }


    /**
     * Function which allows to use dynamic filter on the result section of search screen
     */


    public void selectFirstAvailableAlert() {
        waits.waitForElementToBeClickableAndClick(firstAvailableAlert);
    }

    public void selectFirstAvailableAlertWaitingForSeconds(int seconds) {
        waits.waitForElementToBeClickable(firstAvailableAlert, seconds);
        firstAvailableAlert.click();
    }

    public void selectFirstAvailableCustomerLinkOfAlert() {
        waits.waitForElementToBeClickableAndClick(firstMainCustomerName);
    }


    public boolean isInGroupDropdownPresent() {
        return utils.isElementPresent(inGroupDropdown);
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


    public void getFirstAvailableAlertId() {
        resetResultView();
        waits.waitForProcessingToFinish(processingTable);
        String alertId = firstAvailableAlert.getText();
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

    public void selectAlert() {
        driver.manage().timeouts().implicitlyWait(5, TimeUnit.SECONDS);
        driver.manage().timeouts().pageLoadTimeout(5, TimeUnit.SECONDS);
        JavascriptExecutor executor = (JavascriptExecutor) driver;
        executor.executeScript("arguments[0].scrollIntoView(true);", firstAlert);

        By processingOverlay = By.id("SNB_WLM_Query_AlertsSearchResults_interactiveListTable_processing");
        waits.waitForElementInvisibility(processingOverlay);

        waits.waitForElementToBeClickable(firstAlert);
        firstAlert.click();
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



    public void searchRememberedAlert() {
        resetResultView();
        clearButton.click();
        waits.waitForElementVisibility(searchAlertId);
        searchAlertId.clear();
        searchAlertId.sendKeys(scenarioDataContainer.getValue("alertId"));
    }

    public void searchFirstRememberedAlert() {
        resetResultView();
        waits.waitForElementVisibility(searchAlertId);
        searchAlertId.clear();
        searchAlertId.sendKeys(scenarioDataContainer.getValue("firstAvailableNotLockedAlertId"));
    }

    public void searchSecondRememberedAlert() {
        resetResultView();
        waits.waitForElementVisibility(searchAlertId);
        searchAlertId.clear();
        searchAlertId.sendKeys(scenarioDataContainer.getValue("secondAvailableNotLockedAlertId"));
    }


    public boolean isLabelPresent(String label) {
        String path = "//div[contains(@class,'success')]/p[contains(text(),'" + label + "')]";
        return utils.isElementPresent(By.xpath(path));
    }

    public void assignFirstNotLockedAlertToMeUsingHyperlink() {
        resetResultView();
        waits.waitForProcessingToFinish(processingTable);
        boolean found = false;
        while (!found) {
            for (int i = 1; i < 21; i++) {
                String firstNotLockedAlertIcon = "//table[contains(@id,'AlertsSearchResults')]//tbody//tr[" + i + "]"
                        + "//td[contains(@class,'ROW_LOCK')][not(.//img)]";
                String firstNotLockedAssignToMeHyperlink = "//table[contains(@id,'AlertsSearchResults')]//tbody//tr["
                        + i + "]//a[contains(text(),'Assign to me')]";
                waits.waitForElementToBeClickable(firstAlert);
                boolean isNotLockedAndReadyToAssign = (utils.isElementPresent(By.xpath(firstNotLockedAlertIcon))
                        && utils.isElementPresent(By.xpath(firstNotLockedAssignToMeHyperlink)));
                if (!isNotLockedAndReadyToAssign && i == 20) {
                    waits.waitForElementToBeClickableAndClick(nextResultPage);
                } else if (isNotLockedAndReadyToAssign) {
                    getAlertId(i);
                    waits.waitForElementToBeClickableAndClick(By.xpath(firstNotLockedAssignToMeHyperlink));
                    found = true;
                    break;
                }
            }
        }
    }

    private String getAlertId(int i) {
        String alertId = driver.findElement(By.xpath("//table/tbody/tr["
                + i + "]//td[contains(@class,'ALERT_IDENTIFIER')]/a")).getText();
        scenarioDataContainer.putValue("alertId", alertId);
        return alertId;
    }

    public void selectOptionFromMassActionDropdown(String option) {
        switch (option) {
            case "SanAndPepAndAm":
                utils.chooseValueFromAnyDropdown(massKeyActionDropdown, sanAndPepAndAmMassActionButton);
                break;
            default:
                logger.info("\"" + option + "\"" + " - NO SUCH MASS ACTION IMPLEMENTED");
        }
    }

    public void selectActionOnMassActionPopup(String action) {
        utils.chooseValueFromSelectDropdown(actionDropdownOnMassActionPopup, action);
    }

    public void selectReasonOnMassActionPopup(String reason) {
        utils.chooseValueFromSelectDropdown(reasonDropdownOnMassActionPopup, reason);
    }

    public boolean isActionPresentedOnMassActionPopup(String action) {
        return utils.isValueAvailableOnSelectDropdown(actionDropdownOnMassActionPopup, action);
    }

    public void fillAndRememberCommentFieldOnMassActionPopup(String comment) {
        commentFieldOnMassActionPopup.sendKeys(comment);
        scenarioDataContainer.putValue("Comment", comment);
    }


    public void clickSave() {
        waits.waitForElementToBeClickableAndClick(saveButton);
    }


    public void resetResultView() {
        waits.waitForProcessingToFinish(processingTable);
        waits.waitForElementToBeClickableAndClick(changeOrResetViewDropdown);
        waits.waitForElementToBeClickableAndClick(resetResultViewButton);
    }

    public void selectReassignUserCheckbox() {
        waits.waitForElementToBeClickableAndClick(reassignUserCheckbox);
    }

    public ArrayList<String> getMatchingUsersNamesList() {
        By matchingUsersRowsXpath = By.xpath("//table[contains(@id,'atchingUse')]"
                + "/tbody/tr[contains(@id,'atchingUse')]");
        List<WebElement> matchingUsersRows = driver.findElements(matchingUsersRowsXpath);
        ArrayList<String> matchingUsersNamesList = new ArrayList<>();

        for (int i = 1; i <= matchingUsersRows.size(); i++) {
            matchingUsersNamesList.add(driver.findElement(By.xpath(
                    "(//td[contains(@class, 'serName')])[" + i + "]")).getText());
        }
        return matchingUsersNamesList;
    }


    public void assignAlertUsingFirstRelatedCasesHyperlink() {
        waits.waitForElementToBeClickableAndClick(firstRelatedCase);
        waits.waitForElementToBeClickableAndClick(firstRelatedCaseAssignButton);
    }


    public boolean assertThatFirstAlertStatus(String status) {
        waits.waitForProcessingToFinish(processingTable);
        driver.manage().timeouts().implicitlyWait(3, TimeUnit.SECONDS);
        String firstStatus = firstRowStatus.getText();
        return (firstStatus.equals(status));
    }

    public void fillSearchMainCustomerIdField(String id) {
        mainCustomerId.clear();
        mainCustomerId.sendKeys(id);
    }

    public void insertRememberedTransactionIdIntoMessageId() {
        // Try to get transaction ID from multiple possible container keys
        String txnId = scenarioDataContainer.getValue("currentTransactionId");
        System.out.println("DEBUG: Retrieved transaction ID from 'currentTransactionId': " + txnId);

        // If not found in currentTransactionId, try transactionIds (comma-separated list)
        if (txnId == null || txnId.isEmpty()) {
            String allTxnIds = scenarioDataContainer.getValue("transactionIds");
            System.out.println("DEBUG: Retrieved transaction IDs from 'transactionIds': " + allTxnIds);

            if (allTxnIds != null && !allTxnIds.isEmpty()) {
                // Get the first transaction ID from the comma-separated list
                String[] idArray = allTxnIds.split(",");
                if (idArray.length > 0) {
                    txnId = idArray[0].trim();
                    System.out.println("DEBUG: Using first transaction ID from list: " + txnId);
                }
            }
        }

        if (txnId == null || txnId.isEmpty()) {
            throw new AssertionError("No remembered transaction ID to insert. Checked keys: 'currentTransactionId' and 'transactionIds'");
        }

        System.out.println("DEBUG: Waiting for processing to finish...");
        waits.waitForProcessingToFinish(processingTable);

        // Retry mechanism to handle StaleElementReferenceException
        int maxAttempts = 3;
        for (int attempt = 1; attempt <= maxAttempts; attempt++) {
            try {
                System.out.println("DEBUG: Attempt " + attempt + " - Finding message ID field...");

                WebElement messageIdField = null;
                String usedXPath = "UNKNOWN";

                // Try filter in All Transactions table first
                try {
                    System.out.println("DEBUG: Attempting to find Message ID filter in All Transactions table");
                    messageIdField = driver.findElement(By.xpath("//input[@id='SNB_WLM_TransactionWorklist_SelectedTransactions_interactiveListTable_WLM_SelectedTransactions_MessageID_filterCell_0']"));
                    usedXPath = "XPATH_MESSAGE_ID_FILTER_ALL_TRANSACTIONS (table filter)";
                    System.out.println("DEBUG: Successfully found Message ID filter in All Transactions table");
                } catch (NoSuchElementException e) {
                    System.out.println("DEBUG: All Transactions table filter not found, trying Active Transactions filter");

                    // Try filter in Active Transactions table
                    try {
                        messageIdField = driver.findElement(By.xpath(XPATH_MESSAGE_ID_FILTER));
                        usedXPath = "XPATH_MESSAGE_ID_FILTER (table filter)";
                        System.out.println("DEBUG: Successfully found Message ID filter in Active Transactions table");
                    } catch (NoSuchElementException ex2) {
                        System.out.println("DEBUG: Active Transactions filter not found, trying parameter field");

                        // Try parameter field (primary)
                        try {
                            messageIdField = driver.findElement(By.xpath("//input[contains(@title,'Message Id') or contains(@title,'Message ID')]"));
                            usedXPath = "XPATH_MESSAGE_ID_INPUT (parameter field)";
                            System.out.println("DEBUG: Successfully found message ID parameter field using primary XPath");
                        } catch (NoSuchElementException ex3) {
                            // Try parameter field (alternative)
                            System.out.println("DEBUG: Primary parameter field not found, trying alternative XPath");
                            messageIdField = driver.findElement(By.xpath("//input[@id='SNB_WLM_AlertsSearch__WLM_AlertsSearch_MessageID']"));
                            usedXPath = "XPATH_MESSAGE_ID_ALERT_SEARCH (alternative parameter field)";
                            System.out.println("DEBUG: Successfully found message ID field using alternative XPath");
                        }
                    }
                }

                System.out.println("DEBUG: Using XPath: " + usedXPath);

                System.out.println("DEBUG: Waiting for element visibility...");
                waits.waitForElementVisibility(messageIdField);

                System.out.println("DEBUG: Element is visible, scrolling into view...");
                ((JavascriptExecutor) driver).executeScript("arguments[0].scrollIntoView(true);", messageIdField);

                // Try clearing and setting value using Selenium first (more reliable)
                boolean valueSetSuccessfully = false;
                try {
                    System.out.println("DEBUG: Attempting to set value using Selenium sendKeys...");
                    messageIdField.clear();
                    Thread.sleep(300);
                    messageIdField.sendKeys(txnId);
                    Thread.sleep(300);

                    String actualValue = messageIdField.getAttribute("value");
                    System.out.println("DEBUG: Selenium approach - field value: " + actualValue);

                    if (txnId.equals(actualValue)) {
                        System.out.println("✅ Value set successfully using Selenium sendKeys");
                        valueSetSuccessfully = true;
                    }
                } catch (Exception e) {
                    System.out.println("⚠️ Selenium sendKeys failed: " + e.getMessage());
                }

                // Fallback to JavaScript if Selenium didn't work
                if (!valueSetSuccessfully) {
                    System.out.println("DEBUG: Falling back to JavaScript approach...");
                    ((JavascriptExecutor) driver).executeScript("arguments[0].value='';", messageIdField);
                    Thread.sleep(200);
                    ((JavascriptExecutor) driver).executeScript("arguments[0].value=arguments[1];", messageIdField, txnId);

                    String actualValue = (String) ((JavascriptExecutor) driver).executeScript("return arguments[0].value;", messageIdField);
                    System.out.println("DEBUG: JavaScript approach - field value: " + actualValue);

                    if (txnId.equals(actualValue)) {
                        System.out.println("✅ Value set successfully using JavaScript");
                        valueSetSuccessfully = true;
                    }
                }

                if (!valueSetSuccessfully) {
                    System.out.println("❌ FAILED to set value in field!");
                    throw new AssertionError("Could not set transaction ID value in Message ID field");
                }

                // Trigger events to activate filter
                System.out.println("DEBUG: Triggering filter activation events...");
                ((JavascriptExecutor) driver).executeScript(
                        "arguments[0].focus();"
                                + "arguments[0].dispatchEvent(new Event('input', { bubbles: true }));"
                                + "arguments[0].dispatchEvent(new Event('change', { bubbles: true }));"
                                + "arguments[0].dispatchEvent(new Event('keyup', { bubbles: true }));"
                                + "arguments[0].blur();",
                        messageIdField
                );

                // Wait for filter to apply
                System.out.println("DEBUG: Waiting for filter to apply...");
                waits.waitForProcessingToFinish(processingTable);

                System.out.println("✅ Successfully inserted and filtered for transaction ID on attempt " + attempt);
                System.out.println("Remembered Message ID: " + txnId);
                return; // Success - exit method

            } catch (org.openqa.selenium.StaleElementReferenceException e) {
                System.out.println("⚠️ StaleElementReferenceException on attempt " + attempt + " - element became stale, retrying...");
                if (attempt == maxAttempts) {
                    System.out.println("❌ Failed after " + maxAttempts + " attempts due to stale element");
                    throw new AssertionError("Failed to insert transaction ID after " + maxAttempts + " attempts - element keeps becoming stale", e);
                }
                // Wait a bit before retrying
                try {
                    Thread.sleep(500);
                } catch (InterruptedException ie) {
                    Thread.currentThread().interrupt();
                }
            } catch (Exception e) {
                System.out.println("❌ Unexpected error on attempt " + attempt + ": " + e.getMessage());
                if (attempt == maxAttempts) {
                    throw new AssertionError("Failed to insert transaction ID after " + maxAttempts + " attempts", e);
                }
                // Wait a bit before retrying
                try {
                    Thread.sleep(500);
                } catch (InterruptedException ie) {
                    Thread.currentThread().interrupt();
                }
            }
        }
    }
}