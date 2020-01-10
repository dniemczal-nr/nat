package com.netreveal.glue;

import com.netreveal.pages.other.CaseDetailsPage;
import cucumber.api.java.en.Then;
import cucumber.api.java.en.When;

import static com.google.common.truth.Truth.assertThat;

public class CaseStepDefs {
    private CaseDetailsPage caseDetailsPage;


    @Then("^I assert that the \"(.*)\" option is not visible on the Organization Unit drop down list "
            + "Case Details Page$")
    public void iAssertThatTheOptionIsNotVisibleOnTheOrganizationUnitDropDownListCaseDetailsPage(String option) {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        assertThat(caseDetailsPage.isOrgUnitOptionPresent(option)).isFalse();
    }

    @Then("^I see successfully created Case$")
    public void iSeeSuccessfullyCreatedCase() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        assertThat(caseDetailsPage.verifyCaseCreatedSuccessfully());
    }

    @Then("^I assert that Case is Assigned to \"(.*)\"$")
    public void iAssertThatCaseIsAssignedTo(String assignment) {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.openCaseManagementSection();
        assertThat(caseDetailsPage.getAssignedToValue().equals(assignment)).isTrue();
    }

    @Then("^I am clicking on key action type: \"(.*)\" depending on the status \"(.*)\"$")
    public void iAmClickingOnKeyActionTypeDependingOnTheStatus(String action, String status) {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.selectCaseAction(action, status);
    }

    @Then("^I enter the comment on Action Comment Section for action \"(.*)\" on Case Details Page$")
    public void iEnterTheCommentOnActionCommentSectionForActionOnCaseDetailsPage(String action) {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.fillCommentField(action);
    }

    @Then("^I enter the comment on Action Comment Section on Case Details Page$")
    public void iEnterTheCommentOnActionCommentSectionOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.fillCommentField();
        caseDetailsPage.clickSave();
    }

    @Then("^The Case status should be: \"(.*)\"$")
    public void theCaseStatusShouldBe(String status) {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        assertThat(caseDetailsPage.isCorrectStatusPresent(status)).isTrue();
    }

    @Then("^I am not able to select key action type: \"(.*)\"$")
    public void andINotAbleToSelectKeyActionType(String action) {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        assertThat(caseDetailsPage.isCorrectButtonPresent(action)).isFalse();
    }

    @When("^I am getting Case ID from main content$")
    public void iAmGettingCaseIdFromMainContent() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.getCaseIdFromMainContent();
    }

    @Then("^I am checking if Case has appropriate Alert with correct status \"(.*)\" in Current Alerts tab$")
    public void iAmCheckingIfCaseHasAppropriateAlertWithCorrectStatusInCurrentAlertsTab(String status) {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        assertThat(caseDetailsPage.isAppropriateLinkdAlertStatusPresent(status)).isTrue();
    }

    @When("^I am updating description area with text on Case Details Page$")
    public void iAmUpdatingDescriptionAreaWithTextOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.fillDescriptionField();
    }

    @Then("^I assert that description area contains text entered during the edition on Case Details Page$")
    public void iAssertThatDescriptionAreaContainsTextEnteredDuringTheEditionOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        assertThat(caseDetailsPage.isTextEnteredDuringEditionPresent()).isTrue();
    }

    @Then("^I assert that there is no Update Case Details Button on Case Details Page$")
    public void iAssertThatThereIsNoUpdateCaseDetailsButtonOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        assertThat(caseDetailsPage.isUpdateCaseDetailsButtonPresent()).isFalse();
    }

    @Then("^I assert that entities that are linked to the selected alert are also linked to the case$")
    public void iAssertThatEntitiesThatAreLinkedToTheSelectedAlertAreAlsoLinkedToTheCase() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.getIntoCardsTab();
        assertThat(caseDetailsPage.isAppropriateCardIdPresent()).isTrue();
    }

    @When("^I am going back to current Alert$")
    public void iAmGoingBackToCurrentAlert() {
        caseDetailsPage.clickCurrentAlertButton();
    }

    @When("^I link an Alert to Current Case on Case Details Page$")
    public void iLinkAnAlertToCurrentCaseOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.clickLinkAlertToCurrentCaseButton();
        caseDetailsPage.fillSearchAlertIdField("%A%");
        caseDetailsPage.clickSearch();
        caseDetailsPage.selectFirstAvailableAlert();
    }

    @When("^I link a specific Alert to Current Case on Case Details Page - Mass Action$")
    public void iLinkASpecificAlertToCurrentCaseOnCaseDetailsPageMassAction() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.clickLinkAlertToCurrentCaseButton();
        caseDetailsPage.fillSearchAlertIdFieldWithSpecificId();
        caseDetailsPage.clickSearch();
        caseDetailsPage.selectFirstAvailableAlert();
    }

    @Then("^I assert that button \"(.*)\" is not displayed on Case Details Page$")
    public void iAssertThatButtonIsNotDisplayedOnCaseDetailsPage(String buttonName) {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        assertThat(caseDetailsPage.isCorrectButtonPresent(buttonName)).isFalse();
    }

    @When("^I navigate to Related Alerts tab on Case Details Page$")
    public void iNavigateToRelatedAlertsTabOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.clickOnRelatedAlertsTab();
    }

    @When("^I link first Alert to Current Case from Related Alerts tab on Case Details Page$")
    public void iLinkFirstAlertToCurrentCaseFromRelatedAlertsTabOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.clickOnFirstCheckboxInRelatedAlertsTab();
        caseDetailsPage.clickLinkAlertToCurrentCaseIcon();
    }

    @When("^I am getting Alert ID from first Alert in Related Alerts tab on Case Details Page$")
    public void iAmGettingAlertIDFromFirstAlertInRelatedAlertsTabOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.getAlertIdFromFirstAlertInRelatedAlertsTab();
    }

    @Then("^I assert that storage Alert is not displayed in Related Alerts Tab on Case Detail Page$")
    public void iAssertThatStorageAlertIsNotDisplayedInRelatedAlertsTabOnCaseDetailPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        assertThat(caseDetailsPage.isStoredAlerIdPresent()).isFalse();
    }

    @When("^I am going to Current Alerts tab$")
    public void iAmGoingToCurrentAlertsTab() {
        caseDetailsPage.clickCurrentAlertTab();
    }

    @Then("^I assert that storage Alert is displayed in Current Alerts Tab on Case Detail Page$")
    public void iAssertThatStorageAlertIsDisplayedInCurrentAlertsTabOnCaseDetailPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        assertThat(caseDetailsPage.isStoredAlerIdPresent()).isTrue();
    }

    @When("^I search Alert with specific Alert Identifier on Related Alerts Section on Case Details Page$")
    public void iSearchAlertWithSpecificAlertIdentifierOnRelatedAlertsSectionOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.clickOnSearchFieldInRelatedAlertsSection();
        caseDetailsPage.provideStoredIdToSearchFieldInRelatedAlertsSection();
    }
}
