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

public class AllAlertsPage extends CommonNetRevealPage<AllAlertsPage> {

    public static AllAlertsPage initAllAlertsPage() {
        return new AllAlertsPage().get();
    }

    @FindBy(xpath = "//span[contains(@id,'Search')][contains(text(),'Search')]")
    private WebElement searchButton;

    @FindBy(xpath = "//label[normalize-space(text())='Unassigned']")
    private WebElement unassignedRadioButton;

    @FindBy(xpath = "//div[contains(@id,'Assignment')]//label[contains(text(),'Assigned')]")
    private WebElement assignedRadioButton;

    @FindBy(xpath = "//div[contains(@id,'Assignment')]//label[contains(text(),'All')]")
    private WebElement allRadioButton;

    @FindBy(xpath = "//tr[contains(@id, 'Resultsrow0')]//a")
    private WebElement firstUserFromList;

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

    @FindBy(xpath = "//span[contains(@class,'change-view')]")
    private WebElement changeOrResetViewDropdown;

    @FindBy(xpath = "(//a[contains(@class,'reset') and contains(@class,'button')])[1]")
    private WebElement resetResultViewButton;

    @FindBy(xpath = "//a[contains(@id,'back')]/img")
    private WebElement backButton;

    @FindBy(xpath = "//table[contains(@id,'interactiveListTable')]")
    private WebElement alertsSearchResultsTable;

    @FindBy(xpath = "(//td[contains(concat('',normalize-space(@class),' '),'CUSTOMER_NAME')]/a)[1]")
    private WebElement firstMainCustomerName;

    @FindBy(xpath = "(//td[contains(@class,'RELATED_CASE')]//img)[1]")
    private WebElement firstRelatedCase;

    @FindBy(xpath = "(//td[contains(@class,'RelatedCases_Assign')]//img)[1]")
    private WebElement firstRelatedCaseAssignButton;

    @FindBy(xpath = "//span[contains(@id,'AssignAlert')]/img")
    private WebElement massAssignButton;

    @FindBy(xpath = "//input[contains(@id,'searchEIMUser_userName')]")
    private WebElement searchEimUsername;

    @FindBy(xpath = "//div[contains(@id,'interactiveListTable_processing')]")
    private WebElement alertSearchResultsTableProcessing;

    @FindBy(xpath = "//select[contains(@id,'DOMAIN_ID')]")
    private WebElement typeSubTypeDropDown;

    @FindBy(xpath = "//input[contains(@title,'Type/Sub')]")
    private WebElement typeSubTypeFilterInput;

    @FindBy(xpath = "//select[contains(@id,'PEP_FLAG')]")
    private WebElement customerPepStatusDropDown;

    @FindBy(xpath = "//select[contains(@id,'SOURCE_SYSTEM')]")
    private WebElement sourceSystemDropDown;

    @FindBy(xpath = "//select[contains(@id,'AT_DATASOURCE_ID')]")
    private WebElement dataSourceDropDown;

    @FindBy(xpath = "//select[contains(@id,'REASON_GROUP_DEF_ID')]")
    private WebElement detectionCheckDropDown;

    @FindBy(xpath = "//input[contains(@title,'Status')]")
    private WebElement statusFilterInput;

    @FindBy(xpath = "//input[contains(@title,'Number') and contains(@title,'From')]")
    private WebElement numberOfMatchesFromFilter;

    @FindBy(xpath = "//input[contains(@title,'Number') and contains(@title,'To')]")
    private WebElement numberOfMatchesToFilter;

    @FindBy(xpath = "//select[contains(@id,'RISK')]")
    private WebElement riskDropDown;

    @FindBy(xpath = "//select[contains(@id,'SOURCE_SYSTEM')]")
    private WebElement alertSourceDropDown;

    @FindBy(xpath = "//select[contains(@id,'ORGUNIT_ID')]")
    private WebElement organizationUnitDropDown;

    @FindBy(xpath = "//a[contains(@id,'SupplementaryAttr')]")
    private WebElement supplementaryAttributesLabel;

