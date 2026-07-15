package com.netreveal.pages.menuItems.groupWork;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.SimpleSupport;
import com.netreveal.support.pages.AllAlerts;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.openqa.selenium.By;
import org.openqa.selenium.JavascriptExecutor;
import org.openqa.selenium.Keys;
import org.openqa.selenium.TimeoutException;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.interactions.Actions;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.ExpectedConditions;
import org.openqa.selenium.support.ui.Select;
import org.openqa.selenium.support.ui.WebDriverWait;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.concurrent.TimeUnit;
import java.util.stream.Collectors;
//import java.util.Map;
import java.util.HashMap;
import java.util.function.Consumer;

public class AllAlertsPage extends CommonNetRevealPage<AllAlertsPage> {

    private static final Logger log = LogManager.getLogger(AllAlertsPage.class);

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

    @FindBy(xpath = "//select[contains(@id,'SNB_WLM_AlertsSearch__AT_DATASOURCE_ID')]")
    private WebElement dataSourceDropDown;

    @FindBy(xpath = "//select[contains(@id,'SNB_WLM_AlertsSearch__AT_TXN_DIRECTION')]")
    private WebElement txnDirectionDropDown;

    @FindBy(xpath = "//select[contains(@id,'SNB_WLM_AlertsSearch__REASON_GROUP_DEF_ID')]")
    private WebElement detectionCheckDropDown;

    @FindBy(xpath = "//input[contains(@id,'SNB_WLM_AlertsSearch__SNB_WLM_Transaction_Reference_20')]")
    private WebElement transactionReference20;

    @FindBy(xpath = "//input[contains(@id,'SNB_WLM_AlertsSearch__SNB_WLM_Transaction_Reference_21')]")
    private WebElement transactionReference21;

    @FindBy(xpath = "//input[contains(@title,'Type/Sub')]")
    private WebElement typeSubTypeFilterInput;

    @FindBy(xpath = "//input[contains(@title,'Status')]")
    private WebElement statusFilterInput;

    @FindBy(xpath = "//input[contains(@title,'Number') and contains(@title,'From')]")
    private WebElement numberOfMatchesFromFilter;

    @FindBy(xpath = "//input[contains(@title,'Transaction Status')]")
    private WebElement transactionStatusFilter;

    @FindBy(xpath = "//input[contains(@title,'Message ID')]")
    private WebElement messageIdFiltering;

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

    @FindBy(id = "SNB_WLM_AlertsSearch__WLM_AlertsSearch_CreatedBetween__FROM")
    private WebElement dateFrom;

    @FindBy(id = "SNB_WLM_AlertsSearch__WLM_AlertsSearch_CreatedBetween__TO")
    private WebElement dateTo;

    @FindBy(xpath = "//input[contains(@id,'SNB_WLM_AlertsSearch__WLM_AlertsSearch_AssignedTo')]")
    private WebElement assignedToField;

    @FindBy(xpath = "//input[contains(@id,'SNB_WLM_AlertsSearch__WLM_AlertsSearch_AssignedBy')]")
    private WebElement assignedByField;

    @FindBy(xpath = "//input[contains(@id,'Search_AlertID') or contains(@id, 'SearchAlertId')]")
    private WebElement searchAlertId;

    @FindBy(xpath = "//input[@id='SNB_WLM_AlertsSearch__WLM_AlertsSearch_MessageID']")
    private WebElement messageId;

    @FindBy(xpath = "//input[contains(@id,'SNB_WLM_AlertsSearch__WLM_AlertsSearch_MessageID') or contains(@id, 'SNB_WLM_AlertsSearch__WLM_AlertsSearch_MessageID')]")
    private WebElement searchAlerbyMessageId;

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

    @FindBy(xpath = "//textarea[contains(@id,'ReasonAndComment')]")
    private WebElement commentField;

    @FindBy(xpath = "//span[contains(@id,'Save')]")
    private WebElement saveButton;

    @FindBy(xpath = "//span[contains(@id,'SaveMass')]")
    private WebElement saveMassActionButton;

    @FindBy(xpath = "(//td[contains(concat('',normalize-space(@class),' '),'ALERT_IDENTIFIER')]/a)[1]")
    private WebElement firstAvailableAlert;

    @FindBy(xpath = "(//td[contains(concat('',normalize-space(@class),' '),'ALERT_IDENTIFIER')]/a)[2]")
    private WebElement secondAvailableAlert;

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

    @FindBy(xpath = "//a[@id='clear' and @type='button' and .//span[text()='Clear']]")
    private WebElement clearButton;

    @FindBy(xpath = "//span[contains(@id,'AssignAlert')]")
    private WebElement assignIcon;

    @FindBy(xpath = "//img[contains(@alt, 'Go back to Alert')]")
    private WebElement goBackToAlertLink;

    @FindBy(xpath = "(//td[contains(@class,'ALERT_IDENTIFIER')]"
            + "[not(preceding-sibling::td[@class=' ROW_LOCK']/img)]//a)[1]")
    private WebElement firstNotLockedAlert;

    @FindBy(xpath = "//a[@data-cspid='refresh_link']")
    private WebElement refreshButton;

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

    @FindBy(xpath = "//input[contains(@id, 'SNB_WLM_AlertsSearch__SNB_WLM_Txn_Amount__FROM')]")
    private WebElement amountBetween;

    @FindBy(xpath = "//input[contains(@id, 'SNB_WLM_AlertsSearch__SNB_WLM_Requester_Account')]")
    private WebElement requesterAccountNumberIban;

    @FindBy(xpath = "//input[contains(@id, 'SNB_WLM_AlertsSearch__SNB_WLM_Requester_Name')]")
    private WebElement requesterName;

    @FindBy(xpath = "//input[contains(@id, 'SNB_WLM_AlertsSearch__SNB_WLM_Sender_BIC')]")
    private WebElement senderBic;

    @FindBy(xpath = "//input[contains(@id, 'SNB_WLM_AlertsSearch__SNB_WLM_Third_Party_BIC')]")
    private WebElement thirdpartyBic;

    @FindBy(xpath = "//select[contains(@id, 'SNB_WLM_AlertsSearch__SNB_INFORMATION_REQUESTED_FLAG')]")
    private WebElement informationRequested;

    @FindBy(xpath = "//select[contains(@id, 'SNB_WLM_AlertsSearch__SNB_FOLLOW_UP_FLAG')]")
    private WebElement followUp;

    @FindBy(xpath = "//input[contains(@id, 'SNB_WLM_AlertsSearch__SNB_WLM_Txn_Value_Date__FROM')]")
    private WebElement valueDate;

    @FindBy(xpath = "//select[contains(@id, 'SNB_WLM_AlertsSearch__AT_TXN_CURRENCY')]")
    private WebElement currencyValue;

    @FindBy(xpath = "//input[@id='SNB_WLM_AlertsSearch__SNB_WLM_Unique_Message_Reference']")
    private WebElement uniqueMessageReferenceInput;

    @FindBy(xpath = "//input[contains(@id, 'SNB_WLM_AlertsSearch__WLM_AlertsSearch_SubjectID')]")
    private WebElement mainCustomerIdInput;

    @FindBy(xpath = "//input[contains(@id, 'SNB_WLM_AlertsSearch__SNB_WLM_CustomerIdSearch')]")
    private WebElement customerIdInput;

    @FindBy(xpath = "//input[contains(@id, 'SNB_WLM_AlertsSearch__SNB_WLM_ReceiverID')]")
    private WebElement receiverIdInput;

    @FindBy(xpath = "//input[contains(@id, 'SNB_WLM_AlertsSearch__SNB_WLM_TransactionCode')]")
    private WebElement transactionCodeInput;

    @FindBy(xpath = "//input[contains(@id, 'SNB_WLM_AlertsSearch__SNB_WLM_TransactionType')]")
    private WebElement transactionTypeInput;

    @FindBy(xpath = "//input[contains(@id, 'SNB_WLM_AlertsSearch__SNB_WLM_Receiver_Account')]")
    private WebElement receiverAccountNumberIban;

