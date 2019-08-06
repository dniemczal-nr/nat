package com.netreveal.pages;

import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class AlertDetailsWlmSwiftPage extends CommonNetRevealPage<AlertDetailsWlmSwiftPage> {
    public static AlertDetailsWlmSwiftPage initAlertDetailsWlmSwiftPage() {
        return new AlertDetailsWlmSwiftPage().get();
    }

    @FindBy(id = "WLMNORD__uRTAlertEscalate(New)_spanicon")
    private WebElement escalateNewButton;

    @FindBy(id = "WLMNORD__uRTAlertEscalate(ReviewRequested)_spanicon")
    private WebElement escalateReviewRequestedButton;

    @FindBy(id = "WLM_RTAlertDetails_KeyActions_EimInttab")
    private WebElement keyActionStatus;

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
}

