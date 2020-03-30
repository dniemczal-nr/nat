package com.netreveal.pages;

import com.netreveal.support.Utils;
import org.openqa.selenium.By;
import org.openqa.selenium.InvalidArgumentException;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.Select;

import java.util.Collections;
import java.util.List;
import java.util.stream.Collectors;

public class AlertDetailsSaPepBatchPage extends AlertDetailsPage<AlertDetailsSaPepBatchPage> {
    public static AlertDetailsSaPepBatchPage initAlertDetailsSaPepBatchPage() {
        return new AlertDetailsSaPepBatchPage().get();
    }

    @FindBy(id = "outerSectionWLM_BatchAlert_Actions_EimInt_v47")
    private WebElement topKeyActionSection;

    @FindBy(id = "outerSectionWLM_BatchAlert_Actions_EimInt_v47_1")
    private WebElement bottomKeyActionSection;

    @FindBy(xpath = "//a[contains(@id,\"ListMatches\")][contains(@id,\"tab\")]")
    private WebElement allMatchesTab;

    @FindBy(id = "outerSectionWLM_BatchMatchResult_ListMatches_Limited_EimInt_v47")
    private WebElement allMatchesSection;

    @FindBy(xpath = "//a[contains(@id,\"WLM_BatchAlertDetails_Section\")][contains(@id,\"tab\")]")
    private WebElement alertManagementTab;

    //@FindBy(id = "outerSectionWLM_BatchAlertDetails_Section_EimInt_v47")
    @FindBy(xpath = "//div[contains(@id,\"outerSection\")][contains(@id,\"AlertDetails\")]")
    private WebElement alertDetailsSection;

    @FindBy(xpath = "//span[contains(@class, \"fieldspan\")][contains(@class, \"Alert_Identifier\")]")
    private WebElement alertsId;

    @FindBy(xpath = "//span[contains(@class, \"fieldspan\")][contains(@class, \"assignedTo\")]")
    private WebElement assignedTo;

    @FindBy(xpath = "//span[contains(@class, \"fieldspan\")][contains(@class, \"Status\")]")
    private WebElement alertsStatus;

    @FindBy(id = "WLM_AlertNotes_EimInt_v47tab")
    private WebElement notesTab;

    @FindBy(id = "WLM_AlertNotes_EimInt_v47WLM_Alert_AddNoteBtn_EimInt_v4710_spanicon")
    private WebElement addNoteIcon;

    @FindBy(id = "WLM__Alert_AddNote_EimInt_v46__WLM__Alert_AddNote_Note")
    private WebElement addNotePopupText;

    @FindBy(id = "WLM__Alert_AddNote_EimInt_v46WLM__Alert_AddNote_Save_EimInt_v4610_spanicon")
    private WebElement saveNoteButton;

    @FindBy(xpath = "//table[@id=\"WLM_AlertNotes_EimInt_v47_listTable\"]//tbody")
    private WebElement notesTable;

    @FindBy(id = "WLM_AlertDetails_Toolbar_Subject_v47EIM_Toolbar_Item_1684_button20_spanicon")
    private WebElement toolbarCreateNewCaseButton;

    @FindBy(id = "WLM_AlertDetails_Toolbar_Subject_v47EIM_Toolbar_Item_1683_button50_spanicon")
    private WebElement toolbarMyCases;

    @FindBy(id = "WLM_AllMatchesOutcome_Popup")
    private WebElement outcomeSection;

    @FindBy(id = "WLM_AllMatchesOutcome_Popup__WLM_AllMatchesOutcome_Description")
    private WebElement outcomeTextBox;

    @FindBy(id = "WLM_AlertDetailsAllMatches_EimInt_v46WLM_AllMatches_Outcome2_spanicon")
    private WebElement outcomeButton;

    @FindBy(id = "WLM_AllMatchesOutcome_Popup__MATCH_OUTCOME")
    private WebElement outcomeDropdown;

    @FindBy(id = "WLM_AllMatchesOutcome_PopupWLM_AllMatchesOutcome_Save10_spanicon")
    private WebElement outcomeSaveButton;

    @FindBy(id = "WLM_AlertKeyInformation_ScoreDetails_EimInt_v47WLM_AlertMatchExclude_EimInt_v4710_spanicon")
    private WebElement excludeButton;

    @FindBy(id = "EIM_BO_Relationships_EimInt_v48tab")
    private WebElement boRelationshipsTab;

    @FindBy(xpath = "//table[@id=\"EIM_BO_Relationships_EimInt_v48_listTable\"]//tbody")
    private WebElement boRelationshipsTable;

    @FindBy(xpath = "//table[@id=\"WLM_BatchMatchResult_ListMatches_Limited_EimInt_v47_listTable\"]//tbody")
    private WebElement allMatchesTable;

    @FindBy(id = "WLM_AuditLogs_New_EimInt_v47tab")
    private WebElement auditLogTab;

