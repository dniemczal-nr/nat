package com.netreveal.pages;

import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.List;

public class AlertDetailsWlmSwiftPage extends CommonNetRevealPage<AlertDetailsWlmSwiftPage> {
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

    @FindBy(xpath = "//div[@id=\"sectionContent-section3447\"]//tr[1]/td[1]/span[2]")
    private WebElement alertsID;

    @FindBy(xpath = "//div[@id=\"sectionContent-section3447\"]//tr[7]/td[1]/span[2]")
    private WebElement assignedTo;

    @FindBy(xpath = "//div[@id=\"sectionContent-section3447\"]//tr[2]/td[1]/span[2]")
    private WebElement alertsStatus;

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
        waits.waitForElementVisibility(alertDetailsTab);
        alertDetailsTab.click();
        waits.waitForElementVisibility(alertsID);
        return alertsID.getText();
    }

    private String getAlertsStatus() {
        waits.waitForElementVisibility(alertsStatus);
        return alertsStatus.getText();
    }

    public void saveAlertsId() {
        world.putValue("alertID", getAlertsId());
    }

    public String useSavedAlertsId() {
        return world.getValue("alertID");
    }

    public void saveAlertsStatus() {
        world.putValue("alertStatus", getAlertsStatus());
    }

    public String useSavedAlertsStatus() {
        return world.getValue("alertStatus");
    }

    private String actionButtonsIds(String actionButtonName) {
        String buttonId = null;
        String requestBlockButtonId = "WLM__uRTAlertRequestBlock(New)_EimInt_spanicon";
        String requestTransactionInformationButtonId = "WLM__uRTAlertRequestTxnInfo(New)_EimInt_spanicon";
        String blockButtonId = "WLM__uRTAlertBlock(ReviewRequested)_EimInt_spanicon";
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
        alertDetailsTab.click();
    }

    public String getAssignedToValue() {
        waits.waitForElementVisibility(assignedTo);
        return assignedTo.getText();
    }
}

