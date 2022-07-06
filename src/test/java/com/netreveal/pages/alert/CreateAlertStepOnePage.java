package com.netreveal.pages.alert;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class CreateAlertStepOnePage extends CommonNetRevealPage<CreateAlertStepOnePage> {
    public static CreateAlertStepOnePage initCreateAlertStepOnePage() {
        return new CreateAlertStepOnePage().get();
    }

    @FindBy(xpath = "//textarea[contains(@id,'DescriptionCreateAlert')]")
    private WebElement alertDescription;

    @FindBy(xpath = "//select[contains(@name, 'DOMAIN_ID')]")
    private WebElement alertTypeDropdown;

    @FindBy(xpath = "//span[contains(@id,'Continue')]")
    private WebElement continueButton;

    public void fillAlertDescription(String description) {
        waits.waitForElementVisibility(alertDescription);
        alertDescription.sendKeys(description);
    }

    public void fillAlertType(String type) {
        waits.waitForElementVisibility(alertTypeDropdown);
        utils.selectElementByVisibleText(alertTypeDropdown, type);
    }

    public void clickNextPageButton() {
        waits.waitForElementToBeClickableAndClick(continueButton);
    }
}