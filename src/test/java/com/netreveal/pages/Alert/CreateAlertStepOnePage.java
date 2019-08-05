package com.netreveal.pages.Alert;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.Select;

public class CreateAlertStepOnePage extends CommonNetRevealPage<CreateAlertStepOnePage> {
    public static CreateAlertStepOnePage initCreateAlertStepOnePage() {
        return new CreateAlertStepOnePage().get();
    }

    @FindBy(id = "EIM_ChangeAlertType__EIM_DescriptionCreateAlert")
    private WebElement alertDescription;

    @FindBy(id = "EIM_ChangeAlertType__DOMAIN_ID")
    private WebElement typeSubtype;

    @FindBy(id = "EIM_ChangeAlertType__ORGUNIT_ID")
    private WebElement organizationUnit;

    @FindBy(id = "Continue")
    private WebElement save;

    private void selectElementByVisibleText(WebElement elementDropdown, String value) {
        new Select(elementDropdown).selectByVisibleText(value);
    }

    public void fillAlertDescription(String description) {
        waits.waitForElementVisibility(alertDescription);
        alertDescription.sendKeys(description);
    }

    public void nextPage() {
        waits.waitForElementToBeClickableAndClick(save);
    }
}
