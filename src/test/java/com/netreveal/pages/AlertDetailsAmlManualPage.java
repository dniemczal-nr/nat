package com.netreveal.pages;

import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class AlertDetailsAmlManualPage extends CommonNetRevealPage<AlertDetailsAmlManualPage> {

    @FindBy(xpath = "//div[contains(@class, 'success')]")
    private WebElement successLabel;

    @FindBy(xpath = "//span[contains(@class, 'pairRight fieldspan_AML__AlertIdentifier_RO_v32')]")
    private WebElement alertId;

    @FindBy(id = "AML__PeopleAndDates_RO_v32")
    private WebElement peopleAndDatesDivider;

    private String succesLabelCorrect = "CFG-20009 - Workflow action completed. ";

    public static AlertDetailsAmlManualPage initAlertDetailsManualPage() {
        return new AlertDetailsAmlManualPage().get();
    }

    public boolean verifyAlertCreatedSuccessfully() {
        return alertId.getText().startsWith("A") && successLabel.getText().matches(succesLabelCorrect);
    }

    private void openPeopleAndDatesSection() {
        if (utils.isElementPresent(By.xpath("//*[@id=\"AML__PeopleAndDates_RO_v32\"]"
                + "//img[(contains(@src, 'minus'))]"))) {
            peopleAndDatesDivider.click();
        }
    }
}
