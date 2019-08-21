package com.netreveal.pages;

import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.Select;

public class AlertDetailsManualPage extends CommonNetRevealPage<AlertDetailsManualPage> {

    @FindBy(xpath = "//div[contains(@class, 'success')]")
    private WebElement successLabel;

    @FindBy(id = "AML__ManualAlertDetails_v32__ORGUNIT_ID")
    private WebElement organizationUnitDropDown;

    @FindBy(id = "EIM_AlertKeyActiontab")
    private WebElement alertStatus;

    private String succesLabelCorrect = "CFG-20009 - Workflow action completed.";

    public static AlertDetailsManualPage initAlertDetailsManualPage() {
        return new AlertDetailsManualPage().get();
    }

    public boolean isThereSuccessLabel() {
        System.out.println("mnx debug: " + " isThereSuccessLabel: " + successLabel.getText()
                .contains(succesLabelCorrect));
        return successLabel.getText().contains(succesLabelCorrect);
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

    public boolean isThereStatus(String status) {
        return alertStatus.getText().contains(status);
    }
}
