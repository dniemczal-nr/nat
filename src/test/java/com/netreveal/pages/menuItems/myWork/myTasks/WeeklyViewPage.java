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

    @FindBy(xpath = "(//tr[contains(@id,'Monday')]/td/input[contains(@type,'checkbox')])[1]")
    private WebElement firstMondayTask;

    @FindBy(xpath = "(//tr[contains(@id,'Tuesday')]/td/input[contains(@type,'checkbox')])[1]")
    private WebElement firstTuesdayTask;

    @FindBy(xpath = "(//tr[contains(@id,'Wednesday')]/td/input[contains(@type,'checkbox')])[1]")
    private WebElement firstWednesdayTask;

    @FindBy(xpath = "(//tr[contains(@id,'Thursday')]/td/input[contains(@type,'checkbox')])[1]")
    private WebElement firstThursdayTask;

    @FindBy(xpath = "(//tr[contains(@id,'Friday')]/td/input[contains(@type,'checkbox')])[1]")
    private WebElement firstFridayTask;

    @FindBy(xpath = "//span[contains(@id,'Delete')][contains(@id,'Task')]")
    private WebElement deleteButton;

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

    @FindBy(xpath = "//div[contains(@class,'success')][contains(text(),'Workflow action completed')]")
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

    @FindBy(xpath = "//tr[contains(@id,'ListTask')]")
    private WebElement taskRecord;

    @FindBy(xpath = "//a[contains(@title,'Go To Next Page')]")
    private WebElement nextResultPage;

    @FindBy(xpath = "(//table/tbody/tr/td[contains(@class,'Task')]/a)[1]")
    private WebElement firstTask;

    @FindBy(xpath = "//div[contains(text(),'locked')]")
    private WebElement lockedWarning;

    @FindBy(xpath = "//a[contains(@id,'back')]")
    private WebElement backButton;

    @FindBy(xpath = "(//table/tbody/tr/th[4])[1]")
    private WebElement descriptionColumn;

    @FindBy(xpath = "//div[contains(@id,'Monday')]//div[contains(text(),'no rows found')]")
    private WebElement mondayNoRowsFoundLabel;

    public void createNewWeeklyTask() {
        Thread currentThread = Thread.currentThread();
        waits.waitForElementToBeClickableAndClick(newTaskButton);
        String uniqueText = utils.getTextWithUniqueTimestamp("BEAST text");
        descriptionField.sendKeys(uniqueText);
        scenarioDataContainer.putValue("taskDescription" + currentThread.getId(), uniqueText);
        waits.waitForElementToBeClickableAndClick(saveButton);
    }

    public boolean isNewTaskPresent() {
        String path = "//td[contains(@class,'Task')]/a[contains(text(),'"
                + scenarioDataContainer.getValue("taskDescription") + "')]";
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

    private String getTaskDescription(int i) {
        Thread currentThread = Thread.currentThread();
        String taskDescription = driver.findElement(By.xpath("//table/tbody/tr[" + i + "]/td[4]/a")).getText();
        scenarioDataContainer.putValue("taskDescription" + currentThread.getId(), taskDescription);
        return taskDescription;
    }

    public void selectFirstNotLockedTask() {
        boolean found = false;
        while (!found) {
            for (int i = 2; i < 7; i++) {
                By firstNotLockedTaskPath = By.xpath("//table[contains(@id,'ListTaskMonday')]/tbody/tr[" + i
                        + "][not(.//img)]/td");
                By firstNotLockedCheckboxPath = By.xpath("//table/tbody/tr[" + i + "]/td[1]/input");
                waits.waitForElementToBeClickable(firstTask);
                while (!utils.isElementPresent(firstNotLockedTaskPath) && i == 6) {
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

    public void clickMarkAsDoneHyperlink() {
        waits.waitForElementToBeClickableAndClick(mondayMarkAsDoneHyperlink);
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


    public void accessRememberedTaskDetails() {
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

    public boolean isWorkflowActionCompletedLabelPreent() {
        return utils.isElementPresent(workflowActionCompletedLabel);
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

    public boolean isWorkflowActionCompletedLabelPresent() {
        return utils.isElementPresent(workflowActionCompletedLabel);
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

    public void createANewWeeklyTaskIfThereIsNoWeeklyTaskAdded() {
        if (!utils.isElementPresent(taskRecord)) {
            waits.waitForElementToBeClickableAndClick(newTaskButton);
            String uniqueText = utils.getTextWithUniqueTimestamp("BEAST text");
            descriptionField.sendKeys(uniqueText);
            scenarioDataContainer.putValue("sampleText", uniqueText);
            waits.waitForElementToBeClickableAndClick(saveButton);
        }
    }

    public void changeTaskStatus(String status) {
        if (status.equals("Done") || status.equals("done")) {
            waits.waitForElementToBeClickableAndClick(mondayMarkAsDoneHyperlink);
        } else if (status.equals("To Do") || status.equals("to do") || status.equals("To do")) {
            waits.waitForElementToBeClickableAndClick(mondayMarkAsToDoHyperlink);
        }
    }

    public void getTaskDescriptionFromTaskDetails() {
        Thread currentThread = Thread.currentThread();
        String taskDescription = editableDescriptionField.getText();
        scenarioDataContainer.putValue("taskDescription" + currentThread.getId(), taskDescription);
    }

    public void accessFirstNotLockedTask() {
        boolean found = false;
        while (!found) {
            for (int i = 2; i < 7; i++) {
                By firstNotLockedTaskDescriptionPath = By.xpath("//table[contains(@id,'ListTaskMonday')]/tbody/tr[" + i
                        + "][not(.//img)]/td/a");
                waits.waitForElementToBeClickable(firstTask);
                found = utils.isElementPresent(firstNotLockedTaskDescriptionPath);
                if (!utils.isElementPresent(firstNotLockedTaskDescriptionPath) && i == 6) {
                    waits.waitForElementToBeClickableAndClick(nextResultPage);
                } else if (found) {
                    waits.waitForElementToBeClickableAndClick(firstNotLockedTaskDescriptionPath);
                    if (utils.isElementPresent(lockedWarning)) {
                        backButton.click();
                    } else {
                        break;
                    }
                }
            }
        }
    }

    public void clickDeleteButton() {
        waits.waitForElementToBeClickableAndClick(deleteButton);
    }

    public boolean isRememberedTaskPresent() {
        Thread currentThread = Thread.currentThread();
        int i = 2;
        boolean found = false;
        while (!found) {
            if (utils.isElementPresent(mondayNoRowsFoundLabel)) {
                break;
            } else {
                waits.waitForElementVisibility(firstTask);
                String nextPagePath = "//a[contains(@onclick,'GotoPage')][contains(@onclick,'Monday')]"
                        + "[contains(text(),'" + i + "')]";
                String path = "//tr[contains(@id,'Monday')]/td[contains(@class,'Task')]/a[contains(text(),'"
                        + scenarioDataContainer.getValue("taskDescription" + currentThread.getId()) + "')]";
                waits.waitForElementVisibility(descriptionColumn);
                found = utils.isElementPresent(By.xpath(path));
                if (found) {
                    break;
                } else if (utils.isElementPresent(By.xpath(nextPagePath))) {
                    waits.waitForElementToBeClickableAndClick(By.xpath(nextPagePath));
                    if (utils.isElementPresent(mondayNoRowsFoundLabel)) {
                        break;
                    } else {
                        String currentPagePath = "//form[contains(@onsubmit,'Monday')]"
                                + "//span[contains(@class,'currentPageNumber')][contains(text(),'" + i + "')]";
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
}