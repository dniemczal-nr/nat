package com.netreveal.pages.other;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.TimeoutException;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.regex.Matcher;
import java.util.regex.Pattern;

public class MinorGroupDetailsPage extends CommonNetRevealPage<MinorGroupDetailsPage> {
    public static MinorGroupDetailsPage initMinorGroupDetailsPage() {
        return new MinorGroupDetailsPage().get();
    }

    private CaseDetailsPage caseDetailsPage;

    @FindBy(xpath = "//input[contains(@id,'MinorGroupDetails_Name')]")
    private WebElement minorGroupNameFromHeader;

    @FindBy(xpath = "//div[contains(@class,'warning')]/p[contains(text(),'Inactive status')]")
    private WebElement inactiveCaseStatusNotification;

    @FindBy(xpath = "//span[contains(@id,'CloseMinorgroup')]")
    private WebElement closeKeyAction;

    @FindBy(xpath = "//span[contains(@id,'AssignMinorGroupSingle')]")
    private WebElement assignKeyAction;

    @FindBy(xpath = "//a[contains(@title,'Refresh')]")
    private WebElement refreshButton;

    @FindBy(xpath = "//td[contains(@class,'ROW_LOCK')]/img")
    private WebElement lockIcon;

    @FindBy(xpath = "//span[contains(@id,'ReopenMinorgroup')]")
    private WebElement reopenKeyAction;

    @FindBy(xpath = "//span[contains(@id,'Save')]")
    private WebElement saveButton;

    @FindBy(xpath = "//div[contains(@class,'success')]/p[contains(text(),'Workflow action completed')]"
            + "| //div[contains(text(),'Workflow action completed')]")
    private WebElement succesfullLabel;

    @FindBy(xpath = "//textarea[contains(@id,'CreateMinorGroupDetails_Desc')]")
    private WebElement descriptionField;

    @FindBy(xpath = "//span[contains(@id,'MinorGroupSummaryDetails_Save')]")
    private WebElement updateMinorGroupDetailsButton;

    @FindBy(xpath = "//span[contains(@id,'ViewMinorGroupOptionPanelEIM_MinorGroupNotes')]")
    private WebElement noteButton;

    @FindBy(xpath = "//span[contains(@id,'MinorGroup_AddNote')]")
    private WebElement addNoteButton;

    @FindBy(xpath = "//span[contains(text(),'Add Note')]")
    private WebElement addNoteHeader;

    @FindBy(xpath = "//textarea[contains(@id,'MinorGroup_AddNote')]")
    private WebElement addNoteTextarea;

    @FindBy(xpath = "//span[contains(@id,'AddNote_Save')]")
    private WebElement saveNoteButton;

    @FindBy(xpath = "//span[contains(@id,'MinorGroup')]/img[contains(@alt,'Link another Case to this Minor Group')]")
    private WebElement linkAnotherCaseToThisMinorGroupButton;

    @FindBy(xpath = "//input[contains(@id,'SearchCases_CaseIdentifier')]")
    private WebElement searchCaseId;

    @FindBy(xpath = "//span[contains(@id,'Search')][contains(text(),'Search')]")
    private WebElement searchButton;

    @FindBy(xpath = "(//td[contains(@class,'CASE_IDENTIFIER')])[1]")
    private WebElement firstAvailableCaseId;

    @FindBy(xpath = "(//td[contains(@class,'SELECT_CASE')]/a)[1]")
    private WebElement firstSelectCaseName;

    @FindBy(xpath = "(//td[contains(@class,'NAME')][not(preceding-sibling::"
            + "td[contains(@class,'ROW_LOCK')]/img)]/a)[1]")
    private WebElement firstAvailableCaseName;

    @FindBy(xpath = "//div[contains(@id,'Cases_interactiveListTable')]/a[contains(@class,'previous')]")
    private WebElement previousButton;

    @FindBy(xpath = "//a[contains(@id,'Unlink')]/img")
    private WebElement unlinkIcon;

