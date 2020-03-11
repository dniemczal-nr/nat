package com.netreveal.glue;

import com.netreveal.pages.Alert.CreateAlertStepOnePage;
import com.netreveal.pages.Alert.CreateAlertStepTwoPage;
import com.netreveal.pages.Alert.SearchEimUserToAssignAlertPage;
import com.netreveal.pages.AlertDetailsManualPage;
import com.netreveal.pages.menuItems.GroupWork.AllAlertsPage;
import com.netreveal.pages.other.AlertEntitiesPage;
import com.netreveal.pages.other.AmlAlertDetailsPage;
import com.netreveal.support.SimpleSupport;
import cucumber.api.java.en.Then;
import cucumber.api.java.en.When;

import static com.google.common.truth.Truth.assertThat;

public class AlertStepDefs {
    private AlertDetailsManualPage alertDetailsManualPage;
    private AlertEntitiesPage alertEntitiesPage;
    private AllAlertsPage allAlertsPage;
    private AmlAlertDetailsPage amlAlertDetailsPage;
    private CreateAlertStepOnePage createAlertStepOnePage;
    private CreateAlertStepTwoPage createAlertStepTwoPage;
    private SearchEimUserToAssignAlertPage searchEimUserToAssignAlertPage;
    private SimpleSupport simpleSupport;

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

    @Then("^The alert status should be \"(.*)\"$")
    public void theAlertStatusShouldBe(String status) {
        amlAlertDetailsPage.selectManagementOfTheAlertTab();
        assertThat(amlAlertDetailsPage.getAlertStatus().contains(status)).isTrue();
    }

    @Then("^The alert is assigned to: \"(.*)\"$")
    public void theAlertIsAssignedTo(String user) {
        assertThat(amlAlertDetailsPage.getAssignedTo().contains(user)).isTrue();
    }

    @Then("^I assert that there is \"(.*)\" button displayed$")
    public void iAssertThatThereIsButtonDisplayed(String buttonName) {
        amlAlertDetailsPage = AmlAlertDetailsPage.initAmlAlertDetailsPage();
        assertThat(amlAlertDetailsPage.isButtonDisplayed(buttonName)).isTrue();
    }

    @When("^I select action type: \"(.*)\"$")
    public void iSelectActionType(String action) {
        amlAlertDetailsPage = AmlAlertDetailsPage.initAmlAlertDetailsPage();
        amlAlertDetailsPage.selectAlertAction(action);
    }

    @When("^I select action type: \"(.*)\" to save$")
    public void iSelectActionTypeToSave(String action) {
        amlAlertDetailsPage = AmlAlertDetailsPage.initAmlAlertDetailsPage();
        amlAlertDetailsPage.selectAlertAction(action, simpleSupport.getAlertDetails());
    }

    @When("^I select value: \"(.*)\" from \"(.*)\" dropdown list on aml Alert Details Page$")
    public void iSelectValueFromDropdownListOnAmlAlertDetailsPage(String value, String dropdownName) {
        amlAlertDetailsPage = AmlAlertDetailsPage.initAmlAlertDetailsPage();
        amlAlertDetailsPage.selectElementFromDropdown(amlAlertDetailsPage.hoverOverDropdown(dropdownName), value);
    }

    @When("^I open Alert Management tab on the Alert details screen$")
    public void iOpenAlertManagementTabOnTheAlertDetailsScreen() {
        amlAlertDetailsPage = AmlAlertDetailsPage.initAmlAlertDetailsPage();
        amlAlertDetailsPage.selectManagementOfTheAlertTab();
        amlAlertDetailsPage.openPeoplesAndDates();
    }

    @Then("^I save value of \"(.*)\" field on Alert details screen$")
    public void iSaveValueOfFieldOnAlertDetailsScreen(String userValueType) {
        amlAlertDetailsPage = AmlAlertDetailsPage.initAmlAlertDetailsPage();
        simpleSupport = new SimpleSupport();
        switch (userValueType) {
            case "Assigné à":
                simpleSupport.setAlertDetails(userValueType, amlAlertDetailsPage.getAssignedToValue());
                break;
            case "Mis à jour par":
                simpleSupport.setAlertDetails(userValueType, amlAlertDetailsPage.getUpdatedByValue());
                break;
            case "Assigné par":
                simpleSupport.setAlertDetails(userValueType, amlAlertDetailsPage.getAssignedByValue());
                break;
            default:
                break;
        }
    }

    @Then("^I assert that \"(.*)\" user haven't change$")
    public void iAssertThatUserHaventChange(String userValueType) {
        amlAlertDetailsPage = AmlAlertDetailsPage.initAmlAlertDetailsPage();
        amlAlertDetailsPage.selectManagementOfTheAlertTab();
        switch (userValueType) {
            case "Assigné à":
                assertThat(amlAlertDetailsPage.getAssignedToValue()
                        .equals(simpleSupport.getAlertDetails().getAssignedTo())).isTrue();
                break;
            case "Mis à jour par":
                assertThat(amlAlertDetailsPage.getUpdatedByValue()
                        .equals(simpleSupport.getAlertDetails().getUpdatedBy())).isTrue();
                break;
            case "Assigné par":
                assertThat(amlAlertDetailsPage.getAssignedByValue()
                        .equals(simpleSupport.getAlertDetails().getAssignedBy())).isTrue();
                break;
            default:
                break;
        }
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

    @Then("^I assert that I can not go to Alert Details Page by clicking Alert Identifier$")
    public void iAssertThatICanNotGoToAlertDetailsPageByClickingAlertIdentifier() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        assertThat(allAlertsPage.isAlertIdentifierIsClickable()).isFalse();
    }

    @When("^I select first alert and choose icon Close as Non Suspicious \\(Mass Action\\)$")
    public void iSelectFirstAlertAndChooseIconCloseAsNonSuspiciousMassAction() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.chooseFirstAlertCheckBox();
        alertDetailsManualPage.closeAlertAsNonSuspicious();
        alertDetailsManualPage.fillCloseAsNonSuspiciousCommentSecion();
        alertDetailsManualPage.clickSaveForCloseAsNonSuspicious();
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

    @Then("^I select group \"(.*)\" to whom the alert will be assigned$")
    public void iSelectGroupToWhomTheAlertWillBeAssigned(String groupName) {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.selectGroupToWhomTheAlertWillBeAssigned(groupName);
    }

    @Then("^I select first alert and choose icon Assign \\(Mass Action\\) in Open AML Alerts Tab$")
    public void iSelectSecondAlertAndChooseIconAssignMassActionInOpenAMLAlertsTab() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.chooseFirstAlertCheckBox();
        alertDetailsManualPage.assignAlertByClickinIcon();
    }

    @Then("^I select the first available alert in Open AML Alert Tab$")
    public void iSelectTheFirstAvailableAlertInOpenAmlAlertTab() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.selectFirstAvailableAlert();
    }

    @Then("^I assert that Alert is assigned to \"(.*)\"$")
    public void iAssertThatAlertIsAssignedTo(String assignment) {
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
}
