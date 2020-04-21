package com.netreveal.pages;

import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.interactions.Actions;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.Select;

import java.sql.Timestamp;

public class AlertDetailsManualPage extends CommonNetRevealPage<AlertDetailsManualPage> {

    @FindBy(xpath = "//div[contains(@class, 'success')]")
    private WebElement successLabel;

    @FindBy(id = "AML__ManualAlertDetails_v32__ORGUNIT_ID")
    private WebElement organizationUnitDropDown;

    @FindBy(id = "EIM_AlertKeyActiontab")
    private WebElement alertStatus;

    @FindBy(xpath = "//input[@name = \"ALERT_IDENTIFIER\"]")
    private WebElement alertIdentifier;

    @FindBy(xpath = "//span[@id=\"AML__uAssingAlert(Triage)_spanicon\"]")
    private WebElement firstAction;

    @FindBy(xpath = "//span[contains(text(),'To be Escalated to Case')]")
    private WebElement toBeEscalatedToCase;

    @FindBy(id = "AML__uLinkAlertToNewCaseFromToBeEscalatedToCase_spanicon")
    private WebElement linkToNewCase;

    @FindBy(id = "AML__uLinkAlerttoExistingCaseFromToBeEscalatedToCase_spanicon")
    private WebElement linkToExistingCase;

    @FindBy(id = "AML__uLinkAlerttoCurrentCaseFromToBeEscalatedToCase_spanicon")
    private WebElement linkToCurrentCase;

    @FindBy(xpath = "//span[contains(text(),'Close as Non Suspicious')]")
    private WebElement closeAsNonSuspicious;

    @FindBy(xpath = "//span[contains(text(),'Reopen')]")
    private WebElement reopen;

    @FindBy(xpath = "//span[contains(text(),'Unlink')]")
    private WebElement unlink;

    @FindBy(xpath = "//span[contains(text(),'Assign')]")
    private WebElement assign;

    @FindBy(xpath = "//span[contains(text(),'Close')]")
    private WebElement close;

    @FindBy(id = "EIM_AssembleViewAlertInformationEIM_AlertDetailsAssembleViewCaseInformation_Entities30_dd_icon")
    private WebElement entitiesButton;

    @FindBy(id = "EIM_AssembleViewAlertInformationEIM_AlertDetailsAssembleViewCaseInformation_Entities_CardsEIM_"
            + "AlertDetailsAssembleViewCaseInformation_Entities30_spanicon")
    private WebElement cardsTab;

    @FindBy(xpath = "//span[@id='EIM_AssembleViewAlertInformationEIM_AlertDetailsAssembleViewCaseInformation_Entities30"
            + "_spanicon']/img[@alt='Alerts, Accounts, Cards and Transactions']")
    private WebElement entitiesOverlap;

    @FindBy(xpath = "//a[@id='EIM_AlertCardstab']")
    private WebElement cardEntitiesOverlap;

    @FindBy(id = "EIM_ReasonAndCommentEdit_GetNextAlert_1__EIM_Comment_2")
    private WebElement commentFieldToBeEscalatedToCase;

    @FindBy(id = "EIM_ReasonAndCommentEdit_GetNextAlert_LinkAlToCase_1__EIM_Comment_3")
    private WebElement commentFieldLinkToNewExistingCase;

    @FindBy(xpath = "//textarea[contains(@id,'EIM_ReasonAndCommentEdit')]")
    private WebElement commentFields;

    @FindBy(xpath = "//span[contains(@id,'Save')]")
    private WebElement saveButton;

    @FindBy(id = "EIM_ReasonAndCommentEdit_GetNextAlert_1__EIM__GetNextAlert_1__1")
    private WebElement stayOnThisAlertCheckBox;

    @FindBy(id = "EIM_ReasonAndCommentEdit_GetNextAlert_LinkAlToCase_1__EIM__GetNextAlert_LinkAlertToCase_1__0")
    private WebElement goToCaseDetailsCheckBox;

    @FindBy(id = "EIM_ReasonAndCommentEdit_GetNextAlert_LinkAlToCase_1__EIM__GetNextAlert_LinkAlertToCase_1__1")
    private WebElement getNextAlertCheckBox;

    @FindBy(id = "EIM_AlertCardsEIM_LinkCardToAlert2_spanicon")
    private WebElement linkCardToNewAlertButton;

    @FindBy(xpath = "//input[contains(@id,'SearchCard')]")
    private WebElement searchCardName;

    @FindBy(id = "Search_spanicon")
    private WebElement searchButton;

    @FindBy(xpath = "(//td[contains(concat('',normalize-space(@class),' '),'SELECT_CARD')]/a)[1]")
    private WebElement firtAvailableCard;

    @FindBy(xpath = "(//td[contains(concat('',normalize-space(@class),' '),'CARD_NUMBER')]/a)[1]")
    private WebElement cardIdentifier;

    @FindBy(id = "EIM_EntityDetails_ToolbarEIM_Toolbar_Item_GoToAlertDetails110_spanicon")
    private WebElement alertDetailPageButton;

