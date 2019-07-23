package com.netreveal.pages.menuItems.MyWork.MyAlerts;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.CreateAlert;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.Select;

import java.util.List;

public class CreateAlertBGLPage extends CommonNetRevealPage<CreateAlertBGLPage> {
    public static CreateAlertBGLPage initCreateAlertBGLPage() {
        return new CreateAlertBGLPage().get();
    }

    //step 1 - F_EIM__CreateAlertStep1 ---------------------------------------------------------------------------------
    @FindBy(xpath = "//input[@type='text'"
            + " and contains(@id,'F_AML_CreateAlertSearchCustomerSearch__F_AML_CreateAlertSearchCustomerID')]")
    private WebElement customerIDInputSearch;

    @FindBy(xpath = "//input[@type='text' and"
            + " contains(@id, 'F_AML_CreateAlertSearchCustomerSearch__F_AML_CreateAlertSearchCustomerID')]")
    private WebElement firstNameInputSearch;

    @FindBy(xpath = "//input[@type='text' and "
            + " contains(@id, 'F_AML_CreateAlertSearchCustomerSearch__F_AML_CreateAlertSearchCustomerLastName')]")
    private WebElement lastNameInputSearch;

    @FindBy(xpath = "//a[@id='Search']")
    private WebElement customerSearchButton;

    @FindBy(xpath = "//*[@id=\"F_AML_CreateAlertSearchCustomerMatch_interactiveListTable\"]/tbody")
    private WebElement customersListSearchResults;

    //step 2 - F_AML__iCreateAlertStep2_v32 ----------------------------------------------------------------------------
    @FindBy(xpath = "//*[@id=\"F_AML__CreateAlertStep2_v32__AML__AlertDescription_Edit_v32_1\"]")
    private WebElement description;

    @FindBy(id = "F_AML__CreateAlertStep2_v32__DOMAIN_ID")
    private WebElement domainTypeDropDown;

    @FindBy(xpath = "//*[@id=\"F_AML__CreateAlertStep2_v32__AL_DOM_REP_REASON_CODE_PARENT\"]")
    private WebElement alertCategoryDropDown;

    @FindBy(id = "F_AML__CreateAlertStep2_v32__AML__AlertScore_Edit_v32_1")
    private WebElement scoreInput;

    @FindBy(id = "F_AML__CreateAlertStep2_v32__REASON_CODE")
    private WebElement alertReasonDropDown;

    @FindBy(id = "F_AML__CreateAlertStep2_v32__ORGUNIT_ID")
    private WebElement organizationUnitDropDown;



    @FindBy(id = "Save")
    private WebElement saveButton;

    private void selectElementByVisibleText(WebElement elementDropdown, String value) {
        new Select(elementDropdown).selectByVisibleText(value);
    }

    public void searchForCustomerUsingID(String id) {
        waits.waitForElementVisibility(customerIDInputSearch);
        customerIDInputSearch.sendKeys(id);
        waits.waitForElementVisibility(customerSearchButton);
        customerSearchButton.click();
    }

    public void selectFirstCustomerFromTheList() {
        waits.waitForElementVisibility(customersListSearchResults);
        customersListSearchResults.findElement(By.xpath("//*[@id=\"REF-BNP-TEST1-CUST009\"]/td[2]/a")).click();
        //todo: lw0 fix the xpath above
    }

    public void fillStep2NewAlertFields(CreateAlert alert) {
        waits.waitForElementVisibility(description);
        description.sendKeys(alert.getDescription());
        waits.waitForElementVisibility(scoreInput);
        scoreInput.sendKeys(alert.getScore());

        String domain = alert.getDomainType();
        if (!domain.isEmpty()) {
            selectElementByVisibleText(domainTypeDropDown, domain);
        }
    }

    public void saveNewAlert() {
        waits.waitForElementVisibility(saveButton);
        saveButton.click();
    }


    public int getNumberOfAlertCategoryOptions() {
        waits.waitForElementVisibility(alertCategoryDropDown);
        List<WebElement> options = alertCategoryDropDown.findElements(By.xpath("option"));
        return options.size();
    }

    public boolean isOptionAlertCateregoryOption(String option) {
        try {
            new Select(alertCategoryDropDown).selectByVisibleText(option);
            return true;
        } catch (Exception e) {
            return false;
        }
    }
}
