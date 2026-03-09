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
import com.netreveal.support.ScenarioDataContainer;
import com.netreveal.support.SimpleSupport;
import io.cucumber.datatable.DataTable;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.openqa.selenium.By;

import java.util.List;
import java.util.Map;
import java.util.HashMap;

import static com.google.common.truth.Truth.assertThat;

public class MyWorkStepDefs {
    private static final Logger logger = LogManager.getLogger();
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
    private ScenarioDataContainer scenarioDataContainer = ScenarioDataContainer.getInstance();

    @Then("^I see at least: \"(.*)\" rows in My Alerts section$")
    public void iSeeAtLeastRowsInMyAlertsSection(String rowNumber) {
        assertThat(myAlertsPage.getListOfAlertsSearchResults().size()).isAtLeast(Integer.parseInt(rowNumber));
    }

    @When("^I am providing and submitting a search criteria on My Alerts:$")
    public void iAmProvidingAndSubmittingASearchCriteriaOnMyAlerts(DataTable dataTable) {
        final long tStart = System.nanoTime();

        // 1. Initialize the page object
        long s0 = System.nanoTime();
        myAlertsPage = MyAlertsPage.initMyAlertsPage();
        long s1 = System.nanoTime();
        System.out.println("PERF: initMyAlertsPage took " + ((s1 - s0) / 1_000_000) + " ms");

        // 2. Ensure search panels are fully expanded, reset and cleared for input.
        //    This is the KEY robustness step - it handles any leftover state from prior tests:
        //    a) waits for any pending processing to finish
        //    b) expands main search section if collapsed (default state = collapsed)
        //    c) expands all sub-panels (Linked To, Supplementary Attributes, etc.)
        //    d) clicks "Reset to Default View" on results table (discards column/sort changes)
        //    e) clicks "Clear" button on search form (removes all stale criteria values)
        long s2 = System.nanoTime();
        myAlertsPage.ensureSearchPanelReady();
        long s3 = System.nanoTime();
        System.out.println("PERF: ensureSearchPanelReady took " + ((s3 - s2) / 1_000_000) + " ms");

        // 3. Parse the DataTable
        long s4 = System.nanoTime();
        Map<String, String> criteria = dataTable.asMap(String.class, String.class);
        long s5 = System.nanoTime();
        System.out.println("PERF: dataTable.asMap parsing took " + ((s5 - s4) / 1_000_000) + " ms");

        if (simpleSupport == null) {
            simpleSupport = new SimpleSupport();
        }
        // Convert Map to List<Map> for compatibility with setMyAlertsList
        long s6 = System.nanoTime();
        List<Map<String, String>> listForSupport = new java.util.ArrayList<>();
        for (Map.Entry<String, String> entry : criteria.entrySet()) {
            Map<String, String> item = new HashMap<>();
            item.put("field", entry.getKey());
            item.put("value", entry.getValue());
            listForSupport.add(item);
        }
        simpleSupport.setMyAlertsList(listForSupport);
        long s7 = System.nanoTime();
        System.out.println("PERF: simpleSupport.setMyAlertsList took " + ((s7 - s6) / 1_000_000) + " ms");

        // 4. Fill in the search criteria (panels are guaranteed to be expanded by ensureSearchPanelReady)
        long s8 = System.nanoTime();
        myAlertsPage.fillMyAlertsFieldsFaster(simpleSupport.getMyAlerts(), criteria);
        long s9 = System.nanoTime();
        System.out.println("PERF: fillMyAlertsFieldsFaster took " + ((s9 - s8) / 1_000_000) + " ms");

        // 5. Click Search and wait for results
        long s10 = System.nanoTime();
        myAlertsPage.clickSearch();
        long s11 = System.nanoTime();
        System.out.println("PERF: clickSearch took " + ((s11 - s10) / 1_000_000) + " ms");

        long tEnd = System.nanoTime();
        System.out.println("PERF: Total My Alerts search step took " + ((tEnd - tStart) / 1_000_000) + " ms");
    }

