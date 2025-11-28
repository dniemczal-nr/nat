package com.netreveal.pages.alertDetailsPages;

import com.netreveal.pages.menuItems.backOffice.CustomersPage;
import org.apache.commons.lang.NotImplementedException;
import org.openqa.selenium.By;
import org.openqa.selenium.InvalidArgumentException;
import org.openqa.selenium.JavascriptExecutor;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.*;

import static com.util.Config.getCurrentIterationNumber;
import static com.util.Config.getIsCurrentIterationDelta;

public class AlertDetailsAmlPage extends AlertDetailsPage<AlertDetailsAmlPage> {

    @FindBy(xpath = "//input[contains(@id,'Account')]")
    private WebElement accountIdFilter;

    @FindBy(xpath = "//span[contains(@id,'Notes')][contains(@id,'AddNote')]")
    private WebElement addNoteIcon;

    @FindBy(xpath = "//textarea[contains(@id,'Note')][contains(@id,'AddNote')]")
    private WebElement addNotePopupText;

    @FindBy(xpath = "//a[contains(@id,'AML__SMAlertManagement')][contains(@id,'tab')]")
    private WebElement alertManagementTab;

    @FindBy(xpath = "//span[contains(@class, 'fieldspan')][contains(@class, 'Identifier')]")
    private WebElement alertsId;

    @FindBy(xpath = "//span[contains(@class, 'fieldspan')][contains(@class, 'Status')]")
    private WebElement alertsStatus;

    @FindBy(xpath = "//table[contains(@id, 'AMLOpenForCust')]")
    private WebElement amlAlertsTabTable;

    @FindBy(xpath = "//span[contains(@class, 'fieldspan')][contains(@class, 'AssignedTo')]")
    private WebElement assignedTo;

    @FindBy(xpath = "//span[contains(@class,'fieldspan')][contains(@class,'CaseName')]")
    private WebElement caseName;

    @FindBy(xpath = "//input[@name='DUE_DATE')]")
    private WebElement dueDate;

    @FindBy(xpath = "//tr[1]/td[contains(@class,'ACCOUNT_SOURCE_REF_ID')]")
    private WebElement firstMatchingAccountId;

    @FindBy(xpath = "//tr[1]/td[contains(@class,'REASON_GROUP')]")
    private WebElement firstMatchingScenarioGroup;

    @FindBy(xpath = "//table[contains(@id,'ContributingTransactions')]//td[contains(@class,'check')]/label")
    private WebElement firstMatchingContributingTransactionsCheckbox;

    @FindBy(xpath = "//tr[1]/td[contains(@class,'TRANSACTIONS')]//a")
    private WebElement firstMatchingContributingTransactionsView;

    @FindBy(xpath = "//tr[1]/td[contains(@class,'SOURCE_TXN_NUM') or contains(@class,'TXN_ID')]")
    private WebElement firstMatchingIdFromContributingTransactions;

    @FindBy(xpath = "//tr[1]/td[contains(@class,'LINK_TYPE')]")
    private WebElement firstMatchingLinkedAsFromContributingTransactions;

    @FindBy(xpath = "//tr[1]/td[contains(@class,'REASON_NAME')]")
    private WebElement firstMatchingScenarioName;

    @FindBy(xpath = "//tr[1]/td[contains(@class,'REASON_DESCRIPTION')]")
    private WebElement firstMatchingReason;

    @FindBy(xpath = "//tr[1]/td[contains(@class,'DATASOURCE_RECORD_ID')]")
    private WebElement firstMatchingTransactionId;

    @FindBy(xpath = "//tr[1]/td[contains(@class,'REASON_TIME_PERIOD')]")
    private WebElement firstMatchingTimePeriod;

    @FindBy(xpath = "//tr[1]/td[contains(@class,'UNLINK_IMG_SRC_IMG')]")
    private WebElement firstMatchingUnlinkFromContributingTransactions;

    @FindBy(xpath = "//input[contains(@id,'CustomerTransListPersonal_tranID')]")
    private WebElement idFilterInput;

    @FindBy(xpath = "//span[contains(@id,'LinkTransactionsToCurrentAlert')]")
    private WebElement linkTransactionsToCurrentAlert;

    @FindBy(xpath = "//a[contains(@id, 'Notes')][contains(@id, 'tab')]")
    private WebElement notesTab;

    @FindBy(xpath = "//table[contains(@id,'Notes')]//tbody")
    private WebElement notesTable;

    @FindBy(xpath = "//span[contains(@class, 'OrgUnit') and not(label)]")
    private WebElement orgUnitValue;

