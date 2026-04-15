package com.netreveal.pages.menuItems.groupWork;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.pages.alertDetailsPages.AlertDetailsWlmSwiftPage;
import com.netreveal.support.ScenarioDataContainer;
import com.netreveal.support.pages.AllAlerts;
import org.openqa.selenium.By;
import org.openqa.selenium.JavascriptExecutor;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.FindBys;
import org.openqa.selenium.support.ui.ExpectedConditions;

import java.util.*;
import java.util.concurrent.TimeUnit;
import java.util.stream.Collectors;

import static com.netreveal.support.ScenarioDataContainer.Property.*;

public class AllAlertsPage extends CommonNetRevealPage<AllAlertsPage> {

    @FindBy(id = "Search_spanicon")
    private WebElement searchButton;

    @FindBy(xpath = "//select[contains(@name,'DOMAIN')]")
    private WebElement typeSubTypeDropdown;

    @FindBy(xpath = "//select[contains(@id, 'AlertsSearch__SOURCE_SYSTEM')]")
    private WebElement alertSourceDropDown;

    @FindBy(xpath = "//select[contains(@id, 'AlertsSearch__ORGUNIT_ID')]")
    private WebElement organizationUnitDropdown;

    @FindBy(xpath = "//input[@name = 'SCENARIO']")
    private WebElement scenarioTextboxGeneric;

    @FindBy(xpath = "//input[@name = 'AT_MESSAGE_IDENTIFIER']")
    private WebElement messageIdTextBoxWlm;

    @FindBy(xpath = "//input[contains(@id, 'MessageIDSearch')]")
    private WebElement messageIdFilterTextBox;

    @FindBy(xpath = "//a[contains(@id, 'SupplementaryAttr')]")
    private WebElement supplementaryAttributesLabel;

    @FindBy(xpath = "//a[contains(@id, 'SupplementaryAttr') and img[contains(@src, 'plus')]]")
    private WebElement revealSuppAttrButton;

    @FindBy(xpath = "//a[contains(@id, 'LinkedTo')]")
    private WebElement linkedToLabel;

    @FindBy(xpath = "//span[contains(@id, 'ContextSwitch')][contains(text(), 'View:')]")
    private WebElement viewButton;

    @FindBy(xpath = "//a[contains(@id, 'Toolbar_Item_ContextSwitch_Alert0_dd_icon')]")
    private WebElement viewMenuClickPoint;

    @FindBy(xpath = "//span[a[@title = 'Select View'][@class = 'menuClickPoint']]")
    private WebElement showPossibleViewsButton;

    @FindBy(xpath = "//span[text() = 'Generic'][contains(@id, 'ContextSwitch')]")
    private WebElement genericViewButton;

    @FindBy(xpath = "//span[text() = 'Watch List Manager'][contains(@id, 'ContextSwitch')]")
    private WebElement watchListManagerViewButton;

    @FindBy(xpath = "//span[text() = 'CSS Watchlist Manager'][contains(@id, 'ContextSwitch')]")
    private WebElement cssWatchListManagerViewButton;

    @FindBy(xpath = "//span[text() = 'Watch List Manager Sanctions'][contains(@id, 'ContextSwitch')]")
    private WebElement sanctionsViewButton;

    @FindBy(xpath = "//span[text() = 'Watch List Manager Fraud'][contains(@id, 'ContextSwitch')]")
    private WebElement fraudViewButton;

    @FindBy(xpath = "//input[@name = 'CREATION_TIMESTAMP_FROM']")
    private WebElement createdBetweenFromTextbox;

    @FindBy(xpath = "//input[@name = 'ALERT_IDENTIFIER']")
    private WebElement alertIdTextBox;

    @FindBy(xpath = "//select[contains(@name,'ACTIVE')]")
    private WebElement activeInactiveDropdown;

    @FindBy(xpath = "//select[@name = 'STATUS_ID']")
    private WebElement statusDropDown;

    @FindBy(xpath = "//select[@name = 'AT_DATASOURCE_ID']")
    private WebElement dataSourceDropDownWlm;

    @FindBy(xpath = "//table[contains(@id,'interactiveListTable')]/tbody")
    private WebElement alertsTable;

    @FindBy(xpath = "//a[contains(@id,'interactiveListTable_previous')]")
    private WebElement previousPage;

    @FindBy(xpath = "//a[contains(@id,'interactiveListTable_next')]")
    private WebElement nextPage;

    @FindBy(xpath = "//a[not(contains(@class, 'disabledButton'))]//span[contains(@id,'CreateNewCaseLinkAlert')]//img")
    private WebElement linkToANewCaseButton;

    @FindBy(xpath = "//a[contains(@id,'CreateNewCaseLinkAlert')]/img")
    private WebElement linkToANewCaseDropdownArrow;

    @FindBy(xpath = "//a[contains(@id,'CreateNewCaseLinkAlert')][@title='AML']")
    private WebElement linkToANewCaseAmlOption;

    @FindBy(xpath = "//a[contains(@id,'CreateNewCaseLinkAlert')][contains(@title,'Banking')]")
    private WebElement linkToANewCaseAmlCorrespondentBankingOption;

    @FindBy(xpath = "//a[contains(@id,'CreateNewCaseLinkAlert')][contains(@title,'Activity')]")
    private WebElement linkToANewCaseAmlSuspiciousActivityOption;

    @FindBy(xpath = "//a[not(contains(@class, 'disabledButton'))]//span[contains(@id,'LinkToExistingCase')]//img")
    private WebElement linkToAnExistingCaseButton;

    @FindBy(xpath = "//a[not(contains(@class, 'disabledButton'))]//img[contains(@alt,"
            + "'Link selected alert(s) to the current case')]")
    private WebElement linkToTheCurrentCaseButton;

    @FindBy(xpath = "//span[contains(@id,'EIM__AlertsList_AddNote_Popup')]")
    private WebElement attachNewNoteButton;

