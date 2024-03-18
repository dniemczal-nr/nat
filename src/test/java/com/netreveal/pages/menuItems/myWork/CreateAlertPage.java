package com.netreveal.pages.menuItems.myWork;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.pages.CreateAlert;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class CreateAlertPage extends CommonNetRevealPage<CreateAlertPage> {

    @FindBy(id = "NORDEIM_ChangeAlertType__EIM_DescriptionCreateAlert")
    private WebElement description;

    @FindBy(id = "NORDEIM_ChangeAlertType__DOMAIN_ID")
    private WebElement domainType;

    @FindBy(xpath = "//select[@name=\"ORGUNIT_ID\" and contains(@id, \"ORGUNIT_ID\")]")
    private WebElement orgUnit;

    @FindBy(id = "Continue_spanicon")
    private WebElement continueButton;

    @FindBy(xpath = "//select[contains(@id, \"AML__CreateAlertStep2\")][contains"
            + "(@id, \"AL_DOM_REP_REASON_CODE_PARENT\")]")
    private WebElement alertCategory;

    @FindBy(xpath = "//input[contains(@id, \"AML__CreateAlertStep2\")][contains(@id, \"AML__AlertScore_Edit\")]")
    private WebElement score;

    @FindBy(xpath = "//select[contains(@id, \"AML__CreateAlertStep2\")][substring(@id, string-length(@id)"
            + " - string-length(\"__REASON_CODE\") +1) = \"__REASON_CODE\"]")
    private WebElement alertReason;

    @FindBy(xpath = "//input[contains(@id, \"AML__CreateAlertStep2\")][contains(@id, \"AML__AlertReportedBy_Edit\")]")
    private WebElement reportedBy;

    @FindBy(xpath = "//select[contains(@id, \"AML__CreateAlertStep2\")][substring(@id, string-length(@id)"
            + " - string-length(\"L_DOM_REP_REASON_CODE\") +1) = \"L_DOM_REP_REASON_CODE\"]")
    private WebElement subAlertCategory;

    @FindBy(xpath = "//input[contains(@id, \"AML__CreateAlertStep2\")][contains(@id, \"AML__DueDate_Edit\")]")
    private WebElement dueDate;

    @FindBy(id = "Save_spanicon")
    private WebElement saveButton;

    public static CreateAlertPage initCreateAlertPage() {
        return new CreateAlertPage().get();
    }

    public void chooseElementFromOrgUnit(String value) {
        utils.selectElementByVisibleText(orgUnit, value);
    }

    public void chooseElementFromAlertCategory(String value) {
        utils.selectElementByVisibleText(alertCategory, value);
    }

    public void chooseElementFromAlertSubCategory(String value) {
        utils.selectElementByVisibleText(subAlertCategory, value);
    }

    public int getNumberOfElementsFromOrgUnitDropdown() {
        return utils.getNumberOfDropdownElements(orgUnit);
    }

    public int getNumberOfElementsFromAlertSubCategoryDropdown() {
        return utils.getNumberOfDropdownElements(subAlertCategory);
    }

    public void fillCreateAlertFirstFields(CreateAlert createAlert) {
        waits.waitForElementVisibility(description);
        description.sendKeys(createAlert.getDescription());
        utils.selectElementByVisibleText(domainType, createAlert.getDomainType());
        utils.selectElementByVisibleText(orgUnit, createAlert.getOrgUnit());
        waits.waitForElementToBeClickableAndClick(continueButton);
    }

    public void fillCreateAlertWorkflowFields(CreateAlert createAlert) {
        waits.waitForElementVisibility(alertCategory);
        utils.selectElementByVisibleText(alertCategory, createAlert.getAlertCategory());
        score.sendKeys(createAlert.getScore());
        utils.selectElementByVisibleText(alertReason, createAlert.getAlertReason());
        reportedBy.sendKeys(createAlert.getReportedBy());
        utils.selectElementByVisibleText(subAlertCategory, createAlert.getSubAlertCategory());
        dueDate.sendKeys(createAlert.getDueDate());
        waits.waitForElementToBeClickableAndClick(saveButton);
    }
}
