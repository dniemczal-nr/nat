package com.netreveal.pages.menuItems.MyWork;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.CreateAlert;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.Select;

public class CreateAlertPage extends CommonNetRevealPage {

    @FindBy(id = "EIM_ChangeAlertType__EIM_DescriptionCreateAlert")
    private WebElement description;

    @FindBy(id = "EIM_ChangeAlertType__DOMAIN_ID")
    private WebElement domainType;

    @FindBy(id = "EIM_ChangeAlertType__ORGUNIT_ID")
    private WebElement orgUnit;

    @FindBy(id = "Continue_spanicon")
    private WebElement continueButton;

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

    public static CreateAlertPage initCreateAlertPage() {
        return (CreateAlertPage) new CreateAlertPage().get();
    }

    private void selectElementByVisibleText(WebElement elementDropdown, String value) {
        Select dropdown = new Select(elementDropdown);
        dropdown.selectByVisibleText(value);
    }

    public void chooseElementFromOrgUnit(String value) {
        selectElementByVisibleText(orgUnit, value);
    }

    public void fillCreateAlertFirstFields(CreateAlert createAlert) {
        waits.waitForElementToBeClickable(description);
        description.click();
        description.sendKeys(createAlert.getDescription());
        selectElementByVisibleText(domainType, createAlert.getDomainType());
        selectElementByVisibleText(orgUnit, createAlert.getOrgUnit());
        waits.waitForElementToBeClickable(continueButton);
        continueButton.click();
    }

    public void fillCreateAlertWorkflowFields(CreateAlert createAlert) {
        waits.waitForElementToBeClickable(alertCategory);
        selectElementByVisibleText(alertCategory, createAlert.getAlertCategory());
        score.sendKeys(createAlert.getScore());
        selectElementByVisibleText(alertReason, createAlert.getAlertReason());
        reportedBy.sendKeys(createAlert.getReportedBy());
        selectElementByVisibleText(subAlertCategory, createAlert.getSubAlertCategory());
        dueDate.sendKeys(createAlert.getDueDate());
        waits.waitForElementToBeClickable(saveButton);
        saveButton.click();
    }
}