    @FindBy(xpath = "//span[contains(@id,'EIM_MyAlert_Email')]")
    private WebElement sendEmailButton;

    @FindBy(xpath = "//span[contains(@id,'EIM_AlertSearchNotify')]")
    private WebElement sendNotificationButton;

    @FindBy(xpath = "//span[contains(@id,'EIM_CreateNewTask')]")
    private WebElement createNewTaskButton;

    @FindBy(xpath = "//span[contains(@id,'EIM_buttonSection_14_context_alertEIM_Toolbar_Item_1683')]")
    private WebElement myCasesButtonToolbar;

    @FindBy(xpath = "//span[contains(@id,'EIM_buttonSection_14_context_alertEIM_Toolbar_Item_1684')]")
    private WebElement createNewCaseButtonToolbar;

    @FindBy(xpath = "//span[contains(@id,'EIM_buttonSection_14_context_alertEIM_Toolbar_Item_1685')]")
    private WebElement myTasksButtonToolbar;

    @FindBy(xpath = "//span[contains(@id,'EIM_buttonSection_14_context_alertEIM_Toolbar_Item_1686')]")
    private WebElement createNewAlertButtonToolbar;

    @FindBy(xpath = "//span[contains(@id,'EIM_buttonSection_14_context_alertEIM_Toolbar_Item_1688')]")
    private WebElement myAlertsButtonToolbar;

    @FindBy(xpath = "//span[contains(@id,'EIM_buttonSection_14_context_alertEIM_Toolbar_Item_1690')]")
    private WebElement myNotificationsButtonToolbar;

    @FindBy(xpath = "//span[contains(@id,'AssignAlert')]")
    private WebElement assignButton;

    @FindBy(xpath = "//a[contains(@id,'interactiveListTable_next')][contains(@class,'disabled')]")
    private WebElement nextPageDisabled;

    @FindBy(xpath = "//a[contains(@id,'interactiveListTable_previous')][contains(@class,'disabled')]")
    private WebElement previousPageDisabled;

    @FindBy(xpath = "//input[@title = 'Alert Identifier']")
    private WebElement matchingAlertsAlertIdentifierFilter;

    @FindBy(xpath = "//td[contains(@class,'STATUS')][1]")
    private WebElement firstMatchingAlertsStatus;

    @FindBy(xpath = "//td[contains(@class,'ASSIGNED_TO')][1]")
    private WebElement firstMatchingAlertsAssignedTo;

    @FindBy(xpath = "//input[contains(@class, 'ui-widget') and contains(@title, 'Organization Unit')]")
    private WebElement orgUnitTextField;

    @FindBy(xpath = "//input[contains(@class, 'ui-widget') and contains(@title, 'Message ID')]")
    private WebElement messIdTextField;

    @FindBy(xpath = "//a[contains(@id, 'interactiveListTable')]/span[text()='+/- Columns']")
    private WebElement showHideColumnsButton;

    @FindBy(xpath = "//a[contains(@id, 'interactiveListTable')]/span[text()='Organization Unit']")
    private WebElement orgUnitButtonOnShowHideColumnsList;

    @FindBy(xpath = "//tr[1]/td[contains(@class,'ALERT_IDENTIFIER')]/a")
    private WebElement firstAlertIdentifierInAlertsTable;

    @FindBys(@FindBy(xpath = "//td[contains(@class,'ORGUNIT')]"))
    private List<WebElement> orgUnitValuesInAlertsTable;

    @FindBy(xpath = "//select[contains(@id, 'REASON_GROUP')]")
    private WebElement detectionChecksDropdown;

    @FindBy(xpath = "//div[contains(@id,'CheckReason')][contains(@class,'controllerElement')]")
    private WebElement checkReasonDropdown;

    @FindBy(xpath = "//input[@title = 'Status']")
    private WebElement matchesFilteringByStatusDropdown;

    @FindBy(xpath = "//td[contains(@class, 'MESSAGE_IDENTIFIER')]")
    private List<WebElement> matchingAlertsMsgIdentifiers;

    @FindBy(xpath = "//div[contains(@id, 'paginate')]//span//a[text()='1']")
    private WebElement matchingAlertsFirstPage;

    @FindBy(xpath = "//div[contains(text(),'Actions cannot be performed')]")
    private WebElement actionsCannotBePerformedWarring;

    @FindBy(xpath = "//td[contains(@class,'REASON_CONFIRMED_FLAG')][not(a)]")
    private WebElement reviewCompletedLabel;

    @FindBy(xpath = "//input[contains(@id, 'WLM_AlertsSearch_CreatedBetween__FROM')]")
    private WebElement dateInput;

    @FindBy(xpath = "(//td[contains(@class, 'AT_MESSAGE_ID')])[1]")
    private WebElement firstMessageId;

    @FindBy(xpath = "(//td[contains(@class, 'AT_MESSAGE_ID')])[2]")
    private WebElement secondMessageId;

    @FindBy(xpath = "(//td[contains(@class, 'AT_DATASOURCE_ID')])[1]")
    private WebElement firstDataSource;

    @FindBy(xpath = "(//td[contains(@class, 'AT_DATASOURCE_ID')])[2]")
    private WebElement secondDateSource;

    @FindBy(xpath = "(//td[contains(@class, 'DOMAIN_CODE')])[1]")
    private WebElement firstMessageType;

    @FindBy(xpath = "(//td[contains(@class, 'DOMAIN_CODE')])[2]")
    private WebElement secondMessageType;

    @FindBy(xpath = "//th[contains(@class, 'ALERT_IDENTIFIER')]")
    private WebElement ascDescAlertIdSorting;

    @FindBy(xpath = "//div[contains(text(), 'Alert Identifier')]/span")
    private WebElement alertIdSortingButton;