    @FindBy(xpath = "//a[contains(@id,'AssignmentAttr')]")
    private WebElement assignmentAttributesLabel;

    @FindBy(xpath = "//a[contains(@id,'LinkedTo')]")
    private WebElement linkedToLabel;

    @FindBy(xpath = "//input[contains(@id,'CreatedBetween') and contains(@id,'FROM')]")
    private WebElement dateFrom;

    @FindBy(xpath = "//input[contains(@id,'WLM_AlertsSearch_AssignedTo')]")
    private WebElement assignedToField;

    @FindBy(xpath = "//input[contains(@id,'WLM_AlertsSearch_AssignedBy')]")
    private WebElement assignedByField;

    @FindBy(xpath = "//input[contains(@id,'Search_AlertID') or contains(@id, 'SearchAlertId')]")
    private WebElement searchAlertId;

    @FindBy(xpath = "//a[contains(@title, 'Select to hide or show columns')]")
    private WebElement plusMinusColumns;

    @FindBy(xpath = "//select[contains(@id,'ACTIVE_FLAG')]")
    private WebElement activeFlag;

    @FindBy(xpath = "//input[contains(@name, 'CASE_ID')]")
    private WebElement searchCaseIdInput;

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

    @FindBy(xpath = "//select[contains(@id,'STATUS_ID')] | //div[contains(@id,'Status')]//input")
    private WebElement alertStatus;

    @FindBy(xpath = "//input[contains(@id,'interactiveListTable_EIM_CustomerRiskRate')]")
    private WebElement customerRiskRateFilterCell;

    @FindBy(xpath = "//input[contains(@name, 'SOURCE_REF_ID')]")
    private WebElement linkedSubjectRefIdInput;

    @FindBy(xpath = "//input[contains(@name, 'SUBJECT_NAME')]")
    private WebElement linkedSubjectNameInput;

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

    @FindBy(xpath = "(//td[contains(@class,'check')][input[contains(@type,'checkbox')]]"
            + "[not(following-sibling::td[@class=' ROW_LOCK']/img)])[1]")
    private WebElement firstNotLockedAlertCheckbox;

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

    @FindBy(xpath = "(//td[contains(concat('',normalize-space(@class),' '),'ALERT_IDENTIFIER')]/a)[1]")
    private WebElement firstAvailableAlert;

    @FindBy(xpath = "(//td[contains(@class,'check')][input[contains(@type,'checkbox')]]"
            + "[not(following-sibling::td[@class=' ROW_LOCK']/img)])[1]")
    private WebElement firstAvailableNotLockedAlertCheckbox;

    @FindBy(xpath = "(//td[contains(@class,'check')][input[contains(@type,'checkbox')]]"
            + "[not(following-sibling::td[@class=' ROW_LOCK']/img)])[2]")
    private WebElement secondAvailableNotLockedAlertCheckbox;

    @FindBy(xpath = "(//td[contains(concat('',normalize-space(@class),' '),'ALERT_IDENTIFIER')]/a)[1]")
    private WebElement firstAvailableNotLockedAlertId;

    @FindBy(xpath = "(//td[contains(concat('',normalize-space(@class),' '),'ALERT_IDENTIFIER')]/a)[2]")
    private WebElement secondAvailableNotLockedAlertId;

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

    @FindBy(xpath = "//img[contains(@alt, 'Go back to Alert')]")
    private WebElement goBackToAlertLink;

    @FindBy(xpath = "//img[contains(@alt, 'Attach new Note to selected alert(s)')]")
    private WebElement newNoteIcon;

    @FindBy(xpath = "//img[contains(@alt, 'Export to CSV')]")
    private WebElement exportToCsvIcon;

    @FindBy(xpath = "(//td[contains(concat('',normalize-space(@class),' '),'ALERT_IDENTIFIER')]/a)[1]")
    private WebElement firstAlert;

    @FindBy(xpath = "(//td[contains(@class,'ALERT_IDENTIFIER')]"
            + "[not(preceding-sibling::td[@class=' ROW_LOCK']/img)]//a)[1]")
    private WebElement firstNotLockedAlert;

