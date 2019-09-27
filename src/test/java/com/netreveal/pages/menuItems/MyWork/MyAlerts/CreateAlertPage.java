package com.netreveal.pages.menuItems.MyWork.MyAlerts;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.CreateAlert;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.Select;

import java.util.List;

public class CreateAlertPage extends CommonNetRevealPage<CreateAlertPage> {
    public static CreateAlertPage initCreateAlertPage() {
        return new CreateAlertPage().get();
    }

    //step 1 - F_EIM__CreateAlertStep1 ---------------------------------------------------------------------------------
    @FindBy(id = "F_AML_CreateAlertSearchCustomerSearch__F_AML_CreateAlertSearchCustomerID")
    private WebElement customerIDInputSearch;

    @FindBy(id = "F_AML_CreateAlertSearchCustomerSearch__F_AML_CreateAlertSearchCustomerID")
    private WebElement firstNameInputSearch;

    @FindBy(id = "F_AML_CreateAlertSearchCustomerSearch__F_AML_CreateAlertSearchCustomerLastName")
    private WebElement lastNameInputSearch;

    @FindBy(id = "Search")
    private WebElement customerSearchButton;

    @FindBy(xpath = "//table[@id=\"F_AML_CreateAlertSearchCustomerMatch_interactiveListTable\"]/tbody")
    private WebElement customersListSearchResults;

    //step 2 - F_AML__iCreateAlertStep2_v32 ----------------------------------------------------------------------------
    @FindBy(id = "F_AML__CreateAlertStep2_v32__AML__AlertDescription_Edit_v32_1")
    private WebElement description;

    @FindBy(id = "F_AML__CreateAlertStep2_v32__DOMAIN_ID")
    private WebElement domainTypeDropDown;

    @FindBy(id = "F_AML__CreateAlertStep2_v32__AL_DOM_REP_REASON_CODE_PARENT")
    private WebElement alertCategoryDropDown;

    @FindBy(id = "F_AML__CreateAlertStep2_v32__AML__AlertScore_Edit_v32_1")
    private WebElement scoreInput;

    @FindBy(id = "F_AML__CreateAlertStep2_v32__REASON_CODE")
    private WebElement alertReasonDropDown;

    @FindBy(id = "F_AML__CreateAlertStep2_v32__ORGUNIT_ID")
    private WebElement organizationUnitDropDown;

    @FindBy(id = "F_AML__CreateAlertStep2_v32__AL_DOM_REP_REASON_CODE")
    private WebElement organisationUnitSubCategoryDropDown;

    @FindBy(id = "Save")
    private WebElement saveButton;

    @FindBy(id = "F_AML__CreateAlertStep2_v32__PRIORITY_FLAG")
    private WebElement priorityFlagDropDown;

    @FindBy(id = "F_AML__CreateAlertStep2_v32__RAPAT_FLAG")
    private WebElement rapatFlagDropDown;

    @FindBy(id = "F_AML__CreateAlertStep2_v32__TF_FLAG")
    private WebElement tfFlagDropDown;

    @FindBy(id = "F_AML__CreateAlertStep2_v32__FISCAL_FLAG")
    private WebElement fiscalFlagDropDown;

    public void searchForCustomerUsingId(String id) {
        waits.waitForElementVisibility(customerIDInputSearch);
        customerIDInputSearch.sendKeys(id);
        waits.waitForElementToBeClickableAndClick(customerSearchButton);
    }

    public void selectFirstCustomerFromTheList() {
        waits.waitForElementVisibility(customersListSearchResults);
        List<WebElement> customers = customersListSearchResults.findElements(By.xpath("tr/td/a"));
        customers.get(0).click();
    }

    /**
     * method fill Step 2 on create alert workflow
     *
     *   @param alert describe new alert
     */
    public void fillStep2NewAlertFields(CreateAlert alert) {
        waits.waitForElementVisibility(description);
        description.sendKeys(alert.getDescription());
        waits.waitForElementVisibility(scoreInput);
        scoreInput.sendKeys(alert.getScore());
        String domainType = alert.getDomainType();
        if (!domainType.isEmpty()) {
            utils.selectElementByVisibleText(domainTypeDropDown, domainType);
        }
        String priorityFlag = alert.getPriorityFlag();
        if (!priorityFlag.isEmpty()) {
            utils.selectElementByVisibleText(priorityFlagDropDown, priorityFlag);
        }
        String rapatFlag = alert.getRapatFlag();
        if (!rapatFlag.isEmpty()) {
            utils.selectElementByVisibleText(rapatFlagDropDown, rapatFlag);
        }
        String tfFlag = alert.getTfFlag();
        if (!tfFlag.isEmpty()) {
            utils.selectElementByVisibleText(tfFlagDropDown, tfFlag);
        }
        String fiscalFlag = alert.getFiscalFlag();
        if (!fiscalFlag.isEmpty()) {
            utils.selectElementByVisibleText(fiscalFlagDropDown, tfFlag);
        }
    }

    public void saveNewAlert() {
        waits.waitForElementToBeClickableAndClick(saveButton);
    }

    public int getNumberOfAlertCategoryOptions() {
        waits.waitForElementVisibility(alertCategoryDropDown);
        List<WebElement> options = alertCategoryDropDown.findElements(By.xpath("option"));
        return options.size();
    }

    public boolean isOptionVisibleInAlertCategoryDropDown(String option) {
        try {
            new Select(alertCategoryDropDown).selectByVisibleText(option);
            return true;
        } catch (Exception e) {
            return false;
        }
    }

    public int getNumberOfOptionsInDomainTypeDropDown() {
        waits.waitForElementVisibility(domainTypeDropDown);
        try {
            return new Select(domainTypeDropDown).getAllSelectedOptions().size();
        } catch (Exception e) {
            return -1;
        }
    }

    public boolean isOptionVisibleInDomainTypeDropdown(String option) {
        return utils.isOptionVisibleOnDropdown(domainTypeDropDown, option);
    }

    // old code below --------------------------------------------------------------------------------------------------
    // marked es Deprecated
    // can cause errors! validate/refactor before use!

    @Deprecated
    public void chooseElementFromOrgUnit(String value) {
        utils.selectElementByVisibleText(organizationUnitDropDown, value);
    }

    @Deprecated
    public void fillCreateAlertFirstFields(CreateAlert createAlert) {
        waits.waitForElementVisibility(description);
        description.sendKeys(createAlert.getDescription());
        utils.selectElementByVisibleText(domainTypeDropDown, createAlert.getDomainType());
        utils.selectElementByVisibleText(organizationUnitDropDown, createAlert.getOrgUnit());
        waits.waitForElementToBeClickableAndClick(saveButton);
    }

    @Deprecated
    public boolean isOrgUnitOptionPresent(String option, String screenNumber) {
        Select orgUnitDropDown = new Select(
                (screenNumber.equals("1")) ? organizationUnitDropDown : organisationUnitSubCategoryDropDown);
        try {
            orgUnitDropDown.selectByVisibleText(option);
            return true;
        } catch (Exception e) {
            return false;
        }
    }

    @Deprecated
    public int getOrgUnitCount(String screenNumber) {
        Select orgUnitDropDown = new Select(
                (screenNumber.equals("1")) ? organizationUnitDropDown : organisationUnitSubCategoryDropDown);
        return orgUnitDropDown.getOptions().size();
    }

    @Deprecated
    public void goToNextStep() {
        waits.waitForElementToBeClickableAndClick(saveButton);
        waits.waitForElementVisibility(saveButton);
    }

    @Deprecated
    public void fillTestDescription() {
        description.sendKeys("at test message");
    }
}