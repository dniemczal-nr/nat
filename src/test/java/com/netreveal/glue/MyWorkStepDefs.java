package com.netreveal.glue;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.pages.HomePage;
import com.netreveal.pages.menuItems.myWork.MyActiveCasesPage;
import com.netreveal.pages.menuItems.myWork.myAlerts.MyAlertsPage;
import com.netreveal.pages.menuItems.myWork.myCases.MyCasesPage;
import com.netreveal.pages.menuItems.myWork.myMinorGroups.MyMinorGroupsPage;
import com.netreveal.support.DatabaseOperations;
import com.netreveal.support.SimpleSupport;
import cucumber.api.DataTable;
import cucumber.api.java.en.Then;
import cucumber.api.java.en.When;

import java.sql.SQLException;
import java.util.List;
import java.util.Map;

import static com.google.common.truth.Truth.assertThat;

public class MyWorkStepDefs {

    private CommonNetRevealPage commonNetRevealPage;
    private DatabaseOperations databaseOperations;
    private HomePage homePage;
    private MyActiveCasesPage myActiveCasesPage;
    private MyAlertsPage myAlertsPage;
    private MyCasesPage myCasesPage;
    private MyMinorGroupsPage myMinorGroupsPage;
    private SimpleSupport simpleSupport;

    @Then("^I assert that the \"(.*)\" option is not visible on the Organization Unit dropdown list My Cases Page$")
    public void iAssertThatTheOptionIsNotVisibleOnTheOrganizationUnitDropdownListMyCasesPage(String option) {
        myActiveCasesPage = MyActiveCasesPage.initMyActiveCasesPage();
        assertThat(myActiveCasesPage.isOrgUnitOptionPresent(option)).isFalse();
    }

    @Then("^In the My Alerts section table there should be a column \"(.*)\"$")
    public void inTheMyAlertsSectionTableThereShouldBeAColumn(String name) {
        myAlertsPage = MyAlertsPage.initMyAlertsPage();
        assertThat(myAlertsPage.checkOpenForColumn(name)).isTrue();
    }

    @Then("^I double-check if Description column can be added to my alerts$")
    public void iDoubleCheckIfDescriptionColumnCanBeAddedToMyAlerts() {
        myAlertsPage = MyAlertsPage.initMyAlertsPage();
        myAlertsPage.selectDescriptionToBeVisible();
        assertThat(myAlertsPage.isDescriptionVisible()).isTrue();
        myAlertsPage.selectDescriptionToBeInvisible();
        assertThat(myAlertsPage.isDescriptionVisible()).isFalse();
    }

    @Then("^I assert that the \"(.*)\" option is not visible on the Organization Unit dropdown list My Alerts Page$")
    public void iAssertThatTheOptionIsNotVisibleOnTheOrganizationUnitDropdownListMyAlertsPage(String option) {
        myAlertsPage = MyAlertsPage.initMyAlertsPage();
        assertThat(myAlertsPage.isOrgUnitOptionPresent(option)).isFalse();
    }

    @When("^I am searching for alert with ID \"(.*)\" on My alerts page$")
    public void iAmSearchingForAlertWithIdOnMyAlertsPage(String id) {
        myAlertsPage = MyAlertsPage.initMyAlertsPage();
        myAlertsPage.fillDateFromField("01/05/2009");
        myAlertsPage.fillSearchAlertIdField(id);
        myAlertsPage.clickSearch();
    }

    @Then("^I assert that Scenario Name popup on my alerts page contains more than \"(.*)\" characters$")
    public void iAssertThatScenarioNamePopupOnMyAlertsPageContainsMoreThanCharacters(String numberOfChars) {
        myAlertsPage = MyAlertsPage.initMyAlertsPage();
        assertThat(myAlertsPage.getNumberOfCharsScenarioNamePopup() > Integer.parseInt(numberOfChars)).isTrue();
    }

    @When("^I filter Scenario name on my alerts page using: \"(.*)\"$")
    public void iFilterScenarioNameOnMyAlertsPageUsing(String value) {
        myAlertsPage = MyAlertsPage.initMyAlertsPage();
        myAlertsPage.filterResultsTableByScenarioName(value);
    }

    @Then("^I see exactly: \"(.*)\" rows in My Alerts section$")
    public void iSeeExactlyRowsInMyAlertsSection(String rowNumber) {
        assertThat(myAlertsPage.getListOfAlertsSearchResults().size()).isEqualTo(Integer.parseInt(rowNumber));
    }

