package com.netreveal.glue;

import com.netreveal.pages.HomePage;
import com.netreveal.pages.menuItems.myWork.MyActiveCasesPage;
import com.netreveal.pages.menuItems.myWork.myAlerts.CreateAlertPage;
import com.netreveal.pages.menuItems.myWork.myAlerts.MyAlertsPage;
import com.netreveal.pages.menuItems.myWork.myCases.CreateCasePage;
import com.netreveal.pages.menuItems.myWork.myCases.MyCasesPage;
import com.netreveal.pages.menuItems.myWork.myMinorGroups.MyMinorGroupsPage;
import com.netreveal.pages.menuItems.myWork.myDelegatedTasks.DelegatedDailyViewPage;
import com.netreveal.pages.menuItems.myWork.myDelegatedTasks.DelegatedOverduePage;
import com.netreveal.pages.menuItems.myWork.myDelegatedTasks.DelegatedWeeklyViewPage;
import com.netreveal.pages.menuItems.myWork.myNotifications.InboxPage;
import com.netreveal.pages.menuItems.myWork.myNotifications.SentItemsPage;
import com.netreveal.pages.menuItems.myWork.myTasks.DailyViewPage;
import com.netreveal.pages.menuItems.myWork.myTasks.OverduePage;
import com.netreveal.pages.menuItems.myWork.myTasks.WeeklyViewPage;
import com.netreveal.support.DatabaseOperations;
import com.netreveal.support.SimpleSupport;
import io.cucumber.datatable.DataTable;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;

import java.sql.SQLException;
import java.util.List;
import java.util.Map;

import static com.google.common.truth.Truth.assertThat;

public class MyWorkStepDefs {
    private CreateAlertPage createAlertPage;
    private CreateCasePage createCasePage;
    private DailyViewPage dailyViewPage;
    private DelegatedDailyViewPage delegatedDailyViewPage;
    private DelegatedOverduePage delegatedOverduePage;
    private DelegatedWeeklyViewPage delegatedWeeklyViewPage;
    private DatabaseOperations databaseOperations;
    private HomePage homePage;
    private InboxPage inboxPage;
    private MyActiveCasesPage myActiveCasesPage;
    private MyAlertsPage myAlertsPage;
    private MyCasesPage myCasesPage;
    private MyMinorGroupsPage myMinorGroupsPage;
    private OverduePage overduePage;
    private SentItemsPage sentItemsPage;
    private SimpleSupport simpleSupport;
    private WeeklyViewPage weeklyViewPage;

    @Then("^I see at least: \"(.*)\" rows in My Alerts section$")
    public void iSeeAtLeastRowsInMyAlertsSection(String rowNumber) {
        assertThat(myAlertsPage.getListOfAlertsSearchResults().size()).isAtLeast(Integer.parseInt(rowNumber));
    }

    @When("^I am providing and submitting a search criteria on My Alerts:$")
    public void iAmProvidingAndSubmittingASearchCriteriaOnMyAlerts(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        simpleSupport = new SimpleSupport();
        simpleSupport.setMyAlertsList(list);
        myAlertsPage = MyAlertsPage.initMyAlertsPage();
        myAlertsPage.maximiseLinkedToSection();
        myAlertsPage.fillAllAlertsFields(simpleSupport.getMyAlerts(), list);
        myAlertsPage.clickSearch();
    }

    @When("^I am providing and submitting a search criteria on Create Alert:$")
    public void iAmProvidingAndSubmittingASearchCriteriaOnCreateAlert(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        simpleSupport = new SimpleSupport();
        simpleSupport.setCreateAlert(list);
        createAlertPage.fillCreateAlertFirstFields(simpleSupport.getCreateAlert());
    }

    @Then("^I add the \"(.*)\" column to the result section on my alerts$")
    public void iAddTheColumnToTheResultSectionOnMyAlerts(String column) {
        myAlertsPage = MyAlertsPage.initMyAlertsPage();
        myAlertsPage.selectColumnToBeVisible(column);
        assertThat(myAlertsPage.isColumnVisible(column)).isTrue();
    }

