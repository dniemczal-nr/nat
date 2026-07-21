package com.netreveal.pages.menuItems.groupWork;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.ScenarioDataContainer;
import com.netreveal.support.SimpleSupport;
import com.netreveal.support.pages.AllAlerts;
import com.util.DateUtil;
import org.junit.Assert;
import org.openqa.selenium.*;
import org.openqa.selenium.interactions.Actions;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.Select;
import org.testng.asserts.SoftAssert;

import java.time.Duration;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.ZoneId;
import java.time.ZonedDateTime;
import java.time.format.DateTimeFormatter;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.concurrent.TimeUnit;

public class AllAlertsPage extends CommonNetRevealPage<AllAlertsPage> {

    public static AllAlertsPage initAllAlertsPage() {
        return new AllAlertsPage().get();
    }

    @FindBy(xpath = "//span[contains(@id,'Search')][contains(text(),'Search')]")
    private WebElement searchButton;

    @FindBy(xpath = "//div[contains(@id,'Assignment')]//label[contains(text(),'Unassigned')]")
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

    @FindBy(xpath = "//span[contains(@class,'hange') and contains(@class,'iew')]//parent::a")
    private WebElement changeOrResetViewDropdown;

    @FindBy(xpath = "//span[contains(text(), 'Reset to Default View')]")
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

    @FindBy(xpath = "//input[contains(@id,'AssignedToSep')]")
    private WebElement assignedToField;

    @FindBy(xpath = "//input[contains(@id,'Search_AlertID') or contains(@id, 'SearchAlertId')]")
    private WebElement searchAlertId;

    @FindBy(xpath = "//*[@class='ab-icon ab-icon-add-remove-columns']")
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

    @FindBy(xpath = "//textarea[contains(@id,'Comment')]")
    private WebElement commentField;

    @FindBy(xpath = "//span[contains(@id,'Save')]")
    private WebElement saveButton;

    @FindBy(xpath = "//span[contains(@id,'SaveMass')]")
    private WebElement saveMassActionButton;

    @FindBy(xpath = "(//td[contains(concat('',normalize-space(@class),' '),'ALERT_IDENTIFIER')]/a)[1]")
    private WebElement firstAvailableAlert;

    @FindBy(xpath = "//div[@class='ab-list-wrapper']//tbody//a[contains(@title,'Alert Identifier:')]")
    private WebElement firstClickAlert;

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

    @FindBy(xpath = "//span[contains(@id,'EIM_AssignAlert')]")
    private WebElement assignButton;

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

    @FindBy(xpath = "//button[@data-handler='today']")
    private WebElement todayButton;

    @FindBy(xpath = "//a[contains(@title, 'clear or hide/show filters')]")
    private WebElement clearOrHideShowFiltersButton;

    @FindBy(xpath = "//span[text()='Clear Filters']/parent::a")
    private WebElement clearFiltersButton;

    @FindBy(xpath = "//a[contains(text(), 'Assign to me')][1]")
    private WebElement assignToMeLink;

    @FindBy(xpath = "//input[contains(@id,'EIM_searchEIMUser')]")
    private WebElement searchEimUserInput;

    @FindBy(xpath = "//th[contains(@class,'ALERT_IDENTIFIER')]")
    private WebElement alertIdentifierSearchResultSortButton;

    @FindBy(xpath = "//span[@id=\"EIM_AlertsSearchResultsEIM__AlertsList_AddNote_Popup1_spanicon\"]")
    private WebElement addNotePopup1Button;

    @FindBy(xpath = "//textarea[@id=\"EIM__AlertsList_AddNote__EIM_AlertsList_AddNote_Note\"]")
    private WebElement commentNoteField;

    @FindBy(xpath = "//a[@id=\"EIM__AlertsList_AddNoteEIM__AlertsList_AddNote_Save20\"]")
    private WebElement saveNoteButton;

    @FindBy(css = "#ab-notification-description")
    private WebElement warningMessage;

    @FindBy(css = "#ab-notification-description")
    private WebElement warningMessageNotification;

    //added for EIM Notification//
    @FindBy(xpath = "//div[@class='sectionButtonContent']/div/div/a/span[@id='EIM_AlertsSearchResultsEIM_AlertSearchNotify_62_spanicon']")
    private WebElement alertSendNotification;

    //added for EIM Notification//
    @FindBy(xpath = "//textarea[@id='EIM_NewNotificationDetails__EIM_Notification_1']")
    private WebElement newNotificationText;

    @FindBy(xpath = "//span[@id='Send_spanicon']")
    private WebElement notificationSendButton;

    @FindBy(xpath = "//span[@class='ab-value ab-read-only ab-text-field' and text()='%s']")
    private WebElement userSelection;

    @FindBy(xpath = "//div[@class='sectionButtonContent']/div/div/a/span[@id='EIM_AlertsSearchResultsEIM_CreateNewTask_34_spanicon']")
    private WebElement createNewTaskButton;

    @FindBy(css = "#ab-notification-description")
    private WebElement warningForEmptyTask;

    @FindBy(xpath = "//a[@id='Save']")
    private WebElement saveTaskButton;

    @FindBy(xpath = "//textarea[@id= 'EIM_CreateNewAlertTask__EIM_alertTaskDescription']")
    private WebElement taskDescriptionField;

    @FindBy(xpath = "//input[@name='DUEDATE']")
    private WebElement dueDateInput;

    @FindBy(xpath = "//select[@id='EIM_CreateNewAlertTask__REMINDER']")
    private WebElement reminderInput;

    @FindBy(xpath = "//select[@id='EIM_CreateNewAlertTask__PRIORITY']")
    private WebElement priorityInput;

    @FindBy(xpath = "//button[@class='ui-datepicker-close ui-state-default ui-priority-primary ui-corner-all']")
    private WebElement datePickerDoneButton;

    @FindBy(css = "#EIM_buttonSection_14_context_alertPF_ContextSwitch_Alert_PaymentFraudEIM_Toolbar_Item_ContextSwitch_Alert3_spanicon")
    private WebElement selectFraudPaymentViewButton;

    //@FindBy(css = "#sectionContent-section3178")
    //*[@id="sectionContent-section3096"]/table/tbody/tr/td/span
    @FindBy(xpath = "//div[@role='dialog']//div[contains(@id,'sectionContent-section')]/table/tbody//span")
    private WebElement alertDescriptionPopUpMessage;

