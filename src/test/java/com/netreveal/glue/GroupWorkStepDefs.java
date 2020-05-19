package com.netreveal.glue;

import com.netreveal.pages.menuItems.groupWork.AllAlertsPage;
import com.netreveal.pages.menuItems.groupWork.AllCasesPage;
import com.netreveal.pages.menuItems.groupWork.AllMinorGroupsPage;
import com.netreveal.pages.other.*;
import com.netreveal.pages.workflows.alertsWorkflows.TaskPage;
import com.netreveal.support.DatabaseOperations;
import com.netreveal.support.ScenarioDataContainer;
import com.netreveal.support.SimpleSupport;
import cucumber.api.DataTable;
import cucumber.api.java.en.Given;
import cucumber.api.java.en.Then;
import cucumber.api.java.en.When;

import java.sql.SQLException;
import java.util.List;
import java.util.Map;
import java.util.logging.Logger;
import java.util.stream.Collectors;
import java.util.stream.Stream;

import static com.google.common.truth.Truth.assertThat;
import static com.google.common.truth.Truth.assertWithMessage;

public class GroupWorkStepDefs {

    private AlertsComparisonPage alertsComparisonPage;
    private AlertDetailsPage alertDetailsPage;
    private AlertEntitiesPage alertEntitiesPage;
    private AllAlertsPage allAlertsPage;
    private AllCasesPage allCasesPage;
    private AllMinorGroupsPage allMinorGroupsPage;
    private CaseDetailsPage caseDetailsPage;
    private DatabaseOperations databaseOperations;
    private Logger logger;
    private OperationAlertDetailsPage operationAlertDetailsPage;
    private SearchCasePage searchCasePage;
    private SimpleSupport simpleSupport;
    private TaskPage taskPage;