    @FindBy(xpath = "//table[@id=\"WLM_AuditLogs_New_EimInt_v47_listTable\"]//tbody")
    private WebElement auditLogTable;

    @FindBy(id = "WLM_AlertDetailsAllMatches_EimInt_v46_interactiveListTable_processing")
    private WebElement wlmProcessing;

    @FindBy(xpath = "//textarea[contains(@id,\"ReasonAndComment\")]")
    private WebElement addCommentField;

    @FindBy(id = "Save_spanicon")
    private WebElement addCommentSaveButton;

    @FindBy(xpath = "//label[contains(text(),\"Stay on this alert\")]")
    private WebElement stayOnThisAlert;

    @FindBy(xpath = "//label[contains(text(),\"Get next alert\")]")
    private WebElement getNextAlert;

    @FindBy(id = "WLM_SubjectAlertDetails_Section_EimInt_v47tab")
    private WebElement subjectDetailsTab;

    @FindBy(id = "outerSectionWLM_SubjectAlertDetails_Section_EimInt_v47")
    private WebElement subjectDetailsSection;

    @FindBy(id = "EIM_AlertEntitiesRelatedAlerts_interactiveListTable")
    private WebElement relatedAlertsTable;

    public String getAlertsId() {
        openTab("Alert Management");
        waits.waitForElementVisibility(alertsId);
        return alertsId.getText();
    }

    public String getAlertsStatus() {
        openTab("Alert Management");
        waits.waitForElementVisibility(alertsStatus);
        return alertsStatus.getText();
    }

    @Override
    public boolean isKeyActionButtonDisplayed(String buttonText) {
        return isKeyActionButtonDisplayedOnTopSection(buttonText)
                | isKeyActionButtonDisplayedOnBottomSection(buttonText);
    }

    public boolean isKeyActionButtonDisplayedOnTopSection(String buttonText) {
        waits.waitForElementVisibility(topKeyActionSection);
        try {
            return utils.isElementPresent(topKeyActionSection.findElement(By.linkText(buttonText)));
        } catch (Exception e) {
            return false;
        }
    }

    public boolean isKeyActionButtonDisplayedOnBottomSection(String buttonText) {
        waits.waitForElementVisibility(bottomKeyActionSection);
        try {
            return utils.isElementPresent(bottomKeyActionSection.findElement(By.linkText(buttonText)));
        } catch (Exception e) {
            return false;
        }
    }

    public String getAssignedToValue() {
        openTab("Alert Management");
        waits.waitForElementVisibility(assignedTo);
        return assignedTo.getText();
    }

    public void addNote(String note) {
        openTab("Notes");
        addNoteIcon.click();
        waits.waitForElementVisibility(addNotePopupText);
        addNotePopupText.sendKeys(note);
        saveNoteButton.click();
    }

    public boolean findProvidedNotesText(String text) {
        waits.waitForElementVisibility(notesTable);
        boolean found = false;
        int maxRows = notesTable.findElements(By.tagName("tr")).size();
        for (int i = 2; i <= maxRows; i++) {
            if (notesTable.findElement(By.xpath("./tr[" + i + "]/td[3]")).getText().contains(text)) {
                found = true;
                break;
            }
        }
        return found;
    }

    @Override
    public boolean isButtonOnToolbarVisible(String buttonName) {
        boolean isVisible;
        switch (buttonName) {
            case "Create New Case button":
                isVisible = utils.isElementPresent(toolbarCreateNewCaseButton);
                break;
            case "My Cases button":
                isVisible = utils.isElementPresent(toolbarMyCases);
                break;
            default:
                System.out.println("Toolbar button not found");
                throw new IllegalArgumentException();
        }
        return isVisible;
    }

    @Override
    public void openTab(String tabName) {
        switch (tabName) {
            case "Notes":
                waits.waitForElementToBeClickableAndClick(notesTab);
                maximizeSection("all matches section");
                break;
            case "BO Relationships":
                waits.waitForElementToBeClickableAndClick(boRelationshipsTab);
                maximizeSection("all matches section");
                break;
            case "Audit Log":
                waits.waitForElementToBeClickableAndClick(auditLogTab);
                maximizeSection("all matches section");
                break;
            case "Alert Management":
                waits.waitForElementToBeClickableAndClick(alertManagementTab);
                maximizeSection("alert details section");
                break;
            case "Subject Details":
                waits.waitForElementToBeClickableAndClick(subjectDetailsTab);
                maximizeSection("alert details section");
                break;
            default:
                throw new IllegalArgumentException();
        }
        waitForProcessingToFinish();
    }

    @Override
    public void clickKeyActionButton(String buttonText) {
        waits.waitForElementVisibility(topKeyActionSection);
        topKeyActionSection.findElement(By.linkText(buttonText)).click();
    }

