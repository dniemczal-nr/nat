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

    @FindBy(id = "WLM_AlertDetailsSWIFT_EimInt_v46tab")
    private WebElement alertDetailsTab;

    @FindBy(xpath = "//div[@id=\"sectionContent-section3373\"]//tr[1]/td[1]/span[2]")
    private WebElement alertsIdQa;

    @FindBy(xpath = "//div[@id=\"sectionContent-section3373\"]//tr[7]/td[1]/span[2]")
    private WebElement assignedToQa;

    @FindBy(xpath = "//div[@id=\"sectionContent-section3373\"]//tr[2]/td[1]/span[2]")
    private WebElement alertsStatusQa;

    @FindBy(xpath = "//div[@id=\"sectionContent-section3447\"]//tr[1]/td[1]/span[2]")
    private WebElement alertsIdDev;

    @FindBy(xpath = "//div[@id=\"sectionContent-section3447\"]//tr[7]/td[1]/span[2]")
    private WebElement assignedToDev;

    @FindBy(xpath = "//div[@id=\"sectionContent-section3447\"]//tr[2]/td[1]/span[2]")
    private WebElement alertsStatusDev;

    @FindBy(id = "WLM_AlertNotes_EimInt_v46tab")
    private WebElement notesTab;

    @FindBy(id = "WLM_AlertNotes_EimInt_v46WLM_Alert_AddNoteBtn_EimInt_v4610_spanicon")
    private WebElement addNoteIcon;

    @FindBy(id = "WLM__Alert_AddNote_EimInt_v46__WLM__Alert_AddNote_Note")
    private WebElement addNotePopupText;

    @FindBy(id = "WLM__Alert_AddNote_EimInt_v46WLM__Alert_AddNote_Save_EimInt_v4610_spanicon")
    private WebElement saveNoteButton;

    @FindBy(id = "load")
    private WebElement processingField;

    @FindBy(xpath = sNotesTableXpath)
    private WebElement notesTable;

    @FindBy(id = "WLM_AlertDetails_ToolbarEIM_Toolbar_Item_1684_button20")
    private WebElement toolbarCreateNewCaseButton;

    @FindBy(id = "WLM_AlertDetails_ToolbarEIM_Toolbar_Item_1683_button50_spanicon")
    private WebElement toolbarMyCases;


    private static final String sNotesTableXpath = "//table[@id=\"WLM_AlertNotes_EimInt_v46_listTable\"]//tbody";

    public void waitForProcessingToFinish() {
        try {
            if (utils.isElementPresent(processingField)) {
                waits.waitForElementInvisibility(processingField);
            }
        } catch (Exception ignored) {
        }
    }


    public String getKeyActionStatus() {
        waits.waitForElementVisibility(keyActionStatus);
        return keyActionStatus.getText();
    }

    public String getEscalateButtonText() {
        if (getKeyActionStatus().contains("New")) {
            waits.waitForElementVisibility(escalateNewButton);
            return escalateNewButton.getText();
        } else {
            waits.waitForElementVisibility(escalateReviewRequestedButton);
            return escalateReviewRequestedButton.getText();
        }
    }

    public String getReleaseButtonText() {
        if (getKeyActionStatus().contains("New")) {
            waits.waitForElementVisibility(releaseNewButton);
            return releaseNewButton.getText();
        } else {
            waits.waitForElementVisibility(releaseReviewRequestedButton);
            return releaseReviewRequestedButton.getText();
        }
    }

    public String getAssignButtonText() {
        waits.waitForElementVisibility(assignButton);
        return assignButton.getText();
    }

    public void clickEscalateButton() {
        if (getKeyActionStatus().contains("New")) {
            waits.waitForElementVisibility(escalateNewButton);
            escalateNewButton.click();
        } else {
            waits.waitForElementVisibility(escalateReviewRequestedButton);
            escalateReviewRequestedButton.click();
        }
    }

    public void clickReleaseButton() {
        if (getKeyActionStatus().contains("New")) {
            waits.waitForElementVisibility(releaseNewButton);
            releaseNewButton.click();
        } else {
            waits.waitForElementVisibility(releaseReviewRequestedButton);
            releaseReviewRequestedButton.click();
        }
    }

    public void clickAssignButton() {
        waits.waitForElementVisibility(assignButton);
        assignButton.click();
    }

    private String getAlertsId() {
        if (utils.isElementPresent(By.id("sectionContent-section3373"))) {
            waits.waitForElementVisibility(alertsIdQa);
            return alertsIdQa.getText();
        } else {
            waits.waitForElementVisibility(alertsIdDev);
            return alertsIdDev.getText();
        }
    }

    private String getAlertsStatus() {
        if (utils.isElementPresent(By.id("sectionContent-section3373"))) {
            waits.waitForElementVisibility(alertsStatusQa);
            return alertsStatusQa.getText();
        } else {
            waits.waitForElementVisibility(alertsStatusDev);
            return alertsStatusDev.getText();
        }
    }

    public void saveAlertsId() {
        scenarioDataContainer.putValue("alertID", getAlertsId());
    }

    public String useSavedAlertsId() {
        return scenarioDataContainer.getValue("alertID");
    }

    public void saveAlertsStatus() {
        scenarioDataContainer.putValue("alertStatus", getAlertsStatus());
    }

    public String useSavedAlertsStatus() {
        return scenarioDataContainer.getValue("alertStatus");
    }

    private String actionButtonsIds(String actionButtonName) {
        String buttonId = null;
        String requestBlockButtonId = "WLM__uRTAlertRequestBlock(New)_EimInt_spanicon";
        String requestTransactionInformationButtonId = "WLM__uRTAlertRequestTxnInfo(New)_EimInt_spanicon";
        String blockButtonId = "WLM__uRTAlertBlock(ReviewRequested)_EimInt_spanicon";
        String assignButtonId = "WLM__uRTAlertAssign_EimInt_spanicon";
        String escalateButtonId = "WLMNORD__uRTAlertEscalate(ReviewRequested)_spanicon";
        String releaseButtonId = "WLM__uRTAlertRelease(ReviewRequested)_EimInt_spanicon";
        String addNoteButtonId = "WLM_AlertNotes_EimInt_v46WLM_Alert_AddNoteBtn_EimInt_v4610_spanicon";
        switch (actionButtonName) {
            case "Request Block":
                buttonId = requestBlockButtonId;
                break;
            case "Request Transaction Information":
                buttonId = requestTransactionInformationButtonId;
                break;
            case "Block":
                buttonId = blockButtonId;
                break;
            case "Assign":
                buttonId = assignButtonId;
                break;
            case "Escalate":
                buttonId = escalateButtonId;
                break;
            case "Release":
                buttonId = releaseButtonId;
                break;
            case "Add Note":
                buttonId = addNoteButtonId;
                break;
            default:
                break;
        }
        return buttonId;
    }

    public boolean checkIfElementLocatedByIdIsPresent(String actionButtonName) {
        boolean isDisplayed = false;
        List<WebElement> listOfElements;
        listOfElements = driver.findElements(new By.ById(actionButtonsIds(actionButtonName)));
        if (listOfElements.size() != 0) {
            isDisplayed = true;
        }
        return isDisplayed;
    }

    public void openAlertDetailsTab() {
        waits.waitForElementVisibility(alertDetailsTab);
        alertDetailsTab.click();
        waitForProcessingToFinish();
    }


    public String getAssignedToValue() {
        if (utils.isElementPresent(By.id("sectionContent-section3373"))) {
            waits.waitForElementVisibility(assignedToQa);
            return assignedToQa.getText();
        } else {
            waits.waitForElementVisibility(assignedToDev);
            return assignedToDev.getText();
        }

    }

    public void goToNotesTab() {
        notesTab.click();
        waits.waitForElementVisibility(new By.ById("topButtons-WLM_AlertNotes_EimInt_v46"));
    }

    public void addNote() {
        addNoteIcon.click();
        waits.waitForElementVisibility(addNotePopupText);
        addNotePopupText.sendKeys("Test");
        saveNoteButton.click();
    }

    public String findProvidedNotesText() {
        List<WebElement> tableRowsList = notesTable.findElements(By.tagName("tr"));
        int rowNum = 1;
        boolean rowWithoutProvidedText = true;
        waits.waitForElementVisibility(By.id("topButtons-WLM_AlertNotes_EimInt_v46"));
        String noteTextColumn = null;
        while (rowWithoutProvidedText) {
            for (WebElement tableRow : tableRowsList) {
                if (!driver.findElement(By.xpath("(" + sNotesTableXpath + "/tr/td[3])[" + rowNum
                        + "]")).getText().contains("Test")) {
                    rowNum++;
                } else {
                    noteTextColumn = notesTable.findElement(By.xpath("(" + sNotesTableXpath + "/tr/td[3])[" + rowNum
                            + "]")).getText();
                    rowWithoutProvidedText = false;
                    break;
                }
            }
        }
        return noteTextColumn;
    }

    @Override
    public boolean isButtonOnToolbarVisible(String buttonName) {
        boolean isVisible;
        switch (buttonName) {
            case "Create New Case":
                isVisible = toolbarCreateNewCaseButton.isDisplayed();
                break;
            case "My Cases":
                isVisible = toolbarCreateNewCaseButton.isDisplayed();
                break;
            default:
                System.out.println("Toolbar button not found");
                throw new IllegalArgumentException();
        }
        return isVisible;
    }

}