    @When("^I am searching default alerts$")
    public void iAmSearchingDefaultAlerts() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.clickSearch();
    }

    @Then("^I see at least: \"(.*)\" rows in All Alerts section$")
    public void iSeeAtLeastRowsInAllAlertsSection(String rowNumber) {
        assertThat(allAlertsPage.getListOfAlertsSearchResults().size()).isAtLeast(Integer.parseInt(rowNumber));
    }

    @When("^I provide and submit a search criteria on All Alerts page:$")
    public void iProvideAndSubmitASearchCriteriaOnAllAlertsPage(DataTable dataTable) {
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

    @Then("^I assert that the value \"(.*)\" is present in the list$")
    public void iAssertThatTheValueIsPresentInTheList(String value) {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        assertThat(allAlertsPage.isElementPresentOnPlusMinusList(value)).isTrue();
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

    @When("^I open first available alert on All Alerts Page$")
    public void iOpenFirstAvailableAlertOnAllAlertsPage() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.openFirstAvailableAlert();
        assertWithMessage("User been redirected to log in").that(allAlertsPage.isNotLoginPage())
        .isTrue();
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

    @Then("^I assert that workflow action is completed successfully on All Alerts page$")
    public void iAssertThatWorkflowActionIsCompletedSuccessfullyOnAllAlertsPage() {
        assertThat(allAlertsPage.getStatusOfWorkflowAction()).isEqualTo("success");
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

    @Then("^I assert I receive following warning message on All Alerts page:$")
    public void iAssertIReceiveFollowingWarningMessageOnAllAlertsPage(DataTable dataTable) {
        List<String> message = dataTable.asList(String.class);
        String expectedMessage = message.get(0);
        assertThat(allAlertsPage.compareStringWithWarningMessage(expectedMessage)).isTrue();
    }

    @When("^I select check box for first \"(.*)\" alerts in Matching Alerts section on All Alerts page$")
    public void iSelectCheckBoxForFirstAlertsInMatchingAlertsSectionOnAllAlertsPage(int numberOfAlerts) {
        allAlertsPage.selectCheckBoxesForFirstAlerts(numberOfAlerts);
    }

    @When("^I save alert identifier values for first \"(.*)\" alerts in Matching Alerts section on All Alerts page$")
    public void iSaveAlertIdentifierValuesForFirstAlertsInMatchingAlertsSectionOnAllAlertsPage(int numberOfAlerts) {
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
        allAlertsPage.fillDateFromField("01/05/2009");
        allAlertsPage.fillSearchAlertIdField("saved");
        allAlertsPage.clickSearch();
        assertThat(allAlertsPage.getActualStatusOfAlertFromFirstRow())
                .isEqualTo(ScenarioDataContainer.Property.alertStatus.toString());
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
    public void iClickOnTheSectionNamesOnWLMAlertsComparisonPage() {
        alertsComparisonPage = AlertsComparisonPage.initAlertsComparisonPage();
        alertsComparisonPage.clickOnAllSectionNames();
    }

    @Then("^I assert that there is no error message on WLM Alerts Comparison page$")
    public void iAssertThatThereIsNoErrorMessageOnWlmAlertsComparisonPage() {
        assertThat(alertsComparisonPage.getCountOfErrorMessages()).isEqualTo(0);
    }

    @Then("^Listed alert should have \"(.*)\" and \"(.*)\" values in search result row on All Alerts Page$")
    public void listedAlertShouldHaveAndValuesInSearchResultRowOnAllAlertsPage(String firstValue, String secondValue) {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.searchForAlertWithTwoGivenColumns(firstValue, secondValue);
    }

    @Then("^The Key Action buttons should be enabled on the Alert Details Page$")
    public void theKeyActionButtonsShouldBeEnabledOnTheAlertDetailsPage() {
        alertDetailsPage = AlertDetailsPage.initAlertDetailsPage();
        alertDetailsPage.areAllKeyActionButtonsEnabled();
    }

    @Then("^Select \"(.*)\" does \"(.*)\" the following values as an option in the dropdown$")
    public void selectDoesTheFollowingValuesAsAnOptionInTheDropdown(String selectName, String required,
                                                                    List<String> listOptions) {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        if (required.equals("display")) {
            assertThat(allAlertsPage.getAllOptionsFromDropdownByName(selectName))
                    .containsAtLeastElementsIn(listOptions);
        } else if (required.equals("not display")) {
            assertThat(allAlertsPage.getAllOptionsFromDropdownByName(selectName))
                    .containsNoneIn(listOptions);
        } else {
            logger = Logger.getLogger(GroupWorkStepDefs.class.getName());
            logger.warning("\n\nBad value been passed for step. Please use (...) does display (...)"
                    + "\nor (...) does not display (...) to have the proper result.\n\n");
        }
    }

    @When("^I checked \"(.*)\" checkbox of the first record listed in Search results on All Alerts Page$")
    public void iCheckedCheckboxOfTheFirstRecordListedInSearchResultsOnAllAlertsPage(String amountOfRows) {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.checkNotLockedAlert(amountOfRows);
    }

    @Then("^The only Key Action Buttons present and enabled on the Alert Details page are: \"(.*)\"$")
    public void theOnlyKeyActionButtonsPresentAndEnabledOnTheAlertDetailsPageAre(String massActions) {
        alertDetailsPage = AlertDetailsPage.initAlertDetailsPage();
        List<String> listOfMassActions = Stream.of(massActions.split(",")).collect(Collectors.toList());
        assertWithMessage("The list of Actions on the WLM - Batch actions page are incorrect")
                .that(listOfMassActions)
                .containsExactlyElementsIn(alertDetailsPage.getListOfActions());
    }

    @Then("^I verify the following fields in Sanctions & PEP Alert Management Tab:$")
    public void iVerifyTheFollowingFieldsInSanctionsPEPAlertManagementTab(DataTable dataTable) {
        alertDetailsPage = AlertDetailsPage.initAlertDetailsPage();
        List<Map<String, String>> alertManagementTabList = dataTable.asMaps(String.class, String.class);
        simpleSupport = new SimpleSupport();
        List<String> valueList = simpleSupport.getUserExpectedValuesList(alertManagementTabList, "value");
        assertWithMessage("Value in one or more of the fields is different")
                .that(alertDetailsPage.getListOfValuesByLabels(valueList, "value"))
                .containsExactlyElementsIn(alertManagementTabList);
    }

    @When("^I select key action \"(.*)\" on Alert Details Page$")
    public void iSelectKeyActionOnAlertDetailsPage(String keyActionName) {
        alertDetailsPage = AlertDetailsPage.initAlertDetailsPage();
        alertDetailsPage.performKeyAction(keyActionName);
    }

    @When("^I select key action \"(.*)\" on WLM Case Details Page$")
    public void iSelectKeyActionOnWLMCaseDetailsPage(String keyActionName) {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.performKeyAction(keyActionName);
    }

    @When("^I search for alert ID saved in container on All Alerts Page$")
    public void iSearchForAlertIDSavedInContainerOnAllAlertsPage() throws Exception {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.clickClear();
        ScenarioDataContainer instanceContainer = ScenarioDataContainer.getInstance();
        String alertId = instanceContainer.getFromListAndDeleteValue(ScenarioDataContainer.Property.alertId);
        allAlertsPage.fillSearchAlertIdField(alertId);
        allAlertsPage.clickSearch();
    }

    @Given("^I open Watch list Manager View on all Alerts Page$")
    public void iOpenWatchListManagerViewOnAllAlertsPage() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.changeView("Watch List Manager");
    }

    @Given("^I provide all fields for Mass Action on All Alerts page:$")
    public void iProvideAllFieldsForMassActionOnAllAlertsPage(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.fillAllMassActionDropdown(list);
    }

    @When("^I open \"(.*)\" Mass Action window on All Alert Page$")
    public void iOpenMassActionWindowOnAllAlertPage(String option) {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.openMassActionWindow(option);
    }

    @Then("^I verify that Action dropdown in has mass actions: \"(.*)\" on All Alert Page$")
    public void iVerifyThatActionDropdownInHasMassActionsOnAllAlertPage(String massActions) {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        List<String> listOfMassActions = Stream.of(massActions.split(",")).collect(Collectors.toList());
        assertWithMessage("The list of Mass Actions on the WLM - Batch actions page are incorrect")
                .that(listOfMassActions)
                .containsExactlyElementsIn(allAlertsPage.getListOfMassActionsFromDropdown());
    }

    @Then("^I verify the following fields are visible in Sanctions & PEP Alert Management Tab:$")
    public void iVerifyTheFollowingFieldsAreVisibleInSanctionsPEPAlertManagementTab(List<String> list) {
        alertDetailsPage = AlertDetailsPage.initAlertDetailsPage();
        assertWithMessage("The label in Alert Management Tab is incorrect")
                .that(alertDetailsPage.getListOfSancAndPepManTab(list, "label"))
                .containsExactlyElementsIn(list);
    }

    @Then("^The Key Action Buttons not present on the Alert Details page: \"(.*)\"$")
    public void theKeyActionButtonsNotPresentOnTheAlertDetailsPage(String list) {
        alertDetailsPage = AlertDetailsPage.initAlertDetailsPage();
        List<String> listOfMassActions = Stream.of(list.split(",")).collect(Collectors.toList());
        assertWithMessage("The list of Actions on the WLM - Batch actions page are incorrect")
                .that(listOfMassActions)
                .containsNoneIn(alertDetailsPage.getListOfActions());
    }

    @Then("^I verify the following fields in Main KYC/CDD Risk Factors Section:$")
    public void iVerifyTheFollowingFieldsInMainKtcCddRiskFactorsSection(DataTable dataTable) {
        alertDetailsPage = AlertDetailsPage.initAlertDetailsPage();
        List<Map<String, String>> alertManagementTabList = dataTable.asMaps(String.class, String.class);
        simpleSupport = new SimpleSupport();
        List<String> valueList = simpleSupport.getUserExpectedValuesList(alertManagementTabList, "field");
        assertWithMessage("Value in one or more of the fields is different")
                .that(alertDetailsPage.getListOfCddKyc(valueList, "value"))
                .containsExactlyElementsIn(alertManagementTabList);
    }

    @Then("^I take note of the Reason of Match & Watchlist Entry ID in All Matches section for verification$")
    public void iTakeNoteOfTheReasonOfMatchWatchlistEntryIDInAllMatchesSectionForVerification() {
        alertDetailsPage = AlertDetailsPage.initAlertDetailsPage();
        alertDetailsPage.takeNoteOfAllMatchesSection();
    }

    @Then("^I verify in All Matches section that All Matches has Excluded value \"(.*)\"$")
    public void iVerifyInAllMatchesSectionThatMatchesHasExcludedValue(String isExcludes) {
        alertDetailsPage = AlertDetailsPage.initAlertDetailsPage();
        switch (isExcludes) {
            case "Yes":
                assertWithMessage("One of the values in All Matches section in not excluded")
                        .that(alertDetailsPage.getListOfIsExcludedFromAllMatches()).doesNotContain("No");
                break;
            case "No":
                assertWithMessage("One of the values in All Matches section in excluded")
                        .that(alertDetailsPage.getListOfIsExcludedFromAllMatches()).doesNotContain("Yes");
                break;
            default:
                logger.warning("Bad value for step please use Yes or No");
                break;
        }
    }

    @Then("^I open first available alert with number of matches \"(.*)\"$")
    public void iOpenFirstAvailableAlertWithNumberOfMatches(String matchNumber) {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.clickSearch();
        allAlertsPage.openFirstAvailableAlertWithNumberOfMatches(matchNumber);
        assertWithMessage("User been redirected to log in").that(allAlertsPage.isNotLoginPage())
                .isTrue();
    }

    @Then("^Error validation prompt with text \"(.*)\" is displayed on All Details Page$")
    public void errorValidationPromptWithTextIsDisplayedOnAllDetailsPage(String promptMessage) {
        alertDetailsPage = AlertDetailsPage.initAlertDetailsPage();
        assertWithMessage("Error prompt with provided message not been present")
                .that(alertDetailsPage.isErrorPromptVisibleWithText(promptMessage))
                .isTrue();
    }

    @When("^I open \"(.*)\" tab on Alert Details Page$")
    public void iOpenTabOnAlertDetailsPage(String tabName) {
        alertDetailsPage = AlertDetailsPage.initAlertDetailsPage();
        alertDetailsPage.clickOnTabWithName(tabName);
    }

    @When("^I click on attach new note on Alert Details Page$")
    public void iClickOnAttachNewNoteOnAlertDetailsPage() {
        alertDetailsPage = AlertDetailsPage.initAlertDetailsPage();
        alertDetailsPage.clickOnAddNote();
    }

    @When("^I click on mass action \"(.*)\" with image link on All Alerts Page$")
    public void iClickOnMassActionWithImageLinkOnAllAlertsPage(String massAction) {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.performMassActionWithImg(massAction);
    }

    @When("^I move to \"(.*)\" from Assemble and View Alert Information$")
    public void iMoveToFromAssembleAndViewAlertInformation(String sectionName) {
        alertDetailsPage = AlertDetailsPage.initAlertDetailsPage();
        alertDetailsPage.clickOnButtonByButtonNameUnderAlertAssembleAndView(sectionName);
    }

    @When("^I click on add new task on task Page$")
    public void iClickOnAddNewTaskOnTaskPage() {
        taskPage = TaskPage.initTaskPage();
        taskPage.clickOnAddNewTask();
    }

    @When("^I fill all new task fields on New Task Page$")
    public void iFillAllNewTaskFieldsOnNewTaskPage(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        taskPage = TaskPage.initTaskPage();
        taskPage.fillAllNewTaskFields(list);
    }
}