    @FindBy(xpath = "//a[contains(@id,'PeopleAndDates')]")
    private WebElement peopleAndDatesDivider;

    @FindBy(xpath = "//span[contains(@id,'Note')][text()='Save']")
    private WebElement saveNoteButton;

    @FindBy(xpath = "//input[contains(@id,'ScenarioName')]")
    private WebElement scenarioNameFilter;

    @FindBy(id = "EIM_AssembleViewAlertInformationEIM_AlertDetailsAssembleViewCaseInformation_Work10")
    private WebElement tasksButton;

    @FindBy(xpath = "//input[contains(@id, 'TimePeriod')]")
    private WebElement timePeriodFilter;

    @FindBy(xpath = "//input[contains(@id, 'AlertDetDetailsReasonText')]")
    private WebElement reasonFilter;

    @FindBy(xpath = "//input[contains(@id, 'AlertDetDetailsReasonGroup')]")
    private WebElement scenarioGroupFilter;

    @FindBy(xpath = "//input[contains(@id, 'AlertDetDetailsRecordID')]")
    private WebElement transactionIdFilter;

    @FindBy(id = "EIM_buttonSection_14_AlertsEIM_Toolbar_Item_1684_button20")
    private WebElement toolbarCreateNewCaseButton;

    @FindBy(id = "EIM_buttonSection_14_AlertsEIM_Toolbar_Item_1683_button50_spanicon")
    private WebElement toolbarMyCases;

    @FindBy(xpath = "//img[contains(@id,'Unlink')]")
    private WebElement unlinkTransactionFromAlertIcon;

    @FindBy(xpath = "//a[contains(@id,'AddNote')]//img")
    private WebElement addNoteButton;

    @FindBy(xpath = "//a[contains(@id,'Notif')]//img")
    private WebElement sendNotificationButton;

    @FindBy(xpath = "//a[contains(@id,'Email')]//img")
    private WebElement sendEmailButton;

    @FindBy(xpath = "//a[contains(@id,'NewTask')]//img")
    private WebElement createNewTaskButton;

    @FindBy(xpath = "//a[contains(@id,'CreateNewCase')]/span/img")
    private WebElement linkAlertToNewCaseButton;

    @FindBy(xpath = "//a[contains(@id,'LinkRelatedAlertToCurrentCase')]//img")
    private WebElement linkAlertToCurrentCaseButton;

    @FindBy(xpath = "//a[contains(@id,'LinkToExistingCase')]//img")
    private WebElement linkAlertToExistingCaseButton;

    @FindBy(xpath = "//a[contains(@id,'Assign')]/span/img")
    private WebElement assignButton;

    @FindBy(xpath = "//a[contains(@id,'KeyActions')]/span/img")
    private WebElement keyActionsButton;

    @FindBy(xpath = "//a[contains(@id,'LinkAccToCurrentCase')]//img")
    private WebElement linkAccountToCurrentCaseButton;

    @FindBy(xpath = "//a[contains(@id,'LinkAccToCurrentAlert')]//img")
    private WebElement linkAccountToCurrentAlertButton;

    @FindBy(xpath = "//a[contains(@id,'NewCase')]/span/img")
    private WebElement createCaseOnTransactionButton;

    @FindBy(xpath = "//a[contains(@title,'current case')]//img")
    private WebElement linkTransactionToCurrentCaseButton;

    @FindBy(xpath = "//a[contains(@title,'existing case')]//img")
    private WebElement linkTransactionToExistingCaseButton;

    @FindBy(xpath = "//a[contains(@id,'NewAlert')]/span/img")
    private WebElement createAlertOnTransactionButton;

    @FindBy(xpath = "//table[contains(@id,'AlertDetectionDetails')]//td")
    private WebElement checkTableBody;

    @FindBy(xpath = "//a[contains(@id,'CurrentAlert')]//img")
    private WebElement linkTransactionToCurrentAlertButton;

    @FindBy(xpath = "//span[contains(@id,'AddNote_Save')]")
    private WebElement saveButtonInAddNotePopupWindow;

    @FindBy(xpath = "//span[contains(@id,'AddNote_Cancel')]")
    private WebElement cancelButtonInAddNotePopupWindow;

    @FindBy(xpath = "//span[contains(@id,'AllMatchesOutcome_Save')]")
    private WebElement saveButtonInFalsePositivePopupWindow;

    @FindBy(xpath = "//span[contains(@id,'AllMatchesOutcome_Cancel')]")
    private WebElement cancelButtonInFalsePositivePopupWindow;

