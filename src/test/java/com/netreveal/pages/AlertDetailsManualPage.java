package com.netreveal.pages;

import org.openqa.selenium.By;
import org.openqa.selenium.JavascriptExecutor;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.interactions.Actions;
import org.openqa.selenium.remote.LocalFileDetector;
import org.openqa.selenium.remote.RemoteWebElement;
import org.openqa.selenium.support.FindBy;

import java.io.File;
import java.util.concurrent.ThreadLocalRandom;

public class AlertDetailsManualPage extends CommonNetRevealPage<AlertDetailsManualPage> {

    @FindBy(xpath = "//div[contains(@class,'success')]")
    private WebElement successLabel;

    @FindBy(xpath = "//a[contains(@id,'AlertKeyActiontab')]")
    private WebElement alertStatus;

    @FindBy(xpath = "//input[contains(@name,'ALERT_IDENTIFIER')]")
    private WebElement alertIdentifier;

    private static final String sFirstActionString = "(//div[@id='outerSectionEIM_AlertKeyAction']"
            + "//div[contains(concat(' ',normalize-space(@class),' '),' collapsibleButtons ')]/a)[1]";
    @FindBy(xpath = sFirstActionString)
    private WebElement firstAction;

    @FindBy(xpath = "//span[contains(text(),'Close as Non Suspicious')]")
    private WebElement closeAsNonSuspicious;

    @FindBy(xpath = "//span[contains(@id,'AlertDetailsAssembleViewCaseInformation_Entities')]/img")
    private WebElement entitiesOverlap;

    @FindBy(xpath = "//a[contains(@id,'AlertCardstab')]")
    private WebElement cardEntitiesOverlap;

    @FindBy(xpath = "//textarea[contains(@id,'Comment')]")
    private WebElement commentFields;

    @FindBy(xpath = "//span[contains(@id,'Save')]")
    private WebElement saveButton;

    @FindBy(xpath = "//span[contains(@id,'LinkCardToAlert')]")
    private WebElement linkCardToNewAlertButton;

    @FindBy(xpath = "//input[contains(@name,'CARD_HOLDER_NAME')]")
    private WebElement searchCardName;

    @FindBy(xpath = "//span[contains(@id,'Search')][contains(text(),'Search')]")
    private WebElement searchButton;

    @FindBy(xpath = "//a[contains(text(),'Manual Alert Details')]")
    private WebElement manualAlertDetails;

    @FindBy(xpath = "//div[contains(@class,'warning')]")
    private WebElement warning;

    @FindBy(xpath = "(//td[contains(@class,'check')]/label[contains(@class,'checkbox')])[1]")
    private WebElement firstCheckboxButton;

    private static final String sKeyActionTabIdString = "AML_AlertsDetails_AMLOpenForCust_v45AML_OpenAMLALertsKey"
            + "Actions100_dd_icon";
    @FindBy(id = sKeyActionTabIdString)
    private WebElement keyActionTab;

    @FindBy(xpath = "//a[contains(@id,'AMLOpen')]")
    private WebElement openAmlAlertsTab;

    @FindBy(xpath = "//input[contains(@id,'userName')]")
    private WebElement groupNameField;

    @FindBy(xpath = "(//td[contains(@class,'Results')]/a)[1]")
    private WebElement firstGroupNameButton;

    @FindBy(xpath = "//span[contains(@id,'AssignAlert')]/img")
    private WebElement assignIcon;

    @FindBy(xpath = "(//td[contains(concat('',normalize-space(@class),' '),'ALERT_IDENTIFIER')]/a)[1]")
    private WebElement firstAvailableAlert;

    @FindBy(xpath = "//label[contains(text(),'Assigned To:')]")
    private WebElement assignedToText;

    @FindBy(xpath = "//a[contains(@id,'PeopleAndDates')]/img")
    private WebElement peopleAndDatesSection;

    @FindBy(xpath = "//textarea[contains(@id,'Description')]")
    private WebElement descriptionField;

    @FindBy(xpath = "//span[contains(@id,'AlertUpdateSave')]")
    private WebElement updateAlertDetailsButton;

    @FindBy(xpath = "//img[contains(@alt,'Back')]")
    private WebElement backButton;

    @FindBy(xpath = "//span[contains(@id,'AlertTasks_NewTask')]")
    private WebElement newTaskButton;

    @FindBy(xpath = "//textarea[contains(@id,'alertTaskDescription')]")
    private WebElement taskDescriptionField;

    @FindBy(xpath = "//input[contains(@id,'alertTaskDueDate')]")
    private WebElement taskDueDateTime;

    @FindBy(xpath = "//td[contains(@class,'next')]/a[contains(text(),'Next')]")
    private WebElement nextResultPage;

    @FindBy(xpath = "//div[contains(@id,'EIM_AlertTasks')]/div[contains(@class,'sectionContent')]")
    private WebElement taskTableArea;

    @FindBy(xpath = "(//tr[contains(@id,'EIM_AlertTasksrow')])[1]")
    private WebElement firstTaskResultRow;

    @FindBy(xpath = "//td[contains(@class,'nextLast')]/a[contains(text(),'1')]")
    private WebElement firstResultPage;

    @FindBy(xpath = "(//td[contains(@class,'AlertTasks_Description')]/a)[1]")
    private WebElement firstTaskDescription;

    @FindBy(xpath = "//span[contains(@id,'LinkAnotherAlertToTask')]/img")
    private WebElement linkAnotherAlertToTaskButton;

    @FindBy(xpath = "//input[contains(@id,'SearchAlertsToLinkTask')]")
    private WebElement searchAlertIdToLink;

    @FindBy(xpath = "(//label[contains(@for,'checkedRow')])[1]")
    private WebElement firstTaskCheckbox;

    @FindBy(xpath = "//span[contains(@id,'Delete')]/img")
    private WebElement trashIcon;

    @FindBy(xpath = "//span[contains(@id,'AddNote')]/img")
    private WebElement addNoteToAlertButton;

    @FindBy(xpath = "//textarea[contains(@name,'COMMENT_TEXT')]")
    private WebElement commentNoteField;

    @FindBy(xpath = "//span[contains(text(),'Save')]")
    private WebElement universalSaveButton;

    @FindBy(xpath = "//a[contains(@id,'CreateNewParty')]/img")
    private WebElement createNewAssociatedPartyArrow;

    @FindBy(xpath = "//span[contains(@id,'CreateNewParty')][contains(text(),'Personal')]")
    private WebElement personalOptionOfNewAssociatedParty;

    @FindBy(xpath = "//span[contains(text(),'New Associated Party')]")
    private WebElement newAssociatedPartyHeader;

    @FindBy(xpath = "//input[contains(@id,'CreateAssociatedParty_LastName')]")
    private WebElement associatedPartyLastNameField;

    @FindBy(xpath = "//span[contains(text(),'Submit')]")
    private WebElement submitButton;

    @FindBy(xpath = "//th[contains(@class,'ASSOCIATED_PARTY_TYPE')]")
    private WebElement associatedPartyTypeColumn;

    @FindBy(xpath = "(//td[contains(@class,'SELECT_ALERT')]/a)[1]")
    private WebElement firstAlertToSelect;

    @FindBy(xpath = "//div[contains(text(),'Showing')]")
    private WebElement endOfAssoPartyTable;

    @FindBy(xpath = "//div[contains(@id,'interactiveListTable')]/a[contains(@class,'previous')]")
    private WebElement previousButton;

    @FindBy(xpath = "//span[contains(@id,'AlertNotification')]/img")
    private WebElement sendNotificationIcon;

    @FindBy(xpath = "//textarea[contains(@id,'Notification')]")
    private WebElement notificationMessageField;

    @FindBy(xpath = "//span[contains(@id,'Send')]")
    private WebElement sendButton;

    @FindBy(xpath = "(//tr[contains(@id,'AlertContentCommentaryrow')])[1]")
    private WebElement firstNotificationRow;

    @FindBy(xpath = "//span/img[contains(@alt,'Link Customer To Alert')]")
    private WebElement linkCustomerToAlertArrow;

    @FindBy(xpath = "//input[contains(@id,'CustomerSourceRefID')]")
    private WebElement customerIdField;

    @FindBy(xpath = "(//td[contains(@class,'SELECT_CUSTOMER')]/a)[1]")
    private WebElement firstAvailableToSelectCustomer;

    @FindBy(xpath = "//span[contains(@id,'LinkAccToAlert')]/img")
    private WebElement linkAccountToAlertArrow;

    @FindBy(xpath = "//input[contains(@id,'SearchAccount_AccountName')]")
    private WebElement accountNameField;

    @FindBy(xpath = "(//td[contains(@class,'ACCOUNT_SOURCE_REF_ID')]/a)[1]")
    private WebElement firstAvailableToSelectAccount;

    @FindBy(xpath = "(//tr[contains(@role,'row')][contains(@class,'odd')])[1]")
    private WebElement firstAlertEntitiesRow;

    @FindBy(xpath = "//span[contains(@id,'LinkCardToAlert')]/img")
    private WebElement linkCardToAlertArrow;

    @FindBy(xpath = "//input[contains(@id,'SearchCard_CardHolderName')]")
    private WebElement cardNameField;

    @FindBy(xpath = "(//td[contains(@class,'SELECT_CARD')]/a)[1]")
    private WebElement firstAvailableToSelectCard;

    @FindBy(xpath = "(//td[contains(@class,'SELECT_CASE')]/a)[1]")
    private WebElement firstAvailableToSelectCase;

    @FindBy(xpath = "//span[contains(@id,'LinkTransactionToAlert')]/img")
    private WebElement linkAnotherTransactionToAlertButton;

    @FindBy(xpath = "(//input[contains(@id,'TransactionsSearch')])[1]")
    private WebElement searchTransactionId;

    @FindBy(xpath = "//span[contains(@id,'LinkTransactionsToCurrentAlert')]")
    private WebElement linkTransactionToCurrentAlertIcon;

    @FindBy(xpath = "(//td[contains(@class,'SOURCE_TXN_NUM')]/a)[1]")
    private WebElement firstAvailableTransactionId;

    @FindBy(xpath = "//td[contains(text(),'No records found')]")
    private WebElement noRecordsFoundLabel;

    @FindBy(xpath = "//div[contains(text(),'no rows found')]")
    private WebElement noRowsFoundLabel;

    @FindBy(xpath = "//span[contains(@id,'LinkEmployeeToAlert')]/img")
    private WebElement linkEmployeeButton;

    @FindBy(xpath = "//input[contains(@name,'EMPLOYEE_ID')]")
    private WebElement searchEmployeeId;

    @FindBy(xpath = "(//td[contains(@class,'SELECT_EMPLOYEE')]/a)[1]")
    private WebElement firstSearchedEmployee;

