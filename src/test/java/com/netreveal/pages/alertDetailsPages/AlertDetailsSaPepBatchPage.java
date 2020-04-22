package com.netreveal.pages.alertDetailsPages;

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

    @FindBy(xpath = "//div[contains(@id,\"outerSection\")][contains(@id,\"MatchResult\")]")
    private WebElement allMatchesSection;

    @FindBy(xpath = "//a[contains(@id,\"BatchAlertDetails\")][contains(@id,\"tab\")]")
    private WebElement alertManagementTab;

    @FindBy(xpath = "//div[contains(@id,\"outerSection\")][contains(@id,\"AlertDetails_Section\")]")
    private WebElement alertDetailsSection;

    @FindBy(xpath = "//span[contains(@class, \"fieldspan\")][contains(@class, \"Alert_Identifier\")]")
    private WebElement alertsId;

    @FindBy(xpath = "//span[contains(@class, \"fieldspan\")][contains(@class, \"assignedTo\")]")
    private WebElement assignedTo;

    @FindBy(xpath = "//span[contains(@class, \"fieldspan\")][contains(@class, \"Status\")]")
    private WebElement alertsStatus;

    @FindBy(xpath = "//a[contains(@id, \"Notes\")][contains(@id, \"tab\")]")
    private WebElement notesTab;

    @FindBy(xpath = "//span[contains(@id,\"Notes\")][contains(@id,\"AddNote\")]")
    private WebElement addNoteIcon;

    @FindBy(xpath = "//textarea[contains(@id,\"Note\")][contains(@id,\"AddNote\")]")
    private WebElement addNotePopupText;

    @FindBy(xpath = "//span[contains(@id,\"Note\")][text()=\"Save\"]")
    private WebElement saveNoteButton;

    @FindBy(xpath = "//table[contains(@id,\"Notes\")]//tbody")
    private WebElement notesTable;

    @FindBy(id = "WLM_AlertDetails_Toolbar_Subject_v47EIM_Toolbar_Item_1684_button20_spanicon")
    private WebElement toolbarCreateNewCaseButton;

    @FindBy(id = "WLM_AlertDetails_Toolbar_Subject_v47EIM_Toolbar_Item_1683_button50_spanicon")
    private WebElement toolbarMyCases;

    @FindBy(xpath = "//a[contains(@id, \"Relationships\")][contains(@id, \"tab\")]")
    private WebElement boRelationshipsTab;

    @FindBy(xpath = "//table[contains(@id,\"Relationships\")]//tbody")
    private WebElement boRelationshipsTable;

    @FindBy(xpath = "//table[contains(@id,\"BatchMatchResult\")]//tbody")
    private WebElement allMatchesTable;

    @FindBy(xpath = "//a[contains(@id, \"AuditLogs\")][contains(@id, \"tab\")]")
    private WebElement auditLogTab;

    @FindBy(xpath = "//table[contains(@id,\"AuditLogs\")]//tbody")
    private WebElement auditLogTable;

    @FindBy(xpath = "//a[contains(@id, \"SubjectAlertDetails\")][contains(@id, \"tab\")]")
    private WebElement subjectDetailsTab;

    @FindBy(xpath = "//div[contains(@id,\"outerSection\")][contains(@id,\"SubjectAlertDetails\")]")
    private WebElement subjectDetailsSection;

    @FindBy(xpath = "//table[contains(@id,\"RelatedAlerts\")]//tbody")
    private WebElement relatedAlertsTable;

    @FindBy(id = "WLM_AllMatchesOutcome_Popup")
    private WebElement outcomeSection;

    @FindBy(xpath = "//textarea[contains(@id,\"AllMatchesOutcome_Popup\")][contains(@id,\"Outcome_Description\")]")
    private WebElement outcomeTextBox;

    @FindBy(xpath = "//span[contains(@id,\"AllMatches\")][text()=\"Outcome\"]")
    private WebElement outcomeButton;

    @FindBy(xpath = "//select[@name =\"MATCH_OUTCOME\"]")
    private WebElement outcomeDropdown;

    @FindBy(xpath = "//span[contains(@id,\"AllMatches\")][text()=\"Save\"]")
    private WebElement outcomeSaveButton;

    @FindBy(xpath = "//span[contains(@id,\"AllMatches\")][text()=\"Exclude\"]")
    private WebElement excludeButton;

    @FindBy(xpath = "//span[contains(@class,\"fieldspan\")][contains(@class,\"CaseName\")]")
    private WebElement caseName;

    @Override
    public String getAlertsId() {
        openTab("Alert Management");
        waits.waitForElementVisibility(alertsId);
        return alertsId.getText();
    }

    @Override
    public String getAlertsStatus() {
        openTab("Alert Management");
        waits.waitForElementVisibility(alertsStatus);
        return alertsStatus.getText();
    }

    @Override
    public void openAlertsCase() {
        openTab("Alert Management");
        waits.waitForElementVisibility(alertsId);
        if (utils.isElementPresent(caseName)) {
            caseName.click();
        }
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
            case "top key action section":
                utils.maximiseSection(topKeyActionSection);
                break;
            case "alert details section":
                utils.maximiseSection(alertDetailsSection);
                break;
            default:
                throw new InvalidArgumentException("Can't find section to maximize");
        }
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

    @Override
    public List<String> getListOfVisibleKeyActions() {
        utils.maximiseSection(topKeyActionSection);
        return topKeyActionSection.findElements(By.xpath(".//span[contains(@id,\"_spanicon\")]")).stream()
                .map(element -> element.getText()).collect(Collectors.toList());
    }

    @Override
    public void editAlert(String field, String newValue) {
    }


    @Override
    public String getAlertsDueDate() {
        return "";
    }

    @Override
    public String getAlertsOrgUnit() {
        return "";
    }

    @Override
    public String getAlertsDescription() {
        return "";
    }
}