    @When("^I make sure that Search My Alerts section is maximized$")
    public void iMakeSureThatSearchMyAlertsSectionIsMaximized() {
        assertThat(myAlertsPage.isSearchForMyAlertsMaximized()).isTrue();
    }

    @When("^I maximize Search My Alerts section$")
    public void iMaximizeSearchMyAlertsSection() {
        myAlertsPage = MyAlertsPage.initMyAlertsPage();
        myAlertsPage.maximiseSearchWindow();
    }

    @Then("^I dynamically filter based on My Alerts:$")
    public void iDynamicallyFilterBasedOnTheColumnOnFromMyAlerts(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        simpleSupport = new SimpleSupport();
        simpleSupport.setMyAlertsList(list);
        myAlertsPage = MyAlertsPage.initMyAlertsPage();
        myAlertsPage.dynamicallyFilterBasedOnTheColumn(simpleSupport.getMyAlerts(), list);
    }

    @Then("^I double-check if the \"(.*)\" column can be added and deleted from my alerts$")
    public void iDoubleCheckIfTheColumnCanBeAddedAndDeletedFromMyAlerts(String column) {
        myAlertsPage = MyAlertsPage.initMyAlertsPage();
        myAlertsPage.selectColumnToBeVisible(column);
        assertThat(myAlertsPage.isColumnVisible(column)).isTrue();
        myAlertsPage.selectColumnToBeInvisible(column);
        assertThat(myAlertsPage.isColumnVisible(column)).isFalse();
    }

    @When("^I am searching for alert with ID \"(.*)\" on My alerts page$")
    public void iAmSearchingForAlertWithIdOnMyAlertsPage(String id) {
        myAlertsPage = MyAlertsPage.initMyAlertsPage();
        myAlertsPage.fillDateFromField("01/05/2009");
        myAlertsPage.fillSearchAlertIdField(id);
        myAlertsPage.clickSearch();
    }

    @When("^I am searching for all alerts in status \"(.*)\" on My Alerts Page$")
    public void iAmSearchingForAllAlertsInStatusOnMyAlertsPage(String status) {
        myAlertsPage = MyAlertsPage.initMyAlertsPage();
        myAlertsPage.fillDateFromField("01/05/2009");
        myAlertsPage.fillSearchAlertIdField("A%");
        myAlertsPage.selectStatus(status);
        myAlertsPage.clickSearch();
    }

    @When("^I select the first available alert on My Alerts Page$")
    public void iSelectTheFirstAvailableAlertOnMyAlertsPage() {
        myAlertsPage = MyAlertsPage.initMyAlertsPage();
        myAlertsPage.selectFirstAvailableAlert();
    }

    @When("^I am searching for alerts in status \"(.*)\", and type \"(.*)\" on My Alerts Page$")
    public void iAmSearchingForAlertsInStatusAndTypeOnMyAlertsPage(String status, String type) {
        myAlertsPage = MyAlertsPage.initMyAlertsPage();
        myAlertsPage.fillDateFromField("01/05/2009");
        myAlertsPage.fillSearchAlertIdField("A%");
        myAlertsPage.selectType(type);
        myAlertsPage.selectStatus(status);
        myAlertsPage.clickSearch();
    }

    @Then("^I create case with following data and save:$")
    public void iCreateCaseWithFollowingDataAndSave(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        simpleSupport = new SimpleSupport();
        simpleSupport.setCreateCaseList(list);
        createCasePage = CreateCasePage.initCreateCasePage();
        createCasePage.fillCreateCaseFields(simpleSupport.getCreateCase());
    }