    @FindBy(xpath = "(//td[contains(@class,'check')]/label[contains(@class,'checkbox')])[1]")
    private WebElement firstAvailableCheckbox;

    @FindBy(xpath = "(//td[contains(@class,'EMPLOYEE_NAME')]/a)[1]")
    private WebElement firstAvailableEmployeeName;

    @FindBy(xpath = "//span[contains(@id,'CreateAlert')]/img")
    private WebElement linkEmployeeToNewAlertIcon;

    @FindBy(xpath = "//span[contains(@id,'Continue')]")
    private WebElement continueButton;

    @FindBy(xpath = "//input[contains(@id,'AlertScore')]")
    private WebElement scoreField;

    @FindBy(xpath = "//span[contains(@id,'LinkEventToAlert')]/img")
    private WebElement linkEventToCurrentAlertArrow;

    @FindBy(xpath = "//input[contains(@id,'SearchEvents_EventId')]")
    private WebElement searchEventId;

    @FindBy(xpath = "//span[contains(@id,'NavigateToSearch')]/img")
    private WebElement linkAssociatedPartyButton;

    @FindBy(xpath = "//input[contains(@id,'SearchAssociatedPartyName')]")
    private WebElement searchAssociatedPartyName;

    @FindBy(xpath = "(//td[contains(@class,'ASSOCIATED_PARTY_NAME')]/a)[1]")
    private WebElement firstAssociatedParty;

    @FindBy(xpath = "(//a[contains(@id,'Unlink')])[1]")
    private WebElement firstUnlinkButton;

    @FindBy(xpath = "(//td[contains(@class,'CUSTOMER_NAME')]/a)[1]")
    private WebElement firstCustomerName;

    @FindBy(xpath = "(//td[contains(@class,'LINK_TYPE')])[1]")
    private WebElement firstLinkedType;

    @FindBy(xpath = "(//a[contains(@id,'LinkedAs')]/img[contains(@alt,'Linked As')])[1]")
    private WebElement firstLinkedTypeCloud;

    @FindBy(xpath = "//select[contains(@name,'LINK_CODE')]")
    private WebElement linkedTypeDropdown;

    @FindBy(xpath = "//select[contains(@name,'LINK_CODE')]/option[contains(text(),'Evidence')]")
    private WebElement linkedTypeEvidence;

    @FindBy(xpath = "//select[contains(@name,'LINK_CODE')]/option[contains(text(),'Referential Information')]")
    private WebElement linkedTypeReferentialInformation;

    @FindBy(xpath = "//span[contains(@id,'LinkedAs_PopupSaveButton')]")
    private WebElement updateRelationshipType;

    @FindBy(xpath = "//span[contains(@id,'LinkCurrentAlert')]/img")
    private WebElement linkAssociatedPartyToCurrentAlertIcon;

    @FindBy(xpath = "(//td[contains(@class,'AlertAttachedFile_DocumentName')]/a)[1]")
    private WebElement firstAttachedDocumentName;

    @FindBy(xpath = "(//tr[contains(@id,'row')])[1]")
    private WebElement firstAttachedFilesRow;

    @FindBy(xpath = "(//img[contains(@alt,'Delete Attachment')])[1]")
    private WebElement firstDeleteTrashIcon;

    @FindBy(xpath = "//span[contains(@id,'AlertAttachFile')]/img")
    private WebElement attachFileButton;

    @FindBy(xpath = "//input[contains(@name,'DOCUMENT_NAME')]")
    private WebElement documentNameField;

    @FindBy(xpath = "//input[contains(@id,'AlertFileURL')]")
    private WebElement chooseFileButton;

    @FindBy(xpath = "//span[contains(@id,'LinkToCurrentCase')]/img")
    private WebElement linkEmployeeToCurrentCaseIcon;

    @FindBy(xpath = "//div[contains(@class,'screenCellContent')]/div[contains(@id,'AssociatedParties')]")
    private WebElement otherAssociatePartySection;

    @FindBy(xpath = "//div[contains(@class,'screenCellContent')]/div[contains(@id,'Customers')]")
    private WebElement customersSection;

    @FindBy(xpath = "//div[contains(@class,'screenCellContent')]/div[contains(@id,'Account')]")
    private WebElement accountsSection;

    @FindBy(xpath = "//div[contains(@class,'screenCellContent')]/div[contains(@id,'Transaction')]")
    private WebElement transactionsSection;

    @FindBy(xpath = "//div[contains(@class,'screenCellContent')]/div[contains(@id,'Cards')]")
    private WebElement cardsSection;

    @FindBy(xpath = "//div[contains(@class,'screenCellContent')]/div[contains(@id,'Employee')]")
    private WebElement employeeSection;

    @FindBy(xpath = "//a[contains(@id,'AssembleViewAlertInformation')]/span[contains(@id,'Entities')]")
    private WebElement entitiesTab;

    @FindBy(xpath = "//a[contains(@id,'tab')][contains(text(),'Transactions')]")
    private WebElement transactionsTab;

    @FindBy(xpath = "//a[contains(@id,'AssembleViewAlertInformation')]/span[contains(@id,'Subjects')]/img")
    private WebElement subjectsTab;

    @FindBy(xpath = "//a[contains(@id,'Alert')][contains(text(),'Other Associated Parties')]")
    private WebElement otherAssociatedPartiesTab;

    @FindBy(xpath = "(//td[contains(@class,'CARD_NUMBER')]/a)[1]")
    private WebElement firstAvailableCard;

    @FindBy(xpath = "//div[contains(@class,'screenCellContent')]/div[contains(@id,'Email')]")
    private WebElement emailsSection;

    @FindBy(xpath = "//img[contains(@alt,'Send email')]")
    private WebElement sendEmailIcon;

    @FindBy(xpath = "//input[contains(@name,'USER_EMAIL')]")
    private WebElement addresseeField;

    @FindBy(xpath = "//span[contains(@class,'MessageBody')]/textarea[contains(@name,'MESSAGE_BODY')]")
    private WebElement messageBodyField;

    @FindBy(xpath = "//div[contains(@class,'screenCellContent')]/div[contains(@id,'Task')]")
    private WebElement tasksSection;

    @FindBy(xpath = "//div[contains(@class,'collapsibleButtons full')]/a[contains(@onclick,'KeyAction')]")
    private WebElement keyActionSectionContainsButtons;

    @FindBy(xpath = "//span[contains(@id,'NewTask')]")
    private WebElement addTaskButton;

    @FindBy(xpath = "//input[contains(@title,'Name')]")
    private WebElement customerNameFilterCell;

    @FindBy(xpath = "//input[contains(@title,'ID')]")
    private WebElement customerIdFilterCell;

    @FindBy(xpath = "//a[contains(@id,'OtherEmployeeAttributes')]/img[contains(@src,'plus')]")
    private WebElement otherEmployeeAttributesSectionPlusIcon;

    @FindBy(xpath = "//select[contains(@name,'ORGUNIT_ID')]")
    private WebElement orgUnitDropdown;

    @FindBy(xpath = "//img[contains(@alt,'Refresh')]")
    private WebElement refreshButton;

    @FindBy(xpath = "(//tr[contains(@role,'row')][contains(@class,'odd')])[1]")
    private WebElement firstEntityRow;

    @FindBy(xpath = "//input[contains(@title,'Name')]")
    private WebElement associatedPartyNameFilterCell;

    @FindBy(xpath = "//input[contains(@title,'Transaction ID')]")
    private WebElement transactionIdFilterCell;

    @FindBy(xpath = "//input[contains(@title,'Account ID')]")
    private WebElement accountIdFilterCell;

    @FindBy(xpath = "//input[contains(@title,'Employee ID')]")
    private WebElement employeeIdFilterCell;

    @FindBy(xpath = "//input[contains(@id,'EmployeeName')]")
    private WebElement employeeNameFilterCell;

    @FindBy(xpath = "//td[contains(text(),'No records found')]")
    private WebElement noRecordsFound;

    @FindBy(xpath = "//div[contains(@id,'AlertInformation')]/div[contains(@class,'collapsibleButtons')]")
    private WebElement collapsibleButtons;

    @FindBy(xpath = "//a[contains(@title,'Select View')]/img")
    private WebElement selectTransactionViewArrow;

    @FindBy(xpath = "//a[contains(@title,'Select Transactions')]/span")
    private WebElement standardTransactionOption;

    @FindBy(xpath = "//a[contains(@title,'Correspondent Banking Transactions')]/span")
    private WebElement cbTransactionOption;

    @FindBy(xpath = "//div[contains(text(),'locked')]")
    private WebElement lockedWarning;

    @FindBy(xpath = "//a[contains(@id,'interactiveListTable_next')]")
    private WebElement nextButton;

    @FindBy(xpath = "//div[contains(@id,'interactiveListTable')]/a[contains(@id,'previous')]")
    private WebElement endOfInteractiveTable;

    @FindBy(xpath = "(//table//th[contains(@class,'Description')])[1]")
    private WebElement taskDescriptionColumn;

    @FindBy(xpath = "//a[contains(text(),'Alert Details')]")
    private WebElement alertDetailHeader;

    @FindBy(xpath = "//li/h3/a[contains(text(),'Alert Score')]")
    private WebElement alertScoreTabSelected;

    @FindBy(xpath = "//a[contains(@id,'AlertManagement')][contains(@id,'tab')]")
    private WebElement alertManagementTab;

    @FindBy(xpath = "//input[contains(@name,'DUE_DATE')]")
    private WebElement dueDateField;

    @FindBy(xpath = "//span[contains(text(),'Assign')]")
    private WebElement assignKeyActionButton;

    @FindBy(xpath = "//span[contains(text(),'Reopen')]")
    private WebElement reopenKeyActionButton;

    @FindBy(xpath = "//span[contains(text(),'Unlink')]")
    private WebElement unlinkKeyActionButton;

    @FindBy(xpath = "//span[contains(text(),'Link to Current Case')]")
    private WebElement linkToCurrentCaseKeyActionButton;

    @FindBy(xpath = "//span[contains(text(),'Link to Existing Case')]")
    private WebElement linkToExistingCaseKeyActionButton;

    @FindBy(xpath = "//span[contains(text(),'Link to New Case')]")
    private WebElement linkToNewCaseKeyActionButton;

    @FindBy(xpath = "//span[contains(text(),'Close as Non Suspicious')]")
    private WebElement closeAsNonSuspiciousKeyActionButton;

    @FindBy(xpath = "//span[contains(text(),'Close as  Suspicious')]")
    private WebElement closeAsSuspiciousKeyActionButton;

    @FindBy(xpath = "//label[contains(text(),'Get next alert')]")
    private WebElement getNextAlertCheckbox;

    @FindBy(xpath = "//label[contains(text(),'Stay on this alert')]")
    private WebElement stayOnThisAlertCheckbox;

