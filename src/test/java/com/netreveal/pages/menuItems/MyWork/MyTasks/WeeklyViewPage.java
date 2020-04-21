package com.netreveal.pages.menuItems.MyWork.MyTasks;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.sql.Timestamp;

public class WeeklyViewPage extends CommonNetRevealPage<WeeklyViewPage> {
    public static WeeklyViewPage initMyTasksWeeklyViewPage() {
        return new WeeklyViewPage().get();
    }

    @FindBy(id = "EIM_ListTaskMondaysEIM_TaskCreateNewMonday3_spanicon")
    private WebElement newTaskButton;

    @FindBy(xpath = "//span[contains(@id,'Save')]")
    private WebElement saveButton;

    @FindBy(xpath = "//textarea[@id='EIM_CreateNewTask__EIM_TaskDescription']")
    private WebElement descriptionField;

    @FindBy(xpath = "(//input[@name='checkedRow2422'])[1]")
    private WebElement firstMondayTask;

    @FindBy(xpath = "(//input[@name='checkedRow2980'])[1]")
    private WebElement firstTuesdayTask;

    @FindBy(xpath = "(//input[@name='checkedRow3044'])[1]")
    private WebElement firstWednesdayTask;

    @FindBy(xpath = "(//input[@name='checkedRow3152'])[1]")
    private WebElement firstThursdayTask;

    @FindBy(xpath = "(//input[@name='checkedRow2871'])[1]")
    private WebElement firstFridayTask;

    @FindBy(xpath = "(//span[@id='EIM_ListTaskMondaysEIM_CaseTask_delete_41_spanicon'])[1]")
    private WebElement mondayTrash;

    @FindBy(xpath = "(//span[@id='EIM_ListTaskTuesdayEIM_CaseTask_delete_21_spanicon'])[1]")
    private WebElement tuesdayTrash;

    @FindBy(xpath = "(//span[@id='EIM_ListTaskWednesdayEIM_CaseTask_delete_61_spanicon'])[1]")
    private WebElement wednesdayTrash;

    @FindBy(xpath = "(//span[@id='EIM_ListTaskThursdayEIM_CaseTask_delete_81_spanicon'])[1]")
    private WebElement thursdayTrash;

    @FindBy(xpath = "(//span[@id='EIM_ListTaskFridayEIM_CaseTask_delete1_spanicon'])[1]")
    private WebElement fridayTrash;

    @FindBy(xpath = "(//td[@class='cell_EIM_Task_urlLink']/a)[1]")
    private WebElement firstMondayTaskDescription;

    @FindBy(xpath = "(//td[@class='cell_EIM_Task_urlLinkTue']/a)[1]")
    private WebElement firstTuesdayTaskDescription;

    @FindBy(xpath = "(//td[@class='cell_EIM_Task_urlLinkWedn']/a)[1]")
    private WebElement firstWednesdayTaskDescription;

    @FindBy(xpath = "(//td[@class='cell_EIM_Task_urlLinkThur']/a)[1]")
    private WebElement firstThursdayTaskDescription;

    @FindBy(xpath = "(//td[@class='cell_EIM_Task_urlLinkFri']/a)[1]")
    private WebElement firstFridayTaskDescription;

    @FindBy(id = "EIM_ListTaskMondaysEIM_CaseTask_Done_42_spanicon")
    private WebElement mondayMarkAsDoneHyperlink;

    @FindBy(id = "EIM_ListTaskTuesdayEIM_CaseTask_Done_22_spanicon")
    private WebElement tuesdayMarkAsDoneHyperlink;

    @FindBy(id = "EIM_ListTaskWednesdayEIM_CaseTask_Done_62_spanicon")
    private WebElement wednesdayMarkAsDoneHyperlink;

    @FindBy(id = "EIM_ListTaskThursdayEIM_CaseTask_Done_82_spanicon")
    private WebElement thursdayMarkAsDoneHyperlink;

    @FindBy(id = "EIM_ListTaskFridayEIM_CaseTask_Done2_spanicon")
    private WebElement fridayMarkAsDoneHyperlink;

    @FindBy(id = "EIM_ListTaskMondaysEIM_CaseTask_ToDo_43_spanicon")
    private WebElement mondayMarkAsToDoHyperlink;

    @FindBy(id = "EIM_ListTaskTuesdayEIM_CaseTask_ToDo_23_spanicon")
    private WebElement tuesdayMarkAsToDoHyperlink;