    @FindBy(xpath = "//a[contains(text(),'Linked')]")
    private WebElement keyActionLinked;

    @FindBy(xpath = "//a[contains(text(),'To be Escalated to Case')]")
    private WebElement keyActionToBeEscalatedToCase;

    @FindBy(xpath = "//a[contains(text(),'Closed Non Suspicious')]")
    private WebElement keyActionClosedNonSuspicious;

    @FindBy(xpath = "//a[contains(text(),'New')]")
    private WebElement keyActionNew;

    @FindBy(xpath = "//a[contains(text(),'Assigned')]")
    private WebElement keyActionAssigned;

    @FindBy(id = "AML__uLinkAlertToNewCaseFromToBeEscalatedToCase_spanicon")
    private WebElement linkToNewExistingCaseButton;

    @FindBy(id = "AML__uLinkAlerttoCurrentCaseFromToBeEscalatedToCase_spanicon")
    private WebElement linkToCurrentCaseButton;

    @FindBy(id = "AML__uReopenToBeEscalatedToCase_spanicon")
    private WebElement reopenButton;

    @FindBy(xpath = "//a[contains(text(),'Manual Alert Details')]")
    private WebElement manualAlertDetails;

    @FindBy(xpath = "//div[@class=\"warning\"]")
    private WebElement warning;

    @FindBy(xpath = "(//input[@name='checkedRow3749'])[1]")
    private WebElement firstCheckboxButton;

    @FindBy(xpath = "(//input[@name='checkedRow3191'])[1]")
    private WebElement firstCheckboxButtonOnOpenAmlAlertsSection;

    @FindBy(id = "AML_AlertsDetails_AMLOpenForCust_v45AML_OpenAMLAlertsCloseAsNonSuspiciousAML_OpenAMLALertsKey"
            + "Actions10_spanicon")
    private WebElement closeAsNonSuspiciousTab;

    private static final String sKeyActionTabIdString = "AML_AlertsDetails_AMLOpenForCust_v45AML_OpenAMLALertsKey"
            + "Actions100_dd_icon";
    @FindBy(id = sKeyActionTabIdString)
    private WebElement keyActionTab;

    @FindBy(id = "AML__CloseAsNonSuspiciousPopUp__AML_Comment_v45")
    private WebElement closeAsNonSuspiciousCommentField;

    @FindBy(id = "AML__CloseAsNonSuspiciousPopUpAML__CloseAsNonSuspiciousSave10_spanicon")
    private WebElement saveForCloseAsNonSuspicious;

    @FindBy(id = "(//td[contains(concat('',normalize-space(@class),' '),'ALERT_IDENTIFIER')]/a)[1]")
    private WebElement firstAlert;

    @FindBy(xpath = "(//ul[@id=\"ui-id-2\"]/li[@class=\"ui-menu-item\"]/a[contains(text(),'New')]")
    private WebElement statusNewFromListExpander;

    @FindBy(id = "AML_AlertsDetails_AMLOpenForCust_v45tab")
    private WebElement openAmlAlertsTab;

    @FindBy(xpath = "//span[@class='pairRight fieldspan_EIM_searchEIMUser_userName_8 ']"
            + "/input[@id='EIM_searchEIMUser_8__EIM_searchEIMUser_userName_8']")
    private WebElement groupNameField;

    @FindBy(xpath = "//td[@class=\"cell_EIM_AlertUserNameResults_1\"]/a")
    private WebElement groupNameButton;

    @FindBy(id = "AML_AlertsDetails_AMLOpenForCust_v45EIM_AssignAlert_AssignToMeAlert80_spanicon")
    private WebElement assignIcon;

    @FindBy(xpath = "(//td[contains(concat('',normalize-space(@class),' '),'ALERT_IDENTIFIER')]/a)[1]")
    private WebElement firstAvailableAlert;

    @FindBy(xpath = "//span[@class=\"pairLeft captionspan_AML__AssignedTo_RO_v32\"]"
            + "/label[contains(text(),'Assigned To:')]")
    private WebElement assignedToText;

    @FindBy(xpath = "//span[@class=\"pairRight fieldspan_AML__AssignedTo_RO_v32 \"]/text")
    private WebElement assignment;

    @FindBy(xpath = "//img[@class=\"SectionDivider\"]")
    private WebElement peopleAndDatesSection;

    @FindBy(xpath = "//textarea[@id=\"AML__ManualAlertDetails_v32__AML__AlertDescription_Edit_v32\"]")
    private WebElement descriptionField;

    @FindBy(id = "AML__ManualAlertDetails_v32AML__AlertUpdateSave_v321_spanicon")
    private WebElement updateAlertDetailsButton;

    @FindBy(xpath = "//img[@alt='Back ']")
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

