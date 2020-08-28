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

    @FindBy(xpath = "(//input[contains(@name,'checkedRow')])[1]")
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

    public static DailyViewPage initMyTasksDailyViewPage() {
        return new DailyViewPage().get();
    }

    public void createNewTask() {
        waits.waitForElementToBeClickableAndClick(newTaskButton);
        String uniqueText = utils.getTextWithUniqueTimestamp("BEAST text");
        descriptionField.sendKeys(uniqueText);
        scenarioDataContainer.putValue("sampleText", uniqueText);
        waits.waitForElementToBeClickableAndClick(saveButton);
    }

    public boolean isNewTaskPresent() {
        String path = "//td[contains(@class,'TaskDaily')]/a[contains(text(),'"
                + scenarioDataContainer.getValue("sampleText") + "')]";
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

    public void accessFirstTaskDetailsOfTaskAssignedToUser(String user) {
        for (int i = 3; i < 14; i++) {
            String userPath = "//table/tbody/tr[" + i + "]/td[6][contains(text(),'"
                    + replaceUserNameWitchAssignmentUserName(user) + "')]";
            waits.waitForElementVisibility(listOfTaskSection);
            if (utils.isElementPresent(By.xpath(userPath))) {
                String descriptionPath = "//table/tbody/tr[" + i + "]/td[4]/a";
                waits.waitForElementToBeClickableAndClick(By.xpath(descriptionPath));
                break;
            }
        }
    }

    private String replaceUserNameWitchAssignmentUserName(String user) {
        switch (user) {
            case "quality_assurance":
                return "ISP Quality Assurance";
            case "quality_assurance_local":
                return "ISP Quality Assurance Local";
            case "aml_governance":
                return "ISP Governance Audit";
            case "aml_governance2":
                return "ISP Governance2";
            case "group_delegate":
                return "ISP Delegate";
            case "reviewer":
                return "ISP Reviewer";
            case "assistant_relationship_manager":
                return "ISP Assistant Relationship Manager";
            case "relationship_manager":
                return "ISP Relationship Manager";
            case "general_manager":
                return "ISP General Manager";
            case "aml_analyst":
                return "ISP AML Analyst";
            case "aml_officer":
                return "ISP AML Officer";
            case "it_administrator_monitoring":
                return "ISP IT Administrator Monitoring";
            case "it_administrator_dispositive":
                return "ISP IT Administrator Dispositive";
            case "l1_analyst":
                return "ISP L1 Analyst";
            case "l1_analyst_external_cc":
                return "ISP L1 Analyst - external CC";
            case "l1_supervisor":
                return "";
            case "l1_supervisor_external_cc":
                return "ISP L1 Supervisor - external CC";
            case "l2_supervisor":
                return "ISP L2 Supervisor";
            case "l2_analyst":
                return "ISP L2 Analyst";
            case "competence_center_manager":
                return "ISP Competence Center Manager";
            case "aml_officer_head_office":
                return "ISP AML Officer Head Office";
            case "qa_team":
                return "ISP QA Team";
            case "first_level_controls":
                return "ISP First level Controls";
            case "compliance_audit":
                return "Compliance Audit";
            case "sars_head_office_function":
                return "ISP SARs Head Office Function";
            default:
                return "";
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
        String uniqueText = utils.getTextWithUniqueTimestamp("BEAST text");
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
                String userPath = "//table/tbody/tr[" + i + "]/td[6][contains(text(),'"
                        + replaceUserNameWitchAssignmentUserName(user) + "')]";
                waits.waitForElementVisibility(listOfTaskSection);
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
}