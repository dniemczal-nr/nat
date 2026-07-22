package com.netreveal.pages.menuItems.myWork.myTasks;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class OverduePage extends CommonNetRevealPage<OverduePage> {

    public static OverduePage initMyTasksOverduePage() {
        return new OverduePage().get();
    }

    @FindBy(xpath = "//span[contains(@id,'CaseTaskNewTaskFromOverdue')]")
    private WebElement newTaskButton;

    @FindBy(xpath = "//span[contains(@id,'Save')]")
    private WebElement saveButton;

    @FindBy(xpath = "//textarea[contains(@id,'TaskDescription')]")
    private WebElement descriptionField;

    @FindBy(xpath = "(//td[contains(@class,'Task_overdueUrlLink')]/a)[1]")
    private WebElement firstTaskDescription;

    @FindBy(xpath = "(//table[contains(@id,'EIM_OverdueTasks_listTable')]/tbody//label)[1]")
    private WebElement firstTaskCheckbox;

    @FindBy(xpath = "//span[contains(@id,'Task_Delete')]/img")
    private WebElement trashIcon;

    @FindBy(xpath = "//span[contains(@id,'Task_Done')]")
    private WebElement markAsDoneHyperlink;

    @FindBy(xpath = "//span[contains(@id,'Task_ToDo')]")
    private WebElement markAsToDoHyperlink;

    @FindBy(xpath = "//div[contains(@class,'success')][contains(text(),'Workflow action completed')]"
            + "| //div[contains(@class,'success')]/p[contains(text(),'Workflow action completed')]")
    private WebElement workflowActionCompletedLabel;

    @FindBy(xpath = "(//td[contains(@class,'overdueUrlLink')]/a)[1]")
    private WebElement firstAvailableOverdueTask;

    @FindBy(xpath = "//select[contains(@id,'STATUS_ID')]/option[contains(@selected,'selected')][contains(text(),"
            + "'To Do')]")
    private WebElement toDoStatus;

    @FindBy(xpath = "//textarea[contains(@id,'EditDescription')]")
    private WebElement editableDescriptionField;

    @FindBy(xpath = "//span[contains(@id,'UpdateWeeklyTask')]")
    private WebElement updateTaskButton;

    @FindBy(xpath = "//span[contains(@id,'Delegate')]")
    private WebElement delegateToButton;

    @FindBy(xpath = "//input[contains(@id,'userName')]")
    private WebElement userNameTextArea;

    @FindBy(xpath = "//span[contains(@id,'Search')][contains(text(),'Search')]")
    private WebElement searchButton;

    @FindBy(xpath = "(//td[contains(@class,'UserNameResults')]/a)[1]")
    private WebElement userGroupResult;

    @FindBy(xpath = "//div[contains(text(),'no rows found')]")
    private WebElement noRowsFoundLabel;

    @FindBy(xpath = "//div[contains(@class,'screenCellContent')]/div[contains(@id,'OverdueTask')]")
    private WebElement overdueTaskSection;

    @FindBy(xpath = "//span[contains(@class,'chevron-right')]")
    private WebElement nextPageButton;

    @FindBy(xpath = "//span[contains(@class,'chevron-left')]")
    private WebElement previousPageButton;

    @FindBy(xpath = "//div[@id='load']")
    private WebElement loading;

    public void createNewOverdueTask() {
        waits.waitForElementToBeClickableAndClick(newTaskButton);
        // Prefix with '00' so the task sorts to the very top when the list is ordered ascending by
        // Description (digits sort before letters), making it appear on the first page.
        String randomCode = "00" + generateRandomCode(6);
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

    public boolean isNewTaskPresent() throws InterruptedException {
        long startTime = System.currentTimeMillis();
        String sampleText = scenarioDataContainer.getValue("sampleText");

        System.out.println("[PERF] Overdue.isNewTaskPresent() - START");
        System.out.println("[PERF] Overdue.isNewTaskPresent() - Looking for task with text: '" + sampleText + "'");

        // Wait for workflow action completed message (CFG-20009)
        System.out.println("[PERF] Overdue.isNewTaskPresent() - waiting for 'Workflow action completed' message...");
        try {
            String workflowMessageXPath = "//div[contains(@class,'success')]//p[contains(text(),'Workflow action completed')] | //div[contains(@class,'success')][contains(text(),'Workflow action completed')]";
            waits.waitForElementVisibility(By.xpath(workflowMessageXPath), 10);
            System.out.println("[PERF] Overdue.isNewTaskPresent() - ✓ Workflow action completed message appeared");
        } catch (Exception e) {
            System.out.println("[PERF] Overdue.isNewTaskPresent() - warning: workflow message not found, continuing search");
        }

        // Wait a bit more for page to refresh
        try {
            Thread.sleep(500);
        } catch (InterruptedException e) {
            Thread.currentThread().interrupt();
        }

        // Try sorting first
        System.out.println("[PERF] Overdue.isNewTaskPresent() - attempting sort strategy...");
        boolean foundAfterSort = attemptSort(sampleText);
        if (foundAfterSort) {
            long endTime = System.currentTimeMillis();
            System.out.println("[PERF] Overdue.isNewTaskPresent() - ✓ FOUND after sort: " + (endTime - startTime) + "ms");
            return true;
        }

        // Fallback: try pagination through pages
        System.out.println("[PERF] Overdue.isNewTaskPresent() - sort failed, attempting fallback pagination strategy...");
        boolean foundInPagination = attemptPagination(sampleText);
        if (foundInPagination) {
            long endTime = System.currentTimeMillis();
            System.out.println("[PERF] Overdue.isNewTaskPresent() - ✓ FOUND via pagination: " + (endTime - startTime) + "ms");
            return true;
        }

        long endTime = System.currentTimeMillis();
        System.out.println("[PERF] Overdue.isNewTaskPresent() - ✗ NOT FOUND: " + (endTime - startTime) + "ms");
        System.out.println("[PERF] Overdue.isNewTaskPresent() - searched for: '" + sampleText + "'");
        return false;
    }

    private boolean attemptSort(String sampleText) {
        // Sort by Description column - do it 2 times to ensure task is visible
        for (int sortIteration = 1; sortIteration <= 2; sortIteration++) {
            System.out.println("[PERF] Overdue.attemptSort() - iteration " + sortIteration);
            try {
                // Click Description column to select it
                String sortLinkXPath = "//a[contains(@data-cspid,'_DESCRIPTION')]";
                waits.waitForElementToBeClickableAndClick(By.xpath(sortLinkXPath));
                System.out.println("[PERF] Overdue.attemptSort() - clicked Description column");

                Thread.sleep(300);

                // Click Sort button
                String sortButtonXPath = "//a[contains(@id,'sort') and contains(@id,'SortButton')]";
                waits.waitForElementToBeClickableAndClick(By.xpath(sortButtonXPath));
                System.out.println("[PERF] Overdue.attemptSort() - clicked Sort button");

                // Wait for sort to complete
                Thread.sleep(700);
            } catch (Exception e) {
                System.out.println("[PERF] Overdue.attemptSort() - warning: iteration " + sortIteration + " failed");
            }
        }

        // Search for task on current page (after sorting)
        System.out.println("[PERF] Overdue.attemptSort() - searching on current page after sort");
        String taskPath = "//table[contains(@id,'EIM_OverdueTasks_listTable')]//a[contains(text(),'" + sampleText + "')]";
        System.out.println("[PERF] Overdue.attemptSort() - XPath: " + taskPath);

        return utils.isElementPresent(By.xpath(taskPath));
    }

    private boolean attemptPagination(String sampleText) {
        int pageNum = 1;
        int maxPages = 50;

        System.out.println("[PERF] Overdue.attemptPagination() - navigating through pages...");
        while (pageNum <= maxPages) {
            // Try to click on page number (2, 3, 4, etc)
            if (pageNum > 1) {
                try {
                    String pageButtonXPath = "//a[contains(@data-cspid,'link_EIM_OverdueTasks_GoToPage" + pageNum + "_id')]";
                    long clickStart = System.currentTimeMillis();
                    waits.waitForElementToBeClickableAndClick(By.xpath(pageButtonXPath));
                    long clickEnd = System.currentTimeMillis();
                    System.out.println("[PERF] Overdue.attemptPagination() - clicked page " + pageNum + ": " + (clickEnd - clickStart) + "ms");

                    // Wait for page to fully load - wait for table to be visible
                    try {
                        waits.waitForElementVisibility(By.xpath("//table[contains(@id,'EIM_OverdueTasks_listTable')]"), 10);
                    } catch (Exception e) {
                        System.out.println("[PERF] Overdue.attemptPagination() - warning: table not visible after page click");
                    }
                } catch (Exception e) {
                    System.out.println("[PERF] Overdue.attemptPagination() - page " + pageNum + " button not found, reached last page");
                    break;
                }
            }

            // Search for task on current page
            String taskPath = "//table[contains(@id,'EIM_OverdueTasks_listTable')]//a[contains(text(),'" + sampleText + "')]";
            if (utils.isElementPresent(By.xpath(taskPath))) {
                System.out.println("[PERF] Overdue.attemptPagination() - ✓ FOUND on page " + pageNum);
                return true;
            }

            System.out.println("[PERF] Overdue.attemptPagination() - task not found on page " + pageNum);
            pageNum++;
        }

        System.out.println("[PERF] Overdue.attemptPagination() - task not found on any page");
        return false;
    }

    public void getTaskDescriptionFromFirstAvailableTask() {
        waits.waitForElementVisibility(getHeader());
        String taskDescription = firstTaskDescription.getText();
        scenarioDataContainer.putValue("taskDescription", taskDescription);
    }

    public void selectFirstAvailableTask() {
        waits.waitForElementToBeClickableAndClick(firstTaskCheckbox);
    }

    public void selectCreatedTask() {
        String createdTaskText = scenarioDataContainer.getValue("sampleText");
        String checkboxPath = "//td[contains(@class,'overdueUrlLink')]/a[contains(text(),'" + createdTaskText
                + "')]/ancestor::tr//label";
        waits.waitForElementToBeClickableAndClick(By.xpath(checkboxPath));
    }

    public void clickTrashIcon() {
        waits.waitForElementToBeClickableAndClick(trashIcon);
    }

    public boolean isCorrectTaskPresent() {
        try {
            Thread.sleep(5000);
        } catch (InterruptedException e) {
            Thread.currentThread().interrupt();
        }
        String path = "//td[contains(@class,'Task')]/a[contains(text(),'"
                + scenarioDataContainer.getValue("taskDescription") + "')]";
        return utils.isElementPresent(By.xpath(path));
    }

    public void clickMarkAsDoneHyperlink() {
        waits.waitForElementToBeClickableAndClick(markAsDoneHyperlink);
    }

    public void markCreatedTaskAsDone() {
        final String createdTaskText = scenarioDataContainer.getValue("sampleText");
        System.out.println("[Overdue.markCreatedTaskAsDone] looking for task: '" + createdTaskText + "'");

        final String tableXPath = "//table[contains(@id,'EIM_OverdueTasks_listTable')]";
        waits.waitForElementVisibility(By.xpath(tableXPath), 15);

        // Match on the exact link text OR the 'Description: <text>' title to avoid partial matches.
        final String rowXPath = tableXPath
                + "//td[contains(@class,'overdueUrlLink')]"
                + "/a[normalize-space(.)='" + createdTaskText + "'"
                + " or @title='Description: " + createdTaskText + "'"
                + " or contains(@title,'" + createdTaskText + "')]"
                + "/ancestor::tr[1]";

        // Pagination controls for the single Overdue list.
        final String activePageXPath = "//form[contains(@data-cspid,'formPagination_EIM_OverdueTasks')]"
                + "//span[contains(@class,'currentPageNumber')]";
        final String firstPageXPath = "//a[@data-cspid='link_EIM_OverdueTasks_GoToPage1_id']";
        final String nextPageXPath = "//a[@data-cspid='link_EIM_OverdueTasks_GoToNextPage_id']";

        // Start from page 1 (a GoToPage1 link is only present when we are NOT on page 1).
        if (utils.isElementPresent(By.xpath(firstPageXPath))) {
            waits.waitForElementToBeClickableAndClick(By.xpath(firstPageXPath));
            waitForActivePage(activePageXPath, 1);
        }

        // Walk forward page by page via 'Go To Next Page' (absent on the last page).
        final int maxPages = 50;
        for (int page = 1; page <= maxPages; page++) {
            if (utils.isElementPresent(By.xpath(rowXPath))) {
                System.out.println("[Overdue.markCreatedTaskAsDone] found on page " + page);
                markRowAsDone(rowXPath);
                return;
            }
            if (!utils.isElementPresent(By.xpath(nextPageXPath))) {
                break; // last page reached
            }
            waits.waitForElementToBeClickableAndClick(By.xpath(nextPageXPath));
            // Wait until the next page is actually active (AJAX content swapped in) before scanning.
            waitForActivePage(activePageXPath, page + 1);
            System.out.println("[Overdue.markCreatedTaskAsDone] not on page " + page + ", advanced");
        }
        throw new org.openqa.selenium.NoSuchElementException(
                "Created Overdue task not found in the task list: '" + createdTaskText + "'");
    }

    /** Best-effort wait until the pagination indicator shows the given page number. */
    private void waitForActivePage(String activePageXPath, int pageNum) {
        try {
            waits.waitForElementVisibility(
                    By.xpath(activePageXPath + "[normalize-space(.)='" + pageNum + "']"), 10);
        } catch (Exception ignored) {
            // proceed and still attempt the row check
        }
    }

    private void markRowAsDone(String rowXPath) {
        final WebElement row = driver.findElement(By.xpath(rowXPath));
        final WebElement checkbox = row.findElement(By.xpath(".//input[@type='checkbox']"));
        if (checkbox.getAttribute("disabled") != null) {
            System.out.println("[Overdue.markRowAsDone] WARNING: checkbox disabled - row may be locked");
        }
        selectRowCheckbox(checkbox);

        final By doneButton = By.xpath("//a[contains(@id,'EIM_CaseTask_Done')]"
                + " | //span[contains(@id,'EIM_CaseTask_Done')]");
        waits.waitForElementToBeClickableAndClick(doneButton);
        System.out.println("[Overdue.markRowAsDone] clicked 'Mark as Done'");
    }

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

    public void accessTaskDetails() {
        waits.waitForElementToBeClickableAndClick(firstTaskDescription);
    }

    public void accessCreatedTaskDetails() {
        final String createdTaskText = scenarioDataContainer.getValue("sampleText");
        System.out.println("[Overdue.accessCreatedTaskDetails] looking for task: '" + createdTaskText + "'");

        final String tableXPath = "//table[contains(@id,'EIM_OverdueTasks_listTable')]";
        waits.waitForElementVisibility(By.xpath(tableXPath), 5);

        final String linkXPath = tableXPath
                + "//td[contains(@class,'overdueUrlLink')]"
                + "/a[normalize-space(.)='" + createdTaskText + "'"
                + " or @title='Description: " + createdTaskText + "'"
                + " or contains(@title,'" + createdTaskText + "')]";

        final String activePageXPath = "//form[contains(@data-cspid,'formPagination_EIM_OverdueTasks')]"
                + "//span[contains(@class,'currentPageNumber')]";
        final String firstPageXPath = "//a[@data-cspid='link_EIM_OverdueTasks_GoToPage1_id']";
        final String nextPageXPath = "//a[@data-cspid='link_EIM_OverdueTasks_GoToNextPage_id']";

        if (utils.isElementPresent(By.xpath(firstPageXPath))) {
            waits.waitForElementToBeClickableAndClick(By.xpath(firstPageXPath));
            waitForActivePage(activePageXPath, 1);
        }

        final int maxPages = 50;
        for (int page = 1; page <= maxPages; page++) {
            if (utils.isElementPresent(By.xpath(linkXPath))) {
                System.out.println("[Overdue.accessCreatedTaskDetails] found on page " + page);
                waits.waitForElementToBeClickableAndClick(By.xpath(linkXPath));
                return;
            }
            if (!utils.isElementPresent(By.xpath(nextPageXPath))) {
                break; // last page reached
            }
            waits.waitForElementToBeClickableAndClick(By.xpath(nextPageXPath));
            waitForActivePage(activePageXPath, page + 1);
            System.out.println("[Overdue.accessCreatedTaskDetails] not on page " + page + ", advanced");
        }
        throw new org.openqa.selenium.NoSuchElementException(
                "Created Overdue task not found in the task list: '" + createdTaskText + "'");
    }

    public boolean isCorrectStatusPresent(String status) {
        String path = "//select[contains(@name,'STATUS_ID')]/option[contains(@selected,'selected')]"
                + "[contains(text(),'" + status + "')]";
        return utils.isElementPresent(By.xpath(path));
    }

    public void clickMarkAsToDoHyperlink() {
        waits.waitForElementToBeClickableAndClick(markAsToDoHyperlink);
    }

    public boolean isWorkflowActionCompletedLabelPresent() {
        return utils.isElementPresent(workflowActionCompletedLabel);
    }

    public void accessFirstTaskDetails() {
        waits.waitForElementToBeClickableAndClick(firstAvailableOverdueTask);
    }

    public void accessFirstTaskDetailsOfTaskAssignedToUser(String user) {
        for (int i = 3; i < 14; i++) {
            String userPath = "//table/tbody/tr[" + i + "]/td[8]/span[contains(text(),'" + user + "')]";
            waits.waitForElementVisibility(overdueTaskSection);
            if (utils.isElementPresent(By.xpath(userPath))) {
                String descriptionPath = "//table/tbody/tr[" + i + "]/td[6]/a";
                waits.waitForElementToBeClickableAndClick(By.xpath(descriptionPath));
                break;
            }
        }
    }

    public boolean isToDoStatusPresent() {
        return utils.isElementPresent(toDoStatus);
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

    public void createANewOverdueTaskIfThereIsNoOverdueTaskAdded() {
        if (utils.isElementPresent(noRowsFoundLabel)) {
            waits.waitForElementToBeClickableAndClick(newTaskButton);
            String uniqueText = "00" + utils.getTextWithUniqueTimestamp("Test text");
            descriptionField.sendKeys(uniqueText);
            scenarioDataContainer.putValue("sampleText", uniqueText);
            waits.waitForElementToBeClickableAndClick(saveButton);
        }
    }

    public void createANewOverdueTaskIfThereIsNoOverdueTaskAssignedToUserAdded(String user) {
        if (utils.isElementPresent(noRowsFoundLabel)) {
            waits.waitForElementToBeClickableAndClick(newTaskButton);
            String uniqueText = utils.getTextWithUniqueTimestamp("Test text");
            descriptionField.sendKeys(uniqueText);
            scenarioDataContainer.putValue("sampleText", uniqueText);
            waits.waitForElementToBeClickableAndClick(saveButton);
        } else {
            for (int i = 3; i < 14; i++) {
                String userPath = "//table/tbody/tr[" + i + "]/td[6][contains(text(),'" + user + "')]";
                waits.waitForElementVisibility(overdueTaskSection);
                if (!utils.isElementPresent(By.xpath(userPath))) {
                    waits.waitForElementToBeClickableAndClick(newTaskButton);
                    String uniqueText = utils.getTextWithUniqueTimestamp("Test text");
                    descriptionField.sendKeys(uniqueText);
                    scenarioDataContainer.putValue("sampleText", uniqueText);
                    waits.waitForElementToBeClickableAndClick(saveButton);
                }
                break;
            }
        }
    }
}