    @FindBy(xpath = "//input[contains(@id, 'SNB_WLM_AlertsSearch__SNB_WLM_Receiver_Name')]")
    private WebElement receiverName;

    @FindBy(xpath = "//input[contains(@id, 'SNB_WLM_AlertsSearch__SNB_WLM_Receiver_BIC')]")
    private WebElement receiverBic;

    @FindBy(xpath = "//select[contains(@id, 'SNB_WLM_AlertsSearch__SNB_PRIORITY_FLAG')]")
    private WebElement priorityField;

    @FindBy(xpath = "//select[@name='SNB_BPS_FLAG' or contains(@id, 'SNB_BPS_FLAG')]")
    private WebElement bpsFlag;

    @FindBy(xpath = "//a[contains(text(), 'Assign to me')][1]")
    private WebElement assignToMeLink;

    @FindBy(xpath = "//input[contains(@id,'EIM_searchEIMUser')]")
    private WebElement searchEimUserInput;

    @FindBy(id = "WLM_AlertsSearch_LinkedTo_Static")
    private WebElement linkedToSection;

    @FindBy(xpath = "(//td[contains(concat('',normalize-space(@class),' '),'ALERT_IDENTIFIER')]/a)[1]")
    private WebElement firstAlert;

    @FindBy(xpath = "//input[@id='SNB_WLM_AlertsSearch__SNB_WLM_TransactionMessageID_Edit']")
    private WebElement transactionMessageIdInput;

    @FindBy(xpath = "//input[@id='SNB_WLM_AlertsSearch__SNB_WLM_TransactionEndtoEndID_Edit']")
    private WebElement transactionEndToEndIdInput;

    @FindBy(xpath = "//input[@id='SNB_WLM_AlertsSearch__SNB_WLM_TransactionInstructionID_Edit']")
    private WebElement transactionInstructionIdInput;

    public void clickSearch() {
        if (!utils.isElementPresent(searchButton)) {
            return;
        }
        final int maxSearchAttempts = 5;
        final long settleMillis = 800L;

        searchButton.click();
        waitForSearchResultsToLoad();

        for (int attempt = 1; attempt < maxSearchAttempts && isResultsTableEmpty(); attempt++) {
            log.info("[clickSearch] 'No records found' / empty result set - re-submitting search "
                    + "(attempt {}/{})", attempt + 1, maxSearchAttempts);
            try {
                Thread.sleep(settleMillis);
            } catch (InterruptedException e) {
                Thread.currentThread().interrupt();
            }
            searchButton.click();
            waitForSearchResultsToLoad();
        }

        if (isResultsTableEmpty()) {
            log.warn("[clickSearch] Result set is still empty after {} search attempts.", maxSearchAttempts);
        }
    }

    private void waitForSearchResultsToLoad() {
        waits.waitForProcessingToFinish(processingTable);
        // Double-check the "Processing" indicator has truly disappeared.
        try {
            waits.waitForElementInvisibility(processingTable, 30);
        } catch (Exception ignored) {
            // If it never appeared or is already gone, that is fine.
        }
    }

    private boolean isResultsTableEmpty() {
        driver.manage().timeouts().implicitlyWait(0, TimeUnit.SECONDS);
        try {
            boolean noRecordsFoundVisible = !driver.findElements(By.xpath(
                    "//td[contains(text(),'No records found')]")).isEmpty();
            if (noRecordsFoundVisible) {
                return true;
            }
            boolean hasAlertRow = !driver.findElements(By.xpath(
                    "//table[contains(@id,'AlertsSearchResults')]//td[contains(@class,'ALERT_IDENTIFIER')]//a"))
                    .isEmpty();
            return !hasAlertRow;
        } finally {
            driver.manage().timeouts().implicitlyWait(5, TimeUnit.SECONDS);
        }
    }

    private String firstTransactionId() {
        String idsRaw = scenarioDataContainer.getValue("transactionIds");
        if (idsRaw == null || idsRaw.isBlank()) {
            return null;
        }
        if (idsRaw.startsWith("[") && idsRaw.endsWith("]")) {
            idsRaw = idsRaw.substring(1, idsRaw.length() - 1).trim();
        }
        for (String part : idsRaw.split("[,;\\s]+")) {
            if (!part.isBlank()) {
                return part;
            }
        }
        return null;
    }

    private String resolveRememberedValue(String field) {
        if (field == null) {
            return null;
        }

        switch (field) {
            case "Alert ID":
                return scenarioDataContainer.getValue("alertId");

            case "Message ID": {
                String currentTxnId = scenarioDataContainer.getValue("currentTransactionId");
                if (currentTxnId != null && !currentTxnId.isEmpty()) {
                    System.out.println("DEBUG: Using current transaction ID: " + currentTxnId);
                    return currentTxnId;
                }

                String txnIds = scenarioDataContainer.getValue("transactionIds");
                if (txnIds != null && !txnIds.isEmpty()) {
                    String[] ids = txnIds.replaceAll("[\\[\\]]", "").split(",");
                    if (ids.length > 0) {
                        String latestTxnId = ids[ids.length - 1].trim();
                        System.out.println("DEBUG: Using latest transaction ID from list: " + latestTxnId);
                        return latestTxnId;
                    }
                }

                System.out.println("DEBUG: No transaction ID found");
                return null;
            }

            default: {
                String direct = scenarioDataContainer.getValue(field);
                System.out.println("DEBUG: Direct field lookup for " + field + ": " + direct);
                return (direct != null && !direct.isEmpty()) ? direct : null;
            }
        }
    }

    public List<WebElement> getListOfAlertsSearchResults() {
        String listXpath = SimpleSupport
                .getXpathForListOfElementInElement(alertsSearchResultsTable.getAttribute("id"));
        waits.waitForElementInvisibility(processingField);
        waits.waitForElementVisibility(By.xpath(listXpath));
        return driver.findElements(By.xpath(listXpath));
    }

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
                    case "Assigned to":
                        waits.waitForElementVisibility(assignedToField);
                        assignedToField.clear();
                        assignedToField.sendKeys(value);
                        break;
                    case "Assigned by":
                        waits.waitForElementVisibility(assignedByField);
                        assignedByField.clear();
                        assignedByField.sendKeys(value);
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

    private void expandPanelsUsingHelper() {
        AllAlerts.expandPanelsConcurrently(
                () -> {
                    try {
                        waits.waitForElementToBeClickableAndClick(supplementaryAttributesLabel);
                    } catch (Exception ignored) {
                    }
                },
                () -> {
                    try {
                        waits.waitForElementToBeClickableAndClick(assignmentAttributesLabel);
                    } catch (Exception ignored) {
                    }
                },
                () -> {
                    try {
                        waits.waitForElementToBeClickableAndClick(linkedToLabel);
                    } catch (Exception ignored) {
                    }
                },
                () -> {
                    try {
                        return activeFlag != null && activeFlag.isDisplayed();
                    } catch (Exception e) {
                        return false;
                    }
                },
                () -> {
                    try {
                        return unassignedRadioButton != null && unassignedRadioButton.isDisplayed();
                    } catch (Exception e) {
                        return false;
                    }
                },
                () -> {
                    try {
                        return searchCaseIdInput != null && searchCaseIdInput.isDisplayed();
                    } catch (Exception e) {
                        return false;
                    }
                },
                5
        );
    }