    @FindBy(xpath = "//div[contains(@class, 'dataTables_info')]")
    private WebElement alertsCountString;

    @FindBy(xpath = "//span[contains(@id, 'ContextSwitch_Alert400')]")
    private WebElement cssWatchlistManager;

    @FindBy(xpath = "//span[contains(@id, 'Item_ContextSwitch_Alert0')]")
    private WebElement viewScreenType;

    @FindBy(xpath = "//input[contains(@id, 'Search_AlertID_2')]")
    private WebElement cssIdField;

    @FindBy(xpath = "//a[contains(@id,'LinkedTo_Static_2')]")
    private WebElement linkedToSectionDivider;

    @FindBy(xpath = "//input[contains(@id, 'SubjectName')]")
    private WebElement cssSubjectName;

    @FindBy(xpath = "//input[contains(@id, 'Search_SubjectID_2')]")
    private WebElement cssSubjectIdField;

    public static AllAlertsPage initAllAlertsPage() {
        return new AllAlertsPage().get();
    }

    public void clickSearch() {
        searchButton.click();
    }

    public List<WebElement> getListOfAlertsSearchResults() {
        utils.waitForTableProcessingToFinish();
        waits.waitForElementVisibility(alertsTable);
        return alertsTable.findElements(By.xpath(".//tr"));
    }

    public boolean isAnyAlertDisplayed() {
        utils.waitForTableProcessingToFinish();
        waits.waitForElementVisibility(alertsTable);
        return utils.isElementPresent(By.xpath("//tr[1]/td[contains(@class, 'ALERT_IDENTIFIER')]/a"));
    }

    /**
     * Fills all alerts search fields.
     *
     * @param allAlerts data class for all alerts search fields
     */
    public void fillAllAlertsFields(AllAlerts allAlerts) {
        openSupplementaryAttributesSection();
        openLinkedToSection();
        waits.waitForElementVisibility(typeSubTypeDropdown);
        utils.selectElementByVisibleText(typeSubTypeDropdown, allAlerts.getTypeSubType());
        utils.selectElementByVisibleText(activeInactiveDropdown, allAlerts.getActiveInactive());
        utils.fillTextField(alertIdTextBox, allAlerts.getAlertId());
        utils.fillTextField(createdBetweenFromTextbox, allAlerts.getCreatedBetweenFrom());
        utils.selectElementByVisibleText(statusDropDown, allAlerts.getStatus());
        utils.selectElementByVisibleText(alertSourceDropDown, allAlerts.getAlertSource());
        utils.selectElementByVisibleText(organizationUnitDropdown, allAlerts.getOrganizationUnit());
        if (utils.isElementPresent(dataSourceDropDownWlm)) {
            utils.selectElementByVisibleText(dataSourceDropDownWlm, allAlerts.getDataSource());
            utils.fillTextField(messageIdTextBoxWlm, allAlerts.getMessageId());
            utils.fillTextField(messageIdFilterTextBox, allAlerts.getMessageIdFilter());
            utils.selectElementByVisibleText(detectionChecksDropdown, allAlerts.getDetectionCheck());
        }
        if (!allAlerts.getCheckReason().equals("")) {
            checkReasonDropdown.click();
            checkReasonDropdown.findElement(By.xpath("//div/ul/li[text()='" + allAlerts.getCheckReason() + "']"))
                    .click();
        }
    }

    private void openLinkedToSection() {
        waits.waitForElementVisibility(By.xpath("//a[contains(@id, 'Linked')]"));
        if (utils.isElementPresent(By.xpath("//a[contains(@id, 'Linked')][@title='Expand']"))) {
            linkedToLabel.click();
        }
    }

    private void openSupplementaryAttributesSection() {
        waits.waitForElementVisibility(By.xpath("//a[contains(@id, 'Supplementary')]"));
        if (utils.isElementPresent(By.xpath("//a[contains(@id, 'Supplementary')][@title='Expand']"))) {
            supplementaryAttributesLabel.click();
        }
    }

    public String getActualViewName() {
        waits.waitForElementVisibility(alertsTable);
        if (utils.isElementPresent(viewButton)) {
            return viewButton.getText();
        }
        return "View button not found";
    }

    /**
     * Available views:
     * Generic, Watch List Manager, Watch List Manager Sanctions, Watch List Manager Fraud
     */
    public void changeView(String viewName) {
        waits.waitForElementVisibility(alertsTable);
        if (utils.isElementPresent(viewButton) && !getActualViewName().equals("View: " + viewName)) {
            showPossibleViewsButton.click();
            switch (viewName) {
                case "Generic":
                    waits.waitForElementToBeClickableAndClick(genericViewButton);
                    utils.waitForTableProcessingToFinish();
                    break;
                case "Watch List Manager":
                    waits.waitForElementToBeClickableAndClick(watchListManagerViewButton);
                    utils.waitForTableProcessingToFinish();
                    break;
                case "CSS Watchlist Manager":
                    waits.waitForElementToBeClickableAndClick(cssWatchListManagerViewButton);
                    utils.waitForTableProcessingToFinish();
                    break;
                case "Watch List Manager Sanctions":
                    waits.waitForElementToBeClickableAndClick(sanctionsViewButton);
                    break;
                case "Watch List Manager Fraud":
                    waits.waitForElementToBeClickableAndClick(fraudViewButton);
                    break;
                case "CSS Watchlist manager":
                    waits.waitForElementToBeClickableAndClick(cssWatchlistManager);
                    utils.waitForTableProcessingToFinish();
                    break;
                default:
                    System.out.println("Available views: Generic, Watch List Manager, Watch List Manager Sanctions, "
                            + "Watch List Manager Fraud");
                    break;
            }
        }
    }

