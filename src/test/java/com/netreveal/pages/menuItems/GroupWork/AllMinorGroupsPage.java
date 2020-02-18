package com.netreveal.pages.menuItems.GroupWork;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.interactions.Actions;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.Select;

public class AllMinorGroupsPage extends CommonNetRevealPage<AllMinorGroupsPage> {

    @FindBy(id = "EIM_CreateMinorGroupDetails_1__EIM_CreateMinorGroupDetails_Name_2")
    private WebElement nameField;

    @FindBy(id = "EIM_CreateMinorGroupDetails_1EIM_CreateMinorGroupDetails_btnSave2_spanicon")
    private WebElement saveButtonMinorGroupButton;

    @FindBy(id = "Save_spanicon")
    private WebElement saveButton;

    @FindBy(xpath = "//div[contains(text(),'Workflow action completed.')]")
    private WebElement succesfullLabel;

    @FindBy(id = "Search_spanicon")
    private WebElement searchButton;

    @FindBy(xpath = "(//td[@class='cell_EIM_Name']/a)[1]")
    private WebElement firstAvailableMinorGroupName;

    @FindBy(id = "EIM__uAssignMinorGroupSingle_spanicon")
    private WebElement firstAction;

    @FindBy(id = "EIM__uCloseMinorgroup_spanicon")
    private WebElement closeKeyAction;

    @FindBy(id = "EIM__uReopenMinorgroup_spanicon")
    private WebElement reopenKeyAction;

    @FindBy(id = "EIM_SearchMinorGroup__ORG_UNIT_ID")
    private WebElement organizationUnitDropDown;

    @FindBy(xpath = "//input[@id='EIM_searchEIMUser_1__EIM_searchEIMUser_userName_6']")
    private WebElement groupNameField;

    @FindBy(xpath = "//td[@class='cell_EIM_UserNameResults']/a")
    private WebElement groupNameButton;

    @FindBy(xpath = "//textarea[@id='EIM_MinorGroupSummaryDetails__EIM_CreateMinorGroupDetails_Desc_1']")
    private WebElement descriptionField;

    @FindBy(id = "EIM_MinorGroupSummaryDetailsEIM_MinorGroupSummaryDetails_Save2_spanicon")
    private WebElement updateMinorGroupDetailsButton;

    @FindBy(id = "EIM_ViewMinorGroupOptionPanelEIM_MinorGroupNotes3_spanicon")
    private WebElement noteButton;

    @FindBy(id = "EIM_View_MinorGroupNotesEIM__MinorGroup_AddNote_Popup1_spanicon")
    private WebElement addNoteButton;

    @FindBy(xpath = "//span[@class='ui-dialog-title'][contains(text(),'Add Note')]")
    private WebElement addNoteHeader;

    @FindBy(id = "EIM__MinorGroup_AddNote__EIM_MinorGroup_AddNote_Note")
    private WebElement addNoteTextarea;

    @FindBy(id = "EIM__MinorGroup_AddNoteEIM__MinorGroup_AddNote_Save20_spanicon")
    private WebElement saveNoteButton;

    private String sampleText = "BEAST edit";

    private String sampleNote = "BEAST note";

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
        String path = "//a[@id='EIM_MinorGroupKeyWorkflowActionstab'][contains(text(),'" + status + "')]";
        return utils.isElementPresent(By.xpath(path));
    }

    public void selectStatus(String status) {
        String path = "//select[@id=\"EIM_SearchMinorGroup__STATUS_CODE\"]/option[contains(text(),\'" + status + "\')]";
        waits.waitForElementToBeClickableAndClick(By.xpath(path));
    }

    public void clickSearch() {
        waits.waitForElementToBeClickableAndClick(searchButton);
    }

    public void selectFirstAvailableMinorGroup() {
        waits.waitForElementToBeClickableAndClick(firstAvailableMinorGroupName);
    }

    public void selectAlertAction(String action) {
        switch (action.toLowerCase()) {
            case "close":
                waits.waitForElementToBeClickableAndClick(closeKeyAction);
                waits.waitForElementToBeClickableAndClick(saveButton);
                break;
            case "assign":
                waits.waitForElementToBeClickableAndClick(firstAction);
                break;
            case "reopen":
                waits.waitForElementToBeClickableAndClick(reopenKeyAction);
                waits.waitForElementToBeClickableAndClick(saveButton);
                break;
            default:
                System.out.println("Action not found");
                break;
        }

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

    public void fillDescriptionField() {
        descriptionField.sendKeys(sampleText);
        waits.waitForElementToBeClickableAndClick(updateMinorGroupDetailsButton);
    }

    public boolean isTextEnteredDuringEditionPresent() {
        String updatedDescriptionFieldPath = "//textarea[contains(text(),'" + sampleText + "')]";
        return utils.isElementPresent(By.xpath(updatedDescriptionFieldPath));
    }

    public void selectNoteButton() {
        waits.waitForElementToBeClickableAndClick(noteButton);
    }

    public void selectAddNoteButton() {
        waits.waitForElementToBeClickableAndClick(addNoteButton);
    }

    public void writeNote() {
        waits.waitForElementVisibility(addNoteHeader);
        addNoteTextarea.sendKeys(sampleNote);
    }

    public void saveNote() {
        waits.waitForElementToBeClickableAndClick(saveNoteButton);
    }

    public boolean isAppropriateNotePresent() {
        String path = "//textarea[@class=' defaultMemo readOnly'][contains(text(),'" + sampleNote + "')]";
        return utils.isElementPresent(By.xpath(path));
    }
}