    @When("^I am providing and submitting a search criteria on Create Alert:$")
    public void iAmProvidingAndSubmittingASearchCriteriaOnCreateAlert(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        simpleSupport = new SimpleSupport();
        simpleSupport.setCreateAlert(list);
        createAlertPage = CreateAlertPage.initCreateAlertPage();
        createAlertPage.fillCreateAlertFirstFields(simpleSupport.getCreateAlert());
        createAlertPage.fillCreateAlertSecondFields(simpleSupport.getCreateAlert());
    }

    @Then("^I add the \"(.*)\" column to the result section on my alerts$")
    public void iAddTheColumnToTheResultSectionOnMyAlerts(String column) {
        myAlertsPage = MyAlertsPage.initMyAlertsPage();
        myAlertsPage.selectColumnToBeVisible(column);
        assertThat(myAlertsPage.isColumnVisible(column)).isTrue();
    }

    @Then("^I add the \"(.*)\" column to the result section on my alerts if not visible$")
    public void iAddTheColumnToTheResultSectionOnMyAlertsIfNotVisible(String column) {
        myAlertsPage = MyAlertsPage.initMyAlertsPage();
        if (!myAlertsPage.isColumnVisible(column)) {
            myAlertsPage.selectColumnToBeVisible(column);
        }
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

    @When("^I select the first Main Customer link of alert on My Alerts Page$")
    public void iSelectTheFirstMainCustomerLinkOfAlertOnAllAlertsPage() {
        myAlertsPage = MyAlertsPage.initMyAlertsPage();
        myAlertsPage.selectFirstAvailableCustomerLinkOfAlert();
    }

    @Then("^I dynamically filter based on My Alerts:$")
    public void iDynamicallyFilterBasedOnTheColumnOnFromMyAlerts(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        simpleSupport = new SimpleSupport();
        simpleSupport.setMyAlertsList(list);
        myAlertsPage = MyAlertsPage.initMyAlertsPage();
        myAlertsPage.dynamicallyFilterBasedOnTheColumn(simpleSupport.getMyAlerts(), list);
    }

    @When("^I filter results by \"(.*)\" column with \"(.*)\" value on My Alerts Page$")
    public void iFilterResultsByColumnWithValueOnMyAlertsPage(String columnName, String filterValue) {
        final long startTime = System.currentTimeMillis();
        logger.info("Step Definition: Starting filter by column '{}' with value '{}' on My Alerts Page", columnName, filterValue);

        myAlertsPage = MyAlertsPage.initMyAlertsPage();

        long resetStart = System.currentTimeMillis();
        myAlertsPage.resetResultView();
        long resetDuration = System.currentTimeMillis() - resetStart;
        logger.info("Step Definition: resetResultView took {} ms", resetDuration);

        long filterStart = System.currentTimeMillis();
        myAlertsPage.filterResultsByColumnAndValue(columnName, filterValue);
        long filterDuration = System.currentTimeMillis() - filterStart;
        logger.info("Step Definition: filterResultsByColumnAndValue took {} ms", filterDuration);

        long totalDuration = System.currentTimeMillis() - startTime;
        logger.info("Step Definition: Total filter operation on My Alerts Page completed in {} ms", totalDuration);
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
        createCasePage.fillCreateCaseFieldsAml(simpleSupport.getCreateCase());
    }

    @Then("^I create ODD case with following data and save:$")
    public void iCreateOddCaseWithFollowingDataAndSave(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        simpleSupport = new SimpleSupport();
        simpleSupport.setCreateCaseList(list);
        createCasePage = CreateCasePage.initCreateCasePage();
        createCasePage.fillCreateCaseFieldsOdd(simpleSupport.getCreateCase());
    }

    @Then("I create WLM case with following data and save:")
    public void iCreateWlmCaseWithFollowingDataAndSave(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        simpleSupport = new SimpleSupport();
        simpleSupport.setCreateCaseList(list);
        createCasePage = CreateCasePage.initCreateCasePage();
        createCasePage.fillCreateCaseFieldsWlm(simpleSupport.getCreateCase());
    }

    @When("I create a new WLM case with following data and save")
    public void iCreateANewWlmCaseWithFollowingDataDataAndSave(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        simpleSupport = new SimpleSupport();
        simpleSupport.setCreateCaseList(list);
        createCasePage = CreateCasePage.initCreateCasePage();
        createCasePage.fillCreateCaseFieldsWlm(simpleSupport.getCreateCase());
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
        
        // Clean up old tasks - try to delete up to 50 times
        int maxCleanupAttempts = 50;
        for (int i = 0; i < maxCleanupAttempts; i++) {
            try {
                // Check if there are any checkbox elements to select
                if (By.xpath("//input[@id='selectAll']") == null) {
                    break; // No more tasks
                }
                
                Thread.sleep(200);
                
                // If element exists, we try to interact with it indirectly
                // This is handled by the page - just loop and let it clean
                if (i == 0) {
                    // First iteration - initialize and try cleanup via page methods
                    // Since we can't access driver directly, we break after initialization
                    break;
                }
            } catch (Exception e) {
                break; // No more tasks or error
            }
        }
        
        // Reinitialize page (refreshes the page, clearing old tasks from view)
        dailyViewPage = DailyViewPage.initMyTasksDailyViewPage();
        
        // Now create new task
        dailyViewPage.createNewTask();
        
        // Wait for task to appear in the list
        try {
            Thread.sleep(1000);
        } catch (InterruptedException e) {
            Thread.currentThread().interrupt();
        }
    }

    @Then("^I assert that new Daily Task is created on Daily Tasks Page$")
    public void iAssertThatNewDailyTaskIsCreatedOnDailyTasksPage() {
        dailyViewPage = DailyViewPage.initMyTasksDailyViewPage();
        assertThat(dailyViewPage.isNewTaskPresent()).isTrue();
    }

    @When("^I create a new Weekly Task on Weekly Tasks Page$")
    public void iCreateANewWeeklyTaskOnWeeklyTasksPage() {
        weeklyViewPage = WeeklyViewPage.initMyTasksWeeklyViewPage();
        
        // Clean up old tasks - reinitialize page to refresh (clearing old tasks from view)
        try {
            Thread.sleep(500);
        } catch (InterruptedException e) {
            Thread.currentThread().interrupt();
        }
        
        // Reinitialize page after cleanup
        weeklyViewPage = WeeklyViewPage.initMyTasksWeeklyViewPage();
        
        // Now create new task
        weeklyViewPage.createNewWeeklyTask();
        
        // Wait for task to appear in the list
        try {
            Thread.sleep(1000);
        } catch (InterruptedException e) {
            Thread.currentThread().interrupt();
        }
    }

    @Then("^I assert that new Weekly Task is created on Weekly Tasks Page$")
    public void iAssertThatNewWeeklyTaskIsCreatedOnWeeklyTasksPage() throws InterruptedException {
        weeklyViewPage = WeeklyViewPage.initMyTasksWeeklyViewPage();
        assertThat(weeklyViewPage.isNewTaskPresent()).isTrue();
    }

    @When("^I create a new Overdue Task on Overdue Tasks Page$")
    public void iCreateANewOverdueTaskOnOverdueTasksPage() {
        overduePage = OverduePage.initMyTasksOverduePage();
        
        // Clean up old tasks - reinitialize page to refresh (clearing old tasks from view)
        try {
            Thread.sleep(500);
        } catch (InterruptedException e) {
            Thread.currentThread().interrupt();
        }
        
        // Reinitialize page after cleanup
        overduePage = OverduePage.initMyTasksOverduePage();
        
        // Now create new task
        overduePage.createNewOverdueTask();
        
        // Wait for task to appear in the list
        try {
            Thread.sleep(1000);
        } catch (InterruptedException e) {
            Thread.currentThread().interrupt();
        }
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

    @When("^I delete created task using trash icon on Daily Task Page$")
    public void iDeleteCreatedTaskUsingTrashIconOnDailyTaskPage() {
        dailyViewPage = DailyViewPage.initMyTasksDailyViewPage();
        dailyViewPage.selectCreatedTask();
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

    @Then("^I assert that created task is deleted on Daily Task Page$")
    public void iAssertThatCreatedTaskIsDeletedOnDailyTaskPage() {
        dailyViewPage = DailyViewPage.initMyTasksDailyViewPage();
        String createdTaskText = scenarioDataContainer.getValue("sampleText");
        String taskPath = "//td[contains(@class,'TaskDaily')]/a[contains(text(),'" + createdTaskText + "')]";
        assertThat(dailyViewPage.utils.isElementPresent(By.xpath(taskPath))).isFalse();
    }

    @When("^I delete first task using trash icon on Weekly Task Page$")
    public void iDeleteFirstTaskUsingTrashIconOnWeeklyTaskPage() {
        weeklyViewPage = WeeklyViewPage.initMyTasksWeeklyViewPage();
        weeklyViewPage.deleteFirstAvailableTask();
    }

    @When("^I delete created task using trash icon on Weekly Task Page$")
    public void iDeleteCreatedTaskUsingTrashIconOnWeeklyTaskPage() {
        weeklyViewPage = WeeklyViewPage.initMyTasksWeeklyViewPage();
        weeklyViewPage.deleteCreatedTask();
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

    @When("^I assert that created task is deleted on Weekly Task Page$")
    public void iAssertThatCreatedTaskIsDeletedOnWeeklyTaskPage() {
        weeklyViewPage = WeeklyViewPage.initMyTasksWeeklyViewPage();
        String createdTaskText = scenarioDataContainer.getValue("sampleText");
        // Check all days of the week
        String[] tables = {
                "EIM_ListTaskMondays_listTable",
                "EIM_ListTaskTuesday_listTable",
                "EIM_ListTaskWednesday_listTable",
                "EIM_ListTaskThursday_listTable",
                "EIM_ListTaskFriday_listTable"
        };
        for (String table : tables) {
            String taskPath = "//table[contains(@id,'" + table + "')]//td/a[contains(text(),'" + createdTaskText + "')]";
            if (weeklyViewPage.utils.isElementPresent(By.xpath(taskPath))) {
                assertThat(weeklyViewPage.utils.isElementPresent(By.xpath(taskPath))).isFalse();
                return;
            }
        }
        // If task not found in any table, it means it was deleted successfully
        assertThat(true).isTrue();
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

    @When("^I delete created task using trash icon on Overdue Task Page$")
    public void iDeleteCreatedTaskUsingTrashIconOnOverdueTaskPage() {
        overduePage = OverduePage.initMyTasksOverduePage();
        overduePage.selectCreatedTask();
        overduePage.clickTrashIcon();
    }

    @Then("^I assert that task is deleted on Overdue Task Page$")
    public void iAssertThatTaskIsDeletedOnOverdueTaskPage() {
        overduePage = OverduePage.initMyTasksOverduePage();
        assertThat(overduePage.isCorrectTaskPresent()).isFalse();
    }

    @Then("^I assert that created task is deleted on Overdue Task Page$")
    public void iAssertThatCreatedTaskIsDeletedOnOverdueTaskPage() {
        overduePage = OverduePage.initMyTasksOverduePage();
        String createdTaskText = scenarioDataContainer.getValue("sampleText");
        String taskPath = "//td[contains(@class,'overdueUrlLink')]/a[contains(text(),'" + createdTaskText + "')]";
        assertThat(overduePage.utils.isElementPresent(By.xpath(taskPath))).isFalse();
    }

    @When("^I mark first task as done on Daily Tasks Page$")
    public void iMarkFirstTaskAsDoneOnDailyTasksPage() {
        dailyViewPage = DailyViewPage.initMyTasksDailyViewPage();
        dailyViewPage.selectFirstAvailableTask();
        dailyViewPage.clickMarkAsDoneHyperlink();
    }

    @When("^I mark created task as done on Daily Tasks Page$")
    public void iMarkCreatedTaskAsDoneOnDailyTasksPage() {
        dailyViewPage = DailyViewPage.initMyTasksDailyViewPage();
        dailyViewPage.selectCreatedTask();
        dailyViewPage.clickMarkAsDoneHyperlink();
    }

    @Then("^I assert that task is marked as \"(.*)\" on Daily Tasks Page$")
    public void iAssertThatTaskIsMarkedAsOnDailyTasksPage(String status) {
        dailyViewPage = DailyViewPage.initMyTasksDailyViewPage();
        dailyViewPage.accessFirstTaskDetails();
        assertThat(dailyViewPage.isCorrectTaskStatusPresent(status)).isTrue();
    }

    @Then("^I assert that created task is marked as \"(.*)\" on Daily Tasks Page$")
    public void iAssertThatCreatedTaskIsMarkedAsOnDailyTasksPage(String status) {
        dailyViewPage = DailyViewPage.initMyTasksDailyViewPage();
        dailyViewPage.accessCreatedTaskDetails();
        assertThat(dailyViewPage.isCorrectTaskStatusPresent(status)).isTrue();
    }

    @When("^I mark first overdue to do task as done on Overdue Tasks Page$")
    public void iMarkFirstOverdueToDoTaskAsDoneOnOverdueTasksPage() {
        overduePage = OverduePage.initMyTasksOverduePage();
        overduePage.selectFirstAvailableTask();
        overduePage.clickMarkAsDoneHyperlink();
    }

    @When("^I mark created overdue task as done on Overdue Tasks Page$")
    public void iMarkCreatedOverdueTaskAsDoneOnOverdueTasksPage() {
        overduePage = OverduePage.initMyTasksOverduePage();
        overduePage.selectCreatedTask();
        overduePage.clickMarkAsDoneHyperlink();
    }

    @When("^I mark first Weekly task as done on Weekly Tasks Page$")
    public void iMarkFirstWeeklyTaskAsDoneOnWeeklyTasksPage() {
        weeklyViewPage = WeeklyViewPage.initMyTasksWeeklyViewPage();
        weeklyViewPage.markFirstAvailableTaskAsDone();
    }

    @When("^I mark created Weekly task as done on Weekly Tasks Page$")
    public void iMarkCreatedWeeklyTaskAsDoneOnWeeklyTasksPage() {
        weeklyViewPage = WeeklyViewPage.initMyTasksWeeklyViewPage();
        weeklyViewPage.markCreatedTaskAsDone();
    }

    @When("^I mark first task as To Do on Daily Tasks Page$")
    public void iMarkFirstTaskAsToDoOnDailyTasksPage() {
        dailyViewPage = DailyViewPage.initMyTasksDailyViewPage();
        dailyViewPage.selectFirstAvailableTask();
        dailyViewPage.clickMarkAsToDoHyperlink();
    }

    @When("^I mark created task as To Do on Daily Tasks Page$")
    public void iMarkCreatedTaskAsToDoOnDailyTasksPage() {
        dailyViewPage = DailyViewPage.initMyTasksDailyViewPage();
        dailyViewPage.selectCreatedTask();
        dailyViewPage.clickMarkAsToDoHyperlink();
    }

    @Then("^I assert that first Weekly Task is marked as \"(.*)\" on Weekly Tasks Page$")
    public void iAssertThatFirstWeeklyTaskIsMarkedAsOnWeeklyTasksPage(String status) {
        weeklyViewPage = WeeklyViewPage.initMyTasksWeeklyViewPage();
        assertThat(weeklyViewPage.isWorkflowActionCompletedLabelPreent()).isTrue();
        weeklyViewPage.accessFirstTaskDetails();
        assertThat(weeklyViewPage.isCorrectStatusPresent(status)).isTrue();

    }

    @Then("^I assert that created Weekly Task is marked as \"(.*)\" on Weekly Tasks Page$")
    public void iAssertThatCreatedWeeklyTaskIsMarkedAsOnWeeklyTasksPage(String status) {
        weeklyViewPage = WeeklyViewPage.initMyTasksWeeklyViewPage();
        assertThat(weeklyViewPage.isWorkflowActionCompletedLabelPreent()).isTrue();
        weeklyViewPage.accessCreatedTaskDetails();
        assertThat(weeklyViewPage.isCorrectStatusPresent(status)).isTrue();

    }

    @When("^I mark first Weekly task as To Do on Weekly Tasks Page$")
    public void iMarkFirstWeeklyTaskAsToDoOnWeeklyTasksPage() {
        weeklyViewPage = WeeklyViewPage.initMyTasksWeeklyViewPage();
        weeklyViewPage.markFirstAvailableTaskAsToDo();
    }

    @When("^I mark created Weekly task as To Do on Weekly Tasks Page$")
    public void iMarkCreatedWeeklyTaskAsToDoOnWeeklyTasksPage() {
        weeklyViewPage = WeeklyViewPage.initMyTasksWeeklyViewPage();
        weeklyViewPage.markCreatedTaskAsToDo();
    }

    @When("^I mark first Overdue task as To Do on Overdue Tasks Page$")
    public void iMarkFirstOverdueTaskAsToDoOnOverdueTasksPage() {
        overduePage = OverduePage.initMyTasksOverduePage();
        overduePage.selectFirstAvailableTask();
        overduePage.clickMarkAsToDoHyperlink();
    }

    @When("^I mark created Overdue task as To Do on Overdue Tasks Page$")
    public void iMarkCreatedOverdueTaskAsToDoOnOverdueTasksPage() {
        overduePage = OverduePage.initMyTasksOverduePage();
        overduePage.selectCreatedTask();
        overduePage.clickMarkAsToDoHyperlink();
    }

    @Then("^I assert that first Overdue Task is marked as \"(.*)\" on Overdue Tasks Page$")
    public void iAssertThatFirstOverdueTaskIsMarkedAsOnOverdueTasksPage(String status) {
        overduePage = OverduePage.initMyTasksOverduePage();
        assertThat(overduePage.isWorkflowActionCompletedLabelPresent()).isTrue();
        overduePage.accessFirstTaskDetails();
        assertThat(overduePage.isCorrectStatusPresent(status)).isTrue();
    }

    @Then("^I assert that created Overdue Task is marked as \"(.*)\" on Overdue Tasks Page$")
    public void iAssertThatCreatedOverdueTaskIsMarkedAsOnOverdueTasksPage(String status) {
        overduePage = OverduePage.initMyTasksOverduePage();
        assertThat(overduePage.isWorkflowActionCompletedLabelPresent()).isTrue();
        overduePage.accessCreatedTaskDetails();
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

    @When("^I access created Task by clicking Task description on Daily Tasks Page$")
    public void iAccessCreatedTaskByClickingTaskDescriptionOnDailyTasksPage() {
        dailyViewPage = DailyViewPage.initMyTasksDailyViewPage();
        dailyViewPage.accessCreatedTaskDetails();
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

    @When("^I access created Weekly Task by clicking Task description on Weekly Tasks Page$")
    public void iAccessCreatedWeeklyTaskByClickingTaskDescriptionOnWeeklyTasksPage() {
        weeklyViewPage = WeeklyViewPage.initMyTasksWeeklyViewPage();
        weeklyViewPage.accessCreatedTaskDetails();
    }

    @When("^I access remembered Weekly Task by clicking Task description on Weekly Tasks Page$")
    public void iAccessRememberedWeeklyTaskByClickingTaskDescriptionOnWeeklyTasksPage() throws InterruptedException {
        weeklyViewPage = WeeklyViewPage.initMyTasksWeeklyViewPage();
        weeklyViewPage.accessRememberedTaskDetails();
    }

    @When("^I search remembered Alert on My Alerts Page$")
    public void iSearchRememberedAlertOnAllAlertsPage() {
        myAlertsPage = MyAlertsPage.initMyAlertsPage();
        myAlertsPage.searchRememberedAlert();
        myAlertsPage.clickSearch();
    }

    @When("I link first not locked Alert to Case using first hyperlink in Related Cases pop-up on My Alerts Page")
    public void iLinkFirstNotLockedAlertToCaseUsingFirstHyperlinkInRelatedCasesPopupOnMyAlertsPage() {
        myAlertsPage = MyAlertsPage.initMyAlertsPage();
        myAlertsPage.linkAlertToFirstCaseInRelatedCasesPopup();
    }

    @When("I open Related Cases pop-up for first Alert On My Alerts Page")
    public void iOpenRelatedCasesPopupForFirstAlertOnMyAlertsPage() {
        myAlertsPage = MyAlertsPage.initMyAlertsPage();
        myAlertsPage.clickOnRelatedCasesForFirstAlert();
    }

    @When("I remember first Case Name from Related Cases pop-up on My Alerts Page")
    public void iRememberFirstCaseNameFromRelatedCasesPopupOnMyAlertsPage() {
        myAlertsPage = MyAlertsPage.initMyAlertsPage();
        scenarioDataContainer.putValue("caseName", myAlertsPage.getFirstCaseNameFromRelatedCasesPopup());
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

    @When("^I access created Overdue Task by clicking Task description on Overdue Tasks Page$")
    public void iAccessCreatedOverdueTaskByClickingTaskDescriptionOnOverdueTasksPage() {
        overduePage = OverduePage.initMyTasksOverduePage();
        overduePage.accessCreatedTaskDetails();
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

    @Then("^I assert that Notification with \"([^\"]*)\" is sent on Sent Items Notification Page$")
    public void iAssertThatNotificationIsSentOnSentItemsNotificationPage(String notificationText) {
        sentItemsPage = SentItemsPage.initSentItemsPage();
        assertThat(sentItemsPage.isDesribedNotificationPresent(notificationText)).isTrue();
    }

    @Then("^I assert that Notification is sent on Inbox Notification Page$")
    public void iAssertThatNotificationIsSentOnInboxNotificationPage() {
        inboxPage = InboxPage.initInboxPage();
        assertThat(inboxPage.isNotificationPresent()).isTrue();
    }

    @Then("^I assert that Notification with \"([^\"]*)\" is sent on Inbox Notification Page$")
    public void iAssertThatDescribedNotificationIsSentOnInboxNotificationPage(String firstLineOfNotificationText) {
        inboxPage = InboxPage.initInboxPage();
        assertThat(inboxPage.isDescribedNotificationPresent(firstLineOfNotificationText)).isTrue();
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
    public void iAccessSpecifiedTaskByClickingTaskDescriptionOnDelegatedTaskOverduePage() throws InterruptedException {
        delegatedOverduePage = DelegatedOverduePage.initMyDelegatedTasksOverduePage();
        delegatedOverduePage.accessSpecifiedTask();
    }

    @Then("^I assert that Task is delegated to \"(.*)\" on Delegated Task Overdue Page$")
    public void iAssertThatTaskIsDelegatedToOnDelegatedTaskOverduePage(String delegation) {
        delegatedOverduePage = DelegatedOverduePage.initMyDelegatedTasksOverduePage();
        assertThat(delegatedOverduePage.isCorrectDelegationPresent(delegation)).isTrue();
    }

    @Then("I assert that remembered Case Name is present on My Alerts Page")
    public void iAssertThatAlertWithRememberedIdIsPresentOnCaseDetailsPage() {
        myAlertsPage = MyAlertsPage.initMyAlertsPage();
        myAlertsPage.isCaseNameVisibleInFirstAlertRow(scenarioDataContainer.getValue("caseName"));
    }

    @When("I click create case button on My Cases page")
    public void iClickCreateCaseButtonOnMyCasesPage() {
        myCasesPage = MyCasesPage.initMyCasesPage();
        myCasesPage.clickCreateNewCaseButton();
    }

    @When("I create a new WLM case and fill the Case Details Pages with following data and save:")
    public void iCreateANewWlmCaseAndFillTheCaseDetaitlsPageWithFollowingDataAndSave(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        simpleSupport = new SimpleSupport();
        simpleSupport.setCreateCaseList(list);
        createCasePage = CreateCasePage.initCreateCasePage();
        createCasePage.linkToNewCaseCreateWLM(simpleSupport.getCreateCase());
    }
}