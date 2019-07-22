package com.netreveal.pages.menuItems.MyWork.MyAlerts;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class CreateAlertBGLPage extends CommonNetRevealPage<CreateAlertBGLPage> {
    public static CreateAlertBGLPage initCreateAlertBGLPage() {
        return new CreateAlertBGLPage().get();
    }

    @FindBy(xpath = "//td/div[contains(@id,'outerSectionF_AML_CreateAlertSearchCustomerSearch')]")
    private WebElement step1SeatchForCustomerSection;

    @FindBy(xpath = "//td/div[contains(@id,'outerSectionF_AML_CreateAlertSearchCustomerMatch')]")
    private WebElement matchingCustomersSection;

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

    //test
    @FindBy(xpath = "//*[@id=\"F_AML__CreateAlertStep2_v32_1__AML__AlertDescription_Edit_v32_1_1\"]")
    private WebElement description;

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

    public void fillDescriptionFiels() {
        waits.waitForElementVisibility(description);
        description.sendKeys("asdasdasdasdasdasdasdasdasdasdasdasdasdasdasdasdasdasdasd");
    }


}
