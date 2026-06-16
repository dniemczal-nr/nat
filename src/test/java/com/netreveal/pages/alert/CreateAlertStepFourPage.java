package com.netreveal.pages.alert;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class CreateAlertStepFourPage
        extends CommonNetRevealPage<CreateAlertStepFourPage> {

    @FindBy(xpath = "PLACEHOLDER")
    WebElement customerTable;

    @FindBy(xpath = "//span[contains(@id,'Save')]")
    private WebElement saveButton;

    public static CreateAlertStepFourPage initCreateAlertStepFourSubjectCustomerPage() {
        return new CreateAlertStepFourPage().get();
    }

    public void selectCustomer(String customerId) {
        WebElement checkbox = customerTable.findElement(
                By.xpath(".//tr[.//td[contains(., '" + customerId + "')]]//input[@type='checkbox']")
        );
        utils.clickElement(checkbox);
    }

    public void save() {
        utils.clickElement(saveButton);
    }
}