    @FindBy(xpath = "//label[contains(text(),'Go to case details')]")
    private WebElement goToCaseDetailsCheckbox;

    @FindBy(xpath = "//select[contains(@name,'REASON_CODE')]")
    private WebElement reasonDropdown;

    @FindBy(xpath = "//input[contains(@name,'CASE_IDENTIFIER')]")
    private WebElement searchCaseId;

    @FindBy(xpath = "//input[contains(@name,'CASE_NAME')]")
    private WebElement caseNameField;


    private String succesLabelCorrect = "CFG-20009 - Workflow action completed.";

    public static AlertDetailsManualPage initAlertDetailsManualPage() {
        return new AlertDetailsManualPage().get();
    }

    public boolean isThereSuccessLabel() {
        waits.waitForElementVisibility(getHeader());
        return successLabel.getText().contains(succesLabelCorrect);
    }

    public boolean isThereStatus(String status) {
        return alertStatus.getText().contains(status);
    }

    public void getAlertIdFromMainContent() {
        Thread currentThread = Thread.currentThread();
        waits.waitForElementVisibility(getHeader());
        String alertId = alertIdentifier.getAttribute("value");
        scenarioDataContainer.putValue("alertId" + currentThread.getId(), alertId);
    }

    public void comeBackToAllAlertsPage() {
        waits.waitForElementToBeClickableAndClick(backButton);
    }

    public void selectAlertAction(String action) {
        String path = "//span[contains(text(),'" + action + "')]";
        waits.waitForElementToBeClickableAndClick(By.xpath(path));
    }

    public void selectKeyAction(String action) {
        switch (action) {
            case "Assign":
                keyAction(assignKeyActionButton);
                break;
            case "Reopen":
                keyAction(reopenKeyActionButton);
                break;
            case "Unlink":
                keyAction(unlinkKeyActionButton);
                break;
            case "Link to Current Case":
                keyAction(linkToCurrentCaseKeyActionButton);
                break;
            case "Link to Existing Case":
                keyAction(linkToExistingCaseKeyActionButton);
                break;
            case "Link to New Case":
                keyAction(linkToNewCaseKeyActionButton);
                break;
            case "Close as Suspicious":
                keyAction(closeAsSuspiciousKeyActionButton);
                break;
            case "Close as Non Suspicious":
                keyAction(closeAsNonSuspiciousKeyActionButton);
                break;
            default:
                System.out.println("Action not found");
                break;
        }
    }

    private void keyAction(WebElement action) {
        waits.waitForElementToBeClickable(firstAction);
        new Actions(driver).pause(3000)
                .moveToElement(driver.findElement(By.xpath(sFirstActionString)))
                .pause(3000)
                .moveToElement(action)
                .click(action)
                .build()
                .perform();
    }

    public void getIntoCardsTab() {
        waits.waitForElementToBeClickableAndClick(entitiesOverlap);
        waits.waitForElementToBeClickableAndClick(cardEntitiesOverlap);
    }

    public void fillCommentField() {
        commentFields.sendKeys("BEAST comment");
    }

    public void clickLinkACardToTheAlertButton() {
        waits.waitForElementToBeClickableAndClick(linkCardToNewAlertButton);
    }

    public void fillSearchCaseNameField(String name) {
        searchCardName.clear();
        searchCardName.sendKeys(name);
    }

    public void clickSearch() {
        waits.waitForElementToBeClickableAndClick(searchButton);
    }

    public void selectFirstAvailableCard() {
        waits.waitForElementToBeClickableAndClick(firstAvailableToSelectCard);
    }

    public void chooseCheckbox(String checkbox) {
        String path = "//label[contains(text(),'" + checkbox + "')]";
        waits.waitForElementToBeClickableAndClick(By.xpath(path));
    }

    public void clickSave() {
        waits.waitForElementToBeClickableAndClick(saveButton);
    }

    public boolean isCorrectStatusPresent(String status) {
        String path = "//div[contains(@id,'AlertKeyAction')]//a[contains(text(),'" + status + "')]";
        return utils.isElementPresent(By.xpath(path));
    }

    public boolean isCorrectButtonPresent(String action) {
        String path = "//a/span[contains(text(),'" + action + "')]";
        return utils.isElementPresent(By.xpath(path));
    }

    public void manualAlertDetailsClick() {
        waits.waitForElementToBeClickableAndClick(manualAlertDetails);
    }

    public boolean isCorrectWaringPresent() {
        return utils.isElementPresent(warning);
    }

    private void selectOverlapFromKeyActionTab(WebElement action) {
        waits.waitForElementToBeClickable(keyActionTab);
        new Actions(driver)
                .moveToElement(driver.findElement(By.id(sKeyActionTabIdString)))
                .click(action)
                .build().perform();
    }

    public void clickOpenAmlAlertsTab() {
        waits.waitForElementToBeClickableAndClick(openAmlAlertsTab);
    }

    public boolean isCorrectStatusForCronePresent(String status) {
        String path = "//a[contains(text(),'" + status + "')]";
        long startTime = System.currentTimeMillis();
        while ((System.currentTimeMillis() - startTime) < 360000) {
            driver.navigate().refresh();
            waits.waitForElementVisibility(getHeader());
            if (utils.isElementPresent(By.xpath(path))) {
                return true;
            }
        }
        return false;
    }

    public void selectGroupToWhomTheAlertWillBeAssigned(String groupName) {
        String name = "%" + groupName + "%";
        groupNameField.clear();
        groupNameField.sendKeys(name);
        waits.waitForElementToBeClickableAndClick(searchButton);
        waits.waitForElementToBeClickableAndClick(firstGroupNameButton);
    }

    public void chooseFirstCheckbox() {
        waits.waitForElementToBeClickableAndClick(firstCheckboxButton);
    }

    public void assignAlertByClickAssignIcon() {
        waits.waitForElementToBeClickableAndClick(assignIcon);
    }

    public void selectFirstAvailableAlert() {
        waits.waitForElementToBeClickableAndClick(firstAvailableAlert);
    }

    public void makeSureThatPeopleAndDatesSectionIsOpen() {
        waits.waitForElementVisibility(getHeader());
        if (!utils.isElementPresent(assignedToText)) {
            waits.waitForElementToBeClickableAndClick(peopleAndDatesSection);
        }
    }

    public boolean isAppropriateAssignmentPresent(String assignment) {
        String user;
        switch (assignment.toLowerCase()) {
            case "aml_officer":
                user = "ISP AML Officer";
                break;
            case "aml_analyst":
                user = "ISP AML Analyst";
                break;
            case "admin lastname":
                user = "admin lastname";
                break;
            default:
                System.out.println("Action not found");
                user = "error";
                break;
        }
        String path = "//td[@class=\"sectionDetailRow  row-9 col-1  \"]/span[contains(text(),'" + user + "')]";
        return utils.isElementPresent(By.xpath(path));
    }

    public void fillDescriptionField() {
        waits.waitForElementVisibility(descriptionField);
        descriptionField.clear();
        String uniqueText = utils.getTextWithUniqueTimestamp("BEAST text");
        descriptionField.sendKeys(uniqueText);
        scenarioDataContainer.putValue("alertDescription", uniqueText);
    }

    public void clickUpdateButton() {
        waits.waitForElementToBeClickableAndClick(updateAlertDetailsButton);
    }

    public boolean isTextEnteredDuringEditionPresent() {
        String updatedDescriptionFieldPath = "//textarea[contains(text(),'"
                + scenarioDataContainer.getValue("alertDescription") + "')]";
        return utils.isElementPresent(By.xpath(updatedDescriptionFieldPath));
    }

    public boolean isUpdateAlertDetailsButtonPresent() {
        return utils.isElementPresent(updateAlertDetailsButton);
    }

    public void clickBackButton() {
        waits.waitForElementToBeClickableAndClick(backButton);
    }

    public boolean isAppropriateAssignmentPresentInOpenAMLAlertsTab(String assignment) throws InterruptedException {
        waits.waitForElementVisibility(firstAvailableAlert);
        String path = "(//td[@class=\" ASSIGNED_TO\"][contains(text(),'" + assignment + "')])[1]";
        return utils.isElementPresent(By.xpath(path));
    }

    public void navigateToTab(String tabName) {
        new Actions(driver).pause(2000)
                .moveToElement(collapsibleButtons)
                .click()
                .build()
                .perform();
        if (tabName.equals("Task") || tabName.equals("Tasks")) {
            tabName = "Work10";
        } else if (tabName.equals("Alert Details")) {
            tabName = "Summary";
        }
        String path = "//a[contains(@id,'AssembleViewAlertInformation')]/span[contains(@id,'" + tabName + "')]";
        if (tabName.equals("Alert Management")) {
            path = "//a[contains(@id,'AlertManagement')][contains(text(),'Alert Management')]";
        }
        waits.waitForElementToBeClickableAndClick(By.xpath(path));
    }

    public void clickNewTaskButton() {
        waits.waitForElementToBeClickableAndClick(newTaskButton);
    }

    public void fillRequiredToCreateNewTaskFields() {
        Thread currentThread = Thread.currentThread();
        waits.waitForElementVisibility(taskDescriptionField);
        String uniqueText = utils.getTextWithUniqueTimestamp("BEAST text");
        taskDescriptionField.sendKeys(uniqueText);
        scenarioDataContainer.putValue("sampleText" + currentThread.getId(), uniqueText);
        waits.waitForElementVisibility(taskDueDateTime);
        taskDueDateTime.sendKeys(utils.getSampleDate());
    }

    public boolean isCorrectTaskPresent() {
        Thread currentThread = Thread.currentThread();
        int i = 2;
        boolean found = false;
        while (!found) {
            if (utils.isElementPresent(noRowsFoundLabel)) {
                break;
            } else {
                waits.waitForElementVisibility(firstTaskResultRow);
                String path = "//td[contains(@class,'Task')]/a[contains(text(),'"
                        + scenarioDataContainer.getValue("taskDescription" + currentThread.getId()) + "')]";
                waits.waitForElementVisibility(taskDescriptionColumn);
                found = utils.isElementPresent(By.xpath(path));
                String nextPagePath = "//a[contains(@onclick,'GotoPage')][contains(text(),'" + i + "')]";
                if (found) {
                    break;
                } else if (utils.isElementPresent(By.xpath(nextPagePath))) {
                    waits.waitForElementToBeClickableAndClick(By.xpath(nextPagePath));
                    if (utils.isElementPresent(noRowsFoundLabel)) {
                        break;
                    } else {
                        String currentPagePath = "//span[contains(@class,'currentPageNumber')][contains(text(),'"
                                + i + "')]";
                        waits.waitForElementVisibility(By.xpath(currentPagePath));
                    }
                } else {
                    break;
                }
                i++;
            }
        }
        return found;
    }