    @FindBy(xpath = "(//td[contains(@class,'ASSIGNED_TO')])[1]")
    private WebElement assignment;

    @FindBy(xpath = "//input[contains(@id,'AssignedTo')]")
    private WebElement assignToTextArea;

    @FindBy(xpath = "//span[contains(@id,'AlertSearchNotify')]/img")
    private WebElement sendNotificationIcon;

    @FindBy(xpath = "//a[contains(@title,'Select to save a new view')]")
    private WebElement selectToSaveANewViewIcon;

    @FindBy(xpath = "//span[contains(@id,'CreateNewTask')]/img")
    private WebElement createNewTaskIcon;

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

    @FindBy(xpath = "//a[contains(@title,'Select to clear or hide/show filters')]")
    private WebElement hideShowFiltersIcon;

    @FindBy(xpath = "//input[contains(@name,'USER_EMAIL')]")
    private WebElement addresseeField;

    @FindBy(xpath = "//span[contains(@class,'MessageBody')]/textarea[contains(@name,'MESSAGE_BODY')]")
    private WebElement messageBodyField;

    @FindBy(xpath = "//a[contains (@id, 'WLM_OutcomeActionFrom')]")
    private WebElement outcomeButton;

    @FindBy(xpath = "//span[contains(@id, 'ContextSwitch_Alert0')]")
    private WebElement allAlertPageViewButton;

    @FindBy(xpath = "//a[contains(@title, 'Select Watch List Manager View')]")
    private WebElement switchToWatchListManager;

    @FindBy(xpath = "//a[contains(@title, 'Select Generic View')]")
    private WebElement switchToGenericView;

    @FindBy(xpath = "//input[contains(@id, 'CreatedBetween__FROM')]")
    private WebElement createdBetweenFromInput;

    @FindBy(xpath = "//a[contains(text(), 'Assign to me')][1]")
    private WebElement assignToMeLink;

