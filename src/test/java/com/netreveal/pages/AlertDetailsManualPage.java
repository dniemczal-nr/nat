package com.netreveal.pages;

import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.interactions.Actions;
import org.openqa.selenium.support.FindBy;

import java.sql.Timestamp;

public class AlertDetailsManualPage extends CommonNetRevealPage<AlertDetailsManualPage> {

    @FindBy(xpath = "//div[contains(@class,'success')]")
    private WebElement successLabel;

    @FindBy(xpath = "//a[contains(@id,'AlertKeyActiontab')]")
    private WebElement alertStatus;

    @FindBy(xpath = "//input[contains(@name,'ALERT_IDENTIFIER')]")
    private WebElement alertIdentifier;

    @FindBy(xpath = "//span[contains(@id,'AssingAlert')]")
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

    @FindBy(xpath = "//input[contains(@id,'LinkAlertToCase_1__2')]")
    private WebElement stayOnThisAlertCheckBox;

    @FindBy(xpath = "//input[contains(@id,'LinkAlertToCase_1__0')]")
    private WebElement goToCaseDetailsCheckBox;

    @FindBy(xpath = "//input[contains(@id,'LinkAlertToCase_1__1')]")
    private WebElement getNextAlertCheckBox;

    @FindBy(xpath = "//span[contains(@id,'LinkCardToAlert')]")
    private WebElement linkCardToNewAlertButton;

    @FindBy(xpath = "//input[contains(@name,'CARD_HOLDER_NAME')]")
    private WebElement searchCardName;

    @FindBy(xpath = "//span[contains(@id,'Search')][contains(text(),'Search')]")
    private WebElement searchButton;

    @FindBy(xpath = "(//td[contains(concat('',normalize-space(@class),' '),'SELECT_CARD')]/a)[1]")
    private WebElement firstAvailableCard;

    @FindBy(xpath = "(//td[contains(concat('',normalize-space(@class),' '),'CARD_NUMBER')]/a)[1]")
    private WebElement cardIdentifier;

    @FindBy(xpath = "//a[contains(text(),'Manual Alert Details')]")
    private WebElement manualAlertDetails;

    @FindBy(xpath = "//div[contains(@class,'warning')]")
    private WebElement warning;

    @FindBy(xpath = "(//td[contains(@class,'check')]/input[contains(@type,'checkbox')])[1]")
    private WebElement firstCheckboxButton;

    private static final String sKeyActionTabIdString = "AML_AlertsDetails_AMLOpenForCust_v45AML_OpenAMLALertsKey"
            + "Actions100_dd_icon";
    @FindBy(id = sKeyActionTabIdString)
    private WebElement keyActionTab;

    @FindBy(xpath = "//a[contains(@id,'AMLOpen')]")
    private WebElement openAmlAlertsTab;

    @FindBy(xpath = "//input[contains(@id,'userName')]")
    private WebElement groupNameField;

    @FindBy(xpath = "(//td[contains(@class,'NameResults')]/a)[1]")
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

    @FindBy(xpath = "(//td[contains(@class,'AlertTasks_Description')]/a)[1]")
    private WebElement firstTaskDescription;

    @FindBy(xpath = "//span[contains(@id,'LinkAnotherAlertToTask')]/img")
    private WebElement linkAnotherAlertToTaskButton;

    @FindBy(xpath = "//input[contains(@id,'SearchAlertsToLinkTask')]")
    private WebElement searchAlertIdToLink;

    @FindBy(xpath = "(//input[contains(@name,'checkedRow')])[1]")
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

    private String succesLabelCorrect = "CFG-20009 - Workflow action completed.";

    private Timestamp timestamp = new Timestamp(System.currentTimeMillis());

    private String sampleText = "BEAST text " + timestamp;

