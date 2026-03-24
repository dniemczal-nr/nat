package com.netreveal.pages.menuItems.groupWork;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.CommonDataHolder;
import com.netreveal.support.FunctionalInterfacesNAT;
import com.netreveal.support.SimpleSupport;
import com.netreveal.support.Utils;
import com.netreveal.support.pages.AllAlerts;
import org.openqa.selenium.*;
import org.openqa.selenium.interactions.Actions;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.ExpectedConditions;

import java.time.Duration;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.concurrent.TimeUnit;
import java.util.stream.Collectors;

public class AllAlertsPage extends CommonNetRevealPage<AllAlertsPage> {

    @FindBy(xpath = "//span[contains(@id,'Search')][contains(text(),'Search')]")
    private WebElement searchButton;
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
    @FindBy(xpath = "//span[contains(@class,'group')]//div")
    private WebElement inGroupDropdown;
    @FindBy(xpath = "//a[contains(@type,'button') and contains(@title,'Select Watc')]")
    private WebElement selectWatchListManagerViewButton;
    @FindBy(xpath = "//span[contains(@class,'hange') and contains(@class,'iew')]//parent::a")
    private WebElement changeOrResetViewDropdown;
    @FindBy(xpath = "(//a[contains(@class,'eset') and contains(@class,'utton')])[1]")
    private WebElement resetResultViewButton;
    @FindBy(xpath = "//a[contains(@id,'back')]/img")
    private WebElement backButton;
    @FindBy(xpath = "//table[contains(@id,'interactiveListTable')]")
    private WebElement alertsSearchResultsTable;
    @FindBy(xpath = "(//td[contains(concat('',normalize-space(@class),' '),'CUSTOMER_NAME')]/a)[1]")
    private WebElement firstCustomerName;
    @FindBy(xpath = "//span[contains(@id,'AssignAlert')]/img")
    private WebElement massAssignButton;
    @FindBy(xpath = "//input[contains(@id,'searchEIMUser_userName')]")
    private WebElement searchEimUsername;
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
    @FindBy(xpath = "//a[contains(@id,'SupplementaryAttr')]")
    private WebElement supplementaryAttributesLabel;
    @FindBy(xpath = "//a[contains(@id,'LinkedTo')]")
    private WebElement linkedToLabel;
    @FindBy(xpath = "//input[contains(@id,'CreatedBetween') and contains(@id,'FROM')]")
    private WebElement dateFrom;
    @FindBy(xpath = "//input[contains(@id,'AssignedToSep')]")
    private WebElement assignedToField;
    @FindBy(xpath = "//input[contains(@id,'Search_AlertID') or contains(@id, 'SearchAlertId')]")
    private WebElement searchAlertId;
    @FindBy(xpath = "//span[contains(text(),'+/- Columns')]")
    private WebElement plusMinusColumns;
    @FindBy(xpath = "//select[contains(@id,'ACTIVE_FLAG')]")
    private WebElement activeFlag;
    @FindBy(xpath = "//input[contains(@id, 'CaseID')]")
    private WebElement searchCaseIdInput;
    @FindBy(xpath = "//div[contains(@id,'interactiveListTable_processing')]")
    private WebElement processingField;
    @FindBy(xpath = "//div[contains(@class,'warning')]")
    private WebElement warning;
    @FindBy(xpath = "//a[contains(@id,'interactiveListTable_next')]")
    private WebElement nextResultPage;
    @FindBy(xpath = "(//a[contains(text(),'Assign to me')])[1]")
    private WebElement assignToMe;
    @FindBy(xpath = "//select[contains(@id,'STATUS_ID')] | //div[contains(@id,'Status')]//input")
    private WebElement alertStatus;
    @FindBy(xpath = "//input[contains(@id,'interactiveListTable_EIM_CustomerRiskRate')]")
    private WebElement customerRiskRateFilterCell;
    @FindBy(xpath = "//input[contains(@name, 'SUBJECT_SOURCE_REF_ID')]")
    private WebElement linkedSubjectRefIdInput;
    @FindBy(xpath = "//input[contains(@id,'EIM_AlertsSearch__EIM_SearchAlertsCustomerSourceRefId')]")
    private WebElement customerSourceRefId;
    @FindBy(xpath = "//select[contains(@id, 'AlertsSearch__ORGUNIT_ID')]")
    private WebElement organizationUnitInput;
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
    @FindBy(xpath = "//label[contains(@for, 'checkedRow')][1]")
    private WebElement firstCddCheckbox;
    @FindBy(xpath = "//span[contains(@id,'LinkAlertToCurrentCase')]")
    private WebElement linkAlertToCurrentCaseButton;
    @FindBy(xpath = "//textarea[contains(@id,'ReasonAndComment')]")
    private WebElement commentField;
    @FindBy(xpath = "//span[contains(@id,'Save')]")
    private WebElement saveButton;
    @FindBy(xpath = "//span[contains(@id,'SaveMass')]")
    private WebElement saveMassActionButton;
    @FindBy(xpath = "//a[contains(@title, 'Alert Identifier')]")
    private WebElement firstAvailableAlert;
    @FindBy(xpath = "(//td[contains(@class,'check')]/input[contains(@type,'checkbox')][not" +
                    "(following-sibling::td[@class=' ROW_LOCK']/img)]/../label)[1]")
    private WebElement firstAvailableNotLockedAlertCheckbox;
    @FindBy(xpath = "(//td[contains(@class,'check')]/input[contains(@type,'checkbox')][not" +
                    "(following-sibling::td[@class=' ROW_LOCK']/img)]/../label)[2]")
    private WebElement secondAvailableNotLockedAlertCheckbox;
    @FindBy(xpath = "(//td[contains(@class,'check')]/input[contains(@type,'checkbox')][not" +
                    "(following-sibling::td[@class=' ROW_LOCK']/img)])[1]/../../td[contains(@class,'IDENTIFIER')]/a")
    private WebElement firstAvailableNotLockedAlertId;
    @FindBy(xpath = "(//td[contains(@class,'check')]/input[contains(@type,'checkbox')][not" +
                    "(following-sibling::td[@class=' ROW_LOCK']/img)])[2]/../../td[contains(@class,'IDENTIFIER')]/a")
    private WebElement secondAvailableNotLockedAlertId;
    @FindBy(xpath = "(//span[contains(@id,'MyAlertCreateNewCaseLinkAlert')])[1]")
    private WebElement linkAlertToNewCaseButton;
    @FindBy(xpath = "//span[contains(@id,'LinkToExistingCase')]")
    private WebElement linkAlertToExistingCaseButton;
    @FindBy(xpath = "//input[contains(@id,'SearchCases_CaseIdentifier')]")
    private WebElement searchCaseId;
    @FindBy(xpath = "(//td[contains(concat('',normalize-space(@class),' '),'SELECT_CASE')]/a)[1]")
    private WebElement firstAvailableCase;
    @FindBy(xpath = "//div[contains(@id,'interactiveListTable_paginate')]")
    private WebElement previousNextButton;
    @FindBy(xpath = "//span[contains(@id,'clear')]")
    private WebElement clearButton;
    @FindBy(xpath = "//span[contains(@id,'AssignAlert')]")
    private WebElement assignIcon;
    @FindBy(xpath = "(//td[contains(concat('',normalize-space(@class),' '),'ALERT_IDENTIFIER')]/a)[1]")
    private WebElement firstAlert;
    @FindBy(xpath = "(//table[contains(@id, 'SearchResults')]//tbody//tr[not(child::td/child::img)]//td[contains" +
                    "(concat(' ',normalize-space(@class),' '),'ALERT_IDENTIFIER')]/a)[1]")
    private WebElement firstNotLockedAlert;
    @FindBy(xpath = "//table[contains(@id, 'SearchResults')]//tr[   td[contains(concat(' ', normalize-space(@class), ' '), ' ROW_LOCK ') and normalize-space(.)='']   and   td[contains(concat(' ', normalize-space(@class), ' '), ' DOMAIN_CODE ') and not(contains(., 'Armament'))] ]//td[contains(concat(' ', normalize-space(@class), ' '), ' ALERT_IDENTIFIER ')]/a")
    private WebElement firstNonArmamentNotLockedAlert;
    @FindBy(xpath = "(//table[contains(@id, 'SearchResults')]//tbody//tr[not(child::td/child::img)]//td[contains" +
                    "(concat(' ',normalize-space(@class),' '),'ALERT_IDENTIFIER')]/a)[2]")
    private WebElement secondNotLockedAlert;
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
    @FindBy(xpath = "//span[contains(@id, 'ContextSwitch_Alert0')]")
    private WebElement allAlertPageViewButton;
    @FindBy(xpath = "//a[contains(@title, 'Select Watch List Manager View')]")
    private WebElement switchToWatchListManager;
    @FindBy(xpath = "//input[contains(@id, 'CreatedBetween__FROM')]")
    private WebElement createdBetweenFromInput;
    @FindBy(xpath = "//a[contains(text(), 'Assign to me')][1]")
    private WebElement assignToMeLink;
    @FindBy(xpath = "//input[contains(@id,'EIM_SearchAlertsMainCustomerName')]")
    private WebElement mainCustomerNameInput;
    @FindBy(xpath = "//a[contains(@id,'QAReviewAlertButton')][1]")
    private List<WebElement> openForQa;