    /**
     * Available actions:
     * Link to a new Case, Link to an existing Case, Link to the current Case,
     * Add Note, Send Email, Send Notification, Create new Task
     */
    public boolean checkIfElementIsPresentInMatchingAlertsSection(String element) {
        boolean isPresent = false;
        switch (element) {
            case "Link to a new Case":
                isPresent = utils.isElementPresent(linkToANewCaseButton);
                break;
            case "Link to an existing Case":
                isPresent = utils.isElementPresent(linkToAnExistingCaseButton);
                break;
            case "Link to the current Case":
                isPresent = utils.isElementPresent(linkToTheCurrentCaseButton);
                break;
            case "Attach new Note":
                isPresent = utils.isElementPresent(attachNewNoteButton);
                break;
            case "Send Email":
                isPresent = utils.isElementPresent(sendEmailButton);
                break;
            case "Send Notification":
                isPresent = utils.isElementPresent(sendNotificationButton);
                break;
            case "Create new Task":
                isPresent = utils.isElementPresent(createNewTaskButton);
                break;
            case "Assign":
                isPresent = utils.isElementPresent(assignButton);
                break;
            default:
                System.out.println("Available actions: Link to a new Case, Link to an existing Case, "
                        + "Link to the current Case, Add Note, Send Email, Send Notification, Create new Task");
        }
        return isPresent;
    }

    /**
     * Available actions:
     * Link to a new Case, Link to an existing Case, Link to the current Case,
     * Add Note, Send Email, Send Notification, Create new Task, Assign
     */
    public void performMassActionInMatchingAlertsSection(String element) {
        switch (element) {
            case "Link to a new Case":
                waits.waitForElementToBeClickableAndClick(linkToANewCaseButton);
                break;
            case "Link to a new Case: AML":
                waits.waitForElementToBeClickableAndClick(linkToANewCaseDropdownArrow);
                waits.waitForElementToBeClickableAndClick(linkToANewCaseAmlOption);
                break;
            case "Link to a new Case: AML - Corresponding Banking":
                waits.waitForElementToBeClickableAndClick(linkToANewCaseDropdownArrow);
                waits.waitForElementToBeClickableAndClick(linkToANewCaseAmlCorrespondentBankingOption);
                break;
            case "Link to a new Case: AML - Suspicious Activity":
                waits.waitForElementToBeClickableAndClick(linkToANewCaseDropdownArrow);
                waits.waitForElementToBeClickableAndClick(linkToANewCaseAmlSuspiciousActivityOption);
                break;
            case "Link to an existing Case":
                waits.waitForElementToBeClickableAndClick(linkToAnExistingCaseButton);
                break;
            case "Link to the current Case":
                waits.waitForElementToBeClickableAndClick(linkToTheCurrentCaseButton);
                break;
            case "Attach new Note":
                waits.waitForElementToBeClickableAndClick(attachNewNoteButton);
                break;
            case "Send Email":
                waits.waitForElementToBeClickableAndClick(sendEmailButton);
                break;
            case "Send Notification":
                waits.waitForElementToBeClickableAndClick(sendNotificationButton);
                break;
            case "Create new Task":
                waits.waitForElementToBeClickableAndClick(createNewTaskButton);
                break;
            case "Assign":
                waits.waitForElementToBeClickableAndClick(assignButton);
                break;
            default:
                System.out.println("Available actions: Link to a new Case, Link to an existing Case, "
                        + "Link to the current Case, Add Note, Send Email, Send Notification, Create new Task, Assign");
        }
    }

    /**
     * Available actions:
     * My Cases, My Alerts, My Tasks, My Notifications, Create New Case, Create New Alert
     */
    public boolean checkIfElementIsPresentInToolbar(String element) {
        boolean isPresent = false;
        switch (element) {
            case "My Cases":
                isPresent = utils.isElementPresent(myCasesButtonToolbar);
                break;
            case "My Alerts":
                isPresent = utils.isElementPresent(myAlertsButtonToolbar);
                break;
            case "My Tasks":
                isPresent = utils.isElementPresent(myTasksButtonToolbar);
                break;
            case "My Notifications":
                isPresent = utils.isElementPresent(myNotificationsButtonToolbar);
                break;
            case "Create New Case":
                isPresent = utils.isElementPresent(createNewCaseButtonToolbar);
                break;
            case "Create New Alert":
                isPresent = utils.isElementPresent(createNewAlertButtonToolbar);
                break;
            default:
                System.out.println("Available actions: My Cases, My Alerts, My Tasks, My Notifications, "
                        + "Create New Case, Create New Alert");
        }
        return isPresent;
    }

    private String getAlertStatus() {
        return ".//td[contains(@class,'STATUS')]";
    }

    public void openUnlockedAlertWithoutOutcome() {
        utils.waitForTableProcessingToFinish();
        boolean found = false;
        while (!found) {
            findUnlockedAlertWithoutOutcome();
            waits.waitForElementVisibility(By.xpath("//h1[contains(text(), 'EIM: Alert')]"));
            if (utils.isElementPresent(By.xpath("//div[@class='warning']"))) {
                clickBackButton();
            } else {
                found = true;
            }
        }
    }

    private void findUnlockedAlertWithoutOutcome() {
        waits.waitForElementVisibility(alertsTable);
        List<WebElement> tableRows = alertsTable.findElements(By.xpath(".//tr"));
        for (int i = 0; i < tableRows.size(); i++) {
            if (isAlertUnlocked(tableRows.get(i))) {
                tableRows.get(i).findElement(By.xpath(".//td[3]/a")).click();
                if (!AlertDetailsWlmSwiftPage.initAlertDetailsWlmSwiftPage().isAnyOutcomeProvided()) {
                    break;
                } else {
                    clickBackButton();
                    utils.waitForTableProcessingToFinish();
                    tableRows = alertsTable.findElements(By.xpath(".//tr"));
                }
            }
            if (i == tableRows.size() - 1) {
                nextPage.click();
                utils.waitForTableProcessingToFinish();
                tableRows = alertsTable.findElements(By.xpath(".//tr"));
                i = 0;
            }
        }
    }

