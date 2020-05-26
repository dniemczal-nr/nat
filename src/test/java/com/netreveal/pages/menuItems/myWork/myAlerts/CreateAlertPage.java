package com.netreveal.pages.menuItems.myWork.myAlerts;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.pages.CreateAlert;
import cucumber.api.DataTable;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.Select;

import java.util.ArrayList;
import java.util.List;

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
        new Select(elementDropdown).selectByVisibleText(value);
    }

    public void chooseElementFromOrgUnit(String value) {
        selectElementByVisibleText(organizationUnitDropDown, value);
    }

    public void fillCreateAlertFirstFields(CreateAlert createAlert) {
        waits.waitForElementVisibility(description);
        description.sendKeys(createAlert.getDescription());
        if (!createAlert.getDomainType().equals("")) {
            selectElementByVisibleText(domainType, createAlert.getDomainType());
        }
        if (!createAlert.getOrgUnit().equals("")) {
            selectElementByVisibleText(organizationUnitDropDown, createAlert.getOrgUnit());
        }
        if (utils.isElementPresent(suiteButton)) {
            waits.waitForElementToBeClickableAndClick(suiteButton);
        } else {
            waits.waitForElementToBeClickableAndClick(continueButton);
        }
    }

    /**
     * @param createAlert - separate object of Create Alert
     */
    public void fillCreateAlertWorkflowFields(CreateAlert createAlert) {
        if (!createAlert.getAlertCategory().equals("")) {
            selectElementByVisibleText(alertCategory, createAlert.getAlertCategory());
        }
        if (!createAlert.getScore().equals("")) {
            score.sendKeys(createAlert.getScore());
        }
        if (!createAlert.getAlertReason().equals("")) {
            selectElementByVisibleText(alertReason, createAlert.getAlertReason());
        }
        if (!createAlert.getReportedBy().equals("")) {
            reportedBy.sendKeys(createAlert.getReportedBy());
        }
        if (!createAlert.getSubAlertCategory().equals("")) {
            selectElementByVisibleText(subAlertCategory, createAlert.getSubAlertCategory());
        }
        if (!createAlert.getDueDate().equals("")) {
            dueDate.sendKeys(createAlert.getDueDate());
        }
        if (utils.isElementPresent(sauvegarderButton)) {
            waits.waitForElementToBeClickableAndClick(sauvegarderButton);
        } else {
            waits.waitForElementToBeClickableAndClick(saveButton);
        }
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
        waits.waitForElementToBeClickableAndClick(suiteButton);
        waits.waitForElementVisibility(sauvegarderButton);
    }

    private List<String> getAlertReasonList(WebElement field) {
        List list = new Select(field).getOptions();
        List<String> reasons = new ArrayList<>();
        for (Object aList : list) {
            WebElement element = (WebElement) aList;
            reasons.add(element.getText());
        }
        return reasons;
    }

    private Boolean isAlertReasonCorrect(List<String> alertReasonList, String value) {
        return alertReasonList.contains(value);
    }

    public boolean verifyAlertReason(DataTable dataTable) {
        List<String> alertReasonList = getAlertReasonList(alertReason);
        List<String> list = dataTable.asList(String.class);
        for (String element : list) {
            if (!isAlertReasonCorrect(alertReasonList, element)) {
                return false;
            }
        }
        return true;
    }
}
