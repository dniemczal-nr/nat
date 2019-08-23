package com.netreveal.pages;

import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.List;

public class AlertDetailsWlmSwiftPage extends AlertDetailsPage<AlertDetailsWlmSwiftPage> {
    public static AlertDetailsWlmSwiftPage initAlertDetailsWlmSwiftPage() {
        return new AlertDetailsWlmSwiftPage().get();
    }

    @FindBy(id = "WLMNORD__uRTAlertEscalate(New)_spanicon")
    private WebElement escalateNewButton;

    @FindBy(id = "WLMNORD__uRTAlertEscalate(ReviewRequested)_spanicon")
    private WebElement escalateReviewRequestedButton;

    @FindBy(id = "WLM__uRTAlertRequestReview(New)_EimInt_spanicon")
    private WebElement releaseNewButton;

    @FindBy(id = "WLM__uRTAlertRelease(ReviewRequested)_EimInt_spanicon")
    private WebElement releaseReviewRequestedButton;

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

    @FindBy(id = "WLM_AlertDetailsAllMatches_EimInt_v46WLM_AllMatches_Outcome2_spanicon")
    private WebElement outcomeButton;

    @FindBy(id = "WLM_AlertDetailsAllMatches_EimInt_v46WLM_AllMatches_Exclude_EimInt_v461_spanicon")
    private WebElement excludeButton;

    @FindBy(id = "WLMNORD_RelatedAlerts_SWIFT_EimInt_v46tab")
    private WebElement relatedAlertsTab;

    @FindBy(id = "WLMNORD_RelatedAlerts_SWIFT_EimInt_v46_interactiveListTable")
    private WebElement relatedAlertsTable;

    private static final String sNotesTableXpath = "//table[@id=\"WLM_AlertNotes_EimInt_v46_listTable\"]//tbody";

    private static final String sRelatedAlertsXpath = "//*[@id=\"WLMNORD_RelatedAlerts_SWIFT_EimInt_"
            + "v46_interactiveListTable\"]//tbody";

    private static final String sKeyActionsSectionXpath = "outerSectionWLM_RTAlertDetails_KeyActions_EimInt";

    public String getKeyActionStatus() {
        waits.waitForElementVisibility(keyActionStatus);
        return keyActionStatus.getText();
    }

    public String getAssignButtonText() {
        waits.waitForElementVisibility(assignButton);
        return assignButton.getText();
    }

    public void clickAssignButton() {
        waits.waitForElementVisibility(assignButton);
        assignButton.click();
    }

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
            return utils.isElementPresent(By.xpath("(" + sKeyActionsSectionXpath + "//span[text()='" + buttonText
                    + "']"));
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
        waits.waitForElementVisibility(By.xpath(sNotesTableXpath));
        int rowNum = 2;
        boolean found = false;
        while (!found) {
            if (notesTable.findElement(By.xpath(sNotesTableXpath + "/tr[" + rowNum + "]/td[3]"))
                    .getText().contains(text)) {
                found = true;
            }
            rowNum++;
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
                waits.waitForElementVisibility(notesTab);
                notesTab.click();
                break;
            case "Alert Details":
                waits.waitForElementVisibility(alertDetailsTab);
                alertDetailsTab.click();
                break;
            case "Related Alerts":
                waits.waitForElementVisibility(relatedAlertsTab);
                relatedAlertsTab.click();
                break;
            default:
                throw new IllegalArgumentException();
        }
        waitForProcessingToFinish();
    }

    @Override
    public void clickKeyActionButton(String buttonText) {
        waits.waitForElementVisibility(keyActionSection);
        keyActionSection.findElement(By.xpath("//span[text()='" + buttonText + "']")).click();
    }

    @Override
    public boolean isAddNoteIconVisible() {
        return utils.isElementPresent(addNoteIcon);
    }

    @Override
    public boolean isElementPresent(String actionButtonName) {
        boolean isPresent = false;
        switch (actionButtonName) {
            case "Outcome":
                isPresent = utils.isElementPresent(outcomeButton);
                break;
            case "Exclude":
                isPresent = utils.isElementPresent(excludeButton);
                break;
            case "Add Note":
                isPresent = utils.isElementPresent(addNoteIcon);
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
        waits.waitForElementVisibility(By.xpath(sRelatedAlertsXpath));
        return relatedAlertsTable.findElements(By.tagName("tr"));
    }
}