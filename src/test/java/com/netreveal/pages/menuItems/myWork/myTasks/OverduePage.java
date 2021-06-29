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

    @FindBy(xpath = "//span[contains(@id,'Delete')][contains(@id,'Task')]")
    private WebElement deleteButton;

    @FindBy(xpath = "//span[contains(@id,'Task_Done')]")
    private WebElement markAsDoneHyperlink;

    @FindBy(xpath = "//span[contains(@id,'Task_ToDo')]")
    private WebElement markAsToDoHyperlink;

    @FindBy(xpath = "//div[contains(@class,'success')][contains(text(),'Workflow action completed')]")
    private WebElement workflowActionCompletedLabel;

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

    @FindBy(xpath = "//div[contains(text(), 'locked')]")
    private WebElement lockedWarning;

    @FindBy(xpath = "//a[contains(@title,'Go To Next Page')]")
    private WebElement nextResultPage;

    @FindBy(xpath = "(//table/tbody/tr/td[contains(@class,'Task')]/a)[1]")
    private WebElement firstTask;

    @FindBy(xpath = "(//table/tbody/tr/th[6])[1]")
    private WebElement descriptionColumn;

    public void createNewOverdueTask() {
        Thread currentThread = Thread.currentThread();
        waits.waitForElementToBeClickableAndClick(newTaskButton);
        String uniqueText = utils.getTextWithUniqueTimestamp("BEAST text");
        descriptionField.sendKeys(uniqueText);
        scenarioDataContainer.putValue("taskDescription" + currentThread.getId(), uniqueText);
        waits.waitForElementToBeClickableAndClick(saveButton);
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

    public boolean isRememberedTaskPresent() {
        Thread currentThread = Thread.currentThread();
        int i = 2;
        boolean found = false;
        while (!found) {
            if (utils.isElementPresent(noRowsFoundLabel)) {
                break;
            } else {
                waits.waitForElementVisibility(firstTask);
                String nextPagePath = "//a[contains(@onclick,'GotoPage')][contains(text(),'" + i + "')]";
                String path = "//td[contains(@class,'Task')]/a[contains(text(),'"
                        + scenarioDataContainer.getValue("taskDescription" + currentThread.getId()) + "')]";
                waits.waitForElementVisibility(descriptionColumn);
                found = utils.isElementPresent(By.xpath(path));
                if (found) {
                    break;
                } else if (utils.isElementPresent(By.xpath(nextPagePath))) {
                    waits.waitForElementToBeClickableAndClick(By.xpath(nextPagePath));
                    if (utils.isElementPresent(noRowsFoundLabel)) {
                        break;
                    } else {
                        String currentPagePath = "//span[contains(@class,'currentPageNumber')][contains(text(),'"
                                + i + "')]";
                        waits.waitForElementVisibility(By.xpath(currentPagePath));
                    }
                } else {
                    break;
                }
                i++;
            }
        }
        return found;
    }

    public void clickMarkAsDoneHyperlink() {
        waits.waitForElementToBeClickableAndClick(markAsDoneHyperlink);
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
        waits.waitForElementToBeClickableAndClick(firstTask);
    }

    public void accessFirstTaskDetailsOfTaskAssignedToUser(String user) {
        for (int i = 3; i < 14; i++) {
            String userPath = "//table/tbody/tr[" + i + "]/td[8][contains(text(),'" + user + "')]";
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
        Thread currentThread = Thread.currentThread();
        String uniqueText = utils.getTextWithUniqueTimestamp("BEAST text");
        editableDescriptionField.sendKeys(uniqueText);
        scenarioDataContainer.putValue("sampleText" + currentThread.getId(), uniqueText);
        waits.waitForElementToBeClickableAndClick(updateTaskButton);
    }

    public boolean isTaskDescriptionContainsRememberedText() {
        Thread currentThread = Thread.currentThread();
        String path = "//textarea[contains(@id,'EditDescription')][contains(text(),'"
                + scenarioDataContainer.getValue("sampleText" + currentThread.getId()) + "')]";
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
        String path = "//span[contains(@class,'DelegatedTo')][contains(text(),'" + user + "')]";
        return utils.isElementPresent(By.xpath(path));
    }

    public void createANewOverdueTaskIfThereIsNoOverdueTaskAdded() {
        if (utils.isElementPresent(noRowsFoundLabel)) {
            waits.waitForElementToBeClickableAndClick(newTaskButton);
            String uniqueText = utils.getTextWithUniqueTimestamp("BEAST text");
            descriptionField.sendKeys(uniqueText);
            scenarioDataContainer.putValue("sampleText", uniqueText);
            waits.waitForElementToBeClickableAndClick(saveButton);
        }
    }

    public void createANewOverdueTaskIfThereIsNoOverdueTaskAssignedToUserAdded(String user) {
        if (utils.isElementPresent(noRowsFoundLabel)) {
            waits.waitForElementToBeClickableAndClick(newTaskButton);
            String uniqueText = utils.getTextWithUniqueTimestamp("BEAST text");
            descriptionField.sendKeys(uniqueText);
            scenarioDataContainer.putValue("sampleText", uniqueText);
            waits.waitForElementToBeClickableAndClick(saveButton);
        } else {
            for (int i = 3; i < 14; i++) {
                String userPath = "//table/tbody/tr[" + i + "]/td[6][contains(text(),'" + user + "')]";
                waits.waitForElementVisibility(overdueTaskSection);
                if (utils.isElementPresent(By.xpath(userPath))) {
                    break;
                } else {
                    waits.waitForElementToBeClickableAndClick(newTaskButton);
                    String uniqueText = utils.getTextWithUniqueTimestamp("BEAST text");
                    descriptionField.sendKeys(uniqueText);
                    scenarioDataContainer.putValue("sampleText", uniqueText);
                    waits.waitForElementToBeClickableAndClick(saveButton);
                    break;
                }
            }
        }
    }

    public void accessFirstNotLockedOverdueTaskAssignedToUser(String user) {
        boolean found = false;
        while (!found) {
            for (int i = 3; i < 23; i++) {
                By firstNotLockedUserPath = By.xpath("(//table[contains(@id,'OverdueTasks_list')]/tbody/tr[" + i
                        + "][not(.//img)]/td[8][contains(text(),'" + user + "')])[1]");
                By firstTask = By.xpath("(//table/tbody/tr/td[contains(@class,'Task')]/a)[1]");
                By firstNotLockedDescriptionPath = By.xpath("(//table/tbody/tr[" + i + "]/td[6]/a)[1]");
                waits.waitForElementToBeClickable(firstTask);
                while (!utils.isElementPresent(firstNotLockedUserPath) && i == 22) {
                    waits.waitForElementToBeClickableAndClick(nextResultPage);
                }
                if (utils.isElementPresent(firstNotLockedUserPath)) {
                    waits.waitForElementToBeClickableAndClick(firstNotLockedDescriptionPath);
                    if (utils.isElementPresent(lockedWarning)) {
                        clickBackButton();
                    } else {
                        found = true;
                        break;
                    }
                }
            }
        }
    }

    public void selectFirstNotLockedTask() {
        boolean found = false;
        while (!found) {
            for (int i = 3; i < 23; i++) {
                By firstNotLockedTaskPath = By.xpath("//table[contains(@id,'OverdueTasks')]/tbody/tr[" + i
                        + "][not(.//img)]/td");
                By firstNotLockedCheckboxPath = By.xpath("//table/tbody/tr[" + i + "]/td[1]/input");
                waits.waitForElementToBeClickable(firstTask);
                while (!utils.isElementPresent(firstNotLockedTaskPath) && i == 22) {
                    waits.waitForElementToBeClickableAndClick(nextResultPage);
                }
                if (utils.isElementPresent(firstNotLockedTaskPath)) {
                    waits.waitForElementToBeClickableAndClick(firstNotLockedCheckboxPath);
                    getTaskDescription(i);
                    found = true;
                    break;
                }
            }
        }
    }

    private String getTaskDescription(int i) {
        Thread currentThread = Thread.currentThread();
        String taskDescription = driver.findElement(By.xpath("//table/tbody/tr[" + i + "]/td[6]/a")).getText();
        scenarioDataContainer.putValue("taskDescription" + currentThread.getId(), taskDescription);
        return taskDescription;
    }

    public void changeTaskStatus(String status) {
        if (status.equals("Done") || status.equals("done")) {
            waits.waitForElementToBeClickableAndClick(markAsDoneHyperlink);
        } else if (status.equals("To Do") || status.equals("to do") || status.equals("To do")) {
            waits.waitForElementToBeClickableAndClick(markAsToDoHyperlink);
        }
    }

    public void accessRememberedOverdueTask() {
        Thread currentThread = Thread.currentThread();
        Boolean found = false;
        int counter = 1;
        try {
            while (!found) {
                if (utils.isElementPresent(nextResultPage)) {
                    String currentPage = "//span[contains(@class,'currentPageNumber')][contains(text(),'"
                            + counter + "')]";
                    waits.waitForElementVisibility(By.xpath(currentPage));
                }
                String path = "//td[contains(@class,'Task')]/a[contains(text(),'"
                        + scenarioDataContainer.getValue("taskDescription" + currentThread.getId()) + "')]";
                found = utils.isElementPresent(By.xpath(path));
                counter++;
                if (found) {
                    waits.waitForElementToBeClickableAndClick(By.xpath(path));
                }
                if (!found && utils.isElementPresent(nextResultPage)) {
                    waits.waitForElementToBeClickableAndClick(nextResultPage);
                }
            }
        } catch (Exception e) {
            System.out.println(e);
        }
    }

    public void getTaskDescriptionFromTaskDetails() {
        Thread currentThread = Thread.currentThread();
        String taskDescription = editableDescriptionField.getText();
        scenarioDataContainer.putValue("taskDescription" + currentThread.getId(), taskDescription);
    }

    public void clickDeleteButton() {
        waits.waitForElementToBeClickableAndClick(deleteButton);
    }
}