package com.netreveal.glue;

import com.netreveal.pages.AlertDetailsManualPage;
import com.netreveal.pages.menuItems.GroupWork.AllAlertsPage;
import com.netreveal.pages.menuItems.GroupWork.AllCasesPage;
import com.netreveal.pages.menuItems.GroupWork.AllMinorGroupsPage;
import com.netreveal.pages.other.CaseDetailsPage;
import com.netreveal.pages.other.MinorGroupDetailsPage;
import com.netreveal.support.SimpleSupport;
import cucumber.api.DataTable;
import cucumber.api.java.en.Then;
import cucumber.api.java.en.When;

import java.util.List;
import java.util.Map;

import static com.google.common.truth.Truth.assertThat;

public class GroupWorkStepDefs {
    private AlertDetailsManualPage alertDetailsManualPage;
    private AllAlertsPage allAlertsPage;
    private AllCasesPage allCasesPage;
    private AllMinorGroupsPage allMinorGroupsPage;
    private CaseDetailsPage caseDetailsPage;
    private MinorGroupDetailsPage minorGroupDetailsPage;
    private SimpleSupport simpleSupport;

    @When("^I \"(.*)\" able to edit an alert on All Alerts screen")
    public void iAbleToEditAlertOnAllAlertsScreen(String ableToDoSo) {
        try {
            allAlertsPage = AllAlertsPage.initAllAlertsPage();
            if (ableToDoSo.equals("am")) {
                assertThat(allAlertsPage.isEditAlertOptionPresent()).isTrue();
            } else {
                assertThat(allAlertsPage.isEditAlertOptionPresent()).isFalse();
            }
        } catch (Exception e) {
            assertThat(true).isFalse();
        }
    }

    @When("^I assign one of alerts to me on All Alerts screen")
    public void iAssignOneOfAlertsToMeOnAllAlertsScreen() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.assignToMe();
    }

    @When("^I am not able to assign one of alerts to me on All Alerts screen")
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

    @When("^I click on \"(.*)\" alert link on All Alerts$")
    public void iClickOnFirstAlertLinkOnAllAlerts(String row) {
        allAlertsPage.openAlertFromListWithRow(row);
    }

    @Then("^I assert that the \"(.*)\" option is not visible on the Organization Unit drop down list All Alerts Page$")
    public void iAssertThatTheOptionIsNotVisibleOnTheOrganizationUnitDropDownListAllAlertsPage(String option) {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        assertThat(allAlertsPage.isOrgUnitOptionPresent(option)).isFalse();
    }

    @Then("^I assert that the \"(.*)\" option is not visible on the Organization Unit drop down list All Cases Page$")
    public void iAssertThatTheOptionIsNotVisibleOnTheOrganizationUnitDropDownListAllCasesPage(String option) {
        allCasesPage = AllCasesPage.initAllCasesPage();
        assertThat(allCasesPage.isOrgUnitOptionPresent(option)).isFalse();
    }

    @Then("^I assert that the value \"(.*)\" is present in the list$")
    public void iAssertThatTheValueIsPresentInTheList(String value) {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        assertThat(allAlertsPage.isElementPresentOnPlusMinusList(value)).isTrue();
    }

    @Then("^I assert that the \"(.*)\" option is not visible on the Organization Unit drop down list "
            + "All Minor Group Page$")
    public void iAssertThatTheOptionIsNotVisibleOnTheOrganizationUnitDropDownListAllMinorGroupPage(String option) {
        allMinorGroupsPage = AllMinorGroupsPage.initAllMinorGroupsPage();
        assertThat(allMinorGroupsPage.isOrgUnitOptionPresent(option)).isFalse();
    }

    @When("^I am searching for alert with ID \"(.*)\" on all alerts page$")
    public void iAmSearchingForAlertWithIdOnAllAlertsPage(String id) {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.fillDateFromField("01/05/2009");
        allAlertsPage.fillSearchAlertIdField(id);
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

    @Then("^I assert that Case with correct ID is displayed$")
    public void iAmSearchingCaseWithCorrectIDIsDisplayed() {
        allCasesPage = AllCasesPage.initAllCasesPage();
        assertThat(allCasesPage.isAppropriateCaseIdPresent()).isTrue();
    }

    @When("^I am searching for all Cases in status \"(.*)\" without open Supplementary Attributes Section$")
    public void iAmSearchingForAllCasesInStatusWithoutOpenSupplementaryAttributesSection(String status) {
        allCasesPage = AllCasesPage.initAllCasesPage();
        allCasesPage.selectStatus(status);
        allCasesPage.clickSearch();
    }

    @When("^I link Alert to current Case on All Alerts Page$")
    public void iLinkAlertToCurrentCaseOnAllAlertsPage() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.chooseFirstAlertCheckBox();
        allAlertsPage.linkAlertToCurrentCase();
        allAlertsPage.provideLinkActionComment();
    }

    @When("^I select the first available alert on All Alerts Page$")
    public void iSelectTheFirstAvailableAlertOnAllAlertsPage() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.selectFirstAvailableAlert();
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
        allAlertsPage.provideLinkActionComment();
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

    @Then("^I assert that the \"(.*)\" option is not visible on the Organization Unit drop down list "
            + "Alert Details Manual Page$")
    public void iAssertThatTheOptionIsNotVisibleOnTheOrganizationUnitDropDownListAlertDetailsManualPage(String option) {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        assertThat(alertDetailsManualPage.isOrgUnitOptionPresent(option)).isFalse();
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
        alertDetailsManualPage.getCardId();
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
        allMinorGroupsPage.clickSaveMinorGroupButton();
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
        allAlertsPage.fillSearchAlertIdField("A000001143%");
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
        alertDetailsManualPage.selectFirstAlertToSelect();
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
        assertThat(caseDetailsPage.isCardLinkedCase()).isTrue();
    }

    @Then("^I assert that selected Task is linked on Alert Details Page$")
    public void iAssertThatSelectedTaskIsLinkedOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        assertThat(alertDetailsManualPage.isThereSuccessLabel()).isTrue();
        assertThat(alertDetailsManualPage.isCorrectTaskLinked()).isTrue();
    }
}