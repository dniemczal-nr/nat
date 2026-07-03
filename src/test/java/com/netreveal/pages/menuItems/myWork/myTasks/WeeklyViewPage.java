package com.netreveal.pages.menuItems.myWork.myTasks;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class WeeklyViewPage extends CommonNetRevealPage<WeeklyViewPage> {

    // Day section names as they appear in HTML IDs (Monday is special - has 's')
    private static final String[] DAY_SECTIONS = {
            "Mondays", "Tuesday", "Wednesday", "Thursday", "Friday"
    };

    public static WeeklyViewPage initMyTasksWeeklyViewPage() {
        return new WeeklyViewPage().get();
    }

    @FindBy(xpath = "//span[contains(@id,'Save')]")
    private WebElement saveButton;

    @FindBy(xpath = "//textarea[contains(@id,'TaskDescription')]")
    private WebElement descriptionField;

    @FindBy(xpath = "(//table[contains(@id,'EIM_ListTaskMondays_listTable')]/tbody//label)[1]")
    private WebElement firstMondayTask;

    @FindBy(xpath = "(//table[contains(@id,'EIM_ListTaskTuesday_listTable')]/tbody//label)[1]")
    private WebElement firstTuesdayTask;

    @FindBy(xpath = "(//table[contains(@id,'EIM_ListTaskWednesday_listTable')]/tbody//label)[1]")
    private WebElement firstWednesdayTask;

    @FindBy(xpath = "(//table[contains(@id,'EIM_ListTaskThursday_listTable')]/tbody//label)[1]")
    private WebElement firstThursdayTask;

    @FindBy(xpath = "(//table[contains(@id,'EIM_ListTaskFriday_listTable')]/tbody//label)[1]")
    private WebElement firstFridayTask;

    @FindBy(xpath = "//a[contains(@id,'EIM_ListTaskMondaysEIM_CaseTask_delete')]")
    private WebElement mondayTrash;

    @FindBy(xpath = "//a[contains(@id,'EIM_ListTaskTuesdayEIM_CaseTask_delete')]")
    private WebElement tuesdayTrash;

    @FindBy(xpath = "//a[contains(@id,'EIM_ListTaskWednesdayEIM_CaseTask_delete')]")
    private WebElement wednesdayTrash;

    @FindBy(xpath = "//a[contains(@id,'EIM_ListTaskThursdayEIM_CaseTask_delete')]")
    private WebElement thursdayTrash;

    @FindBy(xpath = "//a[contains(@id,'EIM_ListTaskFridayEIM_CaseTask_delete')]")
    private WebElement fridayTrash;

    @FindBy(
            xpath = "(//table[contains(@id,'EIM_ListTaskMondays_listTable')]"
                    + "//td[contains(@class,'urlLink')]/a)[1]")
    private WebElement firstMondayTaskDescription;

    @FindBy(
            xpath = "(//table[contains(@id,'EIM_ListTaskTuesday_listTable')]"
                    + "//td[contains(@class,'urlLink')]/a)[1]")
    private WebElement firstTuesdayTaskDescription;

    @FindBy(
            xpath = "(//table[contains(@id,'EIM_ListTaskWednesday_listTable')]"
                    + "//td[contains(@class,'urlLink')]/a)[1]")
    private WebElement firstWednesdayTaskDescription;

    @FindBy(
            xpath = "(//table[contains(@id,'EIM_ListTaskThursday_listTable')]"
                    + "//td[contains(@class,'urlLink')]/a)[1]")
    private WebElement firstThursdayTaskDescription;

    @FindBy(
            xpath = "(//table[contains(@id,'EIM_ListTaskFriday_listTable')]"
                    + "//td[contains(@class,'urlLink')]/a)[1]")
    private WebElement firstFridayTaskDescription;

    @FindBy(xpath = "//a[contains(@id,'EIM_ListTaskMondaysEIM_CaseTask_Done')]")
    private WebElement mondayMarkAsDoneHyperlink;

    @FindBy(xpath = "//a[contains(@id,'EIM_ListTaskTuesdayEIM_CaseTask_Done')]")
    private WebElement tuesdayMarkAsDoneHyperlink;

    @FindBy(xpath = "//a[contains(@id,'EIM_ListTaskWednesdayEIM_CaseTask_Done')]")
    private WebElement wednesdayMarkAsDoneHyperlink;

    @FindBy(xpath = "//a[contains(@id,'EIM_ListTaskThursdayEIM_CaseTask_Done')]")
    private WebElement thursdayMarkAsDoneHyperlink;

    @FindBy(xpath = "//a[contains(@id,'EIM_ListTaskFridayEIM_CaseTask_Done')]")
    private WebElement fridayMarkAsDoneHyperlink;

    @FindBy(xpath = "//a[contains(@id,'EIM_ListTaskMondaysEIM_CaseTask_ToDo')]")
    private WebElement mondayMarkAsToDoHyperlink;

    @FindBy(xpath = "//a[contains(@id,'EIM_ListTaskTuesdayEIM_CaseTask_ToDo')]")
    private WebElement tuesdayMarkAsToDoHyperlink;

    @FindBy(xpath = "//a[contains(@id,'EIM_ListTaskWednesdayEIM_CaseTask_ToDo')]")
    private WebElement wednesdayMarkAsToDoHyperlink;

    @FindBy(xpath = "//a[contains(@id,'EIM_ListTaskThursdayEIM_CaseTask_ToDo')]")
    private WebElement thursdayMarkAsToDoHyperlink;

    @FindBy(xpath = "//a[contains(@id,'EIM_ListTaskFridayEIM_CaseTask_ToDo')]")
    private WebElement fridayMarkAsToDoHyperlink;

    @FindBy(xpath = "//div[contains(@class,'success')][contains(text(),'Workflow action completed')]"
            + "| //div[contains(@class,'success')]/p[contains(text(),'Workflow action completed')]")
    private WebElement workflowActionCompletedLabel;

    @FindBy(xpath = "//textarea[contains(@id,'EditDescription')]")
    private WebElement editableDescriptionField;

    @FindBy(xpath = "//span[contains(@id,'UpdateWeeklyTask')]")
    private WebElement updateTaskButton;

    @FindBy(xpath = "//span[contains(@id,'Delegate')]")
    private WebElement delegateToButton;

    @FindBy(xpath = "//span[contains(@id,'Search')][contains(text(),'Search')]")
    private WebElement searchButton;

    @FindBy(xpath = "//input[contains(@id,'userName')]")
    private WebElement userNameTextArea;

    @FindBy(xpath = "(//td[contains(@class,'UserNameResults')]/a)[1]")
    private WebElement userGroupResult;

    @FindBy(xpath = "//div[contains(text(),'no rows found')]")
    private WebElement noRowsFoundLabel;

    @FindBy(xpath = "//tr[contains(@id,'ListTask')]")
    private WebElement taskRecord;

    @FindBy(xpath = "//div[contains(@class,'screenCellContent')]/div[contains(@id,'ListTask')]")
    private WebElement listOfTaskSection;

    /**
     * Returns the correct section name for the given day of week.
     * Monday uses 'Mondays' (with 's'), other days use their full name without 's'.
     */
    private String getDaySectionName(java.time.DayOfWeek day) {
        switch (day) {
            case MONDAY:    return "Mondays";
            case TUESDAY:   return "Tuesday";
            case WEDNESDAY: return "Wednesday";
            case THURSDAY:  return "Thursday";
            case FRIDAY:    return "Friday";
            default:        return "Mondays"; // weekend fallback: use Monday section
        }
    }

    public void createNewWeeklyTask() {
        java.time.DayOfWeek todayDay = java.time.LocalDate.now().getDayOfWeek();
        String sectionName = getDaySectionName(todayDay);
        // Button id contains section name, e.g. EIM_ListTaskMondaysEIM_TaskCreateNewMonday3
        String newTaskButtonXPath = "//a[contains(@id,'EIM_ListTask"
                + sectionName + "EIM_TaskCreateNew')]";
        waits.waitForElementToBeClickableAndClick(By.xpath(newTaskButtonXPath));
        // Prefix with '00' so the task sorts to the very top when the list is ordered ascending by
        // Description (digits sort before letters), making it appear on the first page.
        String randomCode = "00" + generateRandomCode(5);
        descriptionField.sendKeys(randomCode);
        scenarioDataContainer.putValue("sampleText", randomCode);
        waits.waitForElementToBeClickableAndClick(saveButton);
    }

    /** Helper: generate random uppercase alphanumeric code. */
    private String generateRandomCode(int length) {
        String chars = "ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789";
        StringBuilder code = new StringBuilder();
        java.util.Random random = new java.util.Random();
        for (int i = 0; i < length; i++) {
            code.append(chars.charAt(random.nextInt(chars.length())));
        }
        return code.toString();
    }

    /**
     * Searches for the created task across all day sections and all pages.
     * Waits for 'Workflow action completed' message first.
     */
    public boolean isNewTaskPresent() throws InterruptedException {
        long startTime = System.currentTimeMillis();
        String sampleText = scenarioDataContainer.getValue("sampleText");

        System.out.println("[PERF] Weekly.isNewTaskPresent() - START");
        System.out.println("[PERF] Weekly.isNewTaskPresent() - Looking for: '" + sampleText + "'");

        // Wait for workflow action completed message (CFG-20009)
        System.out.println("[PERF] Weekly.isNewTaskPresent() - waiting for workflow message...");
        try {
            final String workflowXPath = "//div[contains(@class,'success')]"
                    + "//p[contains(text(),'Workflow action completed')]"
                    + " | //div[contains(@class,'success')]"
                    + "[contains(text(),'Workflow action completed')]";
            waits.waitForElementVisibility(By.xpath(workflowXPath), 10);
            System.out.println("[PERF] Weekly.isNewTaskPresent() - workflow message appeared");
        } catch (Exception e) {
            System.out.println("[PERF] Weekly.isNewTaskPresent() - workflow message not found, continuing");
        }

        try {
            Thread.sleep(500);
        } catch (InterruptedException ie) {
            Thread.currentThread().interrupt();
        }

        // The task is always created in TODAY's day section (see createNewWeeklyTask), so search
        // there first. Only fall back to the other day sections if it is not found (safety net).
        java.time.DayOfWeek todayDay = java.time.LocalDate.now().getDayOfWeek();
        String todaySection = getDaySectionName(todayDay);
        System.out.println("[PERF] Weekly.isNewTaskPresent() - searching today's section first: " + todaySection);
        if (searchAcrossPagesForDay(todaySection, sampleText)) {
            long endTime = System.currentTimeMillis();
            System.out.println("[PERF] Weekly.isNewTaskPresent() - FOUND in " + todaySection
                    + ": " + (endTime - startTime) + "ms");
            return true;
        }

        // Fallback: search the remaining day sections (should rarely be needed).
        for (String day : DAY_SECTIONS) {
            if (day.equals(todaySection)) {
                continue; // already searched
            }
            System.out.println("[PERF] Weekly.isNewTaskPresent() - fallback searching in " + day);
            if (searchAcrossPagesForDay(day, sampleText)) {
                long endTime = System.currentTimeMillis();
                System.out.println("[PERF] Weekly.isNewTaskPresent() - FOUND in " + day
                        + ": " + (endTime - startTime) + "ms");
                return true;
            }
        }

        long endTime = System.currentTimeMillis();
        System.out.println("[PERF] Weekly.isNewTaskPresent() - NOT FOUND: " + (endTime - startTime) + "ms");
        System.out.println("[PERF] Weekly.isNewTaskPresent() - searched for: '" + sampleText + "'");
        return false;
    }

    /**
     * Searches for a task text on all pages of a given day section.
     * Pages use data-cspid like 'link_EIM_ListTask{day}_GoToPage{n}_id'.
     */
    private boolean searchAcrossPagesForDay(String daySection, String taskText) {
        int pageNum = 1;
        final int maxPages = 50;

        final String taskXPath = "//table[contains(@id,'EIM_ListTask" + daySection
                + "_listTable')]//td[contains(@class,'urlLink')]"
                + "/a[contains(text(),'" + taskText + "')]";

        // Fast path: sort this day's list by Description ascending so the freshly created task
        // (prefixed '00') lands on the first page. If that succeeds we are done immediately.
        if (sortByDescriptionAndCheckFirstPage(daySection, taskXPath)) {
            System.out.println("[PERF] Weekly.searchAcrossPagesForDay() - FOUND on page 1 after sort in "
                    + daySection);
            return true;
        }

        while (pageNum <= maxPages) {
            if (pageNum > 1) {
                try {
                    // data-cspid uses exact day name, e.g. link_EIM_ListTaskMondays_GoToPage2_id
                    final String pageXPath = "//a[@data-cspid='link_EIM_ListTask"
                            + daySection + "_GoToPage" + pageNum + "_id']";
                    waits.waitForElementToBeClickableAndClick(By.xpath(pageXPath));
                    // Short settle for the AJAX page swap - no long visibility timeout (that was
                    // the main cost when walking many pages).
                    Thread.sleep(250);
                } catch (Exception e) {
                    // No more pages for this day
                    System.out.println("[PERF] Weekly.searchAcrossPagesForDay() - no page "
                            + pageNum + " for " + daySection + ", last page reached");
                    break;
                }
            }

            // Check current page for the task
            if (utils.isElementPresent(By.xpath(taskXPath))) {
                System.out.println("[PERF] Weekly.searchAcrossPagesForDay() - FOUND on page "
                        + pageNum + " in " + daySection);
                return true;
            }

            pageNum++;
        }
        return false;
    }

    /**
     * Clicks the day's 'Description' column header to sort, then checks whether the task appears on
     * the first page. The header link (e.g. data-cspid='EIM_ListTaskFriday_sort1') toggles the sort
     * direction on each click, so we try up to two clicks: one of them yields ascending order, which
     * brings the '00'-prefixed task to the top / first page. Returns true if found on the first page.
     * Best-effort: if the sort header is not present, returns false and the caller falls back to
     * page-by-page walking.
     */
    private boolean sortByDescriptionAndCheckFirstPage(String daySection, String taskXPath) {
        final String sortHeaderXPath = "//a[@data-cspid='EIM_ListTask" + daySection + "_sort1']";
        if (!utils.isElementPresent(By.xpath(sortHeaderXPath))) {
            System.out.println("[PERF] Weekly.sortByDescription() - no sort header for " + daySection
                    + ", will paginate");
            return false;
        }
        for (int attempt = 1; attempt <= 2; attempt++) {
            try {
                waits.waitForElementToBeClickableAndClick(By.xpath(sortHeaderXPath));
                Thread.sleep(600); // wait for the AJAX re-sort to render
            } catch (Exception e) {
                System.out.println("[PERF] Weekly.sortByDescription() - sort click " + attempt
                        + " failed for " + daySection);
                return false;
            }
            if (utils.isElementPresent(By.xpath(taskXPath))) {
                System.out.println("[PERF] Weekly.sortByDescription() - task on first page after "
                        + attempt + " sort click(s) in " + daySection);
                return true;
            }
            // Not on the first page -> the sort was descending; click again to toggle to ascending.
        }
        return false;
    }

    /**
     * Clicks on the created task's description link to open it.
     * Searches ONLY in today's day section (not all days).
     * Waits for workflow completed message first, then searches through pages of today's day.
     */
    public void accessCreatedTaskDetails() {
        String createdTaskText = scenarioDataContainer.getValue("sampleText");
        System.out.println("[PERF] Weekly.accessCreatedTaskDetails() - looking for: '"
                + createdTaskText + "'");

        // Determine today's day section (same as in createNewWeeklyTask)
        java.time.DayOfWeek todayDay = java.time.LocalDate.now().getDayOfWeek();
        String daySection = getDaySectionName(todayDay);
        System.out.println("[PERF] Weekly.accessCreatedTaskDetails() - today is: " + daySection);

        // Wait for workflow action completed message before searching
        try {
            final String workflowXPath = "//div[contains(@class,'success')]"
                    + "//p[contains(text(),'Workflow action completed')]"
                    + " | //div[contains(@class,'success')]"
                    + "[contains(text(),'Workflow action completed')]";
            waits.waitForElementVisibility(By.xpath(workflowXPath), 15);
            System.out.println("[PERF] Weekly.accessCreatedTaskDetails() - workflow message appeared");
        } catch (Exception e) {
            System.out.println("[PERF] Weekly.accessCreatedTaskDetails() - workflow message not found, continuing");
        }

        try {
            Thread.sleep(500);
        } catch (InterruptedException ie) {
            Thread.currentThread().interrupt();
        }

        // Wait for table to be visible
        try {
            final String tableXPath = "//table[contains(@id,'EIM_ListTask" + daySection + "_listTable')]";
            waits.waitForElementVisibility(By.xpath(tableXPath), 10);
            System.out.println("[PERF] Weekly.accessCreatedTaskDetails() - table for " + daySection + " is visible");
        } catch (Exception e) {
            System.out.println("[PERF] Weekly.accessCreatedTaskDetails() - table not visible: " + e.getMessage());
        }

        // Sort today's section by Description so the '00'-prefixed task lands on the first page,
        // avoiding a slow page-by-page walk below.
        sortTodayByDescription(createdTaskText);

        // Search ONLY in today's day section, through all pages
        int pageNum = 1;
        final int maxPages = 50;

        while (pageNum <= maxPages) {
            System.out.println("[PERF] Weekly.accessCreatedTaskDetails() - checking "
                    + daySection + " page " + pageNum);

            if (pageNum > 1) {
                try {
                    final String pageXPath = "//a[@data-cspid='link_EIM_ListTask"
                            + daySection + "_GoToPage" + pageNum + "_id']";
                    System.out.println("[PERF] Weekly.accessCreatedTaskDetails() - clicking page " + pageNum);
                    waits.waitForElementToBeClickableAndClick(By.xpath(pageXPath));
                    try {
                        Thread.sleep(500); // Longer wait for page to load
                    } catch (InterruptedException ie) {
                        Thread.currentThread().interrupt();
                    }
                    // Wait for table to be visible on new page
                    try {
                        final String tableXPath = "//table[contains(@id,'EIM_ListTask" + daySection + "_listTable')]";
                        waits.waitForElementVisibility(By.xpath(tableXPath), 10);
                    } catch (Exception ex) {
                        System.out.println("[PERF] Weekly.accessCreatedTaskDetails() - warning: table not visible on page " + pageNum);
                    }
                } catch (Exception e) {
                    System.out.println("[PERF] Weekly.accessCreatedTaskDetails() - no page "
                            + pageNum + " for " + daySection + ", done");
                    break; // No more pages for this day
                }
            }

            // Search for task on current page - try multiple XPath variants
            final String taskXPath1 = "//table[contains(@id,'EIM_ListTask" + daySection
                    + "_listTable')]//td[contains(@class,'urlLink')]"
                    + "/a[contains(text(),'" + createdTaskText + "')]";
            final String taskXPath2 = "//table[contains(@id,'EIM_ListTask" + daySection
                    + "_listTable')]//a[contains(text(),'" + createdTaskText + "')]";

            if (utils.isElementPresent(By.xpath(taskXPath1))) {
                System.out.println("[PERF] Weekly.accessCreatedTaskDetails() - FOUND in "
                        + daySection + " page " + pageNum + " (variant 1), clicking...");
                waits.waitForElementToBeClickableAndClick(By.xpath(taskXPath1));
                return;
            } else if (utils.isElementPresent(By.xpath(taskXPath2))) {
                System.out.println("[PERF] Weekly.accessCreatedTaskDetails() - FOUND in "
                        + daySection + " page " + pageNum + " (variant 2), clicking...");
                waits.waitForElementToBeClickableAndClick(By.xpath(taskXPath2));
                return;
            } else {
                System.out.println("[PERF] Weekly.accessCreatedTaskDetails() - not found on "
                        + daySection + " page " + pageNum);
            }
            pageNum++;
        }
        System.out.println("[PERF] Weekly.accessCreatedTaskDetails() - Created task not found in "
                + daySection + ".");
    }

    public void deleteFirstAvailableTask() {
        if (utils.isElementPresent(firstMondayTask)) {
            waits.waitForElementToBeClickableAndClick(firstMondayTask);
            waits.waitForElementToBeClickableAndClick(mondayTrash);
        } else if (utils.isElementPresent(firstTuesdayTask)) {
            waits.waitForElementToBeClickableAndClick(firstTuesdayTask);
            waits.waitForElementToBeClickableAndClick(tuesdayTrash);
        } else if (utils.isElementPresent(firstWednesdayTask)) {
            waits.waitForElementToBeClickableAndClick(firstWednesdayTask);
            waits.waitForElementToBeClickableAndClick(wednesdayTrash);
        } else if (utils.isElementPresent(firstThursdayTask)) {
            waits.waitForElementToBeClickableAndClick(firstThursdayTask);
            waits.waitForElementToBeClickableAndClick(thursdayTrash);
        } else if (utils.isElementPresent(firstFridayTask)) {
            waits.waitForElementToBeClickableAndClick(firstFridayTask);
            waits.waitForElementToBeClickableAndClick(fridayTrash);
        } else {
            System.out.println("No task found to delete.");
        }
    }

    public void deleteCreatedTask() {
        final String taskText = scenarioDataContainer.getValue("sampleText");
        final String[] trashIds = {
                "EIM_ListTaskMondaysEIM_CaseTask_delete",
                "EIM_ListTaskTuesdayEIM_CaseTask_delete",
                "EIM_ListTaskWednesdayEIM_CaseTask_delete",
                "EIM_ListTaskThursdayEIM_CaseTask_delete",
                "EIM_ListTaskFridayEIM_CaseTask_delete"
        };
        // Sort today's section by Description so the freshly created '00' task is on the first page.
        sortTodayByDescription(taskText);
        // Search today's weekday section first (the task was created there), then the rest.
        for (int i : daySearchOrder()) {
            final String checkboxPath = "//table[contains(@id,'EIM_ListTask" + DAY_SECTIONS[i]
                    + "_listTable')]//td[contains(@class,'urlLink')]"
                    + "/a[contains(text(),'" + taskText + "')]/ancestor::tr//label";
            if (utils.isElementPresent(By.xpath(checkboxPath))) {
                waits.waitForElementToBeClickableAndClick(By.xpath(checkboxPath));
                waits.waitForElementToBeClickableAndClick(
                        By.xpath("//a[contains(@id,'" + trashIds[i] + "')]"));
                return;
            }
        }
        System.out.println("Created task not found for deletion.");
    }

    /**
     * Sorts today's weekday section by the Description column so that the freshly created task
     * (prefixed '00') moves to the first page. Best-effort - safe no-op if the sort header is absent.
     */
    private void sortTodayByDescription(String taskText) {
        final String todaySection = getDaySectionName(java.time.LocalDate.now().getDayOfWeek());
        final String taskXPath = "//table[contains(@id,'EIM_ListTask" + todaySection
                + "_listTable')]//td[contains(@class,'urlLink')]"
                + "/a[contains(text(),'" + taskText + "')]";
        sortByDescriptionAndCheckFirstPage(todaySection, taskXPath);
    }

    /**
     * Returns indexes into DAY_SECTIONS ordered so that today's weekday section is checked first,
     * followed by the remaining weekdays. Weekends fall back to the Monday section (index 0).
     */
    private java.util.List<Integer> daySearchOrder() {
        final String todaySection = getDaySectionName(java.time.LocalDate.now().getDayOfWeek());
        final java.util.List<Integer> order = new java.util.ArrayList<>();
        for (int i = 0; i < DAY_SECTIONS.length; i++) {
            if (DAY_SECTIONS[i].equals(todaySection)) {
                order.add(i);
            }
        }
        for (int i = 0; i < DAY_SECTIONS.length; i++) {
            if (!DAY_SECTIONS[i].equals(todaySection)) {
                order.add(i);
            }
        }
        return order;
    }

    public void getTaskDescriptionFromFirstAvailableTask() {
        String taskDescription;
        if (utils.isElementPresent(firstMondayTask)) {
            taskDescription = firstMondayTaskDescription.getText();
        } else if (utils.isElementPresent(firstTuesdayTask)) {
            taskDescription = firstTuesdayTaskDescription.getText();
        } else if (utils.isElementPresent(firstWednesdayTask)) {
            taskDescription = firstWednesdayTaskDescription.getText();
        } else if (utils.isElementPresent(firstThursdayTask)) {
            taskDescription = firstThursdayTaskDescription.getText();
        } else if (utils.isElementPresent(firstFridayTask)) {
            taskDescription = firstFridayTaskDescription.getText();
        } else {
            System.out.println("No task found to get description.");
            return;
        }
        scenarioDataContainer.putValue("taskDescription", taskDescription);
    }

    public boolean isCorrectTaskPresent() {
        String taskDesc = scenarioDataContainer.getValue("taskDescription");
        for (String day : DAY_SECTIONS) {
            final String path = "//table[contains(@id,'EIM_ListTask" + day
                    + "_listTable')]//td[contains(@class,'urlLink')]"
                    + "/a[contains(text(),'" + taskDesc + "')]";
            if (utils.isElementPresent(By.xpath(path))) {
                return true;
            }
        }
        return false;
    }

    public void markFirstAvailableTaskAsDone() {
        if (utils.isElementPresent(firstMondayTask)) {
            waits.waitForElementToBeClickableAndClick(firstMondayTask);
            waits.waitForElementToBeClickableAndClick(mondayMarkAsDoneHyperlink);
        } else if (utils.isElementPresent(firstTuesdayTask)) {
            waits.waitForElementToBeClickableAndClick(firstTuesdayTask);
            waits.waitForElementToBeClickableAndClick(tuesdayMarkAsDoneHyperlink);
        } else if (utils.isElementPresent(firstWednesdayTask)) {
            waits.waitForElementToBeClickableAndClick(firstWednesdayTask);
            waits.waitForElementToBeClickableAndClick(wednesdayMarkAsDoneHyperlink);
        } else if (utils.isElementPresent(firstThursdayTask)) {
            waits.waitForElementToBeClickableAndClick(firstThursdayTask);
            waits.waitForElementToBeClickableAndClick(thursdayMarkAsDoneHyperlink);
        } else if (utils.isElementPresent(firstFridayTask)) {
            waits.waitForElementToBeClickableAndClick(firstFridayTask);
            waits.waitForElementToBeClickableAndClick(fridayMarkAsDoneHyperlink);
        } else {
            System.out.println("No task found to mark as done.");
        }
    }

    public void markCreatedTaskAsDone() {
        final String createdTaskText = scenarioDataContainer.getValue("sampleText");
        System.out.println("[Weekly.markCreatedTaskAsDone] looking for task: '" + createdTaskText + "'");

        // Search order: today's weekday section first, then the remaining weekdays.
        final String todaySection = getDaySectionName(java.time.LocalDate.now().getDayOfWeek());
        final java.util.List<String> searchOrder = new java.util.ArrayList<>();
        searchOrder.add(todaySection);
        for (String day : DAY_SECTIONS) {
            if (!day.equals(todaySection)) {
                searchOrder.add(day);
            }
        }

        // Give today's table a chance to render before scanning (task was just created there).
        try {
            waits.waitForElementVisibility(
                    By.xpath("//table[contains(@id,'EIM_ListTask" + todaySection + "_listTable')]"), 15);
        } catch (Exception ignored) {
            // table may not be present yet for today; the per-section loop will handle it
        }

        // Sort today's section by Description so the '00'-prefixed task is on the first page.
        sortTodayByDescription(createdTaskText);

        for (String day : searchOrder) {
            if (markTaskAsDoneInDaySection(day, createdTaskText)) {
                System.out.println("[Weekly.markCreatedTaskAsDone] marked as done in section: " + day);
                return;
            }
        }
        throw new org.openqa.selenium.NoSuchElementException(
                "Created Weekly task not found in any weekday section: '" + createdTaskText + "'");
    }

    private boolean markTaskAsDoneInDaySection(String daySection, String taskText) {
        final String tableXPath = "//table[contains(@id,'EIM_ListTask" + daySection + "_listTable')]";
        // No table for this weekday means it has no tasks ('no rows found') - skip quickly.
        if (!utils.isElementPresent(By.xpath(tableXPath))) {
            return false;
        }

        final String rowXPath = tableXPath
                + "//td[contains(@class,'urlLink')]"
                + "/a[normalize-space(.)='" + taskText + "'"
                + " or @title='Description: " + taskText + "'"
                + " or contains(@title,'" + taskText + "')]"
                + "/ancestor::tr[1]";

        // Pagination controls for this weekday (day-scoped via the pagination form's data-cspid).
        final String activePageXPath = "//form[contains(@data-cspid,'formPagination_EIM_ListTask"
                + daySection + "')]//span[contains(@class,'currentPageNumber')]";
        final String firstPageXPath = "//a[@data-cspid='link_EIM_ListTask" + daySection + "_GoToPage1_id']";
        final String nextPageXPath = "//a[@data-cspid='link_EIM_ListTask" + daySection + "_GoToNextPage_id']";

        // Make sure we start from page 1 (a GoToPage1 link is only present when we are NOT on page 1).
        if (utils.isElementPresent(By.xpath(firstPageXPath))) {
            waits.waitForElementToBeClickableAndClick(By.xpath(firstPageXPath));
            waitForActivePage(activePageXPath, 1);
        }

        // Walk forward page by page via 'Go To Next Page' (absent on the last page),
        // so we visit exactly as many pages as exist - no wasted DOM scans.
        final int maxPages = 50;
        for (int page = 1; page <= maxPages; page++) {
            if (utils.isElementPresent(By.xpath(rowXPath))) {
                System.out.println("[Weekly.markTaskAsDoneInDaySection] found in " + daySection
                        + " on page " + page);
                return markRowAsDone(daySection, rowXPath);
            }
            if (!utils.isElementPresent(By.xpath(nextPageXPath))) {
                break; // last page reached
            }
            waits.waitForElementToBeClickableAndClick(By.xpath(nextPageXPath));
            // Wait until the next page is actually active (AJAX content swapped in) before scanning.
            waitForActivePage(activePageXPath, page + 1);
            System.out.println("[Weekly.markTaskAsDoneInDaySection] not on " + daySection
                    + " page " + page + ", advanced");
        }
        return false;
    }

    /** Best-effort wait until the day-scoped pagination indicator shows the given page number. */
    private void waitForActivePage(String activePageXPath, int pageNum) {
        try {
            waits.waitForElementVisibility(
                    By.xpath(activePageXPath + "[normalize-space(.)='" + pageNum + "']"), 10);
        } catch (Exception ignored) {
            // proceed and still attempt the row check
        }
    }


    /**
     * Ticks the checkbox of the row matched by {@code rowXPath} and clicks the given weekday
     * section's 'Mark as Done' button.
     */
    private boolean markRowAsDone(String daySection, String rowXPath) {
        final WebElement row = driver.findElement(By.xpath(rowXPath));
        final WebElement checkbox = row.findElement(By.xpath(".//input[@type='checkbox']"));
        if (checkbox.getAttribute("disabled") != null) {
            System.out.println("[Weekly.markRowAsDone] WARNING: checkbox disabled - row may be locked");
        }
        selectRowCheckbox(checkbox);

        final By doneButton = By.xpath(
                "//a[contains(@id,'EIM_ListTask" + daySection + "EIM_CaseTask_Done')]"
                + " | //span[contains(@id,'EIM_ListTask" + daySection + "EIM_CaseTask_Done')]");
        waits.waitForElementToBeClickableAndClick(doneButton);
        System.out.println("[Weekly.markRowAsDone] clicked 'Mark as Done' for " + daySection);
        return true;
    }



    /**
     * Ensures the given checkbox ends up selected. Prefers a real click (which fires the app's
     * handlers), falling back to a JS click and finally to forcing the checked state, so it works
     * even when the element is partially obscured or visually hidden (sr-only).
     */
    private void selectRowCheckbox(WebElement checkbox) {
        if (checkbox.isSelected()) {
            return;
        }
        try {
            checkbox.click(); // fast native click; throws immediately if not interactable
        } catch (Exception e) {
            ((org.openqa.selenium.JavascriptExecutor) driver).executeScript("arguments[0].click();", checkbox);
        }
        if (!checkbox.isSelected()) {
            ((org.openqa.selenium.JavascriptExecutor) driver).executeScript(
                    "arguments[0].checked = true;"
                    + "arguments[0].dispatchEvent(new Event('change', { bubbles: true }));", checkbox);
        }
    }


    public void accessFirstTaskDetails() {
        if (utils.isElementPresent(firstMondayTask)) {
            waits.waitForElementToBeClickableAndClick(firstMondayTaskDescription);
        } else if (utils.isElementPresent(firstTuesdayTask)) {
            waits.waitForElementToBeClickableAndClick(firstTuesdayTaskDescription);
        } else if (utils.isElementPresent(firstWednesdayTask)) {
            waits.waitForElementToBeClickableAndClick(firstWednesdayTaskDescription);
        } else if (utils.isElementPresent(firstThursdayTask)) {
            waits.waitForElementToBeClickableAndClick(firstThursdayTaskDescription);
        } else if (utils.isElementPresent(firstFridayTask)) {
            waits.waitForElementToBeClickableAndClick(firstFridayTaskDescription);
        } else {
            System.out.println("No task found.");
        }
    }

    public void accessRememberedTaskDetails() throws InterruptedException {
        boolean found = false;
        final String path = "//td[contains(@class,'urlLink')]/a[contains(text(),'"
                + scenarioDataContainer.getValue("sampleText") + "')]";
        while (!found) {
            found = utils.isElementPresent(By.xpath(path));
            if (found) {
                waits.waitForElementToBeClickableAndClick(By.xpath(path));
            }
        }
    }

    public boolean isCorrectStatusPresent(String status) {
        String path = "//select[contains(@name,'STATUS_ID')]/option[contains(@selected,'selected')]"
                + "[contains(text(),'" + status + "')]";
        return utils.isElementPresent(By.xpath(path));
    }

    public void markFirstAvailableTaskAsToDo() {
        if (utils.isElementPresent(firstMondayTask)) {
            waits.waitForElementToBeClickableAndClick(firstMondayTask);
            waits.waitForElementToBeClickableAndClick(mondayMarkAsToDoHyperlink);
        } else if (utils.isElementPresent(firstTuesdayTask)) {
            waits.waitForElementToBeClickableAndClick(firstTuesdayTask);
            waits.waitForElementToBeClickableAndClick(tuesdayMarkAsToDoHyperlink);
        } else if (utils.isElementPresent(firstWednesdayTask)) {
            waits.waitForElementToBeClickableAndClick(firstWednesdayTask);
            waits.waitForElementToBeClickableAndClick(wednesdayMarkAsToDoHyperlink);
        } else if (utils.isElementPresent(firstThursdayTask)) {
            waits.waitForElementToBeClickableAndClick(firstThursdayTask);
            waits.waitForElementToBeClickableAndClick(thursdayMarkAsToDoHyperlink);
        } else if (utils.isElementPresent(firstFridayTask)) {
            waits.waitForElementToBeClickableAndClick(firstFridayTask);
            waits.waitForElementToBeClickableAndClick(fridayMarkAsToDoHyperlink);
        } else {
            System.out.println("No task found to mark as to do.");
        }
    }

    public void markCreatedTaskAsToDo() {
        final String taskText = scenarioDataContainer.getValue("sampleText");
        final String[] todoIds = {
                "EIM_ListTaskMondaysEIM_CaseTask_ToDo",
                "EIM_ListTaskTuesdayEIM_CaseTask_ToDo",
                "EIM_ListTaskWednesdayEIM_CaseTask_ToDo",
                "EIM_ListTaskThursdayEIM_CaseTask_ToDo",
                "EIM_ListTaskFridayEIM_CaseTask_ToDo"
        };
        // Sort today's section by Description so the freshly created '00' task is on the first page.
        sortTodayByDescription(taskText);
        // Search today's weekday section first (the task was created there), then the rest.
        for (int i : daySearchOrder()) {
            final String checkboxPath = "//table[contains(@id,'EIM_ListTask" + DAY_SECTIONS[i]
                    + "_listTable')]//td[contains(@class,'urlLink')]"
                    + "/a[contains(text(),'" + taskText + "')]/ancestor::tr//label";
            if (utils.isElementPresent(By.xpath(checkboxPath))) {
                waits.waitForElementToBeClickableAndClick(By.xpath(checkboxPath));
                waits.waitForElementToBeClickableAndClick(
                        By.xpath("//a[contains(@id,'" + todoIds[i] + "')]"));
                return;
            }
        }
        System.out.println("Created task not found for marking as to do.");
    }

    public boolean isWorkflowActionCompletedLabelPreent() {
        return utils.isElementPresent(workflowActionCompletedLabel);
    }

    public boolean isWorkflowActionCompletedLabelPresent() {
        return utils.isElementPresent(workflowActionCompletedLabel);
    }

    public void updateTaskDescription() {
        waits.waitForElementVisibility(editableDescriptionField);
        editableDescriptionField.clear();
        String uniqueText = utils.getTextWithUniqueTimestamp("Test text");
        editableDescriptionField.sendKeys(uniqueText);
        scenarioDataContainer.putValue("sampleText", uniqueText);
        waits.waitForElementToBeClickableAndClick(updateTaskButton);
    }

    public boolean isTaskDescriptionContainsTextEnteredDuringUpdating() {
        String path = "//textarea[contains(@id,'EditDescription')][contains(text(),'"
                + scenarioDataContainer.getValue("sampleText") + "')]";
        return utils.isElementPresent(By.xpath(path));
    }

    public void delegateTaskToUser(String user) {
        waits.waitForElementToBeClickableAndClick(delegateToButton);
        userNameTextArea.clear();
        userNameTextArea.sendKeys("%" + user + "%");
        waits.waitForElementToBeClickableAndClick(searchButton);
        waits.waitForElementToBeClickableAndClick(userGroupResult);
    }

    public boolean isCorrectDelegationPresent(String user) {
        String path = "//span[contains(@class,'DelegatedTo')]/span[contains(text(),'" + user + "')]";
        return utils.isElementPresent(By.xpath(path));
    }

    public void createANewWeeklyTaskIfThereIsNoWeeklyTaskAdded() {
        createNewWeeklyTask();
    }
}