    public void fillWlmViewSearchCriteria(AllAlerts allAlerts, List<Map<String, String>> mapList) {
        System.out.println("DEBUG: Starting to fill WLM view search criteria");
        expandPanelsUsingHelper();

        Map<String, Consumer<String>> fieldActions = new HashMap<>();
        fieldActions.put("Alert ID", v -> setTextField(searchAlertId, v));
        fieldActions.put("Message ID", v -> setTextField(messageId, v));
        fieldActions.put("Unique Message Reference", v -> setTextField(uniqueMessageReferenceInput, v));
        fieldActions.put("Transaction Reference 20", v -> setTextField(transactionReference20, v));
        fieldActions.put("Transaction Reference 21", v -> setTextField(transactionReference21, v));
        fieldActions.put("Date From", v -> setTextField(dateFrom, resolveToday(v)));
        fieldActions.put("Date To", v -> setTextField(dateTo, resolveToday(v)));
        fieldActions.put("Message Direction", v -> utils.chooseValueFromSelectDropdown(txnDirectionDropDown, v));
        fieldActions.put("Assigned To", v -> setTextField(assignedToField, v));
        fieldActions.put("Assigned By", v -> setTextField(assignedByField, v));
        fieldActions.put("Active/Inactive", v -> safeSelect(activeFlag, allAlerts.getActiveInactive()));
        fieldActions.put("Status", v -> safeSelect(alertStatus, allAlerts.getStatus()));
        fieldActions.put("Type/Sub-Type", v -> utils.chooseValueFromSelectDropdown(typeSubTypeDropDown, v));
        fieldActions.put("Data Source", v -> utils.chooseValueFromSelectDropdown(dataSourceDropDown, v));
        fieldActions.put("Detection Check", v -> utils.chooseValueFromSelectDropdown(detectionCheckDropDown, v));
        fieldActions.put("Amount Between", v -> setTextField(amountBetween, v));
        fieldActions.put("Currency", v -> utils.chooseValueFromSelectDropdown(currencyValue, v));
        fieldActions.put("Requester Account Number - IBAN", v -> setTextField(requesterAccountNumberIban, v));
        fieldActions.put("Requester Account - IBAN", v -> setTextField(requesterAccountNumberIban, v));
        fieldActions.put("Receiver Account Number - IBAN", v -> setTextField(receiverAccountNumberIban, v));
        fieldActions.put("Receiver Account - IBAN", v -> setTextField(receiverAccountNumberIban, v));
        fieldActions.put("Requester Name", v -> setTextField(requesterName, v));
        fieldActions.put("Receiver Name", v -> setTextField(receiverName, v));
        fieldActions.put("Receiver BIC", v -> setTextField(receiverBic, v));
        fieldActions.put("Sender BIC", v -> setTextField(senderBic, v));
        fieldActions.put("Third Party BIC", v -> setTextField(thirdpartyBic, v));
        fieldActions.put("Information Requested?", v -> utils.chooseValueFromSelectDropdown(informationRequested, v));
        fieldActions.put("Follow-up", v -> utils.chooseValueFromSelectDropdown(followUp, v));
        fieldActions.put("Value Date", v -> setTextField(valueDate, v));
        fieldActions.put("Priority?", v -> utils.chooseValueFromSelectDropdown(priorityField, v));
        fieldActions.put("Transaction Message ID", v -> setTextField(transactionMessageIdInput, v));
        fieldActions.put("Transaction End to End ID", v -> setTextField(transactionEndToEndIdInput, v));
        fieldActions.put("Transaction Instruction ID", v -> setTextField(transactionInstructionIdInput, v));

        for (Map<String, String> aList : mapList) {
            String field = aList.get("field");
            String value = aList.get("value");

            if (value == null) {
                System.out.println("DEBUG: Skipping null value for field: " + field);
                continue;
            }

            if ("remembered".equalsIgnoreCase(value)) {
                value = resolveRememberedValue(field);
                System.out.println("DEBUG: Resolved remembered value for " + field + ": " + value);
                if (value == null) {
                    System.out.println("DEBUG: No remembered value found for field: " + field);
                    continue;
                }
            }

            try {
                switch (field) {
                    case "Alert ID":
                        waits.waitForElementVisibility(searchAlertId);
                        searchAlertId.clear();
                        searchAlertId.sendKeys(value);
                        break;
                    case "Message ID":
                        waits.waitForElementVisibility(messageId);
                        messageId.clear();
                        messageId.sendKeys(value);
                        break;
                    case "Unique Message Reference":
                        waits.waitForElementVisibility(uniqueMessageReferenceInput);
                        uniqueMessageReferenceInput.clear();
                        uniqueMessageReferenceInput.sendKeys(value);
                        break;
                    case "Transaction Reference 20":
                        waits.waitForElementVisibility(transactionReference20);
                        transactionReference20.clear();
                        transactionReference20.sendKeys(value);
                        break;
                    case "Transaction Reference 21":
                        waits.waitForElementVisibility(transactionReference21);
                        transactionReference21.clear();
                        transactionReference21.sendKeys(value);
                        break;
                    case "Date From":
                        if ("<today>".equalsIgnoreCase(value)) {
                            value = java.time.LocalDate.now()
                                    .format(java.time.format.DateTimeFormatter.ofPattern("dd/MM/yyyy"));
                            System.out.println("DEBUG: Converted <today> to: " + value);
                        }
                        waits.waitForElementVisibility(dateFrom);
                        dateFrom.clear();
                        dateFrom.sendKeys(value);
                        break;
                    case "Date To":
                        if ("<today>".equalsIgnoreCase(value)) {
                            value = java.time.LocalDate.now()
                                    .format(java.time.format.DateTimeFormatter.ofPattern("dd/MM/yyyy"));
                            System.out.println("DEBUG: Converted <today> to: " + value);
                        }
                        waits.waitForElementVisibility(dateTo);
                        dateTo.clear();
                        dateTo.sendKeys(value);
                        break;
                    case "Message Direction":
                        waits.waitForElementVisibility(txnDirectionDropDown);
                        utils.chooseValueFromSelectDropdown(txnDirectionDropDown, value);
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
                    case "Active/Inactive":
                        String activeInactiveValue = allAlerts.getActiveInactive();
                        waits.waitForElementVisibility(activeFlag);
                        utils.chooseValueFromSelectDropdown(activeFlag, activeInactiveValue);
                        break;
                    case "Status":
                        String statusValue = allAlerts.getStatus();
                        waits.waitForElementVisibility(alertStatus);
                        utils.chooseValueFromSelectDropdown(alertStatus, statusValue);
                        break;
                    case "Type/Sub-Type":
                        waits.waitForElementVisibility(typeSubTypeDropDown);
                        utils.chooseValueFromSelectDropdown(typeSubTypeDropDown, value);
                        break;
                    case "Data Source":
                        waits.waitForElementVisibility(dataSourceDropDown);
                        utils.chooseValueFromSelectDropdown(dataSourceDropDown, value);
                        break;
                    case "Detection Check":
                        waits.waitForElementVisibility(detectionCheckDropDown);
                        utils.chooseValueFromSelectDropdown(detectionCheckDropDown, value);
                        break;
                    case "Amount Between":
                        waits.waitForElementVisibility(amountBetween);
                        amountBetween.clear();
                        amountBetween.sendKeys(value);
                        break;
                    case "Currency":
                        waits.waitForElementVisibility(currencyValue);
                        utils.chooseValueFromSelectDropdown(currencyValue, value);
                        break;
                    case "Requester Account Number - IBAN":
                    case "Requester Account - IBAN":
                        waits.waitForElementVisibility(requesterAccountNumberIban);
                        requesterAccountNumberIban.clear();
                        requesterAccountNumberIban.sendKeys(value);
                        break;
                    case "Receiver Account Number - IBAN":
                    case "Receiver Account - IBAN":
                        waits.waitForElementVisibility(receiverAccountNumberIban);
                        receiverAccountNumberIban.clear();
                        receiverAccountNumberIban.sendKeys(value);
                        break;
                    case "Requester Name":
                        waits.waitForElementVisibility(requesterName);
                        requesterName.clear();
                        requesterName.sendKeys(value);
                        break;
                    case "Receiver Name":
                        waits.waitForElementVisibility(receiverName);
                        receiverName.clear();
                        receiverName.sendKeys(value);
                        break;
                    case "Receiver BIC":
                        waits.waitForElementVisibility(receiverBic);
                        receiverBic.clear();
                        receiverBic.sendKeys(value);
                        break;
                    case "Sender BIC":
                        waits.waitForElementVisibility(senderBic);
                        senderBic.clear();
                        senderBic.sendKeys(value);
                        break;
                    case "Third Party BIC":
                        waits.waitForElementVisibility(thirdpartyBic);
                        thirdpartyBic.clear();
                        thirdpartyBic.sendKeys(value);
                        break;
                    case "Information Requested?":
                        waits.waitForElementVisibility(informationRequested);
                        utils.chooseValueFromSelectDropdown(informationRequested, value);
                        break;
                    case "Follow-up":
                        waits.waitForElementVisibility(followUp);
                        utils.chooseValueFromSelectDropdown(followUp, value);
                        break;
                    case "Value Date":
                        waits.waitForElementVisibility(valueDate);
                        valueDate.clear();
                        valueDate.sendKeys(value);
                        break;
                    case "Priority?":
                        waits.waitForElementVisibility(priorityField);
                        utils.chooseValueFromSelectDropdown(priorityField, value);
                        break;
                    case "BPS Flag":
                        waits.waitForElementVisibility(bpsFlag);
                        utils.chooseValueFromSelectDropdown(bpsFlag, value);
                        break;
                    case "Transaction Message ID":
                        waits.waitForElementVisibility(transactionMessageIdInput);
                        transactionMessageIdInput.clear();
                        transactionMessageIdInput.sendKeys(value);
                        break;
                    case "Transaction End to End ID":
                        waits.waitForElementVisibility(transactionEndToEndIdInput);
                        transactionEndToEndIdInput.clear();
                        transactionEndToEndIdInput.sendKeys(value);
                        break;
                    case "Transaction Instruction ID":
                        waits.waitForElementVisibility(transactionInstructionIdInput);
                        transactionInstructionIdInput.clear();
                        transactionInstructionIdInput.sendKeys(value);
                        break;
                    default:
                        System.out.println("DEBUG: Unsupported field encountered: " + field);
                        throw new IllegalArgumentException("Unsupported field: " + field);
                }
                System.out.println("DEBUG: Successfully set value for field: " + field);
            } catch (Exception e) {
                System.out.println("DEBUG: Error setting field " + field + ": " + e.getMessage());
                throw e;
            }
        }
        System.out.println("DEBUG: Completed filling WLM view search criteria");
    }

