package com.netreveal.pages.Alert;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class CreateAlertStepOnePage extends CommonNetRevealPage<CreateAlertStepOnePage> {
    public static CreateAlertStepOnePage initCreateAlertStepOnePage() {
        return new CreateAlertStepOnePage().get();
    }

    @FindBy(xpath = "(//div[contains(@id,'EIM_AlertDetails')]//textarea)[1]")
    private WebElement alertDescription;

    @FindBy(xpath = "//span[contains(@id,'Continue')]")
    private WebElement continueButton;

    public void fillAlertDescription(String description) {
        waits.waitForElementVisibility(alertDescription);
        alertDescription.sendKeys(description);
    }

    public void clickNextPageButton() {
        waits.waitForElementToBeClickableAndClick(continueButton);
    }
}