    public void clickFirstTaskDescription() {
        waits.waitForElementToBeClickableAndClick(firstTaskDescription);
    }

    public void navigateToSpecifiedTabInTaskTab(String tabName) {
        String path = "//a[contains(@id,'Task')][contains(text(),'" + tabName + "')]";
        waits.waitForElementToBeClickableAndClick(By.xpath(path));
    }

    public void clickLinkAnotherAlertToTaskButton() {
        waits.waitForElementToBeClickableAndClick(linkAnotherAlertToTaskButton);
    }

    public void fillSearchAlertIdField(String id) {
        searchAlertIdToLink.clear();
        searchAlertIdToLink.sendKeys(id);
    }

    public void getTaskDescriptionFromFirstAvailableTask() {
        waits.waitForElementVisibility(getHeader());
        String taskDescription = firstTaskDescription.getText();
        scenarioDataContainer.putValue("taskDescription", taskDescription);
    }

    public void selectFirstAvailableTask() {
        waits.waitForElementToBeClickableAndClick(firstTaskCheckbox);
    }

    public void clickTrashIcon() {
        waits.waitForElementToBeClickableAndClick(trashIcon);
    }

    public void navigateToSpecifiedTabInContentTab(String tabName) {
        String path = "//a[contains(@id,'AlertContent')][contains(text(),'" + tabName + "')]";
        waits.waitForElementToBeClickableAndClick(By.xpath(path));
    }

    public void clickAddNoteToAlertButton() {
        waits.waitForElementToBeClickableAndClick(addNoteToAlertButton);
    }

    public void fillRequiredToAddNoteFields() {
        String uniqueText = utils.getTextWithUniqueTimestamp("BEAST text");
        commentNoteField.sendKeys(uniqueText);
        scenarioDataContainer.putValue("sampleText", uniqueText);
    }

    public void clickUniversalSaveButton() {
        waits.waitForElementToBeClickableAndClick(universalSaveButton);
    }

    public boolean isCorrectNotePresent() {
        String path = "//td[contains(@class,'AlertNote')]/textarea[contains(text(),'"
                + scenarioDataContainer.getValue("sampleText") + "')]";
        waits.waitForElementVisibility(getHeader());
        return utils.isElementPresent(By.xpath(path));
    }

    public void navigateToSpecifiedTabInSubjectsTab(String tabName) {
        String path = "//a[contains(@id,'Alert')][contains(text(),'" + tabName + "')]";
        waits.waitForElementToBeClickableAndClick(By.xpath(path));
    }

    public void clickCreateNewAssociatedPartyArrow() {
        waits.waitForElementToBeClickableAndClick(createNewAssociatedPartyArrow);
    }

    public void choosePersonalOptionOfNewAssociatedParty() {
        waits.waitForElementToBeClickableAndClick(personalOptionOfNewAssociatedParty);
    }

    public void fillRequiredToCreateAssociatedPartyField() {
        waits.waitForElementVisibility(newAssociatedPartyHeader);
        String uniqueText = utils.getTextWithUniqueTimestamp("BEAST text");
        associatedPartyLastNameField.sendKeys(uniqueText);
        scenarioDataContainer.putValue("associatedPartyName", uniqueText);
    }

    public void clickSubmit() {
        waits.waitForElementToBeClickableAndClick(submitButton);
    }

    public boolean isAssociatedPartyContainsDataEnteredDuringCreating() {
        String path = "//td[contains(@class,'ASSOCIATED_PARTY_NAME')]/a[contains(text(),'"
                + scenarioDataContainer.getValue("associatedPartyName") + "')]";
        waits.waitForElementVisibility(endOfAssoPartyTable);
        return utils.isElementPresent(By.xpath(path));
    }

    public void selectFirstAlertAvailableToSelect() {
        waits.waitForElementToBeClickableAndClick(firstAlertToSelect);
    }

    public void getFirstSelectAlertId() {
        Thread currentThread = Thread.currentThread();
        waits.waitForElementVisibility(firstAlertToSelect);
        String firstAlertId = firstAlertToSelect.getText().substring(7);
        scenarioDataContainer.putValue("firstAlertId" + currentThread.getId(), firstAlertId);
    }

    public boolean isCorrectTaskLinked() {
        Thread currentThread = Thread.currentThread();
        int i = 2;
        Boolean found = false;
        while (!found) {
            String path = "//td[contains(@class,'Task')]/a[contains(text(),'"
                    + scenarioDataContainer.getValue("sampleText" + currentThread.getId()) + "')]";
            String nextPagePath = "//a[contains(@onclick,'GotoPage')][contains(text(),'" + i + "')]";
            waits.waitForElementVisibility(tasksSection);
            found = utils.isElementPresent(By.xpath(path));
            if (found) {
                break;
            } else if (utils.isElementPresent(By.xpath(nextPagePath))) {
                waits.waitForElementToBeClickableAndClick(By.xpath(nextPagePath));
                String currentPagePath = "//span[contains(@class,'currentPageNumber')][contains(text(),'" + i + "')]";
                waits.waitForElementVisibility(By.xpath(currentPagePath));
            } else {
                break;
            }
            i++;
        }
        return found;
    }

    public void selectFirstAvailableTaskAssignToUser(String user) {
        switch (user) {
            case "aml_officer":
                user = "ISP AML Officer";
                break;
            case "aml_analyst":
                user = "ISP AML Analyst";
                break;
            case "admin":
                user = "admin lastname";
                break;
            default:
                user = "error";
                break;
        }
        boolean found = false;
        int row = 0;
        while (!found) {
            while (row <= 4) {
                String path = "//tr[contains(@id,'EIM_AlertTasksrow" + row + "')]"
                        + "/td[contains(@class,'AlertTasks_AssignedTo')][contains(text(),'" + user + "')]";
                found = utils.isElementPresent(By.xpath(path));
                if (found) {
                    String pathCheckbox = "//tr[contains(@id,'EIM_AlertTasksrow" + row + "')]"
                            + "/td/input[contains(@type,'checkbox')]";
                    waits.waitForElementVisibility(firstTaskResultRow);
                    waits.waitForElementToBeClickableAndClick(By.xpath(pathCheckbox));
                    break;
                } else {
                    row++;
                }
            }
            if (!found) {
                nextResultPage.click();
                row = 0;
            }
        }
    }

    public boolean isAlertLinked() {
        Thread currentThread = Thread.currentThread();
        waits.waitForElementVisibility(previousButton);
        String path = "//td[contains(@class,'ALERT_IDENTIFIER')]/a[contains(text(),'"
                + scenarioDataContainer.getValue("firstAlertId" + currentThread.getId()) + "')]";
        return utils.isElementPresent(By.xpath(path));
    }

    public void clickSendNotificationIcon() {
        waits.waitForElementToBeClickableAndClick(sendNotificationIcon);
    }

    public void selectUserToWhomNotificationWillBeSent(String user) {
        waits.waitForElementVisibility(groupNameField);
        groupNameField.clear();
        groupNameField.sendKeys("%" + user + "%");
        waits.waitForElementToBeClickableAndClick(searchButton);
        waits.waitForElementToBeClickableAndClick(firstGroupNameButton);
    }

    public void fillNotificationMessage() {
        waits.waitForElementVisibility(notificationMessageField);
        String uniqueText = utils.getTextWithUniqueTimestamp("BEAST text");
        notificationMessageField.sendKeys(uniqueText);
        Thread currentThread = Thread.currentThread();
        scenarioDataContainer.putValue("sampleText" + currentThread.getId(), uniqueText);
    }

    public void clickSend() {
        waits.waitForElementToBeClickableAndClick(sendButton);
    }

    public boolean isNotificationPresent() {
        Thread currentThread = Thread.currentThread();
        String path = "//td[contains(@class,'AlertCommentaryNote')]/textarea[contains(text(),'"
                + scenarioDataContainer.getValue("sampleText" + currentThread.getId()) + "')]";
        waits.waitForElementVisibility(firstNotificationRow);
        return utils.isElementPresent(By.xpath(path));
    }

    public boolean isRememberedCustomerPresent() {
        waits.waitForElementVisibility(customersSection);
        if (utils.isElementPresent(noRecordsFoundLabel)) {
            return false;
        } else {
            Thread currentThread = Thread.currentThread();
            String path = "//td[contains(@class,'CUSTOMER_NAME')]/a[contains(text(),'"
                    + scenarioDataContainer.getValue("customerName" + currentThread.getId()) + "')]";
            waits.waitForElementVisibility(firstAlertEntitiesRow);
            return utils.isElementPresent(By.xpath(path));
        }
    }

    public void selectRememberedCustomer() {
        Thread currentThread = Thread.currentThread();
        String path = "//td[contains(@class,' CUSTOMER_NAME')]/a[contains(text(),'"
                + scenarioDataContainer.getValue("customerName" + currentThread.getId()) + "')]";
        waits.waitForElementToBeClickableAndClick(By.xpath(path));
    }

    public void clickLinkCustomerToAlertArrow() {
        JavascriptExecutor js = (JavascriptExecutor) driver;
        js.executeScript("scroll(250, 0)");
        waits.waitForElementToBeClickableAndClick(linkCustomerToAlertArrow);
    }

    public void findCustomerById(String customerId) {
        waits.waitForElementVisibility(customerIdField);
        customerIdField.clear();
        customerIdField.sendKeys(customerId);
        searchButton.click();
    }

    public void selectFirstAvailableCustomer() {
        waits.waitForElementToBeClickableAndClick(firstAvailableToSelectCustomer);
    }

    public void getFirstAvailableCustomerName() {
        Thread currentThread = Thread.currentThread();
        String firstCustomerName = firstAvailableToSelectCustomer.getText();
        String customerName = firstCustomerName.substring(7);
        scenarioDataContainer.putValue("customerName" + currentThread.getId(), customerName);
    }

    public void navigateToSpecifiedTabInEntitiesTab(String tabName) {
        String path = "//a[contains(@id,'tab')][contains(text(),'" + tabName + "')]";
        waits.waitForElementToBeClickableAndClick(By.xpath(path));
    }

    public boolean isRememberedAccountPresent() {
        waits.waitForElementVisibility(accountsSection);
        if (utils.isElementPresent(noRecordsFoundLabel)) {
            return false;
        } else {
            String path = "//td[contains(@class,'ACCOUNT_SOURCE_REF_ID')]/a[contains(text(),'"
                    + scenarioDataContainer.getValue("accountId") + "')]";
            waits.waitForElementVisibility(firstAvailableToSelectAccount);
            return utils.isElementPresent(By.xpath(path));
        }
    }

    public void selectRememberedAccount() {
        String path = "//td[contains(@class,'ACCOUNT_SOURCE_REF_ID')]/a[contains(text(),'"
                + scenarioDataContainer.getValue("accountId") + "')]";
        waits.waitForElementToBeClickableAndClick(By.xpath(path));
    }

