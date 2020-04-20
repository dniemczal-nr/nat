package com.netreveal.pages.menuItems.GroupWork;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.interactions.Actions;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.Select;

import java.sql.Timestamp;

public class AllMinorGroupsPage extends CommonNetRevealPage<AllMinorGroupsPage> {

    @FindBy(xpath = "//input[contains(@id,'CreateMinorGroupDetails_Name')]")
    private WebElement nameField;

    @FindBy(xpath = "//span[contains(@id,'Save')]")
    private WebElement saveButtonMinorGroupButton;

    @FindBy(id = "Save_spanicon")
    private WebElement saveButton;

    @FindBy(xpath = "//div[contains(text(),'Workflow action completed.')]")
    private WebElement succesfullLabel;

    @FindBy(id = "Search_spanicon")
    private WebElement searchButton;

    @FindBy(xpath = "(//td[contains(@class,'EIM_Name')]/a)[1]")
    private WebElement firstAvailableMinorGroupName;

    @FindBy(id = "EIM__uAssignMinorGroupSingle_spanicon")
    private WebElement firstAction;

    @FindBy(xpath = "//span[contains(@id,'CloseMinorgroup')]")
    private WebElement closeKeyAction;

    @FindBy(id = "EIM__uReopenMinorgroup_spanicon")
    private WebElement reopenKeyAction;

    @FindBy(id = "EIM_SearchMinorGroup__ORG_UNIT_ID")
    private WebElement organizationUnitDropDown;

    @FindBy(xpath = "//input[contains(@id,'userName')]")
    private WebElement groupNameField;

    @FindBy(xpath = "//td[contains(@class,'UserNameResults')]/a")
    private WebElement groupNameButton;

    @FindBy(xpath = "(//input[contains(@name,'checkedRow')])[1]")
    private WebElement firstAvailableCheckbox;

    @FindBy(xpath = "//a[contains(@title,'Assign Minor Group')]")
    private WebElement assignIcon;

    public static AllMinorGroupsPage initAllMinorGroupsPage() {
        return new AllMinorGroupsPage().get();
    }

    public boolean isOrgUnitOptionPresent(String option) {
        try {
            new Select(organizationUnitDropDown).selectByVisibleText(option);
            return true;
        } catch (Exception e) {
            return false;
        }
    }

    public void fillRequiredFields() {
        waits.waitForElementVisibility(getHeader());
        nameField.sendKeys("BEAST-TEST");
    }

    public void clickSaveMinorGroupButton() {
        waits.waitForElementToBeClickableAndClick(saveButtonMinorGroupButton);
    }

    public boolean isWorkflowActionCompletedLabelPresent() {
        return utils.isElementPresent(succesfullLabel);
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

    private void keyAction(WebElement action) {
        waits.waitForElementToBeClickable(firstAction);
        new Actions(driver)
                .moveToElement(firstAction)
                .pause(3000)
                .moveToElement(action)
                .click(action)
                .build()
                .perform();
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