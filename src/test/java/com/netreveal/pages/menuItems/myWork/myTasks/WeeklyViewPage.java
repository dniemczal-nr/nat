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
        String uniqueText = utils.getTextWithUniqueTimestamp("Test text");
        descriptionField.sendKeys(uniqueText);
        scenarioDataContainer.putValue("sampleText", uniqueText);
        waits.waitForElementToBeClickableAndClick(saveButton);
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
        String today = java.time.LocalDateTime.now().getDayOfWeek().toString().toLowerCase();
        String output = today.substring(0, 1).toUpperCase() + today.substring(1);
        if (output.equals("Monday")) {
            output += "s";
        }
        String id = "EIM_ListTask" + output + "_sort1";
        String myElementXPath = "//a[contains(@id, '" + id + "')]";
        String todayNextButton = "//form[contains(@onsubmit,'" + output + "')]//span[contains(@class,'chevron-right')]";
        String path = "//td[contains(@class,'Task')]//a[contains(text(),'"
                + scenarioDataContainer.getValue("sampleText") + "')]";

        boolean isTaskFound = false;

        for (int i = 1; i <= 3 && !isTaskFound; i++) {
            if (utils.isElementPresent(By.xpath(myElementXPath))) {
                waits.waitForElementToBeClickableAndClick(By.xpath(myElementXPath));
                try {
                    Thread.sleep(2000);
                } catch (InterruptedException e) {
                    throw new RuntimeException(e);
                }

                boolean isNextPagePresent = utils.isElementPresent(By.xpath(todayNextButton));
                if (!isNextPagePresent) {
                    isTaskFound = utils.isElementPresent(By.xpath(path));
                } else {
                    while (isNextPagePresent) {
                        boolean found = utils.isElementPresent(By.xpath(path));
                        if (found) {
                            isTaskFound = true;
                            break;
                        } else if (utils.isElementPresent(By.xpath(todayNextButton))) {
                            waits.waitForElementToBeClickableAndClick(By.xpath(todayNextButton));
                            Thread.sleep(2000);
                        }
                        isNextPagePresent = utils.isElementPresent(By.xpath(todayNextButton));
                    }
                }

                if (!isTaskFound) {
                    isTaskFound = utils.isElementPresent(By.xpath(path));
                }
            }
        }

        return isTaskFound;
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