    public void openUnlockedAlertFromAllAlertsScreen() {
        utils.waitForTableProcessingToFinish();
        boolean found = false;
        int i = 0;
        while (!found) {
            findUnlockedAlert(i);
            waits.waitForElementVisibility(By.xpath("//h1[contains(text(), 'EIM:')]"));
            if (utils.isElementPresent(By.xpath("//div[@class='warning']"))
                    || utils.isElementPresent(actionsCannotBePerformedWarring)) {
                clickBackButton();
                i++;
            } else {
                found = true;
            }
        }
    }

    public void openUnlockedUnconfirmedAlertFromAllAlertsScreen() {
        utils.waitForTableProcessingToFinish();
        boolean found = false;
        int i = 0;
        while (!found) {
            findUnlockedAlert(i);
            waits.waitForElementVisibility(By.xpath("//h1[contains(text(), 'EIM:')]"));
            if (utils.isElementPresent(By.xpath("//div[@class='warning']"))
                    || utils.isElementPresent(actionsCannotBePerformedWarring)
                    || utils.isElementPresent(reviewCompletedLabel)) {
                clickBackButton();
                i++;
            } else {
                found = true;
            }
        }
    }

    public void clickOnTheFirstVisibleAlertIdentifierInMatchingAlertsSection() {
        utils.waitForTableProcessingToFinish();
        waits.waitForElementVisibility(alertsTable);
        ((JavascriptExecutor) driver).executeScript("arguments[0].scrollIntoView();", alertsTable);
        alertsTable.findElement(By.xpath(".//td[3]/a")).click();
    }

    private void findUnlockedAlert() {
        waits.waitForElementVisibility(alertsTable);
        List<WebElement> tableRows = alertsTable.findElements(By.xpath(".//tr"));
        for (int i = 0; i < tableRows.size(); i++) {
            if (isAlertUnlocked(tableRows.get(i))) {
                tableRows.get(i).findElement(By.xpath(".//td[3]/a")).click();
                break;
            }
            if (i == tableRows.size() - 1) {
                nextPage.click();
                utils.waitForTableProcessingToFinish();
                tableRows = alertsTable.findElements(By.xpath(".//tr"));
                i = 0;
            }
        }
    }

    private void findUnlockedAlert(int startPosition) {
        if (startPosition >= 20) {
            startPosition -= 20;
        }
        waits.waitForElementVisibility(alertsTable);
        List<WebElement> tableRows = alertsTable.findElements(By.xpath(".//tr"));
        for (int i = startPosition; i < tableRows.size(); i++) {
            if (isAlertUnlocked(tableRows.get(i))) {
                tableRows.get(i).findElement(By.xpath(".//td[3]/a")).click();
                break;
            }
            if (i == tableRows.size() - 1) {
                nextPage.click();
                utils.waitForTableProcessingToFinish();
                tableRows = alertsTable.findElements(By.xpath(".//tr"));
                i = 0;
            }
        }
    }

    public boolean canUserSeeAssignToMeActionLink() {
        waits.waitForElementVisibility(alertsTable);
        return utils.isElementPresent(By.xpath("//td//a[contains(text(),'Assign to')]"));
    }

    private boolean isAlertUnlocked(WebElement row) {
        return row.findElements(By.xpath(".//td[2]//img")).isEmpty();
    }

    private boolean isAlertChecked(int rowNum) {
        return utils.isElementPresent(By.xpath("//tr[" + rowNum + "][contains(@class,'DTTT_selected selected')]"));
    }

    private boolean assignToMeActionIsVisible(int rowNum) {
        return utils.isElementPresent(By.xpath("//tr[" + rowNum + "]/td[7]/a"));
    }

    private boolean isAlertAssignedToGivenAssignee(WebElement row, String assigneeName) {
        return row.findElement(By.xpath(".//td[7]")).getText().contains(assigneeName);
    }

    public void checkAlertsUnlockedNotAssignedToGivenAssignee(String assigneeName, int numberOfAlerts) {
        utils.waitForTableProcessingToFinish();
        scenarioDataContainer.putValue(numberOfAlertsUsed, Integer.toString(numberOfAlerts));
        for (int i = 0; i < numberOfAlerts; i++) {
            checkAlertUnlockedNotAssignedToGivenAssignee(assigneeName);
        }
    }

    public void checkAlertUnlockedNotAssignedToGivenAssignee(String assigneeName) {
        waits.waitForElementVisibility(alertsTable);
        List<WebElement> tableRows = alertsTable.findElements(By.xpath(".//tr"));
        for (int i = 0; i < tableRows.size(); i++) {
            if (isAlertUnlocked(tableRows.get(i)) & !isAlertAssignedToGivenAssignee(tableRows.get(i), assigneeName)
                    & !isAlertChecked(i + 1)) {
                tableRows.get(i).findElement(By.xpath(".//td[1]")).click();
                break;
            }
            if (i == tableRows.size() - 1) {
                nextPage.click();
                utils.waitForTableProcessingToFinish();
                tableRows = alertsTable.findElements(By.xpath(".//tr"));
                i = 0;
            }
        }
    }

    public void checkUnlockedAlert() {
        waits.waitForElementVisibility(alertsTable);
        List<WebElement> tableRows = alertsTable.findElements(By.xpath(".//tr"));
        for (int i = 0; i < tableRows.size(); i++) {
            if (isAlertUnlocked(tableRows.get(i)) & !isAlertChecked(i + 1)) {
                tableRows.get(i).findElement(By.xpath(".//td[1]")).click();
                break;
            }
            if (i == tableRows.size() - 1) {
                nextPage.click();
                utils.waitForTableProcessingToFinish();
                tableRows = alertsTable.findElements(By.xpath(".//tr"));
                i = 0;
            }
        }
    }