    @Override
    public boolean isElementPresent(String element) {
        boolean isPresent = false;
        element = element.toLowerCase();
        switch (element) {
            case "outcome":
                maximizeSection("All Matches Section");
                isPresent = utils.isElementPresent(outcomeButton);
                break;
            case "exclude":
                maximizeSection("All Matches Section");
                isPresent = utils.isElementPresent(excludeButton);
                break;
            case "add note icon":
                maximizeSection("All Matches Section");
                isPresent = utils.isElementPresent(addNoteIcon);
                break;
            case "outcome section":
                isPresent = utils.isElementPresent(outcomeSection);
                break;
            case "bottom key action section":
                isPresent = utils.isElementPresent(bottomKeyActionSection);
                break;
            default:
                System.out.println("Available buttons: Outcome, Exclude, Add Note");
        }
        return isPresent;
    }

    @Override
    public boolean isTabPresent(String tabName) {
        boolean isVisible;
        switch (tabName) {
            case "Alert Management":
                isVisible = utils.isElementPresent(alertManagementTab);
                break;
            default:
                System.out.println("Tab name not found");
                throw new IllegalArgumentException();
        }
        return isVisible;
    }

    @Override
    public List<WebElement> getRelatedAlerts() {
        waits.waitForElementVisibility(relatedAlertsTable);
        return relatedAlertsTable.findElements(By.tagName("tr"));
    }

    public List<String> getOutcomeOptions() {
        Select select = new Select(outcomeDropdown);
        return select.getOptions()
                .stream()
                .map(WebElement::getText)
                .map(option -> option.replace("–", "-").trim())
                .collect(Collectors.toList());
    }

    @Override
    public void maximizeSection(String section) {
        section = section.toLowerCase();
        switch (section) {
            case "all matches section":
                utils.maximiseSection(allMatchesSection);
                break;
            case "top key section":
                utils.maximiseSection(topKeyActionSection);
                break;
            case "alert details section":
                utils.maximiseSection(alertDetailsSection);
                break;
            default:
                throw new InvalidArgumentException("Can't find section to maximize");
        }
    }

    @Override
    public void workflowAddComment() {
        waits.waitForElementVisibility(addCommentField);
        addCommentField.sendKeys("test01");
        Utils utils = new Utils();
        if (utils.isElementPresent(stayOnThisAlert)) {
            stayOnThisAlert.click();
        }
        waits.waitForElementToBeClickableAndClick(addCommentSaveButton);
    }

    public int getNumberOfMatches() {
        return allMatchesTable.findElements(By.tagName("tr")).size();
    }

    public void setOutcome(String outcome, String comment) {
        outcome = outcome.replace("-", "–");
        waits.waitForElementToBeClickable(outcomeDropdown);
        utils.selectElementByVisibleText(outcomeDropdown, outcome);
        utils.fillTextField(outcomeTextBox, comment);
        waits.waitForElementToBeClickableAndClick(outcomeSaveButton);
    }

    public void pickWatchlistEntry(int rowNumber) {
        waits.waitForElementVisibility(allMatchesTable);
        List<WebElement> watchlistEntriesIds = allMatchesTable.findElements(By.xpath("./tr//td"
                + "[contains(@class, \"MATCH_ROW_ID\")]/a"));
        waits.waitForElementToBeClickable(watchlistEntriesIds.get(rowNumber));
        watchlistEntriesIds.get(rowNumber).click();
    }

    public boolean areReasonInAuditLog(List<String> expectedReasons) {
        waits.waitForElementVisibility(auditLogTable);
        List<String> auditLogReasons = auditLogTable.findElements(By.xpath("./tr[(td[@class=\"cell_EIM_AuditAction_1\"]"
                + " = \"Outcome\")]//td[@class=\"cell_EIM_AuditReason_1\"]")).stream()
                .map(WebElement::getText)
                .map(reason -> reason.replace("–", "-").trim())
                .collect(Collectors.toList());
        Collections.reverse(auditLogReasons);
        return expectedReasons.equals(auditLogReasons);
    }

    public boolean areOutcomesInAllMatches(List<String> outcomesList) {
        waits.waitForElementVisibility(allMatchesTable);
        return allMatchesTable.findElements(By.xpath("//tr//td[@class"
                + " = \" MATCH_OUTCOME\"]")).stream()
                .map(WebElement::getText)
                .map(outcome -> outcome.replace("–", "-").trim())
                .collect(Collectors.toList())
                .equals(outcomesList);
    }

    public boolean isAnyOutcomeProvided() {
        maximizeSection("All Matches Section");
        waits.waitForElementVisibility(By.xpath("//td[contains(@class, \"MATCH_OUTCOME\")]"));
        return !driver.findElements(By.xpath("//td[contains(@class, \"MATCH_OUTCOME\")][text()]")).isEmpty();
    }

    public void waitForWlmProcessing() {
        try {
            waits.waitForElementVisibility(wlmProcessing, 10);
            waits.waitForElementInvisibility(wlmProcessing);
        } catch (Exception ignored) {
        }
    }
}