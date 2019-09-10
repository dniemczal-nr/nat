package com.netreveal.pages;

import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.Select;

import java.util.List;
import java.util.stream.Collectors;

public class AlertDetailsWlmSwiftPage extends AlertDetailsPage<AlertDetailsWlmSwiftPage> {
    public static AlertDetailsWlmSwiftPage initAlertDetailsWlmSwiftPage() {
        return new AlertDetailsWlmSwiftPage().get();
    }

    @FindBy(id = "WLM__uRTAlertAssign_EimInt_spanicon")
    private WebElement assignButton;

    @FindBy(id = "WLM_RTAlertDetails_KeyActions_EimInttab")
    private WebElement keyActionStatus;

    @FindBy(id = "outerSectionWLM_RTAlertDetails_KeyActions_EimInt")
    private WebElement keyActionSection;

    @FindBy(id = "WLM_AlertDetailsSWIFT_EimInt_v46tab")
    private WebElement alertDetailsTab;

    @FindBy(xpath = "//div[@id=\"WLM_AlertDetailsSWIFT_EimInt_v46\"]"
            + "//div[(contains(@id, 'sectionContent-section'))]//tr[1]/td[1]/span[2]")
    private WebElement alertsId;

    @FindBy(xpath = "//div[@id=\"WLM_AlertDetailsSWIFT_EimInt_v46\"]"
            + "//div[(contains(@id, 'sectionContent-section'))]//tr[7]/td[1]/span[2]")
    private WebElement assignedTo;

    @FindBy(xpath = "//div[@id=\"WLM_AlertDetailsSWIFT_EimInt_v46\"]"
            + "//div[(contains(@id, 'sectionContent-section'))]//tr[2]/td[1]/span[2]")
    private WebElement alertsStatus;

    @FindBy(id = "WLM_AlertNotes_EimInt_v46tab")
    private WebElement notesTab;

    @FindBy(id = "WLM_AlertNotes_EimInt_v46WLM_Alert_AddNoteBtn_EimInt_v4610_spanicon")
    private WebElement addNoteIcon;

    @FindBy(id = "WLM__Alert_AddNote_EimInt_v46__WLM__Alert_AddNote_Note")
    private WebElement addNotePopupText;

    @FindBy(id = "WLM__Alert_AddNote_EimInt_v46WLM__Alert_AddNote_Save_EimInt_v4610_spanicon")
    private WebElement saveNoteButton;

    @FindBy(xpath = sNotesTableXpath)
    private WebElement notesTable;

    @FindBy(id = "WLM_AlertDetails_ToolbarEIM_Toolbar_Item_1684_button20")
    private WebElement toolbarCreateNewCaseButton;

    @FindBy(id = "WLM_AlertDetails_ToolbarEIM_Toolbar_Item_1683_button50_spanicon")
    private WebElement toolbarMyCases;

    @FindBy(id = "outerSectionWLM_AllMatchesOutcome_Popup_1_1")
    private WebElement outcomeSection;

    @FindBy(id = "WLM_AlertDetailsAllMatches_EimInt_v46WLM_AllMatches_Outcome2_spanicon")
    private WebElement outcomeButton;

    @FindBy(id = "WLM_AllMatchesOutcome_Popup_1_1__MATCH_OUTCOME")
    private WebElement outcomeDropdown;

    @FindBy(id = "WLM_AlertDetailsAllMatches_EimInt_v46WLM_AllMatches_Exclude_EimInt_v461_spanicon")
    private WebElement excludeButton;

    @FindBy(id = "WLMNORD_RelatedAlerts_SWIFT_EimInt_v46tab")
    private WebElement relatedAlertsTab;

    @FindBy(xpath = "//*[@id=\"WLMNORD_RelatedAlerts_SWIFT_EimInt_v46_interactiveListTable\"]//tbody")
    private WebElement relatedAlertsTable;

    @FindBy(id = "WLM_AlertAuditLog_EimInt_v46_1tab")
    private WebElement auditLogTab;

    private static final String sNotesTableXpath = "//table[@id=\"WLM_AlertNotes_EimInt_v46_listTable\"]//tbody";

    public String getAlertsId() {
        waits.waitForElementVisibility(alertsId);
        return alertsId.getText();
    }

    public String getAlertsStatus() {
        waits.waitForElementVisibility(alertsStatus);
        return alertsStatus.getText();
    }

    @Override
    public boolean isKeyActionButtonDisplayed(String buttonText) {
        waits.waitForElementVisibility(keyActionSection);
        try {
            return utils.isElementPresent(keyActionSection.findElement(By.linkText(buttonText)));
        } catch (Exception e) {
            return false;
        }
    }

    public String getAssignedToValue() {
        waits.waitForElementVisibility(assignedTo);
        return assignedTo.getText();
    }

    public void addNote(String note) {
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
                break;
            case "Alert Details":
                waits.waitForElementToBeClickableAndClick(alertDetailsTab);
                break;
            case "Related Alerts":
                waits.waitForElementToBeClickableAndClick(relatedAlertsTab);
                break;
            case "Audit Log":
                waits.waitForElementToBeClickableAndClick(auditLogTab);
                break;
            default:
                throw new IllegalArgumentException();
        }
        waitForProcessingToFinish();
    }

    @Override
    public void clickKeyActionButton(String buttonText) {
        waits.waitForElementVisibility(keyActionSection);
        keyActionSection.findElement(By.linkText(buttonText)).click();
    }

    @Override
    public boolean isElementPresent(String element) {
        boolean isPresent = false;
        switch (element) {
            case "Outcome":
                isPresent = utils.isElementPresent(outcomeButton);
                break;
            case "Exclude":
                isPresent = utils.isElementPresent(excludeButton);
                break;
            case "Add Note Icon":
                isPresent = utils.isElementPresent(addNoteIcon);
                break;
            case "Outcome Section":
                isPresent = utils.isElementPresent(outcomeSection);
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
            case "Related Alerts":
                isVisible = utils.isElementPresent(relatedAlertsTab);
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

    public List<String> getOutcomeContent() {
        Select select = new Select(outcomeDropdown);
        System.out.println("Outcomes from dropdown");
        return select.getOptions()
                .stream()
                .map(WebElement::getText)
                .map(option -> option.replace("–", "-").trim())
                .collect(Collectors.toList());
    }

}