    @FindBy(xpath = "//td[contains(@class, 'SHORT_DESCRIPTION')]//a")
    private WebElement alertDescriptionPopUpMessageButton;

    @FindBy(xpath = "//td[@class='dataTables_empty']")
    private WebElement emptyDataTableMessage;

    @FindBy(xpath = "//div[@role='dialog']")
    private WebElement popUpDialogBox;

    @FindBy(xpath = "//td[@class=' STATUS']")
    private WebElement status;

    @FindBy(xpath = "//input[contains(@title,'Type/Sub-Type')]")
    private WebElement alertTypeFilter;

    @FindBy(xpath = "//td[@class=' latest_upload_failure_reason']")
    private WebElement latestUploadFailureReason;

    @FindBy(xpath = "//a[contains(@id, 'ClosingComment_Popup')]")
    private WebElement closingCommentPopupButton;

    @FindBy(xpath = "//span[contains(@class, 'ClosingCommentFull')]/span")
    private WebElement fullClosingCommentFromPopup;

    @FindBy(xpath = "//td[contains(@class, 'CLOSING_COMMENT')]")
    private WebElement closingCommentColumnFromTable;

    @FindBy(xpath = "//td[contains(@class, 'ASSIGNED_TO')]")
    private WebElement assignedToTableColumn;

    @FindBy(xpath = "//td[contains(@class, 'CLOSED_BY')]")
    private WebElement closedByTableColumn;

    @FindBy(xpath = "//td[contains(@class, 'CLOSED_ON')]")
    private WebElement closedOnTableColumn;

    @FindBy(xpath = "//button[@title = 'Close']")
    private WebElement popupCloseButton;

    public boolean isTableEmpty() {
        try {
            String expectedMessage = "No records found";
            String actualMessage = emptyDataTableMessage.getText();
            return actualMessage.equals(expectedMessage);
        } catch (NoSuchElementException e) {
            return false;
        }
    }

