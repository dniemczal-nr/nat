package com.netreveal.pages;

import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public abstract class AlertDetailsPage<T extends AlertDetailsPage<T>> extends CommonNetRevealPage<T> {

    @FindBy(id = "load")
    private WebElement processingField;

    public abstract void addNote(String note);

    public abstract void clickAssignButton();

    public abstract boolean isButtonOnToolbarVisible(String buttonName);

    public abstract boolean isKeyActionButtonDisplayed(String buttonText);

    public abstract boolean isAddNoteIconVisible();

    public abstract boolean findProvidedNotesText(String text);

    public abstract String getKeyActionStatus();

    public abstract String getAlertsId();

    public abstract String getAlertsStatus();

    public abstract String getAssignedToValue();

    public abstract String getAssignButtonText();

    public abstract void clickKeyActionButton(String buttonText);

    public abstract void openTab(String tabName);

    public void saveAlertsId() {
        scenarioDataContainer.putValue("alertID", getAlertsId());
    }

    public void saveAlertsStatus() {
        scenarioDataContainer.putValue("alertStatus", getAlertsStatus());
    }

    protected void waitForProcessingToFinish() {
        try {
            waits.waitForElementVisibility(processingField, 15);
            waits.waitForElementInvisibility(processingField);
        } catch (Exception ignored) {
        }
    }
}
