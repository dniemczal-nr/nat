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

    // ...existing code...

    public boolean isNewTaskPresent() {
        String sampleText = scenarioDataContainer.getValue("sampleText");

        // Wait for page to load before checking for task
        waits.waitForElementInvisibility(loading);

        // More precise XPath targeting Daily Tasks specifically
        String path = "//td[contains(@class,'TaskDaily')]//a[contains(text(),'" + sampleText + "')]";

        // First check current page with precise XPath
        if (utils.isElementPresent(By.xpath(path))) {
            return true;
        }

        // Fallback to more general XPath if specific one doesn't work
        String generalPath = "//td[contains(@class,'Task')]//a[contains(text(),'" + sampleText + "')]";
        if (utils.isElementPresent(By.xpath(generalPath))) {
            return true;
        }

        // Check previous pages first (in case we're on a later page)
        while (utils.isElementPresent(previousPageButton) && previousPageButton.isDisplayed()) {
            try {
                previousPageButton.click();
                waits.waitForElementInvisibility(loading);

                if (utils.isElementPresent(By.xpath(path)) || utils.isElementPresent(By.xpath(generalPath))) {
                    return true;
                }

                // If we reach the first page and still haven't found the task, start going forward
                if (!utils.isElementPresent(previousPageButton) || !previousPageButton.isDisplayed()) {
                    break;
                }
            } catch (Exception e) {
                // If error occurs while going backwards, stop and start forward search
                break;
            }
        }

        // Now search forward from current position
        if (!utils.isElementPresent(nextPageButton)) {
            return false;  // No pagination at all, task not found
        }

        // Check next pages
        while (utils.isElementPresent(nextPageButton) && nextPageButton.isDisplayed()) {
            try {
                nextPageButton.click();
                waits.waitForElementInvisibility(loading);

                if (utils.isElementPresent(By.xpath(path)) || utils.isElementPresent(By.xpath(generalPath))) {
                    return true;
                }

                // Verify pagination button still exists before next iteration
                if (!utils.isElementPresent(nextPageButton)) {
                    break;
                }
            } catch (Exception e) {
                // Stop pagination if any error occurs
                break;
            }
        }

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

    public void accessFirstTaskDetails() {
        waits.waitForElementToBeClickableAndClick(firstTaskDescription);
    }

    public void accessCreatedTaskDetails() {
        String createdTaskText = scenarioDataContainer.getValue("sampleText");
        String taskPath = "//td[contains(@class,'TaskDaily')]/a[contains(text(),'" + createdTaskText + "')]";
        waits.waitForElementToBeClickableAndClick(By.xpath(taskPath));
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