    public static AllAlertsPage initAllAlertsPage() {
        return new AllAlertsPage().get();
    }

    public void clickSearch() {
        if (utils.isElementPresent(searchButton)) {
            searchButton.click();
        }
    }

    public List<WebElement> getListOfAlertsSearchResults() {
        String listXpath = SimpleSupport.getXpathForListOfElementInElement(alertsSearchResultsTable.getAttribute("id"));
        waits.waitForElementInvisibility(processingField);
        waits.waitForElementVisibility(By.xpath(listXpath));
        return driver.findElements(By.xpath(listXpath));
    }

    public void fillAllAlertsFields(AllAlerts allAlerts, List<Map<String, String>> mapList) {
        expandSupplementaryAttributesLabel();
        for (Map<String, String> aList : mapList) {
            String field = aList.get("field");
            String value = aList.get("value");
            logger.debug("Filling field: {}", field);
            logger.debug("Value: {}", value);
            if (value != null) {
                switch (field) {
                    case "Type/Sub-Type" -> {
                        waits.waitForElementVisibility(typeSubTypeDropDown);
                        utils.chooseValueFromSelectDropdown(typeSubTypeDropDown, allAlerts.getTypeSubType());
                    }
                    case "Alert Source" -> {
                        waits.waitForElementVisibility(alertSourceDropDown);
                        utils.chooseValueFromSelectDropdown(alertSourceDropDown, allAlerts.getAlertSource());
                    }
                    case "Alert ID" -> {
                        waits.waitForElementVisibility(searchAlertId);
                        searchAlertId.clear();
                        searchAlertId.sendKeys(allAlerts.getSearchAlertId());
                    }
                    case "Date From" -> {
                        waits.waitForElementVisibility(dateFrom);
                        dateFrom.clear();
                        dateFrom.sendKeys(allAlerts.getDateFrom());
                    }
                    case "Created Between/From" -> {
                        waits.waitForElementToBeClickableAndClick(createdBetweenFromInput);
                        createdBetweenFromInput.clear();
                        createdBetweenFromInput.sendKeys(allAlerts.getCreatedBetweenFrom());
                        createdBetweenFromInput.sendKeys(Keys.TAB);
                    }
                    case "Active/Inactive" -> {
                        waits.waitForElementVisibility(activeFlag);
                        utils.chooseValueFromSelectDropdown(activeFlag, allAlerts.getActiveInactive());
                    }
                    case "Status" -> {
                        waits.waitForElementVisibility(alertStatus);
                        logger.debug("Choosing status with value: {}", allAlerts.getStatus());
                        utils.chooseValueFromSelectDropdown(alertStatus, allAlerts.getStatus());
                    }
                    case "Assigned to" -> {
                        waits.waitForElementVisibility(assignedToField);
                        assignedToField.clear();
                        assignedToField.sendKeys(allAlerts.getAssignedTo());
                    }
                    case "Main Customer Id" -> {
                        waits.waitForElementVisibility(linkedSubjectRefIdInput);
                        linkedSubjectRefIdInput.clear();
                        linkedSubjectRefIdInput.sendKeys(allAlerts.getAssignedTo());
                    }
                    case "Customer Name" -> {
                        waits.waitForElementVisibility(mainCustomerNameInput);
                        mainCustomerNameInput.clear();
                        mainCustomerNameInput.sendKeys(allAlerts.getCustomerName());
                    }
                    case "Customer Source Ref Id" -> {
                        waits.waitForElementVisibility(customerSourceRefId);
                        customerSourceRefId.clear();
                        customerSourceRefId.sendKeys(allAlerts.getCustomerRefId());
                    }
                    case "Organization Unit" -> {
                        waits.waitForElementVisibility(organizationUnitInput);
                        utils.chooseValueFromSelectDropdown(organizationUnitInput, allAlerts.getOrganizationUnit());
                    }
                    default -> {
                    }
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
                    case "Alert ID" -> {
                        waits.waitForElementVisibility(searchAlertId);
                        searchAlertId.clear();
                        searchAlertId.sendKeys(allAlerts.getSearchAlertId());
                    }
                    case "Date From" -> {
                        waits.waitForElementVisibility(dateFrom);
                        dateFrom.clear();
                        dateFrom.sendKeys(allAlerts.getDateFrom());
                    }
                    case "Active/Inactive" -> {
                        waits.waitForElementVisibility(activeFlag);
                        utils.chooseValueFromSelectDropdown(activeFlag, allAlerts.getActiveInactive());
                    }
                    case "Status" -> {
                        waits.waitForElementVisibility(alertStatus);
                        utils.chooseValueFromSelectDropdown(alertStatus, allAlerts.getStatus());
                    }
                    case "Assignment Status" -> System.out.println("NOT IMPLEMENTED - do it if needed");
                    default -> {
                    }
                }
            }
        }
    }