    public void fillWlmViewSearchCriteriaFaster(AllAlerts allAlerts, List<Map<String, String>> mapList) {
        System.out.println("DEBUG: Starting to fill WLM view search criteria");
        expandPanelsUsingHelper();

        Map<String, Consumer<String>> fieldActions = new HashMap<>();
        fieldActions.put("Alert ID", v -> setTextField(searchAlertId, v));
        fieldActions.put("Message ID", v -> setTextField(messageId, v));
        fieldActions.put("Unique Message Reference", v -> setTextField(uniqueMessageReferenceInput, v));
        fieldActions.put("Transaction Reference 20", v -> setTextField(transactionReference20, v));
        fieldActions.put("Transaction Reference 21", v -> setTextField(transactionReference21, v));
        fieldActions.put("Date From", v -> setTextField(dateFrom, resolveToday(v)));
        fieldActions.put("Date To", v -> setTextField(dateTo, resolveToday(v)));
        fieldActions.put("Message Direction", v -> utils.chooseValueFromSelectDropdown(txnDirectionDropDown, v));
        fieldActions.put("Assigned To", v -> setTextField(assignedToField, v));
        fieldActions.put("Assigned By", v -> setTextField(assignedByField, v));
        fieldActions.put("Active/Inactive", v -> utils.chooseValueFromSelectDropdown(activeFlag, allAlerts.getActiveInactive()));
        fieldActions.put("Status", v -> utils.chooseValueFromSelectDropdown(alertStatus, allAlerts.getStatus()));
        fieldActions.put("Type/Sub-Type", v -> utils.chooseValueFromSelectDropdown(typeSubTypeDropDown, v));
        fieldActions.put("Data Source", v -> utils.chooseValueFromSelectDropdown(dataSourceDropDown, v));
        fieldActions.put("Detection Check", v -> utils.chooseValueFromSelectDropdown(detectionCheckDropDown, v));
        fieldActions.put("Amount Between", v -> setTextField(amountBetween, v));
        fieldActions.put("Currency", v -> utils.chooseValueFromSelectDropdown(currencyValue, v));
        fieldActions.put("Requester Account Number - IBAN", v -> setTextField(requesterAccountNumberIban, v));
        fieldActions.put("Requester Account - IBAN", v -> setTextField(requesterAccountNumberIban, v));
        fieldActions.put("Receiver Account Number - IBAN", v -> setTextField(receiverAccountNumberIban, v));
        fieldActions.put("Receiver Account - IBAN", v -> setTextField(receiverAccountNumberIban, v));
        fieldActions.put("Requester Name", v -> setTextField(requesterName, v));
        fieldActions.put("Receiver Name", v -> setTextField(receiverName, v));
        fieldActions.put("Receiver BIC", v -> setTextField(receiverBic, v));
        fieldActions.put("Sender BIC", v -> setTextField(senderBic, v));
        fieldActions.put("Third Party BIC", v -> setTextField(thirdpartyBic, v));
        fieldActions.put("Information Requested?", v -> utils.chooseValueFromSelectDropdown(informationRequested, v));
        fieldActions.put("Follow-up", v -> utils.chooseValueFromSelectDropdown(followUp, v));
        fieldActions.put("Value Date", v -> setTextField(valueDate, v));
        fieldActions.put("Priority?", v -> utils.chooseValueFromSelectDropdown(priorityField, v));
        fieldActions.put("BPS Flag", v -> utils.chooseValueFromSelectDropdown(bpsFlag, v));
        fieldActions.put("Transaction Message ID", v -> setTextField(transactionMessageIdInput, v));
        fieldActions.put("Transaction End to End ID", v -> setTextField(transactionEndToEndIdInput, v));
        fieldActions.put("Transaction Instruction ID", v -> setTextField(transactionInstructionIdInput, v));
        fieldActions.put("Customer ID", v -> setTextField(customerIdInput, v));
        fieldActions.put("Main Customer ID", v -> setTextField(mainCustomerIdInput, v));
        fieldActions.put("Receiver ID", v -> setTextField(receiverIdInput, v));
        fieldActions.put("Transaction Code", v -> setTextField(transactionCodeInput, v));
        fieldActions.put("Transaction Type", v -> setTextField(transactionTypeInput, v));

        for (Map<String, String> aList : mapList) {
            String field = aList.get("field");
            String value = aList.get("value");

            if (value == null) {
                System.out.println("DEBUG: Skipping null value for field: " + field);
                continue;
            }

            if ("remembered".equalsIgnoreCase(value)) {
                value = resolveRememberedValue(field);
                System.out.println("DEBUG: Resolved remembered value for " + field + ": " + value);
                if (value == null) {
                    System.out.println("DEBUG: No remembered value found for field: " + field);
                    continue;
                }
            }

            Consumer<String> action = fieldActions.get(field);
            if (action != null) {
                try {
                    long fieldStart = System.nanoTime();
                    action.accept(value);
                    long fieldEnd = System.nanoTime();
                    System.out.println("PERF: field '" + field + "' took " + ((fieldEnd - fieldStart) / 1_000_000) + " ms");
                    System.out.println("DEBUG: Successfully set value for field: " + field);
                } catch (Exception e) {
                    System.out.println("DEBUG: Error setting field " + field + ": " + e.getMessage());
                    throw e;
                }
            } else {
                System.out.println("DEBUG: Unsupported field encountered: " + field);
                throw new IllegalArgumentException("Unsupported field: " + field);
            }
        }
        System.out.println("DEBUG: Completed filling WLM view search criteria");
    }

