package com.netreveal.pages.menuItems.MyWork.MyAlerts;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class CreateAlertBGLPage extends CommonNetRevealPage<CreateAlertPage> {
    public static CreateAlertPage initCreateAlertBGLPage() {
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

    @FindBy(xpath = "//input[@type='text' and " +
            + " contains(@id, 'F_AML_CreateAlertSearchCustomerSearch__F_AML_CreateAlertSearchCustomerLastName')]")
    private WebElement lastNameInputSearch;

    @FindBy(xpath = "//a[@id='Search']")
    private WebElement customerSearchButton;

}