    public void checkUnlockedAlerts(int numberOfAlerts) {
        utils.waitForTableProcessingToFinish();
        scenarioDataContainer.putValue(numberOfAlertsUsed, Integer.toString(numberOfAlerts));
        for (int i = 0; i < numberOfAlerts; i++) {
            checkUnlockedAlert();
        }
    }

    public void saveCheckedAlertsId() throws Exception {
        int alerts = Integer.parseInt(scenarioDataContainer.getValue(numberOfAlertsUsed));
        List<WebElement> checkedRows = listOfCheckedRows();
        List<String> checkedAlertsIds = new LinkedList<>();
        Collections.reverse(checkedRows);
        while (alerts > 0) {
            for (WebElement checkedRow : checkedRows) {
                checkedAlertsIds.add(checkedRow.findElement(By.xpath(".//td[3]")).getText());
                alerts -= 1;
            }
            if (alerts > 0) {
                previousPage.click();
                utils.waitForTableProcessingToFinish();
                checkedRows = listOfCheckedRows();
                Collections.reverse(checkedRows);
            }
        }
        scenarioDataContainer.putValue(alertsIds, checkedAlertsIds);
    }

    private List<WebElement> listOfCheckedRows() {
        return driver.findElements(By.xpath("//tr[contains(@class,'DTTT_selected selected')]"));
    }

    public String getUserAssignedToAlert(String alertId) {
        waits.waitForElementVisibility(matchingAlertsAlertIdentifierFilter);
        utils.fillTextField(matchingAlertsAlertIdentifierFilter, alertId);
        utils.waitForTableProcessingToFinish();
        waits.waitForElementVisibility(firstMatchingAlertsAssignedTo, 30);
        return firstMatchingAlertsAssignedTo.getText();
    }

    public String getAssignedAlertStatus(String alertId) {
        waits.waitForElementVisibility(matchingAlertsAlertIdentifierFilter);
        utils.fillTextField(matchingAlertsAlertIdentifierFilter, alertId);
        utils.waitForTableProcessingToFinish();
        waits.waitForElementVisibility(firstMatchingAlertsStatus, 30);
        return firstMatchingAlertsStatus.getText();
    }

    private void findUnlockedAlertWithAssignToMe() {
        waits.waitForElementVisibility(alertsTable);
        List<WebElement> tableRows = alertsTable.findElements(By.xpath(".//tr"));
        for (int i = 0; i < tableRows.size(); i++) {
            if (isAlertUnlocked(tableRows.get(i)) && assignToMeActionIsVisible(i)) {
                alertsTable.findElement(By.xpath(".//tr[" + i + "]/td[7]/a")).click();
                break;
            }
            if (i == tableRows.size() - 1) {
                nextPage.click();
                utils.waitForTableProcessingToFinish();
                tableRows = alertsTable.findElements(By.xpath(".//tr"));
                i = 0;
            }
        }
    }

    public void assignAnAlertToMe() {
        utils.waitForTableProcessingToFinish();
        findUnlockedAlertWithAssignToMe();
    }

    public boolean isAnyAlertWithGivenStatusPresent(String status) {
        waits.waitForElementVisibility(alertsTable);
        boolean isPresent = true;
        while (driver.findElements(By.xpath("//td[contains(text(),'" + status + "')]")).isEmpty()) {
            if (!utils.isElementPresent(nextPageDisabled)) {
                nextPage.click();
                utils.waitForTableProcessingToFinish();
            } else {
                isPresent = false;
                break;
            }
        }
        return isPresent;
    }

    public void searchForAnAlertByAlreadyStoredId() throws Exception {
        waits.waitForElementVisibility(typeSubTypeDropdown);
        alertIdTextBox.sendKeys(ScenarioDataContainer.getInstance().getValue(alertId));
        utils.selectElementByVisibleText(activeInactiveDropdown, "");
        utils.selectElementByVisibleText(typeSubTypeDropdown, "");
        utils.selectElementByVisibleText(alertSourceDropDown, "");
        searchButton.click();
    }

    public String getWarningMessageText() {
        utils.waitForTableProcessingToFinish();
        waits.waitForElementVisibility(getWarning(), 30);
        return getWarning().getText();
    }

    public void chooseElementFromOrgUnit(String value) {
        utils.selectElementByVisibleText(organizationUnitDropdown, value);
    }

    public int getNumberOfElementsFromOrgUnitDropdown() {
        return utils.getNumberOfDropdownElements(organizationUnitDropdown);
    }

    public void locateOrgUnitDropdown() {
        if (utils.isElementPresent(revealSuppAttrButton)) {
            revealSuppAttrButton.click();
        }
        waits.waitForElementToBeClickable(organizationUnitDropdown);
    }

    public void filterAlertsByMessId(String messId) {
        utils.filterSearchResults(messIdTextField, messId);
    }

    public void showOrgUnitColumn() {
        if (!utils.isElementPresent(orgUnitTextField)) {
            waits.waitForElementToBeClickableAndClick(showHideColumnsButton);
            waits.waitForElementToBeClickableAndClick(orgUnitButtonOnShowHideColumnsList);
            utils.waitForTableProcessingToFinish();
        }
    }

    public void rememberedAlertsCount() {
        waitProcessingToFinish();
        String alertsCount = alertsCountString.getText();
        scenarioDataContainer.putValue(alertsSiteCount, alertsCount);
    }

    public boolean checkAlertsCount() throws Exception {
        waitProcessingToFinish();
        String alertsCount = scenarioDataContainer.getValue(alertsSiteCount);
        return alertsCount != alertsCountString.getText();
    }

    public void filterAlertsByOrgUnit(String orgUnit) {
        utils.filterSearchResults(orgUnitTextField, orgUnit);
    }

    private boolean doAlertsOnCurrentPageContainGivenOrgUnit(String orgUnit) {
        return orgUnitValuesInAlertsTable.stream().map(WebElement::getText)
                .allMatch(currentOrgUnit -> currentOrgUnit.contains(orgUnit));
    }