    private String sampleDate = "30/04/2025 00:00:00";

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
        waits.waitForElementVisibility(getHeader());
        String alertId = alertIdentifier.getAttribute("value");
        scenarioDataContainer.putValue("alertId", alertId);
    }

    public void comeBackToAllAlertsPage() {
        waits.waitForElementToBeClickableAndClick(backButton);
    }

    public void selectAlertAction(String action) {
        String path = "//span[contains(text(),'" + action + "')]";
        if (utils.isElementPresent(firstAction)) {
            keyAction((WebElement) By.xpath(path));
        } else {
            waits.waitForElementToBeClickableAndClick(By.xpath(path));
        }
    }

    private void keyAction(WebElement action) {
        waits.waitForElementToBeClickable(firstAction);
        new Actions(driver)
                .moveToElement(firstAction)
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
        waits.waitForElementToBeClickableAndClick(firstAvailableCard);
    }

    public void getCardId() {
        String cardId = cardIdentifier.getText();
        scenarioDataContainer.putValue("cardId", cardId);
    }

    public void chooseCheckbox(String checkbox) {
        switch (checkbox.toLowerCase()) {
            case "stay on this alert":
                waits.waitForElementToBeClickableAndClick(stayOnThisAlertCheckBox);
                break;
            case "go to case details":
                waits.waitForElementToBeClickableAndClick(goToCaseDetailsCheckBox);
                break;
            case "get next alert":
                waits.waitForElementToBeClickableAndClick(getNextAlertCheckBox);
                break;
            default:
                System.out.println("Checkbox Action Error");
        }
    }

    public void clickSave() {
        waits.waitForElementToBeClickableAndClick(saveButton);
    }

    public boolean isCorrectStatusPresent(String status) {
        String path = "//a[contains(text(),'" + status + "')]";
        return utils.isElementPresent(By.xpath(path));
    }

    public boolean isCorrectButtonPresent(String action) {
        String path = "//span[contains(text(),'" + action + "')]";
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

    public void chooseFirstAlertCheckBox() {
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
        descriptionField.sendKeys(sampleText);
        waits.waitForElementToBeClickableAndClick(updateAlertDetailsButton);
        scenarioDataContainer.putValue("sampleText", sampleText);
    }

    public boolean isTextEnteredDuringEditionPresent() {
        String updatedDescriptionFieldPath = "//textarea[contains(text(),'"
                + scenarioDataContainer.getValue("sampleText") + "')]";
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
        if (tabName.equals("Task") || tabName.equals("Tasks")) {
            tabName = "Work10";
        } else if (tabName.equals("Alert Details")) {
            tabName = "Summary";
        }
        String path = "//a[contains(@id,'AssembleViewAlertInformation')]/span[contains(@id,'" + tabName + "')]";
        waits.waitForElementToBeClickableAndClick(By.xpath(path));
    }

    public void clickNewTaskButton() {
        waits.waitForElementToBeClickableAndClick(newTaskButton);
    }

    public void fillRequiredToCreateNewTaskFields() {
        waits.waitForElementVisibility(taskDescriptionField);
        taskDescriptionField.sendKeys(sampleText);
        scenarioDataContainer.putValue("sampleText", sampleText);
        waits.waitForElementVisibility(taskDueDateTime);
        taskDueDateTime.sendKeys(sampleDate);
    }

    public boolean isCorrectTaskPresent() {
        String path = "//td[contains(@class,'AlertTasks_Description')]/a[contains(text(),'"
                + scenarioDataContainer.getValue("sampleText") + "')]";
        waits.waitForElementVisibility(getHeader());
        return utils.isElementPresent(By.xpath(path));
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
        commentNoteField.sendKeys(sampleText);
        scenarioDataContainer.putValue("sampleText", sampleText);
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
        String path = "//a[contains(@id,'AlertSubjects')][contains(text(),'" + tabName + "')]";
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
        associatedPartyLastNameField.sendKeys(sampleText);
        scenarioDataContainer.putValue("sampleText", sampleText);
    }

    public void clickSubmit() {
        waits.waitForElementToBeClickableAndClick(submitButton);
    }

    public boolean isAssociatedPartyContainsDataEnteredDuringCreating() {
        String path = "//td[contains(@class,'ASSOCIATED_PARTY_NAME')]/a[contains(text(),'"
                + scenarioDataContainer.getValue("sampleText") + "')]";
        return utils.isElementPresent(By.xpath(path));
    }

    public void selectFirstAlertToSelect() {
        waits.waitForElementToBeClickableAndClick(firstAlertToSelect);
    }

    public void getFirstSelectAlertId() {
        String firstAlertId = firstAlertToSelect.getText().substring(7);
        scenarioDataContainer.putValue("firstAlertId", firstAlertId);
    }

    public boolean isCorrectTaskLinked() {
        String path = "//td[contains(@class,'ALERT_IDENTIFIER')]/a[contains(text(),'"
                + scenarioDataContainer.getValue("firstAlertId") + "')]";
        return utils.isElementPresent(By.xpath(path));
    }
}