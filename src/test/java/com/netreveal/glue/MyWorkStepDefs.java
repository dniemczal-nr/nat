package com.netreveal.glue;

import com.netreveal.pages.menuItems.myWork.myAlerts.CreateAlertPage;
import com.netreveal.pages.menuItems.myWork.myAlerts.MyAlertsPage;
import com.netreveal.pages.menuItems.myWork.myCases.CreateCasePage;
import com.netreveal.pages.menuItems.myWork.myCases.MyCasesPage;
import com.netreveal.pages.menuItems.myWork.myDelegatedTasks.DelegatedDailyViewPage;
import com.netreveal.pages.menuItems.myWork.myDelegatedTasks.DelegatedOverduePage;
import com.netreveal.pages.menuItems.myWork.myDelegatedTasks.DelegatedWeeklyViewPage;
import com.netreveal.pages.menuItems.myWork.myNotifications.InboxPage;
import com.netreveal.pages.menuItems.myWork.myNotifications.SentItemsPage;
import com.netreveal.pages.menuItems.myWork.myTasks.DailyViewPage;
import com.netreveal.pages.menuItems.myWork.myTasks.OverduePage;
import com.netreveal.pages.menuItems.myWork.myTasks.WeeklyViewPage;
import com.netreveal.support.SimpleSupport;
import io.cucumber.datatable.DataTable;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;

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
    private InboxPage inboxPage;
    private MyAlertsPage myAlertsPage;
    private MyCasesPage myCasesPage;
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
        createAlertPage = CreateAlertPage.initCreateAlertPage();
        createAlertPage.fillCreateAlertFirstFields(simpleSupport.getCreateAlert(), list);
        createAlertPage.clickSave();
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

    @When("^I create a new Daily Task on Daily Tasks Page$")
    public void iCreateANewDailyTaskOnDailyTasksPage() {
        dailyViewPage = DailyViewPage.initMyTasksDailyViewPage();
        dailyViewPage.createNewTask();
    }

    @When("^I create a new Weekly Task on Weekly Tasks Page$")
    public void iCreateANewWeeklyTaskOnWeeklyTasksPage() {
        weeklyViewPage = WeeklyViewPage.initMyTasksWeeklyViewPage();
        weeklyViewPage.createNewWeeklyTask();
    }

    @When("^I create a new Overdue Task on Overdue Tasks Page$")
    public void iCreateANewOverdueTaskOnOverdueTasksPage() {
        overduePage = OverduePage.initMyTasksOverduePage();
        overduePage.createNewOverdueTask();
    }

    @When("^I delete first task using trash icon on Daily Task Page$")
    public void iDeleteFirstTaskUsingTrashIconOnDailyTaskPage() {
        dailyViewPage = DailyViewPage.initMyTasksDailyViewPage();
        dailyViewPage.selectFirstAvailableTask();
        dailyViewPage.clickTrashIcon();
    }

    @When("^I delete first task using trash icon on Weekly Task Page$")
    public void iDeleteFirstTaskUsingTrashIconOnWeeklyTaskPage() {
        weeklyViewPage = WeeklyViewPage.initMyTasksWeeklyViewPage();
        weeklyViewPage.deleteFirstAvailableTask();
    }

    @When("^I delete first task using trash icon on Overdue Task Page$")
    public void iDeleteFirstTaskUsingTrashIconOnOverdueTaskPage() {
        overduePage = OverduePage.initMyTasksOverduePage();
        overduePage.selectFirstAvailableTask();
        overduePage.clickTrashIcon();
    }

    @When("^I get task description from first available task on Daily Task Page$")
    public void iGetTaskDescriptionFromFirstAvailableTaskOnDailyTaskPage() {
        dailyViewPage = DailyViewPage.initMyTasksDailyViewPage();
        dailyViewPage.getTaskDescriptionFromFirstAvailableTask();
    }

    @When("^I get task description from first available task on Weekly Task Page$")
    public void iGetTaskDescriptionFromFirstAvailableTaskOnWeeklyTaskPage() {
        weeklyViewPage = WeeklyViewPage.initMyTasksWeeklyViewPage();
        weeklyViewPage.getTaskDescriptionFromFirstAvailableTask();
    }

    @When("^I get task description from first available task on Overdue Task Page$")
    public void iGetTaskDescriptionFromFirstAvailableTaskOnOverdueTaskPage() {
        overduePage = OverduePage.initMyTasksOverduePage();
        overduePage.getTaskDescriptionFromFirstAvailableTask();
    }

    @Then("^I assert that remembered task is deleted on Daily Task Page$")
    public void iAssertThatRememberedTaskIsDeletedOnDailyTaskPage() throws InterruptedException {
        dailyViewPage = DailyViewPage.initMyTasksDailyViewPage();
        assertThat(dailyViewPage.isRememberedTaskPresent()).isFalse();
    }

    @When("^I assert that task is deleted on Weekly Task Page$")
    public void iAssertThatTaskIsDeletedOnWeeklyTaskPage() throws InterruptedException {
        weeklyViewPage = WeeklyViewPage.initMyTasksWeeklyViewPage();
        assertThat(weeklyViewPage.isRememberedTaskPresent()).isFalse();
    }

    @Then("^I assert that task is deleted on Overdue Task Page$")
    public void iAssertThatTaskIsDeletedOnOverdueTaskPage() throws InterruptedException {
        overduePage = OverduePage.initMyTasksOverduePage();
        assertThat(overduePage.isRememberedTaskPresent()).isFalse();
    }

    @When("^I mark first task as done on Daily Tasks Page$")
    public void iMarkFirstTaskAsDoneOnDailyTasksPage() {
        dailyViewPage = DailyViewPage.initMyTasksDailyViewPage();
        dailyViewPage.selectFirstAvailableTask();
        dailyViewPage.changeTaskStatus("Done");
    }

    @When("^I mark first Weekly task as done on Weekly Tasks Page$")
    public void iMarkFirstWeeklyTaskAsDoneOnWeeklyTasksPage() {
        weeklyViewPage = WeeklyViewPage.initMyTasksWeeklyViewPage();
        weeklyViewPage.markFirstAvailableTaskAsDone();
    }

    @When("^I mark first overdue task as done on Overdue Tasks Page$")
    public void iMarkFirstOverdueTaskAsDoneOnOverdueTasksPage() {
        overduePage = OverduePage.initMyTasksOverduePage();
        overduePage.selectFirstAvailableTask();
        overduePage.clickMarkAsDoneHyperlink();
    }

    @When("I mark first not locked task as {string} on Daily Tasks Page")
    public void iMarkFirstNotLockedTaskAsOnDailyTasksPage(String status) {
        dailyViewPage = DailyViewPage.initMyTasksDailyViewPage();
        dailyViewPage.selectFirstNotLockedTask();
        dailyViewPage.changeTaskStatus(status);
    }

    @When("I mark first not locked Weekly task as {string} on Weekly Tasks Page")
    public void iMarkFirstNotLockedWeeklyTaskAsOnWeeklyTasksPage(String status) {
        weeklyViewPage = WeeklyViewPage.initMyTasksWeeklyViewPage();
        weeklyViewPage.selectFirstNotLockedTask();
        weeklyViewPage.changeTaskStatus(status);
    }

    @When("I mark first not locked Overdue Task as {string} on Overdue Tasks Page")
    public void iMarkFirstNotLockedOverdueTaskAsOnOverdueTasksPage(String status) {
        overduePage = OverduePage.initMyTasksOverduePage();
        overduePage.selectFirstNotLockedTask();
        overduePage.changeTaskStatus(status);
    }

    @When("^I mark first task as To Do on Daily Tasks Page$")
    public void iMarkFirstTaskAsToDoOnDailyTasksPage() {
        dailyViewPage = DailyViewPage.initMyTasksDailyViewPage();
        dailyViewPage.selectFirstAvailableTask();
        dailyViewPage.clickMarkAsToDoHyperlink();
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

    @Then("^I assert that first task is marked as \"(.*)\" on Daily Tasks Page$")
    public void iAssertThatTaskFirstIsMarkedAsOnDailyTasksPage(String status) {
        dailyViewPage = DailyViewPage.initMyTasksDailyViewPage();
        assertThat(weeklyViewPage.isWorkflowActionCompletedLabelPreent()).isTrue();
        dailyViewPage.accessFirstTaskDetails();
        assertThat(dailyViewPage.isCorrectTaskStatusPresent(status)).isTrue();
    }

    @Then("^I assert that first Weekly Task is marked as \"(.*)\" on Weekly Tasks Page$")
    public void iAssertThatFirstWeeklyTaskIsMarkedAsOnWeeklyTasksPage(String status) {
        weeklyViewPage = WeeklyViewPage.initMyTasksWeeklyViewPage();
        assertThat(weeklyViewPage.isWorkflowActionCompletedLabelPreent()).isTrue();
        weeklyViewPage.accessFirstTaskDetails();
        assertThat(weeklyViewPage.isCorrectStatusPresent(status)).isTrue();
    }

    @Then("^I assert that first Overdue Task is marked as \"(.*)\" on Overdue Tasks Page$")
    public void iAssertThatFirstOverdueTaskIsMarkedAsOnOverdueTasksPage(String status) {
        overduePage = OverduePage.initMyTasksOverduePage();
        assertThat(overduePage.isWorkflowActionCompletedLabelPresent()).isTrue();
        overduePage.accessFirstTaskDetails();
        assertThat(overduePage.isCorrectStatusPresent(status)).isTrue();
    }

    @Then("I assert that remembered task is marked as {string} on Daily Tasks Page")
    public void iAssertThatRememberedTaskIsMarkedAsOnDailyTasksPage(String status) {
        dailyViewPage = DailyViewPage.initMyTasksDailyViewPage();
        assertThat(dailyViewPage.isCorrectTaskStatusPresent(status)).isTrue();
    }

    @Then("I assert that Weekly Task is marked as {string} on Weekly Tasks Page")
    public void iAssertThatRememberedWeeklyTaskIsMarkedAsOnWeeklyTasksPage(String status) {
        weeklyViewPage = WeeklyViewPage.initMyTasksWeeklyViewPage();
        assertThat(weeklyViewPage.isCorrectStatusPresent(status)).isTrue();
    }

    @Then("^I assert that remembered Overdue Task is marked as \"(.*)\" on Overdue Tasks Page$")
    public void iAssertThatRememberedOverdueTaskIsMarkedAsOnOverdueTasksPage(String status) {
        overduePage = OverduePage.initMyTasksOverduePage();
        assertThat(overduePage.isToDoStatusPresent()).isTrue();
    }

    @When("^I access first Task assigned to \"(.*)\" by clicking Task description on Daily Tasks Page$")
    public void iAccessFirstTaskAssignedToByClickingTaskDescriptionOnDailyTasksPage(String user) {
        dailyViewPage = DailyViewPage.initMyTasksDailyViewPage();
        dailyViewPage.accessFirstTaskDetailsOfTaskAssignedToUser(user);
    }

    @When("^I access first Overdue Task assigned to \"(.*)\" by clicking Task description on Overdue Tasks Page$")
    public void iAccessFirstOverdueTaskAssignedToByClickingTaskDescriptionOnOverdueTasksPage(String user) {
        overduePage = OverduePage.initMyTasksOverduePage();
        overduePage.accessFirstTaskDetailsOfTaskAssignedToUser(user);
    }

    @When("^I access first Task by clicking Task description on Daily Tasks Page$")
    public void iAccessFirstTaskByClickingTaskDescriptionOnDailyTasksPage() {
        dailyViewPage = DailyViewPage.initMyTasksDailyViewPage();
        dailyViewPage.accessFirstTaskDetails();
    }

    @When("^I access first Weekly Task by clicking Task description on Weekly Tasks Page$")
    public void iAccessFirstWeeklyTaskByClickingTaskDescriptionOnWeeklyTasksPage() {
        weeklyViewPage = WeeklyViewPage.initMyTasksWeeklyViewPage();
        weeklyViewPage.accessFirstTaskDetails();
    }

    @When("^I access first Overdue Task by clicking Task description on Overdue Tasks Page$")
    public void iAccessFirstOverdueTaskByClickingTaskDescriptionOnOverdueTasksPage() {
        overduePage = OverduePage.initMyTasksOverduePage();
        overduePage.accessFirstTaskDetails();
    }

    @When("^I update Task description on Daily Tasks Page$")
    public void iUpdateTaskDescriptionOnDailyTasksPage() {
        dailyViewPage = DailyViewPage.initMyTasksDailyViewPage();
        dailyViewPage.updateTaskDescription();
    }

    @When("^I update Weekly Task description on Weekly Tasks Page$")
    public void iUpdateFirstWeeklyTaskDescriptionOnWeeklyTasksPage() {
        weeklyViewPage = WeeklyViewPage.initMyTasksWeeklyViewPage();
        weeklyViewPage.updateTaskDescription();
    }

    @When("^I update Overdue Task description on Overdue Tasks Page$")
    public void iUpdateFirstOverdueTaskDescriptionOnOverdueTasksPage() {
        overduePage = OverduePage.initMyTasksOverduePage();
        overduePage.updateTaskDescription();
    }

    @Then("^I assert that task description contains text entered during updating on Daily Tasks Page$")
    public void iAssertThatTaskDescriptionContainsTextEnteredDuringUpdatingOnDailyTasksPage() {
        dailyViewPage = DailyViewPage.initMyTasksDailyViewPage();
        assertThat(dailyViewPage.isWorkflowActionCompletedLabelPresent()).isTrue();
        assertThat(dailyViewPage.isTaskDescriptionContainsRememberedText()).isTrue();
    }

    @Then("^I assert that Weekly task description contains text entered during updating on Weekly Tasks Page$")
    public void iAssertThatWeeklyTaskDescriptionContainsTextEnteredDuringUpdatingOnWeeklyTasksPage() {
        weeklyViewPage = WeeklyViewPage.initMyTasksWeeklyViewPage();
        assertThat(weeklyViewPage.isWorkflowActionCompletedLabelPresent()).isTrue();
        assertThat(weeklyViewPage.isTaskDescriptionContainsRememberedText()).isTrue();
    }

    @Then("^I assert that Overdue task description contains text entered during updating on Overdue Tasks Page$")
    public void iAssertThatOverdueTaskDescriptionContainsTextEnteredDuringUpdatingOnOverdueTasksPage() {
        overduePage = OverduePage.initMyTasksOverduePage();
        assertThat(overduePage.isWorkflowActionCompletedLabelPresent()).isTrue();
        assertThat(overduePage.isTaskDescriptionContainsRememberedText()).isTrue();
    }

    @When("I access remembered Daily Task by clicking Task description on Daily Tasks Page")
    public void iAccessRememberedDailyTaskByClickingTaskDescriptionOnDailyTasksPage() {
        dailyViewPage = DailyViewPage.initMyTasksDailyViewPage();
        dailyViewPage.accessRememberedTaskDetails();
    }

    @When("^I access remembered Weekly Task by clicking Task description on Weekly Tasks Page$")
    public void iAccessRememberedWeeklyTaskByClickingTaskDescriptionOnWeeklyTasksPage() {
        weeklyViewPage = WeeklyViewPage.initMyTasksWeeklyViewPage();
        weeklyViewPage.accessRememberedTaskDetails();
    }

    @When("I access remembered Overdue Task by clicking Task description on Overdue Tasks Page")
    public void iAccessRememberedOverdueTaskByClickingTaskDescriptionOnOverdueTasksPage() {
        overduePage = OverduePage.initMyTasksOverduePage();
        overduePage.accessRememberedOverdueTask();
    }

    @When("^I delegate Task to \"(.*)\" on Daily Tasks Page$")
    public void iDelegateTaskToOnDailyTasksPage(String user) {
        dailyViewPage = DailyViewPage.initMyTasksDailyViewPage();
        dailyViewPage.delegateTaskToUser(user);
    }

    @When("^I delegate Weekly Task to \"(.*)\" on Weekly Tasks Page$")
    public void iDelegateWeeklyTaskToOnWeeklyTasksPage(String user) {
        weeklyViewPage = WeeklyViewPage.initMyTasksWeeklyViewPage();
        weeklyViewPage.delegateTaskToUser(user);
    }

    @When("^I delegate Overdue Task to \"(.*)\" on Overdue Tasks Page$")
    public void iDelegateOverdueTaskToOnOverdueTasksPage(String user) {
        overduePage = OverduePage.initMyTasksOverduePage();
        overduePage.delegateTaskToUser(user);
    }

    @Then("^I assert that task is delegate to \"(.*)\" on Daily Tasks Page$")
    public void iAssertThatTaskIsDelegateToForOnDailyTasksPage(String user) {
        dailyViewPage = DailyViewPage.initMyTasksDailyViewPage();
        assertThat(dailyViewPage.isCorrectDelegationPresent(user)).isTrue();
    }

    @Then("^I assert that Weekly task is delegate to \"(.*)\" on Weekly Tasks Page$")
    public void iAssertThatWeeklyTaskIsDelegateToForOnWeeklyTasksPage(String user) {
        weeklyViewPage = WeeklyViewPage.initMyTasksWeeklyViewPage();
        assertThat(weeklyViewPage.isCorrectDelegationPresent(user)).isTrue();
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

    @When("^I create and delegate to \"(.*)\" new Weekly Task on Delegated Task Weekly Page$")
    public void iCreateAndDelegateToNewWeeklyTaskOnDelegatedTaskWeeklyPage(String delegation) {
        delegatedWeeklyViewPage = DelegatedWeeklyViewPage.initMyDelegatedTasksWeeklyViewPage();
        delegatedWeeklyViewPage.createNewTask();
        delegatedWeeklyViewPage.delegateNewTask(delegation);
    }

    @When("^I create and delegate to \"(.*)\" new Overdue Task on Delegated Task Overdue Page$")
    public void iCreateAndDelegateToNewOverdueTaskOnDelegatedTaskOverduePage(String delegation) {
        delegatedOverduePage = DelegatedOverduePage.initMyDelegatedTasksOverduePage();
        delegatedOverduePage.createNewTask();
        delegatedOverduePage.delegateNewTask(delegation);
    }

    @Then("^I assert that new Daily Task is created on Delegated Task Daily Page$")
    public void iAssertThatNewDailyTaskIsCreatedOnDelegatedTaskDailyPage() {
        delegatedDailyViewPage = DelegatedDailyViewPage.initMyDelegatedTasksDelegatedDailyViewPage();
        assertThat(delegatedDailyViewPage.isRememberedTaskPresent()).isTrue();
    }

    @Then("^I assert that new Weekly Task is created on Delegated Task Weekly Page$")
    public void iAssertThatNewWeeklyTaskIsCreatedOnDelegatedTaskWeeklyPage() {
        delegatedWeeklyViewPage = DelegatedWeeklyViewPage.initMyDelegatedTasksWeeklyViewPage();
        assertThat(delegatedWeeklyViewPage.isNewTaskPresent()).isTrue();
    }

    @Then("^I assert that new Overdue Task is created on Delegated Task Overdue Page$")
    public void iAssertThatNewOverdueTaskIsCreatedOnDelegatedTaskOverduePage() {
        delegatedOverduePage = DelegatedOverduePage.initMyDelegatedTasksOverduePage();
        assertThat(delegatedOverduePage.isNewTaskPresent()).isTrue();
    }

    @When("^I access specified Task by clicking Task description on Delegated Task Daily Page$")
    public void iAccessSpecifiedTaskByClickingTaskDescriptionOnDelegatedTaskDailyPage() {
        delegatedDailyViewPage = DelegatedDailyViewPage.initMyDelegatedTasksDelegatedDailyViewPage();
        delegatedDailyViewPage.accessSpecifiedTask();
    }

    @When("^I access specified Task by clicking Task description on Delegated Task Weekly Page$")
    public void iAccessSpecifiedTaskByClickingTaskDescriptionOnDelegatedTaskWeeklyPage() {
        delegatedWeeklyViewPage = DelegatedWeeklyViewPage.initMyDelegatedTasksWeeklyViewPage();
        delegatedWeeklyViewPage.accessSpecifiedTask();
    }

    @When("^I access specified Task by clicking Task description on Delegated Task Overdue Page$")
    public void iAccessSpecifiedTaskByClickingTaskDescriptionOnDelegatedTaskOverduePage() {
        delegatedOverduePage = DelegatedOverduePage.initMyDelegatedTasksOverduePage();
        delegatedOverduePage.accessSpecifiedTask();
    }

    @Then("^I assert that Task is delegated to \"(.*)\" on Delegated Task Daily Page$")
    public void iAssertThatTaskIsDelegatedToOnDelegatedTaskDailyPage(String delegation) {
        delegatedDailyViewPage = DelegatedDailyViewPage.initMyDelegatedTasksDelegatedDailyViewPage();
        assertThat(delegatedDailyViewPage.isCorrectDelegationPresent(delegation)).isTrue();
    }

    @Then("^I assert that Task is delegated to \"(.*)\" on Delegated Task Weekly Page$")
    public void iAssertThatTaskIsDelegatedToOnDelegatedTaskWeeklyPage(String delegation) {
        delegatedWeeklyViewPage = DelegatedWeeklyViewPage.initMyDelegatedTasksWeeklyViewPage();
        assertThat(delegatedWeeklyViewPage.isCorrectDelegationPresent(delegation)).isTrue();
    }

    @Then("^I assert that Task is delegated to \"(.*)\" on Delegated Task Overdue Page$")
    public void iAssertThatTaskIsDelegatedToOnDelegatedTaskOverduePage(String delegation) {
        delegatedOverduePage = DelegatedOverduePage.initMyDelegatedTasksOverduePage();
        assertThat(delegatedOverduePage.isCorrectDelegationPresent(delegation)).isTrue();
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

    @When("I make sure that there is at least one notification send to {string} on Inbox Notification Page")
    public void iMakeSureThatThereIsAtLeastOneNotificationSendToOnInboxNotificationPage(String user) {
        inboxPage = InboxPage.initInboxPage();
        inboxPage.makeSureThatThereIsAtLeastOneNotification(user);
    }

    @When("^I create a new Daily Task if there is no Daily Task added on Daily Tasks Page$")
    public void iCreateANewDailyTaskIfThereIsNoDailyTaskAddedOnDailyTasksPage() {
        dailyViewPage = DailyViewPage.initMyTasksDailyViewPage();
        dailyViewPage.createANewDailyTaskIfThereIsNoDailyTaskAdded();
    }

    @When("^I create a new Weekly Task if there is no Weekly Task added on Weekly Tasks Page$")
    public void iCreateANewWeeklyTaskIfThereIsNoWeeklyTaskAddedOnWeeklyTasksPage() {
        weeklyViewPage = WeeklyViewPage.initMyTasksWeeklyViewPage();
        weeklyViewPage.createANewWeeklyTaskIfThereIsNoWeeklyTaskAdded();
    }

    @When("^I create a new Overdue Task if there is no Overdue Task added on Overdue Tasks Page$")
    public void iCreateANewOverdueTaskIfThereIsNoOverdueTaskAddedOnOverdueTasksPage() {
        overduePage = OverduePage.initMyTasksOverduePage();
        overduePage.createANewOverdueTaskIfThereIsNoOverdueTaskAdded();
    }

    @When("^I create a new Daily Task if there is no Daily Task assigned to \"(.*)\" added on Daily Tasks Page$")
    public void iCreateANewDailyTaskIfThereIsNoDailyTaskAssignedToAddedOnDailyTasksPage(String user) {
        dailyViewPage = DailyViewPage.initMyTasksDailyViewPage();
        dailyViewPage.createANewDailyTaskIfThereIsNoDailyTaskAssignedToUserAdded(user);
    }

    @When("^I create a new Overdue Task if there is no Overdue Task assigned to \"(.*)\" added on Overdue Tasks Page$")
    public void iCreateANewOverdueTaskIfThereIsNoOverdueTaskAssignedToAddedOnOverdueTasksPage(String user) {
        overduePage = OverduePage.initMyTasksOverduePage();
        overduePage.createANewOverdueTaskIfThereIsNoOverdueTaskAssignedToUserAdded(user);
    }

    @When("I access first not locked Task assigned to {string} by clicking Task description on Daily Tasks Page")
    public void iAccessFirstNotLockedTaskAssignedToByClickingTaskDescriptionOnDailyTasksPage(String user) {
        dailyViewPage = DailyViewPage.initMyTasksDailyViewPage();
        dailyViewPage.accessFirstNotLockedTaskAssignedToUser(user);
    }

    @When("I access first not locked Overdue Task assigned to {string} by clicking Task description on "
            + "Overdue Tasks Page")
    public void iAccessFirstNotLockedOverdueTaskAssignedToByClickingTaskDescriptionOnOverdueTasksPage(String user) {
        overduePage = OverduePage.initMyTasksOverduePage();
        overduePage.accessFirstNotLockedOverdueTaskAssignedToUser(user);
    }

    @When("I access first not locked Weekly Task by clicking Task description on Weekly Tasks Page")
    public void iAccessFirstNotLockedWeeklyTaskByClickingTaskDescriptionOnWeeklyTasksPage() {
        weeklyViewPage = WeeklyViewPage.initMyTasksWeeklyViewPage();
        weeklyViewPage.accessFirstNotLockedTask();
    }

    @When("I get task description from Task Details on Daily Task Page")
    public void iGetTaskDescriptionFromTaskDetailsOnDailyTaskPage() {
        dailyViewPage = DailyViewPage.initMyTasksDailyViewPage();
        dailyViewPage.getTaskDescriptionFromTaskDetails();
    }

    @When("I get task description from Task Details on Weekly Tasks Page")
    public void iGetTaskDescriptionFromTaskDetailsOnWeeklyTasksPage() {
        weeklyViewPage = WeeklyViewPage.initMyTasksWeeklyViewPage();
        weeklyViewPage.getTaskDescriptionFromTaskDetails();
    }

    @When("I get task description from Task Details on Overdue Tasks Page")
    public void iGetTaskDescriptionFromTaskDetailsOnOverdueTasksPage() {
        overduePage = OverduePage.initMyTasksOverduePage();
        overduePage.getTaskDescriptionFromTaskDetails();
    }

    @When("I delete Task on Daily Task Page")
    public void iDeleteTaskOnDailyTaskPage() {
        dailyViewPage = DailyViewPage.initMyTasksDailyViewPage();
        dailyViewPage.clickDeleteButton();
    }

    @When("I delete Task on Weekly Task Page")
    public void iDeleteTaskOnWeeklyTaskPage() {
        weeklyViewPage = WeeklyViewPage.initMyTasksWeeklyViewPage();
        weeklyViewPage.clickDeleteButton();
    }

    @When("I delete Task on Overdue Task Page")
    public void iDeleteTaskOnOverdueTaskPage() {
        overduePage = OverduePage.initMyTasksOverduePage();
        overduePage.clickDeleteButton();
    }

    @Then("I assert that remembered Task is present on Daily Tasks Page")
    public void iAssertThatRememberedTaskIsPresentOnDailyTasksPage() throws InterruptedException {
        dailyViewPage = DailyViewPage.initMyTasksDailyViewPage();
        assertThat(dailyViewPage.isRememberedTaskPresent()).isTrue();
    }

    @Then("I assert that remembered Weekly Task is present on Weekly Tasks Page")
    public void iAssertThatRememberedWeeklyTaskIsPresentOnWeeklyTasksPage() throws InterruptedException {
        weeklyViewPage = WeeklyViewPage.initMyTasksWeeklyViewPage();
        assertThat(weeklyViewPage.isRememberedTaskPresent()).isTrue();
    }

    @Then("I assert that remembered Overdue Task is present on Overdue Tasks Page")
    public void iAssertThatRememberedOverdueTaskIsPresentOnOverdueTasksPage() throws InterruptedException {
        overduePage = OverduePage.initMyTasksOverduePage();
        assertThat(overduePage.isRememberedTaskPresent()).isTrue();
    }

    @Then("I assert that remembered Task is present on Delegated Task Daily Page")
    public void iAssertThatRememberedTaskIsPresentOnDelegatedTaskDailyPage() {
        delegatedDailyViewPage = DelegatedDailyViewPage.initMyDelegatedTasksDelegatedDailyViewPage();
        assertThat(delegatedDailyViewPage.isRememberedTaskPresent()).isTrue();
    }

    @Then("I assert that remembered Weekly Task is present on Delegated Task Weekly Page")
    public void iAssertThatRememberedWeeklyTaskIsPresentOnDelegatedTaskWeeklyPage() {
        delegatedWeeklyViewPage = DelegatedWeeklyViewPage.initMyDelegatedTasksWeeklyViewPage();
        assertThat(delegatedWeeklyViewPage.isRememberedTaskPresent()).isTrue();
    }

    @Then("I assert that remembered Task is present on Delegated Task Overdue Page")
    public void iAssertThatRememberedTaskIsPresentOnDelegatedTaskOverduePage() {
        delegatedOverduePage = DelegatedOverduePage.initMyDelegatedTasksOverduePage();
        assertThat(delegatedOverduePage.isRememberedTaskPresent()).isTrue();
    }
}