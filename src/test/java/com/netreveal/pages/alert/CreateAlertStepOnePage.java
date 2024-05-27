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

    @FindBy(xpath = "//span[contains(@id,'Continue')]")
    private WebElement continueButton;

    @FindBy(id = "EIM_ChangeAlertType__DOMAIN_ID")
    private WebElement typeSubTypeDropdown;

    @FindBy(id = "EIM_ChangeAlertType__ORGUNIT_ID")
    private WebElement orgunitDropdown;

    public void fillAlertDescription(String description) {
        waits.waitForElementVisibility(alertDescription);
        alertDescription.sendKeys(description);
    }

    public void clickNextPageButton() {
        waits.waitForElementToBeClickableAndClick(continueButton);
    }

    public void selectType(String type) {
        utils.chooseValueFromSelectDropdown(typeSubTypeDropdown, type);
    }

    public void selectOrgUnit(String orgunit) {
        utils.chooseValueFromSelectDropdown(orgunitDropdown, orgunit);
    }
}