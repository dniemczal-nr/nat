package com.netreveal.glue;

import com.netreveal.pages.AlertDetailsManualPage;
import com.netreveal.pages.alert.CreateAlertStepOnePage;
import com.netreveal.pages.alert.CreateAlertStepTwoPage;
import com.netreveal.pages.alert.SearchEimUserToAssignAlertPage;
import com.netreveal.pages.menuItems.groupWork.AllAlertsPage;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;

import static com.google.common.truth.Truth.assertThat;

public class AlertStepDefs {
    private AlertDetailsManualPage alertDetailsManualPage;
    private AllAlertsPage allAlertsPage;
    private CreateAlertStepOnePage createAlertStepOnePage;
    private CreateAlertStepTwoPage createAlertStepTwoPage;
    private SearchEimUserToAssignAlertPage searchEimUserToAssignAlertPage;

    @When("^I choose group: \"(.*)\", fill description: \"(.*)\" and score: \"(.*)\"")
    public void iChooseGroupFillDescriptionAndScore(String group, String description, String score) {
        searchEimUserToAssignAlertPage = SearchEimUserToAssignAlertPage.initSearchEimUserToAssignAlertPage();
        searchEimUserToAssignAlertPage.chooseUserGroup(group);
        searchEimUserToAssignAlertPage.chooseUser();
        createAlertStepOnePage = CreateAlertStepOnePage.initCreateAlertStepOnePage();
        createAlertStepOnePage.fillAlertDescription(description);
        createAlertStepOnePage.clickNextPageButton();
        createAlertStepTwoPage = CreateAlertStepTwoPage.initCreateAlertStepTwoPage();
        createAlertStepTwoPage.fillScore(score);
        createAlertStepTwoPage.clickNextPageButton();
    }

    @When("^I fill description: \"(.*)\" and score: \"(.*)\"")
    public void iFillDescriptionAndScore(String description, String score) {
        createAlertStepOnePage = CreateAlertStepOnePage.initCreateAlertStepOnePage();
        createAlertStepOnePage.fillAlertDescription(description);
        createAlertStepOnePage.clickNextPageButton();
        createAlertStepTwoPage = CreateAlertStepTwoPage.initCreateAlertStepTwoPage();
        createAlertStepTwoPage.fillScore(score);
        createAlertStepTwoPage.clickNextPageButton();
    }

