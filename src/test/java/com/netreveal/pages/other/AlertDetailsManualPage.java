package com.netreveal.pages.other;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.Select;

public class AlertDetailsManualPage extends CommonNetRevealPage<AlertDetailsManualPage> {

    @FindBy(xpath = "//div[contains(@class, 'success')]")
    private WebElement successLabel;

    @FindBy(xpath = "//span[contains(@class, 'pairRight fieldspan_AML__AlertIdentifier_RO_v32')]")
    private WebElement alertId;

    @FindBy(id = "AML__ManualAlertDetails_v32__ORGUNIT_ID")
    private WebElement organizationUnitDropDown;

    private String succesLabelCorrect = "CFG-20009 - Workflow action completed. ";

    public static AlertDetailsManualPage initAlertDetailsManualPage() {
        return new AlertDetailsManualPage().get();
    }

    public boolean verifyAlertCreatedSuccessfully() {
        return alertId.getText().startsWith("A") && successLabel.getText().matches(succesLabelCorrect);
    }

    public boolean isOrgUnitOptionPresent(String option) {
        Select orgUnitDropDown = new Select(organizationUnitDropDown);
        try {
            orgUnitDropDown.selectByVisibleText(option);
            return true;
        } catch (Exception e) {
            return false;
        }
    }
}