    public void applyViewClearAndReset(String view) {
        final long startTime = System.currentTimeMillis();
        System.out.println("PERF: applyViewClearAndReset - START for view: '" + view + "'");

        // STEP 1: Check if we're already on the correct view
        long step1Start = System.currentTimeMillis();
        boolean viewAlreadyActive = false;
        String currentViewText = null;
        try {
            currentViewText = allAlertPageViewButton.getText();
            if (currentViewText != null && currentViewText.contains(view)) {
                viewAlreadyActive = true;
                System.out.println("PERF: applyViewClearAndReset - View '" + view + "' already active (current: '" + currentViewText + "')");
            } else {
                System.out.println("PERF: applyViewClearAndReset - View change needed from '" + currentViewText + "' to '" + view + "'");
            }
        } catch (Exception e) {
            System.out.println("PERF: applyViewClearAndReset - Could not check current view: " + e.getMessage());
        }
        long step1End = System.currentTimeMillis();
        System.out.println("PERF: applyViewClearAndReset - STEP 1 (view check) took " + (step1End - step1Start) + " ms");

        // STEP 2: Change view if needed (SKIP if already active - BIG PERFORMANCE WIN!)
        long step2Start = System.currentTimeMillis();
        if (!viewAlreadyActive) {
            System.out.println("PERF: applyViewClearAndReset - STEP 2 (change view) starting...");
            try {
                long changeViewStart = System.currentTimeMillis();
                changeSearchView(view);
                long changeViewEnd = System.currentTimeMillis();
                System.out.println("PERF: applyViewClearAndReset - View changed successfully in " + (changeViewEnd - changeViewStart) + "ms");

                // Wait for page to stabilize after view change - OPTIMIZED!
                long stabilizeStart = System.currentTimeMillis();
                try {
                    waits.waitForProcessingToFinishOptimized(processingTable, 1, 30);
                    long stabilizeEnd = System.currentTimeMillis();
                    System.out.println("PERF: applyViewClearAndReset - STEP 2 stabilization took " + (stabilizeEnd - stabilizeStart) + "ms");
                } catch (Exception ignored) {
                }
            } catch (Exception e) {
                System.out.println("PERF: applyViewClearAndReset - ERROR changing view: " + e.getMessage());
            }
        } else {
            System.out.println("PERF: applyViewClearAndReset - STEP 2 (change view) SKIPPED - already on correct view");
        }
        long step2End = System.currentTimeMillis();
        System.out.println("PERF: applyViewClearAndReset - STEP 2 (change view) took " + (step2End - step2Start) + " ms");

        // STEP 3: Click Clear button
        long step3Start = System.currentTimeMillis();
        try {
            clearButton.click();
            System.out.println("PERF: applyViewClearAndReset - Clear button clicked");
        } catch (Exception e) {
            System.out.println("PERF: applyViewClearAndReset - ERROR clicking Clear: " + e.getMessage());
        }
        long step3End = System.currentTimeMillis();
        System.out.println("PERF: applyViewClearAndReset - STEP 3 (clear) took " + (step3End - step3Start) + " ms");

        // STEP 3.5: Wait for processing to finish after Clear (IMPORTANT!)
        // This prevents "element click intercepted" error when clicking dropdown in STEP 4
        long step35Start = System.currentTimeMillis();
        long step35End;
        try {
            System.out.println("PERF: applyViewClearAndReset - STEP 3.5 (wait for processing after Clear) STARTING...");
            waits.waitForProcessingToFinishOptimized(processingTable, 1, 30);
            step35End = System.currentTimeMillis();
            System.out.println("PERF: applyViewClearAndReset - STEP 3.5 took " + (step35End - step35Start) + " ms - ✅ Processing finished, dropdown is now clickable");
        } catch (Exception e) {
            step35End = System.currentTimeMillis();
            System.out.println("PERF: applyViewClearAndReset - STEP 3.5 took " + (step35End - step35Start) + " ms - No processing indicator (table already loaded)");
        }

        // STEP 4: Reset result view (opens dropdown + click reset)
        long step4Start = System.currentTimeMillis();
        try {
            // Sub-step 4.1: Click dropdown to open menu
            long dropdownClickStart = System.currentTimeMillis();
            changeOrResetViewDropdown.click();
            long dropdownClickEnd = System.currentTimeMillis();
            System.out.println("PERF: applyViewClearAndReset - STEP 4.1 (dropdown click) took " + (dropdownClickEnd - dropdownClickStart) + " ms");

            // Sub-step 4.2: Wait for dropdown to appear
            long dropdownWaitStart = System.currentTimeMillis();
            waits.waitForMilliseconds(200);
            long dropdownWaitEnd = System.currentTimeMillis();
            System.out.println("PERF: applyViewClearAndReset - STEP 4.2 (dropdown wait 200ms) took " + (dropdownWaitEnd - dropdownWaitStart) + " ms");

            // Sub-step 4.3: Click reset button
            long resetClickStart = System.currentTimeMillis();
            resetResultViewButton.click();
            long resetClickEnd = System.currentTimeMillis();
            System.out.println("PERF: applyViewClearAndReset - STEP 4.3 (reset button click) took " + (resetClickEnd - resetClickStart) + " ms");

            // Sub-step 4.4: Wait for reset to complete (table re-initialization) - OPTIMIZED!
            long processingWaitStart = System.currentTimeMillis();
            try {
                System.out.println("PERF: applyViewClearAndReset - STEP 4.4 (waitForProcessingToFinish) STARTING...");
                // Use OPTIMIZED version: quick 1s check if processing appears, then wait max 30s for completion
                // This prevents wasting 10s when table loads quickly and processing indicator never appears
                waits.waitForProcessingToFinishOptimized(processingTable, 1, 30);
                long processingWaitEnd = System.currentTimeMillis();
                System.out.println("PERF: applyViewClearAndReset - STEP 4.4 (waitForProcessingToFinishOptimized) took " + (processingWaitEnd - processingWaitStart) + " ms");
            } catch (Exception e) {
                long processingWaitEnd = System.currentTimeMillis();
                System.out.println("PERF: applyViewClearAndReset - STEP 4.4 (waitForProcessingToFinishOptimized) FAILED after " + (processingWaitEnd - processingWaitStart) + " ms: " + e.getMessage());
            }
        } catch (Exception e) {
            System.out.println("PERF: applyViewClearAndReset - ERROR in STEP 4: " + e.getMessage());
        }
        long step4End = System.currentTimeMillis();
        System.out.println("PERF: applyViewClearAndReset - STEP 4 (reset result view) TOTAL took " + (step4End - step4Start) + " ms");

        // TOTAL
        final long endTime = System.currentTimeMillis();
        final long totalDuration = endTime - startTime;
        System.out.println("PERF: applyViewClearAndReset - TOTAL took " + totalDuration + " ms");
        System.out.println("PERF: applyViewClearAndReset - BREAKDOWN: step1=" + (step1End - step1Start)
                + "ms, step2=" + (step2End - step2Start) + "ms, step3=" + (step3End - step3Start)
                + "ms, step4=" + (step4End - step4Start) + "ms");
    }

    private void setTextField(WebElement element, String value) {
        waits.waitForElementVisibility(element);
        element.clear();
        element.sendKeys(value);
    }

    private String resolveToday(String value) {
        if ("<today>".equalsIgnoreCase(value)) {
            return java.time.LocalDate.now().format(java.time.format.DateTimeFormatter.ofPattern("dd/MM/yyyy"));
        }
        return value;
    }

    private void safeSelect(WebElement dropdown, String value) {
        try {
            waits.waitForElementToBeClickableAndClick(dropdown, 2); // shortened timeout from 5s to 2s
        } catch (Exception ignored) {
        }
        try {
            waits.waitForElementVisibility(dropdown);
        } catch (Exception ignored) {
        }
        utils.chooseValueFromSelectDropdown(dropdown, value);
    }