    public void applyFiltersToWlmResultView(List<Map<String, String>> mapList) {
        resetResultView();
        for (Map<String, String> aList : mapList) {
            String field = aList.get("field");
            String value = aList.get("value");

            if (value != null) {
                switch (field) {
                    case "TypeSubType Filter" -> {
                        waits.waitForProcessingToFinish(processingTable);
                        typeSubTypeFilterInput.sendKeys(value);
                        typeSubTypeFilterInput.sendKeys(Keys.ENTER);
                    }
                    case "Status Filter" -> {
                        waits.waitForProcessingToFinish(processingTable);
                        statusFilterInput.sendKeys(value);
                        typeSubTypeFilterInput.sendKeys(Keys.ENTER);
                    }
                    case "NumberOfMatchesTo Filter" -> {
                        waits.waitForProcessingToFinish(processingTable);
                        numberOfMatchesToFilter.sendKeys(value);
                        typeSubTypeFilterInput.sendKeys(Keys.ENTER);
                    }
                    case "NumberOfMatchesFrom Filter" -> {
                        waits.waitForProcessingToFinish(processingTable);
                        numberOfMatchesFromFilter.sendKeys(value);
                        typeSubTypeFilterInput.sendKeys(Keys.ENTER);
                    }
                    default -> logger.info("\"" + field + "\"" + " - SUCH FILTER IS NOT IMPLEMENTED");
                }
            }
        }
    }

