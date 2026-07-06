package com.netreveal.pages.menuItems.myWork.myTasks;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class DailyViewPage extends CommonNetRevealPage<DailyViewPage> {

    @FindBy(xpath = "//span[contains(@id,'CaseTaskNewTask')]")
    private WebElement newTaskButton;

    @FindBy(xpath = "//textarea[contains(@id,'TaskDescription')]")
    private WebElement descriptionField;

    @FindBy(xpath = "//span[contains(@id,'Save')]")
    private WebElement saveButton;

    @FindBy(xpath = "(//table[contains(@id,'EIM_ListTask_listTable')]/tbody//label)[1]")
    private WebElement firstTaskCheckbox;

    @FindBy(xpath = "//span[contains(@id,'DeleteTask')]")
    private WebElement trashIcon;

    @FindBy(xpath = "(//td[contains(@class,'TaskDaily')]/a)[1]")
    private WebElement firstTaskDescription;

    @FindBy(xpath = "//span[contains(@id,'CaseTaskDone')]")
    private WebElement markAsDoneHyperlink;

    @FindBy(xpath = "//span[contains(@id,'CaseTaskToDo')]")
    private WebElement markAsToDoHyperlink;

    @FindBy(xpath = "//textarea[contains(@id,'EditDescription')]")
    private WebElement editableDescriptionField;

    @FindBy(xpath = "//span[contains(@id,'UpdateWeeklyTask')]")
    private WebElement saveWhileEditingButton;

    @FindBy(xpath = "//div[@class='success'][contains(text(),'Workflow action completed')]")
    private WebElement workflowActionCompletedLabel;

    @FindBy(xpath = "//span[contains(@id,'DelegateWeeklyTaskTo')]")
    private WebElement delegateToButton;

    @FindBy(xpath = "//input[contains(@id,'userName')]")
    private WebElement userNameTextArea;

    @FindBy(xpath = "//span[contains(@id,'Search')][contains(text(),'Search')]")
    private WebElement searchButton;

    @FindBy(xpath = "(//td[contains(@class,'UserNameResults')]/a)[1]")
    private WebElement userGroupResult;

    @FindBy(xpath = "//div[contains(text(),'no rows found')]")
    private WebElement noRowsFoundLabel;

    @FindBy(xpath = "//div[contains(@class,'screenCellContent')]/div[contains(@id,'ListTask')]")
    private WebElement listOfTaskSection;

    @FindBy(xpath = "//a[@title='Go To Next Page']")
    private WebElement nextPageButton;

    @FindBy(xpath = "//a[@title='Go To Previous Page']")
    private WebElement previousPageButton;

    @FindBy(xpath = "//div[@id='load']")
    private WebElement loading;

    public static DailyViewPage initMyTasksDailyViewPage() {
        return new DailyViewPage().get();
    }

    public void createNewTask() {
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

    public boolean isNewTaskPresent() {
        long startTime = System.currentTimeMillis();
        String sampleText = scenarioDataContainer.getValue("sampleText");

        System.out.println("[PERF] Daily.isNewTaskPresent() - START");
        System.out.println("[PERF] Daily.isNewTaskPresent() - Looking for task with text: '" + sampleText + "'");

        // Wait for workflow action completed message (CFG-20009)
        System.out.println("[PERF] Daily.isNewTaskPresent() - waiting for 'Workflow action completed' message...");
        try {
            String workflowMessageXPath = "//div[contains(@class,'success')]//p[contains(text(),'Workflow action completed')] | //div[contains(@class,'success')][contains(text(),'Workflow action completed')]";
            waits.waitForElementVisibility(By.xpath(workflowMessageXPath), 10);
            System.out.println("[PERF] Daily.isNewTaskPresent() - ✓ Workflow action completed message appeared");
        } catch (Exception e) {
            System.out.println("[PERF] Daily.isNewTaskPresent() - warning: workflow message not found, continuing search");
        }

        // Wait a bit more for page to refresh
        try {
            Thread.sleep(500);
        } catch (InterruptedException e) {
            Thread.currentThread().interrupt();
        }

        // Try sorting first
        System.out.println("[PERF] Daily.isNewTaskPresent() - attempting sort strategy...");
        boolean foundAfterSort = attemptSort(sampleText);
        if (foundAfterSort) {
            long endTime = System.currentTimeMillis();
            System.out.println("[PERF] Daily.isNewTaskPresent() - ✓ FOUND after sort: " + (endTime - startTime) + "ms");
            return true;
        }

        // Fallback: try pagination through pages
        System.out.println("[PERF] Daily.isNewTaskPresent() - sort failed, attempting fallback pagination strategy...");
        boolean foundInPagination = attemptPagination(sampleText);
        if (foundInPagination) {
            long endTime = System.currentTimeMillis();
            System.out.println("[PERF] Daily.isNewTaskPresent() - ✓ FOUND via pagination: " + (endTime - startTime) + "ms");
            return true;
        }

        long endTime = System.currentTimeMillis();
        System.out.println("[PERF] Daily.isNewTaskPresent() - ✗ NOT FOUND: " + (endTime - startTime) + "ms");
        System.out.println("[PERF] Daily.isNewTaskPresent() - searched for: '" + sampleText + "'");
        return false;
    }

    private boolean attemptSort(String sampleText) {
        // Sort by Description column - do it 2 times to ensure task is visible
        for (int sortIteration = 1; sortIteration <= 2; sortIteration++) {
            System.out.println("[PERF] Daily.attemptSort() - iteration " + sortIteration);
            try {
                // Click Description column to select it
                String sortLinkXPath = "//a[contains(@data-cspid,'_DESCRIPTION')]";
                waits.waitForElementToBeClickableAndClick(By.xpath(sortLinkXPath));
                System.out.println("[PERF] Daily.attemptSort() - clicked Description column");

                Thread.sleep(300);

                // Click Sort button
                String sortButtonXPath = "//a[contains(@id,'sort') and contains(@id,'SortButton')]";
                waits.waitForElementToBeClickableAndClick(By.xpath(sortButtonXPath));
                System.out.println("[PERF] Daily.attemptSort() - clicked Sort button");

                // Wait for sort to complete
                Thread.sleep(700);
            } catch (Exception e) {
                System.out.println("[PERF] Daily.attemptSort() - warning: iteration " + sortIteration + " failed");
            }
        }

        // Search for task on current page (after sorting)
        System.out.println("[PERF] Daily.attemptSort() - searching on current page after sort");
        String taskPath = "//table[contains(@id,'EIM_ListTask_listTable')]//a[contains(text(),'" + sampleText + "')]";
        System.out.println("[PERF] Daily.attemptSort() - XPath: " + taskPath);

        return utils.isElementPresent(By.xpath(taskPath));
    }

    private boolean attemptPagination(String sampleText) {
        int pageNum = 1;
        int maxPages = 50;

        System.out.println("[PERF] Daily.attemptPagination() - navigating through pages...");
        while (pageNum <= maxPages) {
            // Try to click on page number (2, 3, 4, etc)
            if (pageNum > 1) {
                try {
                    String pageButtonXPath = "//a[contains(@data-cspid,'link_EIM_ListTask_GoToPage" + pageNum + "_id')]";
                    long clickStart = System.currentTimeMillis();
                    waits.waitForElementToBeClickableAndClick(By.xpath(pageButtonXPath));
                    long clickEnd = System.currentTimeMillis();
                    System.out.println("[PERF] Daily.attemptPagination() - clicked page " + pageNum + ": " + (clickEnd - clickStart) + "ms");

                    // Wait for page to fully load - wait for table to be visible
                    try {
                        waits.waitForElementVisibility(By.xpath("//table[contains(@id,'EIM_ListTask_listTable')]"), 10);
                    } catch (Exception e) {
                        System.out.println("[PERF] Daily.attemptPagination() - warning: table not visible after page click");
                    }
                } catch (Exception e) {
                    System.out.println("[PERF] Daily.attemptPagination() - page " + pageNum + " button not found, reached last page");
                    break;
                }
            }

            // Search for task on current page
            String taskPath = "//table[contains(@id,'EIM_ListTask_listTable')]//a[contains(text(),'" + sampleText + "')]";
            if (utils.isElementPresent(By.xpath(taskPath))) {
                System.out.println("[PERF] Daily.attemptPagination() - ✓ FOUND on page " + pageNum);
                return true;
            }

            System.out.println("[PERF] Daily.attemptPagination() - task not found on page " + pageNum);
            pageNum++;
        }

        System.out.println("[PERF] Daily.attemptPagination() - task not found on any page");
        return false;
    }

    public void selectFirstAvailableTask() {
        waits.waitForElementToBeClickableAndClick(firstTaskCheckbox);
    }

    public void selectCreatedTask() {
        String createdTaskText = scenarioDataContainer.getValue("sampleText");
        String checkboxPath = "//td[contains(@class,'TaskDaily')]/a[contains(text(),'" + createdTaskText
                + "')]/ancestor::tr//label";
        waits.waitForElementToBeClickableAndClick(By.xpath(checkboxPath));
    }

    public void clickTrashIcon() {
        waits.waitForElementToBeClickableAndClick(trashIcon);
    }

    public void getTaskDescriptionFromFirstAvailableTask() {
        waits.waitForElementVisibility(getHeader());
        String taskDescription = firstTaskDescription.getText();
        scenarioDataContainer.putValue("taskDescription", taskDescription);
    }

    public boolean isCorrectTaskPresent() {
        try {
            Thread.sleep(5000);
        } catch (InterruptedException e) {
            Thread.currentThread().interrupt();
        }
        String path = "//td[contains(@class,'TaskDaily')]/a[contains(text(),'"
                + scenarioDataContainer.getValue("taskDescription") + "')]";
        return utils.isElementPresent(By.xpath(path));
    }

    public void clickMarkAsDoneHyperlink() {
        waits.waitForElementToBeClickableAndClick(markAsDoneHyperlink);
    }

    public void markCreatedTaskAsDone() {
        final String createdTaskText = scenarioDataContainer.getValue("sampleText");
        System.out.println("[Daily.markCreatedTaskAsDone] looking for task: '" + createdTaskText + "'");

        final String tableXPath = "//table[contains(@id,'EIM_ListTask_listTable')]";
        waits.waitForElementVisibility(By.xpath(tableXPath), 15);

        // Match on the exact link text OR the 'Description: <text>' title to avoid partial matches.
        final String rowXPath = tableXPath
                + "//td[contains(@class,'TaskDaily')]"
                + "/a[normalize-space(.)='" + createdTaskText + "'"
                + " or @title='Description: " + createdTaskText + "'"
                + " or contains(@title,'" + createdTaskText + "')]"
                + "/ancestor::tr[1]";

        // Pagination controls for the single Daily list.
        final String activePageXPath = "//form[contains(@data-cspid,'formPagination_EIM_ListTask')]"
                + "//span[contains(@class,'currentPageNumber')]";
        final String firstPageXPath = "//a[@data-cspid='link_EIM_ListTask_GoToPage1_id']";
        final String nextPageXPath = "//a[@data-cspid='link_EIM_ListTask_GoToNextPage_id']";

        // Start from page 1 (a GoToPage1 link is only present when we are NOT on page 1).
        if (utils.isElementPresent(By.xpath(firstPageXPath))) {
            waits.waitForElementToBeClickableAndClick(By.xpath(firstPageXPath));
            waitForActivePage(activePageXPath, 1);
        }

        // Walk forward page by page via 'Go To Next Page' (absent on the last page).
        final int maxPages = 50;
        for (int page = 1; page <= maxPages; page++) {
            if (utils.isElementPresent(By.xpath(rowXPath))) {
                System.out.println("[Daily.markCreatedTaskAsDone] found on page " + page);
                markRowAsDone(rowXPath);
                return;
            }
            if (!utils.isElementPresent(By.xpath(nextPageXPath))) {
                break; // last page reached
            }
            waits.waitForElementToBeClickableAndClick(By.xpath(nextPageXPath));
            // Wait until the next page is actually active (AJAX content swapped in) before scanning.
            waitForActivePage(activePageXPath, page + 1);
            System.out.println("[Daily.markCreatedTaskAsDone] not on page " + page + ", advanced");
        }
        throw new org.openqa.selenium.NoSuchElementException(
                "Created Daily task not found in the task list: '" + createdTaskText + "'");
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

    /**
     * Ticks the checkbox of the row matched by {@code rowXPath} and clicks the list's
     * 'Mark as Done' toolbar button.
     */
    private void markRowAsDone(String rowXPath) {
        final WebElement row = driver.findElement(By.xpath(rowXPath));
        final WebElement checkbox = row.findElement(By.xpath(".//input[@type='checkbox']"));
        if (checkbox.getAttribute("disabled") != null) {
            System.out.println("[Daily.markRowAsDone] WARNING: checkbox disabled - row may be locked");
        }
        selectRowCheckbox(checkbox);

        final By doneButton = By.xpath("//a[contains(@id,'EIM_CaseTaskDone')]"
                + " | //span[contains(@id,'CaseTaskDone')]");
        waits.waitForElementToBeClickableAndClick(doneButton);
        System.out.println("[Daily.markRowAsDone] clicked 'Mark as Done'");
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

    public void accessFirstTaskDetails() {
        waits.waitForElementToBeClickableAndClick(firstTaskDescription);
    }

    public void accessCreatedTaskDetails() {
        String createdTaskText = scenarioDataContainer.getValue("sampleText");
        System.out.println("[PERF] Daily.accessCreatedTaskDetails() - looking for: '" + createdTaskText + "'");

        // Wait for workflow action completed message before searching
        try {
            final String workflowXPath = "//div[contains(@class,'success')]"
                    + "//p[contains(text(),'Workflow action completed')]"
                    + " | //div[contains(@class,'success')]"
                    + "[contains(text(),'Workflow action completed')]";
            waits.waitForElementVisibility(By.xpath(workflowXPath), 15);
            System.out.println("[PERF] Daily.accessCreatedTaskDetails() - workflow message appeared");
        } catch (Exception e) {
            System.out.println("[PERF] Daily.accessCreatedTaskDetails() - workflow message not found, continuing");
        }

        try {
            Thread.sleep(500);
        } catch (InterruptedException ie) {
            Thread.currentThread().interrupt();
        }

        // Try to find task on current page first
        String taskPath = "//table[contains(@id,'EIM_ListTask_listTable')]"
                + "//td[contains(@class,'urlLink')]/a[contains(text(),'" + createdTaskText + "')]";
        if (utils.isElementPresent(By.xpath(taskPath))) {
            System.out.println("[PERF] Daily.accessCreatedTaskDetails() - FOUND on page 1, clicking...");
            waits.waitForElementToBeClickableAndClick(By.xpath(taskPath));
            return;
        }

        // If not found, try pagination
        int pageNum = 2;
        final int maxPages = 50;
        while (pageNum <= maxPages) {
            System.out.println("[PERF] Daily.accessCreatedTaskDetails() - checking page " + pageNum);
            try {
                final String pageXPath = "//a[@data-cspid='link_EIM_ListTask_GoToPage" + pageNum + "_id']";
                waits.waitForElementToBeClickableAndClick(By.xpath(pageXPath));
                try {
                    Thread.sleep(300);
                } catch (InterruptedException ie) {
                    Thread.currentThread().interrupt();
                }
            } catch (Exception e) {
                System.out.println("[PERF] Daily.accessCreatedTaskDetails() - no page "
                        + pageNum + ", done");
                break;
            }

            if (utils.isElementPresent(By.xpath(taskPath))) {
                System.out.println("[PERF] Daily.accessCreatedTaskDetails() - FOUND on page "
                        + pageNum + ", clicking...");
                waits.waitForElementToBeClickableAndClick(By.xpath(taskPath));
                return;
            }
            pageNum++;
        }
        System.out.println("[PERF] Daily.accessCreatedTaskDetails() - Created task not found.");
    }

    public void accessFirstTaskDetailsOfTaskAssignedToUser(String user) {
        for (int i = 3; i < 14; i++) {
            String userPath = "//table/tbody/tr[" + i + "]/td[6]/span[contains(text(),'" + user + "')]";
            waits.waitForElementVisibility(listOfTaskSection);
            if (utils.isElementPresent(By.xpath(userPath))) {
                String descriptionPath = "//table/tbody/tr[" + i + "]/td[4]/a";
                waits.waitForElementToBeClickableAndClick(By.xpath(descriptionPath));
                break;
            }
        }
    }

    public boolean isCorrectTaskStatusPresent(String status) {
        String path = "//select[contains(@id,'STATUS_ID')]/option[contains(@selected,'selected')]"
                + "[contains(text(),'" + status + "')]";
        return utils.isElementPresent(By.xpath(path));
    }

    public void clickMarkAsToDoHyperlink() {
        waits.waitForElementToBeClickableAndClick(markAsToDoHyperlink);
    }

    public void updateTaskDescription() {
        waits.waitForElementVisibility(editableDescriptionField);
        editableDescriptionField.clear();
        String uniqueText = utils.getTextWithUniqueTimestamp("Test text");
        editableDescriptionField.sendKeys(uniqueText);
        scenarioDataContainer.putValue("sampleText", uniqueText);
        waits.waitForElementToBeClickableAndClick(saveWhileEditingButton);
    }

    public boolean isTaskDescriptionContainsTextEnteredDuringUpdating() {
        String path = "//textarea[contains(@id,'EditDescription')][contains(text(),'"
                + scenarioDataContainer.getValue("sampleText") + "')]";
        return utils.isElementPresent(By.xpath(path));
    }

    public boolean isWorkflowActionCompletedLabelPresent() {
        return utils.isElementPresent(workflowActionCompletedLabel);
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

    public void createANewDailyTaskIfThereIsNoDailyTaskAdded() {
        if (utils.isElementPresent(noRowsFoundLabel)) {
            waits.waitForElementToBeClickableAndClick(newTaskButton);
            String uniqueText = utils.getTextWithUniqueTimestamp("Test text");
            descriptionField.sendKeys(uniqueText);
            scenarioDataContainer.putValue("sampleText", uniqueText);
            waits.waitForElementToBeClickableAndClick(saveButton);
        }
    }

    public void createANewDailyTaskIfThereIsNoDailyTaskAssignedToUserAdded(String user) {
        if (utils.isElementPresent(noRowsFoundLabel)) {
            waits.waitForElementToBeClickableAndClick(newTaskButton);
            String uniqueText = utils.getTextWithUniqueTimestamp("Test text");
            descriptionField.sendKeys(uniqueText);
            scenarioDataContainer.putValue("sampleText", uniqueText);
            waits.waitForElementToBeClickableAndClick(saveButton);
        } else {
            for (int i = 3; i < 14; i++) {
                String userPath = "//table/tbody/tr[" + i + "]/td[6][contains(text(),'" + user + "')]";
                waits.waitForElementVisibility(listOfTaskSection);
                if (utils.isElementPresent(By.xpath(userPath))) {
                    break;
                } else {
                    waits.waitForElementToBeClickableAndClick(newTaskButton);
                    String uniqueText = utils.getTextWithUniqueTimestamp("Test text");
                    descriptionField.sendKeys(uniqueText);
                    scenarioDataContainer.putValue("sampleText", uniqueText);
                    waits.waitForElementToBeClickableAndClick(saveButton);
                }
            }
        }
    }
}