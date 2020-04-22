package com.netreveal.pages.menuItems.myWork.myTasks;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.sql.Timestamp;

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

    @FindBy(xpath = "(//td[contains(@class,'check')]/input[contains(@type,'checkbox')])[1]")
    private WebElement firstTaskCheckbox;

    @FindBy(xpath = "//span[contains(@id,'Task_Delete')]/img")
    private WebElement trashIcon;

    @FindBy(xpath = "//span[contains(@id,'Task_Done')]")
    private WebElement markAsDoneHyperlink;

    @FindBy(xpath = "//span[contains(@id,'Task_ToDo')]")
    private WebElement markAsToDoHyperlink;

    @FindBy(xpath = "//div[contains(@class,'success')][contains(text(),'Workflow action completed')]")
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

    private Timestamp timestamp = new Timestamp(System.currentTimeMillis());

    private String sampleDescription = "BEAST description " + timestamp;

    public void createNewOverdueTask() {
        waits.waitForElementToBeClickableAndClick(newTaskButton);
        descriptionField.sendKeys(sampleDescription);
        waits.waitForElementToBeClickableAndClick(saveButton);
    }

    public boolean isNewTaskPresent() {
        String path = "//td[@class='cell_EIM_Task_overdueUrlLink']/a[contains(text(),'" + sampleDescription + "')]";
        return utils.isElementPresent(By.xpath(path));
    }

    public void getTaskDescriptionFromFirstAvailableTask() {
        waits.waitForElementVisibility(getHeader());
        String taskDescription = firstTaskDescription.getText();
        scenarioDataContainer.putValue("taskDescription", taskDescription);
    }

    public void selectFirstAvailableTask() {
        waits.waitForElementToBeClickableAndClick(firstTaskCheckbox);
    }

    public void clickTrashIcon() {
        waits.waitForElementToBeClickableAndClick(trashIcon);
    }

    public boolean isCorrectTaskPresent() {
        waits.waitForElementVisibility(getHeader());
        String path = "//td[@class='cell_EIM_Task_overdueUrlLink']/a[contains(text(),'"
                + scenarioDataContainer.getValue("taskDescription") + "')]";
        return utils.isElementPresent(By.xpath(path));
    }

    public void clickMarkAsDoneHyperlink() {
        waits.waitForElementToBeClickableAndClick(markAsDoneHyperlink);
    }

    public void accessTaskDetails() {
        waits.waitForElementToBeClickableAndClick(firstTaskDescription);
    }

    public boolean isCorrectStatusPresent(String status) {
        String path = "//select[@id='EIM_EditWeeklyTask__STATUS_ID']/option[@selected='selected']"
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

    public boolean isToDoStatusPresent() {
        return utils.isElementPresent(toDoStatus);
    }

    public void updateTaskDescription() {
        waits.waitForElementVisibility(editableDescriptionField);
        editableDescriptionField.clear();
        editableDescriptionField.sendKeys(sampleDescription);
        scenarioDataContainer.putValue("sampleDescription", sampleDescription);
        waits.waitForElementToBeClickableAndClick(updateTaskButton);
    }

    public boolean isTaskDescriptionContainsTextEnteredDuringUpdating() {
        String path = "//textarea[@id='EIM_EditWeeklyTask__EIM_EditDescription_1'][contains(text(),'"
                + scenarioDataContainer.getValue("sampleDescription") + "')]";
        return utils.isElementPresent(By.xpath(path));
    }

    public void delegateTaskToUser(String user) {
        waits.waitForElementToBeClickableAndClick(delegateToButton);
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