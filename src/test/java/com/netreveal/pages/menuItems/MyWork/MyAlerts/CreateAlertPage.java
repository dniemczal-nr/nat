package com.netreveal.pages.menuItems.MyWork.MyAlerts;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.CreateAlert;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.Select;

public class CreateAlertPage extends CommonNetRevealPage<CreateAlertPage> {
    public static CreateAlertPage initCreateAlertPage() {
        return new CreateAlertPage().get();
    }

    @FindBy(id = "EIM_ChangeAlertType__EIM_DescriptionCreateAlert")
    private WebElement description;

    @FindBy(id = "EIM_ChangeAlertType__DOMAIN_ID")
    private WebElement domainType;

    @FindBy(id = "EIM_ChangeAlertType__ORGUNIT_ID")
    private WebElement organizationUnitDropDown;

    @FindBy(id = "Continue_spanicon")
    private WebElement continueButton;

    @FindBy(id = "Suite_spanicon")
    private WebElement suiteButton;

    @FindBy(id = "AML__CreateAlertStep2_v32__AL_DOM_REP_REASON_CODE_PARENT")
    private WebElement alertCategory;

    @FindBy(id = "AML__CreateAlertStep2_v32__AML__AlertScore_Edit_v32")
    private WebElement score;

    @FindBy(id = "AML__CreateAlertStep2_v32__REASON_CODE")
    private WebElement alertReason;

    @FindBy(id = "AML__CreateAlertStep2_v32__AML__AlertReportedBy_Edit_v32")
    private WebElement reportedBy;

    @FindBy(id = "AML__CreateAlertStep2_v32__AL_DOM_REP_REASON_CODE")
    private WebElement subAlertCategory;

    @FindBy(id = "AML__CreateAlertStep2_v32__AML__DueDate_Edit_v32")
    private WebElement dueDate;

    @FindBy(id = "Save_spanicon")
    private WebElement saveButton;

    @FindBy(id = "Sauvegarder_spanicon")
    private WebElement sauvegarderButton;

    @FindBy(id = "AML__CreateAlertStep2_v32__ORGUNIT_ID")
    private WebElement organizationUnitDropDown2;

    private void selectElementByVisibleText(WebElement elementDropdown, String value) {
        Select dropdown = new Select(elementDropdown);
        dropdown.selectByVisibleText(value);
    }

    public void chooseElementFromOrgUnit(String value) {
        selectElementByVisibleText(organizationUnitDropDown, value);
    }

    public void fillCreateAlertFirstFields(CreateAlert createAlert) {
        waits.waitForElementVisibility(description);
        description.sendKeys(createAlert.getDescription());
        selectElementByVisibleText(domainType, createAlert.getDomainType());
        selectElementByVisibleText(organizationUnitDropDown, createAlert.getOrgUnit());
        waits.waitForElementToBeClickable(suiteButton);
        suiteButton.click();
    }

    public void fillCreateAlertWorkflowFields(CreateAlert createAlert) {
        waits.waitForElementVisibility(alertCategory);
        selectElementByVisibleText(alertCategory, createAlert.getAlertCategory());
        score.sendKeys(createAlert.getScore());
        selectElementByVisibleText(alertReason, createAlert.getAlertReason());
        reportedBy.sendKeys(createAlert.getReportedBy());
        selectElementByVisibleText(subAlertCategory, createAlert.getSubAlertCategory());
        dueDate.sendKeys(createAlert.getDueDate());
        waits.waitForElementToBeClickable(sauvegarderButton);
        sauvegarderButton.click();
    }

    public boolean isOrgUnitOptionPresent(String option, String screenNumber) {
        Select orgUnitDropDown = new Select(
                (screenNumber.equals("1")) ? organizationUnitDropDown : organizationUnitDropDown2);
        try {
            orgUnitDropDown.selectByVisibleText(option);
            return true;
        } catch (Exception e) {
            return false;
        }
    }

    public int getOrgUnitCount(String screenNumber) {
        Select orgUnitDropDown = new Select(
                (screenNumber.equals("1")) ? organizationUnitDropDown : organizationUnitDropDown2);
        return orgUnitDropDown.getOptions().size();
    }

    public void fillTestDescription() {
        description.sendKeys("at test message");
    }

    public void goToNextStep() {
        suiteButton.click();
        waits.waitForElementVisibility(sauvegarderButton);
    }
}