    @FindBy(xpath = "//input[contains(@id,'EIM_searchEIMUser')]")
    private WebElement searchEimUserInput;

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
    public void fillAllAlertsFields(List<Map<String, String>> mapList) {
        expandSupplementaryAttributesLabel();
        expandLinkedToLabel();
        expandAssignmentAttributesLabel();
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
                        waits.waitForElementVisibility(searchAlertId);
                        searchAlertId.clear();
                        searchAlertId.sendKeys(value);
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
                    case "Assigned To":
                        waits.waitForElementVisibility(assignedToField);
                        assignedToField.clear();
                        assignedToField.sendKeys(value);
                        break;
                    case "Assigned By":
                        waits.waitForElementVisibility(assignedByField);
                        assignedByField.clear();
                        assignedByField.sendKeys(value);
                        break;
                    case "Main Customer Id":
                        waits.waitForElementVisibility(linkedSubjectRefIdInput);
                        linkedSubjectRefIdInput.clear();
                        linkedSubjectRefIdInput.sendKeys(value);
                        break;
                    case "Subject Name":
                        waits.waitForElementVisibility(linkedSubjectNameInput);
                        linkedSubjectNameInput.clear();
                        linkedSubjectNameInput.sendKeys(value);
                        break;
                    case "Customer Pep Status":
                        waits.waitForElementVisibility(customerPepStatusDropDown);
                        utils.chooseValueFromSelectDropdown(customerPepStatusDropDown, value);
                        break;
                    case "Source":
                        waits.waitForElementVisibility(sourceSystemDropDown);
                        utils.chooseValueFromSelectDropdown(sourceSystemDropDown, value);
                        break;
                    case "Data Source":
                        waits.waitForElementVisibility(dataSourceDropDown);
                        utils.chooseValueFromSelectDropdown(dataSourceDropDown, value);
                        break;
                    case "Detection Check":
                        waits.waitForElementVisibility(detectionCheckDropDown);
                        utils.chooseValueFromSelectDropdown(detectionCheckDropDown, value);
                        break;
                    case "Assignment Status":
                        if (value.equalsIgnoreCase("unassigned")) {
                            unassignedRadioButton.click();
                        } else if (value.equalsIgnoreCase("assigned")) {
                            assignedRadioButton.click();
                        } else if (value.equalsIgnoreCase("all")) {
                            allRadioButton.click();
                        } else {
                            logger.error("No such radio button for Assignment Status");
                        }
                        break;
                    default:
                        break;
                }
            }
        }
    }

    public void fillAllAlertsGenericViewFields(List<Map<String, String>> mapList) {
        expandSupplementaryAttributesLabel();
        expandLinkedToLabel();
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
                        waits.waitForElementVisibility(searchAlertId);
                        searchAlertId.clear();
                        searchAlertId.sendKeys(value);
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
                    case "Assigned To":
                        waits.waitForElementVisibility(assignedToField);
                        assignedToField.clear();
                        assignedToField.sendKeys(value);
                        break;
                    case "Assigned By":
                        waits.waitForElementVisibility(assignedByField);
                        assignedByField.clear();
                        assignedByField.sendKeys(value);
                        break;
                    case "Main Customer Id":
                        waits.waitForElementVisibility(linkedSubjectRefIdInput);
                        linkedSubjectRefIdInput.clear();
                        linkedSubjectRefIdInput.sendKeys(value);
                        break;
                    case "Subject Name":
                        waits.waitForElementVisibility(linkedSubjectNameInput);
                        linkedSubjectNameInput.clear();
                        linkedSubjectNameInput.sendKeys(value);
                        break;
                    case "Customer Pep Status":
                        waits.waitForElementVisibility(customerPepStatusDropDown);
                        utils.chooseValueFromSelectDropdown(customerPepStatusDropDown, value);
                        break;
                    case "Source":
                        waits.waitForElementVisibility(sourceSystemDropDown);
                        utils.chooseValueFromSelectDropdown(sourceSystemDropDown, value);
                        break;
                    case "Data Source":
                        waits.waitForElementVisibility(dataSourceDropDown);
                        utils.chooseValueFromSelectDropdown(dataSourceDropDown, value);
                        break;
                    default:
                        break;
                }
            }
        }
    }

    public void fillWlmViewSearchCriteria(AllAlerts allAlerts, List<Map<String, String>> mapList) {
        expandSupplementaryAttributesLabel();
        expandAssignmentAttributesLabel();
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
                    case "Assignment Status":
                        System.out.println("NOT IMPLEMENTED - do it if needed");
                        break;
                    default:
                        break;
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
        } else if (view.equals("Insurance")) {
            waits.waitForElementToBeClickableAndClick(selectInsuranceViewButton);
        } else {
            logger.error("FAIL  {}", "There is no such view to choose");
        }
        waitForProcessingToFinish();
    }

    public void fillSearchAlertIdField(String id) {
        searchAlertId.clear();
        searchAlertId.sendKeys(id);
    }

    public void fillSearchSubjectIdField(String id) {
        linkedSubjectRefIdInput.clear();
        linkedSubjectRefIdInput.sendKeys(id);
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
        String checkboxPath = "//a[.//span[normalize-space(.)=\"" + column + "\"]]//input[@type='checkbox']";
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
        String labelPath = "//span[normalize-space(.)=\"" + column + "\"]";
        WebElement columnLabel = driver.findElement(By.xpath(labelPath));
        waits.waitForElementVisibility(columnLabel);
        if (utils.isElementPresent(processingField)) {
            waits.waitForElementInvisibility(processingField, 10);
        }
    }

    public void selectColumnToBeVisibleScrollToView(String column) throws InterruptedException {
        waits.waitForElementToBeClickableAndClick(plusMinusColumns);
        waits.waitForSeconds("1");
        String checkboxPath = "//a[.//span[normalize-space(.)=\"" + column + "\"]]";
        WebElement columnOption = driver.findElement(By.xpath(checkboxPath));
        ((JavascriptExecutor) driver).executeScript(
                "arguments[0].scrollIntoView({block:'center'});", columnOption);
        WebElement checkbox = driver.findElement(By.xpath(checkboxPath));
        waits.waitForElementVisibility(checkbox);
        if (!checkbox.isSelected()) {
            checkbox.click();
        }
        if (utils.isElementPresent(processingField)) {
            waits.waitForElementInvisibility(processingField, 5);
        }
        new Actions(driver).moveToElement(plusMinusColumns)
                .moveByOffset(-300, 0)
                .pause(1000)
                .click()
                .pause(2000)
                .build()
                .perform();
    }

    public boolean isColumnOptionNotAccessibleInPanel(String column) throws InterruptedException {
        // Open the plusMinusColumns panel
        waits.waitForElementToBeClickableAndClick(plusMinusColumns);
        waits.waitForSeconds("1");

        // Check if the column option is present in the panel
        String checkboxPath = "//a[.//span[normalize-space(.)=\"" + column + "\"]]";
        boolean notPresent = !utils.isElementPresent(By.xpath(checkboxPath));

        // Close the plusMinusColumns panel
        new Actions(driver).moveToElement(plusMinusColumns)
                .moveByOffset(-300, 0)
                .pause(1000)
                .click()
                .pause(2000)
                .build()
                .perform();

        return notPresent;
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
        String columnPath = "//th[normalize-space(.)='" + column + "'] | //th/div[normalize-space(.)='" + column + "']";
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

    private void expandAssignmentAttributesLabel() {
        if (!unassignedRadioButton.isDisplayed()) {
            waits.waitForElementToBeClickableAndClick(assignmentAttributesLabel);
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

    public void chooseFirstNotLockedAlertCheckBox() {
        waits.waitForElementToBeClickableAndClick(firstNotLockedAlertCheckbox);
    }

    public void linkAlertToCurrentCase() {
        waits.waitForElementToBeClickableAndClick(linkAlertToCurrentCaseButton);
    }

    public void provideActionComment() {
        commentField.sendKeys("Test comment");
        waits.waitForElementToBeClickableAndClick(saveButton);
    }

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

    public void openFirstNotLockedAlertWithoutResetResults() {
        goToNextPageIfNotLockedAlertIsNotPresent();
        waits.waitForProcessingToFinish(processingTable);
        utils.scrollPageDown();
        waits.waitForProcessingToFinish(processingTable);
        waits.waitForElementToBeClickableAndClick(firstNotLockedAlert);
        int counter = 0;
        while (isEntityLockedNotificationPresent() && counter < 5) {
            clickBackButton();
            goToNextPageIfNotLockedAlertIsNotPresent();
            waits.waitForElementToBeClickableAndClick(firstNotLockedAlert);
            counter++;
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
            case "go back to alert":
                if (utils.isElementPresent(goBackToAlertLink)) {
                    return true;
                }
                break;
            case "attach new note to selected alert(s)":
                if (utils.isElementPresent(newNoteIcon)) {
                    return true;
                }
                break;
            case "send notification":
                if (utils.isElementPresent(sendNotificationIcon)) {
                    return true;
                }
                break;
            case "send email":
                if (utils.isElementPresent(sendEmailIcon)) {
                    return true;
                }
                break;
            case "create new task and associate with selected alert(s)":
                if (utils.isElementPresent(createNewTaskIcon)) {
                    return true;
                }
                break;
            case "key actions":
                if (utils.isElementPresent(massKeyActionDropdown)) {
                    return true;
                }
                break;
            case "select to save a new view":
                if (utils.isElementPresent(selectToSaveANewViewIcon)) {
                    return true;
                }
                break;
            case "select to change a view or reset view to default":
                if (utils.isElementPresent(resetResultViewButton)) {
                    return true;
                }
                break;
            case "select to clear or hide/show filters":
                if (utils.isElementPresent(hideShowFiltersIcon)) {
                    return true;
                }
                break;
            case "select to hide or show columns":
                if (utils.isElementPresent(plusMinusColumns)) {
                    return true;
                }
                break;
            case "export to csv":
                if (utils.isElementPresent(exportToCsvIcon)) {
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

    public void chooseFirstAlertCheckBoxAllAlertsPage() {
        waits.waitForElementToBeClickableAndClick(firstNotLockedAlertCheckbox);
    }

    public void assignIconByClickinIcon() {
        waits.waitForElementToBeClickableAndClick(assignIcon);
    }

    public void getAlertIdFromFirstAlert() {
        waits.waitForProcessingToFinish(processingTable);
        waits.waitForElementVisibility(firstAlert);
        String alertId = firstNotLockedAlert.getText();
        scenarioDataContainer.putValue("alertId", alertId);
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
        waits.waitForProcessingToFinish(processingTable);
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
        String path = "//div[contains(@class,'success')]/p[contains(text(),'" + label + "')]";
        return utils.isElementPresent(By.xpath(path));
    }

    public void assignFirstNotLockedAlertToMeUsingHyperlink() {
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

                    waits.waitForProcessingToFinish(processingTable);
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
        waits.waitForElementVisibility(firstAvailableNotLockedAlertCheckbox);
        waits.waitForElementToBeClickableAndClick(firstAvailableNotLockedAlertCheckbox);
    }

    public void selectSecondNotLockedAlertCheckbox() {
        scenarioDataContainer.putValue("secondAvailableNotLockedAlertId", secondAvailableNotLockedAlertId.getText());
        waits.waitForElementVisibility(secondAvailableNotLockedAlertCheckbox);
        waits.waitForElementToBeClickableAndClick(secondAvailableNotLockedAlertCheckbox);
    }

    public void resetResultView() {
        waits.waitForProcessingToFinish(processingTable);
        waits.waitForElementToBeClickableAndClick(changeOrResetViewDropdown);
        waits.waitForElementToBeClickableAndClick(resetResultViewButton);
        waits.waitForProcessingToFinish(processingTable);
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
            }
        }
        return result;
    }

    public void assignAlertUsingFirstRelatedCasesHyperlink() {
        waits.waitForElementToBeClickableAndClick(firstRelatedCase);
        waits.waitForElementToBeClickableAndClick(firstRelatedCaseAssignButton);
    }

    public void assignAlertUsingMassActionAssign(String username) {
        waits.waitForElementToBeClickableAndClick(massAssignButton);
        searchEimUsername.sendKeys(username);
        waits.waitForElementToBeClickableAndClick(searchButton);
        waits.waitForElementToBeClickableAndClick(firstUserFromList);
        provideActionComment();
    }

    public void assignAlertToUserFromGroupUsingMassActionAssign(String username, String group) {
        waits.waitForElementToBeClickableAndClick(massAssignButton);
        searchEimUsername.sendKeys(username);
        utils.chooseValueFromSelectDropdown(inGroupDropdown, group);
        waits.waitForElementToBeClickableAndClick(searchButton);
        waits.waitForElementToBeClickableAndClick(firstUserFromList);
        provideActionComment();
    }

    public void selectAssignToMeLink() {
        if (!assignToMeLink.isDisplayed()) {
            nextResultPage.click();
            waits.waitForElementToBeClickableAndClick(assignToMeLink);
        }
        waits.waitForElementToBeClickableAndClick(assignToMeLink);
    }

    public boolean assertThatIAmOnWatchListManagerScreen() {
        String pageView = allAlertPageViewButton.getText();
        if (!pageView.equals("View: Watch List Manager")) {
            waits.waitForElementToBeClickableAndClick(allAlertPageViewButton);
            waits.waitForElementToBeClickableAndClick(switchToWatchListManager);
        }
        return true;
    }

    public boolean assertThatIAmOnGenericScreen() {
        String pageView = allAlertPageViewButton.getText();
        if (!pageView.equals("View: Generic")) {
            waits.waitForElementToBeClickableAndClick(allAlertPageViewButton);
            waits.waitForElementToBeClickableAndClick(switchToGenericView);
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
        String firstStatus = firstRowStatus.getText();
        return (firstStatus.equals(status));
    }

    public void fillSearchMainCustomerIdField(String id) {
        mainCustomerId.clear();
        mainCustomerId.sendKeys(id);
    }
}