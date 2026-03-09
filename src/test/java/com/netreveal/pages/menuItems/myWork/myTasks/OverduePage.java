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

    public void createNewOverdueTask() {
        waits.waitForElementToBeClickableAndClick(newTaskButton);
        String uniqueText = utils.getTextWithUniqueTimestamp("Test text");
        descriptionField.sendKeys(uniqueText);
        scenarioDataContainer.putValue("sampleText", uniqueText);
        waits.waitForElementToBeClickableAndClick(saveButton);
    }

    public boolean isNewTaskPresent() throws InterruptedException {
        String sampleText = scenarioDataContainer.getValue("sampleText");

        // Wait for page to load - ensure loader disappears
        Thread.sleep(1000);

        // Wait a bit more to ensure DOM is fully rendered
        Thread.sleep(500);

        // More precise XPath targeting Overdue Tasks specifically
        String path = "//td[contains(@class,'overdueUrlLink')]//a[contains(text(),'" + sampleText + "')]";

        // First check current page with precise XPath - wait for element to be visible
        if (utils.isElementPresent(By.xpath(path))) {
            try {
                waits.waitForElementVisibility(By.xpath(path));
                return true;
            } catch (Exception e) {
                // Element found but not visible yet, continue searching
            }
        }

        // Fallback to more general XPath if specific one doesn't work
        String generalPath = "//td[contains(@class,'Task')]//a[contains(text(),'" + sampleText + "')]";
        if (utils.isElementPresent(By.xpath(generalPath))) {
            try {
                waits.waitForElementVisibility(By.xpath(generalPath));
                return true;
            } catch (Exception e) {
                // Element found but not visible yet, continue searching
            }
        }

        // Check previous pages first (in case we're on a later page)
        while (utils.isElementPresent(previousPageButton)) {
            try {
                if (!previousPageButton.isDisplayed()) {
                    break;
                }

                previousPageButton.click();
                Thread.sleep(1000);
                Thread.sleep(500);

                if (utils.isElementPresent(By.xpath(path))) {
                    waits.waitForElementVisibility(By.xpath(path));
                    return true;
                }

                if (utils.isElementPresent(By.xpath(generalPath))) {
                    waits.waitForElementVisibility(By.xpath(generalPath));
                    return true;
                }

                // If we reach the first page, start going forward
                if (!utils.isElementPresent(previousPageButton) || !previousPageButton.isDisplayed()) {
                    break;
                }
            } catch (Exception e) {
                // Error while going backwards, start forward search
                break;
            }
        }

        // Now search forward from current position
        if (!utils.isElementPresent(nextPageButton)) {
            return false;
        }

        // Check next pages
        while (utils.isElementPresent(nextPageButton)) {
            try {
                if (!nextPageButton.isDisplayed()) {
                    break;
                }

                nextPageButton.click();
                Thread.sleep(1000);
                Thread.sleep(500);

                if (utils.isElementPresent(By.xpath(path))) {
                    waits.waitForElementVisibility(By.xpath(path));
                    return true;
                }

                if (utils.isElementPresent(By.xpath(generalPath))) {
                    waits.waitForElementVisibility(By.xpath(generalPath));
                    return true;
                }

                // Check if button still exists
                if (!utils.isElementPresent(nextPageButton) || !nextPageButton.isDisplayed()) {
                    break;
                }
            } catch (Exception e) {
                break;
            }
        }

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

    public void accessTaskDetails() {
        waits.waitForElementToBeClickableAndClick(firstTaskDescription);
    }

    public void accessCreatedTaskDetails() {
        String createdTaskText = scenarioDataContainer.getValue("sampleText");
        String taskPath = "//td[contains(@class,'overdueUrlLink')]/a[contains(text(),'" + createdTaskText + "')]";
        waits.waitForElementToBeClickableAndClick(By.xpath(taskPath));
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
            String uniqueText = utils.getTextWithUniqueTimestamp("Test text");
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