    public void clickLinkAccountToAlertArrow() {
        waits.waitForElementToBeClickableAndClick(linkAccountToAlertArrow);
    }

    public void findAccountByName(String accountName) {
        waits.waitForElementVisibility(accountNameField);
        accountNameField.clear();
        accountNameField.sendKeys(accountName);
        searchButton.click();
    }

    public void getFirstAvailableAccountNumber() {
        String firstAccountNumber = firstAvailableToSelectAccount.getText();
        String accountNumber = firstAccountNumber.substring(7);
        scenarioDataContainer.putValue("accountId", accountNumber);
    }

    public void selectFirstAvailableAccount() {
        waits.waitForElementToBeClickableAndClick(firstAvailableToSelectAccount);
    }

    public boolean isRememberedCardPresent() {
        waits.waitForElementVisibility(cardsSection);
        if (utils.isElementPresent(noRecordsFoundLabel)) {
            return false;
        } else {
            String path = "//td[contains(@class,'CARD_NUMBER')]/a[contains(text(),'"
                    + scenarioDataContainer.getValue("cardNumber") + "')]";
            waits.waitForElementVisibility(firstAvailableCard);
            return utils.isElementPresent(By.xpath(path));
        }
    }

    public void selectRememberedCard() {
        String path = "//td[contains(@class,'CARD_NUMBER')]/a[contains(text(),'"
                + scenarioDataContainer.getValue("cardNumber") + "')]";
        waits.waitForElementVisibility(firstAlertEntitiesRow);
        waits.waitForElementToBeClickableAndClick(By.xpath(path));
    }

    public void clickLinkCardToAlertArrow() {
        waits.waitForElementToBeClickableAndClick(linkCardToAlertArrow);
    }

    public void findCardByName(String cardName) {
        waits.waitForElementVisibility(cardNameField);
        cardNameField.clear();
        cardNameField.sendKeys(cardName);
        searchButton.click();
    }

    public void getFirstAvailableCard() {
        String firstCardNumber = firstAvailableToSelectCard.getText();
        String cardNumber = firstCardNumber.substring(7);
        scenarioDataContainer.putValue("cardNumber", cardNumber);
    }

    public boolean isRememberedTransactionPresent() {
        waits.waitForElementVisibility(transactionsSection);
        if (utils.isElementPresent(noRecordsFoundLabel)) {
            return false;
        } else {
            String path = "//td[contains(@class,'SOURCE_TXN_NUM')]/a[contains(text(),'"
                    + scenarioDataContainer.getValue("transactionId") + "')]";
            waits.waitForElementVisibility(firstAlertEntitiesRow);
            return utils.isElementPresent(By.xpath(path));
        }
    }

    public void selectRememberedTransaction() {
        String path = "//td[contains(@class,'SOURCE_TXN_NUM')]/a[contains(text(),'"
                + scenarioDataContainer.getValue("transactionId") + "')]";
        waits.waitForElementVisibility(firstAlertEntitiesRow);
        waits.waitForElementToBeClickableAndClick(By.xpath(path));
    }

    public void clickLinkAnotherTransactionToAlertButton() {
        waits.waitForElementToBeClickableAndClick(linkAnotherTransactionToAlertButton);
    }

    public void fillSearchCardholderNameField(String id) {
        waits.waitForElementVisibility(noRecordsFoundLabel);
        searchTransactionId.clear();
        searchTransactionId.sendKeys(id);
    }

    public void clickLinkTransactionToCurrentAlertIcon() {
        waits.waitForElementToBeClickableAndClick(linkTransactionToCurrentAlertIcon);
    }

    public void getFirstTransactionId() {
        scenarioDataContainer.putValue("transactionId", firstAvailableTransactionId.getText());
    }

    public void clickLinkEmployeeButton() {
        waits.waitForElementToBeClickableAndClick(linkEmployeeButton);
    }

    public void fillSearchEmployeeIdField(String id) {
        waits.waitForElementVisibility(noRecordsFoundLabel);
        searchEmployeeId.clear();
        searchEmployeeId.sendKeys(id);
    }

    public void selectFirstSearchedEmployee() {
        waits.waitForElementToBeClickableAndClick(firstSearchedEmployee);
    }

    public void getFirstEmployeeName() {
        waits.waitForElementVisibility(firstSearchedEmployee);
        String firstEmployee = firstSearchedEmployee.getText().substring(7);
        scenarioDataContainer.putValue("employeeName", firstEmployee);
    }

    public boolean isRememberedEmployeePresent() {
        Thread currentThread = Thread.currentThread();
        waits.waitForElementVisibility(employeeSection);
        if (utils.isElementPresent(noRecordsFoundLabel)) {
            return false;
        } else {
            String path = "//td[contains(@class,'EMPLOYEE_NAME')]/a[contains(text(),'"
                    + scenarioDataContainer.getValue("employeeName" + currentThread.getId()) + "')]";
            waits.waitForElementVisibility(firstAvailableEmployeeName);
            return utils.isElementPresent(By.xpath(path));
        }
    }

    public void selectFirstCheckbox() {
        waits.waitForElementToBeClickableAndClick(firstAvailableCheckbox);
    }

    public void getFirstAvailableEmployeeName() {
        scenarioDataContainer.putValue("employeeName", firstAvailableEmployeeName.getText());
    }

    public void clickLinkEmployeeToNewAlertIcon() {
        waits.waitForElementToBeClickableAndClick(linkEmployeeToNewAlertIcon);
    }

    public void fillRequiredToCreateNewAlertFields() {
        waits.waitForElementVisibility(descriptionField);
        String uniqueText = utils.getTextWithUniqueTimestamp("BEAST text");
        descriptionField.sendKeys(uniqueText);
        scenarioDataContainer.putValue("sampleText", uniqueText);
        waits.waitForElementToBeClickableAndClick(continueButton);
        scoreField.sendKeys("5");
        waits.waitForElementToBeClickableAndClick(saveButton);
    }

    public void selectFirstAvailableEmployee() {
        waits.waitForElementToBeClickableAndClick(firstAvailableEmployeeName);
    }

    public void clickLinkEventToCurrentAlertArrow() {
        waits.waitForElementToBeClickableAndClick(linkEventToCurrentAlertArrow);
    }

    public void fillSearchEventIdField(String id) {
        waits.waitForElementVisibility(noRecordsFoundLabel);
        searchEventId.clear();
        searchEventId.sendKeys(id);
    }

    public void clickLinkAssociatedPartyButton() {
        waits.waitForElementToBeClickableAndClick(linkAssociatedPartyButton);
    }

    public void fillSearchAssociatedPartyNameField(String id) {
        waits.waitForElementVisibility(noRecordsFoundLabel);
        searchAssociatedPartyName.clear();
        searchAssociatedPartyName.sendKeys(id);
    }

    public void getFirstAssociatedPartyName() {
        scenarioDataContainer.putValue("associatedPartyName", firstAssociatedParty.getText());
    }

    public void selectFirstSearchedAssociatedParty() {
        waits.waitForElementToBeClickableAndClick(firstAssociatedParty);
    }

    public boolean isRememberedAssociatedPartyPresent() {
        waits.waitForElementVisibility(otherAssociatePartySection);
        if (utils.isElementPresent(noRecordsFoundLabel)) {
            return false;
        } else {
            String path = "//td[contains(@class,'ASSOCIATED_PARTY_NAME')]/a[contains(text(),'"
                    + scenarioDataContainer.getValue("associatedPartyName") + "')]";
            waits.waitForElementVisibility(firstAssociatedParty);
            return utils.isElementPresent(By.xpath(path));
        }
    }

    public void selectRememberedAssociatedParty() {
        String path = "//td[contains(@class,'ASSOCIATED_PARTY_NAME')]/a[contains(text(),'"
                + scenarioDataContainer.getValue("associatedPartyName") + "')]";
        waits.waitForElementToBeClickableAndClick(By.xpath(path));
    }

    public void getFirstAvailableCustomerNameInCustomersTab() {
        waits.waitForElementVisibility(firstAlertEntitiesRow);
        scenarioDataContainer.putValue("customerName", firstCustomerName.getText());
    }

    public void getFirstAvailableAccountIdInAccountsTab() {
        waits.waitForElementVisibility(firstAlertEntitiesRow);
        scenarioDataContainer.putValue("accountId", firstAvailableToSelectAccount.getText());
    }

    public void unlinkFirstAvailableRecord() {
        waits.waitForElementToBeClickableAndClick(firstUnlinkButton);
    }

    public void getFirstAvailableTransactionNumberInTransactionsTab() {
        waits.waitForElementVisibility(firstAlertEntitiesRow);
        scenarioDataContainer.putValue("transactionId", firstAvailableTransactionId.getText());
    }

    public void getFirstAvailableCardNumberInCardsTab() {
        waits.waitForElementVisibility(firstAlertEntitiesRow);
        scenarioDataContainer.putValue("cardNumber", firstAvailableCard.getText());
    }

    public void getFirstAvailableEmployeeNameInEmployeesTab() {
        waits.waitForElementVisibility(firstAlertEntitiesRow);
        scenarioDataContainer.putValue("employeeName", firstAvailableEmployeeName.getText());
    }

    public void getFirstAvailableAssociatedPartyNameInAssociatedPartiesTab() {
        waits.waitForElementVisibility(firstAlertEntitiesRow);
        scenarioDataContainer.putValue("associatedPartyName", firstAssociatedParty.getText());
    }

    public boolean isRememberedRelationshipTypePresent() {
        String path = "//tr[1]/td[contains(@class,'LINK_TYPE')][contains(text(),'"
                + scenarioDataContainer.getValue("linkedType") + "')]";
        waits.waitForElementVisibility(firstAlertEntitiesRow);
        return utils.isElementPresent(By.xpath(path));
    }

    public void changeRelationshipType() {
        waits.waitForElementVisibility(firstLinkedType);
        String firstLinkedTypeText = firstLinkedType.getText();
        waits.waitForElementToBeClickableAndClick(firstLinkedTypeCloud);
        waits.waitForElementToBeClickableAndClick(linkedTypeDropdown);
        if (firstLinkedTypeText.equals("Referential Information")) {
            waits.waitForElementToBeClickableAndClick(linkedTypeEvidence);
            scenarioDataContainer.putValue("linkedType", "Evidence");
        } else {
            waits.waitForElementToBeClickableAndClick(linkedTypeReferentialInformation);
            scenarioDataContainer.putValue("linkedType", "Referential Information");
        }
        waits.waitForElementToBeClickableAndClick(updateRelationshipType);
    }

    public void clickLinkAssociatedPartyToCurrentAlertIcon() {
        waits.waitForElementToBeClickableAndClick(linkAssociatedPartyToCurrentAlertIcon);
    }