    public void applyFiltersToWlmResultView(List<Map<String, String>> mapList) {
        resetResultView();

        try {
            WebElement outerSection = driver.findElement(By.id("outerSectionSNB_WLM_AlertsSearchResults"));
            ((JavascriptExecutor) driver).executeScript("arguments[0].scrollIntoView(true);", outerSection);
        } catch (Exception e) {
            throw new RuntimeException("Could not scroll to outerSectionSNB_WLM_AlertsSearchResults: " + e.getMessage());
        }

        if (mapList == null || mapList.isEmpty()) {
            return;
        }

        for (Map<String, String> filter : mapList) {
            String field = filter.get("field");
            String value = filter.get("value");
            if (field == null || value == null || value.trim().isEmpty()) {
                continue;
            }
            Runnable filterAction = null;
            switch (field) {
                case "TypeSubType Filter": {
                    filterAction = () -> {
                        waits.waitForElementInvisibility(processingTable, 30);
                        waits.waitForElementVisibility(typeSubTypeFilterInput, 10);
                        typeSubTypeFilterInput.clear();
                        typeSubTypeFilterInput.sendKeys(value);
                        typeSubTypeFilterInput.sendKeys(Keys.ENTER);
                        waits.waitForElementInvisibility(processingTable, 30);
                    };
                    break;
                }
                case "Status Filter": {
                    filterAction = () -> {
                        waits.waitForElementInvisibility(processingTable, 30);
                        waits.waitForElementVisibility(statusFilterInput, 10);
                        statusFilterInput.clear();
                        statusFilterInput.sendKeys(value);
                        statusFilterInput.sendKeys(Keys.ENTER);
                        waits.waitForElementInvisibility(processingTable, 30);
                    };
                    break;
                }
                case "NumberOfMatchesTo Filter": {
                    filterAction = () -> {
                        waits.waitForElementInvisibility(processingTable, 30);
                        waits.waitForElementVisibility(numberOfMatchesToFilter, 10);
                        numberOfMatchesToFilter.clear();
                        numberOfMatchesToFilter.sendKeys(value);
                        numberOfMatchesToFilter.sendKeys(Keys.ENTER);
                        waits.waitForElementInvisibility(processingTable, 30);
                    };
                    break;
                }
                case "NumberOfMatchesFrom Filter": {
                    filterAction = () -> {
                        waits.waitForElementInvisibility(processingTable, 30);
                        waits.waitForElementVisibility(numberOfMatchesFromFilter, 10);
                        numberOfMatchesFromFilter.clear();
                        numberOfMatchesFromFilter.sendKeys(value);
                        numberOfMatchesFromFilter.sendKeys(Keys.ENTER);
                        waits.waitForElementInvisibility(processingTable, 30);
                    };
                    break;
                }
                case "Transaction Status Filter": {
                    filterAction = () -> {
                        waits.waitForElementInvisibility(processingTable, 30);
                        waits.waitForElementVisibility(transactionStatusFilter, 10);
                        transactionStatusFilter.clear();
                        transactionStatusFilter.sendKeys(value);
                        transactionStatusFilter.sendKeys(Keys.ENTER);
                        waits.waitForElementInvisibility(processingTable, 30);
                    };
                    break;
                }
                case "Message ID Filter": {
                    filterAction = () -> {
                        waits.waitForElementInvisibility(processingTable, 30);
                        waits.waitForElementVisibility(messageIdFiltering, 10);
                        messageIdFiltering.clear();
                        final String actualValue =
                                value.equals("remembered")
                                        ? sanitizeIds(scenarioDataContainer.getValue("messageId"))
                                        : value;
                        if (actualValue != null && !actualValue.isEmpty()) {
                            messageIdFiltering.sendKeys(actualValue);
                            messageIdFiltering.sendKeys(Keys.ENTER);
                            waits.waitForElementInvisibility(processingTable, 30);
                        }
                    };
                    break;
                }
                default: {
                    break;
                }
            }
            if (filterAction != null) {
                int attempts = 0;
                boolean success = false;
                while (!success && attempts < 2) {
                    try {
                        filterAction.run();
                        success = true;
                    } catch (Exception ex) {
                        attempts++;
                        if (attempts >= 2) {
                            throw ex;
                        }
                    }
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
        int timeout = 5;
        int waited = 0;
        while (waited < timeout && !chooseViewDropdown.isDisplayed()) {
            try {
                Thread.sleep(500);
            } catch (InterruptedException e) {
                Thread.currentThread().interrupt();
            }
            waited += 0.5;
        }
        chooseViewDropdown.click();

        if (view.equals("Generic")) {
            selectGenericViewButton.click();
        } else if (view.equals("Watch List Manager")) {
            selectWatchListManagerViewButton.click();
        } else if (view.equals("Insurance")) {
            selectInsuranceViewButton.click();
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
        System.out.println("DEBUG: Waiting for column label to appear with XPath: " + labelPath);
        WebElement columnLabel = driver.findElement(By.xpath(labelPath));
        waits.waitForElementVisibility(columnLabel);
        System.out.println("DEBUG: Column '" + column + "' is now visible");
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
        String path = "//select[contains(@id,'STATUS_ID')]/option[contains(text(),'" + status + "\')]";
        waits.waitForElementToBeClickable(activeFlag);
        utils.chooseValueFromSelectDropdown(activeFlag, "Active");
        if (!utils.isElementPresent(By.xpath(path))) {
            utils.chooseValueFromSelectDropdown(activeFlag, "Inactive");
        }
        waits.waitForElementToBeClickable(By.xpath(path));
        utils.chooseValueFromSelectDropdown(alertStatus, status);
    }

    public void selectActiveIncative(String status) {
        String path = "//select[@id=\"EIM_AlertsSearch__ACTIVE_FLAG\"]/option[contains(text(),'" + status + "\')]";
        waits.waitForElementToBeClickable(activeFlag);
        utils.chooseValueFromSelectDropdown(activeFlag, status);
    }

    public void selectAlertInStatus(String status) {
        String path = "//select[@id=\"EIM_AlertsSearch__STATUS_ID\"]/option[contains(text(),'" + status + "\')]";
        waits.waitForElementToBeClickable(alertStatus);
        utils.chooseValueFromSelectDropdown(alertStatus, status);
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

    public void selectSecondAvailableAlert() {
        waits.waitForElementToBeClickableAndClick(secondAvailableAlert);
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

    public void assignFirstUnlockedAlertToMe() {
        waits.waitForProcessingToFinish(processingTable);
        int pageTurns = 0;
        final int maxPageTurns = 15;

        while (pageTurns <= maxPageTurns) {
            List<WebElement> rows = driver.findElements(
                    By.xpath("//table[contains(@id,'AlertsSearchResults')]//tbody/tr[td]"));

            for (WebElement row : rows) {
                boolean locked = !row.findElements(
                        By.xpath(".//td[contains(@class,'ROW_LOCK')]//img")).isEmpty();
                if (locked) {
                    continue;
                }
                List<WebElement> assignLinks = row.findElements(
                        By.xpath(".//a[contains(normalize-space(.),'Assign to me')]") );
                if (assignLinks.isEmpty()) {
                    continue;
                }

                String alertId = row.findElement(
                        By.xpath(".//td[contains(@class,'ALERT_IDENTIFIER')]/a")).getText();
                scenarioDataContainer.putValue("alertId", alertId);

                WebElement link = assignLinks.get(0);
                waits.waitForElementToBeClickable(link);
                try {
                    link.click();
                } catch (Exception e) {
                    ((JavascriptExecutor) driver).executeScript("arguments[0].click();", link);
                }
                return;
            }

            if (utils.isElementPresent(nextResultPage)) {
                waits.waitForElementToBeClickableAndClick(nextResultPage);
                waits.waitForProcessingToFinish(processingTable);
                pageTurns++;
            } else {
                break;
            }
        }
        throw new IllegalStateException("No unlocked alert with an 'Assign to me' link found.");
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

    public String getFirstAvailableAlertId() {
        waits.waitForProcessingToFinish(processingTable);
        String firstAlertId = firstAvailableAlert.getText();
        scenarioDataContainer.putValue("FIRST_ALERT_ID", firstAlertId);
        return firstAlertId;
    }

    public String getSecondAvailableAlertId() {
        waits.waitForProcessingToFinish(processingTable);
        String secondAlertId = secondAvailableAlert.getText();
        scenarioDataContainer.putValue("SECOND_ALERT_ID", secondAlertId);
        return secondAlertId;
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
        waits.waitForElementVisibility(searchAlertId, 10);
        searchAlertId.clear();
        searchAlertId.sendKeys(scenarioDataContainer.getValue("alertId"));
    }

    public void searchRememberedAlertByIndex(int index) {
        resetResultView();
        clearButton.click();
        waits.waitForElementVisibility(searchAlertId, 10);
        String idsString = scenarioDataContainer.getValue("selectedAlertIds");
        List<String> alertIds = Arrays.asList(idsString.replaceAll("[\\[\\]\\s]", "").split(","));
        System.out.println("DEBUG: Alert IDs available: " + alertIds); // Debug message added
        if (index < 1 || index > alertIds.size()) {
            throw new IllegalArgumentException("Alert index out of bounds: " + index);
        }
        String valueToPaste = alertIds.get(index - 1);
        System.out.println("DEBUG: Pasting value into searchAlertId: " + valueToPaste); // Debug message added
        searchAlertId.clear();
        searchAlertId.sendKeys(valueToPaste);
    }

    public void searchRememberedAlertByMessageId() {
        resetResultView();
        clearButton.click();
        waits.waitForElementVisibility(searchAlerbyMessageId);
        searchAlerbyMessageId.clear();
        searchAlerbyMessageId.sendKeys(scenarioDataContainer.getValue("messageId"));
    }

    public void searchFirstRememberedAlert() {
        resetResultView();
        waits.waitForElementVisibility(searchAlertId);
        searchAlertId.clear();
        searchAlertId.sendKeys(scenarioDataContainer.getValue("FIRST_ALERT_ID"));
    }

    public void searchSecondRememberedAlert() {
        resetResultView();
        waits.waitForElementVisibility(searchAlertId);
        searchAlertId.clear();
        searchAlertId.sendKeys(scenarioDataContainer.getValue("SECOND_ALERT_ID"));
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
        boolean nextPage = utils.isElementPresent(By.xpath("//a[@title='Go To Next Page '"));
        while (nextPage) {
            if (utils.isElementPresent(By.xpath(path))) {
                return true;
            }
            driver.findElement(By.xpath("//a[@title='Go To Next Page ']")).click();
            Thread.sleep(3000);
            nextPage = utils.isElementPresent(By.xpath("//a[@title='Go To Next Page '"));
        }
        return utils.isElementPresent(By.xpath(path));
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

    public void selectCheckboxesForAlertsAndRememberIds(String columnClass, List<String> cellValues) {
        waits.waitForElementVisibility(alertsSearchResultsTable);
        List<WebElement> headers = alertsSearchResultsTable.findElements(By.xpath(".//thead//th"));
        int targetColIndex = -1;
        for (int i = 0; i < headers.size(); i++) {
            String thClass = headers.get(i).getAttribute("class");
            if (thClass != null && thClass.contains(columnClass)) {
                targetColIndex = i + 1;
                break;
            }
        }
        if (targetColIndex == -1) {
            throw new IllegalArgumentException("Column class not found: " + columnClass);
        }

        List<WebElement> rows = alertsSearchResultsTable.findElements(By.xpath(".//tbody/tr"));
        List<Integer> usedRowIndexes = new ArrayList<>();
        List<String> selectedAlertIds = new ArrayList<>();

        for (String cellValue : cellValues) {
            boolean found = false;
            for (int i = 0; i < rows.size(); i++) {
                if (usedRowIndexes.contains(i)) {
                    continue;
                }
                WebElement row = rows.get(i);
                WebElement cell = row.findElement(By.xpath("./td[" + targetColIndex + "]"));
                if (cell.getText().trim().equals(cellValue)) {
                    WebElement checkbox = row.findElement(By.xpath(".//input[@type='checkbox']"));
                    if (!checkbox.isSelected()) {
                        ((JavascriptExecutor) driver).executeScript("arguments[0].click();", checkbox);
                    }
                    String alertId = row.findElement(By.xpath(".//td[contains(@class,'ALERT_IDENTIFIER')]/a")).getText();
                    selectedAlertIds.add(alertId);
                    usedRowIndexes.add(i);
                    found = true;
                    break;
                }
            }
            if (!found) {
                System.out.println("DEBUG: No more rows found for value: " + cellValue);
            }
        }
        scenarioDataContainer.putValue("selectedAlertIds", String.valueOf(selectedAlertIds));
        System.out.println("DEBUG: Selected alert IDs: " + selectedAlertIds);
    }

    public void selectSecondNotLockedAlertCheckbox() {
        scenarioDataContainer.putValue("secondAvailableNotLockedAlertId", secondAvailableNotLockedAlertId.getText());
        waits.waitForElementVisibility(secondAvailableNotLockedAlertCheckbox);
        waits.waitForElementToBeClickableAndClick(secondAvailableNotLockedAlertCheckbox);
    }

    public void resetResultView() {
        try {
            waits.waitForSeconds("3");
        } catch (InterruptedException e) {
            Thread.currentThread().interrupt();
        }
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

    public void selectNotLockedAssignToMeLink() {
        driver.manage().timeouts().implicitlyWait(5, TimeUnit.SECONDS);
        driver.manage().timeouts().pageLoadTimeout(5, TimeUnit.SECONDS);

        if (utils.isElementPresent(firstNotLockedAlert)) {
            waits.waitForElementToBeClickable(firstNotLockedAlert);
            try {
                String t1 = firstNotLockedAlert.getText();
                Thread.sleep(150);
                String t2 = firstNotLockedAlert.getText();
                if (!t1.equals(t2)) {
                    waits.waitForElementToBeClickable(firstNotLockedAlert);
                }
            } catch (InterruptedException ie) {
                Thread.currentThread().interrupt();
            }
            return;
        }

        int maxPageTurns = 10;
        int attempts = 0;
        while ((!assignToMeLink.isDisplayed()) && attempts < maxPageTurns) {
            waits.waitForElementToBeClickableAndClick(nextResultPage);
            attempts++;
        }

        if (!assignToMeLink.isDisplayed()) {
            return;
        }

        try {
            ((JavascriptExecutor) driver).executeScript("arguments[0].scrollIntoView(true);", assignToMeLink);
        } catch (Exception ignored) {
        }

        waits.waitForElementToBeClickable(assignToMeLink);

        try {
            assignToMeLink.click();
        } catch (Exception e) {
            ((JavascriptExecutor) driver).executeScript("arguments[0].click();", assignToMeLink);
        }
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
        driver.manage().timeouts().implicitlyWait(0, TimeUnit.SECONDS);
        try {
            selectFirstNotLockedCddAlertInternal();
        } finally {
            driver.manage().timeouts().implicitlyWait(5, TimeUnit.SECONDS);
        }
    }

    private void selectFirstNotLockedCddAlertInternal() {
        JavascriptExecutor executor = (JavascriptExecutor) driver;
        By alertIdLinks = By.xpath(
                "//table[contains(@id,'AlertsSearchResults')]//td[contains(@class,'ALERT_IDENTIFIER')]//a");
        try {
            new WebDriverWait(driver, 15)
                    .until(ExpectedConditions.presenceOfElementLocated(alertIdLinks));
        } catch (TimeoutException ignored) {
            log.warn("[selectFirstNotLockedCddAlert] No alert rows rendered within 15 s");
        }

        // Navigate to a page with at least one unlocked alert visible in the list
        int pageTurns = 0;
        final int maxPageTurns = 15;
        while (!utils.isElementPresent(firstNotLockedAlert) && pageTurns < maxPageTurns) {
            waits.waitForElementToBeClickableAndClick(nextResultPage);
            pageTurns++;
        }
        if (!utils.isElementPresent(firstNotLockedAlert)) {
            log.error("[selectFirstNotLockedCddAlert] No unlocked alert found in the list after {} page turns", maxPageTurns);
            return;
        }

        Set<String> triedAlertIds = new HashSet<>();
        int lockRetryCounter = 0;
        final int maxLockRetries = 10;

        while (lockRetryCounter < maxLockRetries) {
            List<WebElement> rows = driver.findElements(
                    By.xpath("//table[contains(@id,'AlertsSearchResults')]//tbody/tr[td]"));

            WebElement alertLinkToClick = null;
            String alertId = null;

            for (WebElement row : rows) {
                // Skip rows with a lock icon
                boolean locked = !row.findElements(
                        By.xpath(".//td[contains(@class,'ROW_LOCK')]//img")).isEmpty();
                if (locked) {
                    continue;
                }
                List<WebElement> idLinks = row.findElements(
                        By.xpath(".//td[contains(@class,'ALERT_IDENTIFIER')]//a"));
                if (idLinks.isEmpty()) {
                    continue;
                }
                String candidateId = idLinks.get(0).getText().trim();
                if (triedAlertIds.contains(candidateId)) {
                    log.info("[selectFirstNotLockedCddAlert] Skipping already-tried alert: {}", candidateId);
                    continue;
                }
                alertLinkToClick = idLinks.get(0);
                alertId = candidateId;
                break;
            }

            if (alertLinkToClick == null) {
                // All unlocked alerts on this page were already tried — go to next page
                if (utils.isElementPresent(nextResultPage)) {
                    log.info("[selectFirstNotLockedCddAlert] All candidates on page tried, going to next page");
                    waits.waitForElementToBeClickableAndClick(nextResultPage);
                    waits.waitForProcessingToFinish(processingTable);
                    lockRetryCounter++;
                    continue;
                } else {
                    log.error("[selectFirstNotLockedCddAlert] No untried unlocked alerts found after {} attempts", lockRetryCounter);
                    return;
                }
            }

            // Click the chosen alert using a fresh By-locator built from the alertId.
            // Do NOT use alertLinkToClick (the WebElement reference obtained during row scanning)
            // because after the column-filter re-render the element may be stale, causing
            // waitForElementToBeClickable(WebElement) to burn the full 10-second timeout
            // retrying StaleElementReferenceExceptions before giving up.
            By freshAlertLocator = By.xpath(
                    "//td[contains(@class,'ALERT_IDENTIFIER')]//a[normalize-space()='" + alertId + "']");
            executor.executeScript("arguments[0].scrollIntoView(true);",
                    driver.findElement(freshAlertLocator));
            waits.waitForElementToBeClickableAndClick(freshAlertLocator);

            if (!isAlertLockedAfterOpen()) {
                return; // Successfully opened an unlocked alert
            }

            log.warn("[selectFirstNotLockedCddAlert] Alert {} is locked after opening (attempt {}), trying next",
                    alertId, lockRetryCounter + 1);
            if (alertId != null) {
                triedAlertIds.add(alertId);
            }
            clickBackButton();
            waits.waitForProcessingToFinish(processingTable);
            lockRetryCounter++;
        }
        log.error("[selectFirstNotLockedCddAlert] Could not find an unlocked alert after {} attempts", maxLockRetries);
    }

    private boolean isAlertLockedAfterOpen() {
        By lockNotification = By.xpath(
                "//div[contains(@class,'notification warning')]//p[contains(text(),'locked')]"
                + " | //div[contains(@class,'notification warning')]//p[contains(text(),'in use by other')]"
                + " | //div[contains(@class,'ab-notification')]//p[contains(.,'CFG-80017')]");
        By pageHeader = By.xpath("//h1");

        // Temporarily disable implicit wait so WebDriverWait controls timing exclusively
        driver.manage().timeouts().implicitlyWait(0, TimeUnit.SECONDS);
        try {
            new WebDriverWait(driver, 15).until(
                    ExpectedConditions.or(
                            ExpectedConditions.presenceOfElementLocated(lockNotification),
                            ExpectedConditions.presenceOfElementLocated(pageHeader)));
        } catch (TimeoutException ignored) {
            // Neither appeared within 15 s — treat as not locked, let the test continue
            log.warn("[isAlertLockedAfterOpen] Timed out waiting for lock notification or page header");
        }
        // IMPORTANT: check findElements while implicit wait is still 0 — otherwise
        // driver.findElements() waits the full implicit-wait period (5 s) when the
        // lock notification is absent, adding unnecessary delay on every normal open.
        boolean locked = !driver.findElements(lockNotification).isEmpty();
        // Keep implicit wait at 0: the caller (selectFirstNotLockedCddAlert) controls
        // restoring it to 5 s in its finally block, and leaving it at 0 keeps the
        // row scan / re-click fast on lock retries.
        return locked;
    }

    public boolean assertThatFirstAlertStatus(String status) {
        String firstStatus = firstRowStatus.getText();
        return (firstStatus.equals(status));
    }

    public void fillSearchMainCustomerIdField(String id) {
        mainCustomerId.clear();
        mainCustomerId.sendKeys(id);
    }

    public void iMaximiseLinkedToSection() {
        if (utils.isElementPresent(linkedToSection)) {
            linkedToSection.click();
            waits.waitForProcessingToFinish(processingTable);
        } else {
            System.out.println("Section unavailable");
        }
    }

    private String sanitizeIds(String raw) {
        if (raw == null) {
            return "";
        }
        String noBrackets = raw.replace("[", "").replace("]", "");
        return Arrays.stream(noBrackets.split(","))
                .map(String::trim)
                .filter(s -> !s.isEmpty())
                .collect(Collectors.joining(","));
    }

    public static List<Map<String, String>> buildNewToRejectSearchCriteria(String alertDomain, String dataSource) {
        List<Map<String, String>> criteria = new ArrayList<>();
        criteria.add(criteriaRow("Active/Inactive", "Active"));
        criteria.add(criteriaRow("Status", "New"));
        criteria.add(criteriaRow("Date From", "01/05/2009"));
        criteria.add(criteriaRow("Data Source", dataSource));
        criteria.add(criteriaRow("Type/Sub-Type", alertDomain));
        return criteria;
    }

    public static List<Map<String, String>> buildRejectSearchCriteriaByAlertId(String alertId) {
        List<Map<String, String>> criteria = new ArrayList<>();
        criteria.add(criteriaRow("Alert ID", alertId));
        return criteria;
    }

    public static List<Map<String, String>> buildNewToReleaseSearchCriteria(String alertDomain, String dataSource) {
        List<Map<String, String>> criteria = new ArrayList<>();
        criteria.add(criteriaRow("Active/Inactive", "Active"));
        criteria.add(criteriaRow("Status", "New"));
        criteria.add(criteriaRow("Date From", "01/05/2009"));
        criteria.add(criteriaRow("Data Source", dataSource));
        criteria.add(criteriaRow("Type/Sub-Type", alertDomain));
        return criteria;
    }

    public static com.netreveal.pages.AlertDetailsManualPage findUnlockedNewAlert(
            List<Map<String, String>> criteria, boolean fullReset, int iteration) {
        AllAlertsPage allAlerts = AllAlertsPage.initAllAlertsPage();
        if (fullReset) {
            allAlerts.applyViewClearAndReset("Watch List Manager");
        }
        SimpleSupport simpleSupport = new SimpleSupport();
        simpleSupport.setAllAlerts(criteria);
        allAlerts.fillWlmViewSearchCriteriaFaster(simpleSupport.getAllAlerts(), criteria);
        while (true) {
            allAlerts.clickSearch();
            log.info("  [{}] Search executed, selecting first not locked alert", iteration);
            allAlerts.selectFirstNotLockedCddAlert();
            com.netreveal.pages.AlertDetailsManualPage detailsPage =
                    com.netreveal.pages.AlertDetailsManualPage.initAlertDetailsManualPage();
            if (!detailsPage.isCfg80017ErrorPresent()) {
                return detailsPage;
            }
            log.warn("  [{}] CFG-80017 detected - alert is locked, retrying", iteration);
            detailsPage.comeBackToAllAlertsPage();
            allAlerts = AllAlertsPage.initAllAlertsPage();
        }
    }

    private static Map<String, String> criteriaRow(String field, String value) {
        Map<String, String> map = new HashMap<>();
        map.put("field", field);
        map.put("value", value);
        return map;
    }
}