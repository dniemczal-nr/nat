package com.netreveal.glue;

import com.netreveal.pages.menuItems.MyWork.MyActiveCasesPage;
import com.netreveal.pages.menuItems.MyWork.MyAlerts.CreateAlertPage;
import com.netreveal.pages.menuItems.MyWork.MyAlerts.MyAlertsPage;
import com.netreveal.pages.menuItems.MyWork.MyCases.CreateCasePage;
import com.netreveal.pages.menuItems.MyWork.MyCases.MyCasesPage;
import com.netreveal.pages.menuItems.MyWork.MyMinorGroups.CreateMinorGroupPage;
import com.netreveal.pages.menuItems.MyWork.MyMinorGroups.MyMinorGroupsPage;
import com.netreveal.pages.menuItems.MyWork.MyTasks.DailyViewPage;
import com.netreveal.pages.menuItems.MyWork.MyTasks.OverduePage;
import com.netreveal.pages.menuItems.MyWork.MyTasks.WeeklyViewPage;
import com.netreveal.support.SimpleSupport;
import cucumber.api.DataTable;
import cucumber.api.java.en.Then;
import cucumber.api.java.en.When;

import java.util.List;
import java.util.Map;

import static com.google.common.truth.Truth.assertThat;

public class MyWorkStepDefs {
    private CreateAlertPage createAlertPage;
    private CreateCasePage createCasePage;
    private CreateMinorGroupPage createMinorGroupPage;
    private DailyViewPage dailyViewPage;
    private MyActiveCasesPage myActiveCasesPage;
    private MyAlertsPage myAlertsPage;
    private MyCasesPage myCasesPage;
    private MyMinorGroupsPage myMinorGroupsPage;
    private OverduePage overduePage;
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

    @Then("^I see multiple Organization Unit on Create Alert:$")
    public void iSeeMultipleOrganizationUnitOnCreateAlert(DataTable dataTable) {
        List<String> organizationUnitOptionList = dataTable.asList(String.class);
        createAlertPage = CreateAlertPage.initCreateAlertPage();
        for (String orgUnitOption : organizationUnitOptionList) {
            createAlertPage.chooseElementFromOrgUnit(orgUnitOption);
        }
    }

    @When("^I am providing and submitting a search criteria on Create Alert:$")
    public void iAmProvidingAndSubmittingASearchCriteriaOnCreateAlert(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        simpleSupport = new SimpleSupport();
        simpleSupport.setCreateAlert(list);
        createAlertPage.fillCreateAlertFirstFields(simpleSupport.getCreateAlert());
    }