    public boolean dataDisplayed() {
        return alertDescriptionPopUpMessageButton.isDisplayed();
    }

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
        //expandSupplementaryAttributesLabel();
        //expandLinkedToLabel();
        //expandAssignmentAttributesLabel();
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
                    case "Assigned to":
                        waits.waitForElementVisibility(assignedToField);
                        assignedToField.clear();
                        assignedToField.sendKeys(value);
                        break;
                    case "Main Customer Id":
                        waits.waitForElementVisibility(linkedSubjectRefIdInput);
                        linkedSubjectRefIdInput.clear();
                        linkedSubjectRefIdInput.sendKeys(value);
                        break;
                    case "Assignment Status":
                        if (value.equalsIgnoreCase("unassigned")) {
                            unassignedRadioButton.click();
                        } else if (value.equalsIgnoreCase("assigned")) {
                            unassignedRadioButton.click();
                        } else if (value.equalsIgnoreCase("all")) {
                            unassignedRadioButton.click();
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

    public void fillWlmViewSearchCriteria(AllAlerts allAlerts, List<Map<String, String>> mapList) {
        expandSupplementaryAttributesLabel();
        //  expandAssignmentAttributesLabel();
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
                        dateFrom.sendKeys(resolveDynamicDateValue(allAlerts.getDateFrom()));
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
                    case "Organization Unit":
                        waits.waitForElementVisibility(organizationUnitDropDown);
                        utils.chooseValueFromSelectDropdown(organizationUnitDropDown, value);
                        break;
                    case "Alert Source":
                    case "Source":
                        waits.waitForElementVisibility(alertSourceDropDown);
                        utils.chooseValueFromSelectDropdown(alertSourceDropDown, value);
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

    public void fillFraudPaymentViewSearchCriteria(AllAlerts allAlerts, List<Map<String, String>> mapList) {
        expandSupplementaryAttributesLabelForPfView();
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
                        dateFrom.sendKeys(resolveDynamicDateValue(allAlerts.getDateFrom()));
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
                    case "Organization Unit":
                        waits.waitForElementVisibility(organizationUnitDropDown);
                        utils.chooseValueFromSelectDropdown(organizationUnitDropDown, value);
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

    private String resolveDynamicDateValue(String value) {
        if (value != null && "TODAY".equalsIgnoreCase(value.trim())) {
            return LocalDate.now().format(DateTimeFormatter.ofPattern("dd/MM/yyyy"));
        }
        return value;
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
        } else if (view.equals("Fraud - Payment")) {
            waits.waitForElementToBeClickableAndClick(selectFraudPaymentViewButton);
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

    public void fillActiveInactiveField(String activeInactive) {
        waits.waitForElementVisibility(activeFlag);
        utils.chooseValueFromSelectDropdown(activeFlag, activeInactive);
    }

    public void fillSubTypeField(String type) {
        waits.waitForElementVisibility(typeSubTypeDropDown);
        utils.chooseValueFromSelectDropdown(typeSubTypeDropDown, type);
    }

    public void clickColumnIfNotSelectedOnPlusMinusDropdown(String column) {
        waits.waitForElementToBeClickableAndClick(plusMinusColumns);
        try {
            Thread.sleep(2000);
        } catch (InterruptedException e) {
            e.printStackTrace();
        }
    }

    public void clickColumnOnPlusMinusDropdown(String column) {
        String checkboxPath = "//span[text()='" + column + "']/preceding-sibling::input";
        WebElement columnCheckbox = driver.findElement(By.xpath(checkboxPath));
        JavascriptExecutor executor = (JavascriptExecutor) driver;
        executor.executeScript("arguments[0].click();", columnCheckbox);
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

    private void expandSupplementaryAttributesLabelForPfView() {
        if (!typeSubTypeDropDown.isDisplayed()) {
            waits.waitForElementToBeClickableAndClick(supplementaryAttributesLabel);
            waits.waitForElementVisibility(typeSubTypeDropDown);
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
        waits.waitForElementVisibility(commentField);
        commentField.sendKeys("Test comment");
        waits.waitForElementToBeClickableAndClick(saveButton);
    }

    public void selectFirstAvailableAlert() {
        By firstAvailableUnlockedAlert = By.xpath("(//td[contains(@class,'ALERT_IDENTIFIER')]"
                + "[not(preceding-sibling::td[contains(@class,'ROW_LOCK')]/img)]/a)[1]");
        waits.waitForProcessingToFinish(processingTable);
        waits.waitForElementToBeClickableAndClickSafely(firstAvailableUnlockedAlert);
    }

    public void searchAlertByIdAcrossAllAssignmentStatuses(String alertId) {
        waits.waitForElementVisibility(searchAlertId);
        searchAlertId.clear();
        searchAlertId.sendKeys(alertId);
        waits.waitForElementToBeClickableAndClick(allRadioButton);
        clickSearch();
        resetResultView();
    }

    public void searchAlertByIdForAssignmentVerification(String alertId) {
        waits.waitForProcessingToFinish(processingTable);
        if (utils.isElementPresent(clearButton)) {
            waits.waitForElementToBeClickableAndClick(clearButton);
            waits.waitForProcessingToFinish(processingTable);
        }
        waits.waitForElementVisibility(searchAlertId);
        searchAlertId.clear();
        searchAlertId.sendKeys(alertId);
        clickSearch();
        resetResultView();
    }

    public boolean isAlertAssignedToUserInSearchResults(String alertId, String user) {
        String rowXpath = "//tr[.//td[contains(@class,'ALERT_IDENTIFIER')]//*[normalize-space()="
                + xpathLiteral(alertId) + "]]";
        String assignedToXpath = rowXpath + "//td[contains(@class,'ASSIGNED_TO')]"
                + "[contains(normalize-space(.), " + xpathLiteral(user) + ")]";
        waits.waitForProcessingToFinish(processingTable);
        return utils.isElementPresent(By.xpath(assignedToXpath));
    }

    private String xpathLiteral(String value) {
        if (!value.contains("'")) {
            return "'" + value + "'";
        }
        if (!value.contains("\"")) {
            return "\"" + value + "\"";
        }
        return "concat('" + value.replace("'", "', \"'\", '") + "')";
    }

    public boolean isAlertIdentifierPresent(String alertId) {
        String alertLinkXpath = "//td[contains(concat('',normalize-space(@class),' '),'ALERT_IDENTIFIER')]/a"
                + "[normalize-space()='" + alertId + "']";
        waits.waitForProcessingToFinish(processingTable);
        return utils.isElementPresent(By.xpath(alertLinkXpath));
    }

    public void selectAlertByIdentifier(String alertId) {
        String alertLinkXpath = "//td[contains(concat('',normalize-space(@class),' '),'ALERT_IDENTIFIER')]/a"
                + "[normalize-space()='" + alertId + "']";
        By alertLink = By.xpath(alertLinkXpath);
        waits.waitForProcessingToFinish(processingTable);
        waits.waitForElementToBeClickable(alertLink, 10);
        WebElement alert = driver.findElement(alertLink);
        ((JavascriptExecutor) driver).executeScript("arguments[0].scrollIntoView(true);", alert);
        waits.waitForElementToBeClickableAndClick(alert);
    }

    public void clickOnFirstAvailableAlert() {
        ((JavascriptExecutor) driver).executeScript("arguments[0].scrollIntoView(true);", firstClickAlert);
        waits.waitForElementToBeClickableAndClick(firstClickAlert);
    }

    public void selectFirstAvailableAlertWaitingForSeconds(int seconds) {
        By firstAvailableUnlockedAlert = By.xpath("(//td[contains(@class,'ALERT_IDENTIFIER')]"
                + "[not(preceding-sibling::td[contains(@class,'ROW_LOCK')]/img)]/a)[1]");
        waits.waitForProcessingToFinish(processingTable);
        waits.waitForElementToBeClickable(firstAvailableUnlockedAlert, seconds);
        waits.waitForElementToBeClickableAndClickSafely(firstAvailableUnlockedAlert);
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
        resetResultView();
        goToNextPageIfNotLockedAlertIsNotPresent();
        waits.waitForProcessingToFinish(processingTable);
        utils.scrollPageDown();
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

    public void clickOnAssignSelectedAlerts() {
        waits.waitForElementToBeClickableAndClick(assignButton);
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

    public String returnFirstAlertId() {
        waits.waitForProcessingToFinish(processingTable);
        waits.waitForElementVisibility(firstAlert);
        return firstNotLockedAlert.getText();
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
        //resetResultView();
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

    public void selectSpecificAlertIdCheckboxes(String xPath) {
        waits.waitForElementToBeClickable(By.xpath(xPath));
        WebElement alertcbx = driver.findElement(By.xpath(xPath));
        JavascriptExecutor executor = (JavascriptExecutor) driver;
        executor.executeScript("arguments[0].scrollIntoView(true);", alertcbx);
        WebElement checkboxInput = alertcbx;
        if (!"input".equalsIgnoreCase(alertcbx.getTagName())
                || !"checkbox".equalsIgnoreCase(alertcbx.getAttribute("type"))) {
            String forAttribute = alertcbx.getAttribute("for");
            if (forAttribute != null && !forAttribute.trim().isEmpty() && utils.isElementPresent(By.id(forAttribute))) {
                checkboxInput = driver.findElement(By.id(forAttribute));
            } else {
                checkboxInput = alertcbx.findElement(By.xpath(
                        "./ancestor::tr[1]//td[contains(@class,\"check\")]//input[@type='checkbox']"));
            }
        }
        if (checkboxInput.isSelected()) {
            return;
        }
        waits.waitForElementVisibility(alertcbx);
        waits.waitForElementToBeClickableAndClick(alertcbx);
    }

    public void selectSpecificAlertIdCheckboxes(List<String> alertIds) {
        if (alertIds == null || alertIds.isEmpty()) {
            return;
        }
        for (String alertId : alertIds) {
            selectSpecificAlertIdCheckboxes("//td[contains(@class,\"ALERT_IDENTIFIER\")]/a"
                    + "[normalize-space()=\"" + alertId + "\" or contains(normalize-space(),\"" + alertId + "\")]"
                    + "/ancestor::tr[1]//td[contains(@class,\"check\")]//label");
        }
    }

    private void goToFirstResultsPage() {
        By previousEnabledPage = By.xpath("//a[contains(@id,'interactiveListTable_previous') and not(contains(@class,'disabled'))]");
        By previousPage = By.xpath("//a[contains(@id,'interactiveListTable_previous')]");
        while (utils.isElementPresent(previousEnabledPage)) {
            waits.waitForElementToBeClickableAndClick(previousPage);
            waits.waitForProcessingToFinish(processingTable);
        }
    }

    private By getAlertRowByAlertId(String alertId) {
        String alertIdLiteral = xpathLiteral(alertId);
        String alertRow = "//tr[.//td[contains(concat(' ',normalize-space(@class),' '),' ALERT_IDENTIFIER ')]"
                + "[.//a[normalize-space()=" + alertIdLiteral + "]"
                + " or normalize-space()=" + alertIdLiteral + "]]";
        return By.xpath(alertRow);
    }

    public void validateSpecificAlertIdStatus(String xPath) {
        waits.waitForElementVisibility(By.xpath(xPath), 10);
        WebElement alertStatus = driver.findElement(By.xpath(xPath));
    }

    public void validateSpecificAlertIdStatus(String alertId, String status) {
        String dynamicXPath = "//td[contains(@class,'ALERT_IDENTIFIER') and ./a[contains(@title,'" + alertId + "')]]/following-sibling::td[contains(@class,'STATUS') and contains(text(),'" + status + "')]";
        try {
            waits.waitForElementVisibility(By.xpath(dynamicXPath), 10);
        } catch (Exception e) {
            throw new AssertionError("Alert '" + alertId + "' did not have expected status '" + status + "'. XPath: " + dynamicXPath, e);
        }
    }

    public void validateSpecificAlertIdFieldInTable(String xPath) {
        waits.waitForElementVisibility(By.xpath(xPath), 10);
        WebElement field = driver.findElement(By.xpath(xPath));
    }

    public void clickMenuToSelectAppropriateMassAction(String Organization, String AlertType) {
        String mAction1id = "";
        String mAction2id = "";
        switch (Organization.toUpperCase()) {
            case "B2BC":
                mAction1id = "EIM_AlertsSearchResultsVISA_WLM_B2BC_MassActionWorkflows90";
                switch (AlertType.toUpperCase()) {
                    case "FILTERING TRANSACTIONS":
                        mAction2id = "EIM_AlertsSearchResultsVISA_WLM_MassActionWorkflowRTVISA_WLM_B2BC_MassActionWorkflows10_spanicon";
                        break;
                    case "SANCTIONS AND PEP":
                        mAction2id = "EIM_AlertsSearchResultsVISA_WLM_MassActionWorkflowBatchVISA_WLM_B2BC_MassActionWorkflows20_spanicon";
                        break;
                    case "FRAUD - PAYMENT":
                        mAction2id = "EIM_AlertsSearchResultsVISA_WLM_MassActionWorkflowPFVISA_WLM_B2BC_MassActionWorkflows30_spanicon";
                        break;
                    case "B2BC TRANSACTION MONITORING":
                        mAction2id = "EIM_AlertsSearchResultsVISA_B2BC_TM_MassActionWorkflowVISA_WLM_B2BC_MassActionWorkflows40_spanicon";
                        break;
                    default:
                        logger.info("\"" + AlertType + "\"" + " - NO SUCH ALERT TYPE IMPLEMENTED");
                }
                break;
            case "VPL":
                mAction1id = "EIM_AlertsSearchResultsVISA_WLM_VPL_MassActionWorkflows100";
                switch (AlertType.toUpperCase()) {
                    case "FILTERING TRANSACTIONS":
                        mAction2id = "EIM_AlertsSearchResultsVISA_VPL_TF_WLM_MassActionWorkflowVISA_WLM_VPL_MassActionWorkflows10_spanicon";
                        break;
                    case "SANCTIONS AND PEP ON":
                        mAction2id = "EIM_AlertsSearchResultsVISA_VPL_WLM_ON_ES_MassActionWorkflowBatchVISA_WLM_VPL_MassActionWorkflows20_spanicon";
                        break;
                    case "SANCTIONS AND PEP":
                        mAction2id = "EIM_AlertsSearchResultsWLM_VPL_RT_MassActionWorkflowVISA_WLM_VPL_MassActionWorkflows30_spanicon";
                        break;
                    case "PAYMENTS":
                    case "FRAUD - PAYMENT":
                        mAction2id = "EIM_AlertsSearchResultsVISA_VPL_LM_MassActionWorkflowPFVISA_WLM_VPL_MassActionWorkflows40_spanicon";
                        break;
                    default:
                        logger.info("\"" + AlertType + "\"" + " - NO SUCH ALERT TYPE IMPLEMENTED");
                }
                break;
            default:
                logger.info("\"" + Organization + "\"" + " - NO SUCH ORGANIZATION IMPLEMENTED");
        }
        WebElement mAction = driver.findElement(By.xpath("//a[@id='" + mAction1id + "']"));
        JavascriptExecutor executor = (JavascriptExecutor) driver;
        executor.executeScript("arguments[0].scrollIntoView(true);", mAction);
        waits.waitForElementVisibility(mAction);
        waits.waitForElementToBeClickableAndClick(mAction);
        WebElement mAction2 = driver.findElement(By.xpath("//span[@id='" + mAction2id + "']"));
        executor.executeScript("arguments[0].scrollIntoView(true);", mAction2);
        waits.waitForElementVisibility(mAction2);
        waits.waitForElementToBeClickableAndClick(mAction2);
    }

    public void enterMassActionDetails(String action, String reason, String comment) {
        waits.waitForElementVisibility(popUpDialogBox);
        selectActionOnMassActionPopup(action);
        selectReasonOnMassActionPopup(reason);
        fillAndRememberCommentFieldOnMassActionPopup(comment);
        saveMassActionButton.click();
    }

    public void clickLinkAccountForSelectedAlerts() {
        waits.waitForProcessingToFinish(processingTable);
        By linkAccountAction = By.xpath("(//a[contains(@title,'Link Account') or contains(@id,'LinkAccount') "
                + "or contains(@id,'LinkAcc') or .//span[contains(normalize-space(.),'Link Account')]])[1]");
        waits.waitForElementToBeClickableAndClick(linkAccountAction);
    }

    public void linkFirstAvailableAccountToSelectedAlerts(String accountName) {
        final By accountNameInput = By.xpath("//input[contains(@id,'SearchAccountName') or contains(@name,'ACCOUNT_NAME') "
                + "or contains(@id,'AccountName')]");
        final By searchAction = By.xpath("//span[contains(@id,'Search') and contains(normalize-space(.),'Search')]");
        final By firstAccount = By.xpath("(//td[contains(@class,'ACCOUNT_SOURCE_REF_ID')]/a)[1]");
        final By saveAction = By.xpath("(//span[contains(@id,'Save') or normalize-space(.)='Save'])[1]");

        waits.waitForElementVisibility(accountNameInput);
        WebElement accountInput = driver.findElement(accountNameInput);
        accountInput.clear();
        accountInput.sendKeys(accountName);
        waits.waitForElementToBeClickableAndClick(searchAction);
        waits.waitForProcessingToFinish(processingTable);
        waits.waitForElementToBeClickable(firstAccount);
        String selectedAccount = driver.findElement(firstAccount).getText().replaceFirst("^Account:\\s*", "").trim();
        scenarioDataContainer.putValue("accountNumber", selectedAccount);
        waits.waitForElementToBeClickableAndClick(firstAccount);
        waits.waitForElementToBeClickableAndClick(saveAction);
        waits.waitForProcessingToFinish(processingTable);
    }

    public void clickLinkTransactionForSelectedAlerts() {
        waits.waitForProcessingToFinish(processingTable);
        By linkTransactionAction = By.xpath("(//a[contains(@title,'Link Transaction') or contains(@id,'LinkTransaction') "
                + "or contains(@id,'LinkTxn') or .//span[contains(normalize-space(.),'Link Transaction')]])[1]");
        waits.waitForElementToBeClickableAndClick(linkTransactionAction);
    }

    public void linkFirstAvailableTransactionToSelectedAlerts(String transactionSearchValue) {
        final By transactionSearchInput = By.xpath("(//input[contains(@id,'TransactionsSearch') "
                + "or contains(@id,'Transaction') or contains(@id,'Txn') or contains(@name,'SOURCE_TXN_NUM') "
                + "or contains(@name,'TRANSACTION') or contains(@name,'TXN')])[1]");
        final By searchOrSubmitAction = By.xpath("(//span[(contains(@id,'Search') or contains(@id,'Submit')) "
                + "and (contains(normalize-space(.),'Search') or contains(normalize-space(.),'Submit'))])[1]");
        final By firstTransaction = By.xpath("(//td[contains(@class,'SOURCE_TXN_NUM')]/a)[1]");
        final By firstTransactionCheckbox = By.xpath("(//td[contains(@class,'check')]/label[contains(@class,'checkbox')])[1]");
        final By saveAction = By.xpath("(//span[contains(@id,'Save') or normalize-space(.)='Save'])[1]");

        waits.waitForElementVisibility(transactionSearchInput);
        WebElement transactionInput = driver.findElement(transactionSearchInput);
        transactionInput.clear();
        transactionInput.sendKeys(transactionSearchValue);
        waits.waitForElementToBeClickableAndClick(searchOrSubmitAction);
        waits.waitForProcessingToFinish(processingTable);
        waits.waitForElementToBeClickable(firstTransaction);
        scenarioDataContainer.putValue("transactionId", driver.findElement(firstTransaction).getText().trim());
        waits.waitForElementToBeClickableAndClick(firstTransactionCheckbox);
        waits.waitForElementToBeClickableAndClick(saveAction);
        waits.waitForProcessingToFinish(processingTable);
    }

    public void clickLinkCustomerForSelectedAlerts() {
        waits.waitForProcessingToFinish(processingTable);
        By linkCustomerAction = By.xpath("(//a[contains(@title,'Link Customer') or contains(@id,'LinkCustomer') "
                + "or contains(@id,'LinkCust') or .//span[contains(normalize-space(.),'Link Customer')]])[1]");
        waits.waitForElementToBeClickableAndClick(linkCustomerAction);
    }

    public void linkFirstAvailableCustomerToSelectedAlerts(String customerSearchValue) {
        final By customerSearchInput = By.xpath("(//input[contains(@id,'CustomerSourceRefID') "
                + "or contains(@id,'Customer') or contains(@id,'Cust') or contains(@name,'CUSTOMER') "
                + "or contains(@name,'SUBJECT_SRC_REF_ID')])[1]");
        final By searchAction = By.xpath("(//span[contains(@id,'Search') "
                + "and contains(normalize-space(.),'Search')])[1]");
        final By firstCustomerName = By.xpath("(//td[contains(@class,'CUSTOMER_NAME')]/a)[1]");
        final By firstCustomerSelector = By.xpath("(//td[contains(@class,'SELECT_CUSTOMER')]/a "
                + "| //td[contains(@class,'check')]/label[contains(@class,'checkbox')])[1]");
        final By saveAction = By.xpath("(//span[contains(@id,'Save') or normalize-space(.)='Save'])[1]");

        waits.waitForElementVisibility(customerSearchInput);
        WebElement customerInput = driver.findElement(customerSearchInput);
        customerInput.clear();
        customerInput.sendKeys(customerSearchValue);
        waits.waitForElementToBeClickableAndClick(searchAction);
        waits.waitForProcessingToFinish(processingTable);
        waits.waitForElementToBeClickable(firstCustomerName);
        scenarioDataContainer.putValue("customerName", driver.findElement(firstCustomerName).getText().trim());
        waits.waitForElementToBeClickableAndClick(firstCustomerSelector);
        waits.waitForElementToBeClickableAndClick(saveAction);
        waits.waitForProcessingToFinish(processingTable);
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

    public void assignSelectedAlertsToFirstMatchingUserUsingMassActionAssign(String userNameWildcard) {
        waits.waitForElementToBeClickableAndClick(massAssignButton);
        searchEimUsername.clear();
        searchEimUsername.sendKeys("%" + userNameWildcard + "%");
        waits.waitForElementToBeClickableAndClick(searchButton);
        waits.waitForElementVisibility(firstUserFromList);
        scenarioDataContainer.putValue("assignedUser", firstUserFromList.getText().trim());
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

    public void clickSortAlertIdentifierColumn() {
        resetResultView();
        waits.waitForSeconds(30);
        JavascriptExecutor executor = (JavascriptExecutor) driver;
        executor.executeScript("arguments[0].scrollIntoView(true);", alertIdentifierSearchResultSortButton);
        waits.waitForElementToBeClickableAndClick(alertIdentifierSearchResultSortButton);
        waits.waitForProcessingToFinish(processingTable);
    }

    public void sendNotification() {
        waits.waitForElementToBeClickableAndClick(alertSendNotification);
    }

    public void clickAddNoteButton() {
        waits.waitForElementToBeClickableAndClick(addNotePopup1Button);
    }

    public void fillRequiredToAddNoteFields() {
        String uniqueText = utils.getTextWithUniqueTimestamp("Test Test");
        commentNoteField.sendKeys(uniqueText);
        scenarioDataContainer.putValue("sampleText", uniqueText);
    }

    public void clickSaveNote() {
        waits.waitForElementToBeClickableAndClick(saveNoteButton);
    }

    public void enterNotificationText(String text) {
        waits.waitForElementToBeClickableAndClick(newNotificationText);
        newNotificationText.sendKeys(text);
    }

    public void clickOnSendButton() {
        waits.waitForElementToBeClickableAndClick(notificationSendButton);
    }

    public void saveTask() {
        waits.waitForElementToBeClickableAndClick(saveTaskButton);
    }

    public void taskDescField() {
        String uniqueText = utils.getTextWithUniqueTimestamp("Test Test");
        taskDescriptionField.sendKeys(uniqueText);
        scenarioDataContainer.putValue("sampleText", uniqueText);
    }

    public void createNewTask() {
        waits.waitForElementToBeClickableAndClick(createNewTaskButton);
    }

    public void taskDueDateField() {
        dueDateInput.sendKeys(DateUtil.getTomorrowDateTimeString());
    }

    public void selectReminder(String reminder) {
        utils.chooseValueFromSelectDropdown(reminderInput, reminder);
    }

    public void selectPriority(String priority) {
        utils.chooseValueFromSelectDropdown(priorityInput, priority);
    }

    public void selectDatePickerDoneButton() {
        waits.waitForElementToBeClickableAndClick(datePickerDoneButton);
    }

    public String getTextFromWarningForNotes() {
        return warningMessage.getText();
    }

    public String getTextFromWarningForNotification() {
        return warningMessageNotification.getText();
    }

    public String getTextFromWarningForTask() {
        return warningForEmptyTask.getText();
    }

    public void verifyAvailableDomain(String type) {
        waits.waitForElementVisibility(By.xpath("//table[@id='EIM_AlertsSearchResults_interactiveListTable']//td[contains(@class,'DOMAIN_CODE')]"));
        List<WebElement> domainCells = driver.findElements(
                By.xpath("//table[@id='EIM_AlertsSearchResults_interactiveListTable']//td[contains(@class,'DOMAIN_CODE')]")
        );
        for (WebElement cell : domainCells) {
            String value = cell.getText().trim();
            switch (type) {
                case "AML":
                    if (!(value.equals("AML") || value.equals("AML - Suspicious Activity") || value.equals("AML - Suspicious Activity B2BC")
                            || value.equals("AML - Suspicious Activity VPL") || value.equals("AML - Suspicious Activity CC"))) {
                        throw new AssertionError("Unexpected DOMAIN_CODE: " + value);
                    }
                    break;
                case "CDD":
                    if (!(value.startsWith("CDD") || value.startsWith("CDD - Customer Acceptance")
                            || value.startsWith("CDD - ODD") || value.startsWith("CDD - Customer Acceptance B2BC") || value.startsWith("CDD - Customer Acceptance VPL")
                            || value.startsWith("CDD - Customer Acceptance CC"))) {
                        throw new AssertionError("Unexpected DOMAIN_CODE: " + value);
                    }
                    break;
                case "WLM":
                    if (!(value.startsWith("WLM") || value.startsWith("Sanctions & PEP") || value.startsWith("WLM - Sanctions)) & PEP B2BC")
                            || value.startsWith("Transaction Filterin"))) {
                        throw new AssertionError("Unexpected DOMAIN_CODE: " + value);
                    }
                    break;
                case "Fraud":
                    if (!(value.startsWith("Fraud") || value.startsWith("Fraud - Payment") || value.startsWith("Fraud - Payment B2BC")
                            || value.startsWith("Fraud - Payment VPL") || value.startsWith("Fraud - Payment CC"))) {
                        throw new AssertionError("Unexpected DOMAIN_CODE: " + value);
                    }
                    break;
                default:
                    if (!value.equals(type)) {
                        throw new AssertionError("Unexpected DOMAIN_CODE: " + value);
                    }
            }
        }
    }

    public void verifyAvailableOrgUnit(String type) {
        waits.waitForElementVisibility(By.xpath("//table[@id='EIM_AlertsSearchResults_interactiveListTable']//td[contains(@class,' ORGUNIT')]"));
        List<WebElement> orgUnitCells = driver.findElements(
                By.xpath("//table[@id='EIM_AlertsSearchResults_interactiveListTable']//td[contains(@class,' ORGUNIT')]")
        );
        for (WebElement cell : orgUnitCells) {
            String value = cell.getText().trim();
            switch (type) {
                case "B2BC":
                    if (!(value.equals("B2BC"))) {
                        throw new AssertionError("Unexpected OrgUnit: " + value);
                    }
                    break;
                case "CC":
                    if (!(value.startsWith("CC"))) {
                        throw new AssertionError("Unexpected OrgUnit: " + value);
                    }
                    break;
                case "Group":
                    if (!(value.startsWith("CC"))) {
                        throw new AssertionError("Unexpected OrgUnit: " + value);
                    }
                    break;
                case "Shared":
                    if (!(value.startsWith("Shared"))) {
                        throw new AssertionError("Unexpected OrgUnit: " + value);
                    }
                    break;
                case "VPL":
                    if (!(value.startsWith("VPL"))) {
                        throw new AssertionError("Unexpected OrgUnit: " + value);
                    }
                    break;
                default:
                    if (!value.equals(type)) {
                        throw new AssertionError("Unexpected OrgUnit: " + value);
                    }
            }
        }
    }

    public String getAlertDescriptionPopUpMessage() {
        waits.waitForElementVisibility(alertDescriptionPopUpMessageButton);
        utils.hoverActionForElement(alertDescriptionPopUpMessageButton);
        return alertDescriptionPopUpMessage.getText();
    }

    public void sortAlertIdentifierColumnDescending() {
        String ariaSort = alertIdentifierSearchResultSortButton.getAttribute("aria-sort");
        if ("ascending".equalsIgnoreCase(ariaSort)) {
            resetResultView();
            waits.waitForSeconds(5);
            JavascriptExecutor executor = (JavascriptExecutor) driver;
            executor.executeScript("arguments[0].scrollIntoView(true);", alertIdentifierSearchResultSortButton);
            waits.waitForElementToBeClickableAndClick(alertIdentifierSearchResultSortButton);
            waits.waitForProcessingToFinish(processingTable);
        }
    }

    public void clearFiltersFromMatchingAlertsTable() {
        waits.waitForProcessingToFinish(processingTable);
        waits.waitForElementToBeClickableAndClick(clearOrHideShowFiltersButton);
        waits.waitForElementToBeClickableAndClick(clearFiltersButton);
        waits.waitForProcessingToFinish(processingTable);
    }

    public void selectCreatedBetweenFromToday() {
        waits.waitForElementToBeClickableAndClick(createdBetweenFromInput);
        waits.waitForElementToBeClickableAndClick(todayButton);
    }

    public void collapseSupplementaryAttributesLabel() {
        if (activeFlag.isDisplayed()) {
            waits.waitForElementToBeClickableAndClick(supplementaryAttributesLabel);
            waits.waitForElementInvisibility(activeFlag);
        }
    }

    public String getAlertDescriptionPopUp() {
        waits.waitForElementVisibility(alertDescriptionPopUpMessageButton);
        utils.hoverActionForElement(alertDescriptionPopUpMessageButton);
        waits.waitForElementToBeClickableAndClick(alertDescriptionPopUpMessage);
        return alertDescriptionPopUpMessage.getText().split("-")[0].trim();
    }

    public String getTextFromWarningForAlerts() {
        return warningMessage.getText();
    }

    public void openFirstNotLockedAlertId(String status) {
        String statusText = status;
        if (status.equals("Activity Appears to be NOT Unusual")) {
            try {
                String path = "(//tr[.//td[contains(@class,'STATUS') and normalize-space(.)='" + statusText + "'] and .//td[contains(@class,'ROW_LOCK') and not(img)]]/td[contains(@class,'ALERT_ID')]/a)[1]";
                waits.waitForElementToBeClickableAndClick(By.xpath(path));
                return;
            } catch (Exception e) {
                statusText = "Activity Appears to be Not Unusual";
            }
        }
        if (status.equals("Activity Appears to be Unusual")) {
            try {
                String path = "(//tr[.//td[contains(@class,'STATUS') and normalize-space(.)='" + statusText + "'] and .//td[contains(@class,'ROW_LOCK') and not(img)]]/td[contains(@class,'ALERT_ID')]/a)[1]";
                waits.waitForElementToBeClickableAndClick(By.xpath(path));
                return;
            } catch (Exception e) {
                statusText = "Activity appears to be Unusual";
            }
        }
        String path = "(//tr[.//td[contains(@class,'STATUS') and normalize-space(.)='" + statusText + "'] and .//td[contains(@class,'ROW_LOCK') and not(img)]]/td[contains(@class,'ALERT_ID')]/a)[1]";
        waits.waitForElementToBeClickableAndClick(By.xpath(path));
    }

    public String getAlertStatusFromSearchResult() {
        waits.waitForProcessingToFinish(processingTable);
        return status.getText();
    }

    public void waitUntilAlertStatusBecome(String expectedStatus) {
        final long timeoutMs = 30 * 60 * 1000L;
        final long pollIntervalMs = 10 * 1000L;
        final long endTime = System.currentTimeMillis() + timeoutMs;

        String alertId = driver.findElement(
                By.xpath("//td[contains(@class,'ALERT_IDENTIFIER')]//a")
        ).getText();
        logger.info("Waiting for alert " + alertId + " to reach status: " + expectedStatus);
        String lastStatus = "";
        while (System.currentTimeMillis() < endTime) {
            String currentStatus = getAlertStatusFromSearchResult();
            String normalized = currentStatus == null ? "" : currentStatus.trim();
            lastStatus = normalized;

            if (expectedStatus.equalsIgnoreCase(normalized)) {
                logger.info("alert reached to status" + expectedStatus);
                return;
            }

            if ("AMLQ Upload Failed".equalsIgnoreCase(normalized)) {
                throw new IllegalStateException(
                        "Alert " + alertId + " status is AMLQ Upload Failed, expected " + expectedStatus
                );
            }

            driver.navigate().refresh();
            waits.waitForProcessingToFinish(processingTable);
            waits.waitForSeconds((int) (pollIntervalMs / 1000));
        }

        throw new AssertionError(
                "Timeout waiting for alert " + alertId + " to reach status " + expectedStatus
                        + ". Last observed status: " + lastStatus
        );
    }

    public void selectMultipleNonLockedCheckboxes(String noOfAlerts, String Status) {
        scenarioDataContainer = ScenarioDataContainer.getInstance();
        List<String> alertIds = new ArrayList<>();
        scenarioDataContainer.putList("rtmAlertIds", alertIds);
        int numberOfAlerts = Integer.parseInt(noOfAlerts);
        int selectedAlerts = 0;
        int rowIndex = 1;
        utils.waitForTableProcessingToFinish();
        List<WebElement> allCheckboxes = driver.findElements(By.xpath("//tr[.//td[contains(@class,'STATUS') and normalize-space(.)='" + Status + "'] and .//td[contains(@class,'ROW_LOCK') and not(img)]]/td[contains(@class,'ALERT_ID')]/preceding-sibling::td[input[@type='checkbox']]"));
        if (allCheckboxes.size() < numberOfAlerts) {
            throw new AssertionError("Not enough alerts available in status '" + status + "'. Required: " + numberOfAlerts + ", but found: " + allCheckboxes.size());
        }
        while (selectedAlerts < numberOfAlerts) {
            String checkboxXpath = "(//tr[.//td[contains(@class,'STATUS') and normalize-space(.)='" + Status + "'] and .//td[contains(@class,'ROW_LOCK') and not(img)]]/td[contains(@class,'ALERT_ID')]/preceding-sibling::td[input[@type='checkbox']])[" + rowIndex + "]";
            String alertIdXpath = "(//tr[.//td[contains(@class,'STATUS') and normalize-space(.)='" + Status + "'] and .//td[contains(@class,'ROW_LOCK') and not(img)]]/td[contains(@class,'ALERT_ID')])[" + rowIndex + "]";
            if (utils.isElementPresent(By.xpath(checkboxXpath))) {
                waits.waitForElementToBeClickableAndClick(By.xpath(checkboxXpath));
                String alertId = driver.findElement(By.xpath(alertIdXpath)).getText();
                alertIds.add(alertId);
                selectedAlerts++;
            }
            rowIndex++;
        }
        System.out.println("rtmAlertIds content: " + scenarioDataContainer.getList("rtmAlertIds"));
    }

    public void iValidateClosedOnTimestampInGMTOnAllAlerts() {
        String actualClosedOn = closedOnTableColumn.getText().trim();
        String timestamp = actualClosedOn.replace(" GMT+0000", "");
        DateTimeFormatter formatter = DateTimeFormatter.ofPattern("dd/MM/yyyy, HH:mm:ss");
        ZoneId gmtZone = ZoneId.of("GMT");
        LocalDateTime actualLocalTime = LocalDateTime.parse(timestamp, formatter);
        ZonedDateTime actualTimeGMT = actualLocalTime.atZone(gmtZone);
        ZonedDateTime nowGMT = ZonedDateTime.now(gmtZone);
        long diffInMinutes = Math.abs(Duration.between(actualTimeGMT, nowGMT).toMinutes());
        SoftAssert softAssert = new SoftAssert();
        softAssert.assertTrue(
                diffInMinutes <= 2,
                "Closed On time mismatch. Expected GMT now ±2 min, but was: " + timestamp
        );
        softAssert.assertAll();
    }

    public void iValidateAssignedToIsEmpty() {
        String assignedTo = assignedToTableColumn.getText().trim();
        if (!assignedTo.isEmpty() && !"Assign to me".equals(assignedTo)) {
            throw new AssertionError("Expected Assigned To to be empty or 'Assign to me', but was: " + assignedTo);
        }
    }

    public void iValidateMatchingAlertsFieldIsEmptyForAlert(String alertId, String fieldClass) {
        String xPath = "//td[contains(@class,'ALERT_IDENTIFIER') and ./a[contains(@title,'" + alertId + "')]]/following-sibling::td[contains(@class,'" + fieldClass + "')]";
        WebElement spanElement = driver.findElement(By.xpath(xPath));
        String value = spanElement.getText().trim();
        if (!value.isEmpty()) {
            throw new AssertionError("Expected field to be empty, but was: " + value);
        }
    }

    public void verifyAlertsAssignedToUser(String user) {
        List<String> alertIds = scenarioDataContainer.getList("rtmAlertIds");
        for (String alertId : alertIds) {
            clickClearButtonToClearSearchCriteria();
            waits.waitForElementVisibility(searchAlertId);
            searchAlertId.sendKeys(alertId);
            searchButton.click();
            String assignedToXpath = "//tr[.//td[contains(@class,'ALERT_IDENTIFIER') and normalize-space(.)='" + alertId + "']]/td[contains(@class,'ALERT_ID')]/following-sibling::td[contains(@class, 'ASSIGNED_TO')]";
            waits.waitForElementVisibility(By.xpath(assignedToXpath));
            String assignedTo = driver.findElement(By.xpath(assignedToXpath)).getText();
            Assert.assertEquals(assignedTo, user);
        }
    }

    public void filterAlertsByType(String alertType) {
        waits.waitForElementVisibility(alertTypeFilter);
        alertTypeFilter.sendKeys(alertType);
        alertTypeFilter.sendKeys(Keys.ENTER);
    }

    public void searchAlertById(String alertId) {
        waits.waitForElementVisibility(searchAlertId);
        searchAlertId.clear();
        searchAlertId.sendKeys(alertId);
        clickSearch();
    }

    public Map<String, String> getAlertRowDetails(String alertId) {
        WebElement row = driver.findElement(By.xpath("//tr[.//td[contains(@class,'ALERT_IDENTIFIER')]//a[contains(text(), '" + alertId + "')]]"));
        Map<String, String> rowData = new HashMap<>();
        rowData.put("domain", row.findElement(By.xpath(".//td[contains(@class, 'DOMAIN_CODE')]")).getText());
        rowData.put("organizationUnit",  row.findElement(By.xpath(".//td[contains(@class, 'ORGUNIT')]")).getText());
        rowData.put("status",  row.findElement(By.xpath(".//td[contains(@class, ' STATUS')]")).getText());
        return rowData;
    }

    public String getLatestUploadFailureReason() {
        waits.waitForProcessingToFinish(processingTable);
        waits.waitForElementVisibility(latestUploadFailureReason);
        return latestUploadFailureReason.getText();
    }

    public void validateClosingComment(String closingComment) {
        String closingCommentUpdated = "All detections linked to the alert have been marked with outcome 'Not Suspicious'. User comment: " + closingComment;
        if (closingCommentPopupButton.isDisplayed()) {
            waits.waitForElementToBeClickableAndClick(closingCommentPopupButton);
            waits.waitForElementVisibility(fullClosingCommentFromPopup);
            String actualClosingComment = fullClosingCommentFromPopup.getText().trim();
            if (!actualClosingComment.equalsIgnoreCase(closingCommentUpdated)) {
                throw new AssertionError("Expected closing comment: " + closingCommentUpdated + ", but was: " + actualClosingComment);
            }
            waits.waitForElementToBeClickableAndClick(popupCloseButton);
        } else {
            String actualClosingComment = closingCommentColumnFromTable.getText().trim();
            if (!actualClosingComment.equalsIgnoreCase(closingCommentUpdated)) {
                throw new AssertionError("Expected closing comment: " + closingCommentUpdated + ", but was: " + actualClosingComment);
            }
        }
    }

    public void validateAssignedTo(String assignedTo) {
        String actualAssignedTo = assignedToTableColumn.getText().trim();
        if (!actualAssignedTo.equalsIgnoreCase(assignedTo)) {
            throw new AssertionError("Expected assigned to: " + assignedTo + ", but was: " + actualAssignedTo);
        }
    }

    public void validateClosedBy(String closedBy) {
        String actualClosedBy = closedByTableColumn.getText().trim();
        if (!actualClosedBy.equalsIgnoreCase(closedBy)) {
            throw new AssertionError("Expected closed by: " + closedBy + ", but was: " + actualClosedBy);
        }
    }
}