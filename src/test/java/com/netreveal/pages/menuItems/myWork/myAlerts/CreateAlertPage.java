package com.netreveal.pages.menuItems.myWork.myAlerts;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.pages.CreateAlert;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.Select;

public class CreateAlertPage extends CommonNetRevealPage<CreateAlertPage> {
    public static CreateAlertPage initCreateAlertPage() {
        return new CreateAlertPage().get();
    }

    @FindBy(xpath = "//textarea[contains(@id,'DescriptionCreateAlert')]")
    private WebElement description;

    @FindBy(xpath = "//select[contains(@id,'DOMAIN_ID')]")
    private WebElement domainType;

    @FindBy(xpath = "//select[contains(@id,'ORGUNIT_ID')]")
    private WebElement organizationUnitDropDown;

    @FindBy(xpath = "//input[contains(@id,'AlertScore')]")
    private WebElement alertScore;

    @FindBy(xpath = "//span[contains(@id,'Continue')]")
    private WebElement continueButton;

    @FindBy(xpath = "//span[contains(@id,'Save')]")
    private WebElement saveButton;

    private void selectElementByVisibleText(WebElement elementDropdown, String value) {
        new Select(elementDropdown).selectByVisibleText(value);
    }

    public void fillCreateAlertFirstFields(CreateAlert createAlert) {
        waits.waitForElementVisibility(description);
        description.sendKeys(createAlert.getDescription());
        selectElementByVisibleText(domainType, createAlert.getDomainType());
        selectElementByVisibleText(organizationUnitDropDown, createAlert.getOrgUnit());
        waits.waitForElementToBeClickableAndClick(continueButton);
    }

    public void fillCreateAlertSecondFields(CreateAlert createAlert) {
        waits.waitForElementVisibility(alertScore);
        alertScore.sendKeys(createAlert.getScore());
        waits.waitForElementToBeClickableAndClick(saveButton);
    }
}