    @Then("^I assert that dropdown contains option with text on My Alerts page$")
    public void iAssertThatDropdownContainsOptionWithTextOnMyAlertsPage(DataTable dataTable) {
        myAlertsPage = MyAlertsPage.initMyAlertsPage();
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        myAlertsPage.checkIfDropdownsContainOptions(list);
    }

    @When("^I select \"(.*)\" view on My Alerts page$")
    public void iSelectViewOnMyAlertsPage(String viewType) {
        myAlertsPage = MyAlertsPage.initMyAlertsPage();
        myAlertsPage.chooseView(viewType);
    }

    @Then("^I assert that dropdown Organization Unit options are equal to list fetched from database "
            + "on My Alerts page$")
    public void iAssertThatDropdownOrganizationUnitOptionsAreEqualToListFetchedFromDatabaseOnMyAlertsPage()
            throws SQLException {
        databaseOperations = new DatabaseOperations();
        assertThat(myAlertsPage.compareOrganizationUnitDropdownOptionsWithOrgUnitsFromDatabase(
                databaseOperations.getOrgUnitsAssignedToUser())).isTrue();
    }

    @Then("^I assert that following fields on My Alerts page are present:$")
    public void iAssertThatFollowingFieldsOnMyAlertsPageArePresent(DataTable dataTable) {
        List<String> listOfFields = dataTable.asList(String.class);
        assertThat(myAlertsPage.checkIfPageContainsFields(listOfFields)).isTrue();
    }

    @When("^I am providing and submitting a search criteria on My Cases:$")
    public void iAmProvidingAndSubmittingASearchCriteriaOnMyAlerts(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        simpleSupport = new SimpleSupport();
        simpleSupport.setMyCasesList(list);
        myCasesPage = MyCasesPage.initMyCasesPage();
        myCasesPage.fillMyAlertsFields(simpleSupport.getMyCases());
        myCasesPage.clickSearch();
    }

    @When("^I click on \"(.*)\" alert link on My Cases$")
    public void iClickOnAlertLinkOnMyCases(String row) {
        myCasesPage.openAlertFromListWithRow(row);
    }

    @Then("^I assert that the \"(.*)\" option is not visible on the Organization Unit dropdown list "
            + "My Minor Group Page$")
    public void iAssertThatTheOptionIsNotVisibleOnTheOrganizationUnitDropdownListMyMinorGroupPage(String option) {
        myMinorGroupsPage = MyMinorGroupsPage.initMyMinorGroupsPage();
        assertThat(myMinorGroupsPage.isOrgUnitOptionPresent(option)).isFalse();
    }

    @Then("^I assert that the value \"(.*)\" is present on the Select to hide or show columns on "
            + "My Active Alerts page$")
    public void iAssertThatTheValueIsPresentOnTheSelectToHideOrShowColumnsOnMyActiveAlertsPage(String value) {
        myAlertsPage = MyAlertsPage.initMyAlertsPage();
        assertThat(myAlertsPage.isElementPresentOnPlusMinusList(value)).isTrue();
    }

    @Then("^I assert that following tabs are not present on Home page:$")
    public void iAssertThatFollowingTabsAreNotPresentOnHomePage(DataTable dataTable) {
        homePage = HomePage.initHomePage();
        List<String> notExpectedTabs = dataTable.asList(String.class);
        notExpectedTabs.forEach(tab -> assertThat(homePage.getListOfTabs()).doesNotContain(tab));
    }

    @Then("^I assert that following tabs are present on Home page:$")
    public void iAssertThatFollowingTabsArePresentOnHomePage(DataTable dataTable) {
        homePage = HomePage.initHomePage();
        List<String> expectedTabs = dataTable.asList(String.class);
        assertThat(homePage.getListOfTabs().stream().anyMatch(expectedTabs.stream().toString()::equals));
    }

    @Then("^I assert that following sections are present on Home page:$")
    public void iAssertThatFollowingSectionsArePresentOnHomePage(DataTable dataTable) {
        homePage = HomePage.initHomePage();
        List<String> expectedTabs = dataTable.asList(String.class);
        assertThat(homePage.getListOfSections().stream().anyMatch(expectedTabs.stream().toString()::equals));
    }

}