    public void makeTheFirstNotMainEntityTheMainOne(String entity) {
        boolean found = false;
        int row = 1;
        while (!found) {
            while (row <= 5) {
                waits.waitForElementVisibility(firstAlertEntitiesRow);
                String path = "//table[contains(@id,'Alert" + entity + "s_interactiveListTable')]/tbody/tr[" + row
                        + "]/td[14]/a[contains(text(),'Make Main')]";
                found = utils.isElementPresent(By.xpath(path));
                if (found) {
                    String stringRow = String.valueOf(row);
                    scenarioDataContainer.putValue("row", stringRow);
                    waits.waitForElementToBeClickableAndClick(By.xpath(path));
                    break;
                } else {
                    row++;
                }
            }
        }
    }

    public boolean isCustomerHasMakeMainCustomerLabel() {
        waits.waitForElementVisibility(firstAlertEntitiesRow);
        String path = "//table[contains(@id,'AlertCustomers_interactiveListTable')]/tbody/tr["
                + scenarioDataContainer.getValue("row") + "]/td[14]/a[contains(text(),'Make Main')]";
        return utils.isElementPresent(By.xpath(path));
    }

    public boolean isEntityHasMakeMainCustomerLabel(String entity) {
        waits.waitForElementVisibility(firstAlertEntitiesRow);
        String path = "//table[contains(@id,'Alert" + entity + "s_interactiveListTable')]/tbody/tr["
                + scenarioDataContainer.getValue("row") + "]/td[14]/a[contains(text(),'Make Main')]";
        return utils.isElementPresent(By.xpath(path));
    }

    public void getFirstAttachedDocumentName() {
        waits.waitForElementVisibility(firstAttachedFilesRow);
        scenarioDataContainer.putValue("documentName", firstAttachedDocumentName.getText());
    }

    public void deleteFirstAttachedDocumentUsingTrashIcon() {
        waits.waitForElementToBeClickableAndClick(firstDeleteTrashIcon);
    }

    public boolean isRememberedDocumentPresent() {
        String path = "//td[contains(@class,'AlertAttachedFile_DocumentName')]/a[contains(text(),'"
                + scenarioDataContainer.getValue("documentName") + "')]";
        return utils.isElementPresent(By.xpath(path));
    }

    public void clickAttachFileButton() {
        waits.waitForElementToBeClickableAndClick(attachFileButton);
    }

    public void fillRequiredToAttachFileFields() {
        String uniqueText = utils.getTextWithUniqueTimestamp("BEAST text");
        scenarioDataContainer.putValue("documentName", uniqueText);
        File file = new File("TestFiles/attachments/BEAST.png");
        String absolutePath = file.getAbsolutePath();
        WebElement addFile = driver.findElement(By.xpath("//input[contains(@id,'EIM_SelectFiles-file-input')]"));
        ((RemoteWebElement) addFile).setFileDetector(new LocalFileDetector());
        addFile.sendKeys(absolutePath);
    }

    public void clickLinkEmployeeToCurrentCaseIcon() {
        waits.waitForElementToBeClickableAndClick(linkEmployeeToCurrentCaseIcon);
    }

    public void createANewTaskIsThereIsNoTaskAdded() {
        if (utils.isElementPresent(noRowsFoundLabel)) {
            createNewTask();
        }
    }

    private void createNewTask() {
        Thread currentThread = Thread.currentThread();
        waits.waitForElementToBeClickableAndClick(newTaskButton);
        waits.waitForElementVisibility(taskDescriptionField);
        String uniqueText = utils.getTextWithUniqueTimestamp("BEAST text" + currentThread.getId());
        taskDescriptionField.sendKeys(uniqueText);
        waits.waitForElementVisibility(taskDueDateTime);
        taskDueDateTime.sendKeys(utils.getSampleDate());
        waits.waitForElementToBeClickableAndClick(saveButton);
    }

    public void attachDocumentIfThereIsNoAttachmentAdded() {
        if (utils.isElementPresent(noRowsFoundLabel)) {
            waits.waitForElementToBeClickableAndClick(attachFileButton);
            File file = new File("TestFiles/attachments/BEAST.png");
            String absolutePath = file.getAbsolutePath();
            WebElement addFile = driver.findElement(By.xpath("//input[contains(@id,'EIM_SelectFiles-file-input')]"));
            ((RemoteWebElement) addFile).setFileDetector(new LocalFileDetector());
            addFile.sendKeys(absolutePath);
            waits.waitForElementToBeClickableAndClick(saveButton);
        }
    }

    public void linkCustomerIfThereIsNoCustomerLinked(String customerId) {
        waits.waitForElementVisibility(customersSection);
        if (utils.isElementPresent(noRecordsFoundLabel)) {
            JavascriptExecutor js = (JavascriptExecutor) driver;
            js.executeScript("scroll(250, 0)");
            waits.waitForElementToBeClickableAndClick(linkCustomerToAlertArrow);
            waits.waitForElementVisibility(customerIdField);
            customerIdField.clear();
            customerIdField.sendKeys(customerId);
            searchButton.click();
            waits.waitForElementToBeClickableAndClick(firstAvailableToSelectCustomer);
        }
    }

    public void linkCustomerIfThereIsLessThanTwoCustomerLinked(String customerId) {
        String secondTableRowPath = "//form/div/table/tbody/tr[2]";
        if (!utils.isElementPresent(noRecordsFoundLabel)) {
            waits.waitForElementVisibility(firstAlertEntitiesRow);
        }
        if (!utils.isElementPresent(By.xpath(secondTableRowPath))) {
            for (int i = 1; i < 3; i++) {
                waits.waitForElementVisibility(customersSection);
                waits.waitForElementToBeClickableAndClick(linkCustomerToAlertArrow);
                waits.waitForElementVisibility(customerIdField);
                customerIdField.clear();
                customerIdField.sendKeys("%" + customerId + i + "%");
                searchButton.click();
                waits.waitForElementToBeClickableAndClick(firstAvailableToSelectCustomer);
            }
        }
    }

    public void linkAccountIfThereIsNoAccountLinked(String accountName) {
        waits.waitForElementVisibility(accountsSection);
        if (utils.isElementPresent(noRecordsFoundLabel)) {
            waits.waitForElementToBeClickableAndClick(linkAccountToAlertArrow);
            waits.waitForElementVisibility(accountNameField);
            accountNameField.clear();
            accountNameField.sendKeys(accountName);
            searchButton.click();
            waits.waitForElementToBeClickableAndClick(firstAvailableToSelectAccount);
        }
    }

    public void linkTransactionIfThereIsNoTransactionLinked(String id) {
        waits.waitForElementVisibility(transactionsSection);
        if (utils.isElementPresent(noRecordsFoundLabel)) {
            waits.waitForElementToBeClickableAndClick(linkAnotherTransactionToAlertButton);
            waits.waitForElementVisibility(noRecordsFoundLabel);
            searchTransactionId.clear();
            searchTransactionId.sendKeys(id);
            waits.waitForElementToBeClickableAndClick(searchButton);
            waits.waitForElementToBeClickableAndClick(firstCheckboxButton);
            waits.waitForElementToBeClickableAndClick(linkTransactionToCurrentAlertIcon);
            waits.waitForElementToBeClickableAndClick(entitiesTab);
            waits.waitForElementToBeClickableAndClick(transactionsTab);
        }
    }

    public void linkCardIfThereIsNoCardLinked(String cardName) {
        waits.waitForElementVisibility(cardsSection);
        if (utils.isElementPresent(noRecordsFoundLabel)) {
            waits.waitForElementToBeClickableAndClick(linkCardToAlertArrow);
            waits.waitForElementVisibility(cardNameField);
            cardNameField.clear();
            cardNameField.sendKeys(cardName);
            searchButton.click();
            waits.waitForElementToBeClickableAndClick(firstAvailableToSelectCard);
        }
    }

    public void linkEmployeeIfThereIsNoEmployeeLinked(String id) {
        waits.waitForElementVisibility(employeeSection);
        if (utils.isElementPresent(noRecordsFoundLabel)) {
            waits.waitForElementToBeClickableAndClick(linkEmployeeButton);
            waits.waitForElementVisibility(noRecordsFoundLabel);
            searchEmployeeId.clear();
            searchEmployeeId.sendKeys(id);
            waits.waitForElementToBeClickableAndClick(searchButton);
            waits.waitForElementToBeClickableAndClick(firstSearchedEmployee);
        }
    }

    public void linkEmployeeIfThereIsLessThanTwoEmployeeLinked(String employeeId) {
        String secondTableRowPath = "//form/div/table/tbody/tr[2]";
        if (!utils.isElementPresent(noRecordsFoundLabel)) {
            waits.waitForElementVisibility(firstAlertEntitiesRow);
        }
        if (!utils.isElementPresent(By.xpath(secondTableRowPath))) {
            for (int i = 0; i < 2; i++) {
                waits.waitForElementVisibility(employeeSection);
                waits.waitForElementToBeClickableAndClick(linkEmployeeButton);
                waits.waitForElementVisibility(searchEmployeeId);
                searchEmployeeId.clear();
                searchEmployeeId.sendKeys("%" + employeeId + i + "%");
                searchButton.click();
                waits.waitForElementToBeClickableAndClick(firstSearchedEmployee);
            }
        }
    }

