package com.netreveal.pages.menuItems.MyWork.MyAlerts;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class CreateAlertBGLPage extends CommonNetRevealPage<CreateAlertBGLPage> {
    public static CreateAlertBGLPage initCreateAlertBGLPage() {
        return new CreateAlertBGLPage().get();
    }

    //step 1----------------------------------------------------------------------------------------------------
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

    //step 2----------------------------------------------------------------------------------------------------
    @FindBy(xpath = "//*[@id=\"F_AML__CreateAlertStep2_v32__AML__AlertDescription_Edit_v32_1\"]")
    private WebElement description;

    @FindBy(id = "F_AML__CreateAlertStep2_v32__DOMAIN_ID")
    private WebElement domainType;

    @FindBy(id = "F_AML__CreateAlertStep2_v32__AL_DOM_REP_REASON_CODE_PARENT")
    private WebElement alertCategory;

    @FindBy(id = "F_AML__CreateAlertStep2_v32__AML__AlertScore_Edit_v32_1")
    private WebElement scoreInput;

    @FindBy(id = "F_AML__CreateAlertStep2_v32__REASON_CODE")
    private WebElement alertReason;

    @FindBy(id = "F_AML__CreateAlertStep2_v32__ORGUNIT_ID")
    private WebElement organizationUnit;

    @FindBy(id = "Save")
    private WebElement saveButton;

    public void searchForAllCustomers() {
        waits.waitForElementVisibility(customerIDInputSearch);
        customerIDInputSearch.sendKeys("%");
        waits.waitForElementVisibility(customerSearchButton);
        customerSearchButton.click();
    }

    public void selectFirstCustomerFromTheList() {
        waits.waitForElementVisibility(customersListSearchResults);
        customersListSearchResults.findElement(By.xpath("//*[@id=\"REF-BNP-TEST1-CUST009\"]/td[2]/a")).click();
    }

    public void fillStep2Fields() {
        waits.waitForElementVisibility(description);
        description.sendKeys("automate test - description");
        waits.waitForElementVisibility(scoreInput);
        scoreInput.sendKeys("9999");
        //todo: other fields?
    }

    public void saveNewAlert() {
        waits.waitForElementVisibility(saveButton);
        saveButton.click();
    }


}