    public boolean doAllAlertsContainGivenOrgUnit(String orgUnit) {
        boolean orgUnitsMatch = false;
        waits.waitForElementVisibility(alertsTable);
        utils.waitForTableProcessingToFinish();
        while (utils.isElementPresent(firstAlertIdentifierInAlertsTable)) {
            if (!doAlertsOnCurrentPageContainGivenOrgUnit(orgUnit)) {
                break;
            }
            if (!utils.isElementPresent(nextPageDisabled)) {
                nextPage.click();
                utils.waitForTableProcessingToFinish();
            } else {
                orgUnitsMatch = true;
                break;
            }
        }
        return orgUnitsMatch;
    }

    public List<String> getAllMatchingAlertsDetectionChecks() {
        utils.waitForTableProcessingToFinish();
        return alertsTable.findElements(By.xpath(".//td[contains(@class, 'CHECK_NAME')]"))
                .stream().map(WebElement::getText).collect(Collectors.toList());
    }

    public List<String> getAllMatchingAlertsCheckReasons() {
        utils.waitForTableProcessingToFinish();
        return alertsTable.findElements(By.xpath(".//td[contains(@class, 'FIRST_REASON')]"))
                .stream().map(WebElement::getText).collect(Collectors.toList());
    }

    public List<String> getAllMatchingAlertsStatuses() {
        utils.waitForTableProcessingToFinish();
        return alertsTable.findElements(By.xpath(".//td[contains(@class, 'STATUS_CODE')]"))
                .stream().map(WebElement::getText).collect(Collectors.toList());
    }

    public boolean isAnyAlertWithGivenDetectionCheckPresent(String detectionCheck) {
        boolean found = true;
        waits.waitForElementInvisibility(alertsTable);
        while (driver.findElements(By.xpath("//td[contains(@class, 'CHECK_NAME')][contains(text(),'" + detectionCheck
                + "')]")).isEmpty()) {
            utils.waitForTableProcessingToFinish();
            if (!utils.isElementPresent(nextPageDisabled)) {
                nextPage.click();
            } else {
                found = false;
                break;
            }
        }
        return found;
    }

    public List<String> getTypeSubtypeOptions() {
        openSupplementaryAttributesSection();
        waits.waitForElementVisibility(typeSubTypeDropdown);
        return utils.getDropdownOptionsAsStrings(typeSubTypeDropdown, (option) -> !option.isEmpty());
    }

    public List<String> getOrganizationUnitDropdownOptions() {
        openSupplementaryAttributesSection();
        waits.waitForElementVisibility(organizationUnitDropdown);
        return utils.getDropdownOptionsAsStrings(organizationUnitDropdown, (option) -> !option.isEmpty());
    }

    public List<String> getDetectionChecksDropdownOptions() {
        openSupplementaryAttributesSection();
        waits.waitForElementVisibility(detectionChecksDropdown);
        return utils.getDropdownOptionsAsStrings(detectionChecksDropdown, (option) -> !option.isEmpty());
    }

    public List<String> getDataSourceDropdownOptions() {
        openSupplementaryAttributesSection();
        waits.waitForElementVisibility(dataSourceDropDownWlm);
        return utils.getDropdownOptionsAsStrings(dataSourceDropDownWlm, (option) -> !option.isEmpty());
    }

    public void saveFirstAlertIdFromMatchingAlertsTable() {
        waits.waitForElementVisibility(firstAlertIdentifierInAlertsTable);
        scenarioDataContainer.putValue(alertId, firstAlertIdentifierInAlertsTable.getText());
    }

    public void openAlertInRow(int rowNumber) {
        waits.waitForElementVisibility(alertsTable);
        waits.waitForElementToBeClickableAndClick(alertsTable.findElement(By.xpath(".//tr[" + rowNumber
                + "]//td[3]/a")));
    }

    public List<String> getDropdownOptions(String dropdown) {
        openSupplementaryAttributesSection();
        switch (dropdown.toLowerCase()) {
            case "status":
                waits.waitForElementVisibility(statusDropDown);
                return utils.getDropdownOptionsAsStrings(statusDropDown, (option) -> !option.isEmpty());
            case "active/inactive":
                waits.waitForElementVisibility(activeInactiveDropdown);
                return utils.getDropdownOptionsAsStrings(activeInactiveDropdown, (option) -> !option.isEmpty());
            case "organization unit":
            case "organisation unit":
                waits.waitForElementVisibility(organizationUnitDropdown);
                return utils.getDropdownOptionsAsStrings(organizationUnitDropdown, (option) -> !option.isEmpty());
            case "type/sub-type":
            case "type/subtype":
                waits.waitForElementVisibility(typeSubTypeDropdown);
                return utils.getDropdownOptionsAsStrings(typeSubTypeDropdown, (option) -> !option.isEmpty());
            case "status filtering column":
                utils.waitForTableProcessingToFinish();
                By filteringStatusDropdownExpander = By.xpath("//input[@title = 'Status']/parent::span/button/span[1]");
                waits.waitForElementToBeClickableAndClick(filteringStatusDropdownExpander);
                By xpath = By.xpath("//input[@title = 'Status']/parent::span/ul/li/a");
                List<WebElement> webElements = driver.findElements(xpath);
                return webElements.stream().map(WebElement::getText).collect(Collectors.toList());
            default:
                System.out.println("\n");
                System.out.println("\n");
                System.out.println(
                        "[ERROR getDropdownOptions()] "
                                + "Incorrect dropdown or dropdown is not supported yet in the switch case statement");
                return null;
        }
    }

    public void openFirstAlert() {
        utils.waitForTableProcessingToFinish();
        alertsTable.findElement(By.xpath("(//a[contains(@title,'Alert Identifier')])[1]")).click();
        waits.waitForElementVisibility(By.xpath("//h1[contains(text(), 'EIM:')]"));
    }

