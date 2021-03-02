package com.netreveal.glue;

import com.netreveal.pages.AlertDetailsManualPage;
import com.netreveal.pages.menuItems.groupWork.AllAlertsPage;
import com.netreveal.pages.menuItems.groupWork.AllCasesPage;
import com.netreveal.pages.menuItems.groupWork.AllMinorGroupsPage;
import com.netreveal.pages.menuItems.groupWork.WlmCasesPage;
import com.netreveal.pages.other.CaseDetailsPage;
import com.netreveal.pages.other.MinorGroupDetailsPage;
import com.netreveal.support.DatabaseOperations;
import com.netreveal.support.SimpleSupport;
import io.cucumber.datatable.DataTable;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;

import com.netreveal.pages.other.*;

import java.sql.SQLException;
import java.util.List;
import java.util.Map;

import static com.google.common.truth.Truth.assertThat;

public class GroupWorkStepDefs {

    private AlertsComparisonPage alertsComparisonPage;
    private AlertDetailsPage alertDetailsPage;
    private AlertEntitiesPage alertEntitiesPage;
    private AlertDetailsManualPage alertDetailsManualPage;
    private AllAlertsPage allAlertsPage;
    private AllCasesPage allCasesPage;
    private AllMinorGroupsPage allMinorGroupsPage;
    private CaseDetailsPage caseDetailsPage;
    private DatabaseOperations databaseOperations;
    private OperationAlertDetailsPage operationAlertDetailsPage;
    private MinorGroupDetailsPage minorGroupDetailsPage;
    private SimpleSupport simpleSupport;
    private WlmCasesPage wlmCasesPage;

