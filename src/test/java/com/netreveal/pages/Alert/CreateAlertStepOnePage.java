package com.netreveal.pages.Alert;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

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

    public void fillAlertDescription(String description) {
        waits.waitForElementVisibility(alertDescription);
        alertDescription.sendKeys(description);
    }

    public void clickNextPageButton() {
        waits.waitForElementToBeClickableAndClick(save);
    }
}