    @FindBy(xpath = "//span[contains(@id,'SMAlertUpdate')]")
    private WebElement saveButtonUnderAlertManagementTab;

    @FindBy(xpath = "//div[contains(@id,'Invest_Comment')]//span[contains(@id,'Save')]")
    private WebElement saveButtonInInvestCommentSection;

    private static final String messagePrefix = getCurrentIterationNumber() + "_";

    public static AlertDetailsAmlPage initAlertDetailsAmlPage() {
        return new AlertDetailsAmlPage().get();
    }

    public String getFirstMatchingTimePeriod() {
        return firstMatchingTimePeriod.getText();
    }

    public String getFirstMatchingScenarioName() {
        return firstMatchingScenarioName.getText();
    }

    public String getFirstMatchingAccountId() {
        return firstMatchingAccountId.getText();
    }

    public String getFirstMatchingScenarioGroup() {
        return firstMatchingScenarioGroup.getText();
    }

    public String getFirstMatchingReason() {
        return firstMatchingReason.getText();
    }

    public String getFirstMatchingTransactionId() {
        return firstMatchingTransactionId.getText();
    }

    public Object getElementWithAttentionToPrefix(String entityId) {
        if (getIsCurrentIterationDelta()) {
            entityId = messagePrefix + entityId;
        }
        return entityId;
    }

    public boolean isTableContainingText(String expectedText) {
        waits.waitForElementToBeClickable(checkTableBody);
        return checkTableBody.getText().contains(expectedText);
    }

    public void alertScoreTabInsertFilterCriteria(String timePeriod, String scenarioName, String accountId) {
        accountId = getElementWithAttentionToPrefix(accountId).toString();
        waits.waitForElementVisibility(timePeriodFilter);
        timePeriodFilter.clear();
        timePeriodFilter.sendKeys(timePeriod);
        utils.waitForTableProcessingToFinish();
        scenarioNameFilter.clear();
        scenarioNameFilter.sendKeys(scenarioName);
        utils.waitForTableProcessingToFinish();
        accountIdFilter.clear();
        accountIdFilter.sendKeys(accountId);
        utils.waitForTableProcessingToFinish();
    }

    /**
     * @param scenarioName
     * @param accountId
     * @param transactionId
     * @param scenarioGroup
     */
    public void alertScoreTabInsertReasonFilterCriteria(String scenarioName, String accountId, String transactionId,
                                                        String scenarioGroup) {
        waits.waitForElementVisibility(scenarioNameFilter);
        if (!scenarioName.isEmpty()) {
            scenarioNameFilter.clear();
            scenarioNameFilter.sendKeys(scenarioName);
            utils.waitForTableProcessingToFinish();
        }
        if (!accountId.isEmpty()) {
            accountIdFilter.clear();
            accountIdFilter.sendKeys(getElementWithAttentionToPrefix(accountId).toString());
            utils.waitForTableProcessingToFinish();
        }
        if (!scenarioGroup.isEmpty()) {
            scenarioGroupFilter.clear();
            scenarioGroupFilter.sendKeys(scenarioGroup);
            utils.waitForTableProcessingToFinish();
        }
        if (!transactionId.isEmpty()) {
            transactionIdFilter.clear();
            transactionIdFilter.sendKeys(getElementWithAttentionToPrefix(transactionId).toString());
            utils.waitForTableProcessingToFinish();
        }
    }

    public boolean checkFirstMatchingReason(String reason) {
        String[] listOfReasons = reason.split(";");
        for (String singleValue : listOfReasons) {
            if (!firstMatchingReason.getText().contains(singleValue)) {
                return false;
            }
        }
        return true;
    }

    public void clickOnTheFirstContributingTransactionsView() {
        waits.waitForElementToBeClickableAndClick(firstMatchingContributingTransactionsView);
    }

    public String getFirstMatchingIdFromContributingTransactions() {
        waits.waitForElementInvisibility(getProcessing());
        waits.waitForElementVisibility(firstMatchingIdFromContributingTransactions);
        return firstMatchingIdFromContributingTransactions.getText();
    }

    public String getFirstMatchingLinkedAsFromContributingTransactions() {
        waits.waitForElementInvisibility(getProcessing());
        waits.waitForElementVisibility(firstMatchingLinkedAsFromContributingTransactions);
        return firstMatchingLinkedAsFromContributingTransactions.getText();
    }

    public String getFirstMatchingUnlinkFromContributingTransactions() {
        waits.waitForElementInvisibility(getProcessing());
        waits.waitForElementVisibility(firstMatchingUnlinkFromContributingTransactions);
        return firstMatchingUnlinkFromContributingTransactions.getText();
    }

