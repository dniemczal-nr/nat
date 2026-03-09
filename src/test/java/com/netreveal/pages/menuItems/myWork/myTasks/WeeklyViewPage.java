package com.netreveal.pages.menuItems.myWork.myTasks;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class WeeklyViewPage extends CommonNetRevealPage<WeeklyViewPage> {
    public static WeeklyViewPage initMyTasksWeeklyViewPage() {
        return new WeeklyViewPage().get();
    }

    @FindBy(xpath = "(//span[contains(@id,'TaskCreateNew')])[1]")
    private WebElement newTaskButton;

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

    @FindBy(xpath = "//a[contains(@id,'Monday')]/span[contains(@id,'delete')]")
    private WebElement mondayTrash;

    @FindBy(xpath = "//a[contains(@id,'Tuesday')]/span[contains(@id,'delete')]")
    private WebElement tuesdayTrash;

    @FindBy(xpath = "//a[contains(@id,'Wednesday')]/span[contains(@id,'delete')]")
    private WebElement wednesdayTrash;

    @FindBy(xpath = "//a[contains(@id,'Thursday')]/span[contains(@id,'delete')]")
    private WebElement thursdayTrash;

    @FindBy(xpath = "//a[contains(@id,'Friday')]/span[contains(@id,'delete')]")
    private WebElement fridayTrash;

    @FindBy(xpath = "(//tr[contains(@id,'Monday')]/td[contains(@class,'Link')]/a)[1]")
    private WebElement firstMondayTaskDescription;

    @FindBy(xpath = "(//tr[contains(@id,'Tuesday')]/td[contains(@class,'Link')]/a)[1]")
    private WebElement firstTuesdayTaskDescription;

    @FindBy(xpath = "(//tr[contains(@id,'Wednesday')]/td[contains(@class,'Link')]/a)[1]")
    private WebElement firstWednesdayTaskDescription;

    @FindBy(xpath = "(//tr[contains(@id,'Thursday')]/td[contains(@class,'Link')]/a)[1]")
    private WebElement firstThursdayTaskDescription;

    @FindBy(xpath = "(//tr[contains(@id,'Friday')]/td[contains(@class,'Link')]/a)[1]")
    private WebElement firstFridayTaskDescription;

    @FindBy(xpath = "//a[contains(@id,'Monday')]/span[contains(@id,'Done')]")
    private WebElement mondayMarkAsDoneHyperlink;

    @FindBy(xpath = "//a[contains(@id,'Tuesday')]/span[contains(@id,'Done')]")
    private WebElement tuesdayMarkAsDoneHyperlink;

    @FindBy(xpath = "//a[contains(@id,'Wednesday')]/span[contains(@id,'Done')]")
    private WebElement wednesdayMarkAsDoneHyperlink;

    @FindBy(xpath = "//a[contains(@id,'Thursday')]/span[contains(@id,'Done')]")
    private WebElement thursdayMarkAsDoneHyperlink;

    @FindBy(xpath = "//a[contains(@id,'Friday')]/span[contains(@id,'Done')]")
    private WebElement fridayMarkAsDoneHyperlink;

    @FindBy(xpath = "//a[contains(@id,'Monday')]/span[contains(@id,'ToDo')]")
    private WebElement mondayMarkAsToDoHyperlink;

    @FindBy(xpath = "//a[contains(@id,'Tuesday')]/span[contains(@id,'ToDo')]")
    private WebElement tuesdayMarkAsToDoHyperlink;

    @FindBy(xpath = "//a[contains(@id,'Wednesday')]/span[contains(@id,'ToDo')]")
    private WebElement wednesdayMarkAsToDoHyperlink;

    @FindBy(xpath = "//a[contains(@id,'Thursday')]/span[contains(@id,'ToDo')]")
    private WebElement thursdayMarkAsToDoHyperlink;

    @FindBy(xpath = "//a[contains(@id,'Friday')]/span[contains(@id,'ToDo')]")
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

    @FindBy(xpath = "//a[contains(@title,'Go To Next Page')]")
    private WebElement nextResultPage;

    @FindBy(xpath = "//div[contains(@class,'screenCellContent')]/div[contains(@id,'ListTask')]")
    private WebElement listOfTaskSection;

    public void createNewWeeklyTask() {
        String today = java.time.LocalDateTime.now().getDayOfWeek().toString().toLowerCase();
        String output = today.substring(0, 1).toUpperCase() + today.substring(1);
        String newTaskButton = "//span[contains(@id,'TaskCreateNew')][contains(@id,'" + output + "')]";
        waits.waitForElementToBeClickableAndClick(By.xpath(newTaskButton));
        // Generate random 8-character code for task identification
        String randomCode = generateRandomCode(8);
        descriptionField.sendKeys(randomCode);
        scenarioDataContainer.putValue("sampleText", randomCode);
        waits.waitForElementToBeClickableAndClick(saveButton);
    }

    // Helper method to generate random alphanumeric code
    private String generateRandomCode(int length) {
        String chars = "ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789";
        StringBuilder code = new StringBuilder();
        java.util.Random random = new java.util.Random();
        for (int i = 0; i < length; i++) {
            code.append(chars.charAt(random.nextInt(chars.length())));
        }
        return code.toString();
    }

    public void clickDescriptionSort() throws InterruptedException {
        String today = java.time.LocalDateTime.now().getDayOfWeek().toString().toLowerCase();
        String output = today.substring(0, 1).toUpperCase() + today.substring(1);
        String id = "EIM_ListTask" + output + "_sort1";
        String myElementXPath = "//a[contains(@id, '" + id + "')]";

        if (utils.isElementPresent(By.xpath(myElementXPath))) {
            waits.waitForElementToBeClickableAndClick(By.xpath(myElementXPath));
            try {
                Thread.sleep(2000);
            } catch (InterruptedException e) {
                throw new RuntimeException(e);
            }
        }
    }

    public boolean isNewTaskPresent() throws InterruptedException {
        long startTime = System.currentTimeMillis();
        String today = java.time.LocalDateTime.now().getDayOfWeek().toString().toLowerCase();
        String dayName = today.substring(0, 1).toUpperCase() + today.substring(1);
        if (dayName.equals("Monday")) {
            dayName += "s";
        }

        String sampleText = scenarioDataContainer.getValue("sampleText");

        System.out.println("[PERF] Weekly.isNewTaskPresent() - START");
        System.out.println("[PERF] Weekly.isNewTaskPresent() - Day: " + dayName);
        System.out.println("[PERF] Weekly.isNewTaskPresent() - Looking for task with text: '" + sampleText + "'");

        // Wait for workflow action completed message (CFG-20009)
        System.out.println("[PERF] Weekly.isNewTaskPresent() - waiting for 'Workflow action completed' message...");
        try {
            String workflowMessageXPath = "//div[contains(@class,'success')]//p[contains(text(),'Workflow action completed')] | //div[contains(@class,'success')][contains(text(),'Workflow action completed')]";
            waits.waitForElementVisibility(By.xpath(workflowMessageXPath), 10);
            System.out.println("[PERF] Weekly.isNewTaskPresent() - ✓ Workflow action completed message appeared");
        } catch (Exception e) {
            System.out.println("[PERF] Weekly.isNewTaskPresent() - warning: workflow message not found, continuing search");
        }

        // Wait a bit more for page to refresh
        try {
            Thread.sleep(500);
        } catch (InterruptedException e) {
            Thread.currentThread().interrupt();
        }

        // Try sorting first
        System.out.println("[PERF] Weekly.isNewTaskPresent() - attempting sort strategy...");
        boolean foundAfterSort = attemptSort(dayName, sampleText);
        if (foundAfterSort) {
            long endTime = System.currentTimeMillis();
            System.out.println("[PERF] Weekly.isNewTaskPresent() - ✓ FOUND after sort: " + (endTime - startTime) + "ms");
            return true;
        }

        // Fallback: try pagination through pages
        System.out.println("[PERF] Weekly.isNewTaskPresent() - sort failed, attempting fallback pagination strategy...");
        boolean foundInPagination = attemptPagination(dayName, sampleText);
        if (foundInPagination) {
            long endTime = System.currentTimeMillis();
            System.out.println("[PERF] Weekly.isNewTaskPresent() - ✓ FOUND via pagination: " + (endTime - startTime) + "ms");
            return true;
        }

        long endTime = System.currentTimeMillis();
        System.out.println("[PERF] Weekly.isNewTaskPresent() - ✗ NOT FOUND: " + (endTime - startTime) + "ms");
        System.out.println("[PERF] Weekly.isNewTaskPresent() - searched for: '" + sampleText + "' in day: " + dayName);
        return false;
    }

    private boolean attemptSort(String dayName, String sampleText) {
        // Sort by Description header for the specific day - do it 3 times to ensure task is visible
        for (int sortIteration = 1; sortIteration <= 3; sortIteration++) {
            System.out.println("[PERF] Weekly.attemptSort() - iteration " + sortIteration);
            try {
                String sortButtonXPath = "//a[contains(@id,'EIM_ListTask" + dayName + "_sort1')]";
                waits.waitForElementToBeClickableAndClick(By.xpath(sortButtonXPath));
                System.out.println("[PERF] Weekly.attemptSort() - clicked sort header for " + dayName);

                // Wait longer for sort to complete
                Thread.sleep(1500);
            } catch (Exception e) {
                System.out.println("[PERF] Weekly.attemptSort() - warning: iteration " + sortIteration + " failed");
            }

            // Search for task after each sort attempt
            String taskPath = "//table[contains(@id,'EIM_ListTask" + dayName + "_listTable')]//a[contains(text(),'" + sampleText + "')]";
            if (utils.isElementPresent(By.xpath(taskPath))) {
                System.out.println("[PERF] Weekly.attemptSort() - ✓ FOUND after iteration " + sortIteration);
                return true;
            }
        }

        System.out.println("[PERF] Weekly.attemptSort() - task not found after 3 sort attempts");
        return false;
    }

    private boolean attemptPagination(String dayName, String sampleText) {
        int pageNum = 1;
        int maxPages = 50;

        System.out.println("[PERF] Weekly.attemptPagination() - navigating through pages for " + dayName + "...");
        while (pageNum <= maxPages) {
            // Try to click on page number (2, 3, 4, etc)
            if (pageNum > 1) {
                try {
                    String pageButtonXPath = "//a[contains(@data-cspid,'link_EIM_ListTask" + dayName + "_GoToPage" + pageNum + "_id')]";
                    long clickStart = System.currentTimeMillis();
                    waits.waitForElementToBeClickableAndClick(By.xpath(pageButtonXPath));
                    long clickEnd = System.currentTimeMillis();
                    System.out.println("[PERF] Weekly.attemptPagination() - clicked page " + pageNum + ": " + (clickEnd - clickStart) + "ms");

                    // Wait for page to fully load - wait for table to be visible
                    try {
                        waits.waitForElementVisibility(By.xpath("//table[contains(@id,'EIM_ListTask" + dayName + "_listTable')]"), 10);
                    } catch (Exception e) {
                        System.out.println("[PERF] Weekly.attemptPagination() - warning: table not visible after page click");
                    }
                } catch (Exception e) {
                    System.out.println("[PERF] Weekly.attemptPagination() - page " + pageNum + " button not found, reached last page");
                    break;
                }
            }

            // Search for task on current page
            String taskPath = "//table[contains(@id,'EIM_ListTask" + dayName + "_listTable')]//a[contains(text(),'" + sampleText + "')]";
            if (utils.isElementPresent(By.xpath(taskPath))) {
                System.out.println("[PERF] Weekly.attemptPagination() - ✓ FOUND on page " + pageNum);
                return true;
            }

            System.out.println("[PERF] Weekly.attemptPagination() - task not found on page " + pageNum);
            pageNum++;
        }

        System.out.println("[PERF] Weekly.attemptPagination() - task not found on any page");
        return false;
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
            System.out.println("Action not found.");
        }
    }

    public void deleteCreatedTask() {
        String createdTaskText = scenarioDataContainer.getValue("sampleText");

        // Monday
        String mondayCheckboxPath = "//table[contains(@id,'EIM_ListTaskMondays_listTable')]//td/a[contains(text(),'"
                + createdTaskText + "')]/ancestor::tr//label";
        if (utils.isElementPresent(By.xpath(mondayCheckboxPath))) {
            waits.waitForElementToBeClickableAndClick(By.xpath(mondayCheckboxPath));
            waits.waitForElementToBeClickableAndClick(mondayTrash);
            return;
        }

        // Tuesday
        String tuesdayCheckboxPath = "//table[contains(@id,'EIM_ListTaskTuesday_listTable')]//td/a[contains(text(),'"
                + createdTaskText + "')]/ancestor::tr//label";
        if (utils.isElementPresent(By.xpath(tuesdayCheckboxPath))) {
            waits.waitForElementToBeClickableAndClick(By.xpath(tuesdayCheckboxPath));
            waits.waitForElementToBeClickableAndClick(tuesdayTrash);
            return;
        }

        // Wednesday
        String wednesdayCheckboxPath = "//table[contains(@id,'EIM_ListTaskWednesday_listTable')]//td/a[contains(text(),'"
                + createdTaskText + "')]/ancestor::tr//label";
        if (utils.isElementPresent(By.xpath(wednesdayCheckboxPath))) {
            waits.waitForElementToBeClickableAndClick(By.xpath(wednesdayCheckboxPath));
            waits.waitForElementToBeClickableAndClick(wednesdayTrash);
            return;
        }

        // Thursday
        String thursdayCheckboxPath = "//table[contains(@id,'EIM_ListTaskThursday_listTable')]//td/a[contains(text(),'"
                + createdTaskText + "')]/ancestor::tr//label";
        if (utils.isElementPresent(By.xpath(thursdayCheckboxPath))) {
            waits.waitForElementToBeClickableAndClick(By.xpath(thursdayCheckboxPath));
            waits.waitForElementToBeClickableAndClick(thursdayTrash);
            return;
        }

        // Friday
        String fridayCheckboxPath = "//table[contains(@id,'EIM_ListTaskFriday_listTable')]//td/a[contains(text(),'"
                + createdTaskText + "')]/ancestor::tr//label";
        if (utils.isElementPresent(By.xpath(fridayCheckboxPath))) {
            waits.waitForElementToBeClickableAndClick(By.xpath(fridayCheckboxPath));
            waits.waitForElementToBeClickableAndClick(fridayTrash);
            return;
        }

        System.out.println("Created task not found.");
    }

    public void getTaskDescriptionFromFirstAvailableTask() {
        String taskDescription;
        if (utils.isElementPresent(firstMondayTask)) {
            taskDescription = firstMondayTaskDescription.getText();
            scenarioDataContainer.putValue("taskDescription", taskDescription);
        } else if (utils.isElementPresent(firstTuesdayTask)) {
            taskDescription = firstTuesdayTaskDescription.getText();
            scenarioDataContainer.putValue("taskDescription", taskDescription);
        } else if (utils.isElementPresent(firstWednesdayTask)) {
            taskDescription = firstWednesdayTaskDescription.getText();
            scenarioDataContainer.putValue("taskDescription", taskDescription);
        } else if (utils.isElementPresent(firstThursdayTask)) {
            taskDescription = firstThursdayTaskDescription.getText();
            scenarioDataContainer.putValue("taskDescription", taskDescription);
        } else if (utils.isElementPresent(firstFridayTask)) {
            taskDescription = firstFridayTaskDescription.getText();
            scenarioDataContainer.putValue("taskDescription", taskDescription);
        } else {
            System.out.println("Action not found.");
        }
    }

    public boolean isCorrectTaskPresent() {
        String path;
        if (utils.isElementPresent(firstMondayTask)) {
            path = "//td[@class='cell_EIM_Task_urlLink']/a[contains(text(),'"
                    + scenarioDataContainer.getValue("taskDescription") + "')]";
        } else if (utils.isElementPresent(firstTuesdayTask)) {
            path = "//td[@class='cell_EIM_Task_urlLinkTue']/a[contains(text(),'"
                    + scenarioDataContainer.getValue("taskDescription") + "')]";
        } else if (utils.isElementPresent(firstWednesdayTask)) {
            path = "//td[@class='cell_EIM_Task_urlLinkWedn']/a[contains(text(),'"
                    + scenarioDataContainer.getValue("taskDescription") + "')]";
        } else if (utils.isElementPresent(firstThursdayTask)) {
            path = "//td[@class='cell_EIM_Task_urlLinkThur']/a[contains(text(),'"
                    + scenarioDataContainer.getValue("taskDescription") + "')]";
        } else {
            path = "//td[@class='cell_EIM_Task_urlLinkFri']/a[contains(text(),'"
                    + scenarioDataContainer.getValue("taskDescription") + "')]";
        }
        return utils.isElementPresent(By.xpath(path));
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
            System.out.println("Action not found.");
        }
    }

    public void markCreatedTaskAsDone() {
        String createdTaskText = scenarioDataContainer.getValue("sampleText");

        // Monday
        String mondayCheckboxPath = "//table[contains(@id,'EIM_ListTaskMondays_listTable')]//td/a[contains(text(),'"
                + createdTaskText + "')]/ancestor::tr//label";
        if (utils.isElementPresent(By.xpath(mondayCheckboxPath))) {
            waits.waitForElementToBeClickableAndClick(By.xpath(mondayCheckboxPath));
            waits.waitForElementToBeClickableAndClick(mondayMarkAsDoneHyperlink);
            return;
        }

        // Tuesday
        String tuesdayCheckboxPath = "//table[contains(@id,'EIM_ListTaskTuesday_listTable')]//td/a[contains(text(),'"
                + createdTaskText + "')]/ancestor::tr//label";
        if (utils.isElementPresent(By.xpath(tuesdayCheckboxPath))) {
            waits.waitForElementToBeClickableAndClick(By.xpath(tuesdayCheckboxPath));
            waits.waitForElementToBeClickableAndClick(tuesdayMarkAsDoneHyperlink);
            return;
        }

        // Wednesday
        String wednesdayCheckboxPath = "//table[contains(@id,'EIM_ListTaskWednesday_listTable')]//td/a[contains(text(),'"
                + createdTaskText + "')]/ancestor::tr//label";
        if (utils.isElementPresent(By.xpath(wednesdayCheckboxPath))) {
            waits.waitForElementToBeClickableAndClick(By.xpath(wednesdayCheckboxPath));
            waits.waitForElementToBeClickableAndClick(wednesdayMarkAsDoneHyperlink);
            return;
        }

        // Thursday
        String thursdayCheckboxPath = "//table[contains(@id,'EIM_ListTaskThursday_listTable')]//td/a[contains(text(),'"
                + createdTaskText + "')]/ancestor::tr//label";
        if (utils.isElementPresent(By.xpath(thursdayCheckboxPath))) {
            waits.waitForElementToBeClickableAndClick(By.xpath(thursdayCheckboxPath));
            waits.waitForElementToBeClickableAndClick(thursdayMarkAsDoneHyperlink);
            return;
        }

        // Friday
        String fridayCheckboxPath = "//table[contains(@id,'EIM_ListTaskFriday_listTable')]//td/a[contains(text(),'"
                + createdTaskText + "')]/ancestor::tr//label";
        if (utils.isElementPresent(By.xpath(fridayCheckboxPath))) {
            waits.waitForElementToBeClickableAndClick(By.xpath(fridayCheckboxPath));
            waits.waitForElementToBeClickableAndClick(fridayMarkAsDoneHyperlink);
            return;
        }

        System.out.println("Created task not found.");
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
            System.out.println("Action not found.");
        }
    }

    public void accessCreatedTaskDetails() {
        String createdTaskText = scenarioDataContainer.getValue("sampleText");

        // Monday
        String mondayPath = "//table[contains(@id,'EIM_ListTaskMondays_listTable')]//td/a[contains(text(),'"
                + createdTaskText + "')]";
        if (utils.isElementPresent(By.xpath(mondayPath))) {
            waits.waitForElementToBeClickableAndClick(By.xpath(mondayPath));
            return;
        }

        // Tuesday
        String tuesdayPath = "//table[contains(@id,'EIM_ListTaskTuesday_listTable')]//td/a[contains(text(),'"
                + createdTaskText + "')]";
        if (utils.isElementPresent(By.xpath(tuesdayPath))) {
            waits.waitForElementToBeClickableAndClick(By.xpath(tuesdayPath));
            return;
        }

        // Wednesday
        String wednesdayPath = "//table[contains(@id,'EIM_ListTaskWednesday_listTable')]//td/a[contains(text(),'"
                + createdTaskText + "')]";
        if (utils.isElementPresent(By.xpath(wednesdayPath))) {
            waits.waitForElementToBeClickableAndClick(By.xpath(wednesdayPath));
            return;
        }

        // Thursday
        String thursdayPath = "//table[contains(@id,'EIM_ListTaskThursday_listTable')]//td/a[contains(text(),'"
                + createdTaskText + "')]";
        if (utils.isElementPresent(By.xpath(thursdayPath))) {
            waits.waitForElementToBeClickableAndClick(By.xpath(thursdayPath));
            return;
        }

        // Friday
        String fridayPath = "//table[contains(@id,'EIM_ListTaskFriday_listTable')]//td/a[contains(text(),'"
                + createdTaskText + "')]";
        if (utils.isElementPresent(By.xpath(fridayPath))) {
            waits.waitForElementToBeClickableAndClick(By.xpath(fridayPath));
            return;
        }

        System.out.println("Created task not found.");
    }


    public void accessRememberedTaskDetails() throws InterruptedException {
        boolean found = false;
        while (!found) {
            waits.waitForElementVisibility(listOfTaskSection);
            Thread.sleep(2000);
            String path = "//td[contains(@class,'Task')]/a[contains(text(),'"
                    + scenarioDataContainer.getValue("sampleText") + "')]";
            found = utils.isElementPresent(By.xpath(path));
            if (found) {
                waits.waitForElementToBeClickableAndClick(By.xpath(path));
            }
            if (!found && utils.isElementPresent(nextResultPage)) {
                waits.waitForElementToBeClickableAndClick(nextResultPage);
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
            System.out.println("Action not found.");
        }
    }

    public void markCreatedTaskAsToDo() {
        String createdTaskText = scenarioDataContainer.getValue("sampleText");

        // Monday
        String mondayCheckboxPath = "//table[contains(@id,'EIM_ListTaskMondays_listTable')]//td/a[contains(text(),'"
                + createdTaskText + "')]/ancestor::tr//label";
        if (utils.isElementPresent(By.xpath(mondayCheckboxPath))) {
            waits.waitForElementToBeClickableAndClick(By.xpath(mondayCheckboxPath));
            waits.waitForElementToBeClickableAndClick(mondayMarkAsToDoHyperlink);
            return;
        }

        // Tuesday
        String tuesdayCheckboxPath = "//table[contains(@id,'EIM_ListTaskTuesday_listTable')]//td/a[contains(text(),'"
                + createdTaskText + "')]/ancestor::tr//label";
        if (utils.isElementPresent(By.xpath(tuesdayCheckboxPath))) {
            waits.waitForElementToBeClickableAndClick(By.xpath(tuesdayCheckboxPath));
            waits.waitForElementToBeClickableAndClick(tuesdayMarkAsToDoHyperlink);
            return;
        }

        // Wednesday
        String wednesdayCheckboxPath = "//table[contains(@id,'EIM_ListTaskWednesday_listTable')]//td/a[contains(text(),'"
                + createdTaskText + "')]/ancestor::tr//label";
        if (utils.isElementPresent(By.xpath(wednesdayCheckboxPath))) {
            waits.waitForElementToBeClickableAndClick(By.xpath(wednesdayCheckboxPath));
            waits.waitForElementToBeClickableAndClick(wednesdayMarkAsToDoHyperlink);
            return;
        }

        // Thursday
        String thursdayCheckboxPath = "//table[contains(@id,'EIM_ListTaskThursday_listTable')]//td/a[contains(text(),'"
                + createdTaskText + "')]/ancestor::tr//label";
        if (utils.isElementPresent(By.xpath(thursdayCheckboxPath))) {
            waits.waitForElementToBeClickableAndClick(By.xpath(thursdayCheckboxPath));
            waits.waitForElementToBeClickableAndClick(thursdayMarkAsToDoHyperlink);
            return;
        }

        // Friday
        String fridayCheckboxPath = "//table[contains(@id,'EIM_ListTaskFriday_listTable')]//td/a[contains(text(),'"
                + createdTaskText + "')]/ancestor::tr//label";
        if (utils.isElementPresent(By.xpath(fridayCheckboxPath))) {
            waits.waitForElementToBeClickableAndClick(By.xpath(fridayCheckboxPath));
            waits.waitForElementToBeClickableAndClick(fridayMarkAsToDoHyperlink);
            return;
        }

        System.out.println("Created task not found.");
    }

    public boolean isWorkflowActionCompletedLabelPreent() {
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

    public boolean isWorkflowActionCompletedLabelPresent() {
        return utils.isElementPresent(workflowActionCompletedLabel);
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
        if (!utils.isElementPresent(taskRecord)) {
            waits.waitForElementToBeClickableAndClick(newTaskButton);
            String uniqueText = utils.getTextWithUniqueTimestamp("Test text");
            descriptionField.sendKeys(uniqueText);
            scenarioDataContainer.putValue("sampleText", uniqueText);
            waits.waitForElementToBeClickableAndClick(saveButton);
        }
    }
}