    public void linkAssociatedPartyIfThereIsNoAssociatedPartyLinked(String id) {
        waits.waitForElementVisibility(otherAssociatePartySection);
        if (utils.isElementPresent(noRecordsFoundLabel)) {
            waits.waitForElementToBeClickableAndClick(linkAssociatedPartyButton);
            searchAssociatedPartyName.clear();
            searchAssociatedPartyName.sendKeys(id);
            waits.waitForElementToBeClickableAndClick(searchButton);
            waits.waitForElementToBeClickableAndClick(firstAvailableCheckbox);
            waits.waitForElementToBeClickableAndClick(linkAssociatedPartyToCurrentAlertIcon);
            waits.waitForElementToBeClickableAndClick(subjectsTab);
            waits.waitForElementToBeClickableAndClick(otherAssociatedPartiesTab);
        }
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

    public boolean isKeyActionsSectionEmpty() {
        return !utils.isElementPresent(keyActionSectionContainsButtons);
    }

    public boolean isSaveButtonPresent() {
        return utils.isElementPresent(saveButton);
    }

    public boolean isAddNoteButtonPresent() {
        return utils.isElementPresent(addNoteToAlertButton);
    }

    public boolean isAddTaskButtonPresent() {
        return utils.isElementPresent(addTaskButton);
    }

    public boolean isLinkEntityToAlertButtonPresentInEntityTab(String entity) {
        String buttonPath = "";
        String sectionPath = "";
        if (entity.equals("CB Transaction")) {
            buttonPath = "//span[contains(@id,'Link')]/img[contains(@alt,'" + entity + "')]";
            sectionPath = "//div[contains(@class,'screenCellContent')]/div[contains(@id,'"
                    + entity.replaceAll("\\s", "") + "')]";
        } else {
            String lowerEntity = entity.toLowerCase();
            buttonPath = "//span[contains(@id,'Link')][contains(@id,'ToAlert')]/img[contains(@alt,'"
                    + lowerEntity + "')]";
            sectionPath = "//div[contains(@class,'screenCellContent')]/div[contains(@id,'" + entity + "')]";
        }
        waits.waitForElementVisibility(By.xpath(sectionPath));
        return utils.isElementPresent(By.xpath(buttonPath));
    }

    public boolean isLinkEntityToAlertButtonPresentInSubjectsTab(String entity) {
        if (entity.equals("Associated Party")) {
            entity = "AssociatedParties";
        } else if (entity.equals("Counterparty")) {
            entity = "Counterparties";
        }
        String sectionPath = "//div[contains(@class,'screenCellContent')]/div[contains(@id,'" + entity + "')]";
        waits.waitForElementVisibility(By.xpath(sectionPath));
        String buttonPath = "//img[contains(@src,'imgs/Link.png')][contains(@alt,'" + entity + "')]";
        return utils.isElementPresent(By.xpath(buttonPath));
    }

    public boolean isLinkEntityToAlertButtonPresentInContentTab(String entity) {
        String path = "";
        if (entity.equals("File")) {
            path = "//span[contains(@id,'Alert')]/img[contains(@alt,'" + entity + "')]";
        } else if (entity.equals("Note") || entity.equals("Email")) {
            String lowerEntity = entity.toLowerCase();
            path = "//span[contains(@id,'Alert')]/img[contains(@alt,'" + lowerEntity + "')]";
        }
        return utils.isElementPresent(By.xpath(path));
    }

    public boolean isAddFileToAlertButtonPresentInContentTab() {
        return utils.isElementPresent(attachFileButton);
    }

    public boolean isSendEmailButtonPresentInContentTab() {
        return utils.isElementPresent(sendEmailIcon);
    }

    public boolean isSendNotificationButtonPresentInContentTab() {
        return utils.isElementPresent(sendNotificationIcon);
    }

    public void createNewTaskIfThereIsNoTaskAssignedToUserAdded(String user) {
        Boolean found = false;
        int counter = 1;
        if (utils.isElementPresent(noRowsFoundLabel)) {
            createNewTask();
        } else {
            while (!found) {
                if (utils.isElementPresent(nextResultPage)) {
                    String currentPage = "//span[contains(@class,'currentPageNumber')][contains(text(),'"
                            + counter + "')]";
                    waits.waitForElementVisibility(By.xpath(currentPage));
                }
                counter++;
                for (int i = 2; i < 7; i++) {
                    String userPath = "//table/tbody/tr[" + i + "]/td[7][contains(text(),'" + user + "')]";
                    waits.waitForElementVisibility(firstTaskResultRow);
                    found = utils.isElementPresent(By.xpath(userPath));
                    if (found) {
                        break;
                    }
                }
                if (!found && utils.isElementPresent(nextResultPage)) {
                    nextResultPage.click();
                } else if (!found) {
                    createNewTask();
                    break;
                }
            }
        }
    }

    public void getTaskDescriptionFromFirstAvailableTaskAssignedToUser(String user) {
        Thread currentThread = Thread.currentThread();
        if (user.equals("L1 Analyst - external CC") || user.equals("L1 Supervisor - external CC")) {
            user = "ISP " + user;
        }
        Boolean found = false;
        int counter = 1;
        while (!found) {
            if (utils.isElementPresent(nextResultPage)) {
                String currentPage = "//span[contains(@class,'currentPageNumber')][contains(text(),'"
                        + counter + "')]";
                waits.waitForElementVisibility(By.xpath(currentPage));
            }
            for (int i = 2; i < 7; i++) {
                String userPath = "//table/tbody/tr[" + i + "]/td[7][text()='" + user + "']";
                waits.waitForElementVisibility(firstTaskResultRow);
                found = utils.isElementPresent(By.xpath(userPath));
                if (found) {
                    String taskDescriptionPath = "//tr[contains(@id,'AlertTask')][contains(@id,'"
                            + (i - 2) + "')]/td[5]/a";
                    WebElement taskDescription = driver.findElement(By.xpath(taskDescriptionPath));
                    scenarioDataContainer.putValue("taskDescription"
                            + currentThread.getId(), taskDescription.getText());
                    break;
                }
            }
            if (!found && utils.isElementPresent(nextResultPage)) {
                waits.waitForElementToBeClickableAndClick(nextResultPage);
            }
        }
    }

    public void deleteRememberedTaskUsingTrashIcon() {
        Thread currentThread = Thread.currentThread();
        Boolean found = false;
        int counter = 1;
        while (!found) {
            if (utils.isElementPresent(nextResultPage)) {
                String currentPage = "//span[contains(@class,'currentPageNumber')][contains(text(),'"
                        + counter + "')]";
                waits.waitForElementVisibility(By.xpath(currentPage));
            }
            for (int i = 2; i < 7; i++) {
                String userPath = "//table/tbody/tr[" + i + "]/td[5]/a[contains(text(),'"
                        + scenarioDataContainer.getValue("taskDescription" + currentThread.getId()) + "')]";
                waits.waitForElementVisibility(firstTaskResultRow);
                found = utils.isElementPresent(By.xpath(userPath));
                if (found) {
                    String checkboxPath = "//form[1]/table/tbody/tr[" + i + "]/td[1]";
                    waits.waitForElementToBeClickableAndClick(By.xpath(checkboxPath));
                    clickTrashIcon();
                    break;
                }
            }
            if (!found && utils.isElementPresent(nextResultPage)) {
                waits.waitForElementToBeClickableAndClick(nextResultPage);
            }
        }
    }

    public void searchRememberedCustomerNameUsingSubsearcher() {
        waits.waitForElementToBeClickable(customerIdFilterCell);
        customerIdFilterCell.clear();
        waits.waitForElementToBeClickable(customerNameFilterCell);
        customerNameFilterCell.clear();
        waits.waitForElementToBeClickable(customerNameFilterCell);
        Thread currentThread = Thread.currentThread();
        customerNameFilterCell.sendKeys(scenarioDataContainer.getValue("customerName"
                + currentThread.getId()));
        if (!utils.isElementPresent(noRecordsFound)) {
            waits.waitForElementVisibility(firstEntityRow);
        }
    }

    public void openOtherEmployeeAttributesSection() {
        if (utils.isElementPresent(otherEmployeeAttributesSectionPlusIcon)) {
            waits.waitForElementToBeClickableAndClick(otherEmployeeAttributesSectionPlusIcon);
        }
    }

    public void selectOrgUnit(String orgUnit) {
        waits.waitForElementToBeClickableAndClick(orgUnitDropdown);
        String path = "//select[contains(@name,'ORGUNIT_ID')]/option[contains(text(),'" + orgUnit + "')]";
        waits.waitForElementToBeClickableAndClick(By.xpath(path));
    }

    public void searchRememberedAssociatedPartyNameUsingSubsearcher() {
        waits.waitForElementVisibility(associatedPartyNameFilterCell);
        associatedPartyNameFilterCell.clear();
        refreshButton.click();
        waits.waitForElementToBeClickable(associatedPartyNameFilterCell);
        associatedPartyNameFilterCell.clear();
        associatedPartyNameFilterCell.sendKeys(scenarioDataContainer.getValue("associatedPartyName"));
        refreshButton.click();
    }

    public void searchRememberedTransactionIdUsingSubsearcher() {
        waits.waitForElementVisibility(transactionIdFilterCell);
        transactionIdFilterCell.clear();
        waits.waitForElementToBeClickable(transactionIdFilterCell);
        transactionIdFilterCell.clear();
        transactionIdFilterCell.sendKeys(scenarioDataContainer.getValue("transactionId"));
        refreshButton.click();
        waits.waitForElementVisibility(firstEntityRow);
    }

    public void searchRememberedAccountIdUsingSubsearcher() {
        waits.waitForElementVisibility(accountIdFilterCell);
        waits.waitForElementToBeClickable(accountIdFilterCell);
        accountIdFilterCell.clear();
        accountIdFilterCell.sendKeys(scenarioDataContainer.getValue("accountId"));
        refreshButton.click();
        waits.waitForElementVisibility(firstEntityRow);
    }

    public void unlinkRememberedTransaction() {
        String path = "//tr[contains(@id,'" + scenarioDataContainer.getValue("transactionId")
                + "')]/td[contains(@class,'UNLINK')]/a";
        waits.waitForElementToBeClickableAndClick(By.xpath(path));
    }

    public void countDisplayingRecords() {
        int counter = 0;
        String path = "//div[contains(@id,'EntityAlertTransactions')]//tr/td[contains(@class,'SOURCE_TXN_NUM')]"
                + "/a[contains(text(),'')]";
        counter = driver.findElements(By.xpath(path)).size();
    }

    public void makeSureThatTransactionViewIsSetTo(String view) {
        waits.waitForElementToBeClickableAndClick(selectTransactionViewArrow);
        if (view.equals("Transactions")) {
            waits.waitForElementToBeClickableAndClick(standardTransactionOption);
        } else if (view.equals("CB Transactions")) {
            waits.waitForElementToBeClickableAndClick(cbTransactionOption);
        }
    }

    public void accessFirstNotLockedTask() {
        boolean found = false;
        while (!found) {
            for (int i = 2; i < 7; i++) {
                By firstNotLockedUserPath = By.xpath("(//table[contains(@id,'Task')]/tbody/tr[" + i
                        + "]/td[2][not(.//img)])[1]");
                By firstNotLockedDescriptionPath = By.xpath("(//table/tbody/tr[" + i + "]/td[5]/a)[1]");
                waits.waitForElementToBeClickable(firstTaskResultRow);
                while (!utils.isElementPresent(firstNotLockedUserPath) && i == 6) {
                    waits.waitForElementToBeClickableAndClick(nextResultPage);
                }
                if (utils.isElementPresent(firstNotLockedUserPath)) {
                    waits.waitForElementToBeClickableAndClick(firstNotLockedDescriptionPath);
                    if (utils.isElementPresent(lockedWarning)) {
                        backButton.click();
                    } else {
                        found = true;
                        break;
                    }
                }
            }
        }
    }

    public void makeSureThatAlertDetailsAreDisplayed() {
        if (!utils.isElementPresent(alertDetailHeader) || utils.isElementPresent(alertScoreTabSelected)) {
            waits.waitForElementToBeClickableAndClick(alertManagementTab);
        }
    }

    public void selectFirstNotLockedEmployee() {
        waits.waitForElementVisibility(endOfInteractiveTable);
        int amountOfRows = countDisplayedEmployeeRows();
        boolean found = false;
        Thread currentThread = Thread.currentThread();
        while (!found) {
            waits.waitForElementVisibility(endOfInteractiveTable);
            for (int i = 1; i < amountOfRows; i++) {
                String employeeNamePath = "(//td[contains(concat(' ',normalize-space(@class),' '),"
                        + "'EMPLOYEE')]/a)[" + i + "]";
                waits.waitForElementVisibility(By.xpath(employeeNamePath));
                WebElement employeeName = driver.findElement(By.xpath(employeeNamePath));
                String temp = employeeName.getText();
                scenarioDataContainer.putValue("employeeName" + currentThread.getId(),
                        employeeName.getText().substring(7));
                waits.waitForElementToBeClickableAndClick(By.xpath(employeeNamePath));
                if (isErrorOrWarningMessagePresent()) {
                    waits.waitForElementToBeClickableAndClick(searchButton);
                    if (i == 20 && utils.isElementPresent(nextButton)) {
                        nextButton.click();
                        amountOfRows = countDisplayedEmployeeRows();
                    }
                } else {
                    found = true;
                    break;
                }
            }
        }
    }

    public int countDisplayedEmployeeRows() {
        int counter = 0;
        String path = "//div[contains(@id,'EmployeeSearch')]//tr/td[contains(@class,'EMPLOYEE')]"
                + "/a[contains(text(),'')]";
        counter = driver.findElements(By.xpath(path)).size();
        return counter;
    }

    public void searchRememberedEmployeeNameUsingSubsearcher() {
        waits.waitForElementToBeClickable(employeeIdFilterCell);
        employeeIdFilterCell.clear();
        waits.waitForElementToBeClickable(employeeNameFilterCell);
        employeeNameFilterCell.clear();
        waits.waitForElementToBeClickable(employeeNameFilterCell);
        Thread currentThread = Thread.currentThread();
        employeeNameFilterCell.sendKeys(scenarioDataContainer.getValue("employeeName" + currentThread.getId()));
    }

    public void countDisplayedRecords(String entity) {
        int counter = 0;
        Thread currentThread = Thread.currentThread();
        String customerPath = "//div[contains(@id,'AlertCustomers')]//tr"
                + "/td[contains(@class,'CUSTOMER_SOURCE_REF_ID')][contains(text(),'"
                + scenarioDataContainer.getValue("customerId" + currentThread.getId()) + "')]";
        String assoPartyPath = "//div[contains(@id,'AssociatedParties')]//tr"
                + "/td[contains(@class,'ASSOCIATED_PARTY_NAME')]/a[contains(text(),'"
                + scenarioDataContainer.getValue("assoPartyName" + currentThread.getId()) + "')]";
        String employeePath = "//tr/td[contains(@class,'EMPLOYEE_NAME')]"
                + "/a[contains(text(),'" + scenarioDataContainer.getValue("employeeName"
                + currentThread.getId()) + "')]";
        String path = "";
        switch (entity.toLowerCase()) {
            case "customer":
                path = customerPath;
                break;
            case "associated party":
                path = assoPartyPath;
                break;
            case "employee":
                path = employeePath;
                System.out.println("EEE empl path: " + employeePath);
                break;
            default:
                break;
        }
        counter = driver.findElements(By.xpath(path)).size();
        String stringCounter = String.valueOf(counter);
        scenarioDataContainer.putValue("numberOfRecords" + currentThread.getId(), stringCounter);
    }

    public boolean isCorrectNumberOfRecordsPresent(String entity) {
        Thread currentThread = Thread.currentThread();
        int counter = 0;
        String customerPath = "//div[contains(@id,'AlertCustomers')]//tr"
                + "/td[contains(@class,'CUSTOMER_SOURCE_REF_ID')][contains(text(),'"
                + scenarioDataContainer.getValue("customerId" + currentThread.getId()) + "')]";
        String assoPartyPath = "//div[contains(@id,'AssociatedParties')]//tr"
                + "/td[contains(@class,'ASSOCIATED_PARTY_NAME')]/a[contains(text(),'"
                + scenarioDataContainer.getValue("assoPartyName" + currentThread.getId()) + "')]";
        String employeePath = "//div[contains(@id,'employee')]//tr/td[contains(@class,'EMPLOYEE_NAME')]"
                + "/a[contains(text(),'" + scenarioDataContainer.getValue("employeeName"
                + currentThread.getId()) + "')]";
        String path = "";
        switch (entity.toLowerCase()) {
            case "customer":
                path = customerPath;
                break;
            case "associated party":
                path = assoPartyPath;
                break;
            case "employee":
                path = employeePath;
                break;
            default:
                break;
        }
        String stringNumberOfRecords = scenarioDataContainer.getValue("numberOfRecords" + currentThread.getId());
        Integer numberOfRecords = Integer.valueOf(stringNumberOfRecords);
        counter = driver.findElements(By.xpath(path)).size();
        return (counter == numberOfRecords - 1);
    }

    public void editAlertField(String fieldName) {
        switch (fieldName.toLowerCase()) {
            case "description":
                String uniqueText = utils.getTextWithUniqueTimestamp("BEAST text");
                descriptionField.clear();
                descriptionField.sendKeys(uniqueText);
                scenarioDataContainer.putValue("alertDescription", uniqueText);
                break;
            case "due date":
                String dueDate = getRandomDate();
                dueDateField.clear();
                dueDateField.sendKeys(dueDate);
                scenarioDataContainer.putValue("alertDueDate", dueDate);
                break;
            default:
                break;
        }
    }

    private String getRandomDate() {
        String randomNumDay = String.valueOf(ThreadLocalRandom.current().nextInt(1, 9));
        String randomNumMonth = String.valueOf(ThreadLocalRandom.current().nextInt(1, 9));
        String randomNumYear = String.valueOf(ThreadLocalRandom.current().nextInt(2000, 2021));
        if (randomNumDay.length() == 1) {
            randomNumDay = "0" + randomNumDay;
        }
        if (randomNumMonth.length() == 1) {
            randomNumMonth = "0" + randomNumMonth;
        }
        String randomDate = randomNumDay + "/" + randomNumMonth + "/" + randomNumYear;
        return randomDate;
    }

    public boolean isDataEnteredDuringEditionPresent(String fieldName) {
        Boolean result = false;
        switch (fieldName.toLowerCase()) {
            case "description":
                String alertDescription = scenarioDataContainer.getValue("alertDescription");
                String descriptionPath = "//textarea[contains(@name,'ALERT_TEXT')][contains(text(),'"
                        + alertDescription + "')]";
                result = utils.isElementPresent(By.xpath(descriptionPath));
                break;
            case "due date":
                String dueDate = scenarioDataContainer.getValue("alertDueDate");
                String dueDatePath = "//input[contains(@name,'DUE_DATE')][contains(@value,'" + dueDate + "')]";
                result = utils.isElementPresent(By.xpath(dueDatePath));
                break;
            default:
                System.out.println("Error. None of the values matched the switch loop.");
                break;
        }
        return result;
    }

    public boolean isCorrectAssignmentPresent(String user) {
        String assignmentPath = "//span[contains(@class,'AssignedTo')]//input[contains(@value,'" + user + "')]";
        return utils.isElementPresent(By.xpath(assignmentPath));
    }

    public void chooseActionOnSave(String actionOnSave) {
        switch (actionOnSave.toLowerCase()) {
            case "get next alert":
                waits.waitForElementToBeClickableAndClick(getNextAlertCheckbox);
                break;
            case "stay on this alert":
                waits.waitForElementToBeClickableAndClick(stayOnThisAlertCheckbox);
                break;
            case "go to case details":
                waits.waitForElementToBeClickableAndClick(goToCaseDetailsCheckbox);
                break;
            default:
                System.out.println("Action not found");
                break;
        }
    }

    public void selectReason(String reason) {
        waits.waitForElementToBeClickableAndClick(reasonDropdown);
        String reasonOptionPath = "//select[contains(@name,'REASON_CODE')]/option[contains(text(),'" + reason + "')]";
        waits.waitForElementToBeClickableAndClick(By.xpath(reasonOptionPath));
    }

    public boolean isCaseWithRememberedNamePresent() {
        Thread currentThread = Thread.currentThread();
        String caseName = scenarioDataContainer.getValue("caseName" + currentThread.getId());
        if (caseName.length() > 25) {
            caseName = caseName.substring(0,25);
        }
        String caseNamePath = "//input[contains(@name,'CASE_NAME')][contains(@value,'" + caseName + "')]";
        return utils.isElementPresent(By.xpath(caseNamePath));
    }

    public void fillSearchCaseIdField(String id) {
        searchCaseId.clear();
        searchCaseId.sendKeys(id);
    }

    public void selectFirstNotLockedCase() {
        boolean found = false;
        while (!found) {
            for (int i = 1; i < 21; i++) {
                String firstNotLockedRecordPath = "//table[contains(@id,'SearchCase')]/tbody/tr[" + i + "]"
                        + "/td[contains(@class,'ROW_LOCK')][not(.//img)]";
                String firstNotLockedCaseNamePath = "//table[contains(@id,'SearchCase')]/tbody/tr[" + i
                        + "]/td[contains(@class,'SELECT_CASE')]/a";
                waits.waitForElementToBeClickable(firstAvailableToSelectCase);
                if (!utils.isElementPresent(By.xpath(firstNotLockedRecordPath)) && i == 20) {
                    waits.waitForElementToBeClickableAndClick(nextResultPage);
                } else if (utils.isElementPresent(By.xpath(firstNotLockedRecordPath))
                        && utils.isElementPresent(By.xpath(firstNotLockedCaseNamePath))) {
                    getCaseName(i);
                    waits.waitForElementToBeClickableAndClick(By.xpath(firstNotLockedCaseNamePath));
                    found = true;
                    break;
                }
            }
        }
    }

    private String getCaseName(int i) {
        String caseName = driver.findElement(By.xpath("//table/tbody/tr["
                + i + "]/td[contains(@class,'CASE')]/a")).getText();
        if (caseName.substring(0, 7).equals("Select:")) {
            caseName = caseName.substring(7);
        }
        Thread currentThread = Thread.currentThread();
        scenarioDataContainer.putValue("caseName" + currentThread.getId(), caseName);
        return caseName;
    }

    public void fillCaseNameField() {
        waits.waitForElementVisibility(caseNameField);
        caseNameField.clear();
        String uniqueText = utils.getTextWithUniqueTimestamp("BEAST text");
        caseNameField.sendKeys(uniqueText);
        Thread currentThread = Thread.currentThread();
        scenarioDataContainer.putValue("caseName" + currentThread.getId(), uniqueText);
    }

    public void clickContinue() {
        continueButton.click();
    }
}