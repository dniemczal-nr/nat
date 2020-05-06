package com.netreveal.pages.menuItems.myWork;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.CreateAlert;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.Select;

import java.util.List;

public class CreateAlertPage extends CommonNetRevealPage<CreateAlertPage> {

    @FindBy(id = "EIM_ChangeAlertType__EIM_DescriptionCreateAlert")
    private WebElement description;

    @FindBy(id = "EIM_ChangeAlertType__DOMAIN_ID")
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

    private void selectElementByVisibleText(WebElement elementDropdown, String value) {
        Select dropdown = new Select(elementDropdown);
        dropdown.selectByVisibleText(value);
    }

    public void chooseElementFromOrgUnit(String value) {
        selectElementByVisibleText(orgUnit, value);
    }

    public void chooseElementFromAlertCategory(String value) {
        selectElementByVisibleText(alertCategory, value);
    }

    public void chooseElementFromAlertSubCategory(String value) {
        selectElementByVisibleText(subAlertCategory, value);
    }

    private Integer getNumberOfDropdownElements(WebElement webElement) {
        Select dropdown = new Select(webElement);
        List<WebElement> elementsList = dropdown.getOptions();
        return elementsList.size();
    }

    public Integer getNumberOfElementsFromOrgUnitDropdown() {
        return getNumberOfDropdownElements(orgUnit);
    }

    public Integer getNumberOfElementsFromAlertSubCategoryDropdown() {
        return getNumberOfDropdownElements(subAlertCategory) - 1;
    }

    public void fillCreateAlertFirstFields(CreateAlert createAlert) {
        waits.waitForElementVisibility(description);
        description.sendKeys(createAlert.getDescription());
        selectElementByVisibleText(domainType, createAlert.getDomainType());
        selectElementByVisibleText(orgUnit, createAlert.getOrgUnit());
        waits.waitForElementToBeClickableAndClick(continueButton);
    }

    public void fillCreateAlertWorkflowFields(CreateAlert createAlert) {
        waits.waitForElementVisibility(alertCategory);
        selectElementByVisibleText(alertCategory, createAlert.getAlertCategory());
        score.sendKeys(createAlert.getScore());
        selectElementByVisibleText(alertReason, createAlert.getAlertReason());
        reportedBy.sendKeys(createAlert.getReportedBy());
        selectElementByVisibleText(subAlertCategory, createAlert.getSubAlertCategory());
        dueDate.sendKeys(createAlert.getDueDate());
        waits.waitForElementToBeClickableAndClick(saveButton);
    }
}