    public void clickFirstMatchingContributingTransactionsCheckbox() {
        ((JavascriptExecutor) driver)
                .executeScript("arguments[0].scrollIntoView();", firstMatchingContributingTransactionsCheckbox);
        waits.waitForElementToBeClickableAndClick(firstMatchingContributingTransactionsCheckbox);
    }

    public void clickLinkTransactionsToCurrentAlert() {
        waits.waitForElementVisibility(firstMatchingIdFromContributingTransactions);
        if (linkTransactionsToCurrentAlert.isDisplayed()) {
            linkTransactionsToCurrentAlert.click();
        }
    }

    public void clickUnlinkTransactionFromAlertIcon() {
        waits.waitForElementToBeClickableAndClick(unlinkTransactionFromAlertIcon);
    }

    private void openPeopleAndDatesSection() {
        if (utils.isElementPresent(By.xpath("//a[contains(@id,'AML__PeopleAndDates_RO')]"
                + "//img[contains(@src, 'plus')]"))) {
            peopleAndDatesDivider.click();
        }
    }

    @Override
    public boolean isButtonOnToolbarVisible(String buttonName) {
        boolean isVisible;
        switch (buttonName) {
            case "Create New Case button":
                isVisible = utils.isElementPresent(toolbarCreateNewCaseButton);
                break;
            case "My Cases button":
                isVisible = utils.isElementPresent(toolbarMyCases);
                break;
            default:
                System.out.println("Toolbar button not found");
                throw new IllegalArgumentException();
        }
        return isVisible;
    }

    @Override
    public void addNote(String note) {
        addNoteIcon.click();
        waits.waitForElementVisibility(addNotePopupText);
        addNotePopupText.sendKeys(note);
        saveNoteButton.click();
    }

    @Override
    public String getAlertsId() {
        openTab("Alert Management");
        waits.waitForElementVisibility(alertsId);
        return alertsId.getText();
    }

    @Override
    public void openAlertsCase() {
        openTab("Alert Management");
        waits.waitForElementVisibility(alertsId);
        if (utils.isElementPresent(caseName)) {
            caseName.click();
        }
    }

    @Override
    public void pickWatchlistEntry(int rowNumber) {
    }

    @Override
    public void setOutcome(String outcome, String comment) {
    }

    @Override
    public String getCompleteSwiftMessage() {
        return null;
    }

    @Override
    public String getAlertsStatus() {
        openTab("Alert Management");
        waits.waitForElementVisibility(alertsStatus);
        return alertsStatus.getText();
    }

    @Override
    public String getAssignedToValue() {
        openTab("Alert Management");
        waits.waitForElementVisibility(alertsId);
        openPeopleAndDatesSection();
        waits.waitForElementVisibility(assignedTo);
        return assignedTo.getText();
    }

    @Override
    public String getOutcome(int rowNumber) {
        return null;
    }

    public String getDueDate() {
        openTab("Alert Management");
        waits.waitForElementVisibility(dueDate);
        return dueDate.getText();
    }

    @Override
    public void maximizeSection(String section) {
        switch (section) {
            case "Key Action Section":
                utils.maximiseSection(getKeyActionsSection());
                break;
            default:
                throw new InvalidArgumentException("Can't find section to maximize");
        }
    }

    @Override
    public boolean findProvidedNotesText(String text) {
        String sNotesTableXpath = "//table[contains(@id,'AML__Notes')][contains(@id,'listTable')]";
        waits.waitForElementVisibility(By.xpath(sNotesTableXpath));
        int rowNum = 2;
        boolean found = false;
        while (!found) {
            if (notesTable.findElement(By.xpath(sNotesTableXpath + "/tr[" + rowNum + "]/td[3]"))
                    .getText().contains(text)) {
                found = true;
            }
            rowNum++;
        }
        return found;
    }

