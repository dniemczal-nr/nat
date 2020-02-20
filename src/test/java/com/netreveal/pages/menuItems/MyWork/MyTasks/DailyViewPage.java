package com.netreveal.pages.menuItems.MyWork.MyTasks;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.sql.Timestamp;

public class DailyViewPage extends CommonNetRevealPage<DailyViewPage> {

    @FindBy(id = "EIM_ListTaskEIM_CaseTaskNewTask1_spanicon")
    private WebElement newTaskButton;

    @FindBy(xpath = "//textarea[@id='EIM_CreateNewTask__EIM_TaskDescription']")
    private WebElement descriptionField;

    @FindBy(id = "Save_spanicon")
    private WebElement saveButton;

    @FindBy(xpath = "(//input[@name='checkedRow3116'])[1]")
    private WebElement firstTaskCheckbox;

    @FindBy(id = "EIM_ListTaskEIM_DeleteTask0_spanicon")
    private WebElement trashIcon;

    @FindBy(xpath = "(//td[@class='cell_EIM_TaskDaily_urlLink']/a)[1]")
    private WebElement firstTaskDescription;

    @FindBy(id = "EIM_ListTaskEIM_CaseTaskDone2_spanicon")
    private WebElement markAsDoneHyperlink;

    @FindBy(id = "EIM_ListTaskEIM_CaseTaskToDo3_spanicon")
    private WebElement markAsToDoHyperlink;

    @FindBy(xpath = "//textarea[@id='EIM_EditWeeklyTask__EIM_EditDescription_1']")
    private WebElement editableDescriptionField;

    @FindBy(id = "EIM_EditWeeklyTaskEIM_UpdateWeeklyTask1_spanicon")
    private WebElement saveWhileEditingButton;

    @FindBy(xpath = "//div[@class='success'][contains(text(),'Workflow action completed')]")
    private WebElement workflowActionCompletedLabel;

    @FindBy(id = "EIM_EditWeeklyTaskEIM_DelegateWeeklyTaskTo2_spanicon")
    private WebElement delegateToButton;

    @FindBy(id = "EIM_EditDelegatedTaskEIM_DelegateWeeklyTaskTo_12_spanicon")
    private WebElement analystDelegateToButton;

    @FindBy(xpath = "//input[@id='EIM_searchEIMUser_2__EIM_searchEIMUser_userName_1']")
    private WebElement userNameTextArea;

    @FindBy(id = "Search_spanicon")
    private WebElement searchButton;

    @FindBy(xpath = "(//td[@class='cell_EIM_UserNameResults_1']/a)[1]")
    private WebElement userGroupResult;

    private Timestamp timestamp = new Timestamp(System.currentTimeMillis());

    private String sampleDescription = "BEAST description " + timestamp;

    public static DailyViewPage initMyTasksDailyViewPage() {
        return new DailyViewPage().get();
    }

    public void createNewTask() {
        waits.waitForElementToBeClickableAndClick(newTaskButton);
        descriptionField.sendKeys(sampleDescription);
        waits.waitForElementToBeClickableAndClick(saveButton);
    }

    public boolean isNewTaskPresent() {
        String path = "//td[@class='cell_EIM_TaskDaily_urlLink']/a[contains(text(),'" + sampleDescription + "')]";
        return utils.isElementPresent(By.xpath(path));
    }

    public void selectFirstAvailableTask() {
        waits.waitForElementToBeClickableAndClick(firstTaskCheckbox);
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
        waits.waitForElementVisibility(getHeader());
        String path = "//td[@class='cell_EIM_TaskDaily_urlLink']/a[contains(text(),'"
                + scenarioDataContainer.getValue("taskDescription") + "')]";
        return utils.isElementPresent(By.xpath(path));
    }

    public void clickMarkAsDoneHyperlink() {
        waits.waitForElementToBeClickableAndClick(markAsDoneHyperlink);
    }

    public void accessFirstTaskDetails() {
        waits.waitForElementToBeClickableAndClick(firstTaskDescription);
    }

    public boolean isCorrectStatusPresent(String status) {
        String path = "//select[@id='EIM_EditWeeklyTask__STATUS_ID']/option[@selected='selected']"
                + "[contains(text(),'" + status + "')]";
        String analystPath = "//select[@id='EIM_EditDelegatedTask__STATUS_ID']/option[@selected='selected']"
                + "[contains(text(),'Done')]";
        return (utils.isElementPresent(By.xpath(path)) || utils.isElementPresent(By.xpath(analystPath)));
    }

    public void clickMarkAsToDoHyperlink() {
        waits.waitForElementToBeClickableAndClick(markAsToDoHyperlink);
    }

    public void updateTaskDescription() {
        waits.waitForElementVisibility(editableDescriptionField);
        editableDescriptionField.sendKeys(sampleDescription);
        scenarioDataContainer.putValue("sampleDescription", sampleDescription);
        waits.waitForElementToBeClickableAndClick(saveWhileEditingButton);
    }

    public boolean isTaskDescriptionContainsTextEnteredDuringUpdating() {
        String path = "//textarea[@id='EIM_EditWeeklyTask__EIM_EditDescription_1'][contains(text(),'"
                + scenarioDataContainer.getValue("sampleDescription") + "')]";
        return utils.isElementPresent(By.xpath(path));
    }

    public boolean isWorkflowActionCompletedLabelPresent() {
        return utils.isElementPresent(workflowActionCompletedLabel);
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