    @Then("^I assert that I can not go to Alert Details Page by clicking Alert Identifier$")
    public void iAssertThatICanNotGoToAlertDetailsPageByClickingAlertIdentifier() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        assertThat(allAlertsPage.isAlertIdentifierClickable()).isFalse();
    }

    @When("^I open AML Alerts Tab on Alert Details Page$")
    public void iOpenAmlAlertsTabOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.clickOpenAmlAlertsTab();
    }

    @Then("^I assert that Alert with correct ID is displayed on All Alert Page$")
    public void iAssertThatAlertWithCorrectIdIsDisplayedOnAllAlertPage() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        assertThat(allAlertsPage.isAppropriateAlertIdPresent()).isTrue();
    }

    @When("^I am clearing search criteria on All Alerts Page$")
    public void iAmClearingSearchCriteriaOnAllAlertsPage() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.clickClearButtonToClearSearchCriteria();
    }

    @Then("^I assert that warning with id \"(.*)\" is displayed on Alert Details Page$")
    public void iAssertThatWarningWithIdIsDisplayedOnAlertDetailsPage(String warningId) {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        assertThat(allAlertsPage.isAppropriateWarningPresent(warningId)).isTrue();
    }

    @Then("^I select group \"(.*)\" to whom the alert will be assigned on Alert Details Page$")
    public void iSelectGroupToWhomTheAlertWillBeAssignedOnAlertDetailsPage(String groupName) {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.selectGroupToWhomTheAlertWillBeAssigned(groupName);
    }

    @Then("^I select first alert and choose icon Assign \\(Mass Action\\) in Open AML Alerts Tab "
            + "on Alert Details Page$")
    public void iSelectSecondAlertAndChooseIconAssignMassActionInOpenAMLAlertsTabOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.chooseFirstCheckbox();
        alertDetailsManualPage.assignAlertByClickAssignIcon();
    }

    @Then("^I assert that Alert is assigned to \"(.*)\" on All Alerts Page$")
    public void iAssertThatAlertIsAssignedToOnAllAlertsPage(String assignment) {
        alertDetailsManualPage.makeSureThatPeopleAndDatesSectionIsOpen();
        assertThat(alertDetailsManualPage.isAppropriateAssignmentPresent(assignment)).isTrue();
    }

    @Then("^I select first alert and choose icon Assign \\(Mass Action\\) on All Alerts Page$")
    public void iSelectFirstAlertAndChooseIconAssignMassActionOnAllAlertsPage() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.chooseFirstAlertCheckBoxAllAlertsPage();
        allAlertsPage.assignIconByClickinIcon();
    }

    @Then("^I am getting Alert ID from first Alert on All Alerts Page$")
    public void iAmGettingAlertIdFromFirstAlertOnAllAlertsPage() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.getAlertIdFromFirstAlert();
    }

    @Then("^I assert that first Alert is assigned to user \"(.*)\" on All Alerts Page$")
    public void iAssertThatFirstAlertIsAssignedToUserOnAllAlertsPage(String assignment) {
        assertThat(allAlertsPage.getAssignment().contains(assignment));
    }

    @When("^I am updating description area with text on Alert Details Page$")
    public void iAmUpdatingDescriptionAreaWithTextOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.fillDescriptionField();
        alertDetailsManualPage.clickUpdateButton();
    }

    @Then("^I assert that description field contains data entered during edition on Alert Details Page$")
    public void iAssertThatDescriptionFieldContainsDataEnteredDuringEditionOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        assertThat(alertDetailsManualPage.isTextEnteredDuringEditionPresent()).isTrue();
    }

    @Then("I assert that {string} field contains data entered during edition on Alert Details Page")
    public void iAssertThatFieldContainsDataEnteredDuringEditionOnAlertDetailsPage(String fieldName) {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        assertThat(alertDetailsManualPage.isDataEnteredDuringEditionPresent(fieldName)).isTrue();
    }

    @Then("^I assert that I can not Update Alert on Alert Details Page$")
    public void iAssertThatICanNotUpdateAlertOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        assertThat(alertDetailsManualPage.isUpdateAlertDetailsButtonPresent()).isFalse();
    }

    @Then("^I assert that Alert status equals \"(.*)\" and Alert is assigned to \"(.*)\"$")
    public void iAssertThatAlertStatusEqualsAndAlertIsAssignedTo(String status, String user) {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        assertThat(alertDetailsManualPage.isCorrectStatusPresent(status)).isTrue();
        alertDetailsManualPage.makeSureThatPeopleAndDatesSectionIsOpen();
        assertThat(alertDetailsManualPage.isAppropriateAssignmentPresent(user)).isTrue();
    }

    @When("^I click back button on Alert Details Page$")
    public void iClickBackButtonOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.clickBackButton();
    }

    @Then("^I assert that Alert is assigned to \"(.*)\" in Open AML Alerts Tab$")
    public void iAssertThatAlertIsAssignedToInOpenAMLAlertsTab(String assignment) throws InterruptedException {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        assertThat(alertDetailsManualPage.isAppropriateAssignmentPresentInOpenAMLAlertsTab(assignment)).isTrue();
    }

    @When("^I link Employee to current Case on Alert Details Page \\(Mass Action\\)$")
    public void iLinkEmployeeToCurrentCaseOnAlertDetailsPageMassAction() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.clickLinkEmployeeToCurrentCaseIcon();
    }

    @Then("^I assert that save button is not present on Alert Details Page$")
    public void iAssertThatSaveButtonIsNotPresentOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        assertThat(alertDetailsManualPage.isSaveButtonPresent()).isFalse();
    }

    @Then("^I assert that key actions section is empty on Alert Details Page$")
    public void iAssertThatKeyActionsSectionIsEmptyOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        assertThat(alertDetailsManualPage.isKeyActionsSectionEmpty()).isTrue();
    }

    @Then("^I assert that note can not be added to Alert on Alert Details Page$")
    public void iAssertThatNoteCanNotBeAddedToAlertOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        assertThat(alertDetailsManualPage.isAddNoteButtonPresent()).isFalse();
    }

    @Then("^I assert that task can not be added to Alert on Alert Details Page$")
    public void iAssertThatTaskCanNotBeAddedToAlertOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        assertThat(alertDetailsManualPage.isAddTaskButtonPresent()).isFalse();
    }

    @Then("^I assert that \"(.*)\" can not be linked to Alert in Entity tab on Alert Details Page$")
    public void iAssertThatCanNotBeLinkedToAlertOnAlertDetailsPage(String entity) {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        assertThat(alertDetailsManualPage.isLinkEntityToAlertButtonPresentInEntityTab(entity)).isFalse();
    }

    @Then("^I assert that \"(.*)\" can not be linked to Alert in Subjects tab on Alert Details Page$")
    public void iAssertThatCanNotBeLinkedToAlertInSubjectsTabOnAlertDetailsPage(String entity) {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        assertThat(alertDetailsManualPage.isLinkEntityToAlertButtonPresentInSubjectsTab(entity)).isFalse();
    }

    @Then("^I assert that \"(.*)\" can not be linked to Alert in Content tab on Alert Details Page$")
    public void iAssertThatCanNotBeLinkedToAlertInContentTabOnAlertDetailsPage(String entity) {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        assertThat(alertDetailsManualPage.isLinkEntityToAlertButtonPresentInContentTab(entity)).isFalse();
    }

    @Then("^I assert that File can not be add to Alert in Content tab on Alert Details Page$")
    public void iAssertThatFileCanNotBeAddToAlertInContentTabOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        assertThat(alertDetailsManualPage.isAddFileToAlertButtonPresentInContentTab()).isFalse();
    }

    @Then("^I assert that Email can not be send in Content tab on Alert Details Page$")
    public void iAssertThatEmailCanNotBeSendInContentTabOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        assertThat(alertDetailsManualPage.isSendEmailButtonPresentInContentTab()).isFalse();
    }

    @Then("^I assert that Notification can not be send in Content tab on Alert Details Page$")
    public void iAssertThatNotificationCanNotBeSendInContentTabOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        assertThat(alertDetailsManualPage.isSendNotificationButtonPresentInContentTab()).isFalse();
    }

    @When("^I create a new Task if there is no Task assigned to \"(.*)\" added on Alert Details Page$")
    public void iCreateANewTaskIfThereIsNoTaskAssignedToAddedOnAlertDetailsPage(String user) {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.createNewTaskIfThereIsNoTaskAssignedToUserAdded(user);
    }

    @When("^I get task description from first available task assigned to \"(.*)\" on Alert Details Page$")
    public void iGetTaskDescriptionFromFirstAvailableTaskAssignedToOnAlertDetailsPage(String user) {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.getTaskDescriptionFromFirstAvailableTaskAssignedToUser(user);
    }

    @When("^I delete remembered task using trash icon on Alert Details Page$")
    public void iDeleteRememberedTaskUsingTrashIconOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.deleteRememberedTaskUsingTrashIcon();
    }

    @When("I edit Alert {string} field on Alert Details Page")
    public void iEditAlertFieldOnAlertDetailsPage(String fieldName) {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.editAlertField(fieldName);
        alertDetailsManualPage.clickSave();
    }

    @When("I assign first not locked Alert to me \\(using hyperlink) on Alert Details Page")
    public void iAssignFirstNotLockedAlertToMeUsingHyperlinkOnAlertDetailsPage() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.assignFirstNotLockedAlertToMeUsingHyperlink();
    }

    @Then("I assert that Alert is assigned to user {string} on Alert Details Page")
    public void iAssertThatAlertIsAssignedToUserOnAlertDetailsPage(String user) {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        assertThat(alertDetailsManualPage.isCorrectAssignmentPresent(user)).isTrue();
    }

    @When("I make sure that information about assignment is visible on Alert Details Page")
    public void iMakeSureThatInformationAboutAssignmentIsVisibleOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.makeSureThatAlertDetailsAreDisplayed();
        alertDetailsManualPage.makeSureThatPeopleAndDatesSectionIsOpen();
    }
}