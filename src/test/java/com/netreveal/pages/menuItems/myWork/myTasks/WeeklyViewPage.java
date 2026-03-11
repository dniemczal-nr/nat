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
        // Generate a random code prefixed with '11_' for easy identification at list top
        String randomCode = "11_" + generateRandomCode(5);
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

        // Search across all day sections and their pages
        for (String day : DAY_SECTIONS) {
            System.out.println("[PERF] Weekly.isNewTaskPresent() - searching in " + day);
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

        while (pageNum <= maxPages) {
            if (pageNum > 1) {
                try {
                    // data-cspid uses exact day name, e.g. link_EIM_ListTaskMondays_GoToPage2_id
                    final String pageXPath = "//a[@data-cspid='link_EIM_ListTask"
                            + daySection + "_GoToPage" + pageNum + "_id']";
                    long t0 = System.currentTimeMillis();
                    waits.waitForElementToBeClickableAndClick(By.xpath(pageXPath));
                    System.out.println("[PERF] Weekly.searchAcrossPagesForDay() - clicked page "
                            + pageNum + " for " + daySection + ": "
                            + (System.currentTimeMillis() - t0) + "ms");
                    try {
                        final String tableXPath = "//table[contains(@id,'EIM_ListTask"
                                + daySection + "_listTable')]";
                        waits.waitForElementVisibility(By.xpath(tableXPath), 5);
                        Thread.sleep(300);
                    } catch (Exception ex) {
                        // Table may not reload visibly, continue anyway
                    }
                } catch (Exception e) {
                    // No more pages for this day
                    System.out.println("[PERF] Weekly.searchAcrossPagesForDay() - no page "
                            + pageNum + " for " + daySection + ", last page reached");
                    break;
                }
            }

            // Check current page for the task
            final String taskXPath = "//table[contains(@id,'EIM_ListTask" + daySection
                    + "_listTable')]//td[contains(@class,'urlLink')]"
                    + "/a[contains(text(),'" + taskText + "')]";
            if (utils.isElementPresent(By.xpath(taskXPath))) {
                System.out.println("[PERF] Weekly.searchAcrossPagesForDay() - FOUND on page "
                        + pageNum + " in " + daySection);
                return true;
            }

            System.out.println("[PERF] Weekly.searchAcrossPagesForDay() - not on page "
                    + pageNum + " in " + daySection);
            pageNum++;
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
        for (int i = 0; i < DAY_SECTIONS.length; i++) {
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
        final String taskText = scenarioDataContainer.getValue("sampleText");
        final String[] doneIds = {
                "EIM_ListTaskMondaysEIM_CaseTask_Done",
                "EIM_ListTaskTuesdayEIM_CaseTask_Done",
                "EIM_ListTaskWednesdayEIM_CaseTask_Done",
                "EIM_ListTaskThursdayEIM_CaseTask_Done",
                "EIM_ListTaskFridayEIM_CaseTask_Done"
        };
        for (int i = 0; i < DAY_SECTIONS.length; i++) {
            final String checkboxPath = "//table[contains(@id,'EIM_ListTask" + DAY_SECTIONS[i]
                    + "_listTable')]//td[contains(@class,'urlLink')]"
                    + "/a[contains(text(),'" + taskText + "')]/ancestor::tr//label";
            if (utils.isElementPresent(By.xpath(checkboxPath))) {
                waits.waitForElementToBeClickableAndClick(By.xpath(checkboxPath));
                waits.waitForElementToBeClickableAndClick(
                        By.xpath("//a[contains(@id,'" + doneIds[i] + "')]"));
                return;
            }
        }
        System.out.println("Created task not found for marking as done.");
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
        for (int i = 0; i < DAY_SECTIONS.length; i++) {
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