    @When("I assign one of alerts to me on All Alerts screen")
    public void iAssignOneOfAlertsToMeOnAllAlertsScreen() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.assignToMe();
    }

    @When("I am not able to assign one of alerts to me on All Alerts screen")
    public void iAmNotAbleToAssignOneOfAlertsToMeOnAllAlertsScreen() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        assertThat(allAlertsPage.isAssignToMePresent()).isFalse();
    }

    @When("^I am searching default alerts$")
    public void iAmSearchingDefaultAlerts() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.clickSearch();
    }

    @Then("^I see at least: \"(.*)\" rows in All Alerts section$")
    public void iSeeAtLeastRowsInAllAlertsSection(String rowNumber) {
        assertThat(allAlertsPage.getListOfAlertsSearchResults().size()).isAtLeast(Integer.parseInt(rowNumber));
    }

    @When("^I am providing and submitting a search criteria on All Alerts:$")
    public void iAmProvidingAndSubmittingASearchCriteriaOnAllAlerts(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        simpleSupport = new SimpleSupport();
        simpleSupport.setAllAlerts(list);
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.fillAllAlertsFields(simpleSupport.getAllAlerts(), list);
        allAlertsPage.clickSearch();
    }

    @Then("^I double-check if the \"(.*)\" column can be added and deleted from all alerts$")
    public void iDoubleCheckIfTheColumnCanBeAddedAndDeletedFromAllAlerts(String column) {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.selectColumnToBeVisible(column);
        assertThat(allAlertsPage.isColumnVisible(column)).isTrue();
        allAlertsPage.selectColumnToBeInvisible(column);
        assertThat(allAlertsPage.isColumnVisible(column)).isFalse();
    }

    @Then("^I add the \"(.*)\" column to the result section on all alerts$")
    public void iAddTheColumnToTheResultSectionOnAllAlerts(String column) {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.selectColumnToBeVisible(column);
        assertThat(allAlertsPage.isColumnVisible(column)).isTrue();
    }

    @Then("^I dynamically filter based on All Alerts:$")
    public void iDynamicallyFilterBasedOnAllAlerts(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        simpleSupport = new SimpleSupport();
        simpleSupport.setAllAlerts(list);
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.dynamicallyFilterBasedOnTheColumn(simpleSupport.getAllAlerts(), list);
    }

    @Then("^In the Matching Alerts section table there should be a column \"(.*)\"$")
    public void inTheMatchingAlertsSectionTableThereShouldBeAColumn(String name) {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        assertThat(allAlertsPage.checkOpenForColumn(name)).isTrue();
    }

    @Then("^I double-check if Description column can be added to all alerts$")
    public void iDoubleCheckIfDescriptionColumnCanBeAddedToAllAlerts() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.selectDescriptionToBeVisible();
        assertThat(allAlertsPage.isDescriptionVisible()).isTrue();
        allAlertsPage.selectDescriptionToBeInvisible();
        assertThat(allAlertsPage.isDescriptionVisible()).isFalse();
    }

    @When("^I am searching for all alerts in status \"(.*)\" on All Alerts Page$")
    public void iAmSearchingForAllAlertsInStatus(String status) {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.fillDateFromField("01/05/2009");
        allAlertsPage.fillSearchAlertIdField("A%");
        allAlertsPage.openAdditionalAttributesSection();
        allAlertsPage.selectStatus(status);
        allAlertsPage.clickSearch();
    }

    @When("^I open alert in status \"(.*)\" on All Alerts Page$")
    public void iOpenAlertInStatusOnAllAlertsPage(String status) {
        allAlertsPage.openAlertInStatus(status);
    }

    @When("^I am searching for alert with ID \"(.*)\" on all alerts page$")
    public void iAmSearchingForAlertWithIdOnAllAlertsPage(String id) {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.fillDateFromField("01/05/2009");
        allAlertsPage.fillSearchAlertIdField(id);
        allAlertsPage.clickSearch();
    }

    @Then("^I am searching for all Cases in status \"(.*)\" on All Cases Page$")
    public void iAmSearchingForAllCasesInStatusOnAllCasesPage(String status) {
        allCasesPage = AllCasesPage.initAllCasesPage();
        allCasesPage.openSupplementaryAttributesSection();
        allCasesPage.selectStatus(status);
        allCasesPage.clickSearch();
    }

    @When("^I am clicking on Assign To Me text to assign Case on All Cases Page")
    public void iAmClickingOnAssignToMeTextToAssignCaseOnAllCasesPage() {
        allCasesPage.assignToMeCase();
    }

    @Then("^I am not able to assign cases to me accessed from a All Cases Page$")
    public void iAmNotAbleToAssignCasesToMeAccessedFromAAllCasesPage() {
        allCasesPage = AllCasesPage.initAllCasesPage();
        assertThat(allCasesPage.isAssignToMeButtonPresent()).isFalse();
    }

    @When("^I click on first Case Name to see Case Details on all Cases Page$")
    public void iClickOnFirstCaseNameToSeeCaseDetailsOnAllCasesPage() {
        allCasesPage = AllCasesPage.initAllCasesPage();
        allCasesPage.clickOnFirstCaseName();
    }

    @When("^I select the first not locked Case on All Cases Page$")
    public void iSelectTheFirstNotLockedCaseOnAllCasesPage() {
        allCasesPage = AllCasesPage.initAllCasesPage();
        allCasesPage.selectFirstNotLockedCase();
    }

    @Then("^I assert that Case with correct ID is displayed on All Cases Page$")
    public void iAmSearchingCaseWithCorrectIDIsDisplayedOnAllCasesPage() {
        allCasesPage = AllCasesPage.initAllCasesPage();
        assertThat(allCasesPage.isAppropriateCaseIdPresent()).isTrue();
    }

    @When("^I am searching for all Cases in status \"(.*)\" without open Supplementary Attributes Section "
            + "on All Cases Page$")
    public void iAmSearchingForAllCasesInStatusWithoutOpenSupplementaryAttributesSectionOnAllCasesPage(String status) {
        allCasesPage = AllCasesPage.initAllCasesPage();
        allCasesPage.selectStatus(status);
        allCasesPage.clickSearch();
    }

    @When("^I link Alert to current Case on All Alerts Page$")
    public void iLinkAlertToCurrentCaseOnAllAlertsPage() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.chooseFirstAlertCheckBox();
        allAlertsPage.linkAlertToCurrentCase();
        allAlertsPage.provideActionComment();
    }

    @When("^I select the first available alert on All Alerts Page$")
    public void iSelectTheFirstAvailableAlertOnAllAlertsPage() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.selectFirstAvailableAlert();
    }

    @When("^I select the first not locked alert on All Alerts Page$")
    public void iSelectTheFirstNotLockedAlertOnAllAlertsPage() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.openFirstNotLockedAlert();
    }

    @When("^I am searching for alerts in status \"(.*)\", and type \"(.*)\" on All Alerts Page$")
    public void iAmSearchingForAllAlertsInStatusAndTypeOnAllAlertsPage(String status, String type) {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.fillDateFromField("01/05/2009");
        allAlertsPage.fillSearchAlertIdField("A%");
        allAlertsPage.openAdditionalAttributesSection();
        allAlertsPage.selectType(type);
        allAlertsPage.selectStatus(status);
        allAlertsPage.clickSearch();
    }

    @When("^I am linking Alert to new Case \\(Mass Action\\)$")
    public void iAmLinkingAlertToNewCaseMassAction() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.chooseFirstAlertCheckBox();
        allAlertsPage.linkAlertToNewCase();
        allAlertsPage.provideActionComment();
    }

    @When("^I am linking Alert to Existing Case$")
    public void iAmLinkingAlertToExistingCase() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.fillSearchCaseIdField("%C%");
        allAlertsPage.clickSearch();
        allAlertsPage.selectFirstAvailableCase();
    }

    @When("^I select alert and choose icon link Alert to existing Case \\(Mass Action\\)$")
    public void iSelectAlertAndChooseIconLinkAlertToExistingCaseMassAction() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.chooseFirstAlertCheckBox();
        allAlertsPage.chooseLinkAlertToExistingCaseIcon();
    }

    @Then("^I assert that I am not able to select icon type: \"(.*)\" for Mass Action Alerts on All Alerts Page$")
    public void iAssertThatIAmNotAbleToSelectIconTypeForMassActionAlertsOnAllAlertsPage(String iconType) {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        assertThat(allAlertsPage.isCorrectIconPresent(iconType)).isFalse();
    }

    @When("^I select the first available case on All Cases Page$")
    public void iSelectTheFirstAvailableCaseOnAllCasesPage() {
        allCasesPage = AllCasesPage.initAllCasesPage();
        allCasesPage.selectFirstAvailableCase();
    }

    @When("^I select alert and choose icon link Alert to current Case \\(Mass Action\\)$")
    public void iSelectAlertAndChooseIconLinkAlertToCurrentCaseMassAction() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.chooseFirstAlertCheckBox();
        allAlertsPage.chooseLinkAlertToCurentCaseIcon();
    }

    @Then("^I see successfully created or assigned Manual Alert with alert ID, status: \"(.*)\" and description on "
            + "Manual Alert Details screen$")
    public void iSeeSuccessfullyCreatedOrAssignedManualAlertWithAlertIDStatusAndDescriptionOnManualAlertDetailsScreen(
            String status) {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        assertThat(alertDetailsManualPage.isThereStatus(status)).isTrue();
        assertThat(alertDetailsManualPage.isThereSuccessLabel()).isTrue();
    }

    @When("^I am getting Alert ID from main content on Alert Details Page$")
    public void iAmGettingAlertIDFromMainContentOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.getAlertIdFromMainContent();
    }

    @Then("^Come back to All Alerts page$")
    public void comeBackToAllAlertsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.comeBackToAllAlertsPage();
    }

    @When("^I select key action type: \"(.*)\"$")
    public void iSelectKeyActionType(String action) {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.selectAlertAction(action);
    }

    @When("^I link a Card to Alert on Alert Details Page$")
    public void iLinkACardToAlertOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.getIntoCardsTab();
        alertDetailsManualPage.clickLinkACardToTheAlertButton();
        alertDetailsManualPage.fillSearchCaseNameField("%C%");
        alertDetailsManualPage.clickSearch();
    }

    @When("^I enter the comment on Action Comment Section and choosing checkbox \"(.*)\" on Alert Details Page$")
    public void iEnterTheCommentOnActionCommentSectionAndChoosingCheckboxOnAlertDetailsPage(String checkbox) {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.fillCommentField();
        alertDetailsManualPage.chooseCheckbox(checkbox);
        alertDetailsManualPage.clickSave();
    }

    @When("^I am getting Card ID from related Card$")
    public void iAmGettingCardIdFromRelatedCard() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.selectFirstAvailableCard();
        alertDetailsManualPage.getFirstAvailableCardNumberInCardsTab();
    }

    @Then("^I assert that Alert status is \"(.*)\"$")
    public void iAssertThatAlertStatusIs(String status) {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        assertThat(alertDetailsManualPage.isCorrectStatusPresent(status)).isTrue();
    }

    @Then("^I assert that I am not able to select key action type: \"(.*)\" for Alert$")
    public void iAssertThatIAmNotAbleToSelectKeyActionTypeForAlert(String action) {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        assertThat(alertDetailsManualPage.isCorrectButtonPresent(action)).isFalse();
    }

    @When("^I am on Alert Details Page$")
    public void iAmOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.manualAlertDetailsClick();
    }

    @When("^I enter the comment on Action Comment Section on Alert Details Page$")
    public void iEnterTheCommentOnActionCommentSectionOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.fillCommentField();
        alertDetailsManualPage.clickSave();
    }

    @Then("^I assert that warning is displayed and Alert status is still \"(.*)\"$")
    public void iAssertThatWarningIsDisplayedAndAlertStatusIsStill(String status) {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        assertThat(alertDetailsManualPage.isCorrectStatusPresent(status)).isTrue();
        assertThat(alertDetailsManualPage.isCorrectWaringPresent()).isTrue();
    }

    @When("^I fill required fields and save to create a Minor Group$")
    public void iFillRequiredFieldsAndSaveToCreateAMinorGroup() {
        allMinorGroupsPage = AllMinorGroupsPage.initAllMinorGroupsPage();
        allMinorGroupsPage.fillRequiredFields();
        allMinorGroupsPage.clickSave();
    }

    @Then("^I assert that Minor Group is created successfully and is in status: \"(.*)\"$")
    public void iAssertThatMinorGroupIsCreatedSuccessfullyAndIsInStatus(String status) {
        minorGroupDetailsPage = MinorGroupDetailsPage.initMinorGroupDetailsPage();
        assertThat(minorGroupDetailsPage.isWorkflowActionCompletedLabelPresent()).isTrue();
        assertThat(minorGroupDetailsPage.isCorrectStatusPresent(status)).isTrue();
    }

    @When("^I search all Minor Groups in status \"(.*)\" on All Minor Groups Page$")
    public void iSearchAllMinorGroupsInStatusOnAllMinorGroupsPage(String status) {
        allMinorGroupsPage = AllMinorGroupsPage.initAllMinorGroupsPage();
        allMinorGroupsPage.selectStatus(status);
        allMinorGroupsPage.clickSearch();
    }

    @When("^I select first available Minor Group$")
    public void iSelectFirstAvailableMinorGroup() {
        allMinorGroupsPage = AllMinorGroupsPage.initAllMinorGroupsPage();
        allMinorGroupsPage.selectFirstAvailableMinorGroup();
    }

    @When("^I select key action type: \"(.*)\" on Minor Groups Details Page$")
    public void iSelectKeyActionTypeOnMinorGroupsDetailsPage(String action) {
        minorGroupDetailsPage = MinorGroupDetailsPage.initMinorGroupDetailsPage();
        minorGroupDetailsPage.selectKeyAction(action);
    }

    @Then("^I assert that Minor Group status is \"(.*)\"$")
    public void iAssertThatMinorGroupStatusIs(String status) {
        minorGroupDetailsPage = MinorGroupDetailsPage.initMinorGroupDetailsPage();
        assertThat(minorGroupDetailsPage.isCorrectStatusPresent(status)).isTrue();
    }

    @When("^I select group \"(.*)\" to whom the Minor Group will be assigned$")
    public void iSelectGroupToWhomTheMinorGroupWillBeAssigned(String groupName) {
        allMinorGroupsPage = AllMinorGroupsPage.initAllMinorGroupsPage();
        allMinorGroupsPage.selectGroupToWhomTheAlertWillBeAssigned(groupName);
    }

    @When("^I am updating description area with text on Minor Group Details Page$")
    public void iAmUpdatingDescriptionAreaWithTextOnMinorGroupDetailsPage() {
        minorGroupDetailsPage = MinorGroupDetailsPage.initMinorGroupDetailsPage();
        minorGroupDetailsPage.fillDescriptionField();
    }

    @Then("^I assert that description area contains text entered during the edition on Minor Group Details Page$")
    public void iAssertThatDescriptionAreaContainsTextEnteredDuringTheEditionOnMinorGroupDetailsPage() {
        minorGroupDetailsPage = MinorGroupDetailsPage.initMinorGroupDetailsPage();
        assertThat(minorGroupDetailsPage.isTextEnteredDuringEditionPresent()).isTrue();
    }

    @When("^I select Notes button from Assemble and View Information section on Minor Groups Details Page$")
    public void iSelectNotesButtonFromAssembleAndViewInformationSectionOnMinorGroupsDetailsPage() {
        minorGroupDetailsPage = MinorGroupDetailsPage.initMinorGroupDetailsPage();
        minorGroupDetailsPage.selectNoteButton();
    }

    @When("^I am adding a note to Minor Group on Minor Groups Details Page$")
    public void iAmAddingANoteToMinorGroupOnMinorGroupsDetailsPage() {
        minorGroupDetailsPage = MinorGroupDetailsPage.initMinorGroupDetailsPage();
        minorGroupDetailsPage.selectAddNoteButton();
        minorGroupDetailsPage.writeNote();
        minorGroupDetailsPage.saveNote();
    }

    @Then("^I assert that Minor Group has added note with the specific text$")
    public void iAssertThatMinorGroupHasAddedNoteWithTheSpecificText() {
        allMinorGroupsPage = AllMinorGroupsPage.initAllMinorGroupsPage();
        assertThat(allMinorGroupsPage.isAppropriateNotePresent()).isTrue();
    }

    @When("^I am searching for Cases in status \"(.*)\" and assignment \"(.*)\" on All Cases Page$")
    public void iAmSearchingForCasesInStatusAndAssignmentOnAllCasesPage(String status, String assignment) {
        allCasesPage = AllCasesPage.initAllCasesPage();
        allCasesPage.selectAssignment(assignment);
        allCasesPage.openSupplementaryAttributesSection();
        allCasesPage.selectStatus(status);
        allCasesPage.clickSearch();
    }

    @When("^I am searching for alerts in status \"(.*)\" and assignment \"(.*)\" on All Alerts Page$")
    public void iAmSearchingForAlertsInStatusAndAssignmentOnAllAlertsPage(String status, String assignment) {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.fillDateFromField("01/05/2009");
        allAlertsPage.fillSearchAlertIdField("A%");
        allAlertsPage.fillSearchAssignedToField(assignment);
        allAlertsPage.openAdditionalAttributesSection();
        allAlertsPage.selectStatus(status);
        allAlertsPage.clickSearch();
    }

    @When("^I am getting Minor Group Name on Minor Group Details Page$")
    public void iAmGettingMinorGroupNameFromMainContentOnMinorGroupDetailsPage() {
        minorGroupDetailsPage = MinorGroupDetailsPage.initMinorGroupDetailsPage();
        minorGroupDetailsPage.getMinorGroupName();
    }

    @When("^I select first Minor Group checkbox and choose Assign icon \\(Mass Action\\)$")
    public void iSelectFirstMinorGroupCheckboxAndChooseAssignIconMassAction() {
        allMinorGroupsPage = AllMinorGroupsPage.initAllMinorGroupsPage();
        allMinorGroupsPage.selectFirstCheckbox();
        allMinorGroupsPage.chooseAssignIcon();
    }

    @Then("^I assert that Minor Group is assigned to \"(.*)\" on Minor Group Details Page$")
    public void iAssertThatMinorGroupIsAssignedToOnMinorGroupDetailsPage(String assignment) {
        minorGroupDetailsPage = MinorGroupDetailsPage.initMinorGroupDetailsPage();
        assertThat(minorGroupDetailsPage.isCorrectAssignmentPresent(assignment)).isTrue();
    }

    @When("^I am searching for all alerts on All Alerts Page$")
    public void iAmSearchingForAllAlertsOnAllAlertsPage() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.fillDateFromField("01/05/2009");
        allAlertsPage.fillSearchAlertIdField("%A%");
        allAlertsPage.clickSearch();
    }

    @When("^I navigate to \"(.*)\" tab on Alert Details Page$")
    public void iNavigateToTabOnAlertDetailsPage(String tabName) {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.navigateToTab(tabName);
    }

    @When("^I create a new Task on Alert Details Page$")
    public void iCreateANewTaskOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.clickNewTaskButton();
        alertDetailsManualPage.fillRequiredToCreateNewTaskFields();
        alertDetailsManualPage.clickSave();
    }

    @Then("^I assert that new Task is created on Alert Details Page$")
    public void iAssertThatNewTaskIsCreatedOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        assertThat(alertDetailsManualPage.isThereSuccessLabel()).isTrue();
        assertThat(alertDetailsManualPage.isCorrectTaskPresent()).isTrue();
    }

    @When("^I access first Task by clicking Task description on Alert Details Page$")
    public void iAccessFirstTaskByClickingTaskDescriptionOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.clickFirstTaskDescription();
    }

    @When("^I navigate to \"(.*)\" Tab in Task Tab on Alert Details Page$")
    public void iNavigateToTabInTaskTabOnAlertDetailsPage(String tabName) {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.navigateToSpecifiedTabInTaskTab(tabName);
    }

    @When("^I link another Alert to Task on Alert Details Page$")
    public void iLinkAnotherAlertToTaskOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.clickLinkAnotherAlertToTaskButton();
        alertDetailsManualPage.fillSearchAlertIdField("A%");
        alertDetailsManualPage.clickSearch();
        alertDetailsManualPage.getFirstSelectAlertId();
        alertDetailsManualPage.selectFirstAlertAvailableToSelect();
    }

    @When("^I get task description from first available task on Alert Details Page$")
    public void iGetTaskDescriptionFromFirstAvailableTaskOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.getTaskDescriptionFromFirstAvailableTask();
    }

    @When("^I delete first task using trash icon on Alert Details Page$")
    public void iDeleteFirstTaskUsingTrashIconOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.selectFirstAvailableTask();
        alertDetailsManualPage.clickTrashIcon();
    }

    @Then("^I assert that task is deleted on Alert Details Page$")
    public void iAssertThatTaskIsDeletedOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        assertThat(alertDetailsManualPage.isThereSuccessLabel()).isTrue();
        assertThat(alertDetailsManualPage.isCorrectTaskPresent()).isFalse();
    }

    @When("^I navigate to \"(.*)\" Tab in Content Tab on Alert Details Page$")
    public void iNavigateToTabInContentTabOnAlertDetailsPage(String tabName) {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.navigateToSpecifiedTabInContentTab(tabName);
    }

    @When("^I add a note on Alert Details Page$")
    public void iAddANoteOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.clickAddNoteToAlertButton();
        alertDetailsManualPage.fillRequiredToAddNoteFields();
        alertDetailsManualPage.clickUniversalSaveButton();
    }

    @Then("^I assert that new Note is created on Alert Details Page$")
    public void iAssertThatNewNoteIsCreatedOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        assertThat(alertDetailsManualPage.isThereSuccessLabel()).isTrue();
        assertThat(alertDetailsManualPage.isCorrectNotePresent()).isTrue();
    }

    @When("^I navigate to \"(.*)\" Tab in Subjects Tab on Alert Details Page$")
    public void iNavigateToTabInSubjectsTabOnAlertDetailsPage(String tabName) {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.navigateToSpecifiedTabInSubjectsTab(tabName);
    }

    @When("^I create new Personal Associated Party in Subject tab on Alert Details Page$")
    public void iCreateNewPersonalAssociatedPartyInSubjectTabOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.clickCreateNewAssociatedPartyArrow();
        alertDetailsManualPage.choosePersonalOptionOfNewAssociatedParty();
    }

    @When("^I fill required fields and save to create a new Personal Associated Party on Alert Details Page$")
    public void iFillRequiredFieldsAndSaveToCreateANewPersonalAssociatedPartyOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.fillRequiredToCreateAssociatedPartyField();
        alertDetailsManualPage.clickSubmit();
    }

    @Then("^I assert that Associated Party is created and contains data entered during creation on Alert Details Page$")
    public void iAssertThatAssociatedPartyIsCreatedAndContainsDataEnteredDuringCreationOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        assertThat(alertDetailsManualPage.isThereSuccessLabel()).isTrue();
        assertThat(alertDetailsManualPage.isAssociatedPartyContainsDataEnteredDuringCreating()).isTrue();
    }

    @When("^I select first available Case checkbox on all Cases Page$")
    public void iSelectFirstAvailableCaseCheckboxOnAllCasesPage() {
        allCasesPage = AllCasesPage.initAllCasesPage();
        allCasesPage.selectFirstAvailableCaseCheckbox();
    }

    @When("^I link Case to new Minor Group \\(mass action\\) on all Cases Page$")
    public void iLinkCaseToNewMinorGroupMassActionOnAllCasesPage() {
        allCasesPage = AllCasesPage.initAllCasesPage();
        allCasesPage.clickLinkCaseToNewMinorGroupButton();
        allCasesPage.fillRequiredToLinkCaseToNewMinorGroupField();
        allCasesPage.clickSave();
    }

    @When("^I navigate to \"(.*)\" tab on Case Details Page$")
    public void iNavigateToTabOnCaseDetailsPage(String tabName) {
        allCasesPage = AllCasesPage.initAllCasesPage();
        allCasesPage.navigateToTab(tabName);
    }

    @When("^I navigate to \"(.*)\" Tab in Entities Tab on Case Details Page$")
    public void iNavigateToTabInEntitiesTabOnCaseDetailsPage(String tabName) {
        allCasesPage = AllCasesPage.initAllCasesPage();
        allCasesPage.navigateToSpecifiedTabInEntitiesTab(tabName);
    }

    @Then("^I assert that new Minor Group is linked to Case in Entities Tab on Case Details Page$")
    public void iAssertThatNewMinorGroupIsLinkedToCaseInEntitiesTabOnCaseDetailsPage() {
        allCasesPage = AllCasesPage.initAllCasesPage();
        assertThat(allCasesPage.isNewMinorGroupLinked()).isTrue();
    }

    @When("^I link Case to new Minor Group \\(single action\\) on Case Details Page$")
    public void iLinkCaseToNewMinorGroupSingleActionOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.fillRequiredToLinkCaseToNewMinorGroupField();
        caseDetailsPage.clickSave();
    }

    @When("^I link Case to existing Minor Group \\(mass action\\) on all Cases Page$")
    public void iLinkCaseToExistingMinorGroupMassActionOnAllCasesPage() {
        allCasesPage = AllCasesPage.initAllCasesPage();
        allCasesPage.clickLinkCaseToExistingMinorGroupButton();
        allCasesPage.clickSearch();
        allCasesPage.iGetFirstSearchedMinorGroupName();
        allCasesPage.selectFirstAvailableMinorGroup();
    }

    @Then("^I assert that Existing Minor Group is linked to Case in Entities Tab on Case Details Page$")
    public void iAssertThatExistingMinorGroupIsLinkedToCaseInEntitiesTabOnCaseDetailsPage() {
        allCasesPage = AllCasesPage.initAllCasesPage();
        assertThat(allCasesPage.isExistingMinorGroupLinked()).isTrue();
    }

    @When("^I link Case to Existing Minor Group \\(single action\\) on Case Details Page$")
    public void iLinkCaseToExistingMinorGroupSingleActionOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        allCasesPage.clickSearch();
        allCasesPage.iGetFirstSearchedMinorGroupName();
        allCasesPage.selectFirstAvailableMinorGroup();
    }

    @When("^I navigate to \"(.*)\" tab on Minor Group Details Page$")
    public void iNavigateToTabOnMinorGroupDetailsPage(String tabName) {
        minorGroupDetailsPage = MinorGroupDetailsPage.initMinorGroupDetailsPage();
        minorGroupDetailsPage.navigateToTab(tabName);
    }

    @When("^I link Case to Existing Minor Group \\(single action\\) on Minor Group Details Page$")
    public void iLinkCaseToExistingMinorGroupSingleActionOnMinorGroupDetailsPage() {
        minorGroupDetailsPage = MinorGroupDetailsPage.initMinorGroupDetailsPage();
        minorGroupDetailsPage.clickLinkAnotherCaseToThisMinorGroupButton();
        minorGroupDetailsPage.fillSearchCaseIdField("%C%");
        minorGroupDetailsPage.clickSearch();
        minorGroupDetailsPage.getFirstCaseId();
        minorGroupDetailsPage.selectFirstAvailableCase();
    }

    @Then("^I assert that Existing Minor Group is linked to Case in Cases Tab on Minor Group Details Page$")
    public void iAssertThatExistingMinorGroupIsLinkedToCaseInCasesTabOnMinorGroupDetailsPage() {
        minorGroupDetailsPage = MinorGroupDetailsPage.initMinorGroupDetailsPage();
        assertThat(minorGroupDetailsPage.isCaseLinkedToMinorGroup()).isTrue();
    }

    @When("^I get first available Case Id on Minor Group Details Page$")
    public void iGetFirstAvailableCaseIdOnMinorGroupDetailsPage() {
        minorGroupDetailsPage = MinorGroupDetailsPage.initMinorGroupDetailsPage();
        minorGroupDetailsPage.getFirstCaseId();
    }

    @When("^I unlink first available Case from Minor Group on Minor Group Details Page$")
    public void iUnlinkFirstAvailableCaseFromMinorGroupOnMinorGroupDetailsPage() {
        minorGroupDetailsPage = MinorGroupDetailsPage.initMinorGroupDetailsPage();
        minorGroupDetailsPage.clickFirstUnlinkIcon();
    }

    @Then("^I assert that Case is unliked from Minor Group in Cases Tab on Minor Group Details Page$")
    public void iAssertThatCaseIsUnlikedFromMinorGroupInCasesTabOnMinorGroupDetailsPage() {
        minorGroupDetailsPage = MinorGroupDetailsPage.initMinorGroupDetailsPage();
        assertThat(minorGroupDetailsPage.isCaseLinkedToMinorGroup()).isFalse();
    }

    @Then("^I assert that Card is linked to Case in Cards Tab on Case Details Page$")
    public void iAssertThatCardIsLinkedToCaseInCardsTabOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        assertThat(caseDetailsPage.isRememberedCardPresent()).isTrue();
    }

    @Then("^I assert that selected Task is linked on Alert Details Page$")
    public void iAssertThatSelectedTaskIsLinkedOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        assertThat(alertDetailsManualPage.isThereSuccessLabel()).isTrue();
        assertThat(alertDetailsManualPage.isCorrectTaskLinked()).isTrue();
    }

    @When("^I am providing and submitting a search criteria on All Cases:$")
    public void iAmProvidingAndSubmittingASearchCriteriaOnAllCases(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        simpleSupport = new SimpleSupport();
        simpleSupport.setAllCases(list);
        allCasesPage = AllCasesPage.initAllCasesPage();
        allCasesPage.fillAllCasesFields(simpleSupport.getAllCases(), list);
        allCasesPage.clickSearch();
    }

    @When("^I link Case assigned to \"(.*)\" to Existing Minor Group \\(single action\\) on Minor Group Details Page$")
    public void iLinkCaseAssignedToToExistingMinorGroupSingleActionOnMinorGroupDetailsPage(String assignment) {
        minorGroupDetailsPage = MinorGroupDetailsPage.initMinorGroupDetailsPage();
        minorGroupDetailsPage.clickLinkAnotherCaseToThisMinorGroupButton();
        minorGroupDetailsPage.fillSearchCaseIdField("%C%");
        minorGroupDetailsPage.fillSearchCaseAssignToField(assignment);
        minorGroupDetailsPage.clickSearch();
        minorGroupDetailsPage.getFirstCaseId();
        minorGroupDetailsPage.selectFirstAvailableCase();
    }

    @When("^I search Cases assigned to \"(.*)\" on Minor Group Details Page$")
    public void iSearchCasesAssignedToOnMinorGroupDetailsPage(String assignment) {
        minorGroupDetailsPage = MinorGroupDetailsPage.initMinorGroupDetailsPage();
        minorGroupDetailsPage.fillSearchCaseAssignToFieldInSubSearcher(assignment);
    }

    @When("^I am searching for an alert with a remembered id on All Alerts Page$")
    public void iAmSearchingForAnAlertWithARememberedIdOnAllAlertsPage() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.fillAlertIdFieldWithRememberedValue();
    }

    @When("^I delete first task assigned to \"(.*)\" using trash icon on Alert Details Page$")
    public void iDeleteFirstTaskAssignedToUsingTrashIconOnAlertDetailsPage(String user) {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.selectFirstAvailableTaskAssignToUser(user);
        alertDetailsManualPage.clickTrashIcon();
    }

    @Then("^I assert that selected Alert is linked to Task on Alert Details Page$")
    public void iAssertThatSelectedAlertIsLinkedToTaskOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        assertThat(alertDetailsManualPage.isAlertLinked()).isTrue();
    }

    @When("^I send Notification to \"(.*)\" on Alert Details Page$")
    public void iSendNotificationToOnAlertDetailsPage(String user) {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.clickSendNotificationIcon();
        alertDetailsManualPage.selectUserToWhomNotificationWillBeSent(user);
        alertDetailsManualPage.fillNotificationMessage();
        alertDetailsManualPage.clickSend();
    }

    @Then("^I assert that Notification is present on Alert Details Page$")
    public void iAssertThatNotificationIsPresentOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        assertThat(alertDetailsManualPage.isNotificationPresent()).isTrue();
    }

    @When("^I select first alert checkbox on All Alerts Page$")
    public void iSelectFirstAlertCheckboxOnAllAlertsPage() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.chooseFirstAlertCheckBox();
    }

    @When("^I send Notification to \"(.*)\" on All Alerts Page \\(Mass Action\\)$")
    public void iSendNotificationToOnAllAlertsPageMassAction(String user) {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.clickSendNotificationIcon();
        allAlertsPage.selectUserToWhomNotificationWillBeSent(user);
        allAlertsPage.fillNotificationMessage();
        allAlertsPage.clickSend();
    }

    @When("^I search remembered Alert on All Alerts Page$")
    public void iSearchRememberedAlertOnAllAlertsPage() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.searchRememberedAlert();
        allAlertsPage.clickSearch();
    }

    @Then("^I assert that remembered Customer is present on Alert Details Page$")
    public void iAssertThatRememberedCustomerIsPresentOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        assertThat(alertDetailsManualPage.isRememberedCustomerPresent()).isTrue();
    }

    @When("^I select remembered Customer on Alert Details Page$")
    public void iSelectRememberedCustomerOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.selectRememberedCustomer();
    }

    @When("^I link Customer To current Alert in Customers tab on Alert Details Page$")
    public void iLinkCustomerToCurrentAlertInCustomersTabOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.clickLinkCustomerToAlertArrow();
        alertDetailsManualPage.findCustomerById("%C%");
        alertDetailsManualPage.getFirstAvailableCustomerName();
        alertDetailsManualPage.selectFirstAvailableCustomer();
    }

    @When("^I navigate to \"(.*)\" Tab in Entities Tab on Alert Details Page$")
    public void iNavigateToTabInEntitiesTabOnAlertDetailsPage(String tabName) {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.navigateToSpecifiedTabInEntitiesTab(tabName);
    }

    @Then("^I assert that remembered Account is present on Alert Details Page$")
    public void iAssertThatRememberedAccountIsPresentOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        assertThat(alertDetailsManualPage.isRememberedAccountPresent()).isTrue();
    }

    @When("^I select remembered Account on Alert Details Page$")
    public void iSelectRememberedAccountOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.selectRememberedAccount();
    }

    @When("^I link Account To current Alert in Account tab on Alert Details Page$")
    public void iLinkAccountToCurrentAlertInAccountTabOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.clickLinkAccountToAlertArrow();
        alertDetailsManualPage.findAccountByName("%A%");
        alertDetailsManualPage.getFirstAvailableAccountNumber();
        alertDetailsManualPage.selectFirstAvailableAccount();
    }

    @Then("^I assert that remembered Card is present on Alert Details Page$")
    public void iAssertThatRememberedCardIsPresentOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        assertThat(alertDetailsManualPage.isRememberedCardPresent()).isTrue();
    }

    @When("^I select remembered Card on Alert Details Page$")
    public void iSelectRememberedCardOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.selectRememberedCard();
    }

    @When("^I link Card To current Alert in Card tab on Alert Details Page$")
    public void iLinkCardToCurrentAlertInCardTabOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.clickLinkCardToAlertArrow();
        alertDetailsManualPage.findCardByName("%C%");
        alertDetailsManualPage.getFirstAvailableCard();
        alertDetailsManualPage.selectFirstAvailableCard();
    }

    @Then("^I assert that remembered Transaction is present on Alert Details Page$")
    public void iAssertThatRememberedTransactionIsPresentOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        assertThat(alertDetailsManualPage.isRememberedTransactionPresent()).isTrue();
    }

    @When("^I select remembered Transaction on Alert Details Page$")
    public void iSelectRememberedTransactionOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.selectRememberedTransaction();
    }

    @When("^I link Transaction To current Alert in Transactions tab on Alert Details Page$")
    public void iLinkTransactionToCurrentAlertInTransactionsTabOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.clickLinkAnotherTransactionToAlertButton();
        alertDetailsManualPage.fillSearchCardholderNameField("%T%");
        alertDetailsManualPage.clickSearch();
        alertDetailsManualPage.chooseFirstCheckbox();
        alertDetailsManualPage.getFirstTransactionId();
        alertDetailsManualPage.clickLinkTransactionToCurrentAlertIcon();
    }

    @When("^I link Employee to Alert in Employee Section on Alert Details Page$")
    public void iLinkEmployeeToAlertInEmployeeSectionOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.clickLinkEmployeeButton();
        alertDetailsManualPage.fillSearchEmployeeIdField("%0%");
        alertDetailsManualPage.clickSearch();
        alertDetailsManualPage.getFirstEmployeeName();
        alertDetailsManualPage.selectFirstSearchedEmployee();
    }

    @Then("^I assert that remembered Employee is present on Alert Details Page$")
    public void iAssertThatRememberedEmployeeIsPresentOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        assertThat(alertDetailsManualPage.isRememberedEmployeePresent()).isTrue();
    }

    @When("^I select first available Employee checkbox on Alert Details Page$")
    public void iSelectFirstAvailableEmployeeCheckboxOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.selectFirstCheckbox();
    }

    @When("^I get first available Employee Name on Alert Details Page$")
    public void iGetFirstAvailableEmployeeNameOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.getFirstAvailableEmployeeName();
    }

    @When("^I link Employee to new Alert on Alert Details Page \\(mass action\\)$")
    public void iLinkEmployeeToNewAlertOnAlertDetailsPageMassAction() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.clickLinkEmployeeToNewAlertIcon();
        alertDetailsManualPage.fillRequiredToCreateNewAlertFields();
    }

    @When("^I select first available Employee on Alert Details Page$")
    public void iSelectFirstAvailableEmployeeOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.selectFirstAvailableEmployee();
    }

    @When("^I link Event To Alert in Entities Section on Alert Details Page$")
    public void iLinkEventToAlertInEntitiesSectionOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.clickLinkEventToCurrentAlertArrow();
        alertDetailsManualPage.fillSearchEventIdField("%0%");
        alertDetailsManualPage.clickSearch();
    }

    @When("^I link Associated Party To Alert in Associated Party Section on Alert Details Page$")
    public void iLinkAssociatedPartyToAlertInAssociatedPartySectionOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.clickLinkAssociatedPartyButton();
        alertDetailsManualPage.fillSearchAssociatedPartyNameField("%A%");
        alertDetailsManualPage.clickSearch();
        alertDetailsManualPage.getFirstAssociatedPartyName();
        alertDetailsManualPage.selectFirstCheckbox();
        alertDetailsManualPage.clickLinkAssociatedPartyToCurrentAlertIcon();
    }

    @Then("^I assert that remembered Associated Party is present on Alert Details Page$")
    public void iAssertThatRememberedAssociatedPartyIsPresentOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        assertThat(alertDetailsManualPage.isRememberedAssociatedPartyPresent()).isTrue();
    }

    @When("^I select remembered Associated Party on Alert Details Page$")
    public void iSelectRememberedAssociatedPartyOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.selectRememberedAssociatedParty();
    }

    @When("^I get first available Customer Name in Customers Tab on Alert Details Page$")
    public void iGetFirstAvailableCustomerNameInCustomersTabOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.getFirstAvailableCustomerNameInCustomersTab();
    }

    @Then("^I assert that remembered Customer is not present in Customers Tab on Alert Details Page$")
    public void iAssertThatRememberedCustomerIsNotPresentInCustomersTabOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        assertThat(alertDetailsManualPage.isRememberedCustomerPresent()).isFalse();
    }

    @When("^I get first available Account Number in Accounts Tab on Alert Details Page$")
    public void iGetFirstAvailableAccountIdInAccountsTabOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.getFirstAvailableAccountIdInAccountsTab();
    }

    @When("^I unlink first available record on Alert Details Page$")
    public void iUnlinkFirstAvailableRecordOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.unlinkFirstAvailableRecord();
    }

    @Then("^I assert that remembered Account is not present in Accounts Tab on Alert Details Page$")
    public void iAssertThatRememberedAccountIsNotPresentInAccountsTabOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        assertThat(alertDetailsManualPage.isRememberedAccountPresent()).isFalse();
    }

    @When("^I get first available Transaction Id in Transactions Tab on Alert Details Page$")
    public void iGetFirstAvailableTransactionIdInTransactionsTabOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.getFirstAvailableTransactionNumberInTransactionsTab();
    }

    @Then("^I assert that remembered Transaction is not present in Transactions Tab on Alert Details Page$")
    public void iAssertThatRememberedTransactionIsNotPresentInTransactionsTabOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        assertThat(alertDetailsManualPage.isRememberedTransactionPresent()).isFalse();
    }

    @When("^I get first available Card Number in Cards Tab on Alert Details Page$")
    public void iGetFirstAvailableCardNumberInCardsTabOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.getFirstAvailableCardNumberInCardsTab();
    }

    @Then("^I assert that remembered Card is not present in Cards Tab on Alert Details Page$")
    public void iAssertThatRememberedCardIsNotPresentInCardsTabOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        assertThat(alertDetailsManualPage.isRememberedCardPresent()).isFalse();
    }

    @When("^I get first available Employee Name in Employees Tab on Alert Details Page$")
    public void iGetFirstAvailableEmployeeNameInEmployeesTabOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.getFirstAvailableEmployeeNameInEmployeesTab();
    }

    @Then("^I assert that remembered Employee is not present in Employees Tab on Alert Details Page$")
    public void iAssertThatRememberedEmployeeIsNotPresentInEmployeesTabOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        assertThat(alertDetailsManualPage.isRememberedEmployeePresent()).isFalse();
    }

    @When("^I get first available Associated Party Name in Associated Parties Tab on Alert Details Page$")
    public void iGetFirstAvailableAssociatedPartyNameInAssociatedPartiesTabOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.getFirstAvailableAssociatedPartyNameInAssociatedPartiesTab();
    }

    @Then("^I assert that remembered Associated Party is not present in Associated Parties Tab on Alert Details Page$")
    public void iAssertThatRememberedAssociatedPartyIsNotPresentInAssociatedPartiesTabOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        assertThat(alertDetailsManualPage.isRememberedAssociatedPartyPresent()).isFalse();
    }

    @Then("^I assert that remembered relationship type is present on Alert Details Page$")
    public void iAssertThatRememberedRelationshipTypeIsPresentOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        assertThat(alertDetailsManualPage.isRememberedRelationshipTypePresent()).isTrue();
    }

    @When("^I change relationship type on Alert Details Page$")
    public void iChangeRelationshipTypeOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.changeRelationshipType();
    }

    @When("^I make the first not main \"(.*)\" the main one on Alert Details Page$")
    public void iMakeTheFirstNotMainTheMainOneOnAlertDetailsPage(String entity) {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.makeTheFirstNotMainEntityTheMainOne(entity);
    }

    @Then("^I assert that standard \"(.*)\" became main on Alert Details Page$")
    public void iAssertThatStandardBecameMainOnAlertDetailsPage(String entity) {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        assertThat(alertDetailsManualPage.isEntityHasMakeMainCustomerLabel(entity)).isFalse();
    }

    @When("^I get first attached document name on Alert Details Page$")
    public void iGetFirstAttachedDocumentNameOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.getFirstAttachedDocumentName();
    }

    @When("^I delete first attached document using trash icon on Alert Details Page$")
    public void iDeleteFirstAttachedDocumentUsingTrashIconOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.deleteFirstAttachedDocumentUsingTrashIcon();
    }

    @Then("^I assert that remembered document is deleted on Alert Details Page$")
    public void iAssertThatRememberedDocumentIsDeletedOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        assertThat(alertDetailsManualPage.isRememberedDocumentPresent()).isFalse();
    }

    @When("^I attach document on Alert Details Page$")
    public void iAttachDocumentOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.clickAttachFileButton();
        alertDetailsManualPage.fillRequiredToAttachFileFields();
        alertDetailsManualPage.clickSave();
    }

    @Then("^I assert that remembered document is present on Alert Details Page$")
    public void iAssertThatRememberedDocumentIsPresentOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        assertThat(alertDetailsManualPage.isRememberedDocumentPresent()).isTrue();
    }

    @When("^I assign case to user \"(.*)\" \\(mass action\\) on All Cases Page$")
    public void iAssignCaseToUserMassActionOnAllCasesPage(String user) {
        allCasesPage = AllCasesPage.initAllCasesPage();
        allCasesPage.clickAssignIcon();
        allCasesPage.selectGroupToWhomCaseWillBeAssigned(user);
        allCasesPage.fillCommentField();
        allCasesPage.clickSave();
    }

    @Then("^I assert that first Case is assigned to \"(.*)\" on All Cases Page$")
    public void iAssertThatFirstCaseIsAssignedToOnAllCasesPage(String user) {
        allCasesPage = AllCasesPage.initAllCasesPage();
        assertThat(allCasesPage.isFirstPresentCaseAssignToUser(user)).isTrue();
    }

    @When("^I select group \"(.*)\" to whom the Case will be assigned on Case Details Page$")
    public void iSelectGroupToWhomTheCaseWillBeAssignedOnCaseDetailsPage(String user) {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.selectGroupToWhomCaseWillBeAssigned(user);
    }

    @Then("^I assert that Case status is assigned to \"([^\"]*)\" on Case Details Page$")
    public void iAssertThatCaseStatusIsAssignedToOnCaseDetailsPage(String user) {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        assertThat(caseDetailsPage.isCaseAssignToUser(user)).isTrue();
    }

    @When("^I navigate to \"(.*)\" Tab in Content Tab on Case Details Page$")
    public void iNavigateToTabInContentTabOnCaseDetailsPage(String tabName) {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.navigateToSpecifiedTabInContentTab(tabName);
    }

    @When("^I get first attached document name on Case Details Page$")
    public void iGetFirstAttachedDocumentNameOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.getFirstAttachedDocumentName();
    }

    @When("^I delete first attached document using trash icon on Case Details Page$")
    public void iDeleteFirstAttachedDocumentUsingTrashIconOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.deleteFirstAttachedDocumentUsingTrashIcon();
    }

    @Then("^I assert that remembered document is deleted on Case Details Page$")
    public void iAssertThatRememberedDocumentIsDeletedOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        assertThat(caseDetailsPage.isRememberedDocumentPresent()).isFalse();
    }

    @When("^I get Case Type/Sub-Type on Case Details Page$")
    public void iGetCaseTypeSubTypeOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.getCaseTypeSubType();
    }

    @When("^I change Case Type on Case Details Page$")
    public void iChangeCaseTypeOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.clickChangeCaseTypeButton();
        caseDetailsPage.fillRequiredToChangeCaseTypeFields();
        caseDetailsPage.clickContinue();
        caseDetailsPage.clickSave();
    }

    @When("^I attach document on Case Details Page$")
    public void iAttachDocumentOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.clickAttachFileButton();
        caseDetailsPage.fillRequiredToAttachFileFields();
        caseDetailsPage.clickSave();
    }

    @Then("^I assert that remembered document is present on Case Details Page$")
    public void iAssertThatRememberedDocumentIsPresentOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        assertThat(caseDetailsPage.isRememberedDocumentPresent()).isTrue();
    }

    @Then("^I assert that Case has remembered Type/Sub-Type on Case Details Page$")
    public void iAssertThatCaseHasRememberedTypeSubTypeOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        assertThat(caseDetailsPage.isRememberedTypeSubTypePresent()).isTrue();
    }

    @When("^I make sure that Case has description on all Cases Page$")
    public void iMakeSureThatCaseHasDescriptionOnAllCasesPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.makeSureThatCaseHasDescription();
    }

    @When("^I navigate to \"(.*)\" Tab in Subjects Tab on Case Details Page$")
    public void iNavigateToTabInSubjectsTabOnCaseDetailsPage(String tabName) {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.navigateToSpecifiedTabInSubjectsTab(tabName);
    }

    @When("^I add personal Associated Party by clicking plus icon on Case Details Page$")
    public void iAddPersonalAssociatedPartyByClickingPlusIconOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.clickPlusIconToAddAssociatedParty("Personal");
        caseDetailsPage.fillRequiredToAddPersonalAssociatedPartyField();
        caseDetailsPage.clickSubmit();
    }

    @Then("^I assert that remembered Associated Party is present on Case Details Page$")
    public void iAssertThatRememberedAssociatedPartyIsPresentOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        assertThat(caseDetailsPage.isRememberedAssociatedPartyPresent()).isTrue();
    }

    @When("^I add personal Associated Party by clicking person icon in Subjects tab on Case Details Page$")
    public void iAddPersonalAssociatedPartyByClickingPersonIconInSubjectsTabOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.clickPersonIconToAddAssociatedParty("Personal");
        caseDetailsPage.fillRequiredToAddPersonalAssociatedPartyField();
        caseDetailsPage.clickSubmit();
    }

    @When("^I navigate to \"(.*)\" Tab in Case Details Tab on Case Details Page$")
    public void iNavigateToTabInCaseDetailsTabOnCaseDetailsPage(String tabName) {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.navigateToTabInCaseDetailsTab(tabName);
    }

    @When("^I select first checkbox on Alert Details Page$")
    public void iSelectFirstCheckboxOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.selectFirstCheckbox();
    }

    @When("^I create a new Task is there is no Task added on Alert Details Page$")
    public void iCreateANewTaskIsThereIsNoTaskAddedOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.createANewTaskIsThereIsNoTaskAdded();
    }

    @When("^I attach document if there is no attachment added on Alert Details Page$")
    public void iAttachDocumentIfThereIsNoAttachmentAddedOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.attachDocumentIfThereIsNoAttachmentAdded();
    }

    @When("^I link Customer if there is no Customer linked in Customers Tab on Alert Details Page$")
    public void iLinkCustomerIfThereIsNoCustomerLinkedInCustomersTabOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.linkCustomerIfThereIsNoCustomerLinked("%C%");
    }

    @When("^I link Customer if there is less than two Customers linked in Customers Tab on Alert Details Page$")
    public void iLinkCustomerIfThereIsLessThanTwoCustomersLinkedInCustomersTabOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.linkCustomerIfThereIsLessThanTwoCustomerLinked("C");
    }

    @When("^I link Account if there is no Account linked in Entities Tab on Alert Details Page$")
    public void iLinkAccountIfThereIsNoAccountLinkedInEntitiesTabOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.linkAccountIfThereIsNoAccountLinked("%A%");
    }

    @When("^I link Transaction if there is no Transaction linked in Entities Tab on Alert Details Page$")
    public void iLinkTransactionIfThereIsNoTransactionLinkedInEntitiesTabOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.linkTransactionIfThereIsNoTransactionLinked("%T%");
    }

    @When("^I link Card if there is no Card linked in Entities Tab on Alert Details Page$")
    public void iLinkCardIfThereIsNoCardLinkedInEntitiesTabOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.linkCardIfThereIsNoCardLinked("%C%");
    }

    @When("^I link Employee if there is no Employee linked in Entities Tab on Alert Details Page$")
    public void iLinkEmployeeIfThereIsNoEmployeeLinkedInEntitiesTabOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.linkEmployeeIfThereIsNoEmployeeLinked("%E%");
    }

    @When("^I link Employee if there is less than two Employee linked in Entities Tab on Alert Details Page$")
    public void iLinkEmployeeIfThereIsLessThanTwoEmployeeLinkedInEntitiesTabOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.linkEmployeeIfThereIsLessThanTwoEmployeeLinked("0");
    }

    @When("^I link Associated Party if there is no Associated Party linked in Entities Tab on Alert Details Page$")
    public void iLinkAssociatedPartyIfThereIsNoAssociatedPartyLinkedInEntitiesTabOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.linkAssociatedPartyIfThereIsNoAssociatedPartyLinked("%A%");
    }

    @When("^I link Case to current Case on All Cases Page \\(Mass Action\\)$")
    public void iLinkCaseToCurrentCaseOnAllCasesPageMassAction() {
        allCasesPage = AllCasesPage.initAllCasesPage();
        allCasesPage.clickLinkCaseToCurrentCaseIcon();
    }

    @When("^I get \"(.*)\" available Case Name on All Cases Page$")
    public void iGetAvailableCaseNameOnAllCasesPage(String rowNumber) {
        allCasesPage = AllCasesPage.initAllCasesPage();
        allCasesPage.getAvailableCaseName(rowNumber);
    }

    @When("^I select \"(.*)\" entity checkbox on All Cases Page$")
    public void iSelectEntityCheckboxOnAllCasesPage(String rowNumber) {
        allCasesPage = AllCasesPage.initAllCasesPage();
        allCasesPage.selectCheckbox(rowNumber);
    }

    @When("^I navigate back to current Case on All Cases Page$")
    public void iNavigateBackToCurrentCaseOnAllCasesPage() {
        allCasesPage = AllCasesPage.initAllCasesPage();
        allCasesPage.navigateBackToCurrentCase();
    }

    @When("^I send Email to \"(.*)\" on all Cases Page$")
    public void iSendEmailToOnAllCasesPage(String addressee) {
        allCasesPage = AllCasesPage.initAllCasesPage();
        allCasesPage.clickSendEmailIcon();
        allCasesPage.fillRequiredToSendEmailFields(addressee);
        allCasesPage.clickSend();
    }

    @Then("^I assert that \"(.*)\" label is present on all Cases Page$")
    public void iAssertThatLabelIsPresentOnAllCasesPage(String label) {
        allCasesPage = AllCasesPage.initAllCasesPage();
        assertThat(allCasesPage.isLabelPresent(label)).isTrue();
    }

    @When("^I send Email to \"(.*)\" on Alert Details Page$")
    public void iSendEmailToOnAlertDetailsPage(String addressee) {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.clickSendEmailIcon();
        alertDetailsManualPage.fillRequiredToSendEmailFields(addressee);
        alertDetailsManualPage.clickSend();
    }

    @Then("^I assert that remembered email is present on Alert Details Page$")
    public void iAssertThatRememberedEmailIsPresentOnAlertDetailsPage() throws InterruptedException {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        assertThat(allAlertsPage.isEmailPresent()).isTrue();
    }

    @When("^I send Email to \"(.*)\" on All Alerts Page$")
    public void iSendEmailToOnAllAlertsPage(String addressee) {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.clickSendEmailIcon();
        allAlertsPage.provideActionComment();
        allAlertsPage.fillRequiredToSendEmailFields(addressee);
        allAlertsPage.clickSend();
    }

    @Then("^I assert that \"(.*)\" label is present on All Alerts Page$")
    public void iAssertThatLabelIsPresentOnAllAlertsPage(String label) {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        assertThat(allAlertsPage.isLabelPresent(label)).isTrue();
    }

    @When("^I link Minor Group if there is no Minor Group linked on Minor Group Details Page$")
    public void iLinkMinorGroupIfThereIsNoMinorGroupLinkedOnMinorGroupDetailsPage() {
        minorGroupDetailsPage = MinorGroupDetailsPage.initMinorGroupDetailsPage();
        minorGroupDetailsPage.linkMinorGroupIfThereIsNoMinorGroupLinked();
    }
}
    @When("^I open alert in status \"(.*)\"$")
    public void iOpenAlertInStatus(String status) {
        allAlertsPage.openAlertInStatus(status);
    }

    @When("^I click on \"(.*)\" alert link on All Alerts$")
    public void iClickOnFirstAlertLinkOnAllAlerts(String row) {
        allAlertsPage.openAlertFromListWithRow(row);
    }

    @Then("^I assert that the \"(.*)\" option is not visible on the Organization Unit dropdown list All Alerts Page$")
    public void iAssertThatTheOptionIsNotVisibleOnTheOrganizationUnitDropownListAllAlertsPage(String option) {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        assertThat(allAlertsPage.isOrgUnitOptionPresent(option)).isFalse();
    }

    @Then("^I assert that the value \"(.*)\" is present on the Select to hide or show columns on All Alerts page$")
    public void iAssertThatTheValueIsPresentOnTheSelectToHideOrShowColumnsOnAllAlertsPage(String value) {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        assertThat(allAlertsPage.isElementPresentOnPlusMinusList(value)).isTrue();
    }

    /**
     * @param id - Searched Alert Id,
     *           if set to "saved" will get this parameter from scenarioDataContainer.getValue("alertId")
     * @throws Exception - exception
     */
    @When("^I search for alert with ID \"(.*)\" on All Alerts page$")
    public void iSearchForAlertWithIdOnAllAlertsPage(String id) throws Exception {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.fillDateFromField("01/05/2009");
        allAlertsPage.fillSearchAlertIdField(id);
        allAlertsPage.fillTypeSubType("");
        allAlertsPage.clickSearch();
    }

    @Then("^I assert that Scenario Name popup on all alerts page contains more than \"(.*)\" characters$")
    public void iAssertThatScenarioNamePopupOnAllAlertsPageContainsMoreThanCharacters(String numberOfChars) {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        assertThat(allAlertsPage.getNumberOfCharsScenarioNamePopup() > Integer.parseInt(numberOfChars)).isTrue();
    }

    @When("^I filter Scenario name on all alerts page using: \"(.*)\"$")
    public void iFilterScenarioNameOnAllAlertsPageUsing(String value) {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.filterResultsTableByScenarioName(value);
    }

    @Then("^I see exactly: \"(.*)\" rows in All Alerts section$")
    public void iSeeExactlyRowsInAllAlertsSection(String rowNumber) {
        assertThat(allAlertsPage.getListOfAlertsSearchResults().size()).isEqualTo(Integer.parseInt(rowNumber));
    }

    @Then("^I assert that Creation Date from All Alerts screen is in correct format$")
    public void iAssertThatCreationDateFromAllAlertsScreenIsInCorrectFormat() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        assertThat(allAlertsPage.utils.checkDateFormat(allAlertsPage.getFirstCreationDate())).isTrue();
    }

    @When("^I click create new alert button on All Alerts page$")
    public void iClickCreateNewAlertButtonOnAllAlertsPage() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.clickCreateNewAlert();
    }

    @Then("^I assert that the alert with ID \"(.*)\" is in the list with status \"(.*)\"$")
    public void iAssertThatTheAlertWithIdIsInTheListWithStatus(String alertId, String status) throws Exception {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        assertThat(allAlertsPage.theAlertStatusIs(alertId)).isEqualTo(status);
    }

    @When("^I open first available alert$")
    public void iOpenFirstAvailableAlert() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.fillDateFromField("01/05/2009");
        allAlertsPage.clickSearch();
        allAlertsPage.openFirstNotLockedAlert();
    }

    @When("^I select \"(.*)\" view on All Alerts page$")
    public void iSelectViewOnAllAlertsPage(String viewType) {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.chooseView(viewType);
    }

    @When("^I click on Assign button on All Alerts page$")
    public void iClickOnAssignButtonOnAllAlertsPage() {
        allAlertsPage.clickOnAssignButton();
    }

    @When("^I click on Assign as Supervisor button on All Alerts page$")
    public void iClickOnAssignAsSupervisorButtonOnAllAlertsPage() {
        allAlertsPage.clickOnAssignAsSupervisorButton();
    }

    @Then("^I assert that workflow action is completed successfully on All Alerts page$")
    public void iAssertThatWorkflowActionIsCompletedSuccessfullyOnAllAlertsPage() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        assertThat(allAlertsPage.getStatusOfWorkflowAction()).contains("success");
    }

    @When("^I go to details of alert: \"(.*)\" on All Alerts page$")
    public void iGoToDetailsOfAlertOnAllAlertsPage(String alertId) {
        allAlertsPage.iOpenAlertDetailsForAlertWithId(alertId);
    }

    @When("^I click on Operations button on Alert Details page$")
    public void iClickOnOperationsButtonOnAlertDetailsPage() {
        alertDetailsPage.clickOnOperationsButton();
    }

    @When("^I go to details of alert from first row on All Alerts page$")
    public void iGoToDetailsOfAlertFromFirstRowOnAllAlertsPage() {
        allAlertsPage.iOpenAlertDetailsForFirstAlertFromList();
    }

    @Then("^I assert that dropdown contains option with text on All Alerts page$")
    public void iAssertThatDropdownContainsOptionWithTextOnAllAlertsPage(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        assertThat(allAlertsPage.checkIfDropdownContainsOption(list)).isTrue();
    }

    @Then("^I assert that dropdown does not contain option with text on All Alerts page$")
    public void iAssertThatDropdownDoesNotContainOptionWithTextOnAllAlertsPage(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        assertThat(allAlertsPage.checkIfDropdownContainsOption(list)).isFalse();
    }

    @Then("^I assert that fields on All Alerts page are:$")
    public void iAssertThatFieldsOnAllAlertsPageAre(DataTable dataTable) {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        List<String> listOfFields = dataTable.asList(String.class);
        assertThat(allAlertsPage.checkIfPageContainsFields(listOfFields)).isTrue();
    }

    @Then("^I assert that elements are displayed on list table on All Alerts page:$")
    public void iAssertThatElementsAreDisplayedOnListTableOnAllAlertsPage(DataTable dataTable) {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        List<String> listOfFields = dataTable.asList(String.class);
        assertThat(allAlertsPage.checkIfElementsAreDisplayedOnListTable(listOfFields)).isTrue();
    }

    @When("^I search for alert that has linked operation ID on All Alerts page$")
    public void iSearchForAlertThatHasLinkedOperationIdOnAllAlertsPage() throws SQLException {
        databaseOperations = new DatabaseOperations();
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.iOpenDetailsOfAlertFetchedFromDatabase(databaseOperations.getAlertWithLinkedOperationId());
    }

    @When("^I click Compare button on All Alerts page$")
    public void iClickCompareButtonOnAllAlertsPage() {
        allAlertsPage.clickOnCompareButton();
    }

    @Then("^I assert that Compare button is visible on All Alerts page$")
    public void iAssertThatCompareButtonIsVisibleOnAllAlertsPage() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        assertThat(allAlertsPage.isCompareButtonVisible()).isTrue();
    }

    @Then("^I assert I receive following warning message on All Alerts page:$")
    public void iAssertIReceiveFollowingWarningMessageOnAllAlertsPage(DataTable dataTable) {
        List<String> message = dataTable.asList(String.class);
        String expectedMessage = message.get(0);
        assertThat(allAlertsPage.getWarningMessage()).contains(expectedMessage);
    }

    @When("^I select check box for first \"(.*)\" alerts in Matching Alerts section on All Alerts page$")
    public void iSelectCheckBoxForFirstAlertsInMatchingAlertsSectionOnAllAlertsPage(int numberOfAlerts) {
        allAlertsPage.selectCheckBoxesForFirstAlerts(numberOfAlerts);
    }

    @When("^I save alert identifier values for first \"(.*)\" alerts in Matching Alerts section on All Alerts page$")
    public void iSaveAlertIdentifierValuesForFirstAlertsInMatchingAlertsSectionOnAllAlertsPage(int numberOfAlerts) {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.saveAlertIdentifierValuesForAlerts(numberOfAlerts);
    }

    @Then("^I assert that the \"(.*)\" option is not visible on the Organization Unit dropdown list All Cases Page$")
    public void iAssertThatTheOptionIsNotVisibleOnTheOrganizationUnitDropdownListAllCasesPage(String option) {
        allCasesPage = AllCasesPage.initAllCasesPage();
        assertThat(allCasesPage.isOrgUnitOptionPresent(option)).isFalse();
    }

    @Then("^I assert that the \"(.*)\" option is not visible on the Organization Unit dropdown list "
            + "All Minor Group Page$")
    public void iAssertThatTheOptionIsNotVisibleOnTheOrganizationUnitDropdownListAllMinorGroupPage(String option) {
        allMinorGroupsPage = AllMinorGroupsPage.initAllMinorGroupsPage();
        assertThat(allMinorGroupsPage.isOrgUnitOptionPresent(option)).isFalse();
    }

    @Then("^The alert status should be \"(.*)\"$")
    public void theAlertStatusShouldBe(String status) {
        alertDetailsPage.selectManagementOfTheAlertTab();
        assertThat(alertDetailsPage.getAlertStatus().contains(status)).isTrue();
    }

    @Then("^The alert is assigned to: \"(.*)\"$")
    public void theAlertIsAssignedTo(String user) {
        assertThat(alertDetailsPage.getAssignedTo().contains(user)).isTrue();
    }

    @Then("^I assert that there is \"(.*)\" button displayed$")
    public void iAssertThatThereIsButtonDisplayed(String buttonName) {
        alertDetailsPage = AlertDetailsPage.initAlertDetailsPage();
        assertThat(alertDetailsPage.isButtonDisplayed(buttonName)).isTrue();
    }

    @Then("^I assert that there is \"(.*)\" button not displayed$")
    public void iAssertThatThereIsButtonNotDisplayed(String buttonName) {
        alertDetailsPage = AlertDetailsPage.initAlertDetailsPage();
        assertThat(alertDetailsPage.isButtonDisplayed(buttonName)).isFalse();
    }

    @When("^I select action type: \"(.*)\"$")
    public void iSelectActionType(String action) {
        alertDetailsPage = AlertDetailsPage.initAlertDetailsPage();
        alertDetailsPage.selectAlertAction(action);
    }

    @When("^I select action type: \"(.*)\" to save$")
    public void iSelectActionTypeToSave(String action) {
        alertDetailsPage = AlertDetailsPage.initAlertDetailsPage();
        alertDetailsPage.selectAlertAction(action, simpleSupport.getAlertDetails());
    }

    @When("^I select value: \"(.*)\" from \"(.*)\" dropdown list on Alert Details Page$")
    public void iSelectValueFromDropdownListOnAlertDetailsPage(String value, String dropdownName) {
        alertDetailsPage = AlertDetailsPage.initAlertDetailsPage();
        alertDetailsPage.selectElementFromDropdown(alertDetailsPage.hoverOverDropdown(dropdownName), value);
    }

    @When("^I open Alert Management tab on the Alert details screen$")
    public void iOpenAlertManagementTabOnTheAlertDetailsScreen() {
        alertDetailsPage = AlertDetailsPage.initAlertDetailsPage();
        alertDetailsPage.selectManagementOfTheAlertTab();
        alertDetailsPage.openPeoplesAndDates();
    }

    @Then("^I save value of \"(.*)\" field on Alert details screen$")
    public void iSaveValueOfFieldOnAlertDetailsScreen(String userValueType) {
        alertDetailsPage = AlertDetailsPage.initAlertDetailsPage();
        simpleSupport = new SimpleSupport();
        switch (userValueType) {
            case "Assigné à":
                simpleSupport.setAlertDetails(userValueType, alertDetailsPage.getAssignedToValue());
                break;
            case "Mis à jour par":
                simpleSupport.setAlertDetails(userValueType, alertDetailsPage.getUpdatedByValue());
                break;
            case "Assigné par":
                simpleSupport.setAlertDetails(userValueType, alertDetailsPage.getAssignedByValue());
                break;
            default:
                break;
        }
    }

    @When("^I save Alert ID from alert details page$")
    public void iSaveAlertIdFromAlertDetailsPage() {
        alertDetailsPage = AlertDetailsPage.initAlertDetailsPage();
        alertDetailsPage.saveAlertId();
    }

    @Then("^I assert that access to Alert actions is forbidden$")
    public void iAssertThatAccessToAlertActionsIsForbidden() {
        alertDetailsPage = AlertDetailsPage.initAlertDetailsPage();
        assertThat(alertDetailsPage.isAccessToAlertActionsForbidden()).isTrue();
    }

    @Then("^I assert that modification of alert fields is forbidden$")
    public void iAssertThatModificationOfAlertFieldsIsForbidden() {
        alertDetailsPage = AlertDetailsPage.initAlertDetailsPage();
        assertThat(alertDetailsPage.isAccessToAlertModificationForbidden()).isTrue();
    }

    @When("^I click on first operation ID link on Alert Details page$")
    public void iClickOnFirstOperationIDLinkOnAlertDetailsPage() {
        alertDetailsPage = AlertDetailsPage.initAlertDetailsPage();
        alertDetailsPage.clickOnFirstOperationIdLink();
    }

    @Then("^I assert that section Alerts List is present on Operation Alert Details page$")
    public void iAssertThatSectionAlertsListIsPresentOnOperationAlertDetailsPage() {
        operationAlertDetailsPage = OperationAlertDetailsPage.initOperationAlertDetailsPage();
        assertThat(operationAlertDetailsPage.isSectionAlertsListPresent()).isTrue();
    }

    @When("^I go to Cases tab on Operation Alert Details page$")
    public void iGoToCasesTabOnOperationAlertDetailsPage() {
        operationAlertDetailsPage = OperationAlertDetailsPage.initOperationAlertDetailsPage();
        operationAlertDetailsPage.goToCasesTab();
    }

    @Then("^I assert that the fields for Alerts tab on Operation Alert Details page are:$")
    public void iAssertThatTheFieldsForAlertsTabOnOperationAlertDetailsPageAre(DataTable dataTable) {
        operationAlertDetailsPage = OperationAlertDetailsPage.initOperationAlertDetailsPage();
        List<String> listOfFields = dataTable.asList(String.class);
        assertThat(operationAlertDetailsPage.checkIfPageContainsFields(listOfFields)).isTrue();
    }

    @Then("^I assert that dropdown contains option with text on Operation Alert Details page$")
    public void iAssertThatDropdownContainsOptionWithTextOnOperationAlertDetailsPage(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        assertThat(operationAlertDetailsPage.checkIfDropdownContainsOption(list)).isTrue();
    }

    @Then("^I assert that dropdown does not contain option with text on Operation Alert Details page$")
    public void iAssertThatDropdownDoesNotContainOptionWithTextOnOperationAlertDetailsPage(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        assertThat(operationAlertDetailsPage.checkIfDropdownContainsOption(list)).isFalse();
    }

    @When("^I click on tab Customer Policies on Alert Details page$")
    public void iClickOnTabCustomerPoliciesOnAlertDetailsPage() {
        alertDetailsPage = AlertDetailsPage.initAlertDetailsPage();
        alertDetailsPage.clickOnCustomerPoliciesTab();
    }

    @When("^I click on first policy ID link on Alert Details page$")
    public void iClickOnFirstPolicyIdLinkOnAlertDetailsPage() {
        alertDetailsPage.clickOnFirstPolicyIdLink();
    }

    @Then("^I assert that there are tabs with below labels on Alert Details page:$")
    public void iAssertThatThereAreTabsWithBelowLabelsOnAlertDetailsPage(DataTable dataTable) {
        alertDetailsPage = AlertDetailsPage.initAlertDetailsPage();
        List<String> listOfFields = dataTable.asList(String.class);
        assertThat(alertDetailsPage.areTabsPresent(listOfFields)).isTrue();
    }

    @Then("^I assert that dropdown contains option with text on Alerts Details page$")
    public void iAssertThatDropdownContainsOptionWithTextOnAlertDetailsPage(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        alertDetailsPage = AlertDetailsPage.initAlertDetailsPage();
        assertThat(alertDetailsPage.checkIfDropdownContainsOption(list)).isTrue();
    }

    @Then("^I assert that dropdown do not contains option with text on Alerts Details page$")
    public void iAssertThatDropdownDontContainsOptionWithTextOnAlertDetailsPage(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        alertDetailsPage = AlertDetailsPage.initAlertDetailsPage();
        assertThat(alertDetailsPage.checkIfDropdownContainsOption(list)).isFalse();
    }

    @Then("^I assert that following columns are present on Alert Details page:$")
    public void iAssertThatFollowingColumnsArePresentOnAlertDetailsPage(DataTable dataTable) {
        List<String> sectionsList = dataTable.asList(String.class);
        for (String section : sectionsList) {
            assertThat(alertDetailsPage.isColumnPresent(section)).isTrue();
        }
    }

    @Then("^I assert that Operation button is present on Alert Details page$")
    public void iAssertThatOperationsButtonIsPresentOnAlertDetailsPage() {
        assertThat(alertDetailsPage.isOperationButtonPresent()).isTrue();
    }

    @Then("^I assert that Accounting Date from Alert Entities for first transaction is in correct format$")
    public void iAssertThatAccountingDateFromAlertEntitiesForFirstTransactionIsInCorrectFormat() {
        alertEntitiesPage = AlertEntitiesPage.initAlertEntitiesPage();
        alertEntitiesPage.waitForTransactionToBeDisplayed();
        assertThat(alertEntitiesPage.utils.checkDateFormat(
                alertEntitiesPage.getFirstAccountingOriginDate())).isTrue();
    }

    @Then("^I assert that Value Date from Alert Entities for transaction: \"(.*)\" is in correct format$")
    public void iAssertThatValueDateFromAlertEntitiesForTransactionIsInCorrectFormat(String transactionId) {
        assertThat(alertEntitiesPage.utils.checkDateFormat(
                alertEntitiesPage.getValueDateByTransactionId(transactionId))).isTrue();
    }

    @Then("^I assert that below sections are duplicated on Alerts Comparison page:$")
    public void iAssertThatBelowSectionsAreDuplicatedOnAlertsComparisonPage(DataTable dataTable) {
        alertsComparisonPage = AlertsComparisonPage.initAlertsComparisonPage();
        List<String> sectionsList = dataTable.asList(String.class);
        assertThat(alertsComparisonPage.areDuplicatedSectionsPresent(sectionsList)).isTrue();
    }

    @Then("^I assert that All Alert Details sections are containing following fields on Alerts Comparison page:$")
    public void iAssertThatAllAlertDetailsSectionsAreContainingFollowingFieldsOnAlertsComparisonPage(
            DataTable dataTable) {
        List<String> fieldsListAlertDetails = dataTable.asList(String.class);
        assertThat(alertsComparisonPage.areFieldsPresentForAllAlertDetailsSections(fieldsListAlertDetails)).isTrue();
    }

    @Then("^I assert that All Details Customer sections are containing following fields on Alerts Comparison page:$")
    public void iAssertThatAllDetailsCustomerSectionsAreContainingFollowingFieldsOnAlertsComparisonPage(
            DataTable dataTable) {
        List<String> fieldsListCustomerDetails = dataTable.asList(String.class);
        assertThat(alertsComparisonPage
                .areFieldsPresentForAllDetailsCustomerSections(fieldsListCustomerDetails)).isTrue();
    }

    @Then("^I assert that Customer Alert Data sections are containing following fields on Alerts Comparison page:$")
    public void iAssertThatCustomerAlertDataSectionsAreContainingFollowingFieldsOnAlertsComparisonPage(
            DataTable dataTable) {
        List<String> fieldsListCustomerAlertData = dataTable.asList(String.class);
        assertThat(alertsComparisonPage
                .areFieldsPresentForCustomerAlertDataSections(fieldsListCustomerAlertData)).isTrue();
    }

    @Then("^I assert that Alert Comparison Summary table contains saved alert id on Alerts Comparison page$")
    public void iAssertThatAlertComparisonSummaryTableContainsSavedAlertIdOnAlertsComparisonPage() throws Exception {
        alertsComparisonPage = AlertsComparisonPage.initAlertsComparisonPage();
        assertThat(alertsComparisonPage.areAlertIdsPresentForAlertComparisonSummaryTableSection()).isTrue();
    }

    @Then("^I assert that Watch List sections are containing following fields on Alerts Comparison page:$")
    public void iAssertThatWatchListSectionsAreContainingFollowingFieldsOnAlertsComparisonPage(DataTable dataTable) {
        List<String> fieldsList = dataTable.asList(String.class);
        assertThat(alertsComparisonPage.areFieldsPresentForWatchListSections(fieldsList)).isTrue();
    }

    @Then("^I assert that there are text areas next to Further Information fields on Alerts Comparison page$")
    public void iAssertThatThereAreTextAreasNextToFurtherInformationFieldsOnAlertsComparisonPage() {
        assertThat(alertsComparisonPage.areTextAreasPresent()).isTrue();
    }

    @Then("^I assert that there is section Alert Comparison Summary on Alerts Comparison page$")
    public void iAssertThatThereIsSectionAlertComparisonSummaryOnAlertsComparisonPage() {
        assertThat(alertsComparisonPage.isAlertComparisonSummarySectionPresent()).isTrue();
    }

    @When("^I save alert status value for first alert in Matching Alerts section on All Alerts page$")
    public void iSaveAlertStatusValuesForFirstAlertsInMatchingAlertsSectionOnAllAlertsPage() {
        allAlertsPage.saveAlertStatusValueForFirstAlert();
    }

    @Then("^I assert that saved alert status is unchanged on All Alerts page$")
    public void iAssertThatSavedAlertStatusIsUnchangedOnAllAlertsPage() throws Exception {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.fillSearchAlertIdField("saved");
        allAlertsPage.fillDateFromField("01/05/2009");
        allAlertsPage.clickSearch();
        assertThat(allAlertsPage.getActualStatusOfAlertFromFirstRow())
                .isEqualTo(allAlertsPage.getSavedAlertStatus());
    }

    @Then("^I assert that first alert is assigned to user \"(.*)\" on All Alerts page$")
    public void iAssertThatFirstAlertIsAssignedToUserOnAllAlertsPage(String userName) {
        assertThat(allAlertsPage.getUserAssignedToAlert()).isEqualTo(userName);
    }

    @When("^I click on first alert id link on All Alerts page$")
    public void iClickOnFirstAlertIdLinkOnAllAlertsPage() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.openFirstAvailableAlert();
    }

    @When("^I assert that Status fields have value Whitelisted on Alerts Comparison page$")
    public void iAssertThatStatusFieldsHaveValueWhitelistedOnAlertsComparisonPage() {
        alertsComparisonPage = AlertsComparisonPage.initAlertsComparisonPage();
        assertThat(alertsComparisonPage.getStatusesFromAllAlertDetailsSection())
                .isEqualTo(alertsComparisonPage.getExpectedStatusesForAllAlertDetailsSection());
    }

    @When("^I go to details of case from first row on All Alerts page$")
    public void iGoToDetailsOfCaseFromFirstRowOnAllAlertsPage() {
        allAlertsPage.openCaseDetailsFromFirstRow();
    }

    @When("^I click on first customer name link on All Alerts page$")
    public void iClickOnFirstCustomerNameLinkOnAllAlertsPage() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.iOpenCustomerDetailsForFirstAlertFromList();
    }

    @When("^I click on the section names on WLM Alerts Comparison page$")
    public void iClickOnTheSectionNamesOnWlmAlertsComparisonPage() {
        alertsComparisonPage = AlertsComparisonPage.initAlertsComparisonPage();
        alertsComparisonPage.clickOnAllSectionNames();
    }

    @Then("^I assert that there is no error message on WLM Alerts Comparison page$")
    public void iAssertThatThereIsNoErrorMessageOnWlmAlertsComparisonPage() {
        assertThat(alertsComparisonPage.getCountOfErrorMessages()).isEqualTo(0);
    }

    @When("^I search and save an alert from Qa Decisions on All Alerts page$")
    public void iSearchAndSaveAnAlertFromQaDecisionsOnAllAlertsPage() throws SQLException {
        databaseOperations = new DatabaseOperations();
        String alertId = databaseOperations.getAlertFromQaDecisions();
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.iOpenDetailsOfAlertFetchedFromDatabase(alertId);
        allAlertsPage.saveAlertId(alertId);
    }

    @When("^I provide \"(.*)\" comment into Comment QA Review and click on \"(.*)\" button on WLM Alert Details page$")
    public void iProvideCommentIntoCommentQaReviewAndClickOnButtonOnWlmAlertDetailsPage(String comment, String button) {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.provideCommentAndClickPassFailButton(comment, button);
    }

    @Then("^I assert that alert has proper comment text \"(.*)\" and decision \"(.*)\" in database$")
    public void iAssertThatAlertHasProperCommentTextAndDecisionInDatabase(String comment, String decision)
            throws Exception {
        databaseOperations = new DatabaseOperations();
        String alertId = allAlertsPage.getSavedAlertId();
        assertThat(databaseOperations.getCommentForAlertIdFromQaDecisions(alertId)).contains(comment);
        assertThat(databaseOperations.getDecisionForAlertIdFromQaDecisions(alertId)).contains(decision);
    }

    @Then("^I assert highlighting is working correctly for Creation Date fields on WLM Alerts Comparison page$")
    public void iAssertHighlightingIsWorkingCorrectlyForCreationDateFieldsOnWlmAlertsComparisonPage() {
        alertsComparisonPage = AlertsComparisonPage.initAlertsComparisonPage();
        alertsComparisonPage.isHighlightingWorkingCorrectlyForCreationDateFields();
    }

    @Then("^I assert highlighting is working correctly for Modification Date fields on WLM Alerts Comparison page$")
    public void iAssertHighlightingIsWorkingCorrectlyForModificationDateFieldsOnWlmAlertsComparisonPage() {
        alertsComparisonPage.isHighlightingWorkingCorrectlyForModificationDateFields();
    }

    @Then("^I assert highlighting is working correctly for Incorporation Date fields on WLM Alerts Comparison page$")
    public void iAssertHighlightingIsWorkingCorrectlyForIncorporationDateFieldsOnWlmAlertsComparisonPage() {
        alertsComparisonPage.isHighlightingWorkingCorrectlyForIncorporationDateFields();
    }

    @Then("^I assert highlighting is working correctly for Date of Birth fields on WLM Alerts Comparison page$")
    public void iAssertHighlightingIsWorkingCorrectlyForDateOfBirthFieldsOnWlmAlertsComparisonPage() {
        alertsComparisonPage.isHighlightingWorkingCorrectlyForDateOfBirthFields();
    }

    @Then("^I assert highlighting is working correctly for Blacklisted fields on WLM Alerts Comparison page$")
    public void iAssertHighlightingIsWorkingCorrectlyForBlacklistedFieldsOnWlmAlertsComparisonPage() {
        alertsComparisonPage.isHighlightingWorkingCorrectlyForBlacklistedFields();
    }

    @When("^I provide and submit a search criteria on Wlm Cases page:$")
    public void iProvideAndSubmitASearchCriteriaOnWlmCasesPage(DataTable dataTable) throws Exception {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        simpleSupport = new SimpleSupport();
        simpleSupport.setWlmCases(list);
        wlmCasesPage = WlmCasesPage.initWlmCasesPage();
        wlmCasesPage.fillWlmCasesFields(simpleSupport.getWlmCases(), list);
        wlmCasesPage.clickSearch();
    }

    @When("^I select first case link on Wlm Cases page$")
    public void iClickOnFirstAlertLinkOnWlmCasesPage() {
        wlmCasesPage.selectFirstCase();
    }

    @When("^I open first available case on Wlm Cases page$")
    public void iOpenFirstAvailableCaseOnWlmCasesPage() {
        wlmCasesPage = WlmCasesPage.initWlmCasesPage();
        wlmCasesPage.openFirstAvailableCase();
    }

    @When("^I sort Case Age column table on Wlm Cases page$")
    public void iSortCaseAgeColumnTableOnWlmCasesPage() {
        wlmCasesPage = WlmCasesPage.initWlmCasesPage();
        wlmCasesPage.sortMatchingCasesTableByCaseAge();
    }

    @When("^I click button with label Create New Case on All Cases page$")
    public void iClickButtonWithLabelOnAllCasesPage() {
        allCasesPage = AllCasesPage.initAllCasesPage();
        allCasesPage.clickCreateNewButton();
    }

    @When("^I provide and submit a search criteria on All Cases page:$")
    public void iProvideAndSubmitASearchCriteriaOnAllCasesPage(DataTable dataTable) throws Exception {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        simpleSupport = new SimpleSupport();
        simpleSupport.setAllCases(list);
        allCasesPage = AllCasesPage.initAllCasesPage();
        allCasesPage.fillAllCasesFields(simpleSupport.getAllCases(), list);
        allCasesPage.clickSearch();
    }

    @When("^I select first case link on All Cases page$")
    public void iClickOnFirstAlertLinkOnAllCasesPage() {
        allCasesPage.selectFirstCase();
    }

    @When("^I click on first not locked case id link on All Cases page$")
    public void iClickOnFirstNotLockedCaseIdLinkOnAllCasesPage() {
        allCasesPage = AllCasesPage.initAllCasesPage();
        allCasesPage.selectFirstNotLockedCase();
    }

    @When("^I click on first not locked alert in status \"(.*)\"$")
    public void iClickOnFirstNotLockedAlertInStatus(String status) {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.openNotLockedAlertInStatus(status);
    }

    @When("^I click on first not locked alert id link on All Alerts page$")
    public void iClickOnFirstNotLockedAlertIdLinkOnAllAlertsPage() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.openFirstNotLockedAlert();
    }

    @When("^I save alert identifier value for first match on All Alerts page$")
    public void iSaveAlertIdentifierValueForFirstMatchOnAllAlertsPage() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.saveAlertIdOfFirstMatch();
    }

    @When("^I navigate to \"(.*)\" tab on Alert Details Page$")
    public void iNavigateToTabOnAlertDetailsPage(String tabName) {
        alertDetailsPage = AlertDetailsPage.initAlertDetailsPage();
        alertDetailsPage.navigateToTab(tabName);
    }

    @When("^I navigate to \"(.*)\" Tab in Content Tab on Alert Details Page$")
    public void iNavigateToTabInContentTabOnAlertDetailsPage(String tabName) {
        alertDetailsPage = AlertDetailsPage.initAlertDetailsPage();
        alertDetailsPage.navigateToSpecifiedTabInContentTab(tabName);
    }

    @When("^I attach document on Alert Details Page$")
    public void iAttachDocumentOnAlertDetailsPage() {
        alertDetailsPage = AlertDetailsPage.initAlertDetailsPage();
        alertDetailsPage.clickAttachFileButton();
        alertDetailsPage.fillRequiredToAttachFileFields();
        alertDetailsPage.clickSave();
    }
}
