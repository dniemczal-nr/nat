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

    @Then("^I click key action type: \"(.*)\" depending on the status \"(.*)\"$")
    public void iClickKeyActionTypeDependingOnTheStatus(String action, String status) {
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

    @Then("^I assert that Case status is \"(.*)\"$")
    public void iAssertThatCaseStatusIs(String status) {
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

    @Then("^I check if Case has appropriate Alert with correct status \"(.*)\" in Current Alerts tab$")
    public void iCheckIfCaseHasAppropriateAlertWithCorrectStatusInCurrentAlertsTab(String status) {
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

    @When("^I am searching for all alerts in status \"(.*)\" using subsearcher on Case Details Page$")
    public void iAmSearchingForAllAlertsInStatusUsingSubsearcherOnCaseDetailsPage(String status) {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.searchAlertInStatusUsingSubsearcher(status);
    }

    @When("^I select first alert and choose icon link Alert to current Case \\(Mass Action\\) in Related Alerts tab "
            + "on Case Detail Page$")
    public void iSelectFirstAlertAndChooseIconLinkAlertToCurrentCaseMassActionInRelatedAlertsTabOnCaseDetailPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.chooseFirstAlertCheckBox();
        caseDetailsPage.chooseLinkAlertToCurentCaseIcon();
    }

    @When("^I navigate to Current Alerts tab on Case Details Page$")
    public void iNavigateToCurrentAlertsTabOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.clickOnCurrentAlertsTab();
    }

    @When("^I assert that specific Alert is in Current Alerts tab on Case Details Page$")
    public void iAssertThatSpecificAlertIsInCurrentAlertsTabOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        assertThat(caseDetailsPage.isAppropriateAlertIdPresent()).isTrue();
    }

    @When("^I select the first available alert on Case Details Page$")
    public void iSelectTheFirstAvailableAlertOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.selectFirstAvailableAlertinRelatedAlertTab();
    }

    @When("^I navigate to Related Cases tab on Case Details Page$")
    public void iNavigateToRelatedCasesTabOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.clickOnRelatedCasesTab();
    }

    @When("^I navigate to Related Alerts tab on Case Details Page$")
    public void iNavigateToRelatedAlertsTabOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.clickOnRelatedAlertsTab();
    }

    @When("^I am getting Alert ID from first Alert in Related Alerts tab on Case Details Page$")
    public void iAmGettingAlertIDFromFirstAlertInRelatedAlertsTabOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.getAlertIdFromFirstAlertInRelatedAlertsTab();
    }
}