    @Then("^In the My Alerts section table there should be a column \"(.*)\"$")
    public void inTheMyAlertsSectionTableThereShouldBeAColumn(String name) {
        myAlertsPage = MyAlertsPage.initMyAlertsPage();
        assertThat(myAlertsPage.checkOpenForColumn(name)).isTrue();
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

    @Then("^I double-check if Description column can be added to my alerts$")
    public void iDoubleCheckIfDescriptionColumnCanBeAddedToMyAlerts() {
        myAlertsPage = MyAlertsPage.initMyAlertsPage();
        myAlertsPage.selectDescriptionToBeVisible();
        assertThat(myAlertsPage.isDescriptionVisible()).isTrue();
        myAlertsPage.selectDescriptionToBeInvisible();
        assertThat(myAlertsPage.isDescriptionVisible()).isFalse();
    }

    @Then("^I double-check if the \"(.*)\" column can be added and deleted from my alerts$")
    public void iDoubleCheckIfTheColumnCanBeAddedAndDeletedFromMyAlerts(String column) {
        myAlertsPage = MyAlertsPage.initMyAlertsPage();
        myAlertsPage.selectColumnToBeVisible(column);
        assertThat(myAlertsPage.isColumnVisible(column)).isTrue();
        myAlertsPage.selectColumnToBeInvisible(column);
        assertThat(myAlertsPage.isColumnVisible(column)).isFalse();
    }

    @Then("^I assert that the \"(.*)\" option is not visible on the Organization Unit drop down list My Alerts Page$")
    public void iAssertThatTheOptionIsNotVisibleOnTheOrganizationUnitDropDownListMyAlertsPage(String option) {
        myAlertsPage = MyAlertsPage.initMyAlertsPage();
        assertThat(myAlertsPage.isOrgUnitOptionPresent(option)).isFalse();
    }

    @Then("^I assert that the \"(.*)\" option is not visible on the Organization Unit drop down list "
            + "Create Alert Page \"(.*)\"$")
    public void iAssertThatTheOptionIsNotVisibleOnTheOrganizationUnitDropDownListCreateAlertPage(String option,
                                                                                                 String screenNumber) {
        createAlertPage = CreateAlertPage.initCreateAlertPage();
        assertThat(createAlertPage.isOrgUnitOptionPresent(option, screenNumber)).isFalse();
    }

    @When("^I enter the test description on Create Alert Page$")
    public void iEnterTheTestDescriptionOnCreateAlertPage() {
        createAlertPage = CreateAlertPage.initCreateAlertPage();
        createAlertPage.fillTestDescription();
    }

    @When("^I proceed to second step of Create Alert$")
    public void iProceedToSecondStepOfCreateAlert() {
        createAlertPage.goToNextStep();
    }

    @Then("^I assert that options on Create alert page in dropdown are$")
    public void iAssertThatOptionsOnCreateAlertPageInDropdownAre(DataTable dataTable) {
        List<Map<String, String>> organizationUnitOptionList = dataTable.asMaps(String.class, String.class);
        createAlertPage = CreateAlertPage.initCreateAlertPage();
        String page = "";
        for (Map<String, String> aList : organizationUnitOptionList) {
            String orgUnit = aList.get("orgUnit");
            page = aList.get("page");
            assertThat(createAlertPage.isOrgUnitOptionPresent(orgUnit, page)).isTrue();
        }
        assertThat(organizationUnitOptionList.size() == createAlertPage.getOrgUnitCount(page)).isTrue();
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

    @Then("^I assert that the \"(.*)\" option is not visible on the Organization Unit drop down list My Cases Page$")
    public void iAssertThatTheOptionIsNotVisibleOnTheOrganizationUnitDropDownListMyCasesPage(String option) {
        myActiveCasesPage = MyActiveCasesPage.initMyActiveCasesPage();
        assertThat(myActiveCasesPage.isOrgUnitOptionPresent(option)).isFalse();
    }

    @When("^I am providing a search criteria on My Cases:$")
    public void iAmProvidingASearchCriteriaOnMyCases(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        simpleSupport = new SimpleSupport();
        simpleSupport.setMyCasesList(list);
        myCasesPage = MyCasesPage.initMyCasesPage();
        myCasesPage.fillMyCasesFields(simpleSupport.getMyCases());
    }

    @When("^I click on \"(.*)\" alert link on My Cases$")
    public void iClickOnAlertLinkOnMyCases(String row) {
        myCasesPage.openAlertFromListWithRow(row);
    }

    @Then("^I assert that the \"(.*)\" option is not visible on the Organization Unit drop down list "
            + "Create Case Page \"(.*)\"$")
    public void iAssertThatTheOptionIsNotVisibleOnTheOrganizationUnitDropDownListCreateCasePage(String option,
                                                                                                String screenNumber) {
        createCasePage = CreateCasePage.initCreateCasePage();
        assertThat(createCasePage.isOrgUnitOptionPresent(option, screenNumber)).isFalse();
    }

    @When("^I am providing and submitting a search criteria on Create Case:$")
    public void iAmProvidingAndSubmittingASearchCriteriaOnCreateCase(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        simpleSupport = new SimpleSupport();
        simpleSupport.setCreateCaseList(list);
        createCasePage = CreateCasePage.initCreateCasePage();
        createCasePage.fillCreateCaseFields(simpleSupport.getCreateCase());
    }

    @Then("^I assert that the \"(.*)\" option is not visible on the Organization Unit drop down list "
            + "My Minor Group Page$")
    public void iAssertThatTheOptionIsNotVisibleOnTheOrganizationUnitDropDownListMyMinorGroupPage(String option) {
        myMinorGroupsPage = MyMinorGroupsPage.initMyMinorGroupsPage();
        assertThat(myMinorGroupsPage.isOrgUnitOptionPresent(option)).isFalse();
    }

    @Then("^I assert that the \"(.*)\" option is not visible on the Organization Unit drop down list "
            + "Create Minor Group Page$")
    public void iAssertThatTheOptionIsNotVisibleOnTheOrganizationUnitDropDownListCreateMinorGroupPage(String option) {
        createMinorGroupPage = CreateMinorGroupPage.initCreateMyMinorGroupsPage();
        assertThat(createMinorGroupPage.isOrgUnitOptionPresent(option)).isFalse();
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

    @When("^I create a new Daily Task$")
    public void iCreateANewCailyTask() {
        dailyViewPage = DailyViewPage.initMyTasksDailyViewPage();
        dailyViewPage.createNewTask();
    }

    @Then("^I assert that new Daily Task is created$")
    public void iAssertThatNewDailyTaskIsCreated() {
        dailyViewPage = DailyViewPage.initMyTasksDailyViewPage();
        assertThat(dailyViewPage.isNewTaskPresent()).isFalse();
    }

    @When("^I create a new Weekly Task$")
    public void iCreateANewWeeklyTask() {
        weeklyViewPage = WeeklyViewPage.initMyTasksWeeklyViewPage();
        weeklyViewPage.createNewWeeklyTask();
    }

    @Then("^I assert that new Weekly Task is created$")
    public void iAssertThatNewWeeklyTaskIsCreated() {
        weeklyViewPage = WeeklyViewPage.initMyTasksWeeklyViewPage();
        assertThat(weeklyViewPage.isNewTaskPresent()).isFalse();
    }

    @When("^I create a new Overdue Task$")
    public void iCreateANewOverdueTask() {
        overduePage = OverduePage.initMyTasksOverduePage();
        overduePage.createNewOverdueTask();
    }

    @Then("^I assert that new Overdue Task is created$")
    public void iAssertThatNewOverdueTaskIsCreated() {
        overduePage = OverduePage.initMyTasksOverduePage();
        assertThat(overduePage.isNewTaskPresent()).isFalse();
    }

    @When("^I delete first task using trash icon on Daily Task Page$")
    public void iDeleteFirstTaskUsingTrashIconOnDailyTaskPage() {
        dailyViewPage = DailyViewPage.initMyTasksDailyViewPage();
        dailyViewPage.selectFirstAvailableTask();
        dailyViewPage.clickTrashIcon();
    }

    @When("^I am getting task description from first available task on Daily Task Page$")
    public void iAmGettingTaskDescriptionFromFirstAvailableTaskOnDailyTaskPage() {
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

    @When("^I am getting task description from first available task on Weekly Task Page$")
    public void iAmGettingTaskDescriptionFromFirstAvailableTaskOnWeeklyTaskPage() {
        weeklyViewPage = WeeklyViewPage.initMyTasksWeeklyViewPage();
        weeklyViewPage.getTaskDescriptionFromFirstAvailableTask();
    }

    @When("^I assert that task is deleted on Weekly Task Page$")
    public void iAssertThatTaskIsDeletedOnWeeklyTaskPage() {
        weeklyViewPage = WeeklyViewPage.initMyTasksWeeklyViewPage();
        assertThat(weeklyViewPage.isCorrectTaskPresent()).isFalse();
    }

    @When("^I am getting task description from first available task on Overdue Task Page$")
    public void iAmGettingTaskDescriptionFromFirstAvailableTaskOnOverdueTaskPage() {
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

    @When("^I mark first task as done$")
    public void iMarkFirstTaskAsDone() {
        dailyViewPage = DailyViewPage.initMyTasksDailyViewPage();
        dailyViewPage.selectFirstAvailableTask();
        dailyViewPage.clickMarkAsDoneHyperlink();
    }

    @Then("^I assert that task is marked as \"(.*)\"$")
    public void iAssertThatTaskIsMarkedAs(String status) {
        dailyViewPage = DailyViewPage.initMyTasksDailyViewPage();
        dailyViewPage.accessFirstTaskDetails();
        assertThat(dailyViewPage.isCorrectStatusPresent(status)).isTrue();
    }

    @When("^I mark first overdue to do task as done$")
    public void iMarkFirstOverdueToDoTaskAsDone() {
        overduePage = OverduePage.initMyTasksOverduePage();
        overduePage.selectFirstAvailableTask();
        overduePage.clickMarkAsDoneHyperlink();
    }

    @When("^I mark first Weekly task as done$")
    public void iMarkFirstWeeklyTaskAsDone() {
        weeklyViewPage = WeeklyViewPage.initMyTasksWeeklyViewPage();
        weeklyViewPage.markFirstAvailableTaskAsDone();
    }

    @When("^I mark first task as To Do$")
    public void iMarkFirstTaskAsToDo() {
        dailyViewPage = DailyViewPage.initMyTasksDailyViewPage();
        dailyViewPage.selectFirstAvailableTask();
        dailyViewPage.clickMarkAsToDoHyperlink();
    }

    @Then("^I assert that first Weekly Task marked as \"(.*)\"$")
    public void iAssertThatFirstWeeklyTaskMarkedAs(String status) {
        weeklyViewPage = WeeklyViewPage.initMyTasksWeeklyViewPage();
        assertThat(weeklyViewPage.isWorkflowActionCompletedLabelPreent()).isTrue();
        weeklyViewPage.accessFirstTaskDetails();
        assertThat(weeklyViewPage.isCorrectStatusPresent(status)).isTrue();

    }

    @When("^I mark first Weekly task as To Do$")
    public void iMarkFirstWeeklyTaskAsToDo() {
        weeklyViewPage = WeeklyViewPage.initMyTasksWeeklyViewPage();
        weeklyViewPage.markFirstAvailableTaskAsToDo();
    }

    @When("^I mark first Overdue task as To Do$")
    public void iMarkFirstOverdueTaskAsToDo() {
        overduePage = OverduePage.initMyTasksOverduePage();
        overduePage.selectFirstAvailableTask();
        overduePage.clickMarkAsToDoHyperlink();
    }

    @Then("^I assert that first Overdue Task marked as To Do$")
    public void iAssertThatFirstOverdueTaskMarkedAsToDo() {
        overduePage = OverduePage.initMyTasksOverduePage();
        assertThat(overduePage.isWorkflowActionCompletedLabelPresent()).isTrue();
        overduePage.accessFirstTaskDetails();
        assertThat(overduePage.isToDoStatusPresent()).isTrue();
    }

    @When("^I access first Task by clicking Task description$")
    public void iAccessFirstTaskByClickingTaskDescription() {
        dailyViewPage = DailyViewPage.initMyTasksDailyViewPage();
        dailyViewPage.accessFirstTaskDetails();
    }

    @When("^I update Task description$")
    public void iUpdateTaskDescription() {
        dailyViewPage = DailyViewPage.initMyTasksDailyViewPage();
        dailyViewPage.updateTaskDescription();
    }

    @Then("^I assert that task description contains text entered during updating$")
    public void iAssertThatTaskDescriptionContainsTextEnteredDuringUpdating() {
        dailyViewPage = DailyViewPage.initMyTasksDailyViewPage();
        assertThat(dailyViewPage.isWorkflowActionCompletedLabelPresent()).isTrue();
        assertThat(dailyViewPage.isTaskDescriptionContainsTextEnteredDuringUpdating()).isTrue();
    }

    @When("^I update first Weekly Task description$")
    public void iUpdateFirstWeeklyTaskDescription() {
        weeklyViewPage = WeeklyViewPage.initMyTasksWeeklyViewPage();
        weeklyViewPage.updateTaskDescription();
    }

    @When("^I access first Weekly Task by clicking Task description$")
    public void iAccessFirstWeeklyTaskByClickingTaskDescription() {
        weeklyViewPage = WeeklyViewPage.initMyTasksWeeklyViewPage();
        weeklyViewPage.accessFirstTaskDetails();
    }

    @Then("^I assert that first Weekly task description contains text entered during updating$")
    public void iAssertThatFirstWeeklyTaskDescriptionContainsTextEnteredDuringUpdating() {
        weeklyViewPage = WeeklyViewPage.initMyTasksWeeklyViewPage();
        assertThat(weeklyViewPage.isWorkflowActionCompletedLabelPresent()).isTrue();
        assertThat(weeklyViewPage.isTaskDescriptionContainsTextEnteredDuringUpdating()).isTrue();
    }

    @When("^I access first Overdue Task by clicking Task description$")
    public void iAccessFirstOverdueTaskByClickingTaskDescription() {
        overduePage = OverduePage.initMyTasksOverduePage();
        overduePage.accessFirstTaskDetails();
    }

    @When("^I update first Overdue Task description$")
    public void iUpdateFirstOverdueTaskDescription() {
        overduePage = OverduePage.initMyTasksOverduePage();
        overduePage.updateTaskDescription();
    }

    @Then("^I assert that first Overdue task description contains text entered during updating$")
    public void iAssertThatFirstOverdueTaskDescriptionContainsTextEnteredDuringUpdating() {
        overduePage = OverduePage.initMyTasksOverduePage();
        assertThat(overduePage.isWorkflowActionCompletedLabelPresent()).isTrue();
        assertThat(overduePage.isTaskDescriptionContainsTextEnteredDuringUpdating()).isTrue();
    }

    @When("^I delegate Task to \"(.*)\" for \"(.*)\"$")
    public void iDelegateTaskToFor(String user, String baseUser) {
        dailyViewPage = DailyViewPage.initMyTasksDailyViewPage();
        dailyViewPage.delegateTaskToUser(user, baseUser);
    }

    @Then("^I assert that task is delegate to \"(.*)\" for \"(.*)\"$")
    public void iAssertThatTaskIsDelegateToFor(String user, String baseUser) {
        dailyViewPage = DailyViewPage.initMyTasksDailyViewPage();
        assertThat(dailyViewPage.isCorrectDelegationPresent(user, baseUser)).isTrue();
    }

    @When("^I delegate Weekly Task to \"(.*)\" for \"(.*)\"$")
    public void iDelegateWeeklyTaskToFor(String user, String baseUser) {
        weeklyViewPage = WeeklyViewPage.initMyTasksWeeklyViewPage();
        weeklyViewPage.delegateTaskToUser(user, baseUser);
    }

    @Then("^I assert that Weekly task is delegate to \"(.*)\" for \"(.*)\"$")
    public void iAssertThatWeeklyTaskIsDelegateToFor(String user, String baseUser) {
        weeklyViewPage = WeeklyViewPage.initMyTasksWeeklyViewPage();
        assertThat(weeklyViewPage.isCorrectDelegationPresent(user, baseUser)).isTrue();
    }

    @When("^I delegate Overdue Task to \"(.*)\" for \"(.*)\"$")
    public void iDelegateOverdueTaskToFor(String user, String baseUser) {
        overduePage = OverduePage.initMyTasksOverduePage();
        overduePage.delegateTaskToUser(user, baseUser);
    }

    @Then("^I assert that Overdue task is delegate to \"(.*)\" for \"(.*)\"$")
    public void iAssertThatOverdueTaskIsDelegateToFor(String user, String baseUser) {
        overduePage = OverduePage.initMyTasksOverduePage();
        assertThat(overduePage.isCorrectDelegationPresent(user, baseUser)).isTrue();
    }
}