    @FindBy(id = "EIM_ListTaskWednesdayEIM_CaseTask_ToDo_63_spanicon")
    private WebElement wednesdayMarkAsToDoHyperlink;

    @FindBy(id = "EIM_ListTaskThursdayEIM_CaseTask_ToDo_83_spanicon")
    private WebElement thursdayMarkAsToDoHyperlink;

    @FindBy(id = "EIM_ListTaskFridayEIM_CaseTask_ToDo3_spanicon")
    private WebElement fridayMarkAsToDoHyperlink;

    @FindBy(xpath = "//div[@class='success'][contains(text(),'Workflow action completed')]")
    private WebElement workflowActionCompletedLabel;

    @FindBy(xpath = "//textarea[@id='EIM_EditWeeklyTask__EIM_EditDescription_1']")
    private WebElement editableDescriptionField;

    @FindBy(id = "EIM_EditWeeklyTaskEIM_UpdateWeeklyTask1_spanicon")
    private WebElement saveWhileEditingButton;

    @FindBy(id = "EIM_EditWeeklyTaskEIM_DelegateWeeklyTaskTo2_spanicon")
    private WebElement delegateToButton;

    @FindBy(id = "EIM_EditDelegatedTaskEIM_DelegateWeeklyTaskTo_12_spanicon")
    private WebElement analystDelegateToButton;

    @FindBy(id = "Search_spanicon")
    private WebElement searchButton;

    @FindBy(xpath = "//input[@id='EIM_searchEIMUser_2__EIM_searchEIMUser_userName_1']")
    private WebElement userNameTextArea;

    @FindBy(xpath = "(//td[@class='cell_EIM_UserNameResults_1']/a)[1]")
    private WebElement userGroupResult;

    private Timestamp timestamp = new Timestamp(System.currentTimeMillis());

    private String sampleDescription = "BEAST description " + timestamp;

    public void createNewWeeklyTask() {
        waits.waitForElementToBeClickableAndClick(newTaskButton);
        descriptionField.sendKeys(sampleDescription);
        waits.waitForElementToBeClickableAndClick(saveButton);
    }

    public boolean isNewTaskPresent() {
        String path = "//td[@class='cell_EIM_Task_urlLink']/a[contains(text(),'" + sampleDescription + "')]";
        return utils.isElementPresent(By.xpath(path));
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
        waits.waitForElementVisibility(getHeader());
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

    public boolean isCorrectStatusPresent(String status) {
        String path = "//select[@id='EIM_EditWeeklyTask__STATUS_ID']/option[@selected='selected']"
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

    public boolean isWorkflowActionCompletedLabelPreent() {
        return utils.isElementPresent(workflowActionCompletedLabel);
    }

    public void updateTaskDescription() {
        waits.waitForElementVisibility(editableDescriptionField);
        editableDescriptionField.clear();
        editableDescriptionField.sendKeys(sampleDescription);
        scenarioDataContainer.putValue("sampleDescription", sampleDescription);
        waits.waitForElementToBeClickableAndClick(saveWhileEditingButton);
    }

    public boolean isWorkflowActionCompletedLabelPresent() {
        return utils.isElementPresent(workflowActionCompletedLabel);
    }

    public boolean isTaskDescriptionContainsTextEnteredDuringUpdating() {
        String path = "//textarea[@id='EIM_EditWeeklyTask__EIM_EditDescription_1'][contains(text(),'"
                + scenarioDataContainer.getValue("sampleDescription") + "')]";
        return utils.isElementPresent(By.xpath(path));
    }

    public void delegateTaskToUser(String user, String baseUser) {
        if (baseUser.toLowerCase().equals("aml_analyst")) {
            waits.waitForElementToBeClickableAndClick(analystDelegateToButton);
        } else {
            waits.waitForElementToBeClickableAndClick(delegateToButton);
        }
        userNameTextArea.sendKeys(user);
        waits.waitForElementToBeClickableAndClick(searchButton);
        waits.waitForElementToBeClickableAndClick(userGroupResult);
    }

    public boolean isCorrectDelegationPresent(String user, String baseUser) {
        String path;
        if (baseUser.toLowerCase().equals("aml_analyst")) {
            path = "//span[@class='pairRight fieldspan_EIM_DelegatedTo_2 '][contains(text(),'" + user + "')]";
        } else {
            path = "//span[@class='pairRight fieldspan_EIM_DelegatedTo_1 '][contains(text(),'" + user + "')]";
        }
        return utils.isElementPresent(By.xpath(path));
    }
}