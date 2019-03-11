package com.netreveal.pages;

import com.frameworkium.core.ui.pages.BasePage;
import com.netreveal.support.Waits;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class AlertDetailsManualPage extends BasePage<AlertDetailsManualPage> {

    public Waits waits = new Waits();

    @FindBy(className = "success")
    private WebElement successLabel;

    @FindBy(className = "pairRight fieldspan_AML__AlertIdentifier_RO_v32 ")
    private WebElement alertId;


    public static AlertDetailsManualPage initAlertDetailsManualPage() {
        return (AlertDetailsManualPage)new AlertDetailsManualPage().get();
    }

    public boolean verifyAlertCreatedSuccessfully() {
        try {
            waits.waitForElementVisibility(successLabel);
            waits.waitForElementVisibility(alertId);
            return true;
        } catch (Exception e) {
            return false;
        }
    }
}
