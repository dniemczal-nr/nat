package com.netreveal.glue;

import com.netreveal.pages.other.CaseDetailsPage;
import cucumber.api.java.en.Then;
import cucumber.api.java.en.When;

import static com.google.common.truth.Truth.assertThat;

public class CaseStepDefs {
    private CaseDetailsPage caseDetailsPage;

    @Then("^I see successfully created Case on case Details Page$")
    public void iSeeSuccessfullyCreatedCaseOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        assertThat(caseDetailsPage.verifyCaseCreatedSuccessfully());
    }

    @Then("^I assert that Case is Assigned to \"(.*)\" on Case Details Page$")
    public void iAssertThatCaseIsAssignedToOnCaseDetailsPage(String assignment) {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.openCaseManagementSection();
        assertThat(caseDetailsPage.getAssignedToValue().equals(assignment)).isTrue();
    }

    @Then("^I enter the comment on Action Comment Section on Case Details Page$")
    public void iEnterTheCommentOnActionCommentSectionOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.fillCommentField();
        caseDetailsPage.clickSave();
    }

    @Then("^I assert that Case status is \"(.*)\" on Case Details Page$")
    public void iAssertThatCaseStatusIsOnCaseDetailsPage(String status) {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        assertThat(caseDetailsPage.isCorrectStatusPresent(status)).isTrue();
    }

    @Then("^I am not able to select key action type: \"(.*)\" on Case Details Page$")
    public void andINotAbleToSelectKeyActionTypeOnCaseDetailsPage(String action) {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        assertThat(caseDetailsPage.isCorrectButtonPresent(action)).isFalse();
    }

    @When("^I am getting Case ID from main content on Case Details Page$")
    public void iAmGettingCaseIdFromMainContentOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.getCaseIdFromMainContent();
    }

    @Then("^I check if Case has appropriate Alert with correct status \"(.*)\" in Current Alerts tab on Case Details "
            + "Page$")
    public void iCheckIfCaseHasAppropriateAlertWithCorrectStatusInCurrentAlertsTabOnCaseDetailsPage(String status) {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        assertThat(caseDetailsPage.isAppropriateLinkedAlertStatusPresent(status)).isTrue();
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

    @When("^I link a specific Alert to Current Case on Case Details Page - Mass Action$")
    public void iLinkASpecificAlertToCurrentCaseOnCaseDetailsPageMassAction() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.clickLinkAlertToTheCaseButton();
        caseDetailsPage.fillSearchAlertIdFieldWithSpecificId();
        caseDetailsPage.clickSearch();
        caseDetailsPage.selectFirstAvailableAlert();
    }

    @Then("^I assert that icon \"(.*)\" is not displayed on Case Details Page$")
    public void iAssertThatIconIsNotDisplayedOnCaseDetailsPage(String iconName) {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        assertThat(caseDetailsPage.isCorrectIconPresent(iconName)).isFalse();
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
        caseDetailsPage.chooseLinkAlertToCurrentCaseIcon();
    }

    @When("^I navigate to Current Alerts tab on Case Details Page$")
    public void iNavigateToCurrentAlertsTabOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.clickOnCurrentAlertsTab();
    }

    @Then("^I assert that specific Alert is in Current Alerts tab on Case Details Page$")
    public void iAssertThatSpecificAlertIsInCurrentAlertsTabOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        assertThat(caseDetailsPage.isAppropriateAlertIdPresent()).isTrue();
    }

    @When("^I select the first available alert on Case Details Page$")
    public void iSelectTheFirstAvailableAlertOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.selectFirstAvailableAlertInRelatedAlertTab();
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

    @When("^I click key action type: \"(.*)\" on Case Details Page$")
    public void iClickKeyActionTypeOnCaseDetailsPage(String action) {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.selectCaseAction(action);
    }

    @When("^I link Customer to current Case in Customers tab on Case Details Page$")
    public void iLinkCustomerToCurrentCaseInCustomersTabOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.clickLinkCustomerToCaseArrow();
        caseDetailsPage.findCustomerById("%C%");
        caseDetailsPage.getFirstAvailableCustomerName();
        caseDetailsPage.selectFirstAvailableCustomer();
    }

    @Then("^I assert that remembered Customer is present on Case Details Page$")
    public void iAssertThatRememberedCustomerIsPresentOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        assertThat(caseDetailsPage.isRememberedCustomerPresent()).isTrue();
    }

    @When("^I select remembered Customer on Case Details Page$")
    public void iSelectRememberedCustomerOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.selectRememberedCustomer();
    }

    @When("^I link Customer To current Case by clicking person icon in Subjects tab on Case Details Page$")
    public void iLinkCustomerToCurrentCaseByClickingPersonIconInSubjectsTabOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.clickPersonIconToLinkCustomer();
        caseDetailsPage.findCustomerById("%C%");
        caseDetailsPage.getFirstAvailableCustomerName();
        caseDetailsPage.selectFirstAvailableCustomer();
    }

    @When("^I am getting Case Name on Case Details Page$")
    public void iAmGettingCaseNameOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.getCaseName();
    }

    @Then("^I assert that remembered Account is present on Case Details Page$")
    public void iAssertThatRememberedAccountIsPresentOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        assertThat(caseDetailsPage.isRememberedAccountPresent()).isTrue();
    }

    @When("^I select remembered Account on Case Details Page$")
    public void iSelectRememberedAccountOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.selectRememberedAccount();
    }

    @When("^I link Account To current Case in Accounts tab on Case Details Page$")
    public void iLinkAccountToCurrentCaseInAccountsTabOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.clickLinkAccountToCaseArrow();
        caseDetailsPage.findAccountByName("%A%");
        caseDetailsPage.getFirstAvailableAccountName();
        caseDetailsPage.selectFirstAvailableAccount();
    }

    @Then("^I assert that remembered Transaction is present on Case Details Page$")
    public void iAssertThatRememberedTransactionIsPresentOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        assertThat(caseDetailsPage.isRememberedTransactionPresent()).isTrue();
    }

    @When("^I select remembered Transaction on Case Details Page$")
    public void iSelectRememberedTransactionOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.selectRememberedTransaction();
    }

    @When("^I link Card To Case in Cards tab on Case Details Page$")
    public void iLinkCardToCaseInCardsTabOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.clickLinkCardToCaseArrow();
        caseDetailsPage.findCardByName("%C%");
        caseDetailsPage.getFirstCardNumber();
        caseDetailsPage.selectFirstCard();
    }

    @When("^I select remembered Card on Case Details Page$")
    public void iSelectRememberedCardOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.selectRememberedCard();
    }

    @When("^I link Employee to Case in Subjects tab on Case Details Page$")
    public void iLinkEmployeeToCaseInSubjectsTabOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.clickLinkEmployeeToCaseButton();
        caseDetailsPage.findEmployeeById("%E%");
        caseDetailsPage.getFirstEmployeeName();
        caseDetailsPage.selectFirstEmployee();
    }

    @Then("^I assert that Employee is linked to Case in Employee Tab on Case Details Page$")
    public void iAssertThatEmployeeIsLinkedToCaseInEmployeeTabOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        assertThat(caseDetailsPage.isRememberedEmployeePresent()).isTrue();
    }

    @When("^I link Employee to current Case by clicking person icon in All Subject section on Case Details Page$")
    public void iLinkEmployeeToCurrentCaseByClickingPersonIconInAllSubjectSectionOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.clickPersonIconToLinkEmployee();
        caseDetailsPage.findEmployeeById("%E%");
        caseDetailsPage.getFirstEmployeeName();
        caseDetailsPage.selectFirstEmployee();
    }

    @When("^I select first available Employee checkbox on Case Details Page$")
    public void iSelectFirstAvailableEmployeeCheckboxOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.selectFirstCheckbox();
    }

    @When("^I link Employee to new Case on Case Details Page \\(Mass Action\\)$")
    public void iLinkEmployeeToNewCaseOnCaseDetailsPageMassAction() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.clickLinkEmployeeToNewCaseIcon();
        caseDetailsPage.fillRequiredToCreateNewCaseFields();
        caseDetailsPage.clickContinue();
        caseDetailsPage.clickSave();
    }

    @When("^I get first available Employee Name in Subjects Tab on Case Details Page$")
    public void iGetFirstAvailableEmployeeNameInSubjectsTabOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.getFirstAvailableEmployeeNameInSubjectTab();
    }

    @When("^I select first available Employee on Case Details Page$")
    public void iSelectFirstAvailableEmployeeOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.selectFirstAvailableEmployee();
    }

    @When("^I link Employee to existing Case on Case Details Page \\(Mass Action\\)$")
    public void iLinkEmployeeToExistingCaseOnCaseDetailsPageMassAction() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.clickLinkEmployeeToExistingCaseIcon();
        caseDetailsPage.findCaseById("%C%");
        caseDetailsPage.getFirstCaseName();
        caseDetailsPage.selectFirstCase();
    }

    @When("^I link Associated Party to Case in Subjects tab on Case Details Page$")
    public void iLinkAssociatedPartyToCaseInSubjectsTabOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.clickLinkAssociatedPartyButton();
        caseDetailsPage.findAssociatedPartyByName("%A%");
        caseDetailsPage.getFirstAssociatedPartyName();
        caseDetailsPage.selectFirstAssociatedParty();
        caseDetailsPage.clickMainActionButtonWithOption("Link to Current Case");
    }

    @When("^I link Associated Party by clicking person icon in Subjects tab on Case Details Page$")
    public void iLinkAssociatedPartyByClickingPersonIconInSubjectsTabOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.clickPersonIconToLinkAssociatedParty();
        caseDetailsPage.findAssociatedPartyByName("%A%");
        caseDetailsPage.getFirstSelectAssociatedPartyName();
        caseDetailsPage.selectFirstAssociatedParty();
    }

    @When("^I select first Associated Party checkbox on Case Details Page$")
    public void iSelectFirstAssociatedPartyCheckboxOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.chooseFirstAssociatedPartyCheckbox();
    }

    @When("^I select remembered Associated Party on Case Details Page$")
    public void iSelectRememberedAssociatedPartyOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.selectRememberedAssociatedParty();
    }
}