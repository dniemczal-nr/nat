package com.netreveal.glue;

import com.netreveal.pages.AlertDetailsManualPage;
import com.netreveal.pages.alert.CreateAlertStepOnePage;
import com.netreveal.pages.alert.CreateAlertStepTwoPage;
import com.netreveal.pages.alert.SearchEimUserToAssignAlertPage;
import com.netreveal.pages.menuItems.groupWork.AllAlertsPage;
import com.netreveal.pages.other.AmlAlertDetailsPage;
import com.netreveal.pages.other.WlmSanctionsAndPepDetailsPage;
import com.netreveal.pages.other.WlmTransactionFilteringAlertDetailsPage;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;

import java.time.DayOfWeek;
import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import java.util.Locale;

import static com.google.common.truth.Truth.assertThat;

public class AlertStepDefs {
    private AlertDetailsManualPage alertDetailsManualPage;
    private AllAlertsPage allAlertsPage;
    private CreateAlertStepOnePage createAlertStepOnePage;
    private CreateAlertStepTwoPage createAlertStepTwoPage;
    private SearchEimUserToAssignAlertPage searchEimUserToAssignAlertPage;
    private WlmTransactionFilteringAlertDetailsPage wlmTransactionFilteringAlertDetailsPage;
    private AmlAlertDetailsPage amlAlertDetailsPage;
    private WlmSanctionsAndPepDetailsPage wlmSanctionsAndPepDetailsPage;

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
    }

    @Then("^I assert that description area contains text entered during the edition on Alert Details Page$")
    public void iAssertThatDescriptionAreaContainsTextEnteredDuringTheEditionOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        assertThat(alertDetailsManualPage.isTextEnteredDuringEditionPresent()).isTrue();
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
        assertThat(alertDetailsManualPage.isAppropriateAssignmentPresentInOpenAMLAlertsTab(assignment)).isTrue();
    }

    @When("^I link Employee to current Case on Alert Details Page \\(Mass Action\\)$")
    public void iLinkEmployeeToCurrentCaseOnAlertDetailsPageMassAction() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.clickLinkEmployeeToCurrentCaseIcon();
    }

    @When("^I remember favourite user for Assign key action$")
    public void iRememberFavouriteUserForAssignKeyAction() {
        searchEimUserToAssignAlertPage = SearchEimUserToAssignAlertPage.initSearchEimUserToAssignAlertPage();
        searchEimUserToAssignAlertPage.rememberFirstUserOnMyFavouriteUsersSection();
    }

    @Then("^I assert that alert was assigned to the correct favourite user$")
    public void iAssertThatAlertWasAssignedToTheCorrectFavouriteUser() {
        searchEimUserToAssignAlertPage = SearchEimUserToAssignAlertPage.initSearchEimUserToAssignAlertPage();
        wlmTransactionFilteringAlertDetailsPage = WlmTransactionFilteringAlertDetailsPage
                .initWlmTransactionFilteringAlertDetailsPage();
        assertThat(searchEimUserToAssignAlertPage.getFirstUserOnMyFavouriteUsersSectionFromContainer()
                .equals(wlmTransactionFilteringAlertDetailsPage.getAssignedToUser())).isTrue();
    }

    @Then("^I assert that alert has correct sla equal to: \"(\\d*)\" based on Created on date and due date "
            + "on AML details Page$")
    public void iAssertThatAlertHasCorrectSlaEqualToBasedOnCreatedOnDateAndDueDateOnAmlDetailsPage(int numDays) {
        amlAlertDetailsPage = AmlAlertDetailsPage.initAmlAlertDetailsPage();
        DateTimeFormatter formatter = DateTimeFormatter.ofPattern("MM/dd/yyyy");
        formatter = formatter.withLocale(Locale.ENGLISH);
        //Create on date: String -> LocalDate
        LocalDate date = LocalDate.parse(amlAlertDetailsPage.getCreatedOnDate(),
                formatter);
        int addedDays = 0;
        while (addedDays < numDays) {
            date = date.plusDays(1);
            if (!(date.getDayOfWeek() == DayOfWeek.SATURDAY || date.getDayOfWeek() == DayOfWeek.SUNDAY)) {
                addedDays++;
            }
        }
        assertThat(date.format(formatter).equals(amlAlertDetailsPage.getDueDate())).isTrue();
    }

    @Then("^I assert that alert has correct sla equal to: \"(\\d*)\" based on Created on date and due date "
            + "on WLM Sanctions and Pep details Page$")
    public void iAssertThatAlertHasCorrectSlaEqualToBasedOnCreatedOnDateAndDueDateOnWlmSanctionsAndPepDetailsPage(
            int numDays) {
        wlmSanctionsAndPepDetailsPage = WlmSanctionsAndPepDetailsPage.initWlmSanctionsAndPepDetailsPage();
        DateTimeFormatter formatter = DateTimeFormatter.ofPattern("MM/dd/yyyy");
        formatter = formatter.withLocale(Locale.ENGLISH);
        //Create on date: String -> LocalDate
        LocalDate date = LocalDate.parse(wlmSanctionsAndPepDetailsPage.getCreatedOnDate(),
                formatter);
        int addedDays = 0;
        while (addedDays < numDays) {
            date = date.plusDays(1);
            if (!(date.getDayOfWeek() == DayOfWeek.SATURDAY || date.getDayOfWeek() == DayOfWeek.SUNDAY)) {
                addedDays++;
            }
        }
        assertThat(date.format(formatter).equals(wlmSanctionsAndPepDetailsPage.getDueDate())).isTrue();
    }

    @Then("^I assert that due date is overdue on CDD Alert Details Page")
    public void iAssertThatDueDateIsOverdueOnCDDAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        assertThat(alertDetailsManualPage.isDateOverdue()).isTrue();
    }

    @Then("^I assert that due date is not overdue on CDD Alert Details Page")
    public void iAssertThatDueDateIsNotOverdueOnCDDAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        assertThat(alertDetailsManualPage.isDateOverdue()).isFalse();
    }

}