    public List<String> getMatchingAlertsMsgIds() {
        List<String> msgIds = new LinkedList<>();
        waits.waitForElementVisibility(firstAlertIdentifierInAlertsTable);
        msgIds.addAll(utils.getListOfWebElementText(matchingAlertsMsgIdentifiers));
        while (utils.isButtonEnabledAndDisplayed(nextPage)) {
            waits.waitForElementToBeClickableAndClick(nextPage);
            utils.waitForTableProcessingToFinish();
            waits.waitForElementVisibility(firstAlertIdentifierInAlertsTable);
            msgIds.addAll(utils.getListOfWebElementText(matchingAlertsMsgIdentifiers));
        }
        if (utils.isButtonEnabledAndDisplayed(matchingAlertsFirstPage)) {
            waits.waitForElementToBeClickableAndClick(matchingAlertsFirstPage);
        }
        return msgIds;
    }

    public void sortResults(String field, String filteringDirection) {
        String changeSortOrderPath = "//th[contains(@aria-label,'" + field + "')]/div/span";
        String filteringDirectionInHtml = "";
        if (filteringDirection.toLowerCase().contains("asc")) {
            filteringDirectionInHtml = "n";
        } else if (filteringDirection.toLowerCase().contains("desc")) {
            filteringDirectionInHtml = "s";
        }
        String correctSortPath = "//th[contains(@aria-label,'" + field + "')]/div"
                + "/span[contains(@class,'DataTables_sort_icon')]"
                + "[contains(@class,'-1-" + filteringDirectionInHtml + "')]";
        utils.waitForTableProcessingToFinish();
        while (!utils.isElementPresent(By.xpath(correctSortPath))) {
            waits.waitForElementToBeClickableAndClick(By.xpath(changeSortOrderPath));
            utils.waitForTableProcessingToFinish();
        }
    }

    public boolean checkMultipleSearchResults() {
        driver.manage().timeouts().implicitlyWait(3, TimeUnit.SECONDS);
        List<WebElement> alertCount = driver.findElements(By.xpath("//tbody/tr[contains(@role, 'row')]"));
        int visibleAlerts = alertCount.size();
        return (visibleAlerts >= 2);
    }

    public boolean compareAlertAtribute() {
        boolean descent = ascDescAlertIdSorting.getAttribute("class").contains("sorting_desc");
        String messageId1 = firstMessageId.getText();
        String messageId2 = secondMessageId.getText();
        String messageType1 = firstMessageType.getText();
        String messageType2 = secondMessageType.getText();
        String dataSource1 = firstDataSource.getText();
        String dataSource2 = secondDateSource.getText();
        if (descent == false) {
            alertIdSortingButton.click();
        }
        return (messageId1 == messageId2 || messageType1 == messageType2 || dataSource1 == dataSource2);
    }

    public int countInitSearchResults() {
        List<WebElement> alertResults =
                driver.findElements(By.xpath("//table[contains(@id, 'WLM_AlertsSearchResults_interactive')]/tbody/tr"));
        int initAlertResultCount = alertResults.size();
        return initAlertResultCount;
    }

    public boolean countElementsWithID(String id) throws Exception {
        driver.manage().timeouts().implicitlyWait(3, TimeUnit.SECONDS);
        waits.waitForElementToBeClickableAndClick(messageIdFilterTextBox);
        messageIdFilterTextBox.clear();
        messageIdFilterTextBox.sendKeys(id);
        List<WebElement> elementWithId = driver.findElements(By.xpath("//td[contains(text(),'" + id + "')]"));
        int afterMessageAlertsCount = elementWithId.size();
        int beforeMessageAlertsCount =
                Integer.parseInt(ScenarioDataContainer.getInstance().getValue(initialAlertsCount));
        return (beforeMessageAlertsCount - afterMessageAlertsCount >= 2);
    }

    public void countAlertsBeforeMsg(String id) {
        driver.manage().timeouts().implicitlyWait(3, TimeUnit.SECONDS);
        waits.waitForElementToBeClickableAndClick(messageIdFilterTextBox);
        messageIdFilterTextBox.clear();
        messageIdFilterTextBox.sendKeys(id);
        List<WebElement> alertsCount = driver.findElements(By.xpath("//tbody/tr[contains(@role, 'row')]"));
        scenarioDataContainer.putValue(initialAlertsCount, alertsCount.size());
    }

    public void switchToCssWatchlistManagerView() {
        wait.until(ExpectedConditions.elementToBeClickable(By
                .xpath("//span[contains(@id, 'Item_ContextSwitch_Alert0')]")));
        if (!viewScreenType.getText().equals("View:CSS Watchlist Manager")) {
            driver.manage().timeouts().implicitlyWait(2, TimeUnit.SECONDS);
            waits.waitForElementToBeClickableAndClick(viewMenuClickPoint);
            waits.waitForElementToBeClickableAndClick(cssWatchlistManager);
        }
    }

    public void searchCssAlertWithCustomerName(String customerName) {
        waits.waitForElementToBeClickableAndClick(linkedToSectionDivider);
        waits.waitForElementToBeClickableAndClick(cssSubjectName);
        cssSubjectName.clear();
        utils.fillTextField(createdBetweenFromTextbox, "01/01/2018");
        utils.fillTextField(cssSubjectName, customerName);
        searchButton.click();
    }

    public void searchCssAlertWithCustomerId(String customerId) {
        waits.waitForElementToBeClickableAndClick(linkedToSectionDivider);
        waits.waitForElementToBeClickable(cssSubjectIdField);
        cssSubjectIdField.clear();
        utils.fillTextField(createdBetweenFromTextbox, "01/01/2018");
        utils.fillTextField(cssSubjectIdField, customerId);
        searchButton.click();
    }
}