    @When("^I am providing and submitting a search criteria on My Cases:$")
    public void iAmProvidingAndSubmittingASearchCriteriaOnMyCases(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        simpleSupport = new SimpleSupport();
        simpleSupport.setMyCasesList(list);
        myCasesPage = MyCasesPage.initMyCasesPage();
        myCasesPage.fillMyAlertsFields(simpleSupport.getMyCases());
        myCasesPage.clickSearch();
    }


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

}

    @When("^I create a new Daily Task on Daily Tasks Page$")
    public void iCreateANewDailyTaskOnDailyTasksPage() {
        dailyViewPage = DailyViewPage.initMyTasksDailyViewPage();
        dailyViewPage.createNewTask();
    }

    @Then("^I assert that new Daily Task is created on Daily Tasks Page$")
    public void iAssertThatNewDailyTaskIsCreatedOnDailyTasksPage() {
        dailyViewPage = DailyViewPage.initMyTasksDailyViewPage();
        assertThat(dailyViewPage.isNewTaskPresent()).isTrue();
    }

    @When("^I create a new Weekly Task on Weekly Tasks Page$")
    public void iCreateANewWeeklyTaskOnWeeklyTasksPage() {
        weeklyViewPage = WeeklyViewPage.initMyTasksWeeklyViewPage();
        weeklyViewPage.createNewWeeklyTask();
    }

    @Then("^I assert that new Weekly Task is created on Weekly Tasks Page$")
    public void iAssertThatNewWeeklyTaskIsCreatedOnWeeklyTasksPage() throws InterruptedException {
        weeklyViewPage = WeeklyViewPage.initMyTasksWeeklyViewPage();
        assertThat(weeklyViewPage.isNewTaskPresent()).isTrue();
    }

    @When("^I create a new Overdue Task on Overdue Tasks Page$")
    public void iCreateANewOverdueTaskOnOverdueTasksPage() {
        overduePage = OverduePage.initMyTasksOverduePage();
        overduePage.createNewOverdueTask();
    }

    @Then("^I assert that new Overdue Task is created on Overdue Tasks Page$")
    public void iAssertThatNewOverdueTaskIsCreatedOnOverdueTasksPage() throws InterruptedException {
        overduePage = OverduePage.initMyTasksOverduePage();
        assertThat(overduePage.isNewTaskPresent()).isTrue();
    }

    @When("^I delete first task using trash icon on Daily Task Page$")
    public void iDeleteFirstTaskUsingTrashIconOnDailyTaskPage() {
        dailyViewPage = DailyViewPage.initMyTasksDailyViewPage();
        dailyViewPage.selectFirstAvailableTask();
        dailyViewPage.clickTrashIcon();
    }

    @When("^I get task description from first available task on Daily Task Page$")
    public void iGetTaskDescriptionFromFirstAvailableTaskOnDailyTaskPage() {
        dailyViewPage = DailyViewPage.initMyTasksDailyViewPage();
        dailyViewPage.getTaskDescriptionFromFirstAvailableTask();
    }

    @Then("^I assert that task is deleted on Daily Task Page$")
    public void iAssertThatTaskIsDeletedOnDailyTaskPage() {
        dailyViewPage = DailyViewPage.initMyTasksDailyViewPage();
        assertThat(dailyViewPage.isCorrectTaskPresent()).isFalse();
    }

    @When("^I delete first task using trash icon on Weekly Task Page$")
    public void iDeleteFirstTaskUsingTrashIconOnWeeklyTaskPage() {
        weeklyViewPage = WeeklyViewPage.initMyTasksWeeklyViewPage();
        weeklyViewPage.deleteFirstAvailableTask();
    }

    @When("^I get task description from first available task on Weekly Task Page$")
    public void iGetTaskDescriptionFromFirstAvailableTaskOnWeeklyTaskPage() {
        weeklyViewPage = WeeklyViewPage.initMyTasksWeeklyViewPage();
        weeklyViewPage.getTaskDescriptionFromFirstAvailableTask();
    }

    @When("^I assert that task is deleted on Weekly Task Page$")
    public void iAssertThatTaskIsDeletedOnWeeklyTaskPage() {
        weeklyViewPage = WeeklyViewPage.initMyTasksWeeklyViewPage();
        assertThat(weeklyViewPage.isCorrectTaskPresent()).isFalse();
    }

    @When("^I get task description from first available task on Overdue Task Page$")
    public void iGetTaskDescriptionFromFirstAvailableTaskOnOverdueTaskPage() {
        overduePage = OverduePage.initMyTasksOverduePage();
        overduePage.getTaskDescriptionFromFirstAvailableTask();
    }

    @When("^I delete first task using trash icon on Overdue Task Page$")
    public void iDeleteFirstTaskUsingTrashIconOnOverdueTaskPage() {
        overduePage = OverduePage.initMyTasksOverduePage();
        overduePage.selectFirstAvailableTask();
        overduePage.clickTrashIcon();
    }

    @Then("^I assert that task is deleted on Overdue Task Page$")
    public void iAssertThatTaskIsDeletedOnOverdueTaskPage() {
        overduePage = OverduePage.initMyTasksOverduePage();
        assertThat(overduePage.isCorrectTaskPresent()).isFalse();
    }

    @When("^I mark first task as done on Daily Tasks Page$")
    public void iMarkFirstTaskAsDoneOnDailyTasksPage() {
        dailyViewPage = DailyViewPage.initMyTasksDailyViewPage();
        dailyViewPage.selectFirstAvailableTask();
        dailyViewPage.clickMarkAsDoneHyperlink();
    }

    @Then("^I assert that task is marked as \"(.*)\" on Daily Tasks Page$")
    public void iAssertThatTaskIsMarkedAsOnDailyTasksPage(String status) {
        dailyViewPage = DailyViewPage.initMyTasksDailyViewPage();
        dailyViewPage.accessFirstTaskDetails();
        assertThat(dailyViewPage.isCorrectTaskStatusPresent(status)).isTrue();
    }

    @When("^I mark first overdue to do task as done on Overdue Tasks Page$")
    public void iMarkFirstOverdueToDoTaskAsDoneOnOverdueTasksPage() {
        overduePage = OverduePage.initMyTasksOverduePage();
        overduePage.selectFirstAvailableTask();
        overduePage.clickMarkAsDoneHyperlink();
    }

    @When("^I mark first Weekly task as done on Weekly Tasks Page$")
    public void iMarkFirstWeeklyTaskAsDoneOnWeeklyTasksPage() {
        weeklyViewPage = WeeklyViewPage.initMyTasksWeeklyViewPage();
        weeklyViewPage.markFirstAvailableTaskAsDone();
    }

    @When("^I mark first task as To Do on Daily Tasks Page$")
    public void iMarkFirstTaskAsToDoOnDailyTasksPage() {
        dailyViewPage = DailyViewPage.initMyTasksDailyViewPage();
        dailyViewPage.selectFirstAvailableTask();
        dailyViewPage.clickMarkAsToDoHyperlink();
    }

    @Then("^I assert that first Weekly Task is marked as \"(.*)\" on Weekly Tasks Page$")
    public void iAssertThatFirstWeeklyTaskIsMarkedAsOnWeeklyTasksPage(String status) {
        weeklyViewPage = WeeklyViewPage.initMyTasksWeeklyViewPage();
        assertThat(weeklyViewPage.isWorkflowActionCompletedLabelPreent()).isTrue();
        weeklyViewPage.accessFirstTaskDetails();
        assertThat(weeklyViewPage.isCorrectStatusPresent(status)).isTrue();

    }

    @When("^I mark first Weekly task as To Do on Weekly Tasks Page$")
    public void iMarkFirstWeeklyTaskAsToDoOnWeeklyTasksPage() {
        weeklyViewPage = WeeklyViewPage.initMyTasksWeeklyViewPage();
        weeklyViewPage.markFirstAvailableTaskAsToDo();
    }

    @When("^I mark first Overdue task as To Do on Overdue Tasks Page$")
    public void iMarkFirstOverdueTaskAsToDoOnOverdueTasksPage() {
        overduePage = OverduePage.initMyTasksOverduePage();
        overduePage.selectFirstAvailableTask();
        overduePage.clickMarkAsToDoHyperlink();
    }

    @Then("^I assert that first Overdue Task is marked as \"(.*)\" on Overdue Tasks Page$")
    public void iAssertThatFirstOverdueTaskIsMarkedAsOnOverdueTasksPage(String status) {
        overduePage = OverduePage.initMyTasksOverduePage();
        assertThat(overduePage.isWorkflowActionCompletedLabelPresent()).isTrue();
        overduePage.accessFirstTaskDetails();
        assertThat(overduePage.isCorrectStatusPresent(status)).isTrue();
    }

    @When("^I access first Task assigned to \"(.*)\" by clicking Task description on Daily Tasks Page$")
    public void iAccessFirstTaskAssignedToByClickingTaskDescriptionOnDailyTasksPage(String user) {
        dailyViewPage = DailyViewPage.initMyTasksDailyViewPage();
        dailyViewPage.accessFirstTaskDetailsOfTaskAssignedToUser(user);
    }

    @When("^I access first Task by clicking Task description on Daily Tasks Page$")
    public void iAccessFirstTaskByClickingTaskDescriptionOnDailyTasksPage() {
        dailyViewPage = DailyViewPage.initMyTasksDailyViewPage();
        dailyViewPage.accessFirstTaskDetails();
    }

    @When("^I update Task description on Daily Tasks Page$")
    public void iUpdateTaskDescriptionOnDailyTasksPage() {
        dailyViewPage = DailyViewPage.initMyTasksDailyViewPage();
        dailyViewPage.updateTaskDescription();
    }

    @Then("^I assert that task description contains text entered during updating on Daily Tasks Page$")
    public void iAssertThatTaskDescriptionContainsTextEnteredDuringUpdatingOnDailyTasksPage() {
        dailyViewPage = DailyViewPage.initMyTasksDailyViewPage();
        assertThat(dailyViewPage.isTaskDescriptionContainsTextEnteredDuringUpdating()).isTrue();
    }

    @When("^I update Weekly Task description on Weekly Tasks Page$")
    public void iUpdateFirstWeeklyTaskDescriptionOnWeeklyTasksPage() {
        weeklyViewPage = WeeklyViewPage.initMyTasksWeeklyViewPage();
        weeklyViewPage.updateTaskDescription();
    }

    @When("^I access first Weekly Task by clicking Task description on Weekly Tasks Page$")
    public void iAccessFirstWeeklyTaskByClickingTaskDescriptionOnWeeklyTasksPage() {
        weeklyViewPage = WeeklyViewPage.initMyTasksWeeklyViewPage();
        weeklyViewPage.accessFirstTaskDetails();
    }

    @When("^I access remembered Weekly Task by clicking Task description on Weekly Tasks Page$")
    public void iAccessRememberedWeeklyTaskByClickingTaskDescriptionOnWeeklyTasksPage() throws InterruptedException {
        weeklyViewPage = WeeklyViewPage.initMyTasksWeeklyViewPage();
        weeklyViewPage.accessRememberedTaskDetails();
    }

    @Then("^I assert that first Weekly task description contains text entered during updating on Weekly Tasks Page$")
    public void iAssertThatFirstWeeklyTaskDescriptionContainsTextEnteredDuringUpdatingOnWeeklyTasksPage() {
        weeklyViewPage = WeeklyViewPage.initMyTasksWeeklyViewPage();
        assertThat(weeklyViewPage.isWorkflowActionCompletedLabelPresent()).isTrue();
        assertThat(weeklyViewPage.isTaskDescriptionContainsTextEnteredDuringUpdating()).isTrue();
    }

    @When("^I access first Overdue Task by clicking Task description on Overdue Tasks Page$")
    public void iAccessFirstOverdueTaskByClickingTaskDescriptionOnOverdueTasksPage() {
        overduePage = OverduePage.initMyTasksOverduePage();
        overduePage.accessFirstTaskDetails();
    }

    @When("^I access first Overdue Task assigned to \"(.*)\" by clicking Task description on Overdue Tasks Page$")
    public void iAccessFirstOverdueTaskAssignedToByClickingTaskDescriptionOnOverdueTasksPage(String user) {
        overduePage = OverduePage.initMyTasksOverduePage();
        overduePage.accessFirstTaskDetailsOfTaskAssignedToUser(user);
    }

    @When("^I update Overdue Task description on Overdue Tasks Page$")
    public void iUpdateFirstOverdueTaskDescriptionOnOverdueTasksPage() {
        overduePage = OverduePage.initMyTasksOverduePage();
        overduePage.updateTaskDescription();
    }

    @Then("^I assert that first Overdue task description contains text entered during updating on Overdue Tasks Page$")
    public void iAssertThatFirstOverdueTaskDescriptionContainsTextEnteredDuringUpdatingOnOverdueTasksPage() {
        overduePage = OverduePage.initMyTasksOverduePage();
        assertThat(overduePage.isWorkflowActionCompletedLabelPresent()).isTrue();
        assertThat(overduePage.isTaskDescriptionContainsTextEnteredDuringUpdating()).isTrue();
    }

    @When("^I delegate Task to \"(.*)\" on Daily Tasks Page$")
    public void iDelegateTaskToOnDailyTasksPage(String user) {
        dailyViewPage = DailyViewPage.initMyTasksDailyViewPage();
        dailyViewPage.delegateTaskToUser(user);
    }

    @Then("^I assert that task is delegate to \"(.*)\" on Daily Tasks Page$")
    public void iAssertThatTaskIsDelegateToForOnDailyTasksPage(String user) {
        dailyViewPage = DailyViewPage.initMyTasksDailyViewPage();
        assertThat(dailyViewPage.isCorrectDelegationPresent(user)).isTrue();
    }

    @When("^I delegate Weekly Task to \"(.*)\" on Weekly Tasks Page$")
    public void iDelegateWeeklyTaskToOnWeeklyTasksPage(String user) {
        weeklyViewPage = WeeklyViewPage.initMyTasksWeeklyViewPage();
        weeklyViewPage.delegateTaskToUser(user);
    }

    @Then("^I assert that Weekly task is delegate to \"(.*)\" on Weekly Tasks Page$")
    public void iAssertThatWeeklyTaskIsDelegateToForOnWeeklyTasksPage(String user) {
        weeklyViewPage = WeeklyViewPage.initMyTasksWeeklyViewPage();
        assertThat(weeklyViewPage.isCorrectDelegationPresent(user)).isTrue();
    }

    @When("^I delegate Overdue Task to \"(.*)\" on Overdue Tasks Page$")
    public void iDelegateOverdueTaskToOnOverdueTasksPage(String user) {
        overduePage = OverduePage.initMyTasksOverduePage();
        overduePage.delegateTaskToUser(user);
    }

    @Then("^I assert that Overdue task is delegate to \"(.*)\" on Overdue Tasks Page$")
    public void iAssertThatOverdueTaskIsDelegateToOnOverdueTasksPage(String user) {
        overduePage = OverduePage.initMyTasksOverduePage();
        assertThat(overduePage.isCorrectDelegationPresent(user)).isTrue();
    }

    @When("^I create and delegate to \"(.*)\" new Daily Task on Delegated Task Daily Page$")
    public void iCreateAndDelegateToNewDailyTaskOnDelegatedTaskDailyPage(String delegation) {
        delegatedDailyViewPage = DelegatedDailyViewPage.initMyDelegatedTasksDelegatedDailyViewPage();
        delegatedDailyViewPage.createNewTask();
        delegatedDailyViewPage.delegateNewTask(delegation);
    }

    @Then("^I assert that new Daily Task is created on Delegated Task Daily Page$")
    public void iAssertThatNewDailyTaskIsCreatedOnDelegatedTaskDailyPage() {
        delegatedDailyViewPage = DelegatedDailyViewPage.initMyDelegatedTasksDelegatedDailyViewPage();
        assertThat(delegatedDailyViewPage.isNewTaskPresent()).isTrue();
    }

    @When("^I access specified Task by clicking Task description on Delegated Task Daily Page$")
    public void iAccessSpecifiedTaskByClickingTaskDescriptionOnDelegatedTaskDailyPage() {
        delegatedDailyViewPage = DelegatedDailyViewPage.initMyDelegatedTasksDelegatedDailyViewPage();
        delegatedDailyViewPage.accessSpecifiedTask();
    }

    @Then("^I assert that Task is delegated to \"(.*)\" on Delegated Task Daily Page$")
    public void iAssertThatTaskIsDelegatedToOnDelegatedTaskDailyPage(String delegation) {
        delegatedDailyViewPage = DelegatedDailyViewPage.initMyDelegatedTasksDelegatedDailyViewPage();
        assertThat(delegatedDailyViewPage.isCorrectDelegationPresent(delegation)).isTrue();
    }

    @When("^I send Notification to \"(.*)\" on Sent Items Notification Page$")
    public void iSendNotificationToOnSentItemsNotificationPage(String user) {
        sentItemsPage = SentItemsPage.initSentItemsPage();
        sentItemsPage.sendNotificationButton();
        sentItemsPage.selectUserToWhomNotificationWillBeSent(user);
        sentItemsPage.fillNotificationMessage();
        sentItemsPage.clickSend();
    }

    @Then("^I assert that Notification is sent on Sent Items Notification Page$")
    public void iAssertThatNotificationIsSentOnSentItemsNotificationPage() {
        sentItemsPage = SentItemsPage.initSentItemsPage();
        assertThat(sentItemsPage.isNotificationPresent()).isTrue();
    }

    @Then("^I assert that Notification is sent on Inbox Notification Page$")
    public void iAssertThatNotificationIsSentOnInboxNotificationPage() {
        inboxPage = InboxPage.initInboxPage();
        assertThat(inboxPage.isNotificationPresent()).isTrue();
    }

    @When("^I access first available Notification on Inbox Notification Page$")
    public void iAccessFirstAvailableNotificationOnInboxNotificationPage() {
        inboxPage = InboxPage.initInboxPage();
        inboxPage.accessFirstAvailableNotification();
    }

    @When("^I get first available Notification text on Inbox Notification Page$")
    public void iGetFirstAvailableNotificationTextOnInboxNotificationPage() {
        inboxPage = InboxPage.initInboxPage();
        inboxPage.getFirstAvailableNotificationText();
    }

    @Then("^I assert that Notification can be read on Inbox Notification Page$")
    public void iAssertThatNotificationCanBeReadOnInboxNotificationPage() {
        inboxPage = InboxPage.initInboxPage();
        assertThat(inboxPage.isNotificationReadable()).isTrue();
    }

    @When("^I mark Notification as unread on Inbox Notification Page$")
    public void iMarkNotificationAsUnreadOnInboxNotificationPage() {
        inboxPage = InboxPage.initInboxPage();
        inboxPage.clickMarkNotificationAsUnreadButton();
    }

    @Then("^I assert that first Notification is in \"(.*)\" status on Inbox Notification Page$")
    public void iAssertThatFirstNotificationIsInStatusOnInboxNotificationPage(String status) {
        inboxPage = InboxPage.initInboxPage();
        assertThat(inboxPage.isFirstNotificationCorrectStatusPresent(status)).isTrue();
    }

    @When("^I create a new Daily Task if there is no Daily Task added on Daily Tasks Page$")
    public void iCreateANewDailyTaskIfThereIsNoDailyTaskAddedOnDailyTasksPage() {
        dailyViewPage = DailyViewPage.initMyTasksDailyViewPage();
        dailyViewPage.createANewDailyTaskIfThereIsNoDailyTaskAdded();
    }

    @When("^I create a new Daily Task if there is no Daily Task assigned to \"(.*)\" added on Daily Tasks Page$")
    public void iCreateANewDailyTaskIfThereIsNoDailyTaskAssignedToAddedOnDailyTasksPage(String user) {
        dailyViewPage = DailyViewPage.initMyTasksDailyViewPage();
        dailyViewPage.createANewDailyTaskIfThereIsNoDailyTaskAssignedToUserAdded(user);
    }

    @When("^I create a new Overdue Task if there is no Overdue Task added on Overdue Tasks Page$")
    public void iCreateANewOverdueTaskIfThereIsNoOverdueTaskAddedOnOverdueTasksPage() {
        overduePage = OverduePage.initMyTasksOverduePage();
        overduePage.createANewOverdueTaskIfThereIsNoOverdueTaskAdded();
    }

    @When("^I create a new Overdue Task if there is no Overdue Task assigned to \"(.*)\" added on Overdue Tasks Page$")
    public void iCreateANewOverdueTaskIfThereIsNoOverdueTaskAssignedToAddedOnOverdueTasksPage(String user) {
        overduePage = OverduePage.initMyTasksOverduePage();
        overduePage.createANewOverdueTaskIfThereIsNoOverdueTaskAssignedToUserAdded(user);
    }

    @When("^I create a new Weekly Task if there is no Weekly Task added on Weekly Tasks Page$")
    public void iCreateANewWeeklyTaskIfThereIsNoWeeklyTaskAddedOnWeeklyTasksPage() {
        weeklyViewPage = WeeklyViewPage.initMyTasksWeeklyViewPage();
        weeklyViewPage.createANewWeeklyTaskIfThereIsNoWeeklyTaskAdded();
    }

    @When("^I create and delegate to \"(.*)\" new Weekly Task on Delegated Task Weekly Page$")
    public void iCreateAndDelegateToNewWeeklyTaskOnDelegatedTaskWeeklyPage(String delegation) {
        delegatedWeeklyViewPage = DelegatedWeeklyViewPage.initMyDelegatedTasksWeeklyViewPage();
        delegatedWeeklyViewPage.createNewTask();
        delegatedWeeklyViewPage.delegateNewTask(delegation);
    }

    @Then("^I assert that new Weekly Task is created on Delegated Task Weekly Page$")
    public void iAssertThatNewWeeklyTaskIsCreatedOnDelegatedTaskWeeklyPage() throws InterruptedException {
        delegatedWeeklyViewPage = DelegatedWeeklyViewPage.initMyDelegatedTasksWeeklyViewPage();
        assertThat(delegatedWeeklyViewPage.isNewTaskPresent()).isTrue();
    }

    @When("^I access specified Task by clicking Task description on Delegated Task Weekly Page$")
    public void iAccessSpecifiedTaskByClickingTaskDescriptionOnDelegatedTaskWeeklyPage() {
        delegatedWeeklyViewPage = DelegatedWeeklyViewPage.initMyDelegatedTasksWeeklyViewPage();
        delegatedWeeklyViewPage.accessSpecifiedTask();
    }

    @Then("^I assert that Task is delegated to \"(.*)\" on Delegated Task Weekly Page$")
    public void iAssertThatTaskIsDelegatedToOnDelegatedTaskWeeklyPage(String delegation) {
        delegatedWeeklyViewPage = DelegatedWeeklyViewPage.initMyDelegatedTasksWeeklyViewPage();
        assertThat(delegatedWeeklyViewPage.isCorrectDelegationPresent(delegation)).isTrue();
    }

    @When("^I create and delegate to \"(.*)\" new Overdue Task on Delegated Task Overdue Page$")
    public void iCreateAndDelegateToNewOverdueTaskOnDelegatedTaskOverduePage(String delegation) {
        delegatedOverduePage = DelegatedOverduePage.initMyDelegatedTasksOverduePage();
        delegatedOverduePage.createNewTask();
        delegatedOverduePage.delegateNewTask(delegation);
    }

    @Then("^I assert that new Overdue Task is created on Delegated Task Overdue Page$")
    public void iAssertThatNewOverdueTaskIsCreatedOnDelegatedTaskOverduePage() throws InterruptedException {
        delegatedOverduePage = DelegatedOverduePage.initMyDelegatedTasksOverduePage();
        assertThat(delegatedOverduePage.isNewTaskPresent()).isTrue();
    }

    @When("^I access specified Task by clicking Task description on Delegated Task Overdue Page$")
    public void iAccessSpecifiedTaskByClickingTaskDescriptionOnDelegatedTaskOverduePage() {
        delegatedOverduePage = DelegatedOverduePage.initMyDelegatedTasksOverduePage();
        delegatedOverduePage.accessSpecifiedTask();
    }

    @Then("^I assert that Task is delegated to \"(.*)\" on Delegated Task Overdue Page$")
    public void iAssertThatTaskIsDelegatedToOnDelegatedTaskOverduePage(String delegation) {
        delegatedOverduePage = DelegatedOverduePage.initMyDelegatedTasksOverduePage();
        assertThat(delegatedOverduePage.isCorrectDelegationPresent(delegation)).isTrue();
    }
}