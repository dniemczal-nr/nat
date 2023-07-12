package com.netreveal.pages.menuItems.groupWork;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class AllMinorGroupsPage extends CommonNetRevealPage<AllMinorGroupsPage> {

    private CommonNetRevealPage commonNetRevealPage;

    @FindBy(xpath = "//input[contains(@id,'CreateMinorGroupDetails_Name')]")
    private WebElement nameField;

    @FindBy(xpath = "//span[contains(@id,'Save')]")
    private WebElement saveButton;

    @FindBy(xpath = "//a[contains(@title,'Go To Next Page')]")
    private WebElement nextResultPage;

    @FindBy(xpath = "//div[contains(text(),'Workflow action completed.')]")
    private WebElement successfulLabel;

    @FindBy(xpath = "//span[contains(@id,'Search')][contains(text(),'Search')]")
    private WebElement searchButton;

    @FindBy(xpath = "(//td[contains(@class,'EIM_Name')][not(preceding-sibling::td/img[@alt='Row locked'])]/a)[1]")
    private WebElement firstAvailableMinorGroupName;

    @FindBy(xpath = "(//td[contains(@class,'EIM_Name')][not(following-sibling::td[contains(@class, 'NumCases')]"
            + "/span[text()='0'])][preceding-sibling::td[contains(@class, 'unlocked')]]/a)[1]")
    private WebElement firstAvailableMinorGroupNameThatHasCaseLinked;

    @FindBy(xpath = "//input[contains(@id,'userName')]")
    private WebElement groupNameField;

    @FindBy(xpath = "//td[contains(@class,'UserNameResults')]/a")
    private WebElement groupNameButton;

    @FindBy(xpath = "(//table[contains(@id,'EIM_ListMinorGroupResults_listTable')]/tbody//label)[1]")
    private WebElement firstAvailableCheckbox;

    @FindBy(xpath = "//a[contains(@title,'Assign Minor Group')]")
    private WebElement assignIcon;

    public static AllMinorGroupsPage initAllMinorGroupsPage() {
        return new AllMinorGroupsPage().get();
    }

    public void fillRequiredFields() {
        waits.waitForElementVisibility(getHeader());
        nameField.sendKeys("BEAST-TEST");
    }

    public void clickSave() {
        waits.waitForElementToBeClickableAndClick(saveButton);
    }

    public boolean isWorkflowActionCompletedLabelPresent() {
        return utils.isElementPresent(successfulLabel);
    }

    public boolean isCorrectStatusPresent(String status) {
        String path = "//a[contains(@id,'MinorGroupKeyWorkflowActions')][contains(text(),'" + status + "')]";
        return utils.isElementPresent(By.xpath(path));
    }

    public void selectStatus(String status) {
        String path = "//select[contains(@id,'STATUS_CODE')]/option[contains(text(),\'" + status + "\')]";
        waits.waitForElementToBeClickableAndClick(By.xpath(path));
    }

    public void clickSearch() {
        waits.waitForElementToBeClickableAndClick(searchButton);
    }

    public void selectFirstAvailableMinorGroup() {
        waits.waitForElementToBeClickableAndClick(firstAvailableMinorGroupName);
    }

    public void selectFirstAvailableMinorGroupNameThatHasCaseLinked() {
        goToNextPageIfNotLockedMinorGroupWithLinkedCaseIsNotPresent();
        waits.waitForElementToBeClickableAndClick(firstAvailableMinorGroupNameThatHasCaseLinked);
        commonNetRevealPage = CommonNetRevealPage.initCommonNetRevealPage();
        int counter = 0;
        while (commonNetRevealPage.isEntityLockedNotificationPresent() && counter < 5) {
            commonNetRevealPage.clickBackButton();
            goToNextPageIfNotLockedMinorGroupWithLinkedCaseIsNotPresent();
            waits.waitForElementToBeClickableAndClick(firstAvailableMinorGroupNameThatHasCaseLinked);
            counter++;
        }
    }

    public void goToNextPageIfNotLockedMinorGroupWithLinkedCaseIsNotPresent() {
        waits.waitForProcessingToFinish(processingTable);
        while (!utils.isElementPresent(firstAvailableMinorGroupNameThatHasCaseLinked)) {
            waits.waitForElementToBeClickableAndClick(nextResultPage);
        }
    }

    public void selectGroupToWhomTheAlertWillBeAssigned(String groupName) {
        String name = "%" + groupName + "%";
        groupNameField.clear();
        groupNameField.sendKeys(name);
        waits.waitForElementToBeClickableAndClick(searchButton);
        waits.waitForElementToBeClickableAndClick(groupNameButton);
        waits.waitForElementToBeClickableAndClick(saveButton);
    }

    public boolean isCorrectAssignmentPresent(String assignment) {
        String user;
        switch (assignment.toLowerCase()) {
            case "aml_officer":
                user = "ISP AML Officer";
                break;
            case "aml_analyst":
                user = "ISP AML Analyst";
                break;
            case "admin":
                user = "admin lastname";
                break;
            default:
                System.out.println("Action not found");
                user = "error";
                break;
        }
        String path = "//span[@class='pairRight fieldspan_EIM_CreateMinorGroupDetails_AssignedTo_1 '][contains(text(),'"
                + user + "')]";
        return utils.isElementPresent(By.xpath(path));
    }

    public boolean isAppropriateNotePresent() {
        String path = "//textarea[contains(text(),'" + scenarioDataContainer.getValue("sampleText") + "')]";
        return utils.isElementPresent(By.xpath(path));
    }

    public void selectFirstCheckbox() {
        waits.waitForElementToBeClickableAndClick(firstAvailableCheckbox);
    }

    public void chooseAssignIcon() {
        waits.waitForElementToBeClickableAndClick(assignIcon);
    }
}