    @FindBy(xpath = "//td[contains(@class,'NAME')]/a")
    private WebElement firstCaseName;

    @FindBy(xpath = "//input[contains(@id,'SearchCases_AssignedTo')]")
    private WebElement caseAssignToField;

    @FindBy(xpath = "//input[contains(@id,'interactiveListTable_EIM_AssignedTo')]")
    private WebElement caseAssignToFieldInSubSearcher;

    @FindBy(xpath = "//p[contains(@id, 'ab-notification-description')]")
    private WebElement lockedEntityLabel;

    @FindBy(xpath = "(//table[contains(@id, 'LinkedCases')]//td[contains(@class, 'NAME')]//a)[1]")
    private WebElement firstLinkedCaseLink;

    public void getMinorGroupName() {
        waits.waitForElementVisibility(getHeader());
        String minorGroupName = minorGroupNameFromHeader.getAttribute("value");
        scenarioDataContainer.putValue("minorGroupName", minorGroupName);
    }

    public boolean isCorrectAssignmentPresent(String assignment) {
        waits.waitForElementVisibility(getHeader());
        String path = "//span[contains(@class,'AssignedTo')]/input[contains(@value,'" + assignment + "')]";
        return utils.isElementPresent(By.xpath(path));
    }

    public void selectKeyAction(String action) {
        switch (action.toLowerCase()) {
            case "close":
                waits.waitForElementToBeClickableAndClick(closeKeyAction);
                waits.waitForElementToBeClickableAndClick(saveButton);
                break;
            case "assign":
                waits.waitForElementToBeClickableAndClick(assignKeyAction);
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

    public void clickFirstLinkWithLinkedCase() {
        waits.waitForElementToBeClickableAndClick(firstLinkedCaseLink);
    }

    public void getEntityIdOfLockedMinorGroup() {
        try {
            waits.waitForElementVisibility(lockedEntityLabel);
            String regex = "'(\\d+)'";
            Pattern pattern = Pattern.compile(regex);
            Matcher matcher = pattern.matcher(lockedEntityLabel.getText());
            if (matcher.find()) {
                scenarioDataContainer.putValue("lockedEntityIdMinorGroup", matcher.group(1));
            } else {
                scenarioDataContainer.putValue("lockedEntityIdMinorGroup", "null");
            }
        } catch (TimeoutException e) {
            System.out.println("Entity is not locked");
        }
    }

    public boolean isCorrectStatusPresent(String status) {
        String path = "//a[contains(@id,'MinorGroupKeyWorkflowActions')][contains(text(),'" + status + "')]";
        return utils.isElementPresent(By.xpath(path));
    }

    public boolean isWorkflowActionCompletedLabelPresent() {
        return utils.isElementPresent(succesfullLabel);
    }

    public void fillDescriptionField() {
        waits.waitForElementVisibility(descriptionField);
        descriptionField.clear();
        String uniqueText = utils.getTextWithUniqueTimestamp("Test text");
        descriptionField.sendKeys(uniqueText);
        scenarioDataContainer.putValue("sampleText", uniqueText);
        waits.waitForElementToBeClickableAndClick(updateMinorGroupDetailsButton);
    }

    public void clickAllUnlinkIcons() {
        waits.waitForProcessingToFinish(processingTable);
        utils.clickElementUntilIsPresented(unlinkIcon, initCommonNetRevealPage().getErrorOrWarningMessageWebElement());
    }

    public void unlinkAllCasesFromMinorGroup() {
        clickAllUnlinkIcons();
        while (isInactiveCaseStatusNotificationPresent() && !utils.isElementPresent(noRecordsFound)) {
            reopenCaseToUnlinkItFromMinorGroup();
            clickAllUnlinkIcons();
        }
    }

    public void selectFirstNotLockedCase() {
        waits.waitForElementToBeClickableAndClick(firstAvailableCaseName);
    }

    public boolean isInactiveCaseStatusNotificationPresent() {
        waits.waitForProcessingToFinish(processingTable);
        return utils.isElementPresent(inactiveCaseStatusNotification);
    }

    public void reopenCaseToUnlinkItFromMinorGroup() {
        selectFirstNotLockedCase();
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.selectCaseKeyAction("Re-Open");
        caseDetailsPage.fillCommentField("Reopened to unlink from Minor Group");
        caseDetailsPage.clickSave();
        waits.waitForProcessingToFinish(processingTable);
        caseDetailsPage.clickBackButton();
    }

    public boolean isTextEnteredDuringEditionPresent() {
        String updatedDescriptionFieldPath = "//textarea[contains(text(),'"
                + scenarioDataContainer.getValue("sampleText") + "')]";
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
        String uniqueText = utils.getTextWithUniqueTimestamp("Test text");
        addNoteTextarea.sendKeys(uniqueText);
        scenarioDataContainer.putValue("sampleText", uniqueText);
    }

    public void saveNote() {
        waits.waitForElementToBeClickableAndClick(saveNoteButton);
    }

    public void navigateToTab(String tabName) {
        String path = "//a[contains(@id,'MinorGroupOptionPanel')]/span[contains(@id,'" + tabName + "')]";
        waits.waitForElementToBeClickableAndClick(By.xpath(path));
    }

    public void clickLinkAnotherCaseToThisMinorGroupButton() {
        waits.waitForElementToBeClickableAndClick(linkAnotherCaseToThisMinorGroupButton);
    }

    public void fillSearchCaseIdField(String id) {
        searchCaseId.clear();
        searchCaseId.sendKeys(id);
    }

    public void clickSearch() {
        waits.waitForElementToBeClickableAndClick(searchButton);
    }

    public void getFirstCaseId() {
        scenarioDataContainer.putValue("caseId", firstAvailableCaseId.getText());

    }

    public void selectFirstAvailableCase() {
        waits.waitForElementToBeClickableAndClick(firstSelectCaseName);
    }

    public boolean isCaseLinkedToMinorGroup() {
        String path = "//td[contains(@class,'CASE_IDENTIFIER')][contains(text(),'"
                + scenarioDataContainer.getValue("caseId") + "')]";
        waits.waitForElementVisibility(previousButton);
        return utils.isElementPresent(By.xpath(path));
    }

    public void iWaitForCaseToBeUnlocked()  {
        try {
            for (int i = 0; i <= 5; i++) {
                waits.waitForSeconds("10");
                refreshButton.click();
                if (!utils.isElementPresent(lockIcon)) {
                    break;
                }
            }
        } catch (InterruptedException ex) {
            throw new RuntimeException(ex.getMessage());
        }
    }

    public boolean isAnyUnlinkIconVisible() {
        return utils.isElementPresent(unlinkIcon);
    }

    public void clickFirstUnlinkIcon() {
        waits.waitForElementToBeClickableAndClick(unlinkIcon);
    }

    public void fillSearchCaseAssignToField(String assignment) {
        waits.waitForElementVisibility(caseAssignToField);
        caseAssignToField.clear();
        caseAssignToField.sendKeys(assignment);
    }

    public void fillSearchCaseAssignToFieldInSubSearcher(String assignment) {
        waits.waitForElementVisibility(caseAssignToFieldInSubSearcher);
        caseAssignToFieldInSubSearcher.clear();
        caseAssignToFieldInSubSearcher.sendKeys(assignment);
    }

    public void linkMinorGroupIfThereIsNoMinorGroupLinked() {
        waits.waitForElementToBeClickableAndClick(linkAnotherCaseToThisMinorGroupButton);
        searchCaseId.clear();
        searchCaseId.sendKeys("%C%");
        waits.waitForElementToBeClickableAndClick(searchButton);
        waits.waitForElementToBeClickableAndClick(firstSelectCaseName);
    }
}