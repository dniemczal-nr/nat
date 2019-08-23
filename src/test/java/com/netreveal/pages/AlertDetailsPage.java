package com.netreveal.pages;

import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.List;

public abstract class AlertDetailsPage<T extends AlertDetailsPage<T>> extends CommonNetRevealPage<T> {

    public static AlertDetailsPage initAlertDetailsPage() {
        CommonNetRevealPage commonNetRevealPage = CommonNetRevealPage.initCommonNetRevealPage();
        AlertDetailsPage alertDetailsPage;
        switch (commonNetRevealPage.getFooter().getText()) {
            case "WLM__RTAlertDetails_Swift_EimInt_v46":
                alertDetailsPage = AlertDetailsWlmSwiftPage.initAlertDetailsWlmSwiftPage();
                break;
            case "AML__iAlertDetails_SM_v45":
                alertDetailsPage = AlertDetailsAmlPage.initAlertDetailsAmlPage();
                break;
            default:
                System.out.println("Can't find alert details page implementation ");
                throw new IllegalStateException();
        }
        return alertDetailsPage;
    }

    @FindBy(id = "load")
    private WebElement processingField;

    public abstract void addNote(String note);

    public abstract void clickAssignButton();

    public abstract boolean isButtonOnToolbarVisible(String buttonName);

    public abstract boolean isKeyActionButtonDisplayed(String buttonText);

    public abstract boolean isTabPresent(String tabName);

    public abstract boolean isAddNoteIconVisible();

    public abstract boolean isElementPresent(String actionButtonName);

    public abstract boolean findProvidedNotesText(String text);

    public abstract List<WebElement> getRelatedAlerts();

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