    @Override
    public boolean isElementPresent(String element) {
        switch (element) {
            case "Tasks":
                return utils.isElementPresent(tasksButton);
            case "Add Note Icon":
                return utils.isElementPresent(addNoteIcon);
            case "Add Note to Alert": case "Add Note":
                return utils.isElementPresent(addNoteButton);
            case "Send notification":
                return utils.isElementPresent(sendNotificationButton);
            case "Send Email":
                return utils.isElementPresent(sendEmailButton);
            case "Create new task and associate with selected alert(s)":
                return utils.isElementPresent(createNewTaskButton);
            case "Link alert(s) to a new case":
                return utils.isElementPresent(linkAlertToNewCaseButton);
            case "Link selected alert(s) to the current case":
                return utils.isElementPresent(linkAlertToCurrentCaseButton);
            case "Link alert(s) to an existing case":
                return utils.isElementPresent(linkAlertToExistingCaseButton);
            case "Assign":
                return utils.isElementPresent(assignButton);
            case "Key Actions":
                return utils.isElementPresent(keyActionsButton);
            case "Link selected account(s) to the current case":
                return utils.isElementPresent(linkAccountToCurrentCaseButton);
            case "Link selected account(s) to the current alert":
                return utils.isElementPresent(linkAccountToCurrentAlertButton);
            case "Create a new case on selected Transaction(s)":
                return utils.isElementPresent(createCaseOnTransactionButton);
            case "Link selected Transaction(s) to the current case":
                return utils.isElementPresent(linkTransactionToCurrentCaseButton);
            case "Link selected Transaction(s) to an existing case":
                return utils.isElementPresent(linkTransactionToExistingCaseButton);
            case "Create a new alert on selected Transaction(s)":
                return utils.isElementPresent(createAlertOnTransactionButton);
            case "Link transaction(s) to current alert":
                return utils.isElementPresent(linkTransactionToCurrentAlertButton);
            case "Save [Add Note pop-up window]":
                return utils.isElementPresent(saveButtonInAddNotePopupWindow);
            case "Save [False Positive pop-up window]":
                return utils.isElementPresent(saveButtonInFalsePositivePopupWindow);
            case "Save [Alert Management tab]":
                return utils.isElementPresent(saveButtonUnderAlertManagementTab);
            case "Save [Invest. Comment section]":
                return utils.isElementPresent(saveButtonInInvestCommentSection);
            default:
                System.out.println("Invalid element name");
                throw new IllegalArgumentException();
        }
    }

    @Override
    public boolean isTabPresent(String tabName) {
        boolean isVisible;
        switch (tabName) {
            case "Notes Tab":
                isVisible = utils.isElementPresent(notesTab);
                break;
            default:
                System.out.println("Tab name not found");
                throw new IllegalArgumentException();
        }
        return isVisible;
    }

    @Override
    public List<WebElement> getRelatedAlerts() {
        throw new NotImplementedException("Related alerts for AML are not used for now");
    }

    public String getOrgUnitValue() {
        waits.waitForElementToBeClickableAndClick(alertManagementTab);
        waits.waitForElementVisibility(orgUnitValue);
        return orgUnitValue.getText();
    }

    @Override
    public int getNumberOfMatches() {
        return 0;
    }

    public List<String> getValuesFromColumnOnTab(String column, String tab) {
        List<String> values = new LinkedList<>();
        switch (tab) {
            case "AML Alerts":
                waits.waitForElementToBeClickable(amlAlertsTabTable);
                List<Map<String, String>> maps = utils.getMapsFromTable(amlAlertsTabTable,
                        amlAlertsTabTable.findElement(By.tagName("thead")));
                values = utils.getValuesOfColumn(maps, column);
                break;
            default:
                break;
        }
        System.out.println("Returning Values " + values);
        return values;
    }

    public void clickOnActionButton(String actionName) {
        switch (actionName) {
            case "Cancel [Add Note pop-up window]":
                waits.waitForElementToBeClickableAndClick(cancelButtonInAddNotePopupWindow);
                break;
            case "Cancel [False Positive pop-up window]":
                waits.waitForElementToBeClickableAndClick(cancelButtonInFalsePositivePopupWindow);
                break;
            default:
                System.out.println("Invalid action name");
                throw new IllegalArgumentException();
        }
    }

    public void selectFirstAlertInAmlAlertsTable() {
        waits.waitForElementToBeClickableAndClick(
                By.xpath("(//table[contains(@id,'AMLOpen')]//tr/td/input[@type='checkbox'])[1]"));
    }

    public void selectFirstMatchInAlertDetectionTable() {
        waits.waitForElementToBeClickableAndClick(
                By.xpath("(//table[contains(@id,'AlertDetection')]//tr/td/input[@type='checkbox'])[1]"));
    }

    public void returnAndOpenSecondAlert() {
        clickBackButton();
        CustomersPage customersPage = CustomersPage.initCustomersPage();
        customersPage.clickOnTheSecondAlert();
    }

    public void filterById(String id) {
        waits.waitForElementToBeClickableAndClick(idFilterInput);
        idFilterInput.clear();
        idFilterInput.sendKeys(id);
        waitProcessingToFinish();
    }
}