    public void expandAllSearchFilters() {
        expandLinkedToLabel();
        expandSupplementaryAttributesLabel();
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
        } else {
            logger.error("FAIL  {}", "There is no such view to choose");
        }
    }

    public void fillSearchAlertIdField(String id) {
        searchAlertId.clear();
        searchAlertId.sendKeys(id);
    }

    public void fillSearchSubjectIdField(String id) {
        linkedSubjectRefIdInput.clear();
        linkedSubjectRefIdInput.sendKeys(id);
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
        new Actions(driver).moveToElement(columnCheckbox).moveByOffset(-300, 0).pause(1000).click().pause(2000).build().perform();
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
        String path = "//select[contains(@id,'STATUS_ID')]/option[contains(text(),'" + status + "')]";
        waits.waitForElementToBeClickable(activeFlag);
        utils.chooseValueFromSelectDropdown(activeFlag, "Active");
        if (!utils.isElementPresent(By.xpath(path))) {
            utils.chooseValueFromSelectDropdown(activeFlag, "Inactive");
        }
        waits.waitForElementToBeClickable(By.xpath(path));
        utils.chooseValueFromSelectDropdown(alertStatus, status);
    }

    public void selectActiveIncative(String status) {
        waits.waitForElementToBeClickable(activeFlag);
        utils.chooseValueFromSelectDropdown(activeFlag, status);
    }

    public void openAdditionalAttributesSection() {
        if (!activeFlag.isDisplayed()) {
            supplementaryAttributesLabel.click();
        }
    }

    public void openAlertInStatus(String status) {
        boolean found = false;
        int row = 1;
        while (!found) {
            while (row <= 20 && !found) {
                String path = ("(//tr/td[contains(text(),'%s')]/preceding-sibling::td[contains(concat(' '," +
                               "normalize-space(@class),' '),'ALERT_IDENTIFIER')]/a)[%d]").formatted(status, row);
                waits.waitForElementToBeClickableAndClick(By.xpath(path));
                if (utils.isElementPresent(warning) && warning.isDisplayed()) {
                    new Actions(driver).pause(2000).moveToElement(backButton).click().build().perform();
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

    private void expandSupplementaryAttributesLabel() {
        if (!activeFlag.isDisplayed()) {
            waits.waitForElementToBeClickableAndClick(supplementaryAttributesLabel);
            waits.waitForElementVisibility(activeFlag);
        }
    }

    private void expandLinkedToLabel() {
        if (!searchCaseIdInput.isDisplayed()) {
            waits.waitForElementToBeClickableAndClick(linkedToLabel);
            waits.waitForElementVisibility(searchCaseIdInput);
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
                    case "Customer Risk Rate" -> {
                        waits.waitForElementVisibility(customerRiskRateFilterCell);
                        customerRiskRateFilterCell.clear();
                        customerRiskRateFilterCell.sendKeys(allAlerts.getCustomerRiskRate());
                    }
                    case "Branch" -> {
                        waits.waitForElementVisibility(branchFilterCell);
                        branchFilterCell.clear();
                        branchFilterCell.sendKeys(allAlerts.getBranch());
                    }
                    case "Relationship Manager" -> {
                        waits.waitForElementVisibility(relationshipManagerFilterCell);
                        relationshipManagerFilterCell.clear();
                        relationshipManagerFilterCell.sendKeys(allAlerts.getRelationshipManager());
                    }
                    case "Case Status" -> {
                        waits.waitForElementVisibility(caseStatusFilterCell);
                        caseStatusFilterCell.clear();
                        caseStatusFilterCell.sendKeys(allAlerts.getCaseStatus());
                        waits.waitForElementToBeClickableAndClick(caseStatusFilterArrowToDropdown);
                    }
                    case "Case Reason" -> {
                        waits.waitForElementVisibility(caseReasonFilterCell);
                        caseReasonFilterCell.clear();
                        caseReasonFilterCell.sendKeys(allAlerts.getCaseReason());
                    }
                    case "PEP" -> {
                        waits.waitForElementVisibility(pepFilterCell);
                        pepFilterCell.clear();
                        pepFilterCell.sendKeys(allAlerts.getPep());
                    }
                    case "RCA" -> {
                        waits.waitForElementVisibility(rcaFilterCell);
                        rcaFilterCell.clear();
                        rcaFilterCell.sendKeys(allAlerts.getRca());
                    }
                    default -> {
                    }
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
        commentField.sendKeys("Test comment");
        waits.waitForElementToBeClickableAndClick(saveButton);
    }

    public void selectFirstAvailableAlert() {
        try {
            JavascriptExecutor js = (JavascriptExecutor) driver;
            js.executeScript("window.scrollBy(0,1000)", "");
            waits.waitForElementToBeClickableAndClick(firstAvailableAlert);
        } catch (TimeoutException | ElementClickInterceptedException e) {
            JavascriptExecutor js = (JavascriptExecutor) driver;
            js.executeScript("window.scrollBy(0,1000)", "");
            waits.waitForElementToBeClickableAndClick(firstAvailableAlert);
        }
    }

    public void selectFirstAvailableAlertWaitingForSeconds(int seconds) {
        waits.waitForElementToBeClickable(firstAvailableAlert, seconds);
        firstAvailableAlert.click();
    }

    public void selectFirstAvailableLinkOnCustomer() {
        waits.waitForElementToBeClickableAndClick(firstCustomerName);
    }

    public void goToNextPageIfNotLockedAlertIsNotPresent() {
        waits.waitForProcessingToFinish(processingTable);
        while (!utils.isElementPresent(firstNotLockedAlert)) {
            waits.waitForElementToBeClickableAndClick(nextResultPage);
        }
    }

    public void openFirstNotLockedAlert() {
        goToNextPageIfNotLockedAlertIsNotPresent();
        try {
            waits.waitForElementToBeClickableAndClick(firstNotLockedAlert);
        } catch (ElementClickInterceptedException e) {
            ((JavascriptExecutor) driver).executeScript("arguments[0].scrollIntoView(true);", firstNotLockedAlert);
            waits.waitForElementToBeClickableAndClick(firstNotLockedAlert);
        }
        int counter = 0;
        while (isEntityLockedNotificationPresent() && counter < 5) {
            clickBackButton();
            goToNextPageIfNotLockedAlertIsNotPresent();
            waits.waitForElementToBeClickableAndClick(firstNotLockedAlert);
            counter++;
        }
    }
    
    public void openFirstNonArmamentNotLockedAlertFaster() {
        CommonDataHolder.getInstance().setSkipOutcome(false); // Reset skipOutcome flag
        try {
            firstNonArmamentNotLockedAlert.click();
        } catch (Exception e) {
            utils.clickUsingJavascript(firstNonArmamentNotLockedAlert);
        }
    }
    
    public void openFirstNotLockedAlertFaster() {
        CommonDataHolder.getInstance().setSkipOutcome(false); // Reset skipOutcome flag
        try {
            firstNotLockedAlert.click();
        } catch (Exception e) {
            utils.clickUsingJavascript(firstNotLockedAlert);
        }
    }

    public void openSecondNotLockedAlertFaster() {
        CommonDataHolder.getInstance().setSkipOutcome(false); // Reset skipOutcome flag
        try {
            secondNotLockedAlert.click();
        } catch (Exception e) {
            utils.clickUsingJavascript(secondNotLockedAlert);
        }
    }

    public void selectType(String type) {
        String path = "//select[contains(@id,'DOMAIN_ID')]/option[contains(text(),\"" + type + "\")]";
        waits.waitForElementToBeClickableAndClick(By.xpath(path));
    }

    public void linkAlertToNewCase() {
        waits.waitForElementToBeClickableAndClick(linkAlertToNewCaseButton);
    }

    public void linkAlertToExistingCase() {
        waits.waitForElementToBeClickableAndClick(linkAlertToExistingCaseButton);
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

    public void chooseLinkAlertToNewCaseIcon() {
        WebElement masterButton = driver.findElement(By.xpath("//*[@id" +
                                                              "=\"EIM_AlertsSearchResultsEIM_Nutto_MyAlertCreateNewCaseLinkAlert_35\"]"));
        WebElement slaveButton = driver.findElement(By.xpath("//*[@id" +
                                                             "=\"EIM_AlertsSearchResultsWLM_PEP_MyAlertCreateNewCaseLinkAlert_3OneClickEIM_Nutto_MyAlertCreateNewCaseLinkAlert_3140\"]"));
        Utils.scrollBy(-400, driver);
        new Actions(driver)
                .moveToElement(masterButton)
                .pause(Duration.ofSeconds(1))
                .moveToElement(slaveButton)
                .click(slaveButton)
                .build()
                .perform();
    }

    public boolean isCorrectIconPresent(String iconType) {
        switch (iconType.toLowerCase()) {
            case "link to new case" -> {
                if (utils.isElementPresent(linkAlertToNewCaseButton)) {
                    return true;
                }
            }
            case "link to existing case" -> {
                if (utils.isElementPresent(linkAlertToExistingCaseButton)) {
                    return true;
                }
            }
            case "link to current case" -> {
                if (utils.isElementPresent(linkAlertToCurrentCaseButton)) {
                    return true;
                }
            }
            case "assign" -> {
                if (utils.isElementPresent(assignIcon)) {
                    return true;
                }
            }
            default -> System.out.println("Action not found");
        }
        return false;
    }

    public void chooseLinkAlertToCurentCaseIcon() {
        waits.waitForElementToBeClickableAndClick(linkAlertToCurrentCaseButton);
    }

    public boolean isInGroupDropdownPresent() {
        return utils.isElementPresent(inGroupDropdown);
    }

    public boolean isAppropriateAlertIdPresent() {
        String path =
                "//td[contains(concat('',normalize-space(@class),' '),'ALERT_IDENTIFIER')]/a[contains(text(),'" + scenarioDataContainer.getValue("alertId") + "')]";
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
        Thread currentThread = Thread.currentThread();
        scenarioDataContainer.putValue("alertId" + currentThread.getId(), alertId);
    }

    public void getFirstAvailableAlertId() {
        waits.waitForElementVisibility(getHeader());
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

    public void fillSearchAssignedToField(String assignment) {
        waits.waitForElementVisibility(assignToTextArea);
        assignToTextArea.clear();
        assignToTextArea.sendKeys(assignment);
    }

    public void fillAlertIdFieldWithRememberedValue() {
        searchAlertId.clear();
        searchAlertId.sendKeys(scenarioDataContainer.getValue("alertId"));
    }

    public void fillAlertIdField(String value) {
        searchAlertId.clear();
        searchAlertId.sendKeys(value);
    }

    public void clickSendNotificationIcon() {
        waits.waitForElementToBeClickableAndClick(sendNotificationIcon);
    }

    public void fillNotificationMessage() {
        waits.waitForElementVisibility(notificationMessageField);
        String uniqueText = utils.getTextWithUniqueTimestamp("Test text");
        notificationMessageField.sendKeys(uniqueText);
        scenarioDataContainer.putValue("sampleText", uniqueText);
    }

    public void findMatchingUserAndSelectIt(String user) {
        waits.waitForProcessingToFinish(processingTable);
        waits.waitForElementVisibility(nameField);
        nameField.clear();
        nameField.sendKeys("%" + utils.getUserSystemName(user) + "%");
        waits.waitForElementToBeClickableAndClick(searchButton);
        waits.waitForElementToBeClickableAndClick(firstMatchingUser);
    }

    public void clickSend() {
        waits.waitForElementToBeClickableAndClick(sendButton);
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

    public void clickSendEmailIcon() {
        waits.waitForElementToBeClickableAndClick(sendEmailIcon);
    }

    public void fillRequiredToSendEmailFields(String addressee) {
        waits.waitForElementVisibility(emailsSection);
        addresseeField.clear();
        addresseeField.sendKeys(addressee);
        String uniqueText = utils.getTextWithUniqueTimestamp("Test text");
        messageBodyField.clear();
        messageBodyField.sendKeys(uniqueText);
        scenarioDataContainer.putValue("messageBody", uniqueText);
    }

    public boolean isEmailPresent() throws InterruptedException {
        waits.waitForElementVisibility(emailsSection);
        String path =
                "//textarea[contains(@name,'MESSAGE_BODY')][contains(text(),'" + scenarioDataContainer.getValue(
                        "messageBody") + "')]";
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
        String path = "//div[contains(@class,'success')]/p[contains(text(),'" + label + "')]";
        return utils.isElementPresent(By.xpath(path));
    }

    public void assignFirstNotLockedAlertToMeUsingHyperlink() {
        boolean found = false;
        while (!found) {
            for (int i = 1; i < 21; i++) {
                String firstNotLockedAlertIcon =
                        "//table[contains(@id,'AlertsSearchResults')]/tbody/tr[" + i + "]" + "/td[contains(@class," + "'ROW_LOCK')][not(.//img)]";
                String firstNotLockedAssignToMeHyperlink =
                        "//table[contains(@id,'AlertsSearchResults')]/tbody/tr[" + i + "]//a[contains(text(),'Assign "
                        + "to me')]";
                waits.waitForElementToBeClickable(firstAlert);
                boolean isNotLockedAndReadyToAssign =
                        (utils.isElementPresent(By.xpath(firstNotLockedAlertIcon)) && utils.isElementPresent(By.xpath(firstNotLockedAssignToMeHyperlink)));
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
        Thread currentThread = Thread.currentThread();
        String alertId = driver.findElement(By.xpath(("//table/tbody/tr[%d]//td[contains(@class,'ALERT_IDENTIFIER')" +
                                                      "]/a").formatted(i))).getText();
        scenarioDataContainer.putValue("alertId" + currentThread.getId(), alertId);
        return alertId;
    }

    public void selectOptionFromMassActionDropdown(String option) {
        if (option.equals("SanAndPepAndAm")) {
            utils.chooseValueFromAnyDropdown(massKeyActionDropdown, sanAndPepAndAmMassActionButton);
        } else {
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

    public void fillAndRememberCommentField(String comment) {
        commentField.sendKeys(comment);
        scenarioDataContainer.putValue("Comment", comment);
    }

    public void clickSaveOnMassActionPopup() {
        waits.waitForElementToBeClickableAndClick(saveMassActionButton);
    }

    public void clickSave() {
        waits.waitForElementToBeClickableAndClick(saveButton);
    }

    public void selectFirstNotLockedAlertCheckbox() {
        scenarioDataContainer.putValue("firstAvailableNotLockedAlertId", firstAvailableNotLockedAlertId.getText());
        CommonDataHolder.getInstance().setFirstAlertId(firstAvailableNotLockedAlertId.getText());
        Utils.scrollBy(1000, driver);
        waits.waitForElementVisibility(firstAvailableNotLockedAlertCheckbox);
        waits.waitForElementToBeClickableAndClick(firstAvailableNotLockedAlertCheckbox);
    }

    public void selectSecondNotLockedAlertCheckbox() {
        scenarioDataContainer.putValue("secondAvailableNotLockedAlertId", secondAvailableNotLockedAlertId.getText());
        CommonDataHolder.getInstance().setSecondAlertId(firstAvailableNotLockedAlertId.getText());
        waits.waitForElementVisibility(secondAvailableNotLockedAlertCheckbox);
        waits.waitForElementToBeClickableAndClick(secondAvailableNotLockedAlertCheckbox);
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
        By matchingUsersRowsXpath = By.xpath("//table[contains(@id,'atchingUse')]/tbody/tr[contains(@id,'atchingUse')" +
                                             "]");
        List<WebElement> matchingUsersRows = driver.findElements(matchingUsersRowsXpath);
        ArrayList<String> matchingUsersNamesList = new ArrayList<>();

        for (int i = 1; i <= matchingUsersRows.size(); i++) {
            matchingUsersNamesList.add(driver.findElement(By.xpath("(//td[contains(@class, 'serName')])[" + i + "]")).getText());
        }
        return matchingUsersNamesList;
    }

    public boolean doesMatchingUsersResultContainsOnlyPeersForUser(String user) {
        waits.waitForProcessingToFinish(processingTable);
        waits.waitForElementVisibility(nameField);
        nameField.clear();
        nameField.sendKeys("%" + utils.getUserSystemName(user) + "%");
        waits.waitForElementToBeClickableAndClick(searchButton);
        waits.waitForProcessingToFinish(processingTable);
        String peersNameBeginning = utils.getUserPeersBeginning(user);
        boolean result = true;
        for (String name : getMatchingUsersNamesList()) {
            if (!name.contains(peersNameBeginning)) {
                result = false;
                break;
            }
        }
        return result;
    }

    public void assignAlertUsingMassActionAssign(String username) {
        waits.waitForElementToBeClickableAndClick(massAssignButton);
        searchEimUsername.sendKeys(username);
        waits.waitForElementToBeClickableAndClick(searchButton);
        waits.waitForElementToBeClickableAndClick(By.xpath("//span[contains(text(),'" + username + "')]"));
        provideActionComment();
    }

    public void selectAssignToMeLink() {
        JavascriptExecutor js = (JavascriptExecutor) driver;
        js.executeScript("window.scrollBy(0,1000)", "");
        try {
            waits.waitForElementToBeClickableAndClick(assignToMeLink);
        } catch (Exception e) {
            utils.clickUsingJavascript(assignToMeLink);
        }
    }

    public boolean assertThatIAmOnWatchListManagerScreen() {
        String pageView = allAlertPageViewButton.getText();
        if (!pageView.equals("View: Watch List Manager")) {
            waits.waitForElementToBeClickableAndClick(allAlertPageViewButton);
            waits.waitForElementToBeClickableAndClick(switchToWatchListManager);
        }
        return true;
    }

    public void selectFirstNotLockedCddAlert() {
        // the issue is seems to be click in the alert id before table sorting result are presented to check
        driver.manage().timeouts().implicitlyWait(3, TimeUnit.SECONDS);
        driver.manage().timeouts().pageLoadTimeout(2, TimeUnit.SECONDS);
        JavascriptExecutor executor = (JavascriptExecutor) driver;
        executor.executeScript("arguments[0].scrollIntoView(true);", firstAlert);

        waits.waitForElementToBeClickable(firstAlert);
        while (!utils.isElementPresent(firstNotLockedAlert)) {
            waits.waitForElementToBeClickableAndClick(nextResultPage);
        }
        waits.waitForElementToBeClickable(firstNotLockedAlert);
        firstNotLockedAlert.click();
    }

    public boolean assertThatFirstAlertStatus(String status) {
        waits.waitForProcessingToFinish(processingTable);
        driver.manage().timeouts().implicitlyWait(3, TimeUnit.SECONDS);
        WebElement firstRowStatus = driver.findElement(By.xpath("//td[contains(@class,'STATUS_CODE')][1]"));
        String firstStatus = firstRowStatus.getText();
        return firstStatus.equals(status);
    }

    public void selectTheFirstCddCheckbox() {
        JavascriptExecutor executor = (JavascriptExecutor) driver;
        executor.executeScript("arguments[0].scrollIntoView(true);", firstCddCheckbox);

        wait.until(ExpectedConditions.elementToBeClickable(firstCddCheckbox));
        firstCddCheckbox.click();
    }

    public void clickMassActionAssignButton() {
        massAssignButton.click();
    }

    /****
     * List[WebElement] openForQa;
     * And transfers it into a map, too
     * */
    public void hoverOverOpenForQaAndSelectSP() {
        Map<String, WebElement> buttons =
                openForQa.stream()
                        .filter(FunctionalInterfacesNAT::filterMainAndSpQaButtonsAllAlerts)
                        .collect(Collectors.toMap(element -> element.getAttribute("title")
                                .toLowerCase(), element -> element));
        Actions actions = new Actions(driver);
        actions.moveToElement(buttons.get("open for qa"))
                .pause(Duration.ofSeconds(1))
                .moveToElement(buttons.get("wlm s&p"))
                .click(buttons.get("wlm s&p"))
                .build()
                .perform();
    }

    public void hoverOverOpenForQaAndSelectTF() {
        Map<String, WebElement> buttons =
                openForQa.stream()
                        .filter(FunctionalInterfacesNAT::filterMainAndTfQaButtonsAllAlerts)
                        .collect(Collectors.toMap(element -> element.getAttribute("title")
                                .toLowerCase(), element -> element));
        Actions actions = new Actions(driver);
        actions.moveToElement(buttons.get("open for qa"))
                .pause(Duration.ofSeconds(1))
                .moveToElement(buttons.get("wlm tf"))
                .click(buttons.get("wlm tf"))
                .build()
                .perform();
    }
}