    public boolean isOrgUnitOptionPresent(String option) {
        Select orgUnitDropDown = new Select(organizationUnitDropDown);
        try {
            orgUnitDropDown.selectByVisibleText(option);
            return true;
        } catch (Exception e) {
            return false;
        }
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

    /**
     *
     */
    public void selectAlertAction(String action) {
        switch (action.toLowerCase()) {
            case "to be escalated to case":
                waits.waitForElementToBeClickableAndClick(toBeEscalatedToCase);
                break;
            case "link to new case":
                waits.waitForElementToBeClickableAndClick(linkToNewCase);
                break;
            case "link to existing case":
                waits.waitForElementToBeClickableAndClick(linkToExistingCase);
                break;
            case "link to current case":
                waits.waitForElementToBeClickableAndClick(linkToCurrentCase);
                break;
            case "close as non suspicious":
                waits.waitForElementToBeClickableAndClick(closeAsNonSuspicious);
                break;
            case "reopen":
                waits.waitForElementToBeClickableAndClick(reopen);
                break;
            case "unlink":
                waits.waitForElementToBeClickableAndClick(unlink);
                break;
            case "assign":
                waits.waitForElementToBeClickableAndClick(assign);
                break;
            case "close":
                if (utils.isElementPresent(firstAction)) {
                    keyAction(close);
                } else {
                    waits.waitForElementToBeClickableAndClick(close);
                }
                break;
            default:
                System.out.println("Action not found");
                break;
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

    private void selectOverlapFromEntitiesTab(WebElement action) {
        waits.waitForElementToBeClickable(entitiesButton);
        new Actions(driver)
                .moveToElement(entitiesButton)
                .pause(3000)
                .moveToElement(action)
                .click(action)
                .build()
                .perform();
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
        waits.waitForElementToBeClickableAndClick(firtAvailableCard);
    }

    public void getCardId() {
        String cardId = cardIdentifier.getText();
        scenarioDataContainer.putValue("cardId", cardId);
    }

    public void goBackToMainAletsDetailsPage() {
        waits.waitForElementToBeClickableAndClick(alertDetailPageButton);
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
        switch (status.toLowerCase()) {
            case "linked":
                if (keyActionLinked.getText().equals("Linked: Key Actions")) {
                    return true;
                }
                break;
            case "to be escalated to case":
                if (keyActionToBeEscalatedToCase.getText().equals("To be Escalated to Case: Key Actions")) {
                    return true;
                }
                break;
            case "closed non suspicious":
                if (keyActionClosedNonSuspicious.getText().equals("Closed Non Suspicious: Key Actions")) {
                    return true;
                }
                break;
            case "new":
                if (keyActionNew.getText().equals("New: Key Actions")) {
                    return true;
                }
                break;
            case "assigned":
                if (keyActionAssigned.getText().equals("Assigned: Key Actions")) {
                    return true;
                }
                break;
            default:
                System.out.println("Action not found");
                break;
        }
        return false;
    }

    public boolean isCorrectButtonPresent(String action) {
        switch (action.toLowerCase()) {
            case "link to new case":
            case "link to existing case":
                if (utils.isElementPresent(linkToNewExistingCaseButton)) {
                    return true;
                }
                break;
            case "link to current case":
                if (utils.isElementPresent(linkToCurrentCaseButton)) {
                    return true;
                }
                break;
            case "reopen":
                if (utils.isElementPresent(reopenButton)) {
                    return true;
                }
                break;
            case "close as non suspicious":
                if (utils.isElementPresent(closeAsNonSuspicious)) {
                    return true;
                }
                break;
            default:
                System.out.println("Action not found");
        }
        return false;
    }

    public void manualAlertDetailsClick() {
        waits.waitForElementToBeClickableAndClick(manualAlertDetails);
    }

    public boolean isCorrectWaringPresent() {
        return utils.isElementPresent(warning);
    }

    public void closeAlertAsNonSuspicious() {
        selectOverlapFromKeyActionTab(closeAsNonSuspiciousTab);
    }

    private void selectOverlapFromKeyActionTab(WebElement action) {
        waits.waitForElementToBeClickable(keyActionTab);
        new Actions(driver)
                .moveToElement(driver.findElement(By.id(sKeyActionTabIdString)))
                .click(action)
                .build().perform();
    }

    public void fillCloseAsNonSuspiciousCommentSecion() {
        waits.waitForElementVisibility(closeAsNonSuspiciousCommentField);
        closeAsNonSuspiciousCommentField.sendKeys("BEAST comment");
    }

    public void clickSaveForCloseAsNonSuspicious() {
        waits.waitForElementToBeClickableAndClick(saveForCloseAsNonSuspicious);
    }

    public void getAlertIdAlertIdentifier() {
        String alertId = firstAlert.getText();
        scenarioDataContainer.putValue("alertId", alertId);
    }

    public void selectStatusNewFromStaustList() {
        waits.waitForElementToBeClickableAndClick(statusNewFromListExpander);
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
        waits.waitForElementToBeClickableAndClick(groupNameButton);
    }

    public void chooseFirstAlertCheckBox() {
        waits.waitForElementToBeClickableAndClick(firstCheckboxButtonOnOpenAmlAlertsSection);
    }

    public void assignAlertByClickinIcon() {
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
        if ( tabName.equals("Task") || tabName.equals("Tasks") ) {
            tabName = "Work10";
        } else if ( tabName.equals("Alert Details") ) {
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
}