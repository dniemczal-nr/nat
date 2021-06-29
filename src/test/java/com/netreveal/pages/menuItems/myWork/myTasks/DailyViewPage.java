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

    @FindBy(xpath = "//span[contains(@id,'Delete')][contains(@id,'Task')]")
    private WebElement deleteButton;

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
    private WebElement taskSection;

    @FindBy(xpath = "//div[contains(text(), 'locked')]")
    private WebElement lockedWarning;

    @FindBy(xpath = "//a[contains(@id,'back')]")
    private WebElement backButton;

    @FindBy(xpath = "//a[contains(@id,'interactiveListTable_next')]")
    private WebElement nextResultPage;

    @FindBy(xpath = "(//table/tbody/tr/td[contains(@class,'Task')]/a)[1]")
    private WebElement firstTask;

    @FindBy(xpath = "(//table/tbody/tr/th[4])[1]")
    private WebElement descriptionColumn;

    @FindBy(xpath = "//a[@title='Go To Next Page ']")
    private WebElement nextPageButton;

    @FindBy(xpath = "//div[@id='load']")
    private WebElement loading;

    public static DailyViewPage initMyTasksDailyViewPage() {
        return new DailyViewPage().get();
    }

    public void createNewTask() {
        Thread currentThread = Thread.currentThread();
        waits.waitForElementToBeClickableAndClick(newTaskButton);
        String uniqueText = utils.getTextWithUniqueTimestamp("BEAST text");
        descriptionField.sendKeys(uniqueText);
        scenarioDataContainer.putValue("taskDescription" + currentThread.getId(), uniqueText);
        waits.waitForElementToBeClickableAndClick(saveButton);
    }

    public boolean isNewTaskPresent() {
        String sampleText = scenarioDataContainer.getValue("sampleText");
        String path = "//td[contains(@class,'Task')]//a[contains(text(),'" + sampleText + "')]";
        boolean isNextPagePresent = utils.isElementPresent(nextPageButton);
        if (!isNextPagePresent) {
            return utils.isElementPresent(By.xpath(path));
        } else {
            while (isNextPagePresent) {
                System.out.println(path);
                System.out.println(utils.isElementPresent(By.xpath(path)));
                if (utils.isElementPresent(By.xpath(path))) {
                    return utils.isElementPresent(By.xpath(path));
                }
                if (utils.isElementPresent(nextPageButton) && nextPageButton.isDisplayed()) {
                    nextPageButton.click();
                    waits.waitForElementInvisibility(loading);
                }
                isNextPagePresent = utils.isElementPresent(nextPageButton);
            }
        }
        return utils.isElementPresent(By.xpath(path));
    }

    public void selectFirstAvailableTask() {
        waits.waitForElementToBeClickableAndClick(firstTaskCheckbox);
    }

    public void selectFirstNotLockedTask() {
        boolean found = false;
        while (!found) {
            for (int i = 3; i < 23; i++) {
                By firstNotLockedTaskPath = By.xpath("//table[contains(@id,'ListTask')]/tbody/tr[" + i
                        + "][not(.//img)]/td");
                By firstTask = By.xpath("(//table/tbody/tr/td[contains(@class,'TaskDaily')]/a)[1]");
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
        String taskDescription = driver.findElement(By.xpath("//table/tbody/tr[" + i + "]/td[4]/a"))
                .getText();
        scenarioDataContainer.putValue("taskDescription" + currentThread.getId(), taskDescription);
        return taskDescription;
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
        String path = "//td[contains(@class,'TaskDaily')]/a[contains(text(),'"
                + scenarioDataContainer.getValue("taskDescription") + "')]";
        return utils.isElementPresent(By.xpath(path));
    }

    public void changeTaskStatus(String status) {
        if (status.equals("Done") || status.equals("done")) {
            waits.waitForElementToBeClickableAndClick(markAsDoneHyperlink);
        } else if (status.equals("To Do") || status.equals("to do") || status.equals("To do")) {
            waits.waitForElementToBeClickableAndClick(markAsToDoHyperlink);
        }
    }

    public void accessFirstTaskDetails() {
        waits.waitForElementToBeClickableAndClick(firstTaskDescription);
    }

    public void accessFirstTaskDetailsOfTaskAssignedToUser(String user) {
        for (int i = 3; i < 14; i++) {
            String userPath = "//table/tbody/tr[" + i + "]/td[6][contains(text(),'" + user + "')]";
            waits.waitForElementVisibility(taskSection);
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
        Thread currentThread = Thread.currentThread();
        String uniqueText = utils.getTextWithUniqueTimestamp("BEAST text");
        editableDescriptionField.sendKeys(uniqueText);
        scenarioDataContainer.putValue("sampleText" + currentThread.getId(), uniqueText);
        waits.waitForElementToBeClickableAndClick(saveWhileEditingButton);
    }

    public boolean isTaskDescriptionContainsRememberedText() {
        Thread currentThread = Thread.currentThread();
        String path = "//textarea[contains(@id,'EditDescription')][contains(text(),'"
                + scenarioDataContainer.getValue("sampleText" + currentThread.getId()) + "')]";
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
        String path = "//span[contains(@class,'DelegatedTo')][contains(text(),'" + user + "')]";
        return utils.isElementPresent(By.xpath(path));
    }

    public void createANewDailyTaskIfThereIsNoDailyTaskAdded() {
        if (utils.isElementPresent(noRowsFoundLabel)) {
            waits.waitForElementToBeClickableAndClick(newTaskButton);
            String uniqueText = utils.getTextWithUniqueTimestamp("BEAST text");
            descriptionField.sendKeys(uniqueText);
            scenarioDataContainer.putValue("sampleText", uniqueText);
            waits.waitForElementToBeClickableAndClick(saveButton);
        }
    }

    public void createANewDailyTaskIfThereIsNoDailyTaskAssignedToUserAdded(String user) {
        if (utils.isElementPresent(noRowsFoundLabel)) {
            waits.waitForElementToBeClickableAndClick(newTaskButton);
            String uniqueText = utils.getTextWithUniqueTimestamp("BEAST text");
            descriptionField.sendKeys(uniqueText);
            scenarioDataContainer.putValue("sampleText", uniqueText);
            waits.waitForElementToBeClickableAndClick(saveButton);
        } else {
            for (int i = 3; i < 14; i++) {
                String userPath = "//table/tbody/tr[" + i + "]/td[6][contains(text(),'" + user + "')]";
                waits.waitForElementVisibility(taskSection);
                if (utils.isElementPresent(By.xpath(userPath))) {
                    break;
                } else {
                    waits.waitForElementToBeClickableAndClick(newTaskButton);
                    String uniqueText = utils.getTextWithUniqueTimestamp("BEAST text");
                    descriptionField.sendKeys(uniqueText);
                    scenarioDataContainer.putValue("sampleText", uniqueText);
                    waits.waitForElementToBeClickableAndClick(saveButton);
                }
            }
        }
    }

    public void accessFirstNotLockedTaskAssignedToUser(String user) {
        boolean found = false;
        while (!found) {
            for (int i = 3; i < 23; i++) {
                By firstNotLockedUserPath = By.xpath("(//table[contains(@id,'ListTask')]/tbody/tr[" + i
                        + "][not(.//img)]/td[6][contains(text(),'" + user + "')])[1]");
                By firstTask = By.xpath("(//table/tbody/tr/td[contains(@class,'TaskDaily')]/a)[1]");
                By firstNotLockedDescriptionPath = By.xpath("(//table/tbody/tr[" + i + "]/td[4]/a)[1]");
                waits.waitForElementToBeClickable(firstTask);
                while (!utils.isElementPresent(firstNotLockedUserPath) && i == 22) {
                    waits.waitForElementToBeClickableAndClick(nextResultPage);
                }
                if (utils.isElementPresent(firstNotLockedUserPath)) {
                    waits.waitForElementToBeClickableAndClick(firstNotLockedDescriptionPath);
                    if (utils.isElementPresent(lockedWarning)) {
                        backButton.click();
                    } else {
                        found = true;
                        break;
                    }
                }
            }
        }
    }

    public void accessRememberedTaskDetails() {
        Thread currentThread = Thread.currentThread();
        String rememberedTaskDescription = scenarioDataContainer.getValue("taskDescription"
                + currentThread.getId());
        By rememberedTask = By.xpath("//table/tbody/tr/td/a[contains(text(),'" + rememberedTaskDescription + "')]");
        waits.waitForElementToBeClickableAndClick(rememberedTask);
    }

    public void getTaskDescriptionFromTaskDetails() {
        Thread currentThread = Thread.currentThread();
        String taskDescription = editableDescriptionField.getText();
        scenarioDataContainer.putValue("taskDescription" + currentThread.getId(), taskDescription);
    }

    public void clickDeleteButton() {
        waits.waitForElementToBeClickableAndClick(deleteButton);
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
                String path = "//td[contains(@class,'Task')]/a[contains(text(),'"
                        + scenarioDataContainer.getValue("taskDescription" + currentThread.getId()) + "')]";
                waits.waitForElementVisibility(descriptionColumn);
                found = utils.isElementPresent(By.xpath(path));
                String nextPagePath = "//a[contains(@onclick,'GotoPage')][contains(text(),'" + i + "')]";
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
}